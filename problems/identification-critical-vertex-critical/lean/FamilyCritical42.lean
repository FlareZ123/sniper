import Std

namespace FamilyCritical42

-- The exact numerical parameters of the three-block construction.
theorem triple_parameters (r d : Nat) (hr : 5 <= r) (hd : d <= 2) :
    let L := 2*r+1-d
    let q := L/3
    let e := L%3
    let m := q+e/2
    let z := L-q
    1 <= q ∧ m >= q ∧ z >= m+q ∧ z+q = L ∧
    m+d <= r ∧ z-m+d <= r ∧ z >= r+1 ∧ q+d <= r := by
  dsimp
  omega

-- f is the increasing enumeration of the surviving positions 1,...,2r+1.
-- f i is the i-th survivor with 0-based indexing.  Its displacement is at
-- most d; all distinct ordered indices have at least their index separation.
def SurvivorPositions (r d : Nat) (f : Nat → Nat) : Prop :=
  (∀ i, i < 2*r+1-d → i+1 <= f i ∧ f i <= i+1+d) ∧
  (∀ i j, i <= j → j < 2*r+1-d → f i + (j-i) <= f j)

theorem triple_geometry (r d : Nat) (hr : 5 <= r) (hd : d <= 2)
    (f : Nat → Nat) (hf : SurvivorPositions r d f)
    (i : Nat) (hi : i < (2*r+1-d)/3) :
    let L := 2*r+1-d
    let q := L/3
    let e := L%3
    let m := q+e/2
    let z := L-q
    let x := f i
    let y := f (m+i)
    let w := f (z+i)
    1 <= x ∧ x <= r ∧ x < y ∧ y < w ∧
    y <= x+r ∧ w <= y+r ∧ x+r+1 <= w ∧ w <= 2*r+1 := by
  obtain ⟨hq,hm,hz,hend,hmd,hzd,hspan,hqd⟩ := triple_parameters r d hr hd
  dsimp at *
  have hix : i < 2*r+1-d := by omega
  have hiy : (2*r+1-d)/3+(2*r+1-d)%3/2+i < 2*r+1-d := by omega
  have hiw : (2*r+1-d)-(2*r+1-d)/3+i < 2*r+1-d := by omega
  have hx := hf.1 i hix
  have hy := hf.1 ((2*r+1-d)/3+(2*r+1-d)%3/2+i) hiy
  have hw := hf.1 ((2*r+1-d)-(2*r+1-d)/3+i) hiw
  have hxy := hf.2 i ((2*r+1-d)/3+(2*r+1-d)%3/2+i) (by omega) hiy
  have hyw := hf.2 ((2*r+1-d)/3+(2*r+1-d)%3/2+i)
    ((2*r+1-d)-(2*r+1-d)/3+i) (by omega) hiw
  have hxw := hf.2 i ((2*r+1-d)-(2*r+1-d)/3+i) (by omega) hiw
  omega

-- Literal adjacency on the ordinary labels 0,...,3r+1.  On ordered labels
-- a<b, they touch precisely when the direct gap <=r or the wrap gap <=r.
def Adj (r a b : Nat) : Prop :=
  a < 3*r+2 ∧ b < 3*r+2 ∧ a ≠ b ∧
  ((a <= b ∧ (b-a <= r ∨ 2*r+2 <= b-a)) ∨
   (b <= a ∧ (a-b <= r ∨ 2*r+2 <= a-b)))

theorem triple_touches_clique (r x y z s : Nat)
    (hr : 5 <= r) (hs : s <= r)
    (hx : 1 <= x) (hxr : x <= r)
    (hxy : x < y) (hyz : y < z)
    (ha : y <= x+r) (hb : z <= y+r)
    (hc : x+r+1 <= z) (hz : z <= 2*r+1) :
    Adj r (r+x) (r+y) ∧ Adj r (r+y) (r+z) ∧
    (Adj r s (r+x) ∨ Adj r s (r+z)) := by
  unfold Adj
  omega

theorem triple_first_vertices_touch (r x x' : Nat)
    (h : 1 <= x) (h' : 1 <= x') (hx : x <= r) (hx' : x' <= r) (hne : x ≠ x') :
    Adj r (r+x) (r+x') := by
  unfold Adj
  omega

-- The three bands of indices are disjoint, and the index map is injective
-- for each band.  This verifies no repeated vertices in the construction.
theorem triple_index_disjoint (r d i j a b : Nat)
    (hr : 5 <= r) (hd : d <= 2)
    (hi : i < (2*r+1-d)/3) (hj : j < (2*r+1-d)/3)
    (ha : a <= 2) (hb : b <= 2)
    (hneq : i ≠ j ∨ a ≠ b) :
    let L := 2*r+1-d
    let q := L/3
    let e := L%3
    let start := fun k : Nat => if k=0 then 0 else if k=1 then q+e/2 else L-q
    start a+i ≠ start b+j := by
  obtain ⟨hq,hm,hz,hend,_,_,_,_⟩ := triple_parameters r d hr hd
  dsimp at *
  split <;> split <;> (try split) <;> (try split) <;> omega

-- Pigeonhole condition for arbitrary clique minor; if the claimed upper
-- bound is violated there are at least two singleton branches.
theorem enough_singletons (r d t s p : Nat)
    (hr : 5 <= r) (hd : d <= 2) (hs : s+p <= t)
    (hcost : s+2*p+3*(t-s-p) <= 3*r+2-d)
    (ht : (5*r+4-d)/3 < t) : 2 <= s := by omega

theorem branch_bound (r d t s p : Nat)
    (hr : 5 <= r) (hd : d <= 2) (hs : s+p <= t)
    (hcost : s+2*p+3*(t-s-p) <= 3*r+2-d)
    (hp : p+2*s <= 2*r+2) : t <= (5*r+4-d)/3 := by omega

-- The missing-gap charging inequality in the universal cycle-power case.
theorem gap_charge (r d : Nat) (hr : 5 <= r) (hd : 1 <= d) (hdr : d <= r)
    (y x : Int) (hy : -(r : Int) <= y ∧ y <= (d : Int)-(r : Int)-1)
    (hx : (r : Int)+1 <= x ∧ x <= (d : Int)+(r : Int))
    (hedge : 2*(r : Int)+2 <= x-y) :
    let g := y+(r : Int)+1
    1 <= g ∧ g <= (d : Int)-1 ∧
    g-y = (r : Int)+1 ∧ (r : Int)+1 <= x-g ∧ x-g < 2*(r : Int)+2 := by
  dsimp
  omega

-- The Hadwiger formula on the quotient and the simultaneous congruence.
theorem quotient_delta (r : Nat) (hr : 5 <= r) :
    (5*r+4)/3 <= 1+(5*r+2)/3 ∧
    ((5*r+4)/3 < 1+(5*r+2)/3 ↔ r%3=2) := by
  obtain ⟨k,hk⟩ : ∃ k, r=3*k ∨ r=3*k+1 ∨ r=3*k+2 := ⟨r/3, by omega⟩
  rcases hk with h|h|h <;> rw [h] <;> omega

theorem both_critical_congruence (r : Nat) :
    (r%2=1 ∧ r%3=2) ↔ r%6=5 := by omega

theorem independence_and_deletion (r : Nat) (hr : 5 <= r) :
    3*(r+1)>3*r+2 ∧ (3*r+1)/2>r ∧
    (((3*r+2)+1)/2 > ((3*r+1)+1)/2 ↔ r%2=1) := by omega

theorem deleted_minor_count (r d : Nat) (hr : 5 <= r) (hd : d <= 2) :
    r+1+(2*r+1-d)/3=(5*r+4-d)/3 := by omega

#print axioms deleted_minor_count
#print axioms triple_parameters
#print axioms triple_geometry
#print axioms triple_touches_clique
#print axioms triple_first_vertices_touch
#print axioms triple_index_disjoint
#print axioms enough_singletons
#print axioms branch_bound
#print axioms gap_charge
#print axioms quotient_delta
#print axioms both_critical_congruence
#print axioms independence_and_deletion
end FamilyCritical42
