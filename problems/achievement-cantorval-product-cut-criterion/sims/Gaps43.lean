import Std

namespace Gaps43

-- A finite word represents a subset of the nonnegative integers;
-- missing positions (including those past the end) are false.
def bit (w : List Bool) (i : Nat) : Bool := w[i]?.getD false

-- For each position p, with current bit c and preceding bit a,
-- write the membership bits at 4p,4p+1,4p+2,4p+3.
-- The terminal block handles the possible last digit 5.
def encode (a : Bool) : List Bool → List Bool
  | [] => [false,a,false,false]
  | c::w => c::a::c::c::encode c w

def starts (a : Bool) : List Bool → Nat
  | [] => 0
  | c::w => (if !a && c then 1 else 0) + starts c w

def ends (a : Bool) : List Bool → Nat
  | [] => if a then 1 else 0
  | c::w => (if a && !c then 1 else 0) + ends c w

def holes (a b : Bool) : List Bool → Nat
  | [] => 0
  | c::w => (if a && !b && c then 1 else 0) + holes b c w

theorem balance (a : Bool) (w : List Bool) :
    ends a w = starts a w + (if a then 1 else 0) := by
  induction w generalizing a with
  | nil => cases a <;> simp [ends, starts]
  | cons c w ih =>
      cases a <;> cases c <;> simp [ends, starts, ih] <;> omega

theorem encoded_starts (a : Bool) (w : List Bool) :
    starts a (encode a w) = 2 * starts a w + ends a w := by
  induction w generalizing a with
  | nil => cases a <;> decide
  | cons c w ih =>
      cases a <;> cases c <;> simp [encode, starts, ends, ih] <;> omega

theorem encoded_holes (a : Bool) (w : List Bool) :
    holes a a (encode a w) = starts a w + ends a w := by
  induction w generalizing a with
  | nil => cases a <;> decide
  | cons c w ih =>
      cases a <;> cases c <;> simp [encode, starts, ends, holes, ih] <;> omega

def word : Nat → List Bool
  | 0 => [true]
  | n+1 => encode false (word n)

theorem all_run_counts (n : Nat) : starts false (word n) = 3^n := by
  induction n with
  | zero => decide
  | succ n ih =>
      simp only [word, encoded_starts, balance, Bool.false_eq_true, ite_false, Nat.add_zero, ih, Nat.pow_succ]
      omega

theorem all_small_gap_counts (n : Nat) : holes false false (word (n+1)) = 2*3^n := by
  simp only [word, encoded_holes, balance, Bool.false_eq_true, ite_false, Nat.add_zero, all_run_counts]
  omega

-- Exact membership bridge from the word to base-four pref integers.
theorem bit_cons4 (a b c d : Bool) (w : List Bool) (i : Nat) :
    bit (a::b::c::d::w) (i+4) = bit w i := by rfl

theorem bit_cons (a : Bool) (w : List Bool) (i : Nat) :
    bit (a::w) (i+1) = bit w i := by rfl

theorem bit_previous (a : Bool) (w : List Bool) (i : Nat) :
    bit (a::w) i = (if i=0 then a else bit w (i-1)) := by
  cases i <;> simp [bit]

theorem block_bits (a : Bool) (w : List Bool) (i : Nat) :
    bit (encode a w) (4*i) = bit w i ∧
    bit (encode a w) (4*i+1) = (if i=0 then a else bit w (i-1)) ∧
    bit (encode a w) (4*i+2) = bit w i ∧
    bit (encode a w) (4*i+3) = bit w i := by
  induction w generalizing a i with
  | nil =>
    cases i with
    | zero => simp [bit, encode]
    | succ i =>
      have h0 : 4*(i+1) = 4*i+4 := by omega
      have h1 : 4*(i+1)+1 = (4*i+1)+4 := by omega
      have h2 : 4*(i+1)+2 = (4*i+2)+4 := by omega
      have h3 : 4*(i+1)+3 = (4*i+3)+4 := by omega
      rw [h1,h2,h3,h0]
      simp [encode, bit]
  | cons c w ih =>
    cases i with
    | zero => simp [bit, encode]
    | succ i =>
      have h := ih c i
      have h0 : 4*(i+1) = 4*i+4 := by omega
      have h1 : 4*(i+1)+1 = (4*i+1)+4 := by omega
      have h2 : 4*(i+1)+2 = (4*i+2)+4 := by omega
      have h3 : 4*(i+1)+3 = (4*i+3)+4 := by omega
      rw [h1,h2,h3,h0]
      simp only [encode, bit_cons, Nat.succ_ne_zero, ite_false, Nat.add_sub_cancel]
      rw [bit_previous c w i]
      exact h

-- Prefix set of the actual digits 0,2,3,5, with no truncation of the
-- possible carry from digit 5.
def pref : Nat → Nat → Prop
  | 0, p => p = 0
  | n+1, p => ∃ q, pref n q ∧ (p=4*q ∨ p=4*q+2 ∨ p=4*q+3 ∨ p=4*q+5)

theorem prefix_block0 (n i : Nat) : pref (n+1) (4*i) ↔ pref n i := by
  constructor
  · rintro ⟨q,h,hp⟩
    rcases hp with h0|h2|h3|h5 <;> try omega
    have : q=i := by omega
    simpa only [this] using h
  · intro h
    exact ⟨i,h,Or.inl rfl⟩

theorem prefix_block1 (n i : Nat) : pref (n+1) (4*i+1) ↔ i>0 ∧ pref n (i-1) := by
  constructor
  · rintro ⟨q,h,hp⟩
    rcases hp with h0|h2|h3|h5 <;> try omega
    have hq : q=i-1 := by omega
    exact ⟨by omega,hq ▸ h⟩
  · rintro ⟨hi,h⟩
    exact ⟨i-1,h,Or.inr (Or.inr (Or.inr (by omega)))⟩

theorem prefix_block2 (n i : Nat) : pref (n+1) (4*i+2) ↔ pref n i := by
  constructor
  · rintro ⟨q,h,hp⟩
    rcases hp with h0|h2|h3|h5 <;> try omega
    have : q=i := by omega
    simpa only [this] using h
  · intro h
    exact ⟨i,h,Or.inr (Or.inl rfl)⟩

theorem prefix_block3 (n i : Nat) : pref (n+1) (4*i+3) ↔ pref n i := by
  constructor
  · rintro ⟨q,h,hp⟩
    rcases hp with h0|h2|h3|h5 <;> try omega
    have : q=i := by omega
    simpa only [this] using h
  · intro h
    exact ⟨i,h,Or.inr (Or.inr (Or.inl rfl))⟩

theorem exact_prefix (n p : Nat) : bit (word n) p = true ↔ pref n p := by
  induction n generalizing p with
  | zero => cases p <;> simp [word, bit, pref]
  | succ n ih =>
    let i := p/4
    have hp : p = 4*i + p%4 := by dsimp [i]; omega
    have h := block_bits false (word n) i
    have hr : p%4=0 ∨ p%4=1 ∨ p%4=2 ∨ p%4=3 := by omega
    rcases hr with h0|h1|h2|h3
    · have he : p=4*i := by omega
      rw [he,word,h.1,prefix_block0,ih]
    · rw [hp,h1,word,h.2.1,prefix_block1]
      by_cases hi : i=0
      · simp [hi]
      · simp only [hi, ite_false, ih]
        exact ⟨fun h => ⟨by omega,h⟩, And.right⟩
    · rw [hp,h2,word,h.2.2.1,prefix_block2,ih]
    · rw [hp,h3,word,h.2.2.2,prefix_block3,ih]

-- Literal (not just automaton-state) count of 101 patterns.
def literalHoles : List Bool → Nat
  | a::b::c::w => (if a && !b && c then 1 else 0) + literalHoles (b::c::w)
  | _ => 0

theorem holes_literal (a b : Bool) (w : List Bool) :
    holes a b w = literalHoles (a::b::w) := by
  induction w generalizing a b with
  | nil => rfl
  | cons c w ih => simp only [holes, literalHoles, ih]

theorem unpadded_holes (w : List Bool) :
    holes false false w = literalHoles w := by
  rw [holes_literal]
  cases w with
  | nil => rfl
  | cons c w => cases w <;> simp [literalHoles]

def holeAt (w : List Bool) (i : Nat) : Bool := bit w i && !bit w (i+1) && bit w (i+2)

theorem hole_shift (a : Bool) (w : List Bool) (i : Nat) :
    holeAt (a::w) (i+1) = holeAt w i := by rfl

theorem literal_holes_cons (a : Bool) (w : List Bool) :
    literalHoles (a::w) = (if holeAt (a::w) 0 then 1 else 0) + literalHoles w := by
  cases w with
  | nil => simp [literalHoles, holeAt, bit]
  | cons b w => cases w <;> simp [literalHoles, holeAt, bit]

theorem literal_count (w : List Bool) :
    literalHoles w = (List.range w.length).countP (holeAt w) := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    rw [literal_holes_cons, ih, List.length_cons, List.range_succ_eq_map, List.countP_cons, List.countP_map]
    have he : holeAt (a::w) ∘ Nat.succ = holeAt w := by funext i; exact hole_shift a w i
    rw [he]
    omega

def gapStarts (n : Nat) : List Nat := (List.range (word n).length).filter (holeAt (word n))

theorem gapStarts_count (n : Nat) : (gapStarts (n+1)).length = 2*3^n := by
  rw [gapStarts, ← List.countP_eq_length_filter, ← literal_count, ← unpadded_holes, all_small_gap_counts]

theorem gapStarts_mem (n p : Nat) : p ∈ gapStarts n ↔
    pref n p ∧ ¬ pref n (p+1) ∧ pref n (p+2) := by
  rw [gapStarts,List.mem_filter,List.mem_range]
  have hnot : ∀ b : Bool, (!b) = true ↔ ¬ b = true := by intro b; cases b <;> decide
  simp only [holeAt, Bool.and_eq_true, hnot, exact_prefix]
  constructor
  · rintro ⟨_,⟨h0,h1⟩,h2⟩
    exact ⟨h0,h1,h2⟩
  · rintro ⟨h0,h1,h2⟩
    refine ⟨?_,⟨h0,h1⟩,h2⟩
    by_cases hn : p < (word n).length
    · exact hn
    · have hb : bit (word n) p = true := (exact_prefix n p).2 h0
      have hh : (word n)[p]? = none := List.getElem?_eq_none (by omega)
      simp [bit,hh] at hb

theorem gapStarts_nodup (n : Nat) : (gapStarts n).Nodup := by
  exact List.Nodup.sublist List.filter_sublist List.nodup_range

-- A finite approximant after scaling coordinates by 4^n.
def approx (n : Nat) (x : Rat) : Prop :=
  ∃ q, pref n q ∧ (q : Rat) ≤ x ∧ x ≤ (q : Rat)+5/3

theorem literal_gap (n p : Nat) (h : p ∈ gapStarts n) :
    approx n ((p:Rat)+5/3) ∧ approx n ((p:Rat)+2) ∧
    ∀ x : Rat, (p:Rat)+5/3 < x → x < (p:Rat)+2 → ¬ approx n x := by
  obtain ⟨hp,hn,hp2⟩ := (gapStarts_mem n p).1 h
  have hcast : ((p+2:Nat):Rat) = (p:Rat)+2 := by simp [Rat.natCast_add]
  refine ⟨⟨p,hp,by grind,by grind⟩,⟨p+2,hp2,by rw [hcast]; grind,by rw [hcast]; grind⟩,?_⟩
  rintro x hl hr ⟨q,hq,hql,hqr⟩
  have he : q ≠ p+1 := by intro hh; exact hn (hh ▸ hq)
  have hb : q≤p ∨ p+2≤q := by omega
  rcases hb with hb|hb
  · have hh : (q:Rat) ≤ (p:Rat) := Rat.natCast_le_natCast.mpr hb
    grind
  · have hh : ((p+2:Nat):Rat) ≤ (q:Rat) := Rat.natCast_le_natCast.mpr hb
    rw [hcast] at hh
    grind

-- Any two integer starts in a run give a chain of overlapping hull intervals.
-- This exact integer recurrence is the central consecutive run.
def low : Nat → Nat
  | 0 => 0
  | n+1 => 4*low n+2

def high : Nat → Nat
  | 0 => 0
  | n+1 => 4*high n+3

theorem central_run (n p : Nat) (hl : low n ≤ p) (hr : p ≤ high n) : pref n p := by
  induction n generalizing p with
  | zero => simp [low,high] at hl hr; simp [pref]; omega
  | succ n ih =>
    simp only [low,high] at hl hr
    let i := p/4
    have hdiv : p = 4*i+p%4 := by dsimp [i]; omega
    have hrange : p%4=0 ∨ p%4=1 ∨ p%4=2 ∨ p%4=3 := by omega
    rcases hrange with h0|h1|h2|h3
    · have hp : p=4*i := by omega
      rw [hp,prefix_block0]
      apply ih <;> omega
    · have hp : p=4*i+1 := by omega
      rw [hp,prefix_block1]
      refine ⟨by omega,ih _ ?_ ?_⟩ <;> omega
    · have hp : p=4*i+2 := by omega
      rw [hp,prefix_block2]
      apply ih <;> omega
    · have hp : p=4*i+3 := by omega
      rw [hp,prefix_block3]
      apply ih <;> omega

theorem central_run_endpoints (n : Nat) :
    3*low n+2=2*4^n ∧ high n+1=4^n := by
  induction n with
  | zero => decide
  | succ n ih => simp only [low,high,Nat.pow_succ]; omega

#print axioms encoded_starts
#print axioms encoded_holes
#print axioms all_run_counts
#print axioms all_small_gap_counts
#print axioms exact_prefix
#print axioms gapStarts_count
#print axioms gapStarts_mem
#print axioms gapStarts_nodup
#print axioms literal_gap
#print axioms central_run
#print axioms central_run_endpoints

end Gaps43
