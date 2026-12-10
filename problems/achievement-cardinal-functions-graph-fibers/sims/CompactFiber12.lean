import Std
import Std.Tactic

namespace CompactFiber12

def bitValue (b : Bool) : Nat := if b then 1 else 0

def value : List Bool → Nat
  | [] => 0
  | b :: bs => bitValue b + 2 * value bs

theorem value_lt (bs : List Bool) : value bs < 2 ^ bs.length := by
  induction bs with
  | nil => simp [value]
  | cons b bs ih =>
    cases b <;> simp [value, bitValue, Nat.pow_succ] <;> omega

def encode : Nat → Nat → List Bool
  | 0, _ => []
  | m+1, n => (n % 2 == 1) :: encode m (n/2)

theorem encode_length (m n : Nat) : (encode m n).length = m := by
  induction m generalizing n with
  | zero => rfl
  | succ m ih => simp [encode, ih]

theorem encode_value (m n : Nat) (hn : n < 2^m) : value (encode m n) = n := by
  induction m generalizing n with
  | zero => simp at hn; simp [encode, value]; omega
  | succ m ih =>
    have hp : n/2 < 2^m := by rw [Nat.pow_succ] at hn; omega
    have he := ih (n/2) hp
    simp only [encode, value, he, bitValue]
    by_cases h : n%2=1
    · simp [h]; omega
    · simp [h]; omega

theorem value_injective (bs cs : List Bool) (hl : bs.length = cs.length)
    (hv : value bs = value cs) : bs = cs := by
  induction bs generalizing cs with
  | nil => cases cs <;> simp_all
  | cons b bs ih =>
    cases cs with
    | nil => simp at hl
    | cons c cs =>
      have ht : bs.length=cs.length := by simpa using hl
      cases b <;> cases c <;> simp [value, bitValue] at hv ⊢ <;> try omega
      all_goals exact ih cs ht (by omega)

abbrev Atom := Nat × Bool × Nat
abbrev Pattern := List Atom

def weight : Pattern → Nat
  | [] => 0
  | t :: ts => t.2.2 + weight ts

def score (x : Nat → Bool) : Pattern → Nat
  | [] => 0
  | t :: ts => (if x t.1 = t.2.1 then t.2.2 else 0) + score x ts

def Match (x : Nat → Bool) (p : Pattern) : Prop := ∀ t ∈ p, x t.1=t.2.1

def Opposite (x : Nat → Bool) (p : Pattern) : Prop := ∀ t ∈ p, x t.1≠t.2.1

def Positive (p : Pattern) : Prop := ∀ t ∈ p, 0<t.2.2

theorem score_le (x : Nat → Bool) (p : Pattern) : score x p ≤ weight p := by
  induction p with
  | nil => simp [score,weight]
  | cons t ts ih => simp [score,weight]; split <;> omega

theorem score_full (x : Nat → Bool) (p : Pattern) (hp : Positive p) :
    score x p = weight p ↔ Match x p := by
  induction p with
  | nil => simp [score,weight,Match]
  | cons t ts ih =>
    have hpos : 0<t.2.2 := hp t (by simp)
    have hpt : Positive ts := fun a ha => hp a (by simp [ha])
    have he := ih hpt
    have hle := score_le x ts
    simp only [score,weight,Match,List.mem_cons] at *
    by_cases h : x t.1=t.2.1
    · simp only [h, ite_true]
      constructor
      · intro hh a ha
        rcases ha with rfl | ha
        · exact h
        · exact (he.mp (by omega)) a ha
      · intro hh
        have hs := he.mpr (fun a ha => hh a (Or.inr ha))
        omega
    · simp only [h, ite_false, Nat.zero_add]
      constructor
      · intro hh; omega
      · intro hh; exact False.elim (h (hh t (Or.inl rfl)))

theorem score_zero (x : Nat → Bool) (p : Pattern) (ho : Opposite x p) : score x p = 0 := by
  induction p with
  | nil => rfl
  | cons t ts ih =>
    have h : x t.1≠t.2.1 := ho t (by simp)
    have ht : Opposite x ts := fun a ha => ho a (by simp [ha])
    simp [score,h,ih ht]

theorem score_fits_iff (x : Nat → Bool) (p : Pattern) (m : Nat) (hp : Positive p)
    (hw : weight p=2^m) : score x p<2^m ↔ ¬ Match x p := by
  have hl := score_le x p
  rw [← hw, ← score_full x p hp]
  omega

theorem exact_slack (x : Nat → Bool) (p : Pattern) (m : Nat) (hp : Positive p)
    (hw : weight p=2^m) : (∃ bs : List Bool, bs.length=m ∧ value bs=score x p) ↔ ¬ Match x p := by
  rw [← score_fits_iff x p m hp hw]
  constructor
  · rintro ⟨bs,hl,hv⟩
    have h := value_lt bs
    rw [hl,hv] at h
    exact h
  · intro h
    exact ⟨encode m (score x p), encode_length m _, encode_value m _ h⟩

theorem unique_slack (x : Nat → Bool) (p : Pattern) (m : Nat) (bs cs : List Bool)
    (hb : bs.length=m ∧ value bs=score x p)
    (hc : cs.length=m ∧ value cs=score x p) : bs=cs :=
  value_injective bs cs (hb.1.trans hc.1.symm) (hb.2.trans hc.2.symm)

-- A row of signed integer coefficients differs from this by a fixed constant.
def Row (x : Nat → Bool) (p : Pattern) (bs : List Bool) : Int :=
  (score x p : Int) - (value bs : Int)

theorem separates_full_change (x y : Nat → Bool) (p : Pattern) (m : Nat)
    (bs cs : List Bool) (_hb : bs.length=m) (hc : cs.length=m)
    (hp : Positive p) (hw : weight p=2^m) (ho : Opposite x p) (hm : Match y p) :
    Row x p bs ≠ Row y p cs := by
  have hx := score_zero x p ho
  have hy := (score_full y p hp).mpr hm
  have h1 := value_lt bs
  have h2 := value_lt cs
  rw [_hb] at h1
  rw [hc] at h2
  rw [hw] at hy
  unfold Row
  rw [hx,hy]
  omega

theorem row_slack_unique (x : Nat → Bool) (p : Pattern) (bs cs : List Bool)
    (hl : bs.length=cs.length) (hr : Row x p bs=Row x p cs) : bs=cs := by
  apply value_injective bs cs hl
  simp [Row] at hr
  omega

-- Copy equality of differences propagates along the locally finite chain.
def bitInt (b : Bool) : Int := (bitValue b : Int)

theorem copies_propagate (x y : Nat → Bool)
    (h : ∀ k, bitInt (x (k+1))-bitInt (x k)=bitInt (y (k+1))-bitInt (y k)) :
    ∀ k, bitInt (y k)-bitInt (x k)=bitInt (y 0)-bitInt (x 0) := by
  intro k
  induction k with
  | zero => rfl
  | succ k ih => have hh:=h k; omega

-- Abstract pattern-separation property is the exact compactness obligation:
-- an unbounded same-sign disagreement contains a forbidden finite pattern.
def Bounded (p : Nat → Prop) : Prop := ∃ n, ∀ i, n≤i → ¬ p i

def PosDiff (x y : Nat → Bool) (i : Nat) : Prop := x i=false ∧ y i=true

def NegDiff (x y : Nat → Bool) (i : Nat) : Prop := x i=true ∧ y i=false

theorem finite_disagreement (x y : Nat → Bool) (p : Nat → Pattern) (m : Nat → Nat)
    (bs cs : Nat → List Bool)
    (hb : ∀ j, (bs j).length=m j) (hc : ∀ j, (cs j).length=m j)
    (hp : ∀ j, Positive (p j)) (hw : ∀ j, weight (p j)=2^(m j))
    (hr : ∀ j, Row x (p j) (bs j)=Row y (p j) (cs j))
    (hpos : ¬ Bounded (PosDiff x y) → ∃ j, Opposite x (p j) ∧ Match y (p j))
    (hneg : ¬ Bounded (NegDiff x y) → ∃ j, Opposite y (p j) ∧ Match x (p j)) :
    ∃ n, ∀ i, n≤i → x i=y i := by
  have ha : Bounded (PosDiff x y) := by
    apply Classical.byContradiction
    intro h
    obtain ⟨j,ho,hm⟩:=hpos h
    exact (separates_full_change x y (p j) (m j) (bs j) (cs j) (hb j) (hc j) (hp j) (hw j) ho hm) (hr j)
  have hd : Bounded (NegDiff x y) := by
    apply Classical.byContradiction
    intro h
    obtain ⟨j,ho,hm⟩:=hneg h
    exact (separates_full_change y x (p j) (m j) (cs j) (bs j) (hc j) (hb j) (hp j) (hw j) ho hm) (hr j).symm
  obtain ⟨a,ha⟩:=ha
  obtain ⟨d,hd⟩:=hd
  refine ⟨max a d, ?_⟩
  intro i hi
  have h1:=ha i (by omega)
  have h2:=hd i (by omega)
  cases hx : x i <;> cases hy : y i <;> simp_all [PosDiff, NegDiff]

-- All forbidden patterns have a unique simultaneous slack solution.
theorem all_rows_exact (x : Nat → Bool) (p : Nat → Pattern) (m : Nat → Nat)
    (hp : ∀ j, Positive (p j)) (hw : ∀ j, weight (p j)=2^(m j)) :
    (∀ j, ¬ Match x (p j)) ↔
    ∃ bs : Nat → List Bool, (∀ j, (bs j).length=m j ∧ Row x (p j) (bs j)=0) ∧
      ∀ cs : Nat → List Bool, (∀ j, (cs j).length=m j ∧ Row x (p j) (cs j)=0) → cs=bs := by
  constructor
  · intro hm
    let bs := fun j => encode (m j) (score x (p j))
    have he : ∀ j, (bs j).length=m j ∧ value (bs j)=score x (p j) := by
      intro j
      exact ⟨encode_length _ _, encode_value _ _ ((score_fits_iff x (p j) (m j) (hp j) (hw j)).mpr (hm j))⟩
    refine ⟨bs, ?_, ?_⟩
    · intro j; exact ⟨(he j).1, by simp [Row,(he j).2]⟩
    · intro cs hc
      funext j
      apply value_injective _ _ ((hc j).1.trans (he j).1.symm)
      have hr := (hc j).2
      rw [Row] at hr
      rw [(he j).2]
      omega
  · rintro ⟨bs,hb,_⟩ j
    apply (exact_slack x (p j) (m j) (hp j) (hw j)).mp
    refine ⟨bs j,(hb j).1,?_⟩
    have hh := (hb j).2
    rw [Row] at hh
    omega

-- A finite-support difference can be identified by its finite prefix.
theorem root_eq_of_prefix (s x y : Nat → Bool) (n : Nat)
    (hx : ∀ i, n≤i → x i=s i) (hy : ∀ i, n≤i → y i=s i)
    (hprefix : ∀ i, i<n → x i=y i) : x=y := by
  funext i
  by_cases hi : i<n
  · exact hprefix i hi
  · exact (hx i (by omega)).trans (hy i (by omega)).symm

-- Construct positive weights summing to a power of two for every nonempty
-- finite pattern: unit weights except for a heavier first coordinate.
def units : List (Nat × Bool) → Pattern
  | [] => []
  | (i,b)::ps => (i,b,1)::units ps

theorem units_weight (ps : List (Nat × Bool)) : weight (units ps)=ps.length := by
  induction ps with
  | nil => rfl
  | cons p ps ih => cases p; simp [units,weight,ih]; omega

theorem units_positive (ps : List (Nat × Bool)) : Positive (units ps) := by
  induction ps with
  | nil => simp [units,Positive]
  | cons p ps ih =>
    cases p with
    | mk i b =>
      intro t ht
      simp only [units,List.mem_cons] at ht
      rcases ht with rfl | ht
      · change 0<1; decide
      · exact ih t ht

theorem le_pow_two (n : Nat) : n+1≤2^n := by
  induction n with
  | zero => decide
  | succ n ih => rw [Nat.pow_succ]; omega

def weighted (i : Nat) (b : Bool) (ps : List (Nat × Bool)) : Pattern :=
  (i,b,2^(ps.length+1)-ps.length)::units ps

theorem weighted_total (i : Nat) (b : Bool) (ps : List (Nat × Bool)) :
    weight (weighted i b ps)=2^(ps.length+1) := by
  have hh := le_pow_two (ps.length+1)
  simp [weighted,weight,units_weight]
  omega

theorem weighted_positive (i : Nat) (b : Bool) (ps : List (Nat × Bool)) :
    Positive (weighted i b ps) := by
  intro t ht
  simp only [weighted,List.mem_cons] at ht
  rcases ht with rfl | ht
  · change 0 < 2^(ps.length+1)-ps.length
    have hh:=le_pow_two (ps.length+1)
    omega
  · exact units_positive ps t ht

#print axioms value_lt
#print axioms encode_length
#print axioms encode_value
#print axioms value_injective
#print axioms score_le
#print axioms score_full
#print axioms score_zero
#print axioms score_fits_iff
#print axioms exact_slack
#print axioms unique_slack
#print axioms separates_full_change
#print axioms row_slack_unique
#print axioms copies_propagate
#print axioms finite_disagreement
#print axioms all_rows_exact
#print axioms root_eq_of_prefix
#print axioms units_weight
#print axioms units_positive
#print axioms le_pow_two
#print axioms weighted_total
#print axioms weighted_positive

end CompactFiber12
