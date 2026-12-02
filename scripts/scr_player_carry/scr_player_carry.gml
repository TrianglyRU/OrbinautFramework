/// @self obj_player
function scr_player_carry()
{
	if player_type != PLAYER.TAILS
	{
		return;
	}
	
	if carry_cooldown > 0
	{
		carry_cooldown--;
		return;
	}
	
	if carry_target == noone
	{
		if action != ACTION.FLIGHT
		{
			return;
		}

		FOR_EACH_PLAYER
		{
			if _p == player_index
			{
				continue;
			}
			
			var _player = player_get(_p);
			
			if _player.action != ACTION.NONE || _player.state != PLAYER_STATE.DEFAULT
			{
				continue;
			}
			
			var _dist_x = floor(_player.x) - floor(x);
			var _dist_y = floor(_player.y) - floor(y);
			
			if abs(_dist_x) < 16 && _dist_y >= 32 && _dist_y < 48
			{
				carry_target = _player;
				carry_target.reset_substate();
				carry_target.state = PLAYER_STATE.MANUAL;
				carry_target.animation = ANIM.GRAB;
				
				audio_sfx_play(snd_grab);
				_attach_target_to_tails();
				
				with _player
				{
					scr_player_collision_air_regular();
				}
				
				break;
			}	
		}
	}
	
	// If target's state was forcibly changed, they probably got hit or landed; clear carry
	else if carry_target.state != PLAYER_STATE.MANUAL
	{
		reset_carry_flags();
	}
	
	// If the target's current position (before update) doesn't match the position manually set last frame, they were probably pushed by an object; clear carry
	else if floor(carry_target.x) != floor(carry_target_x) || floor(carry_target.y) != floor(carry_target_y)
	{
		free_carry_target();
		reset_carry_flags();
	}
	
	else if carry_target.input_press_action_any()
	{
		carry_target.state = PLAYER_STATE.DEFAULT;
		carry_target.is_jumping = true;
		carry_target.action = ACTION.NONE;
		carry_target.animation = ANIM.SPIN;
		carry_target.radius_x = carry_target.radius_x_spin;
		carry_target.radius_y = carry_target.radius_y_spin;
		carry_target.vel_y = carry_target.jump_min_vel;
		
		var _input_down = carry_target.input_down;
		
		if _input_down.left
		{
			carry_target.vel_x = -2;
		}
		else if _input_down.right
		{
			carry_target.vel_x = 2;
		}
		
		carry_target = noone;
		carry_cooldown = 18;
		
		audio_sfx_play(snd_jump);
	}
	else
	{
		_attach_target_to_tails();
		
		with carry_target
		{
			scr_player_collision_air_regular();
		}
	}
}

/// @self scr_player_carry
function _attach_target_to_tails()
{
	var _target_x = x;
	var _target_y = y + 28;
	
	carry_target_x = _target_x;
	carry_target_y = _target_y;
	
	carry_target.x = carry_target_x;
	carry_target.y = carry_target_y;
	carry_target.image_xscale = facing;
	carry_target.facing = facing;
	carry_target.vel_x = vel_x;
	carry_target.vel_y = vel_y;
}