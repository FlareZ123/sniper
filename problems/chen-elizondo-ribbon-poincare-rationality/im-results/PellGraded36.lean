import Std

namespace PellGraded36

def Pell (x y : Int) : Prop := x*x - 2*y*y = 1

theorem step_norm (x y : Int) (h : Pell x y) :
    Pell (3*x+4*y) (2*x+3*y) := by
  unfold Pell at *
  grind

theorem descent_norm (x y : Int) (h : Pell x y) :
    Pell (3*x-4*y) (3*y-2*x) := by
  unfold Pell at *
  grind

theorem step_descent (x y : Int) :
    3*(3*x-4*y)+4*(3*y-2*x) = x ∧
    2*(3*x-4*y)+3*(3*y-2*x) = y := by omega

theorem zero_solution (x : Int) (hx : 0 ≤ x) (h : Pell x 0) : x = 1 := by
  unfold Pell at h
  by_cases he : x = 1
  · exact he
  · exfalso
    by_cases hz : x = 0
    · subst x; grind
    · have h2 : 2 ≤ x := by omega
      have hm : 0 ≤ (x-2)*(x+2) := Int.mul_nonneg (by omega) (by omega)
      grind

theorem no_y_one (x : Int) (hx : 0 ≤ x) (h : Pell x 1) : False := by
  unfold Pell at h
  by_cases h2 : x ≤ 1
  · have hn : 0 ≤ x*(1-x) := Int.mul_nonneg hx (by omega)
    grind
  · have hn : 0 ≤ (x-2)*(x+2) := Int.mul_nonneg (by omega) (by omega)
    grind

theorem descent_positive (x y : Int) (hx : 0 ≤ x) (hy : 0 < y) (h : Pell x y) :
    0 < 3*x-4*y ∧ 0 ≤ 3*y-2*x ∧ 3*y-2*x < y := by
  have hy2 : 2 ≤ y := by
    by_cases hn : 2 ≤ y
    · exact hn
    · exfalso
      have he : y = 1 := by omega
      subst y
      exact no_y_one x hx h
  unfold Pell at h
  have hxy : y < x := by
    by_cases hn : y < x
    · exact hn
    · exfalso
      have hm : 0 ≤ (y-x)*(y+x) := Int.mul_nonneg (by omega) (by omega)
      have hs : 0 ≤ y*y := Int.mul_nonneg (by omega) (by omega)
      grind
  have h2xy : 2*x ≤ 3*y := by
    by_cases hn : 2*x ≤ 3*y
    · exact hn
    · exfalso
      have hsq : 0 ≤ (y-2)*(y+2) := Int.mul_nonneg (by omega) (by omega)
      have hm' : 0 < (2*x-3*y)*(2*x+3*y) := Int.mul_pos (by omega) (by omega)
      grind
  have h3xy : 4*y < 3*x := by
    by_cases hn : 4*y < 3*x
    · exact hn
    · exfalso
      have hm : 0 ≤ (4*y-3*x)*(4*y+3*x) := Int.mul_nonneg (by omega) (by omega)
      have hs : 0 ≤ y*y := Int.mul_nonneg (by omega) (by omega)
      grind
  omega

def orbit : Nat → Int × Int
  | 0 => (1,0)
  | n+1 => let (x,y) := orbit n; (3*x+4*y,2*x+3*y)

theorem orbit_nonneg_norm (n : Nat) :
    0 ≤ (orbit n).1 ∧ 0 ≤ (orbit n).2 ∧ Pell (orbit n).1 (orbit n).2 := by
  induction n with
  | zero => simp [orbit, Pell]
  | succ n ih =>
    simp only [orbit]
    exact ⟨by omega, by omega, step_norm _ _ ih.2.2⟩

theorem orbit_complete (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) (h : Pell x y) :
    ∃ n : Nat, orbit n = (x,y) := by
  by_cases hy0 : y = 0
  · subst y
    have he := zero_solution x hx h
    subst x
    exact ⟨0,rfl⟩
  · have hd := descent_positive x y hx (by omega) h
    have hs := descent_norm x y h
    obtain ⟨n, hn⟩ := orbit_complete (3*x-4*y) (3*y-2*x) (by omega) hd.2.1 hs
    refine ⟨n+1, ?_⟩
    simp only [orbit,hn]
    have he := step_descent x y
    simp only [he.1,he.2]
termination_by y.toNat
decreasing_by omega

theorem orbit_y_increases (n : Nat) : (orbit n).2 < (orbit (n+1)).2 := by
  have hn := orbit_nonneg_norm n
  have hp : 0 < (orbit n).1 := by
    by_cases hz : (orbit n).1 = 0
    · have h := hn.2.2
      unfold Pell at h
      rw [hz] at h
      have hm : 0 ≤ (orbit n).2 * (orbit n).2 := Int.mul_nonneg hn.2.1 hn.2.1
      grind
    · omega
  simp only [orbit]
  omega

def degree (p : Nat) (n : Nat) : Int := 1+(orbit n).1+(Int.ofNat p+1)*(orbit n).2

theorem degree_increases (p n : Nat) : degree p n < degree p (n+1) := by
  have hn := orbit_nonneg_norm n
  have hy := orbit_y_increases n
  unfold degree
  have hx : (orbit n).1 ≤ (orbit (n+1)).1 := by
    simp only [orbit]
    omega
  have hp0 : 0 ≤ Int.ofNat p := Int.natCast_nonneg p
  have hp : 0 < Int.ofNat p+1 := by omega
  have hm : 0 < (Int.ofNat p+1)*((orbit (n+1)).2-(orbit n).2) := Int.mul_pos hp (by omega)
  grind

theorem padded_degree (p : Nat) (z w : Fin p → Int) (x y : Int)
    (h : ∀ i, z i + w i = y) :
    1 + x + y + (List.ofFn (fun i => z i+w i)).sum =
      1+x+(Int.ofNat p+1)*y := by
  have he : List.ofFn (fun i => z i+w i) = List.replicate p y := by
    apply List.ext_getElem
    · simp
    · intro n h1 h2
      simp [h]
  rw [he]
  have hh (n : Nat) : (List.replicate n y).sum = Int.ofNat n * y := by
    induction n with
    | zero => simp
    | succ n ih => simp only [List.replicate_succ,List.sum_cons,ih]; grind
  rw [hh]
  grind

#print axioms step_norm
#print axioms descent_norm
#print axioms step_descent
#print axioms zero_solution
#print axioms no_y_one
#print axioms descent_positive
#print axioms orbit_nonneg_norm
#print axioms orbit_complete
#print axioms orbit_y_increases
#print axioms degree_increases
#print axioms padded_degree
end PellGraded36
