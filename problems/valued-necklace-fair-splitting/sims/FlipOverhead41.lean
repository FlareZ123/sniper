import Std

namespace FlipOverhead41

/-- The state of a bead word at two times. A bead which has changed from its
initial state cannot change again. This condition is implied by exactly-once. -/
def noBacktrack {α : Type} (initial earlier later : α → Bool) : Prop :=
  ∀ i, earlier i ≠ initial i → later i = earlier i

/-- Returning to the initial word forces every intermediate word to be initial. -/
theorem noReturn {α : Type} {a b c : α → Bool}
    (h : noBacktrack a b c) (hc : c = a) : b = a := by
  funext i
  by_cases hb : b i = a i
  · exact hb
  · have he := h i hb
    rw [hc] at he
    exact he.symm

/-- Reaching the complement leaves no bead available to flip later. -/
theorem noAfterComplement {α : Type} {a b c : α → Bool}
    (h : noBacktrack a b c) (hb : ∀ i, b i = !a i) : c = b := by
  funext i
  apply h i
  rw [hb]
  cases a i <;> decide

/-- A good six-bead anchor at balance has exactly the two one-cut forms. -/
def anchor6 (b : Bool) (i : Fin 6) : Bool :=
  if i.val < 3 then b else !b

/-- Encode words as six-bit vectors to check the classification by finite
kernel computation, not a trusted external evaluator. -/
def word6 (x : Fin 64) (i : Fin 6) : Bool := x.val.testBit i.val

def countA6 (x : Fin 64) : Nat :=
  (List.finRange 6).countP (word6 x)

def cutCount6 (x : Fin 64) : Nat :=
  (List.finRange 5).countP (fun i =>
    word6 x ⟨i.val, by omega⟩ != word6 x ⟨i.val+1, by omega⟩)

theorem balancedGood6 : ∀ x : Fin 64, countA6 x = 3 → cutCount6 x = 1 →
    x = 7 ∨ x = 56 := by decide

theorem balancedGood6Function : ∀ x : Fin 64, countA6 x = 3 → cutCount6 x = 1 →
    (∀ i, word6 x i = anchor6 true i) ∨ (∀ i, word6 x i = anchor6 false i) := by decide

theorem complement7_56 : ∀ i : Fin 6, word6 7 i = !(word6 56 i) := by decide

theorem complement56_7 : ∀ i : Fin 6, word6 56 i = !(word6 7 i) := by decide

/-- Two balanced good states are the same or complementary. -/
theorem goodPair6 {a c : Fin 64}
    (ha : countA6 a = 3) (hca : cutCount6 a = 1)
    (hc : countA6 c = 3) (hcc : cutCount6 c = 1) :
    word6 c = word6 a ∨ (∀ i, word6 c i = !(word6 a i)) := by
  rcases balancedGood6 a ha hca with rfl | rfl <;>
    rcases balancedGood6 c hc hcc with rfl | rfl
  · exact Or.inl rfl
  · exact Or.inr complement56_7
  · exact Or.inr complement7_56
  · exact Or.inl rfl

theorem countCongruence6 {x y : Fin 64} (h : word6 x = word6 y) :
    countA6 x = countA6 y := by unfold countA6; rw [h]

/-- The central four-row obstruction: an exactly-once anchor with A counts
3,4,3,4 cannot have just one internal cut at both balanced rows. -/
theorem anchorObstruction6 (a b c d : Fin 64)
    (ha : countA6 a = 3) (hb : countA6 b = 4)
    (hc : countA6 c = 3) (hd : countA6 d = 4)
    (hbc : noBacktrack (word6 a) (word6 b) (word6 c))
    (hcd : noBacktrack (word6 a) (word6 c) (word6 d))
    : ¬ (cutCount6 a = 1 ∧ cutCount6 c = 1) := by
  intro h
  rcases goodPair6 ha h.1 hc h.2 with he | he
  · have hh := countCongruence6 (noReturn hbc he)
    omega
  · have hh := countCongruence6 (noAfterComplement hcd he)
    omega

/-- Arithmetic in the phase selection: a total increment of at least 24h-1
and imbalance variation at most 4h-2 force each signed count >=10h+1. -/
theorem phaseCounts (h a b : Nat) (hh : 1 ≤ h)
    (ht : 24*h-1 ≤ a+b) (h1 : a ≤ b+4*h-2)
    (h2 : b ≤ a+4*h-2) : 10*h+1 ≤ a ∧ 10*h+1 ≤ b := by omega

theorem regionBudget (C : Nat) : 4*(24*(C+1)) ≤ 97*(C+1)-C := by omega

theorem incidenceProbability : 97^4 < 600*24*9^4 := by decide

theorem incidenceColorCount (C : Nat) :
    240000*(C+1) + 2*(97*(C+1)) - 1 = 240194*(C+1)-1 := by omega


/-- The four-bead anchor used in the paired-gadget strengthening. -/
def word4 (x : Fin 16) (i : Fin 4) : Bool := x.val.testBit i.val

def countA4 (x : Fin 16) : Nat :=
  (List.finRange 4).countP (word4 x)

def cutCount4 (x : Fin 16) : Nat :=
  (List.finRange 3).countP (fun i =>
    word4 x ⟨i.val, by omega⟩ != word4 x ⟨i.val+1, by omega⟩)

theorem balancedGood4 : ∀ x : Fin 16, countA4 x = 2 → cutCount4 x = 1 →
    x = 3 ∨ x = 12 := by decide

theorem complement3_12 : ∀ i : Fin 4, word4 3 i = !(word4 12 i) := by decide

theorem complement12_3 : ∀ i : Fin 4, word4 12 i = !(word4 3 i) := by decide

theorem goodPair4 {a c : Fin 16}
    (ha : countA4 a = 2) (hca : cutCount4 a = 1)
    (hc : countA4 c = 2) (hcc : cutCount4 c = 1) :
    word4 c = word4 a ∨ (∀ i, word4 c i = !(word4 a i)) := by
  rcases balancedGood4 a ha hca with rfl | rfl <;>
    rcases balancedGood4 c hc hcc with rfl | rfl
  · exact Or.inl rfl
  · exact Or.inr complement12_3
  · exact Or.inr complement3_12
  · exact Or.inl rfl

theorem countCongruence4 {x y : Fin 16} (h : word4 x = word4 y) :
    countA4 x = countA4 y := by unfold countA4; rw [h]

/-- A balanced good anchor with an earlier forced imbalance is fully flipped. -/
theorem earlyAnchor4 (a b c : Fin 16)
    (ha : countA4 a = 2) (hb : countA4 b ≠ 2) (hc : countA4 c = 2)
    (hca : cutCount4 a = 1) (hcc : cutCount4 c = 1)
    (hbc : noBacktrack (word4 a) (word4 b) (word4 c)) :
    ∀ i, word4 c i = !(word4 a i) := by
  rcases goodPair4 ha hca hc hcc with he | he
  · exfalso
    apply hb
    exact (countCongruence4 (noReturn hbc he)).trans ha
  · exact he

/-- A balanced good anchor with a later forced imbalance is untouched. -/
theorem lateAnchor4 (a c d : Fin 16)
    (ha : countA4 a = 2) (hc : countA4 c = 2) (hd : countA4 d ≠ 2)
    (hca : cutCount4 a = 1) (hcc : cutCount4 c = 1)
    (hcd : noBacktrack (word4 a) (word4 c) (word4 d)) :
    word4 c = word4 a := by
  rcases goodPair4 ha hca hc hcc with he | he
  · exact he
  · exfalso
    apply hd
    exact (countCongruence4 (noAfterComplement hcd he)).trans hc

/-- When exactly one of two adjacent anchors is fully flipped, an initially
uncut boundary between them becomes cut. -/
theorem pairedBoundary (x y x' y' : Bool) (h : x = y)
    (hf : x' = !x ∧ y' = y ∨ x' = x ∧ y' = !y) : x' ≠ y' := by
  cases x <;> cases y <;> cases x' <;> cases y' <;> simp_all

theorem pairedEarlyLate4 (a b c e f g : Fin 16)
    (ha : countA4 a = 2) (hb : countA4 b ≠ 2) (hc : countA4 c = 2)
    (he : countA4 e = 2) (hf : countA4 f = 2) (hg : countA4 g ≠ 2)
    (hca : cutCount4 a = 1) (hcc : cutCount4 c = 1)
    (hce : cutCount4 e = 1) (hcf : cutCount4 f = 1)
    (hbc : noBacktrack (word4 a) (word4 b) (word4 c))
    (hfg : noBacktrack (word4 e) (word4 f) (word4 g))
    (hjoin : word4 a 3 = word4 e 0) : word4 c 3 ≠ word4 f 0 := by
  apply pairedBoundary (word4 a 3) (word4 e 0) _ _ hjoin
  left
  exact ⟨earlyAnchor4 a b c ha hb hc hca hcc hbc 3,
    congrFun (lateAnchor4 e f g he hf hg hce hcf hfg) 0⟩

theorem sevenPhaseCounts (h a b : Nat) (hh : 1 ≤ h)
    (ht : 32*h-1 ≤ a+b) (h1 : a ≤ b+4*h-2)
    (h2 : b ≤ a+4*h-2) : 14*h+1 ≤ a ∧ 14*h+1 ≤ b := by omega

theorem sevenRegionBudget (C : Nat) : 7*(32*(C+1)) ≤ 225*(C+1)-C := by omega

theorem sevenIncidenceProbability : 225^4 < 27*96*35*13^4 := by decide

theorem pairedIncidenceProbability : 225^4 < 81*32*35*13^4 := by decide

theorem sevenUnionExponent : 864*(3*225+4*5) < 20000*31 := by decide

#print axioms balancedGood4
#print axioms earlyAnchor4
#print axioms lateAnchor4
#print axioms pairedBoundary
#print axioms pairedEarlyLate4
#print axioms sevenPhaseCounts
#print axioms sevenRegionBudget
#print axioms sevenIncidenceProbability
#print axioms pairedIncidenceProbability
#print axioms sevenUnionExponent

#print axioms noReturn
#print axioms noAfterComplement
#print axioms balancedGood6
#print axioms balancedGood6Function
#print axioms goodPair6
#print axioms anchorObstruction6
#print axioms phaseCounts
#print axioms regionBudget
#print axioms incidenceProbability
#print axioms incidenceColorCount

/-- The imbalance direction in each phase can be arbitrary. -/
theorem anchorObstruction6General (a b c d : Fin 64)
    (ha : countA6 a = 3) (hb : countA6 b ≠ 3)
    (hc : countA6 c = 3) (hd : countA6 d ≠ 3)
    (hbc : noBacktrack (word6 a) (word6 b) (word6 c))
    (hcd : noBacktrack (word6 a) (word6 c) (word6 d))
    : ¬ (cutCount6 a = 1 ∧ cutCount6 c = 1) := by
  intro h
  rcases goodPair6 ha h.1 hc h.2 with he | he
  · exact hb ((countCongruence6 (noReturn hbc he)).trans ha)
  · exact hd ((countCongruence6 (noAfterComplement hcd he)).trans hc)

#print axioms anchorObstruction6General

end FlipOverhead41
