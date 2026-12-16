import Lean

/-! A degree-theoretic Markov descent. `DegreeData` explicitly records the
properties of F_3[t] used; the analytic manuscript proves that its usual
polynomial degree and evaluation at zero instantiate all the fields. -/
namespace MarkovResidue95
open Lean.Grind

structure DegreeData (R : Type) [CommRing R] where
  deg : R → Nat
  ev : R → Fin 3
  deg_zero : deg 0 = 0
  deg_add_le : ∀ a b, deg (a + b) ≤ max (deg a) (deg b)
  deg_mul : ∀ a b, a ≠ 0 → b ≠ 0 → deg (a * b) = deg a + deg b
  mul_ne_zero : ∀ a b : R, a ≠ 0 → b ≠ 0 → a * b ≠ 0
  positive_of_ev_zero : ∀ a, ev a = 0 → a ≠ 0 → 0 < deg a
  ev_zero : ev 0 = 0
  ev_one : ev 1 = 1
  ev_add : ∀ a b, ev (a + b) = ev a + ev b
  ev_sub : ∀ a b, ev (a - b) = ev a - ev b
  ev_mul : ∀ a b, ev (a * b) = ev a * ev b
  anisotropic : ∀ a b : R, a * a + b * b = 0 → a = 0 ∧ b = 0

variable {R : Type} [CommRing R]

def Markov (a b c : R) : Prop := a*a + b*b + c*c = a*b*c

theorem markov_perm12 {a b c : R} (h : Markov a b c) : Markov b a c := by
  unfold Markov at *
  grind

theorem markov_perm13 {a b c : R} (h : Markov a b c) : Markov c b a := by
  unfold Markov at *
  grind

theorem vieta {a b c : R} (h : Markov a b c) :
    a * (b*c-a) = b*b+c*c ∧ Markov (b*c-a) b c := by
  unfold Markov at *
  constructor <;> grind

theorem square_pair_bound (D : DegreeData R) (a b : R) :
    D.deg (a*a+b*b) ≤ 2 * max (D.deg a) (D.deg b) := by
  have ds (x : R) : D.deg (x*x) = 2 * D.deg x := by
    by_cases h : x = 0
    · subst x
      simp [Semiring.zero_mul, D.deg_zero]
    · rw [D.deg_mul x x h h]
      omega
  have h := D.deg_add_le (a*a) (b*b)
  rw [ds a, ds b] at h
  omega

theorem square_triple_bound (D : DegreeData R) (a b c : R)
    (hab : D.deg b ≤ D.deg a) (hac : D.deg c ≤ D.deg a) :
    D.deg (a*a+b*b+c*c) ≤ 2 * D.deg a := by
  have h1 := square_pair_bound D a b
  have hc : D.deg (c*c) = 2 * D.deg c := by
    by_cases h : c = 0
    · subst c
      simp [Semiring.zero_mul, D.deg_zero]
    · rw [D.deg_mul c c h h]
      omega
  have h2 := D.deg_add_le (a*a+b*b) (c*c)
  omega

theorem markov_zero_descent (D : DegreeData R) (a b c : R)
    (ha : D.ev a = 0) (hb : D.ev b = 0) (hc : D.ev c = 0)
    (h : Markov a b c) : a = 0 ∧ b = 0 ∧ c = 0 := by
  have aux (n : Nat) : ∀ a b c : R,
      D.deg a + D.deg b + D.deg c = n →
      D.ev a = 0 → D.ev b = 0 → D.ev c = 0 →
      Markov a b c → a = 0 ∧ b = 0 ∧ c = 0 := by
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro a b c hn ha hb hc hm
      by_cases za : a = 0
      · have hbc : b*b+c*c = 0 := by
          unfold Markov at hm
          grind
        exact ⟨za, D.anisotropic b c hbc⟩
      by_cases zb : b = 0
      · have hac : a*a+c*c = 0 := by
          unfold Markov at hm
          grind
        obtain ⟨h0,h1⟩ := D.anisotropic a c hac
        exact ⟨h0,zb,h1⟩
      by_cases zc : c = 0
      · have hab : a*a+b*b = 0 := by
          unfold Markov at hm
          grind
        obtain ⟨h0,h1⟩ := D.anisotropic a b hab
        exact ⟨h0,h1,zc⟩
      -- It is enough to produce a smaller triple after jumping a maximal coordinate.
      have jump (x y z : R) (ex : D.ev x = 0) (ey : D.ev y = 0) (ez : D.ev z = 0)
          (nx : x ≠ 0) (ny : y ≠ 0) (nz : z ≠ 0)
          (hy : D.deg y ≤ D.deg x) (hz : D.deg z ≤ D.deg x)
          (hn' : D.deg x + D.deg y + D.deg z = n)
          (hm' : Markov x y z) : False := by
        have px := D.positive_of_ev_zero x ex nx
        have py := D.positive_of_ev_zero y ey ny
        have pz := D.positive_of_ev_zero z ez nz
        have dp := D.deg_mul (x*y) z (D.mul_ne_zero x y nx ny) nz
        rw [D.deg_mul x y nx ny] at dp
        have bd := square_triple_bound D x y z hy hz
        unfold Markov at hm'
        rw [hm', dp] at bd
        have hstrict : max (D.deg y) (D.deg z) < D.deg x := by omega
        obtain ⟨hp,hmnew⟩ := vieta (show Markov x y z from hm')
        let t := y*z-x
        have et : D.ev t = 0 := by
          simp [t, D.ev_sub, D.ev_mul, ex, ey, ez]
        have ht : D.deg t < D.deg x := by
          by_cases hzero : t = 0
          · rw [hzero, D.deg_zero]; omega
          · have hdeg := D.deg_mul x t nx hzero
            have hbound := square_pair_bound D y z
            have heq : x*t = y*y+z*z := hp
            rw [heq] at hdeg
            omega
        have hlt : D.deg t + D.deg y + D.deg z < n := by omega
        have hres := ih _ hlt t y z rfl et ey ez hmnew
        exact ny hres.2.1
      by_cases hba : D.deg b ≤ D.deg a
      · by_cases hca : D.deg c ≤ D.deg a
        · exact False.elim (jump a b c ha hb hc za zb zc hba hca hn hm)
        · exact False.elim (jump c b a hc hb ha zc zb za (by omega) (by omega)
              (by omega) (markov_perm13 hm))
      · by_cases hcb : D.deg c ≤ D.deg b
        · exact False.elim (jump b a c hb ha hc zb za zc (by omega) hcb
              (by omega) (markov_perm12 hm))
        · exact False.elim (jump c b a hc hb ha zc zb za (by omega) (by omega)
              (by omega) (markov_perm13 hm))
  exact aux _ a b c rfl ha hb hc h

variable [IsCharP R 3]

/-- The residue-surface equation is precisely the Markov cubic after this
coordinate change, in any commutative ring of characteristic three. -/
theorem residue_markov_identity (r s z : R) :
    (1+s*s-r*r)*(z*z+s*s-r*r*s*s)+(r*r+1)*(r*r+1) =
    let x := s*s-r*r-1
    let v := z-r*s
    let y := r*s-v
    x*x+y*y+v*v-x*y*v := by
  dsimp
  grind

theorem residue_surface_trivial (D : DegreeData R) (r s z : R)
    (hr : D.ev r = 0) (hs : D.ev s = 1) (hz : D.ev z = 0)
    (h : (1+s*s-r*r)*(z*z+s*s-r*r*s*s)+(r*r+1)*(r*r+1) = 0) :
    r = 0 ∧ s = 1 ∧ z = 0 := by
  let x := s*s-r*r-1
  let v := z-r*s
  let y := r*s-v
  have ex : D.ev x = 0 := by simp [x,D.ev_sub,D.ev_mul,D.ev_one,hr,hs]
  have ev : D.ev v = 0 := by simp [v,D.ev_sub,D.ev_mul,hr,hs,hz]
  have ey : D.ev y = 0 := by simp [y,D.ev_sub,D.ev_mul,hr,hs,ev]
  have hm : Markov x y v := by
    have hi := residue_markov_identity r s z
    change _ = x*x+y*y+v*v-x*y*v at hi
    unfold Markov
    grind
  obtain ⟨hx,hy,hv⟩ := markov_zero_descent D x y v ex ey ev hm
  have hrs : r*s = 0 := by
    dsimp [y] at hy
    grind
  have ns : s ≠ 0 := by
    intro h0
    rw [h0,D.ev_zero] at hs
    contradiction
  have r0 : r = 0 := by
    by_cases rn : r = 0
    · exact rn
    · exact False.elim (D.mul_ne_zero r s rn ns hrs)
  have z0 : z = 0 := by
    dsimp [v] at hv
    grind
  have sq : s*s = 1 := by
    dsimp [x] at hx
    grind
  have hprod : (s-1)*(s+1) = 0 := by grind
  have s1 : s = 1 := by
    by_cases hne : s = 1
    · exact hne
    · have a : s-1 ≠ 0 := by grind
      have b : s+1 ≠ 0 := by
        intro hzero
        have hh := congrArg D.ev hzero
        rw [D.ev_add,D.ev_one,hs,D.ev_zero] at hh
        contradiction
      exact False.elim (D.mul_ne_zero _ _ a b hprod)
  exact ⟨r0,s1,z0⟩

#print axioms markov_perm12
#print axioms markov_perm13
#print axioms vieta
#print axioms square_pair_bound
#print axioms square_triple_bound
#print axioms markov_zero_descent
#print axioms residue_markov_identity
#print axioms residue_surface_trivial
end MarkovResidue95
