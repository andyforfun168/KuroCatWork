import AppKit

/// Work with AppKit screen points, including displays below/left of the main screen.
/// NSWindow.screen can lag a cross-display drag, so select from actual geometry.
enum PetDisplayGeometry {
    static func screenIndex(for rect: CGRect, frames: [CGRect]) -> Int? {
        guard !frames.isEmpty, rect.width > 0, rect.height > 0,
              [rect.minX,rect.minY,rect.width,rect.height].allSatisfy({$0.isFinite}) else { return nil }
        let center=CGPoint(x:rect.midX,y:rect.midY)
        return frames.indices.max { a,b in
            func score(_ i:Int)->CGFloat {
                let f=frames[i],r=rect.intersection(f)
                let area=r.isNull ? 0:r.width*r.height
                if area>0 {return area+0.001*(f.contains(center) ? 1:0)}
                let dx=max(f.minX-center.x,0,center.x-f.maxX)
                let dy=max(f.minY-center.y,0,center.y-f.maxY)
                return -hypot(dx,dy)
            }
            return score(a)<score(b)
        }
    }
    static func screen(for rect:CGRect)->NSScreen? {
        let screens=NSScreen.screens
        guard let i=screenIndex(for:rect,frames:screens.map{$0.frame}) else{return nil}
        return screens[i]
    }
    static func menuPoint(_ point:CGPoint,frames:[CGRect])->CGPoint {
        guard point.x.isFinite,point.y.isFinite,
              let i=screenIndex(for:CGRect(x:point.x-0.5,y:point.y-0.5,width:1,height:1),frames:frames) else {return point}
        let f=frames[i].insetBy(dx:2,dy:2)
        return CGPoint(x:min(max(point.x,f.minX),f.maxX),y:min(max(point.y,f.minY),f.maxY))
    }
}
