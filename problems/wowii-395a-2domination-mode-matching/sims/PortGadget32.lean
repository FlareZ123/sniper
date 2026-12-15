import Std
set_option maxRecDepth 8192
set_option maxHeartbeats 0

namespace PortGadget32

-- Vertices 0,1=p1,p2; 2,3=q1,q2; 4=u; 5=v;
-- 6=x; 7=y; 8=z (the only allowed external port).
def edges : List (Nat × Nat) :=
  [(0,2),(0,3),(1,2),(1,3),(4,0),(4,1),(5,2),(5,3),
   (4,6),(6,8),(8,7),(7,5)]

def adj (i j : Nat) : Bool :=
  edges.any fun e => (e.1 == i && e.2 == j) || (e.2 == i && e.1 == j)

def count (s : Nat) : Nat := ((List.range 9).filter fun i => s.testBit i).length

def neighbors (s i : Nat) : Nat :=
  ((List.range 9).filter fun j => s.testBit j && adj i j).length

def relaxed (s : Nat) : Bool :=
  (List.range 8).all fun i => s.testBit i || decide (2 ≤ neighbors s i)

-- All 512 local subsets: we deliberately impose no condition on z.
theorem localCertificate :
    ((List.range 512).all fun s => !relaxed s || decide (5 ≤ count s)) = true := by decide

theorem localLower (s : Nat) (hs : s < 512) (h : relaxed s = true) :
    5 ≤ count s := by
  have hm : s ∈ List.range 512 := List.mem_range.mpr hs
  have ha := List.all_eq_true.mp localCertificate s hm
  simp [h] at ha
  exact ha

-- Explicit 5-sets with the port selected and with the port omitted.
theorem portIn : relaxed 307 = true ∧ count 307 = 5 ∧ (307 : Nat).testBit 8 = true := by decide
-- 0,1,2,6,7 = 199; the omitted port has x and y selected.
theorem portOut : relaxed 199 = true ∧ count 199 = 5 ∧ neighbors 199 8 = 2 := by decide

theorem arithmetic395a (t L : Nat) (ht : 2 ≤ t) :
    L + 4*t + 1 < L + 5*t := by omega

theorem arithmetic392e (t : Nat) (ht : 2 ≤ t) :
    (4*t+1)+1 < 5*t+1 := by omega

#print axioms localCertificate
#print axioms localLower
#print axioms portIn
#print axioms portOut
#print axioms arithmetic395a
#print axioms arithmetic392e
end PortGadget32
