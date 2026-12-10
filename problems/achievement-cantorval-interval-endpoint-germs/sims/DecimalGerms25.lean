import Std
namespace DecimalGerms25
set_option maxRecDepth 10000
set_option maxHeartbeats 8000000

abbrev State := Fin 3
abbrev Digit := Fin 10
abbrev Mask := Fin 8

def block : List Nat := [2,6,8,9]
def subsetSums : List Nat → List Nat
  | [] => [0]
  | a::as => let ds := subsetSums as; ds ++ ds.map (a + ·)
def D : List Nat := [0,2,6,8,9,10,11,14,15,16,17,19,23,25]

theorem exact_block_digits (d : Nat) : d ∈ subsetSums block ↔ d ∈ D := by
  simp [subsetSums, block, D]
  grind

def has (s : Mask) (q : State) : Prop := s.val.testBit q.val = true
instance (s : Mask) (q : State) : Decidable (has s q) := inferInstanceAs (Decidable (_ = true))

def carry (p q : State) (b : Digit) : Prop := D.any (fun d => 10*p.val+b.val == d+q.val) = true
instance (p q : State) (b : Digit) : Decidable (carry p q b) := inferInstanceAs (Decidable (_ = true))

theorem carry_exact (p q : State) (b : Digit) : carry p q b ↔ ∃ d ∈ D, 10*p.val+b.val=d+q.val := by
  simp [carry, List.any_eq_true]

def table : List (List Nat) := [
  [0,0,0,0,0,0,0,0,0,0],
  [1,2,5,2,4,0,1,2,5,3],
  [7,7,6,4,1,3,7,7,6,5],
  [7,7,7,6,5,3,7,7,7,7],
  [2,4,0,1,2,5,2,4,0,0],
  [3,6,5,3,6,5,3,6,5,3],
  [7,7,6,5,3,7,7,7,6,5],
  [7,7,7,7,7,7,7,7,7,7]]

def step (s : Mask) (b : Digit) : Mask := Fin.ofNat 8 ((table[s.val]?.getD [])[b.val]?.getD 0)

-- The table is checked against the actual block subset sums and the exact
-- integer carry equation, for every mask, digit and outgoing state.
theorem step_exact : ∀ (s : Mask) (b : Digit) (q : State),
    has (step s b) q ↔ ∃ p : State, has s p ∧ carry p q b := by decide

def run (s : Mask) : List Digit → Mask
  | [] => s
  | b::bs => run (step s b) bs

def path (p : State) : List Digit → State → Prop
  | [], q => p=q
  | b::bs,q => ∃ r : State, carry p r b ∧ path r bs q

theorem run_exact (s : Mask) (w : List Digit) (q : State) :
    has (run s w) q ↔ ∃ p : State, has s p ∧ path p w q := by
  induction w generalizing s with
  | nil => simp [run,path]
  | cons b bs ih =>
    simp only [run, ih, step_exact, path]
    constructor
    · rintro ⟨r,⟨p,hp,hc⟩,ht⟩
      exact ⟨p,hp,r,hc,ht⟩
    · rintro ⟨p,hp,r,hc,ht⟩
      exact ⟨r,⟨p,hp,hc⟩,ht⟩

theorem run_append (s : Mask) (u v : List Digit) : run s (u++v) = run (run s u) v := by
  induction u generalizing s with
  | nil => rfl
  | cons a as ih => simp [run, ih]

def full (s : Mask) : Prop := s=3 ∨ s=5 ∨ s=6 ∨ s=7
instance (s : Mask) : Decidable (full s) := inferInstanceAs (Decidable (_ ∨ _ ∨ _ ∨ _))

theorem full_nonzero : ∀ s : Mask, full s → s ≠ 0 := by decide
theorem full_step : ∀ (s : Mask) (b : Digit), full s → full (step s b) := by decide
theorem zero_step : ∀ b : Digit, step 0 b=0 := by decide

theorem full_run (s : Mask) (hs : full s) (w : List Digit) : full (run s w) := by
  induction w generalizing s with
  | nil => exact hs
  | cons b bs ih => exact ih (step s b) (full_step s b hs)

theorem zero_run (w : List Digit) : run 0 w=0 := by
  induction w with
  | nil => rfl
  | cons b bs ih => simp [run,zero_step,ih]

theorem run_nonempty (s : Mask) (hs : s ≠ 0) : ∃ q : State, has s q := by
  have h : ∀ s : Mask, s≠0 → ∃ q : State, has s q := by decide
  exact h s hs

-- Exact infinite-stream existence. `tailPossible` is an unbounded condition,
-- not a fixed-depth search. `digitsFrom` stores digits at indices n..n+k-1.
def digitsFrom (w : Nat → Digit) (n : Nat) : Nat → List Digit
  | 0 => []
  | k+1 => w n :: digitsFrom w (n+1) k

def tailPossible (w : Nat → Digit) (n : Nat) (s : Mask) : Prop := ∀ k, run s (digitsFrom w n k) ≠ 0

def singleton (q : State) : Mask := Fin.ofNat 8 (2^q.val)

theorem has_singleton : ∀ (p q : State), has (singleton p) q ↔ p=q := by decide

theorem has_zero : ∀ q : State, ¬ has 0 q := by decide

theorem run_zero_iff (s : Mask) : s=0 ↔ ∀ q : State, ¬has s q := by
  constructor
  · intro h q; subst s; exact has_zero q
  · intro h
    by_cases hn : s=0
    · exact hn
    · obtain ⟨q,hq⟩ := run_nonempty s hn
      exact False.elim (h q hq)

theorem prefix_split (w : Nat → Digit) (n k l : Nat) :
    digitsFrom w n (k+l) = digitsFrom w n k ++ digitsFrom w (n+k) l := by
  induction k generalizing n with
  | zero => simp [digitsFrom]
  | succ k ih =>
    rw [show k+1+l=k+l+1 by omega]
    simp only [digitsFrom,List.cons_append]
    rw [ih]
    rw [show n+1+k=n+(k+1) by omega]

theorem failed_extension (w : Nat → Digit) (n : Nat) (s : Mask) (k l : Nat)
    (h : run s (digitsFrom w n k)=0) : run s (digitsFrom w n (k+l))=0 := by
  rw [prefix_split,run_append,h,zero_run]

-- If arbitrarily long paths start in a finite mask, some initial bit can
-- itself sustain arbitrarily long paths. This is the finite-branching step.
theorem some_live (w : Nat → Digit) (n : Nat) (s : Mask) (h : tailPossible w n s) :
    ∃ q : State, has s q ∧ tailPossible w n (singleton q) := by
  classical
  by_cases he : ∃ q : State, has s q ∧ tailPossible w n (singleton q)
  · exact he
  exfalso
  have hneg := he
  have hf (q : State) (hq : has s q) : ∃ k, run (singleton q) (digitsFrom w n k)=0 := by
    have hn : ¬tailPossible w n (singleton q) := fun hh => hneg ⟨q,hq,hh⟩
    simpa [tailPossible] using hn
  have hk (q : State) : ∃ k, has s q → run (singleton q) (digitsFrom w n k)=0 := by
    by_cases hq : has s q
    · obtain ⟨k,hk⟩ := hf q hq
      exact ⟨k,fun _ => hk⟩
    · exact ⟨0,fun h => False.elim (hq h)⟩
  let k := fun q => Classical.choose (hk q)
  have hk' (q : State) := Classical.choose_spec (hk q)
  let N := k 0 + k 1 + k 2
  have hle (q : State) : k q ≤ N := by
    have hq : q=0 ∨ q=1 ∨ q=2 := by
      have hh : ∀ q : State, q=0 ∨ q=1 ∨ q=2 := by decide
      exact hh q
    rcases hq with hq|hq|hq <;> subst q <;> dsimp [N] <;> omega
  have hz (q : State) (hq : has s q) : run (singleton q) (digitsFrom w n N)=0 := by
    have he : N=k q+(N-k q) := by have := hle q; omega
    rw [he]
    exact failed_extension w n (singleton q) (k q) (N-k q) (hk' q hq)
  apply h N
  apply (run_zero_iff _).2
  intro q hq
  obtain ⟨p,hp,hpath⟩ := (run_exact s _ q).mp hq
  have hs : has (run (singleton p) (digitsFrom w n N)) q :=
    (run_exact _ _ _).mpr ⟨p, (has_singleton p p).mpr rfl, hpath⟩
  rw [hz p hp] at hs
  exact has_zero q hs

theorem live_next (w : Nat → Digit) (n : Nat) (p : State)
    (h : tailPossible w n (singleton p)) :
    ∃ q : State, carry p q (w n) ∧ tailPossible w (n+1) (singleton q) := by
  have ht : tailPossible w (n+1) (step (singleton p) (w n)) := by
    intro k
    exact h (k+1)
  obtain ⟨q,hq,hl⟩ := some_live w (n+1) _ ht
  obtain ⟨r,hr,hc⟩ := (step_exact _ _ _).mp hq
  have he := (has_singleton p r).mp hr
  subst r
  exact ⟨q,hc,hl⟩

-- Construct a compatible infinite path by recursively choosing a live child.
noncomputable def livePath (w : Nat → Digit) (n : Nat) (p : State)
    (h : tailPossible w n (singleton p)) : (k : Nat) → {q : State // tailPossible w (n+k) (singleton q)}
  | 0 => ⟨p,by simpa using h⟩
  | k+1 =>
    let x := livePath w n p h k
    let q := Classical.choose (live_next w (n+k) x.val x.property)
    ⟨q,by simpa [Nat.add_assoc] using (Classical.choose_spec (live_next w (n+k) x.val x.property)).2⟩

theorem livePath_step (w : Nat → Digit) (n : Nat) (p : State)
    (h : tailPossible w n (singleton p)) (k : Nat) :
    carry (livePath w n p h k).val (livePath w n p h (k+1)).val (w (n+k)) := by
  exact (Classical.choose_spec (live_next w (n+k) (livePath w n p h k).val (livePath w n p h k).property)).1

theorem infinite_path_exists (w : Nat → Digit) (s : Mask) (h : tailPossible w 0 s) :
    ∃ p : Nat → State, has s (p 0) ∧ ∀ k, carry (p k) (p (k+1)) (w k) := by
  obtain ⟨p,hp,hl⟩ := some_live w 0 s h
  refine ⟨fun k => (livePath w 0 p hl k).val, hp, ?_⟩
  intro k
  simpa using livePath_step w 0 p hl k

theorem full_infinite_path (w : Nat → Digit) (s : Mask) (h : full s) :
    ∃ p : Nat → State, has s (p 0) ∧ ∀ k, carry (p k) (p (k+1)) (w k) := by
  apply infinite_path_exists w s
  intro k
  exact full_nonzero _ (full_run s h _)

theorem full_extension (s : Mask) (u : List Digit) (w : Nat → Digit)
    (h : full (run s u)) :
    ∃ p : State, has s p ∧ ∃ q : Nat → State, path p u (q 0) ∧
      ∀ k, carry (q k) (q (k+1)) (w k) := by
  obtain ⟨q,hq,hc⟩ := full_infinite_path w (run s u) h
  obtain ⟨p,hp,ht⟩ := (run_exact s u (q 0)).mp hq
  exact ⟨p,hp,q,ht,hc⟩

theorem zero_excludes_prefix (s : Mask) (u : List Digit) (h : run s u=0) :
    ¬ ∃ p q : State, has s p ∧ path p u q := by
  rintro ⟨p,q,hp,ht⟩
  have hh := (run_exact s u q).mpr ⟨p,hp,ht⟩
  rw [h] at hh
  exact has_zero q hh

-- The two endpoint cycles and the larger-digit transitions proving that
-- every sufficiently close point on their right is in the achievement set.
theorem cycle74 : run 1 [7,4] = 1 := by decide
theorem cycle47 : run 2 [4,7] = 2 := by decide
theorem prefix00 : run 1 [0,0] = 1 := by decide
theorem prefix01 : run 1 [0,1] = 2 := by decide
theorem cycle_step7 : step 1 7 = 2 := by decide
theorem cycle_step4 : step 2 4 = 1 := by decide
theorem larger7_full : ∀ b : Digit, 7 < b.val → full (step 1 b) := by decide
theorem larger4_full : ∀ b : Digit, 4 < b.val → full (step 2 b) := by decide

def repeatWord (w : List Digit) : Nat → List Digit
  | 0 => []
  | n+1 => w ++ repeatWord w n

theorem repeated74 (n : Nat) : run 1 (repeatWord [7,4] n) = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [repeatWord,run_append,cycle74,ih]

theorem repeated47 (n : Nat) : run 2 (repeatWord [4,7] n) = 2 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [repeatWord,run_append,cycle47,ih]

-- Right-hand membership at either possible first differing digit position,
-- following an arbitrary number of full cycles.
theorem right_a_even (n : Nat) (b : Digit) (h : 7 < b.val) :
    full (run 1 ([0,0] ++ repeatWord [7,4] n ++ [b])) := by
  rw [run_append,run_append,prefix00,repeated74]
  exact larger7_full b h

theorem right_a_odd (n : Nat) (b : Digit) (h : 4 < b.val) :
    full (run 1 ([0,0] ++ repeatWord [7,4] n ++ [7,b])) := by
  rw [run_append,run_append,prefix00,repeated74]
  simp only [run,cycle_step7]
  exact larger4_full b h

theorem right_b_even (n : Nat) (b : Digit) (h : 4 < b.val) :
    full (run 1 ([0,1] ++ repeatWord [4,7] n ++ [b])) := by
  rw [run_append,run_append,prefix01,repeated47]
  exact larger4_full b h

theorem right_b_odd (n : Nat) (b : Digit) (h : 7 < b.val) :
    full (run 1 ([0,1] ++ repeatWord [4,7] n ++ [4,b])) := by
  rw [run_append,run_append,prefix01,repeated47]
  simp only [run,cycle_step4]
  exact larger7_full b h

-- Exact finite witnesses after arbitrarily many cycles.
theorem mismatch_a (n : Nat) : run 1 ([0,0] ++ repeatWord [7,4] n ++ [4,9]) = 0 := by
  rw [run_append,run_append,prefix00,repeated74]
  decide

theorem mismatch_b (n : Nat) : full (run 1 ([0,1] ++ repeatWord [4,7] n ++ [2])) := by
  rw [run_append,run_append,prefix01,repeated47]
  decide

theorem hole_a (n : Nat) : run 1 ([0,0] ++ repeatWord [7,4] n ++ [6,5])=0 := by
  rw [run_append,run_append,prefix00,repeated74]
  decide

theorem hole_b (n : Nat) : run 1 ([0,1] ++ repeatWord [4,7] n ++ [3,8])=0 := by
  rw [run_append,run_append,prefix01,repeated47]
  decide

-- Exact rational tails and finite initial digits. 197/396 in [.49,.50),
-- 89/396 in [.2,.3), 65/99 in [.65,.66), 38/99 in [.38,.39).
theorem rational_witnesses :
    (74:Rat)/99-1/4=197/396 ∧ (47:Rat)/99-1/4=89/396 ∧
    (74:Rat)/99-1/11=65/99 ∧ (47:Rat)/99-1/11=38/99 ∧
    (49:Rat)/100≤197/396 ∧ (197:Rat)/396<50/100 ∧
    (2:Rat)/10≤89/396 ∧ (89:Rat)/396<3/10 ∧
    (65:Rat)/100≤65/99 ∧ (65:Rat)/99<66/100 ∧
    (38:Rat)/100≤38/99 ∧ (38:Rat)/99<39/100 := by grind

theorem endpoint_values :
    (74:Rat)/9900=37/4950 ∧ (1:Rat)/100+47/9900=73/4950 ∧
    (0:Rat)<37/4950 ∧ (37:Rat)/4950<1/100 ∧
    (1:Rat)/100<73/4950 ∧ (73:Rat)/4950<2/100 := by grind

end DecimalGerms25

#print axioms DecimalGerms25.exact_block_digits
#print axioms DecimalGerms25.carry_exact
#print axioms DecimalGerms25.step_exact
#print axioms DecimalGerms25.run_exact
#print axioms DecimalGerms25.full_step
#print axioms DecimalGerms25.full_run
#print axioms DecimalGerms25.some_live
#print axioms DecimalGerms25.live_next
#print axioms DecimalGerms25.livePath_step
#print axioms DecimalGerms25.infinite_path_exists
#print axioms DecimalGerms25.full_infinite_path
#print axioms DecimalGerms25.full_extension
#print axioms DecimalGerms25.zero_excludes_prefix
#print axioms DecimalGerms25.repeated74
#print axioms DecimalGerms25.repeated47
#print axioms DecimalGerms25.right_a_even
#print axioms DecimalGerms25.right_a_odd
#print axioms DecimalGerms25.right_b_even
#print axioms DecimalGerms25.right_b_odd
#print axioms DecimalGerms25.mismatch_a
#print axioms DecimalGerms25.mismatch_b
#print axioms DecimalGerms25.hole_a
#print axioms DecimalGerms25.hole_b
#print axioms DecimalGerms25.rational_witnesses
#print axioms DecimalGerms25.endpoint_values
