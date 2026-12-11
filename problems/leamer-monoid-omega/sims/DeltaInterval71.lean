import Std
namespace DeltaInterval71

-- All final gaps for a fixed start are min of integer hinge functions.
def hinge (n a b : Nat) : Nat := max (n - a) b

theorem hinge_step (n a b : Nat) : hinge n a b ≤ hinge (n+1) a b ∧
    hinge (n+1) a b ≤ hinge n a b + 1 := by
  unfold hinge
  omega

def gap (ps : List (Nat × Nat)) (n : Nat) : Nat :=
  ps.foldl (fun g p => min g (hinge n p.1 p.2)) n

-- General fold lemma for min preserving monotone one-step growth.
theorem fold_min_step (ps : List (Nat × Nat)) (n x y : Nat)
    (hxy : x ≤ y) (hyx : y ≤ x+1) :
    ps.foldl (fun g p => min g (hinge n p.1 p.2)) x ≤
      ps.foldl (fun g p => min g (hinge (n+1) p.1 p.2)) y ∧
    ps.foldl (fun g p => min g (hinge (n+1) p.1 p.2)) y ≤
      ps.foldl (fun g p => min g (hinge n p.1 p.2)) x + 1 := by
  induction ps generalizing x y with
  | nil => exact ⟨hxy,hyx⟩
  | cons p ps ih =>
    simp only [List.foldl_cons]
    obtain ⟨h1,h2⟩ := hinge_step n p.1 p.2
    exact ih _ _ (by omega) (by omega)

theorem gap_step (ps : List (Nat × Nat)) (n : Nat) :
    gap ps n ≤ gap ps (n+1) ∧ gap ps (n+1) ≤ gap ps n+1 := by
  unfold gap
  exact fold_min_step ps n n (n+1) (by omega) (by omega)

-- A finite monotone integer walk of unit-sized steps hits every intervening value.
theorem discrete_ivt (f : Nat → Nat) (a w d : Nat)
    (hstep : ∀ n, f n ≤ f (n+1) ∧ f (n+1) ≤ f n+1)
    (hlo : f a ≤ d) (hhi : d ≤ f (a+w)) :
    ∃ n, a ≤ n ∧ n ≤ a+w ∧ f n = d := by
  induction w with
  | zero =>
    simp at hhi
    exact ⟨a,by omega,by omega,by omega⟩
  | succ w ih =>
    by_cases hw : d ≤ f (a+w)
    · obtain ⟨n,h1,h2,h3⟩ := ih hw
      exact ⟨n,h1,by omega,h3⟩
    · have h := (hstep (a+w)).2
      have he : a+(w+1) = a+w+1 := by omega
      rw [he] at hhi
      exact ⟨a+w+1,by omega,by omega,by omega⟩

-- A97 replacement coverage: if all terms are 49 and 146 and no identity
-- is applicable, the nonzero start is one of the finite exceptional starts.
theorem bad_start_exception (a b : Nat) (hb : b < 2)
    (hab : b = 1 → a < 2) (ha : a < 6) :
    49*a+146*b = 0 ∨ 49*a+146*b = 49 ∨ 49*a+146*b = 98 ∨
    49*a+146*b = 147 ∨ 49*a+146*b = 196 ∨ 49*a+146*b = 245 ∨
    49*a+146*b = 146 ∨ 49*a+146*b = 195 := by
  have hb' : b=0 ∨ b=1 := by omega
  rcases hb' with rfl | rfl
  · have hs : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 := by omega
    rcases hs with rfl | rfl | rfl | rfl | rfl | rfl <;> decide
  · have hs : a=0 ∨ a=1 := by have := hab rfl; omega
    rcases hs with rfl | rfl <;> decide

theorem replacement_identities :
    2*146 = 243+49 ∧ 146+2*49 = 4*61 ∧ 6*49 = 3*61+57+54 := by decide

theorem exceptional_heights (x n : Nat)
    (hx : x=49 ∨ x=98 ∨ x=147 ∨ x=196 ∨ x=245 ∨ x=146 ∨ x=195)
    (hn : 4 ≤ n) (h : 49*n ≤ x) :
    (x=196 ∧ n=4) ∨ (x=245 ∧ (n=4 ∨ n=5)) := by omega

#print axioms hinge_step
#print axioms gap_step
#print axioms discrete_ivt
#print axioms bad_start_exception
#print axioms replacement_identities
#print axioms exceptional_heights
end DeltaInterval71
