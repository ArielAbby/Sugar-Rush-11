function damage_player(_amount)
{
if (obj_game.debug_god == true) return;
if (obj_player.damage_cooldown > 0 || obj_player.rush_timer > 0) return;

 obj_player.hp -= _amount;
 audio_play_sound(snd_damage, 1, false);
 obj_player.damage_cooldown = 90;
 obj_player.combo = 0;
 obj_player.combo_timer = 0;

}