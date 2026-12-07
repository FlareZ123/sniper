import Std
namespace Rank3Shift76
abbrev Word := List Bool
def a : Word := [true]
def runA (n : Nat) : Word := List.replicate n true
def pads (n : Nat) : List Word := List.replicate n a
def UD (C : Word → Prop) : Prop :=
  ∀ xs ys : List Word, (∀ w ∈ xs, C w) → (∀ w ∈ ys, C w) →
    xs.flatten = ys.flatten → xs = ys
theorem flatten_pads (n : Nat) : (pads n).flatten = runA n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp [pads, runA, List.replicate_succ, a]
theorem runA_add (m n : Nat) : runA m ++ runA n = runA (m+n) := by
  induction m with
  | zero => simp [runA]
  | succ m ih =>
    rw [Nat.succ_add]
    simp [runA, List.replicate_succ] at ih ⊢
theorem core_injective {C : Word → Prop} (hu : UD C) (ha : C a)
    {w v core : Word} {l r l' r' : Nat}
    (hw : C w) (hv : C v) (hna : w ≠ a)
    (hwform : w = runA l ++ core ++ runA r)
    (hvform : v = runA l' ++ core ++ runA r') : w = v := by
  let xs := pads l' ++ [w] ++ pads r'
  let ys := pads l ++ [v] ++ pads r
  have hx : ∀ t ∈ xs, C t := by
    intro t ht
    change t ∈ pads l' ++ [w] ++ pads r' at ht
    simp only [List.mem_append, List.mem_singleton] at ht
    rcases ht with (h|h)|h
    · rw [List.eq_of_mem_replicate h]; exact ha
    · rw [h]; exact hw
    · rw [List.eq_of_mem_replicate h]; exact ha
  have hy : ∀ t ∈ ys, C t := by
    intro t ht
    change t ∈ pads l ++ [v] ++ pads r at ht
    simp only [List.mem_append, List.mem_singleton] at ht
    rcases ht with (h|h)|h
    · rw [List.eq_of_mem_replicate h]; exact ha
    · rw [h]; exact hv
    · rw [List.eq_of_mem_replicate h]; exact ha
  have hflat : xs.flatten = ys.flatten := by
    simp [xs, ys, flatten_pads, hwform, hvform, ← List.append_assoc]
    have hL : runA l' ++ runA l = runA l ++ runA l' := by
      rw [runA_add, runA_add, Nat.add_comm l' l]
    have hR : runA r ++ runA r' = runA r' ++ runA r := by
      rw [runA_add, runA_add, Nat.add_comm r r']
    rw [hL]
    simp only [List.append_assoc]
    rw [hR]
  have heq := hu xs ys hx hy hflat
  have hmem : w ∈ ys := by
    rw [← heq]
    simp [xs]
  change w ∈ pads l ++ [v] ++ pads r at hmem
  simp only [List.mem_append, List.mem_singleton] at hmem
  rcases hmem with (hh|hh)|hh
  · exact False.elim (hna (List.eq_of_mem_replicate hh))
  · exact hh
  · exact False.elim (hna (List.eq_of_mem_replicate hh))
def PrefixFree (P : Word → Prop) : Prop :=
  ∀ u v : Word, P u → P v → (∃ t : Word, u ++ t = v) → u = v
def liftCode (P : Word → Prop) (w : Word) : Prop :=
  w = a ∨ ∃ u, P u ∧ w = false :: u
theorem lift_prefix_free {P : Word → Prop} (h : PrefixFree P) :
    PrefixFree (liftCode P) := by
  intro u v hu hv hp
  rcases hu with hu|⟨u0, hpu, hu⟩ <;> rcases hv with hv|⟨v0, hpv, hv⟩
  · exact hu.trans hv.symm
  · subst u; subst v
    rcases hp with ⟨t, ht⟩
    simp [a] at ht
  · subst u; subst v
    rcases hp with ⟨t, ht⟩
    simp [a] at ht
  · subst u; subst v
    rcases hp with ⟨t, ht⟩
    have hh : u0 ++ t = v0 := by simpa using ht
    rw [h u0 v0 hpu hpv ⟨t, hh⟩]
def aCount (w : Word) : Nat := w.count true
def weight (w : Word) : Nat := 2 ^ aCount w
theorem lift_weight_length (w : Word) :
    weight (false :: w) = weight w ∧
    (false :: w).length = w.length+1 := by
  simp [weight, aCount]
theorem singleton_weight : weight a = 2 := by decide
theorem first_bad_cutoff (s : Nat) (hs : 7 ≤ s) :
    s*s+7*s+14 < 2^s := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hs
  clear hs
  induction k with
  | zero => decide
  | succ k ih =>
    let s := 7+k
    change (s+1)*(s+1)+7*(s+1)+14 < 2^(s+1)
    change s*s+7*s+14 < 2^s at ih
    rw [Nat.pow_succ]
    have hstep : (s+1)*(s+1)+7*(s+1)+14 ≤ 2*(s*s+7*s+14) := by
      simp only [Nat.add_mul, Nat.mul_add]
      omega
    omega
end Rank3Shift76
#print axioms Rank3Shift76.core_injective
#print axioms Rank3Shift76.lift_prefix_free
#print axioms Rank3Shift76.lift_weight_length
#print axioms Rank3Shift76.singleton_weight
#print axioms Rank3Shift76.first_bad_cutoff
