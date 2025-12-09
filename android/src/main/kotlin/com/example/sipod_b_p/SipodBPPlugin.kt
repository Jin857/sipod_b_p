package com.example.sipod_b_p

import android.app.Activity
import android.content.Context
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.MethodChannel

/** SipodB_pPlugin - 插件生命周期管理 */
class SipodBPPlugin: FlutterPlugin, ActivityAware {
    
    private lateinit var channel: MethodChannel
    private var methodCallHandler: SipodBPMethodCallHandler? = null

// --- 1. FlutterPlugin 接口实现 (Engine 生命周期) ---------------------------------------------------------------------------------------------------
    override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        val context = flutterPluginBinding.applicationContext
        channel = MethodChannel(flutterPluginBinding.binaryMessenger, "sipod_b_p")
        
        // 实例化并设置桥接逻辑处理器
        methodCallHandler = SipodBPMethodCallHandler(context)
        channel.setMethodCallHandler(methodCallHandler)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
        methodCallHandler = null
    }

// --- 2. ActivityAware 接口实现 (Activity 生命周期) --------------------------------------------------------------------------------------------
    override fun onAttachedToActivity(binding: ActivityPluginBinding) {
        // 传递 Activity 和 ActivityResultListener 注册给桥接逻辑
        methodCallHandler?.setActivity(binding.activity)
        binding.addActivityResultListener(methodCallHandler!!)
    }

    override fun onDetachedFromActivityForConfigChanges() { 
        methodCallHandler?.setActivity(null)
    }

    override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) {
        methodCallHandler?.setActivity(binding.activity)
        binding.addActivityResultListener(methodCallHandler!!)
    }

    override fun onDetachedFromActivity() {
        methodCallHandler?.setActivity(null)
    }
}