import Std

namespace PaletteSignedCut85

-- Exact high-bit arithmetic with arbitrary aggregate degree, low-bit, and cut sums.
theorem aggregateHigh (d lo a w p q : Int)
    (hp : w = 2*q+p) (hd : d-lo+2*p = 4*a) :
    (d-lo+4*0+2*w)/4 = a+q := by omega

theorem aggregateWithInternal (d lo a w p q b : Int)
    (hp : w = 2*q+p) (hd : d-lo+2*p = 4*a) :
    (d-lo+4*b+2*w)/4 = a+b+q := by omega

-- A signed cut changes a weight by twice the flagged count.
theorem signedWeight (w f p : Int) :
    (w-2*f-p)/2 = (w-p)/2-f := by omega

-- In a fixed parity sector, toggling a bicycle of even weight changes the
-- high-bit contribution by half its weight minus its overlap.
theorem toggleHalf (w b ov p : Int) (hb : b % 2 = 0) :
    (w+b-2*ov-p)/2-(w-p)/2 = b/2-ov := by omega

theorem toggleWithFlags (w b ov p f g t : Int) (hb : b % 2 = 0) :
    ((w+b-2*ov-p)/2+(f+g-2*t))-((w-p)/2+f) = b/2-ov+g-2*t := by omega

theorem toggleParity (w b ov p f g t : Int) (hb : b % 2 = 0) :
    (((w+b-2*ov-p)/2+(f+g-2*t))-((w-p)/2+f))%2 = (b/2+ov+g)%2 := by omega

-- The radical delta at a single even vertex with the chosen opposite
-- low-bit orientation is exactly one.
theorem singletonEvenVanishing (d p : Int) (hd : d%2=0)
    (hp : p%2=(d/2+1)%2) : (d/2+p)%2=1 := by omega

-- Radical delta is linear for mutually orthogonal bicycles (even overlap).
theorem bicycleDeltaLinear (b c ov x y u v : Int)
    (hb : b%2=0) (hc : c%2=0) (ho : ov%2=0) :
    ((b+c-2*ov)/2+x+y+u+v)%2 = ((b/2+x+u)%2+(c/2+y+v)%2)%2 := by omega

#print axioms aggregateHigh
#print axioms aggregateWithInternal
#print axioms signedWeight
#print axioms toggleHalf
#print axioms toggleWithFlags
#print axioms toggleParity
#print axioms singletonEvenVanishing
#print axioms bicycleDeltaLinear
end PaletteSignedCut85
