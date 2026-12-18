package flxanimate.motion.easing;

class Linear implements BaseEase
{
	public function new() {}

	public static function easeNone(time:Float, initial:Float, total:Float, duration:Float):Float
	{
		return total * time / duration + initial;
	}

	public function easeIn(time:Float, initial:Float, total:Float, duration:Float):Float
	{
		return easeNone(time, initial, total, duration);
	}

	public function easeOut(time:Float, initial:Float, total:Float, duration:Float):Float
	{
		return easeNone(time, initial, total, duration);
	}

	public function easeInOut(time:Float, initial:Float, total:Float, duration:Float):Float
	{
		return easeNone(time, initial, total, duration);
	}
}
