import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace ParityEntropy11

def full (X Y p S i j : Int) : Prop :=
  0≤i ∧ i<X ∧ 0≤j ∧ j<Y ∧ p≤i+j ∧ i+j≤S-2

def interior (X Y p S x y : Int) : Prop :=
  0<x ∧ x<X ∧ 0<y ∧ y<Y ∧ p<x+y ∧ x+y<S

/-- The two open intervals of possible sum coordinates intersect. -/
theorem interior_sum_overlap (p S i j : Int)
    (width : p+3≤S) (lo : p≤i+j) (hi : i+j≤S-2) :
    max (i+j) (p+1) < min (i+j+2) (S-1) := by omega

/-- The left strip has at most its maximal-sum full square exceptional. -/
theorem left_propagation (X Y p S j : Int)
    (hx : 3≤X) (hj : 1≤j) (hj' : j≤Y-2)
    (hf : full X Y p S 0 j) (hn : j≠S-2) :
    full X Y p S 1 j ∧ interior X Y p S 1 j ∧ interior X Y p S 1 (j+1) := by
  unfold full interior at *
  omega

/-- The right strip has at most its minimal-sum full square exceptional. -/
theorem right_propagation (X Y p S j : Int)
    (hx : 3≤X) (hj : 1≤j) (hj' : j≤Y-2)
    (hf : full X Y p S (X-1) j) (hn : X-1+j≠p) :
    full X Y p S (X-2) j ∧ interior X Y p S (X-1) j ∧ interior X Y p S (X-1) (j+1) := by
  unfold full interior at *
  omega

/-- Interchanging the axes gives the remaining two strips. -/
theorem full_swap (X Y p S i j : Int) : full X Y p S i j ↔ full Y X p S j i := by
  unfold full
  omega

theorem interior_swap (X Y p S i j : Int) : interior X Y p S i j ↔ interior Y X p S j i := by
  unfold interior
  omega

/-- A lower diagonal half-square can only abut a full square across an axial edge
    that is not on the outer rectangle. -/
theorem lower_half_neighbor (X Y p S i j : Int)
    (width : p+3≤S) (hi : 0≤i) (hi' : i+1<X) (hj : 0≤j) (hj' : j<Y)
    (hs : i+j=p-1) : full X Y p S (i+1) j := by
  unfold full
  omega

/-- The corresponding statement for an upper diagonal half-square. -/
theorem upper_half_neighbor (X Y p S i j : Int)
    (width : p+3≤S) (hi : 0<i) (hi' : i<X) (hj : 0≤j) (hj' : j<Y)
    (hs : i+j=S-1) : full X Y p S (i-1) j := by
  unfold full
  omega

/-- A left-strip exception replaces the absent top-left corner square. -/
theorem left_exception (Y S j : Int) (hS : Y≤S) (hj : j≤Y-2)
    (he : j=S-2) : S=Y ∧ j=Y-2 ∧ ¬(Y-1≤S-2) := by omega

/-- A top-strip exception also replaces that corner, and cannot coexist
    with the left-strip exception when the core is nonempty. -/
theorem top_exception (Y p S i : Int) (hp : p≤Y) (hi : 1≤i)
    (he : i+Y-1=p) (width : p+3≤S) : p=Y ∧ i=1 ∧ S≠Y ∧ ¬(p≤Y-1) := by omega

/-- Four exceptional full squares leave at most eight internal plus 16
    neighbouring elementary triangles undetermined. -/
theorem uncertainty_bound (u v : Nat) (hu : u≤4) (hv : v≤4*u) : 2*u+v≤24 := by omega

private theorem sq_mod2 (a : Int) : a*a%2=a%2 := by
  rw [Int.mul_emod]
  have h : a%2=0 ∨ a%2=1 := by omega
  rcases h with h|h <;> simp [h]

/-- Even bottom/interior masses propagate incoming parity one row per column. -/
theorem clip_parity (x y c p : Int) (hk : (2*x*y-c*c-p*p)%2=0) : c%2=p%2 := by
  simp only [Int.sub_emod, Int.emod_emod, sq_mod2] at hk
  have he : 2*x*y%2=0 := by
    simp only [Int.mul_emod, Int.emod_emod]
    simp
  rw [he] at hk
  omega

private theorem sq_residue (a : Int) : a*a%4=0 ∨ a*a%4=1 := by
  rw [Int.mul_emod]
  have h : a%4=0 ∨ a%4=1 ∨ a%4=2 ∨ a%4=3 := by omega
  rcases h with h|h|h|h <;> simp [h] <;> decide

/-- Once the incoming clip is even, no top mass congruent to 2 mod 4 is possible. -/
theorem top_obstruction (a b p : Int) (hp : p%2=0)
    (hk : (a*a-b*b-p*p)%4=2) : False := by
  have h0 : p%4=0 ∨ p%4=2 := by omega
  have hps : p*p%4=0 := by
    rw [Int.mul_emod]
    rcases h0 with h|h <;> simp [h]
  rw [Int.sub_emod, Int.sub_emod, hps] at hk
  have ha := sq_residue a
  have hb := sq_residue b
  omega

/-- Two consecutive gaps in residues 1 or 2 mod 4 cannot be square gaps. -/
theorem square_bridge (a b c : Int)
    (h1 : (a*a-b*b)%4=1 ∨ (a*a-b*b)%4=2)
    (h2 : (b*b-c*c)%4=1 ∨ (b*b-c*c)%4=2) : False := by
  have ha := sq_residue a
  have hb := sq_residue b
  have hc := sq_residue c
  rw [Int.sub_emod] at h1 h2
  omega

/-- Scalar normal-form estimate: the dominant short slot times the sum of
    the other short slots and imbalance is bounded by the mass budget. -/
theorem normal_mass_bound (a b c t R : Int)
    (_ha : 0≤a) (hb : 0≤b) (hc : 0≤c) (ht : 0≤t)
    (hK : t*t+2*t*(a+b+c)+2*(a*b+b*c+c*a)≤2*R) : a*(t+b+c)≤R := by
  have h1 := Int.mul_nonneg ht ht
  have h2 := Int.mul_nonneg ht hb
  have h3 := Int.mul_nonneg ht hc
  have h4 := Int.mul_nonneg hb hc
  simp only [Int.mul_add, Int.mul_assoc] at *
  rw [Int.mul_comm t a, Int.mul_comm c a] at hK
  omega

#print axioms interior_sum_overlap
#print axioms left_propagation
#print axioms right_propagation
#print axioms full_swap
#print axioms interior_swap
#print axioms lower_half_neighbor
#print axioms upper_half_neighbor
#print axioms left_exception
#print axioms top_exception
#print axioms uncertainty_bound
#print axioms clip_parity
#print axioms top_obstruction
#print axioms square_bridge
#print axioms normal_mass_bound
end ParityEntropy11
