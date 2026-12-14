import Std
namespace MakCountObstruction14

def tri : Nat → Nat
  | 0 => 0
  | n+1 => tri n + n

theorem tri_lower (d : Nat) : (d : Int) ≤ (tri d : Int) + 1 := by
  induction d with
  | zero => simp [tri]
  | succ n ih =>
    cases n with
    | zero => simp [tri]
    | succ k =>
      simp only [tri] at *
      omega

theorem tri_strict (d : Nat) (h : 3 ≤ d) : (d : Int) ≤ (tri d : Int) := by
  induction d with
  | zero => omega
  | succ n ih =>
    by_cases hn : 3 ≤ n
    · have h' := ih hn
      simp only [tri]
      omega
    · have hn2 : n = 2 := by omega
      subst n
      decide

theorem tri_equality (d : Nat) :
    (tri d : Int) - (d : Int) + 1 = 0 ↔ d = 1 ∨ d = 2 := by
  constructor
  · intro h
    by_cases hd : 3 ≤ d
    · have h' := tri_strict d hd
      omega
    · have h' : d = 0 ∨ d = 1 ∨ d = 2 := by omega
      rcases h' with hd0 | hd1 | hd2
      · subst d; simp [tri] at h
      · exact Or.inl hd1
      · exact Or.inr hd2
  · intro h
    rcases h with h | h <;> subst d <;> decide

-- Types in lexicographic order: 123,132,213,231,312,321.
def U (i : Fin 6) : Int :=
  if i.val = 2 ∨ i.val = 5 then 3
  else if i.val = 4 then 5 else 4

def V (i : Fin 6) : Int :=
  if i.val = 2 then -2
  else if i.val = 0 ∨ i.val = 4 then 0 else -1

theorem boundary_lower (p s : Fin 6) : 1 ≤ U p + V s := by
  exact (by decide : ∀ p s : Fin 6, 1 ≤ U p + V s) p s

theorem boundary_eq (p s : Fin 6) :
    U p + V s = 1 ↔ (p.val = 2 ∨ p.val = 5) ∧ s.val = 2 := by
  exact (by decide : ∀ p s : Fin 6,
    U p + V s = 1 ↔ (p.val = 2 ∨ p.val = 5) ∧ s.val = 2) p s

def score (q d L : Nat) (p s : Fin 6) : Int :=
  (q : Int) - (d : Int) + 2 * (L : Int) + U p + V s

theorem score_nonneg (q d L : Nat) (p s : Fin 6) (hq : tri d ≤ q) :
    0 ≤ score q d L p s := by
  have hd := tri_lower d
  have hb := boundary_lower p s
  unfold score
  omega

theorem score_zero (q d L : Nat) (p s : Fin 6) (hq : tri d ≤ q) :
    score q d L p s = 0 ↔
      (d = 1 ∨ d = 2) ∧ q = tri d ∧ L = 0 ∧
        (p.val = 2 ∨ p.val = 5) ∧ s.val = 2 := by
  have hd := tri_lower d
  have hb := boundary_lower p s
  constructor
  · intro h
    unfold score at h
    have hde : (tri d : Int) - (d : Int) + 1 = 0 := by omega
    have hqe : q = tri d := by omega
    have hLe : L = 0 := by omega
    have hbe : U p + V s = 1 := by omega
    exact ⟨(tri_equality d).mp hde, hqe, hLe, (boundary_eq p s).mp hbe⟩
  · intro h
    obtain ⟨hd', hq', hL', hp', hs'⟩ := h
    have hde := (tri_equality d).mpr hd'
    have hbe := (boundary_eq p s).mpr ⟨hp', hs'⟩
    unfold score
    omega

#print axioms tri_lower
#print axioms tri_strict
#print axioms tri_equality
#print axioms boundary_lower
#print axioms boundary_eq
#print axioms score_nonneg
#print axioms score_zero
end MakCountObstruction14
