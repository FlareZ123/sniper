import GreedyPeriodic118

namespace FiniteGreedy118
open GreedyPeriodic118

/-- The mask stores the finite prefix and one period, at their literal indices. -/
def index (t p n : Nat) : Nat := if n<t then n else t + (n-t)%p

def member (mask t p n : Nat) : Prop := mask.testBit (index t p n) = true

theorem member_periodic (mask t p : Nat) : PeriodicFrom (member mask t p) p t := by
  intro n hn
  unfold member index
  rw [ite_eq_right (by omega : ¬ n+p<t),ite_eq_right (by omega : ¬ n<t)]
  have he : n+p-t = n-t+p := by omega
  rw [he,Nat.add_mod]
  simp

/-- A union of finite bit masks, independent of how the masks are produced. -/
def bitUnion (l : List α) (f : α → Nat) : Nat :=
  l.foldr (fun a z => f a ||| z) 0

theorem bitUnion_test (l : List α) (f : α → Nat) (n : Nat) :
    (bitUnion l f).testBit n = true ↔ ∃ a, a ∈ l ∧ (f a).testBit n = true := by
  induction l with
  | nil => simp [bitUnion]
  | cons a l ih =>
    simp only [bitUnion, List.foldr_cons, Nat.testBit_or, Bool.or_eq_true, List.mem_cons]
    change ((f a).testBit n = true ∨ (bitUnion l f).testBit n = true) ↔ _
    rw [ih]
    constructor
    · rintro (ha | ⟨b,hb,hfb⟩)
      · exact ⟨a,Or.inl rfl,ha⟩
      · exact ⟨b,Or.inr hb,hfb⟩
    · rintro ⟨b,hb,hfb⟩
      rcases hb with rfl | hb
      · exact Or.inl hfb
      · exact Or.inr ⟨b,hb,hfb⟩

/-- Literal membership mask on indices below N. -/
def expanded (mask t p N : Nat) : Nat :=
  bitUnion (List.range N) fun a => if mask.testBit (index t p a) then 2^a else 0

theorem expanded_test (mask t p N n : Nat) :
    (expanded mask t p N).testBit n = true ↔ n<N ∧ member mask t p n := by
  unfold expanded
  rw [bitUnion_test]
  simp only [List.mem_range]
  constructor
  · rintro ⟨a,ha,htest⟩
    split at htest
    next hm =>
      rw [Nat.testBit_two_pow,decide_eq_true_eq] at htest
      subst a
      exact ⟨ha,hm⟩
    next hm => simp at htest
  · rintro ⟨hn,hm⟩
    exact ⟨n,hn,by simp [member] at hm; simp [hm]⟩

/-- For each larger accepted summand b, shift all accepted smaller summands
    by b. The truncation modulo 2^b forbids equal summands. -/
def sumMask (bits N : Nat) : Nat :=
  bitUnion (List.range N) fun b =>
    if bits.testBit b then (bits % 2^b) <<< b else 0

theorem sumMask_test (bits N n : Nat) :
    (sumMask bits N).testBit n = true ↔
    ∃ a b, a<b ∧ b<N ∧ bits.testBit a = true ∧ bits.testBit b = true ∧ a+b=n := by
  unfold sumMask
  rw [bitUnion_test]
  simp only [List.mem_range]
  constructor
  · rintro ⟨b,hb,hs⟩
    split at hs
    next hbit =>
      rw [Nat.testBit_shiftLeft, Nat.testBit_mod_two_pow] at hs
      simp only [Bool.and_eq_true,decide_eq_true_eq] at hs
      exact ⟨n-b,b,hs.2.1,hb,hs.2.2,hbit,by omega⟩
    next hbit => simp at hs
  · rintro ⟨a,b,hab,hb,ha,hbit,hsum⟩
    refine ⟨b,hb,?_⟩
    simp only [hbit,ite_true,Nat.testBit_shiftLeft,Nat.testBit_mod_two_pow,
      Bool.and_eq_true,decide_eq_true_eq]
    have he : n-b=a := by omega
    rw [he]
    exact ⟨by omega,hab,ha⟩

theorem sumMask_expanded (mask t p N n : Nat) (hn : n<N) :
    (sumMask (expanded mask t p N) N).testBit n = true ↔ RestrictedSum (member mask t p) n := by
  rw [sumMask_test]
  constructor
  · rintro ⟨a,b,hab,hb,ha,hbit,hs⟩
    exact ⟨a,b,hab,(expanded_test ..).mp ha |>.2,(expanded_test ..).mp hbit |>.2,hs⟩
  · rintro ⟨a,b,hab,ha,hb,hs⟩
    exact ⟨a,b,hab,by omega,(expanded_test ..).mpr ⟨by omega,ha⟩,
      (expanded_test ..).mpr ⟨by omega,hb⟩,hs⟩

/-- Boolean verification of seeds and the strict recurrence on a finite range. -/
def check (bits sums f g N : Nat) : Bool :=
  (List.range N).all fun n => if n≤g then bits.testBit n == decide (n=f ∨ n=g)
                              else bits.testBit n != sums.testBit n

theorem checked_greedy (f g p t mask bits sums : Nat)
    (hp : 0<p)
    (hbits : expanded mask t p (max (g+1) (2*t+3*p)+p) = bits)
    (hsums : sumMask bits (max (g+1) (2*t+3*p)+p) = sums)
    (hc : check bits sums f g (max (g+1) (2*t+3*p)+p) = true) :
    Greedy f g (member mask t p) := by
  let N := max (g+1) (2*t+3*p)+p
  have hN : g<N := by
    have := Nat.le_max_left (g+1) (2*t+3*p)
    dsimp [N]
    omega
  have hbits' : ∀ n, n<N → (bits.testBit n = true ↔ member mask t p n) := by
    intro n hn
    rw [← hbits,expanded_test]
    exact ⟨fun h => h.2, fun h => ⟨hn,h⟩⟩
  have hsums' : ∀ n, n<N → (sums.testBit n = true ↔ RestrictedSum (member mask t p) n) := by
    intro n hn
    rw [← hsums,← hbits]
    exact sumMask_expanded _ _ _ _ _ hn
  unfold check at hc
  rw [List.all_eq_true] at hc
  apply finite_certificate hp (member_periodic mask t p)
  · intro n hn
    have hlt : n<N := by omega
    have h := hc n (List.mem_range.mpr hlt)
    rw [ite_eq_left hn] at h
    rw [← hbits' n hlt]
    have he : bits.testBit n = decide (n=f ∨ n=g) := by simpa only [beq_iff_eq] using h
    rw [he,decide_eq_true_eq]
  · intro n hn hlt
    have h := hc n (List.mem_range.mpr hlt)
    rw [ite_eq_right (by omega : ¬n≤g)] at h
    rw [← hbits' n hlt,← hsums' n hlt]
    cases h1 : bits.testBit n <;> cases h2 : sums.testBit n <;> simp_all

end FiniteGreedy118

#print axioms FiniteGreedy118.member_periodic
#print axioms FiniteGreedy118.expanded_test
#print axioms FiniteGreedy118.sumMask_test
#print axioms FiniteGreedy118.sumMask_expanded
#print axioms FiniteGreedy118.checked_greedy
