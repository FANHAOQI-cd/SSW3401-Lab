package edu.upm.ssw3401.lab1

import android.app.Activity
import android.os.Bundle
import android.util.Log
import android.widget.Button
import android.widget.TextView

class MainActivity : Activity() {
    private var tapCount = 0
    private val events = mutableListOf<String>()
    private lateinit var greeting: TextView
    private lateinit var counter: TextView
    private lateinit var lifecycleState: TextView
    private lateinit var lifecycleEvents: TextView

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        tapCount = savedInstanceState?.getInt(KEY_TAP_COUNT) ?: 0
        savedInstanceState?.getStringArrayList(KEY_EVENTS)?.let(events::addAll)
        setContentView(R.layout.activity_main)

        greeting = findViewById(R.id.greeting)
        counter = findViewById(R.id.tap_count)
        lifecycleState = findViewById(R.id.lifecycle_state)
        lifecycleEvents = findViewById(R.id.lifecycle_events)

        findViewById<Button>(R.id.greet_button).setOnClickListener {
            tapCount++
            updateGreeting()
        }
        findViewById<Button>(R.id.reset_button).setOnClickListener {
            tapCount = 0
            updateGreeting()
        }
        updateGreeting()
        recordLifecycle("onCreate", R.string.state_created)
    }

    override fun onStart() {
        super.onStart()
        recordLifecycle("onStart", R.string.state_started)
    }

    override fun onResume() {
        super.onResume()
        recordLifecycle("onResume", R.string.state_resumed)
    }

    override fun onPause() {
        recordLifecycle("onPause", R.string.state_paused)
        super.onPause()
    }

    override fun onStop() {
        recordLifecycle("onStop", R.string.state_stopped)
        super.onStop()
    }

    override fun onRestart() {
        super.onRestart()
        recordLifecycle("onRestart", R.string.state_restarted)
    }

    override fun onDestroy() {
        recordLifecycle("onDestroy", R.string.state_destroyed)
        super.onDestroy()
    }

    override fun onSaveInstanceState(outState: Bundle) {
        outState.putInt(KEY_TAP_COUNT, tapCount)
        outState.putStringArrayList(KEY_EVENTS, ArrayList(events))
        super.onSaveInstanceState(outState)
    }

    private fun updateGreeting() {
        greeting.setText(if (tapCount == 0) R.string.hello_android else R.string.hello_student)
        counter.text = resources.getQuantityString(R.plurals.tap_count, tapCount, tapCount)
    }

    private fun recordLifecycle(callback: String, state: Int) {
        Log.d(LOG_TAG, callback)
        events.add(callback)
        if (events.size > MAX_EVENTS) events.removeAt(0)
        lifecycleState.setText(state)
        lifecycleEvents.text = events.joinToString("\n")
    }

    companion object {
        private const val LOG_TAG = "ActivityLifecycle"
        private const val KEY_TAP_COUNT = "tap_count"
        private const val KEY_EVENTS = "lifecycle_events"
        private const val MAX_EVENTS = 8
    }
}
