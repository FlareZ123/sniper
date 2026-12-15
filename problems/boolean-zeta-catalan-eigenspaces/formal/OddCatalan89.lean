import Lean
import Std

/-! Independent exact modular-five projective evaluation lemma for Mare Q3.
    `F5` is Fin 5 with its literal modular addition and multiplication.
    Homogeneity, shear eigen-equation, and reversal are hypotheses on a function;
    polynomial divisibility by the six linear factors is the separate prose step.
    No mathlib or native_decide is used. -/
namespace OddCatalan89
abbrev F5 := Fin 5

def p5 (x : F5) : Nat → F5
  | 0 => 1
  | n+1 => x * p5 x n

theorem four_mul (c v : F5) (hc : c ≠ 0) :
    c * (c * (c * (c * v))) = v := by
  exact (by decide : ∀ (c v : F5), c ≠ 0 → c * (c * (c * (c * v))) = v) c v hc

theorem p5_period (c : F5) (hc : c ≠ 0) (m : Nat) : p5 c (m+4) = p5 c m := by
  change c * (c * (c * (c * p5 c m))) = p5 c m
  exact four_mul c _ hc

theorem p5_mod_four (c : F5) (hc : c ≠ 0) (m : Nat) : p5 c m = p5 c (m % 4) := by
  induction m using Nat.strongRecOn with
  | ind m ih =>
    by_cases h : m < 4
    · rw [Nat.mod_eq_of_lt h]
    · have hlt : m-4 < m := by omega
      have heq : m-4+4=m := by omega
      have hmod : (m-4)%4=m%4 := by omega
      calc
        p5 c m = p5 c (m-4+4) := by rw [heq]
        _ = p5 c (m-4) := p5_period c hc _
        _ = p5 c ((m-4)%4) := ih _ hlt
        _ = p5 c (m%4) := by rw [hmod]

def Hom (m : Nat) (f : F5 → F5 → F5) : Prop :=
  ∀ c x y, f (c*x) (c*y) = p5 c m * f x y

def Eig (f : F5 → F5 → F5) : Prop :=
  ∀ x y, f x (x+y) + f (x+y) y = 3*f x y

def Rev (eps : F5) (f : F5 → F5 → F5) : Prop :=
  ∀ x y, f y x = eps*f x y

def SixZero (f : F5 → F5 → F5) : Prop :=
  (∀ t : F5, f 1 t = 0) ∧ f 0 1 = 0

private theorem scalar_pos (a0 a1 a2 a3 a4 ai : F5)
    (h0 : a1 + a0 = 3*a0) (hi : ai = a0)
    (h4 : a0 + 4*ai = 3*a4)
    (h2 : a2 = 3*a3) (h22 : a3 + 2*a4 = 3*a2)
    (h1 : a2 + a2 = 3*a1) :
    a0=0 ∧ a1=0 ∧ a2=0 ∧ a3=0 ∧ a4=0 ∧ ai=0 := by
  have h4z : a4=0 := (by decide : ∀ (a b : F5), a+4*a=3*b → b=0) a0 a4 (by rwa [hi] at h4)
  have h23 : a2=0 ∧ a3=0 := (by decide : ∀ (a b : F5), a=3*b → b+2*0=3*a → a=0 ∧ b=0) a2 a3 h2 (by rwa [h4z] at h22)
  have h1z : a1=0 := (by decide : ∀ (a : F5), 0+0=3*a → a=0) a1 (by rwa [h23.1] at h1)
  have h0z : a0=0 := (by decide : ∀ (a : F5), 0+a=3*a → a=0) a0 (by rwa [h1z] at h0)
  exact ⟨h0z,h1z,h23.1,h23.2,h4z,hi.trans h0z⟩

private theorem scalar_neg (a0 a1 a2 a3 a4 ai : F5)
    (h0 : a1 + a0 = 3*a0) (hi : ai = 4*a0)
    (h11 : a1 = 4*a1) (h4 : a0 + 4*ai = 3*a4)
    (h2 : a2 = 4*(2*a3)) (h22 : a3 + 3*a4 = 3*a2) :
    a0=0 ∧ a1=0 ∧ a2=0 ∧ a3=0 ∧ a4=0 ∧ ai=0 := by
  have h1z : a1=0 := (by decide : ∀ (a : F5), a=4*a → a=0) a1 h11
  have h0z : a0=0 := (by decide : ∀ (a : F5), 0+a=3*a → a=0) a0 (by rwa [h1z] at h0)
  have hiz : ai=0 := by rw [hi,h0z]; decide
  have h4z : a4=0 := (by decide : ∀ (a : F5), 0+4*0=3*a → a=0) a4 (by rwa [h0z,hiz] at h4)
  have h23 : a2=0 ∧ a3=0 := (by decide : ∀ (a b : F5), a=4*(2*b) → b+3*0=3*a → a=0 ∧ b=0) a2 a3 h2 (by rwa [h4z] at h22)
  exact ⟨h0z,h1z,h23.1,h23.2,h4z,hiz⟩

private theorem all_five (t : F5) : t=0 ∨ t=1 ∨ t=2 ∨ t=3 ∨ t=4 := by
  exact (by decide : ∀ t : F5, t=0 ∨ t=1 ∨ t=2 ∨ t=3 ∨ t=4) t

/-- The literal six projective evaluations used in Section 4, for all degrees
    in the two residue/sign classes. No finite degree cutoff. -/
theorem six_zero (m : Nat) (eps : F5) (f : F5 → F5 → F5)
    (hm : (m%4=3 ∧ eps=1) ∨ (m%4=1 ∧ eps=4))
    (hh : Hom m f) (he : Eig f) (hr : Rev eps f) : SixZero f := by
  have h0 := he 1 0
  change f 1 1 + f 1 0 = 3*f 1 0 at h0
  have hi := hr 1 0
  have h11 := hr 1 1
  have h4 := he 1 4
  change f 1 0 + f 0 4 = 3*f 1 4 at h4
  have h22 := he 1 2
  change f 1 3 + f 3 2 = 3*f 1 2 at h22
  have h1 := he 1 1
  change f 1 2 + f 2 1 = 3*f 1 1 at h1
  have hs4 := hh 4 0 1
  change f 0 4 = p5 4 m * f 0 1 at hs4
  have hs2 := hh 2 1 3
  change f 2 1 = p5 2 m * f 1 3 at hs2
  have hs3 := hh 3 1 4
  change f 3 2 = p5 3 m * f 1 4 at hs3
  have hj2 := hr 2 1
  have hj1 := hr 1 2
  have hp2 := p5_mod_four 2 (by decide) m
  have hp3 := p5_mod_four 3 (by decide) m
  have hp4 := p5_mod_four 4 (by decide) m
  have hz : f 1 0=0 ∧ f 1 1=0 ∧ f 1 2=0 ∧ f 1 3=0 ∧ f 1 4=0 ∧ f 0 1=0 := by
    rcases hm with ⟨hm,hE⟩ | ⟨hm,hE⟩
    · rw [hm] at hp2 hp3 hp4
      change p5 2 m=3 at hp2
      change p5 3 m=2 at hp3
      change p5 4 m=4 at hp4
      rw [hp2] at hs2
      rw [hp3] at hs3
      rw [hp4] at hs4
      rw [hE] at hi hj1 hj2
      have hi' : f 0 1=f 1 0 := (by decide : ∀ a b : F5, a=1*b → a=b) _ _ hi
      have h2' : f 1 2=3*f 1 3 := by
        rw [hs2] at hj1
        exact (by decide : ∀ a b : F5, 3*b=1*a → a=3*b) _ _ hj1
      have h1' : f 1 2+f 1 2=3*f 1 1 := by
        have hsym : f 2 1=f 1 2 := (by decide : ∀ a b : F5, a=1*b → a=b) _ _ hj1
        rwa [hsym] at h1
      exact scalar_pos _ _ _ _ _ _ h0 hi' (by rwa [hs4] at h4) h2' (by rwa [hs3] at h22) h1'
    · rw [hm] at hp2 hp3 hp4
      change p5 2 m=2 at hp2
      change p5 3 m=3 at hp3
      change p5 4 m=4 at hp4
      rw [hp2] at hs2
      rw [hp3] at hs3
      rw [hp4] at hs4
      rw [hE] at hi h11 hj2
      have h2' : f 1 2=4*(2*f 1 3) := by rwa [hs2] at hj2
      exact scalar_neg _ _ _ _ _ _ h0 hi h11 (by rwa [hs4] at h4) h2' (by rwa [hs3] at h22)
  rcases hz with ⟨h0z,h1z,h2z,h3z,h4z,hiz⟩
  constructor
  · intro t
    rcases all_five t with h|h|h|h|h <;> subst t <;> assumption
  · exact hiz

#print axioms six_zero
end OddCatalan89
