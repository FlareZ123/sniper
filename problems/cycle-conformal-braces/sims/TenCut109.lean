import Lean

/-! Arithmetic identities for ten-cut cyclability proof.
No graph theory is formalized here. -/
namespace TenCut109

theorem evenBalance (a b m f : Int) (hk : a + b = 2*m)
    (h1 : a + f ≥ m) (h2 : b - f ≥ m) : f = m-a := by omega

theorem cycleCapacity (a m f x y : Int) (hf : f = m-a)
    (h : f - (y-x) ≥ -(a-x)) : y ≤ m := by omega
theorem privateCapacity (a m f x y : Int) (hf : f = m-a)
    (h : f - (y-x) ≥ -(a-x-1)) : y ≤ m-1 := by omega

theorem mixedCapacity (a m f e jA jB tA : Int)
    (hf : f = m-a)
    (h : f - (jB-jA+1-e) ≥ -(a-e-jA-tA)) : jB+tA ≤ m-1 := by omega
theorem mixedCapacitySymm (b m f e jA jB tB : Int)
    (hf : f = b-m)
    (h : f - (jB-jA+1-e) ≤ b-(2-e)-jB-tB) : jA+tB ≤ m-1 := by omega

theorem twoBearing (L eps z x y : Int)
    (hx : x ≥ L+eps-z) (hy : y ≥ L+eps-z)
    (hs : x+y ≤ L) : 2*(L+eps-z) ≤ L := by omega

theorem isolatedPorts (q eps z dp : Int)
    (h : q+eps ≤ z-dp) : q+eps+dp ≤ z := by omega

theorem shortRouteLabels (r x y : Int) (hr : 3 ≤ r)
    (hx : r-1 ≤ x) (hy : r-1 ≤ y) (hs : x+y ≤ r) : False := by omega

theorem shoreSize (n k d : Int) (h : 2*d ≤ n+k) (hk : k = 10)
    (hd : 13 ≤ d) : 16 ≤ n := by omega

theorem tenCutClosure (j : Int) (h : 5 ≤ j) (hcap : j ≤ 4) : False := by omega

end TenCut109
#print axioms TenCut109.evenBalance
#print axioms TenCut109.cycleCapacity
#print axioms TenCut109.privateCapacity
#print axioms TenCut109.mixedCapacity
#print axioms TenCut109.mixedCapacitySymm
#print axioms TenCut109.twoBearing
#print axioms TenCut109.isolatedPorts
#print axioms TenCut109.shortRouteLabels
#print axioms TenCut109.shoreSize
#print axioms TenCut109.tenCutClosure
