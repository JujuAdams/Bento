// Feather disable all

/// Pops an entry off of the draw event scissor stack. This will set GPU state.

function __BentoDrawScissorPop()
{
    static _scissorStack = __BentoSystem().__scissorStack;
    
    if (BentoExists(__layer.__hoverElementDraw))
    {
        var _drawElementVars = __layer.__hoverElementDraw.BENTO_VARS;
        if (_drawElementVars.__scissorParent == self)
        {
            _drawElementVars.__eventDrawHover();
        }
    }
    
    array_pop(_scissorStack);
    var _scissor = _scissorStack[array_length(_scissorStack)-1];
    __BentoScissorSetGPU(_scissor.x, _scissor.y, _scissor.w, _scissor.h);
}