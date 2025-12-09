package com.example.sipod_b_p

import android.app.Activity
import android.content.Context
import android.content.Intent
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.Result
import io.flutter.plugin.common.PluginRegistry
import com.example.sipod_b_p.nativeActivity.CustomNativeActivity

// 定义一个 REQUEST_CODE 来接收原生页面的结果
private const val CUSTOM_ACTIVITY_REQUEST_CODE = 100

class SipodBPMethodCallHandler(private val context: Context) : MethodChannel.MethodCallHandler, PluginRegistry.ActivityResultListener {
    
    private var activity: Activity? = null
    private var pendingResult: Result? = null // 用于存储MethodCall的Result

    fun setActivity(activity: Activity?) {
        this.activity = activity
    }

// --- 1. MethodCallHandler 接口实现 (处理 Flutter 调用) ---------------------------------------------------------------------------------------
    override fun onMethodCall(call: MethodCall, result: Result) {
        when (call.method) {
            "openNativeView" -> openNativeView(call, result)
            else -> result.notImplemented()
        }
    }

    private fun openNativeView(call: MethodCall, result: Result) {
        val currentActivity = activity
        if (currentActivity == null) {
            result.error("UNAVAILABLE", "Plugin is not attached to an Activity.", null)
            return
        }
        
        // 存储 Result 对象，以便在 Activity 返回时使用
        pendingResult = result

        val argument = call.argument<String>("argument")
        
        val intent = Intent(currentActivity, CustomNativeActivity::class.java)
        intent.putExtra("EXTRA_ARGUMENT", argument)

        currentActivity.startActivityForResult(intent, CUSTOM_ACTIVITY_REQUEST_CODE)
    }

// --- 2. ActivityResultListener 接口实现 (处理原生 Activity 返回的结果) ---------------------------------------------------------------------
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        // 只有在匹配请求码时才进行处理
        if (requestCode == CUSTOM_ACTIVITY_REQUEST_CODE) { 
            
            // 关键：在处理结果前，将 Result 引用转移到局部变量，并清除全局引用
            val resultToReturn = pendingResult
            pendingResult = null // <--- 立即设置为 null，防止任何重复调用

            if (resultToReturn != null) {
                if (resultCode == Activity.RESULT_OK && data != null) {
                    // 成功返回数据 (ResultCode != 0)
                    val resultData = data.getStringExtra("RESULT_KEY")
                    resultToReturn.success(resultData)
                } else {
                    // 取消或失败返回 (ResultCode == 0 或其他非 RESULT_OK 的情况)
                    resultToReturn.error(
                        "NATIVE_CANCELED", 
                        "Native Activity was canceled or did not return data. Result Code: $resultCode", 
                        null
                    ) 
                }
            }
            
            return true 
        }
        return false
    }
}