import Lean

/- Kernel-checkable arithmetic certificate for tree transmission extremality.
All variables are integers; scores multiplied by 6. No mathlib or native_decide. -/
namespace Transmission

def P6 (n s p : Int) : Int :=
  6*p*s*(n-s-1)-3*(n-1)*p*(p-1)+p*(p-1)*(2*p-1)
def L6 (n s m : Int) : Int :=
  3*(n-2*s-1)*m*(m+1)+m*(m+1)*(2*m+1)
def S6 (n s p m : Int) : Int := P6 n s p - L6 n s m

def gap6 (H nu al be d r u v : Int) : Int :=
  let s := H-d
  let p := r-u
  let m := r-v
  let A := (H-r)*(H-r+nu+al)
  let B := r*(r+nu+be)
  6*s*B - S6 (2*H+nu+1) s p m + 6*A*p - 6*B*m

def ff2 (x : Int) : Int := x*(x-1)
def ff3 (x : Int) : Int := x*(x-1)*(x-2)
theorem ff2_nonneg (x : Int) (hx : 0 ≤ x) : 0 ≤ ff2 x := by
  by_cases h : x=0
  · simp [ff2,h]
  · unfold ff2
    exact Int.mul_nonneg hx (by omega)
theorem ff3_nonneg (x : Int) (hx : 0 ≤ x) : 0 ≤ ff3 x := by
  by_cases h : x=0
  · simp [ff3,h]
  by_cases h' : x=1
  · simp [ff3,h']
  unfold ff3
  exact Int.mul_nonneg (Int.mul_nonneg hx (by omega)) (by omega)

syntax "poly_nonneg" : tactic
macro_rules
  | `(tactic| poly_nonneg) => `(tactic|
  first
  | assumption
  | apply Int.add_nonneg <;> poly_nonneg
  | apply Int.mul_nonneg <;> poly_nonneg
  | apply Int.pow_nonneg <;> poly_nonneg
  | apply ff2_nonneg <;> assumption
  | apply ff3_nonneg <;> assumption
  | omega)

example (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
  0 ≤ 4*x^3 + 6*ff2 y*x + 7*ff3 x := by poly_nonneg
theorem scalar_1_1 (a b c x t : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hx : 0 ≤ x) (ht : 0 ≤ t) :
    0 ≤ gap6 (2*a + 2*b + 2*c + t + 2*x) (0) (0) (1) (a) (a + b + c + x) (a + b) (a + b + c) := by
  have h : gap6 (2*a + 2*b + 2*c + t + 2*x) (0) (0) (1) (a) (a + b + c + x) (a + b) (a + b + c) =
      6*ff3 a + 24*ff2 a*b + 12*ff2 a*c + 6*ff2 a*x + 6*ff2 a*t + 24*ff2 a + 30*a*ff2 b + 24*a*b*c + 12*a*b*x + 12*a*b*t + 72*a*b + 6*a*ff2 c + 24*a*c + 12*a*x + 12*a*t + 12*a + 12*ff3 b + 18*ff2 b*c + 12*ff2 b*x + 6*ff2 b*t + 48*ff2 b + 12*b*ff2 c + 12*b*c*x + 42*b*c + 18*b*x + 12*b*t + 24*b + 4*ff3 c + 6*ff2 c*x + 15*ff2 c + 6*c*x + 6*c := by
    simp only [gap6,S6,P6,L6,ff2,ff3]
    grind
  rw [h]
  poly_nonneg

theorem scalar_1_2 (a b c x t : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hx : 0 ≤ x) (ht : 0 ≤ t) :
    0 ≤ gap6 (2*a + 2*b + 2*c + t + 2*x) (0) (1) (0) (a) (a + b + c + x) (a + b) (a + b + c) := by
  have h : gap6 (2*a + 2*b + 2*c + t + 2*x) (0) (1) (0) (a) (a + b + c + x) (a + b) (a + b + c) =
      6*ff3 a + 24*ff2 a*b + 12*ff2 a*c + 6*ff2 a*x + 6*ff2 a*t + 18*ff2 a + 30*a*ff2 b + 24*a*b*c + 12*a*b*x + 12*a*b*t + 54*a*b + 6*a*ff2 c + 12*a*c + 6*a*x + 6*a*t + 6*a + 12*ff3 b + 18*ff2 b*c + 12*ff2 b*x + 6*ff2 b*t + 36*ff2 b + 12*b*ff2 c + 12*b*c*x + 24*b*c + 6*b*x + 6*b*t + 12*b + 4*ff3 c + 6*ff2 c*x + 9*ff2 c := by
    simp only [gap6,S6,P6,L6,ff2,ff3]
    grind
  rw [h]
  poly_nonneg

theorem scalar_1_3 (a b c x t : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hx : 0 ≤ x) (ht : 0 ≤ t) :
    0 ≤ gap6 (2*a + 2*b + 2*c + t + 2*x) (1) (0) (0) (a) (a + b + c + x) (a + b) (a + b + c) := by
  have h : gap6 (2*a + 2*b + 2*c + t + 2*x) (1) (0) (0) (a) (a + b + c + x) (a + b) (a + b + c) =
      6*ff3 a + 24*ff2 a*b + 12*ff2 a*c + 6*ff2 a*x + 6*ff2 a*t + 24*ff2 a + 30*a*ff2 b + 24*a*b*c + 12*a*b*x + 12*a*b*t + 72*a*b + 6*a*ff2 c + 24*a*c + 12*a*x + 12*a*t + 12*a + 12*ff3 b + 18*ff2 b*c + 12*ff2 b*x + 6*ff2 b*t + 48*ff2 b + 12*b*ff2 c + 12*b*c*x + 36*b*c + 12*b*x + 12*b*t + 24*b + 4*ff3 c + 6*ff2 c*x + 12*ff2 c := by
    simp only [gap6,S6,P6,L6,ff2,ff3]
    grind
  rw [h]
  poly_nonneg

theorem scalar_2_1 (a b c x t : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hx : 0 ≤ x) (ht : 0 ≤ t) :
    0 ≤ gap6 (2*a + 2*b + 2*c + t + 2*x) (0) (0) (1) (a + b) (a + b + c + x) (a) (a + b + c) := by
  have h : gap6 (2*a + 2*b + 2*c + t + 2*x) (0) (0) (1) (a + b) (a + b + c + x) (a) (a + b + c) =
      6*ff3 a + 6*ff2 a*b + 12*ff2 a*c + 6*ff2 a*x + 6*ff2 a*t + 24*ff2 a + 6*a*ff2 b + 12*a*b*c + 12*a*b + 6*a*ff2 c + 24*a*c + 12*a*x + 12*a*t + 12*a + 4*ff3 b + 6*ff2 b*c + 9*ff2 b + 6*b*ff2 c + 12*b*c + 4*ff3 c + 6*ff2 c*x + 15*ff2 c + 6*c*x + 6*c := by
    simp only [gap6,S6,P6,L6,ff2,ff3]
    grind
  rw [h]
  poly_nonneg

theorem scalar_2_2 (a b c x t : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hx : 0 ≤ x) (ht : 0 ≤ t) :
    0 ≤ gap6 (2*a + 2*b + 2*c + t + 2*x) (0) (1) (0) (a + b) (a + b + c + x) (a) (a + b + c) := by
  have h : gap6 (2*a + 2*b + 2*c + t + 2*x) (0) (1) (0) (a + b) (a + b + c + x) (a) (a + b + c) =
      6*ff3 a + 6*ff2 a*b + 12*ff2 a*c + 6*ff2 a*x + 6*ff2 a*t + 18*ff2 a + 6*a*ff2 b + 12*a*b*c + 6*a*b + 6*a*ff2 c + 12*a*c + 6*a*x + 6*a*t + 6*a + 4*ff3 b + 6*ff2 b*c + 9*ff2 b + 6*b*ff2 c + 6*b*c + 4*ff3 c + 6*ff2 c*x + 9*ff2 c := by
    simp only [gap6,S6,P6,L6,ff2,ff3]
    grind
  rw [h]
  poly_nonneg

theorem scalar_2_3 (a b c x t : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hx : 0 ≤ x) (ht : 0 ≤ t) :
    0 ≤ gap6 (2*a + 2*b + 2*c + t + 2*x) (1) (0) (0) (a + b) (a + b + c + x) (a) (a + b + c) := by
  have h : gap6 (2*a + 2*b + 2*c + t + 2*x) (1) (0) (0) (a + b) (a + b + c + x) (a) (a + b + c) =
      6*ff3 a + 6*ff2 a*b + 12*ff2 a*c + 6*ff2 a*x + 6*ff2 a*t + 24*ff2 a + 6*a*ff2 b + 12*a*b*c + 12*a*b + 6*a*ff2 c + 24*a*c + 12*a*x + 12*a*t + 12*a + 4*ff3 b + 6*ff2 b*c + 12*ff2 b + 6*b*ff2 c + 12*b*c + 4*ff3 c + 6*ff2 c*x + 12*ff2 c := by
    simp only [gap6,S6,P6,L6,ff2,ff3]
    grind
  rw [h]
  poly_nonneg

theorem scalar_3_1 (a b c x t : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hx : 0 ≤ x) (ht : 0 ≤ t) :
    0 ≤ gap6 (2*a + 2*b + 2*c + t + 2*x) (0) (0) (1) (2*a + b + c) (a + b + c + x) (a + b) (a + b + c) := by
  have h : gap6 (2*a + 2*b + 2*c + t + 2*x) (0) (0) (1) (2*a + b + c) (a + b + c + x) (a + b) (a + b + c) =
      6*ff2 a*b + 12*ff2 a*c + 12*ff2 a*x + 6*ff2 a*t + 12*a*ff2 b + 12*a*b*c + 12*a*b*x + 12*a*b*t + 24*a*b + 12*a*ff2 c + 18*a*c + 18*a*x + 12*a*t + 6*ff3 b + 6*ff2 b*c + 6*ff2 b*x + 6*ff2 b*t + 24*ff2 b + 6*b*ff2 c + 12*b*c + 12*b*x + 12*b*t + 12*b + 4*ff3 c + 9*ff2 c := by
    simp only [gap6,S6,P6,L6,ff2,ff3]
    grind
  rw [h]
  poly_nonneg

theorem scalar_3_2 (a b c x t : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hx : 0 ≤ x) (ht : 0 ≤ t) :
    0 ≤ gap6 (2*a + 2*b + 2*c + t + 2*x) (0) (1) (0) (2*a + b + c) (a + b + c + x) (a + b) (a + b + c) := by
  have h : gap6 (2*a + 2*b + 2*c + t + 2*x) (0) (1) (0) (2*a + b + c) (a + b + c + x) (a + b) (a + b + c) =
      6*ff2 a*b + 12*ff2 a*c + 12*ff2 a*x + 6*ff2 a*t + 12*a*ff2 b + 12*a*b*c + 12*a*b*x + 12*a*b*t + 18*a*b + 12*a*ff2 c + 18*a*c + 18*a*x + 6*a*t + 6*ff3 b + 6*ff2 b*c + 6*ff2 b*x + 6*ff2 b*t + 18*ff2 b + 6*b*ff2 c + 6*b*c + 6*b*x + 6*b*t + 6*b + 4*ff3 c + 9*ff2 c := by
    simp only [gap6,S6,P6,L6,ff2,ff3]
    grind
  rw [h]
  poly_nonneg

theorem scalar_3_3 (a b c x t : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hx : 0 ≤ x) (ht : 0 ≤ t) :
    0 ≤ gap6 (2*a + 2*b + 2*c + t + 2*x) (1) (0) (0) (2*a + b + c) (a + b + c + x) (a + b) (a + b + c) := by
  have h : gap6 (2*a + 2*b + 2*c + t + 2*x) (1) (0) (0) (2*a + b + c) (a + b + c + x) (a + b) (a + b + c) =
      6*ff2 a*b + 12*ff2 a*c + 12*ff2 a*x + 6*ff2 a*t + 12*a*ff2 b + 12*a*b*c + 12*a*b*x + 12*a*b*t + 24*a*b + 12*a*ff2 c + 24*a*c + 24*a*x + 12*a*t + 6*ff3 b + 6*ff2 b*c + 6*ff2 b*x + 6*ff2 b*t + 24*ff2 b + 6*b*ff2 c + 12*b*c + 12*b*x + 12*b*t + 12*b + 4*ff3 c + 12*ff2 c := by
    simp only [gap6,S6,P6,L6,ff2,ff3]
    grind
  rw [h]
  poly_nonneg

theorem scalar_4_1 (a b c x t : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hx : 0 ≤ x) (ht : 0 ≤ t) :
    0 ≤ gap6 (2*a + b + 2*c + t + 2*x) (0) (0) (1) (2*a + b + c) (a + c + x) (a) (a + c) := by
  have h : gap6 (2*a + b + 2*c + t + 2*x) (0) (0) (1) (2*a + b + c) (a + c + x) (a) (a + c) =
      12*ff2 a*c + 12*ff2 a*x + 6*ff2 a*t + 12*a*b*c + 12*a*b*x + 12*a*ff2 c + 18*a*c + 18*a*x + 12*a*t + 6*ff2 b*c + 6*ff2 b*x + 6*b*ff2 c + 6*b*c + 6*b*x + 4*ff3 c + 9*ff2 c := by
    simp only [gap6,S6,P6,L6,ff2,ff3]
    grind
  rw [h]
  poly_nonneg

theorem scalar_4_2 (a b c x t : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hx : 0 ≤ x) (ht : 0 ≤ t) :
    0 ≤ gap6 (2*a + b + 2*c + t + 2*x) (0) (1) (0) (2*a + b + c) (a + c + x) (a) (a + c) := by
  have h : gap6 (2*a + b + 2*c + t + 2*x) (0) (1) (0) (2*a + b + c) (a + c + x) (a) (a + c) =
      12*ff2 a*c + 12*ff2 a*x + 6*ff2 a*t + 12*a*b*c + 12*a*b*x + 12*a*ff2 c + 18*a*c + 18*a*x + 6*a*t + 6*ff2 b*c + 6*ff2 b*x + 6*b*ff2 c + 12*b*c + 12*b*x + 4*ff3 c + 9*ff2 c := by
    simp only [gap6,S6,P6,L6,ff2,ff3]
    grind
  rw [h]
  poly_nonneg

theorem scalar_4_3 (a b c x t : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hx : 0 ≤ x) (ht : 0 ≤ t) :
    0 ≤ gap6 (2*a + b + 2*c + t + 2*x) (1) (0) (0) (2*a + b + c) (a + c + x) (a) (a + c) := by
  have h : gap6 (2*a + b + 2*c + t + 2*x) (1) (0) (0) (2*a + b + c) (a + c + x) (a) (a + c) =
      12*ff2 a*c + 12*ff2 a*x + 6*ff2 a*t + 12*a*b*c + 12*a*b*x + 12*a*ff2 c + 24*a*c + 24*a*x + 12*a*t + 6*ff2 b*c + 6*ff2 b*x + 6*b*ff2 c + 12*b*c + 12*b*x + 4*ff3 c + 12*ff2 c := by
    simp only [gap6,S6,P6,L6,ff2,ff3]
    grind
  rw [h]
  poly_nonneg


def validType (nu al be : Int) : Prop :=
  (nu=0 ∧ al=0 ∧ be=1) ∨ (nu=0 ∧ al=1 ∧ be=0) ∨ (nu=1 ∧ al=0 ∧ be=0)

theorem cone1 (nu al be : Int) (hType : validType nu al be)
    (a b c x t : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hx : 0 ≤ x) (ht : 0 ≤ t) :
    0 ≤ gap6 (2*a + 2*b + 2*c + t + 2*x) nu al be (a) (a + b + c + x) (a + b) (a + b + c) := by
  rcases hType with ⟨rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl⟩
  · exact scalar_1_1 a b c x t ha hb hc hx ht
  · exact scalar_1_2 a b c x t ha hb hc hx ht
  · exact scalar_1_3 a b c x t ha hb hc hx ht

theorem cone2 (nu al be : Int) (hType : validType nu al be)
    (a b c x t : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hx : 0 ≤ x) (ht : 0 ≤ t) :
    0 ≤ gap6 (2*a + 2*b + 2*c + t + 2*x) nu al be (a + b) (a + b + c + x) (a) (a + b + c) := by
  rcases hType with ⟨rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl⟩
  · exact scalar_2_1 a b c x t ha hb hc hx ht
  · exact scalar_2_2 a b c x t ha hb hc hx ht
  · exact scalar_2_3 a b c x t ha hb hc hx ht

theorem cone3 (nu al be : Int) (hType : validType nu al be)
    (a b c x t : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hx : 0 ≤ x) (ht : 0 ≤ t) :
    0 ≤ gap6 (2*a + 2*b + 2*c + t + 2*x) nu al be (2*a + b + c) (a + b + c + x) (a + b) (a + b + c) := by
  rcases hType with ⟨rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl⟩
  · exact scalar_3_1 a b c x t ha hb hc hx ht
  · exact scalar_3_2 a b c x t ha hb hc hx ht
  · exact scalar_3_3 a b c x t ha hb hc hx ht

theorem cone4 (nu al be : Int) (hType : validType nu al be)
    (a b c x t : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hx : 0 ≤ x) (ht : 0 ≤ t) :
    0 ≤ gap6 (2*a + b + 2*c + t + 2*x) nu al be (2*a + b + c) (a + c + x) (a) (a + c) := by
  rcases hType with ⟨rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl⟩
  · exact scalar_4_1 a b c x t ha hb hc hx ht
  · exact scalar_4_2 a b c x t ha hb hc hx ht
  · exact scalar_4_3 a b c x t ha hb hc hx ht

theorem scalar (H nu al be d r u v : Int) (hType : validType nu al be)
    (hd : 0 ≤ d) (hu : 0 ≤ u) (huv : u ≤ v) (hvr : v ≤ r)
    (hH : 2*r ≤ H) (hH' : d+2*r-u-v ≤ H) :
    0 ≤ gap6 H nu al be d r u v := by
  by_cases h1 : d ≤ u
  · let a := d
    let b := u-d
    let c := v-u
    let x := r-v
    let t := H-2*r
    have h := cone1 nu al be hType a b c x t (by dsimp [a] <;> omega) (by dsimp [b] <;> omega) (by dsimp [c] <;> omega) (by dsimp [x] <;> omega) (by dsimp [t] <;> omega)
    have eq : gap6 (2*a + 2*b + 2*c + t + 2*x) nu al be (a) (a + b + c + x) (a + b) (a + b + c) = gap6 H nu al be d r u v := by
      congr 1 <;> dsimp [a,b,c,x,t] <;> omega
    exact eq ▸ h
  · by_cases h2 : d ≤ v
    · let a := u
      let b := d-u
      let c := v-d
      let x := r-v
      let t := H-2*r
      have h := cone2 nu al be hType a b c x t (by dsimp [a] <;> omega) (by dsimp [b] <;> omega) (by dsimp [c] <;> omega) (by dsimp [x] <;> omega) (by dsimp [t] <;> omega)
      have eq : gap6 (2*a + 2*b + 2*c + t + 2*x) nu al be (a + b) (a + b + c + x) (a) (a + b + c) = gap6 H nu al be d r u v := by
        congr 1 <;> dsimp [a,b,c,x,t] <;> omega
      exact eq ▸ h
    · by_cases h3 : d ≤ u+v
      · let a := d-v
        let b := u+v-d
        let c := v-u
        let x := r-v
        let t := H-2*r
        have h := cone3 nu al be hType a b c x t (by dsimp [a] <;> omega) (by dsimp [b] <;> omega) (by dsimp [c] <;> omega) (by dsimp [x] <;> omega) (by dsimp [t] <;> omega)
        have eq : gap6 (2*a + 2*b + 2*c + t + 2*x) nu al be (2*a + b + c) (a + b + c + x) (a + b) (a + b + c) = gap6 H nu al be d r u v := by
          congr 1 <;> dsimp [a,b,c,x,t] <;> omega
        exact eq ▸ h
      · let a := u
        let b := d-u-v
        let c := v-u
        let x := r-v
        let t := H-2*r-(d-u-v)
        have h := cone4 nu al be hType a b c x t (by dsimp [a] <;> omega) (by dsimp [b] <;> omega) (by dsimp [c] <;> omega) (by dsimp [x] <;> omega) (by dsimp [t] <;> omega)
        have eq : gap6 (2*a + b + 2*c + t + 2*x) nu al be (2*a + b + c) (a + c + x) (a) (a + c) = gap6 H nu al be d r u v := by
          congr 1 <;> dsimp [a,b,c,x,t] <;> omega
        exact eq ▸ h

-- A second factorization of the signed merge, avoiding a minimization argument.
theorem merge_balanced (n a b p m q z : Int)
    (hp : 0 ≤ p) (hm : 0 ≤ m) (hq : 0 ≤ q) (hz : 0 ≤ z)
    (ha : p+m ≤ a) (hb : q+z ≤ b) (hmp : m ≤ p) (hzq : z ≤ q)
    (hn : 2*(a+b)+2 ≤ n) :
    S6 n a p m + S6 n b q z ≤ S6 n (a+b) (p+q) (m+z) := by
  apply Int.le_of_sub_nonneg
  have h : S6 n (a+b) (p+q) (m+z) - (S6 n a p m + S6 n b q z) =
      6*(p*(b-q)*(b-q+1)+q*(a-p)*(a-p+1)+(b-z)*m*(m+1)+(a-m)*z*(z+1)
      +(n-2*(a+b)-2)*(p*(b-q)+q*(a-m)+m*(q-z))) := by
    simp only [S6,P6,L6]
    grind
  rw [h]
  poly_nonneg

theorem merge_one_clipped (n a b p m q z : Int)
    (hp : 0 ≤ p) (hm : 0 ≤ m) (hq : 0 ≤ q) (hz : 0 ≤ z)
    (ha : p+m ≤ a) (hb : q+z ≤ b) (hmp : p < m) (hbal : m+z ≤ p+q)
    (hn : 2*(a+b)+2 ≤ n) :
    S6 n a p p + S6 n b q z ≤ S6 n (a+b) (p+q) (m+z) := by
  let e := m-p
  let A := a-2*p-e
  let B := b-q-z
  let Q := q-z-e
  let D := n-2*(a+b)-2
  have he : 1 ≤ e := by dsimp [e]; omega
  have hA : 0 ≤ A := by dsimp [A,e]; omega
  have hB : 0 ≤ B := by dsimp [B]; omega
  have hQ : 0 ≤ Q := by dsimp [Q,e]; omega
  have hD : 0 ≤ D := by dsimp [D]; omega
  apply Int.le_of_sub_nonneg
  have h : S6 n (a+b) (p+q) (m+z) - (S6 n a p p + S6 n b q z) =
      4*e*(e-1)*(e+1) + 6*p^2*(e+2*z) + 6*p*(e^2+2*z^2+4*z)
      +6*(q*A*(2*(p+e)+A+1)+A*z*(z+1)+p*B*(2*z+B+1)+B*p*(p+1)
      + Q*((p+e)*(p+e+1)+p*(p+1)))
      +D*(12*p*z+6*e*p+3*e*(e-1)+6*q*A+6*p*B+6*Q*(2*p+e)) := by
    simp only [S6,P6,L6,e,A,B,Q,D]
    grind
  rw [h]
  poly_nonneg

theorem merge (n a b p m q z : Int)
    (hp : 0 ≤ p) (hm : 0 ≤ m) (hq : 0 ≤ q) (hz : 0 ≤ z)
    (ha : p+m ≤ a) (hb : q+z ≤ b) (hbal : m+z ≤ p+q)
    (hn : 2*(a+b)+2 ≤ n) :
    S6 n a p (min m p) + S6 n b q (min z q) ≤ S6 n (a+b) (p+q) (m+z) := by
  by_cases hmp : m ≤ p
  · by_cases hzq : z ≤ q
    · simpa only [Int.min_eq_left hmp,Int.min_eq_left hzq] using
        merge_balanced n a b p m q z hp hm hq hz ha hb hmp hzq hn
    · have h := merge_one_clipped n b a q z p m hq hz hp hm hb ha (by omega) (by omega) (by omega)
      rw [Int.min_eq_left hmp,Int.min_eq_right (by omega : q ≤ z)]
      simpa only [Int.add_comm] using h
  · rw [Int.min_eq_right (by omega : p ≤ m),Int.min_eq_left (by omega : z ≤ q)]
    exact merge_one_clipped n a b p m q z hp hm hq hz ha hb (by omega) hbal hn

#print axioms Transmission.scalar
#print axioms Transmission.merge
end Transmission
