// Feather disable all

/// Returns whether the element will be drawn as hovered. This function will return the same value
/// as `BentoCursorGetHover()` unless `BENTO_MOUSE_DRAW_HOVER_PERSISTS` is set to `true`.
/// 
/// N.B. You should generally not use this function. Instead, please use `BentoCursorGetHover()`
///      unless you specifically need to separate hovered from drawn-hovered.
/// 
/// @param [element=self]

function BentoCursorGetDrawHover(_element = self)
{
    with(__BentoGetVars(_element))
    {
        if ((__hoverState & __BENTO_STATE_START) > 0)
        {
            return true;
        }
        
        if (__layer.__hoverElementDraw == _element)
        {
            return true;
        }
    }
    
    return false;
}