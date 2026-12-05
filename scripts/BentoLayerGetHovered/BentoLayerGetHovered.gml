// Feather disable all

/// Returns the hovered element for a layer. If no layer can be found or no element is hovered,
/// this function will return `BENTO_NO_ELEMENT`.
/// 
/// @param [layerOrName]
/// @param [environmentOrName]

function BentoLayerGetHovered(_layerName = undefined, _environmentName = undefined)
{
    with(__BentoLayerSeek(_layerName, _environmentName))
    {
        return __hoverElement;
    }
    
    return BENTO_NO_ELEMENT;
}