shader_type canvas_item;
uniform float speed : hint_range(0.1, 5.0) = 1.0;
uniform float scale : hint_range(0.0, 1.0) = 0.5;
// Controls how many waves appear across the screen
uniform float wave_frequency : hint_range(5.0, 50.0) = 20.0;
// Controls the intensity (amplitude) of the color ripple
uniform float wave_depth : hint_range(0.01, 0.5) = 0.1;


void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	// 1. Existing time calculation
    float t = TIME * speed;

    // 2. Calculate the base pulsing RGB components
    float r = sin(t*2.0 - UV.x*2.0 + UV.y*1.5 + 0.0) * 0.5 + 0.5;
    float g = sin(t*1.5 + UV.x*1.8 + UV.y*1.8 + 2.094) * 0.5 + 0.5; 
    float b = sin(t*0.7 + UV.x*1.5 - UV.y*2.0 + 4.188) * 0.5 + 0.5;
    
    // Base color before wave modification
    vec4 dynamic_color = vec4(r, g, b, 1.0);

    // --- NEW WAVE LOGIC ---
    
    // Calculate the horizontal ripple pattern (sin wave moving across the screen over time)
    float ripple = sin(UV.x * wave_frequency + t);

    // Create a smooth blending factor: 0 at the top (UV.y=0) and stronger towards 1.0 at the bottom.
    // Using pow(UV.y, 2.0) ensures the effect is mild and concentrated near the base of the screen.
    float bottom_blend = pow(UV.y, 2.0);
    
    // The final wave perturbation magnitude
    float wave_effect = ripple * bottom_blend * wave_depth;
    
    // Apply the wave effect to all RGB channels equally, causing a slight brightening/darkening 
    // ripple that is visible mostly at the bottom of the canvas item.
    vec4 final_color = dynamic_color + vec4(wave_effect, wave_effect, wave_effect, 0.0);
    
    // 4. Final output: Combine the final color with the existing texture
    COLOR = final_color;
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
