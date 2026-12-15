import Lean

namespace SniperConcat75

abbrev Family := List Nat → Prop

def mass (q : Nat → Rat) (s : List Nat) : Rat := (s.map q).sum

def tail (N : Nat) (s : List Nat) : Prop := ∀ x ∈ s, N ≤ x

def before (s t : List Nat) : Prop := ∀ x ∈ s, ∀ y ∈ t, x < y

def join (F G : Family) : Family := fun s =>
  ∃ a b, F a ∧ G b ∧ before a b ∧ s = a ++ b

def tailCap (F : Family) (q : Nat → Rat) (L : Rat) : Prop :=
  (∀ ε : Rat, 0 < ε → ∃ N : Nat, ∀ s, F s → tail N s → mass q s ≤ L + ε) ∧
  (∀ (N : Nat) (ε : Rat), 0 < ε → ∃ s, F s ∧ tail N s ∧ L - ε ≤ mass q s)

theorem mass_append (q : Nat → Rat) (a b : List Nat) :
    mass q (a ++ b) = mass q a + mass q b := by
  simp [mass, List.sum_append]

theorem tail_append (N : Nat) (a b : List Nat) :
    tail N (a ++ b) ↔ tail N a ∧ tail N b := by
  simp [tail, List.mem_append]
  constructor
  · intro h
    exact ⟨fun x hx => h x (Or.inl hx), fun x hx => h x (Or.inr hx)⟩
  · rintro ⟨ha,hb⟩ x (hx|hx)
    · exact ha x hx
    · exact hb x hx

theorem tail_mono {N M : Nat} {s : List Nat} (h : N ≤ M) (hs : tail M s) : tail N s := by
  intro x hx
  exact Nat.le_trans h (hs x hx)

theorem finite_cut (a : List Nat) : ∃ K : Nat, ∀ x ∈ a, x < K := by
  induction a with
  | nil => exact ⟨0, by simp⟩
  | cons a as ih =>
    obtain ⟨K,hK⟩ := ih
    refine ⟨max (a+1) K, ?_⟩
    intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · omega
    · have := hK x hx
      omega

theorem join_tailCap (F G : Family) (q : Nat → Rat) (A B : Rat)
    (hF : tailCap F q A) (hG : tailCap G q B) : tailCap (join F G) q (A+B) := by
  constructor
  · intro ε hε
    have he : 0 < ε / 2 := by grind
    obtain ⟨N,hN⟩ := hF.1 (ε/2) he
    obtain ⟨M,hM⟩ := hG.1 (ε/2) he
    refine ⟨max N M, ?_⟩
    intro s hs ht
    obtain ⟨a,b,ha,hb,_,rfl⟩ := hs
    obtain ⟨hta,htb⟩ := (tail_append _ _ _).mp ht
    have ha' := hN a ha (tail_mono (Nat.le_max_left N M) hta)
    have hb' := hM b hb (tail_mono (Nat.le_max_right N M) htb)
    rw [mass_append]
    grind
  · intro N ε hε
    have he : 0 < ε / 2 := by grind
    obtain ⟨a,ha,hta,hma⟩ := hF.2 N (ε/2) he
    obtain ⟨K,hK⟩ := finite_cut a
    obtain ⟨b,hb,htb,hmb⟩ := hG.2 (max N K) (ε/2) he
    refine ⟨a++b, ⟨a,b,ha,hb,?_,rfl⟩, ?_, ?_⟩
    · intro x hx y hy
      have hx' := hK x hx
      have hy' := htb y hy
      omega
    · exact (tail_append _ _ _).mpr ⟨hta, tail_mono (Nat.le_max_left N K) htb⟩
    · rw [mass_append]
      grind

-- A positive first singleton yields strict slack when that first factor has zero tail capacity.
theorem leading_singleton_obstruction (F G : Family) (q : Nat → Rat) (L C : Rat)
    (hG : tailCap G q L) (i : Nat) (hi : F [i]) (hq : 0 < q i)
    (hcap : ∀ s, join F G s → mass q s ≤ C) : L < C := by
  have he : 0 < q i / 2 := by grind
  obtain ⟨b,hb,htb,hmb⟩ := hG.2 (i+1) (q i/2) he
  have hj : join F G ([i]++b) := by
    refine ⟨[i],b,hi,hb,?_,rfl⟩
    intro x hx y hy
    simp at hx
    have := htb y hy
    omega
  have hc := hcap _ hj
  rw [mass_append] at hc
  have hs : mass q [i] = q i := by simp [mass, Rat.add_zero]
  rw [hs] at hc
  grind

-- The non-leading factor budgets in the positive construction.
theorem sum_le_uniform (xs : List Rat) (u : Rat) (h : ∀ x ∈ xs, x ≤ u) :
    xs.sum ≤ (xs.length : Rat) * u := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : x ≤ u := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons, List.length_cons, Rat.natCast_add]
    rw [Rat.add_mul]
    simp
    grind

theorem budget_with_defect (x d u v : Rat) (xs : List Rat) (k : Nat)
    (hlen : xs.length = k) (hx : x ≤ u-d)
    (hxs : ∀ y ∈ xs, y ≤ u) (hv : v ≤ d) :
    x + xs.sum + v ≤ ((k+1 : Nat) : Rat)*u := by
  have h := sum_le_uniform xs u hxs
  rw [hlen] at h
  simp [Rat.natCast_add, Rat.add_mul]
  grind

#print axioms join_tailCap
#print axioms leading_singleton_obstruction
#print axioms budget_with_defect

end SniperConcat75
