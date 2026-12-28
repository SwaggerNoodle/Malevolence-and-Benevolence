#version 450

layout(location = 0) in vec3 in_pos;

layout(location = 1) in vec4 in_model0;
layout(location = 2) in vec4 in_model1;
layout(location = 3) in vec4 in_model2;
layout(location = 4) in vec4 in_model3;

layout(location = 5) in vec3 in_instance_color;

layout(location = 0) out vec3 frag_color;

layout(set = 0, binding = 0) uniform CameraUBO {
	mat4 view_proj;
} ubo;

void main(){
	mat4 model = mat4(
		in_model0,
		in_model1,
		in_model2,
		in_model3
	);

	gl_Position = ubo.view_proj * model * vec4(in_pos, 1.0);
	frag_color = in_instance_color;
}

