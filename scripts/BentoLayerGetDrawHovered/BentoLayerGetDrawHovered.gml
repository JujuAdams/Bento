// Feather disable all

/// Returns the drawn-hovered element for a layer. This value will be the same as
/// `BentoLayerGetDrawHovered()` unless `BENTO_MOUSE_DRAW_HOVER_PERSISTS` has been set to `true`.
/// 
/// N.B. You should generally not use this function. Instead, please use `BentoLayerGetHovered()`
///      unless you specifically need to separate hovered from drawn-hovered.
/// 
/// If no layer can be found or no element is drawn-hovered, this function will return `BENTO_NO_ELEMENT`.
/// 
/// @param [layerOrName]
/// @param [environmentOrName]

function BentoLayerGetDrawHovered(_layerName = undefined, _environmentName = undefined)
{
    with(__BentoLayerSeek(_layerName, _environmentName))
    {
        return __hoverElementDraw;
    }
    
    return BENTO_NO_ELEMENT;
}