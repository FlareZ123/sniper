import Std

namespace ThresholdSource10

/-- The four creation blocks, with indices internal to each. -/
inductive Vertex (a b c t : Nat) where
  | A : Fin a → Vertex a b c t
  | B : Fin b → Vertex a b c t
  | C : Fin c → Vertex a b c t
  | T : Fin t → Vertex a b c t
  deriving DecidableEq

variable {a b c t : Nat}

/-- An edge exists precisely when the later vertex dominates; in a
  dominating block all distinct vertices are adjacent. -/
def adj : Vertex a b c t → Vertex a b c t → Bool
  | .A _, .A _ => false
  | .A _, .B _ => true
  | .A _, .C _ => false
  | .A _, .T _ => true
  | .B _, .A _ => true
  | .B i, .B j => decide (i ≠ j)
  | .B _, .C _ => false
  | .B _, .T _ => true
  | .C _, .A _ => false
  | .C _, .B _ => false
  | .C _, .C _ => false
  | .C _, .T _ => true
  | .T _, .A _ => true
  | .T _, .B _ => true
  | .T _, .C _ => true
  | .T i, .T j => decide (i ≠ j)

def dist (u v : Vertex a b c t) : Nat :=
  if u = v then 0 else if adj u v then 1 else 2

def ecc : Vertex a b c t → Nat
  | .T _ => 1
  | _ => 2

/-- Intended literal MAX convention, not the standard MIN matrix. -/
def eccMax (u v : Vertex a b c t) : Nat :=
  if dist u v = max (ecc u) (ecc v) then dist u v else 0

/-- The block matrix reconstructed from the creation graph. -/
def expected : Vertex a b c t → Vertex a b c t → Nat
  | .A i, .A j => if i = j then 0 else 2
  | .A _, .C _ => 2
  | .C _, .A _ => 2
  | .B _, .C _ => 2
  | .C _, .B _ => 2
  | .C i, .C j => if i = j then 0 else 2
  | .T i, .T j => if i = j then 0 else 1
  | _, _ => 0

theorem adj_symm (u v : Vertex a b c t) : adj u v = adj v u := by
  cases u <;> cases v <;> simp [adj, ne_comm]

theorem adj_irrefl (u : Vertex a b c t) : adj u u = false := by
  cases u <;> simp [adj]

theorem nonadjacent_two_step (ht : 0 < t) (u v : Vertex a b c t)
    (hne : u ≠ v) (hn : adj u v = false) :
    ∃ w, adj u w = true ∧ adj w v = true := by
  refine ⟨.T ⟨0, ht⟩, ?_⟩
  cases u <;> cases v <;> simp_all [adj]

/-- Distance is the shortest possible walk length, since a distinct
    nonadjacent pair has a two-edge walk, and cannot have a 0- or 1-edge walk. -/
theorem distance_certificate (ht : 0 < t) (u v : Vertex a b c t) :
    (dist u v = 0 ↔ u = v) ∧
    (dist u v = 1 ↔ adj u v = true) ∧
    (dist u v = 2 ↔ u ≠ v ∧ adj u v = false) ∧
    (dist u v = 2 → ∃ w, adj u w = true ∧ adj w v = true) := by
  by_cases h : u = v
  · subst v
    simp [dist, adj_irrefl]
  · cases hA : adj u v
    · simp [dist, h, hA, nonadjacent_two_step ht u v h hA]
    · simp [dist, h, hA]

theorem ecc_upper (u v : Vertex a b c t) : dist u v ≤ ecc u := by
  cases u <;> cases v <;> simp [dist, adj, ecc] <;> split <;> simp_all

theorem ecc_attained (ha : 0 < a) (hc : 0 < c) (u : Vertex a b c t) :
    ∃ v, dist u v = ecc u := by
  cases u with
  | A i => exact ⟨.C ⟨0,hc⟩, by simp [dist, adj, ecc]⟩
  | B i => exact ⟨.C ⟨0,hc⟩, by simp [dist, adj, ecc]⟩
  | C i => exact ⟨.A ⟨0,ha⟩, by simp [dist, adj, ecc]⟩
  | T i => exact ⟨.A ⟨0,ha⟩, by simp [dist, adj, ecc]⟩

theorem max_matrix_exact (u v : Vertex a b c t) :
    eccMax u v = expected u v := by
  cases u <;> cases v <;> simp [eccMax, dist, ecc, adj, expected] <;>
    split <;> simp_all

/-- A direct polynomial identity for the three-block quotient determinant.
    A = first run minus one. -/
theorem cubic (A b c x : Int) :
    (x-A) * (x*(x-c+1)-b*c) - (A+1)*c*x =
    x*(x+1)*(x-A-c)-b*c*(x-A) := by
  grind

/-- Independent coefficient and evaluation certificates for the literal cubic. -/
def f (A b c x : Int) : Int := x*(x+1)*(x-A-c)-b*c*(x-A)

theorem sign_values (A b c : Int) :
    f A b c (-1) = b*c*(A+1) ∧ f A b c 0 = A*b*c ∧
    f A b c A = -A*(A+1)*c ∧ f A b c (A+c) = -b*c*c := by
  simp [f]
  grind

theorem first_root_relation (s u b c : Int) :
    f (s+u) b c s = u*b*c-s*(s+1)*(u+c) := by
  unfold f
  grind

theorem second_product_gap (s u v c : Int) :
    u*(s+u+c+v)*(s+v+1) - (s+u)*(s+1)*(u+c) =
      u*v*(2*s+u+v+c+1)-c*s*(s+1) := by grind

theorem factor_sufficient (s u v c b x : Int)
    (hg : c*s*(s+1) = u*v*(2*s+u+v+c+1))
    (hb : b*u*c = s*(s+1)*(u+c)) (hu : u ≠ 0) :
    f (s+u) b c x = (x-s)*(x-(s+u+c+v))*(x+s+v+1) := by
  have h : u*(f (s+u) b c x-(x-s)*(x-(s+u+c+v))*(x+s+v+1)) = 0 := by
    unfold f
    grind
  rcases Int.mul_eq_zero.mp h with h | h
  · contradiction
  · omega

theorem a_one_factor (q b c x : Int)
    (h : c*(b+1) = q*(q+c-1)) :
    f 0 b c x = x*(x+q)*(x-(q+c-1)) := by
  unfold f
  grind

theorem corrected_example (x : Int) :
    f 6 5 12 x = (x-20)*(x-3)*(x+6) := by
  unfold f
  grind

theorem bad_residues (r : Fin 11) : f 6 5 6 (Int.ofNat r.val) % 11 ≠ 0 := by
  decide +revert

theorem bad_example_all_int (x : Int) : f 6 5 6 x ≠ 0 := by
  have hn : 0 ≤ x % 11 := Int.emod_nonneg x (by decide)
  have hlt : x % 11 < 11 := Int.emod_lt_of_pos x (by decide)
  let r : Fin 11 := ⟨(x % 11).toNat, by omega⟩
  have hr : (Int.ofNat r.val) = x % 11 := Int.toNat_of_nonneg hn
  have hbad := bad_residues r
  rw [hr] at hbad
  have hmod : f 6 5 6 x % 11 = f 6 5 6 (x % 11) % 11 := by
    unfold f
    simp only [Int.sub_emod, Int.mul_emod, Int.add_emod, Int.emod_emod]
  intro hx
  rw [hx] at hmod
  exact hbad hmod.symm

/-- The gap equation is exactly an integral conic, with the displayed
    change of variables valid for all integers. -/
theorem pell_identity (s u v c : Int) :
    let Z := v * (2*(s+u+1)+v+c-1)
    let Y := 2*s+v+1
    Z*Z - v*(v+c)*Y*Y - v*c*(v*(v+c)-1) =
      4*v*(u*v*(2*s+u+v+c+1)-c*s*(s+1)) := by
  dsimp
  grind

theorem reconstruct_parameters (s u v c : Int) :
    let X := 2*(s+u+1)+v+c-1
    let Y := 2*s+v+1
    X - v - c + 1 = 2*(s+u+1) ∧
    Y - v - 1 = 2*s ∧
    X - Y - c = 2*u := by
  dsimp
  omega

theorem b_congruence (s u v c b : Int)
    (hg : c*s*(s+1) = u*v*(2*s+u+v+c+1))
    (hb : b*u*c = s*(s+1)*(u+c)) (hu : u ≠ 0) :
    b*c*c = v*(2*s+u+v+c+1)*(u+c) := by
  have h : u*(b*c*c - v*(2*s+u+v+c+1)*(u+c)) = 0 := by
    grind
  rcases Int.mul_eq_zero.mp h with h | h
  · contradiction
  · omega

theorem b_congruence_converse (s u v c b : Int)
    (hg : c*s*(s+1) = u*v*(2*s+u+v+c+1))
    (hb : b*c*c = v*(2*s+u+v+c+1)*(u+c)) (hc : c ≠ 0) :
    b*u*c = s*(s+1)*(u+c) := by
  have h : c*(b*u*c - s*(s+1)*(u+c)) = 0 := by grind
  rcases Int.mul_eq_zero.mp h with h | h
  · contradiction
  · omega

/-- Exact seed for v=1. It is not a positive parameter solution, but
    Pell translation preserving congruences makes s,u positive. -/
theorem seed_one (c : Int) :
    c*c - (c+1)*0*0 = c*((c+1)-1) ∧
    1*(2*(-1)+0+1+c+1)*(0+c) = 1*c*c := by grind

/-- v=c gives a seed for every c, and D=2c^2 is nonsquare when c>0. -/
theorem seed_c (c : Int) :
    (c*(2*c-1))*(c*(2*c-1)) - (2*c*c)*(c-1)*(c-1) = c*c*(2*c*c-1) ∧
    c*(2*(-1)+0+c+c+1)*(0+c) = (2*c-1)*c*c := by grind

theorem pell_step (D K p q Z Y : Int)
    (hu : p*p-D*q*q=1) (h : Z*Z-D*Y*Y=K) :
    (p*Z+D*q*Y)*(p*Z+D*q*Y)-D*(q*Z+p*Y)*(q*Z+p*Y)=K := by
  have hprod :
      (p*Z+D*q*Y)*(p*Z+D*q*Y)-D*(q*Z+p*Y)*(q*Z+p*Y) =
        (p*p-D*q*q)*(Z*Z-D*Y*Y) := by grind
  rw [hprod, hu, h]
  simp

theorem growth_gap (s u v c : Int)
    (hs : 0 < s) (hu : 0 < u) (hv : 0 < v) (hc : 0 < c)
    (hg : c*s*(s+1) = u*v*(2*s+u+v+c+1)) :
    v*(s+u)*(s+u) < (v+c)*s*(s+1) := by
  have he : (v+c)*s*(s+1) - v*(s+u)*(s+u) =
      v*s + u*v*(v+c+1) := by grind
  have h1 : 0 < v*s := Int.mul_pos hv hs
  have h2 : 0 < u*v*(v+c+1) := Int.mul_pos (Int.mul_pos hu hv) (by omega)
  omega

theorem growth_lower (s u v c b : Int)
    (hs : 0 < s) (hu : 0 < u) (hv : 0 < v) (hc : 0 < c)
    (hg : c*s*(s+1) = u*v*(2*s+u+v+c+1))
    (hb : b*u*c = s*(s+1)*(u+c)) :
    c*(v+c)*b > v*(s+u)*(s+u) := by
  have he : u*(b*c-s*(s+1)) = c*s*(s+1) := by grind
  have hpos : 0 < c*s*(s+1) := Int.mul_pos (Int.mul_pos hc hs) (by omega)
  have h1 : 0 < b*c-s*(s+1) := by
    by_cases hpos' : 0 < b*c-s*(s+1)
    · exact hpos'
    · have hn : b*c-s*(s+1) ≤ 0 := by omega
      have hnp := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt hu) hn
      omega
  have h2 : 0 < (v+c)*(b*c-s*(s+1)) := Int.mul_pos (by omega) h1
  have h3 : c*(v+c)*b - (v+c)*s*(s+1) = (v+c)*(b*c-s*(s+1)) := by grind
  have h4 := growth_gap s u v c hs hu hv hc hg
  omega

#print axioms adj_symm
#print axioms adj_irrefl
#print axioms nonadjacent_two_step
#print axioms distance_certificate
#print axioms ecc_upper
#print axioms ecc_attained
#print axioms max_matrix_exact
#print axioms cubic
#print axioms sign_values
#print axioms first_root_relation
#print axioms second_product_gap
#print axioms factor_sufficient
#print axioms a_one_factor
#print axioms corrected_example
#print axioms bad_residues
#print axioms bad_example_all_int
#print axioms pell_identity
#print axioms reconstruct_parameters
#print axioms b_congruence
#print axioms b_congruence_converse
#print axioms seed_one
#print axioms seed_c
#print axioms pell_step
#print axioms growth_gap
#print axioms growth_lower

end ThresholdSource10
