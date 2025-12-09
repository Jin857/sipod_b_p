package com.example.sipod_b_p.nativeActivity

// 核心 Android 框架类
import android.os.Bundle
import android.content.Intent // <--- 必须导入 Intent
import android.app.Activity // <--- 必须导入 Activity (为了使用 Activity.RESULT_OK)

// Android UI 组件
import androidx.appcompat.app.AppCompatActivity
import android.widget.Button // <--- 必须导入 Button
import android.widget.TextView // <--- 如果您使用了 R.id.argument_display_text 来显示参数，则需要导入 TextView

// 资源引用类（通常会自动导入或通过项目包名隐式引用，但最好检查）
import com.example.sipod_b_p.R // <--- 必须确保这个 R 文件的路径是正确的

// 确保 R 资源文件能正确引用

class CustomNativeActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // 加载你的原生布局
        setContentView(R.layout.activity_custom_native)

        // 获取Flutter传递过来的参数
        val argument = intent.getStringExtra("EXTRA_ARGUMENT")

        // 在这里处理你的原生UI逻辑...
        // 例如，设置按钮点击事件，并在关闭时回传结果
        findViewById<Button>(R.id.close_button).setOnClickListener {
            val resultIntent = Intent()
            resultIntent.putExtra("RESULT_KEY", "User clicked close in Native Android")
            setResult(Activity.RESULT_OK, resultIntent)
            finish() // 关闭Activity，返回之前的Flutter界面
        }
    }
}