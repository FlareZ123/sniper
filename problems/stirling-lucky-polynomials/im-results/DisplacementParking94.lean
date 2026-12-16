import Std

namespace DisplacementParking94

abbrev Occ := Nat → Prop

def Fill (S : Occ) (p : Nat) : Occ := fun k => S k ∨ k = p

def FirstFree (S : Occ) (a p : Nat) : Prop :=
  a ≤ p ∧ ¬ S p ∧ ∀ k, a ≤ k → k < p → S k

theorem firstFree_unique {S : Occ} {a p q : Nat}
    (hp : FirstFree S a p) (hq : FirstFree S a q) : p = q := by
  rcases hp with ⟨hap, hnp, hfullp⟩
  rcases hq with ⟨haq, hnq, hfullq⟩
  by_cases he : p = q
  · exact he
  · by_cases hlt : p < q
    · exact False.elim (hnp (hfullq p hap hlt))
    · exact False.elim (hnq (hfullp q haq (by omega)))

theorem fill_comm (S : Occ) (p q : Nat) : Fill (Fill S p) q = Fill (Fill S q) p := by
  funext k
  apply propext
  simp only [Fill]
  constructor
  · rintro ((h | h) | h)
    · exact Or.inl (Or.inl h)
    · exact Or.inr h
    · exact Or.inl (Or.inr h)
  · rintro ((h | h) | h)
    · exact Or.inl (Or.inl h)
    · exact Or.inr h
    · exact Or.inl (Or.inr h)

/-- Actual greedy first-free parking on an arbitrary initial occupancy, not a
    combinatorial surrogate: swapping adjacent preferences leaves the same
    occupied set whenever the two original insertions succeed. -/
theorem swap_two {S : Occ} {a b p q : Nat}
    (hp : FirstFree S a p) (hq : FirstFree (Fill S p) b q) :
    ∃ r s, FirstFree S b r ∧ FirstFree (Fill S r) a s ∧
      Fill (Fill S p) q = Fill (Fill S r) s := by
  rcases hp with ⟨hap, hnp, hfullp⟩
  rcases hq with ⟨hbq, hnq, hfullq⟩
  have hnSq : ¬ S q := fun h => hnq (Or.inl h)
  have hqp : q ≠ p := fun h => hnq (Or.inr h)
  by_cases h : b ≤ p ∧ p < q
  · refine ⟨p, q, ⟨h.1, hnp, ?_⟩, ⟨by omega, hnq, ?_⟩, rfl⟩
    · intro k hbk hkp
      rcases hfullq k hbk (by omega) with hk | hk
      · exact hk
      · omega
    · intro k hak hkq
      by_cases hbk : b ≤ k
      · exact hfullq k hbk hkq
      · exact Or.inl (hfullp k hak (by omega))
  · refine ⟨q, p, ⟨hbq, hnSq, ?_⟩, ⟨hap, ?_, ?_⟩, fill_comm S p q⟩
    · intro k hbk hkq
      rcases hfullq k hbk hkq with hk | hk
      · exact hk
      · exfalso
        apply h
        omega
    · intro hx
      rcases hx with hx | hx
      · exact hnp hx
      · exact hqp hx.symm
    · intro k hak hkp
      exact Or.inl (hfullp k hak hkp)

/-- A word's literal successful parking relation; each step is the least
    vacant spot weakly to the right of that car's preference. -/
inductive Run : Occ → List Nat → Occ → Prop where
  | nil (S : Occ) : Run S [] S
  | cons {S T : Occ} {a p : Nat} {xs : List Nat} :
      FirstFree S a p → Run (Fill S p) xs T → Run S (a :: xs) T

theorem run_swap {S T : Occ} {a b : Nat} {xs : List Nat}
    (h : Run S (a :: b :: xs) T) : Run S (b :: a :: xs) T := by
  cases h with
  | cons hp ht =>
    cases ht with
    | cons hq ht =>
      obtain ⟨r,s,hr,hs,heq⟩ := swap_two hp hq
      exact Run.cons hr (Run.cons hs (heq ▸ ht))

theorem run_unique {S T U : Occ} {xs : List Nat}
    (h : Run S xs T) (h' : Run S xs U) : T = U := by
  induction h generalizing U with
  | nil S => cases h'; rfl
  | cons hp ht ih =>
    cases h' with
    | cons hp' ht' =>
      have heq := firstFree_unique hp hp'
      subst heq
      exact ih ht'

theorem run_perm {xs ys : List Nat} (h : xs.Perm ys) :
    ∀ {S T : Occ}, Run S xs T → Run S ys T := by
  induction h with
  | nil => exact fun h => h
  | cons a _ ih =>
    intro S T h
    cases h with
    | cons hp ht => exact Run.cons hp (ih ht)
  | swap a b xs => exact fun h => run_swap h
  | trans _ _ ih₁ ih₂ => exact fun h => ih₂ (ih₁ h)

theorem run_perm_iff {xs ys : List Nat} (h : xs.Perm ys) {S T : Occ} :
    Run S xs T ↔ Run S ys T :=
  ⟨run_perm h, run_perm h.symm⟩

/-- Reverse parking with a prescribed displacement.  Here S is the occupied
    set *after* this car. The removed spot p=a+d must be occupied, as must
    every spot from a to p-1.  No condition on spots to the right of p. -/
def Remove (S : Occ) (p : Nat) : Occ := fun k => S k ∧ k ≠ p

theorem reverse_step_iff (S : Occ) (a d : Nat) :
    (FirstFree (Remove S (a+d)) a (a+d) ∧
      Fill (Remove S (a+d)) (a+d) = S) ↔
    (∀ k, a ≤ k → k ≤ a+d → S k) := by
  constructor
  · rintro ⟨⟨_,_,hfull⟩, heq⟩ k hak hkp
    by_cases h : k = a+d
    · have hp : Fill (Remove S (a+d)) (a+d) k := Or.inr h
      rwa [heq] at hp
    · exact (hfull k hak (by omega)).1
  · intro h
    constructor
    · refine ⟨by omega, ?_, ?_⟩
      · exact fun h => h.2 rfl
      · intro k hak hkp
        exact ⟨h k hak (by omega), by omega⟩
    · funext k
      apply propext
      constructor
      · intro hk
        rcases hk with hk | hk
        · exact hk.1
        · subst k
          exact h (a+d) (by omega) (by omega)
      · intro hk
        by_cases he : k = a+d
        · exact Or.inr he
        · exact Or.inl ⟨hk,he⟩


/-- The actual displacement is recorded by the second entry of (preference,
    displacement). No sorting or count-state representation is assumed here. -/
inductive Trace : Occ → List (Nat × Nat) → Occ → Prop where
  | nil (S : Occ) : Trace S [] S
  | cons {S T : Occ} {a d : Nat} {xs : List (Nat × Nat)} :
      FirstFree S a (a+d) → Trace (Fill S (a+d)) xs T →
        Trace S ((a,d) :: xs) T

inductive Undo : Occ → List (Nat × Nat) → Occ → Prop where
  | nil (S : Occ) : Undo S [] S
  | cons {S T : Occ} {a d : Nat} {xs : List (Nat × Nat)} :
      (∀ k, a ≤ k → k ≤ a+d → S k) →
      Undo (Remove S (a+d)) xs T → Undo S ((a,d) :: xs) T

theorem remove_fill (S : Occ) (p : Nat) (h : ¬ S p) :
    Remove (Fill S p) p = S := by
  funext k
  apply propext
  constructor
  · intro hk
    rcases hk.1 with hS | he
    · exact hS
    · exact False.elim (hk.2 he)
  · intro hk
    refine ⟨Or.inl hk, ?_⟩
    intro he
    subst k
    exact h hk

theorem forward_to_undoStep {S : Occ} {a d : Nat} (h : FirstFree S a (a+d)) :
    (∀ k, a ≤ k → k ≤ a+d → Fill S (a+d) k) ∧
      Remove (Fill S (a+d)) (a+d) = S := by
  constructor
  · intro k hak hkp
    by_cases he : k = a+d
    · exact Or.inr he
    · exact Or.inl (h.2.2 k hak (by omega))
  · exact remove_fill S (a+d) h.2.1

theorem undo_append {S T U : Occ} {xs ys : List (Nat × Nat)}
    (h : Undo S xs T) (h' : Undo T ys U) : Undo S (xs ++ ys) U := by
  induction h with
  | nil S => exact h'
  | cons h ht ih => exact Undo.cons h (ih h')

theorem trace_append {S T U : Occ} {xs ys : List (Nat × Nat)}
    (h : Trace S xs T) (h' : Trace T ys U) : Trace S (xs ++ ys) U := by
  induction h with
  | nil S => exact h'
  | cons h ht ih => exact Trace.cons h (ih h')

theorem trace_reverse_undo {S T : Occ} {xs : List (Nat × Nat)}
    (h : Trace S xs T) : Undo T xs.reverse S := by
  induction h with
  | nil S => exact Undo.nil S
  | @cons S T a d xs h ht ih =>
    obtain ⟨hr,he⟩ := forward_to_undoStep h
    have hs : Undo (Fill S (a+d)) [(a,d)] S :=
      Undo.cons hr (he.symm ▸ Undo.nil S)
    simpa only [List.reverse_cons] using undo_append ih hs

theorem undo_reverse_trace {S T : Occ} {xs : List (Nat × Nat)}
    (h : Undo S xs T) : Trace T xs.reverse S := by
  induction h with
  | nil S => exact Trace.nil S
  | @cons S T a d xs h ht ih =>
    obtain ⟨hr,he⟩ := (reverse_step_iff S a d).2 h
    have hs : Trace (Remove S (a+d)) [(a,d)] S :=
      Trace.cons hr (he.symm ▸ Trace.nil S)
    simpa only [List.reverse_cons] using trace_append ih hs

theorem trace_iff_undo {S T : Occ} {xs : List (Nat × Nat)} :
    Trace S xs T ↔ Undo T xs.reverse S := by
  constructor
  · exact trace_reverse_undo
  · intro h
    simpa only [List.reverse_reverse] using undo_reverse_trace h

/-- Literal Stirling word: every letter in [1,n], every required letter
    occurs exactly twice, and all letters between its two occurrences are
    strictly larger. The split formulation does not rely on any stack model. -/
def Stirling (n : Nat) (w : List Nat) : Prop :=
  (∀ a ∈ w, 1 ≤ a ∧ a ≤ n) ∧
  (∀ a, 1 ≤ a → a ≤ n → w.count a = 2) ∧
  (∀ (pre mid post : List Nat) (a : Nat),
    w = pre ++ a :: mid ++ a :: post → ∀ b ∈ mid, a < b)

def Empty : Occ := fun _ => False

def Full (n : Nat) : Occ := fun k => 1 ≤ k ∧ k ≤ 2*n


/-- Canonical sorted multiset of two copies of every preference. -/
def pairWord : Nat → List Nat
  | 0 => []
  | n+1 => pairWord n ++ [n+1,n+1]

theorem pairWord_count (n a : Nat) : (pairWord n).count a = if 1 ≤ a ∧ a ≤ n then 2 else 0 := by
  induction n with
  | zero => simp [pairWord]; omega
  | succ n ih =>
    rw [pairWord, List.count_append, ih]
    by_cases h : a = n+1
    · subst a
      simp
    · have hnot : ¬ a ∈ [n+1,n+1] := by simp [h]
      rw [List.count_eq_zero_of_not_mem hnot, Nat.add_zero]
      have he : (1 ≤ a ∧ a ≤ n) ↔ (1 ≤ a ∧ a ≤ n+1) := by omega
      simp only [he]

theorem stirling_perm_pairWord {n : Nat} {w : List Nat} (h : Stirling n w) : w.Perm (pairWord n) := by
  apply List.perm_iff_count.mpr
  intro a
  rw [pairWord_count]
  split
  · rename_i ha
    exact h.2.1 a ha.1 ha.2
  · rename_i ha
    apply List.count_eq_zero_of_not_mem
    exact fun hm => ha (h.1 a hm)

theorem run_append {S T U : Occ} {xs ys : List Nat}
    (h : Run S xs T) (h' : Run T ys U) : Run S (xs ++ ys) U := by
  induction h with
  | nil S => exact h'
  | cons hp ht ih => exact Run.cons hp (ih h')

theorem full_extend (n : Nat) :
    Fill (Fill (Full n) (2*n+1)) (2*n+2) = Full (n+1) := by
  funext k
  apply propext
  unfold Fill Full
  omega

theorem pairWord_parks (n : Nat) : Run Empty (pairWord n) (Full n) := by
  induction n with
  | zero =>
    have he : Empty = Full 0 := by
      funext k
      apply propext
      unfold Empty Full
      constructor
      · intro h; exact False.elim h
      · intro h; omega
    exact he ▸ Run.nil Empty
  | succ n ih =>
    have h1 : FirstFree (Full n) (n+1) (2*n+1) := by
      unfold FirstFree Full
      refine ⟨by omega, ?_, ?_⟩
      · intro h; omega
      · intro k hk1 hk2; exact ⟨by omega, by omega⟩
    have h2 : FirstFree (Fill (Full n) (2*n+1)) (n+1) (2*n+2) := by
      unfold FirstFree Fill Full
      refine ⟨by omega, ?_, ?_⟩
      · intro h; rcases h with h | h <;> omega
      · intro k hk1 hk2
        by_cases he : k = 2*n+1
        · exact Or.inr he
        · exact Or.inl ⟨by omega, by omega⟩
    have hp : Run (Full n) [n+1,n+1] (Full (n+1)) :=
      Run.cons h1 (Run.cons h2 (full_extend n ▸ Run.nil _))
    exact run_append ih hp

theorem stirling_parks {n : Nat} {w : List Nat} (h : Stirling n w) : Run Empty w (Full n) :=
  run_perm (stirling_perm_pairWord h).symm (pairWord_parks n)

theorem run_trace {S T : Occ} {w : List Nat} (h : Run S w T) :
    ∃ xs : List (Nat × Nat), xs.map Prod.fst = w ∧ Trace S xs T := by
  induction h with
  | nil S => exact ⟨[],rfl,Trace.nil S⟩
  | @cons S T a p w hp ht ih =>
    obtain ⟨xs,he,hs⟩ := ih
    have hpa : a + (p-a) = p := by have := hp.1; omega
    refine ⟨(a,p-a)::xs, by simp [he], ?_⟩
    exact Trace.cons (hpa.symm ▸ hp) (hpa.symm ▸ hs)

/-- Source-level fiber membership: exact word and exact displacement vector;
    zip length mismatch cannot be silently ignored. -/
def Fiber (n : Nat) (w ds : List Nat) : Prop :=
  Stirling n w ∧ ∃ xs : List (Nat × Nat),
    xs.map Prod.fst = w ∧ xs.map Prod.snd = ds ∧ Trace Empty xs (Full n)

/-- Alternative direct inverse recognition: delete a+d in reverse order
    from the full street exactly when the whole interval [a,a+d] is occupied. -/
def InverseFiber (n : Nat) (w ds : List Nat) : Prop :=
  Stirling n w ∧ ∃ xs : List (Nat × Nat),
    xs.map Prod.fst = w ∧ xs.map Prod.snd = ds ∧ Undo (Full n) xs.reverse Empty

theorem exact_fiber_inverse (n : Nat) (w ds : List Nat) :
    Fiber n w ds ↔ InverseFiber n w ds := by
  constructor
  · rintro ⟨h, xs, hw, hd, ht⟩
    exact ⟨h,xs,hw,hd,trace_reverse_undo ht⟩
  · rintro ⟨h, xs, hw, hd, ht⟩
    exact ⟨h,xs,hw,hd,trace_iff_undo.mpr ht⟩


#print axioms firstFree_unique
#print axioms swap_two
#print axioms run_unique
#print axioms run_perm_iff
#print axioms reverse_step_iff
#print axioms trace_iff_undo
#print axioms exact_fiber_inverse
#print axioms stirling_parks
#print axioms run_trace
end DisplacementParking94
