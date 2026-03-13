package com.example.rodja

import android.content.Intent
import android.net.Uri
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.example.rodja/radio"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            if (call.method == "playFmRadio") {
                val frequency = call.argument<String>("frequency")
                if (frequency != null) {
                    tryPlayFmRadio(frequency, result)
                } else {
                    result.error("INVALID_ARGUMENT", "Frequency is null", null)
                }
            } else {
                result.notImplemented()
            }
        }
    }

    private fun tryPlayFmRadio(frequency: String, result: MethodChannel.Result) {
        val intents = mutableListOf<Intent>()

        // 1. Generic URI via fmradio:// scheme
        val intent1 = Intent(Intent.ACTION_VIEW)
        intent1.data = Uri.parse("fmradio://rx?freq=$frequency")
        intents.add(intent1)

        // 2. Generic Actions
        intents.add(Intent("android.intent.action.FM"))
        intents.add(Intent("android.intent.action.FMRADIO"))

        // Packages of known FM Radio apps for various manufacturers
        val fmPackages = listOf(
            Pair("com.miui.fm", "com.miui.fm.MainActivity"), // Xiaomi
            Pair("com.sec.android.app.fm", "com.sec.android.app.fm.MainActivity"), // Samsung
            Pair("com.caf.fmradio", "com.caf.fmradio.FMRadio"), // Qualcomm AOSP
            Pair("com.android.fmradio", "com.android.fmradio.FmMainActivity"), // MTK AOSP
            Pair("com.huawei.android.FMRadio", "com.huawei.android.FMRadio.FMRadioMainActivity"), // Huawei
            Pair("com.sonyericsson.fmradio", "com.sonyericsson.fmradio.FmRadioActivity"), // Sony
            Pair("com.motorola.fmplayer", "com.motorola.fmplayer.FmPlayerActivity") // Motorola
        )

        for ((pkg, cls) in fmPackages) {
            val intent = Intent(Intent.ACTION_MAIN)
            intent.addCategory(Intent.CATEGORY_LAUNCHER)
            intent.component = android.content.ComponentName(pkg, cls)
            intents.add(intent)
        }

        var launched = false
        for (intent in intents) {
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            if (intent.resolveActivity(packageManager) != null) {
                try {
                    startActivity(intent)
                    launched = true
                    break
                } catch (e: Exception) {
                    // Ignore and try the next intent
                }
            }
        }

        if (launched) {
            result.success(null)
        } else {
            result.error("UNAVAILABLE", "Perangkat tidak mendukung Radio FM/AM, atau pastikan antena headset terpasang. Silakan pindah ke tab Streaming.", null)
        }
    }
}
