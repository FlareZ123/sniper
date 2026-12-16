import Std.Tactic

namespace LogType5

/-- A block has a length (convergent denominator) and a multiplicity. -/
structure Block where
  q : Nat
  n : Nat
  deriving Repr, DecidableEq

def cost : List Block → Nat
  | [] => 0
  | b::bs => b.q*b.n+cost bs

def count : List Block → Nat
  | [] => 0
  | b::bs => b.n+count bs

def largeCount (Q : Nat) : List Block → Nat
  | [] => 0
  | b::bs => (if Q ≤ b.q then b.n else 0)+largeCount Q bs

def smallCount (Q : Nat) : List Block → Nat
  | [] => 0
  | b::bs => (if b.q < Q then b.n else 0)+smallCount Q bs

def smallLevels (Q : Nat) : List Block → Nat
  | [] => 0
  | b::bs => (if b.q < Q then 1 else 0)+smallLevels Q bs

def boundedSmall (Q B : Nat) : List Block → Prop
  | [] => True
  | b::bs => (b.q < Q → b.n ≤ B) ∧ boundedSmall Q B bs

/-- The sum of large multiplicities is controlled by total occupied length,
not by the number of denominator levels. This is the no-log-loss step. -/
theorem largeCost (Q : Nat) (bs : List Block) : Q * largeCount Q bs ≤ cost bs := by
  induction bs with
  | nil => simp [largeCount,cost]
  | cons b bs ih =>
    by_cases h : Q ≤ b.q
    · simp [largeCount,cost,h,Nat.mul_add]
      have hb := Nat.mul_le_mul_right b.n h
      omega
    · simp [largeCount,cost,h]
      omega

theorem smallBound (Q B : Nat) (bs : List Block) (h : boundedSmall Q B bs) :
    smallCount Q bs ≤ B * smallLevels Q bs := by
  induction bs with
  | nil => simp [smallCount,smallLevels]
  | cons b bs ih =>
    obtain ⟨hb,ht⟩ := h
    have htail := ih ht
    by_cases hq : b.q < Q
    · simp [smallCount,smallLevels,hq,Nat.mul_add]
      have hbn := hb hq
      omega
    · simp [smallCount,smallLevels,hq]
      exact htail

theorem splitCount (Q : Nat) (bs : List Block) :
    count bs = largeCount Q bs + smallCount Q bs := by
  induction bs with
  | nil => simp [count,largeCount,smallCount]
  | cons b bs ih =>
    by_cases h : Q ≤ b.q
    · have h' : ¬ b.q < Q := by omega
      simp [count,largeCount,smallCount,h,h',ih]
      omega
    · have h' : b.q < Q := by omega
      simp [count,largeCount,smallCount,h,h',ih]
      omega

theorem levelBound (Q : Nat) (bs : List Block) : smallLevels Q bs ≤ bs.length := by
  induction bs with
  | nil => simp [smallLevels]
  | cons b bs ih =>
    by_cases h : b.q < Q <;> simp [smallLevels,h] <;> omega

/-- Arbitrary finite disjoint block packing: large blocks occupy >=Q sites;
    each small level contributes <=B blocks. -/
theorem greedyCutoff (Q B X : Nat) (hQ : 0 < Q) (bs : List Block)
    (hc : cost bs ≤ X) (hb : boundedSmall Q B bs) :
    count bs ≤ X/Q + B*smallLevels Q bs := by
  have hlarge := Nat.le_trans (largeCost Q bs) hc
  have hdiv : largeCount Q bs ≤ X/Q := (Nat.le_div_iff_mul_le hQ).2 (by simpa [Nat.mul_comm] using hlarge)
  have hs := smallBound Q B bs hb
  rw [splitCount Q bs]
  omega

theorem greedyCutoffAllLevels (Q B X : Nat) (hQ : 0 < Q) (bs : List Block)
    (hc : cost bs ≤ X) (hb : boundedSmall Q B bs) :
    count bs ≤ X/Q + B*bs.length := by
  have h := greedyCutoff Q B X hQ bs hc hb
  have h' := Nat.mul_le_mul_left B (levelBound Q bs)
  omega

/-- Actual greedy decomposition of an integer prefix using descending lengths.
    No property of continued fractions is needed for length conservation. -/
def pack : Nat → List Nat → List Block × Nat
  | X, [] => ([],X)
  | X, q::qs =>
    let (bs,r) := pack (X%q) qs
    (⟨q,X/q⟩::bs,r)

theorem packCost (X : Nat) (qs : List Nat) :
    cost (pack X qs).1 + (pack X qs).2 = X := by
  induction qs generalizing X with
  | nil => simp [pack,cost]
  | cons q qs ih =>
    simp only [pack,cost]
    have h := ih (X%q)
    have hd := Nat.mod_add_div X q
    omega

theorem packLen (X : Nat) (qs : List Nat) : (pack X qs).1.length = qs.length := by
  induction qs generalizing X with
  | nil => simp [pack]
  | cons q qs ih => simp [pack, ih]

theorem packBound (X : Nat) (qs : List Nat) : cost (pack X qs).1 ≤ X := by
  have h := packCost X qs
  omega

/-- Formalizes the disjoint-length argument on the actual greedy packing. -/
theorem packedCutoff (Q B X : Nat) (hQ : 0 < Q) (qs : List Nat)
    (hb : boundedSmall Q B (pack X qs).1) :
    count (pack X qs).1 ≤ X/Q + B*qs.length := by
  have h := greedyCutoffAllLevels Q B X hQ (pack X qs).1 (packBound X qs) hb
  rw [packLen] at h
  exact h

#print axioms largeCost
#print axioms smallBound
#print axioms splitCount
#print axioms levelBound
#print axioms greedyCutoff
#print axioms greedyCutoffAllLevels
#print axioms packCost
#print axioms packLen
#print axioms packBound
#print axioms packedCutoff

end LogType5
