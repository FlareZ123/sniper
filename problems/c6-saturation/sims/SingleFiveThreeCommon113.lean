import Std
namespace SingleFiveThreeCommon113
set_option maxRecDepth 20000
set_option maxHeartbeats 0
-- Vertices 0,1 are the nonadjacent ear endpoints; 2,3,4 induce P3.
def Adj (u v : Fin 5) : Prop :=
  (u.val < 2 ∧ v.val >= 2) ∨ (v.val < 2 ∧ u.val >= 2) ∨
  (u.val = 2 ∧ v.val = 3) ∨ (u.val = 3 ∧ v.val = 2) ∨
  (u.val = 3 ∧ v.val = 4) ∨ (u.val = 4 ∧ v.val = 3)
instance (u v : Fin 5) : Decidable (Adj u v) := by unfold Adj; infer_instance
def path (u v : Fin 5) (k : Fin 3) (a b c : Fin 5) : List (Fin 5) :=
  if k.val = 0 then [u,a,v] else if k.val=1 then [u,a,b,v] else [u,a,b,c,v]
def good (u v : Fin 5) (k : Fin 3) (a b c : Fin 5) : Prop :=
  let p := path u v k a b c
  p.Nodup ∧ p.head? = some u ∧ p.getLast? = some v ∧ p.length = k.val+3 ∧
  (p.zip p.tail).all (fun (x,y) => decide (Adj x y)) = true
instance (u v : Fin 5) (k : Fin 3) (a b c : Fin 5) : Decidable (good u v k a b c) := by unfold good; infer_instance
theorem anchor_paths : ∀ u v : Fin 5, u ≠ v → ∀ k : Fin 3,
    ∃ a b c : Fin 5, good u v k a b c := by decide
-- K5 with the two edges 0-1 and 0-4 removed. Only the universal pair 2,3
-- lacks a length-four path; all distinct pairs have lengths two and three.
def Adj2 (u v : Fin 5) : Prop :=
  u ≠ v ∧ ¬((u.val=0 ∧ (v.val=1 ∨ v.val=4)) ∨
    (v.val=0 ∧ (u.val=1 ∨ u.val=4)))
instance (u v : Fin 5) : Decidable (Adj2 u v) := by unfold Adj2; infer_instance
def good2 (u v : Fin 5) (k : Fin 3) (a b c : Fin 5) : Prop :=
  let p := path u v k a b c
  p.Nodup ∧ p.head? = some u ∧ p.getLast? = some v ∧ p.length = k.val+3 ∧
  (p.zip p.tail).all (fun (x,y) => decide (Adj2 x y)) = true
instance (u v : Fin 5) (k : Fin 3) (a b c : Fin 5) : Decidable (good2 u v k a b c) := by unfold good2; infer_instance
theorem anchor_paths2 : ∀ u v : Fin 5, u ≠ v → ∀ k : Fin 3,
    ¬(k.val=2 ∧ ((u.val=2 ∧ v.val=3) ∨ (u.val=3 ∧ v.val=2))) →
    ∃ a b c : Fin 5, good2 u v k a b c := by decide
-- Charges scaled by two. a=number of A neighbors, b=B neighbors, c=C neighbors.
theorem hub_color_b (a b c : Int) (ha : a >= 1) (hd : a+b+c >= 3) :
    4*a+3*b+4*c-8-b-2*c >= 0 := by omega
theorem other_color_b (a b c l : Int) (ha : a >= 1) (hl : l <= 1)
    (hc : c >= 0) (hd : a+b+c >= 3) (h : a+b+c >= 4 ∨ a+c-l >= 1) :
    4*a-2*l+3*b+4*c-8-b >= 0 := by omega
theorem c_charge (b c paid : Int) (hb : b >= 2) (hc : c >= 0) (hp : paid >= 2) :
    2*b+3*c-8+2*paid >= 0 := by omega
theorem a_donor (r p : Int) (h : p <= r-1) : 2*r-2-2*p >= 0 := by omega
theorem final_defect (D D0 leaves exceptions : Int) (h0 : D0 >= 6)
    (hl : leaves <= 3) (he : exceptions <= 3)
    (h : 2*D >= 2*D0-2*leaves-exceptions) : D >= 2 := by omega
end SingleFiveThreeCommon113
#print axioms SingleFiveThreeCommon113.anchor_paths
#print axioms SingleFiveThreeCommon113.anchor_paths2
#print axioms SingleFiveThreeCommon113.hub_color_b
#print axioms SingleFiveThreeCommon113.other_color_b
#print axioms SingleFiveThreeCommon113.c_charge
#print axioms SingleFiveThreeCommon113.a_donor
#print axioms SingleFiveThreeCommon113.final_defect
