package flxanimate.motion.easing;

/**
 * The template to create your own easing methods.
 */
interface BaseEase
{
	function easeIn(time:Float, initial:Float, total:Float, duration:Float):Float;
	function easeOut(time:Float, initial:Float, total:Float, duration:Float):Float;
	function easeInOut(time:Float, initial:Float, total:Float, duration:Float):Float;
}
