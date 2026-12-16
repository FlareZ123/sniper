import Std

namespace TwoSidedPivot86

/-- Five integer jumps: x,X at the left endpoint, z,Z at the right,
    k at y when a<y<c.  The other three y-jumps follow from the mean. -/
structure Pivot where
  x : Int
  X : Int
  z : Int
  Z : Int
  k : Int
  deriving DecidableEq, Repr

def zero : Pivot := ⟨0,0,0,0,0⟩

def pureMixed (p : Pivot) : Prop := p.x = 0 ∧ p.X = 0 ∧ p.z = 0 ∧ p.Z = 0

def quietPP (p : Pivot) : Prop := p.x = 0 ∧ p.z = 0 ∧ p.X + p.Z = 0

def quietPM (p : Pivot) : Prop := p.x = 0 ∧ p.Z = 0 ∧ p.k = 0

def quietMP (p : Pivot) : Prop := p.X = 0 ∧ p.z = 0 ∧ p.x+p.Z+p.k = 0

def quietMM (p : Pivot) : Prop := p.X = 0 ∧ p.Z = 0 ∧ p.x + p.z = 0

/-- The only possible double zero of an active pivot is the two same-side
    sign chambers.  The mixed signs cannot both be quiet. -/
theorem quiet_pairs (p : Pivot) :
    (quietPP p → quietPM p → p = zero) ∧
    (quietPP p → quietMP p → p = zero) ∧
    (quietMM p → quietPM p → p = zero) ∧
    (quietMM p → quietMP p → p = zero) ∧
    (quietPM p → quietMP p → p = zero) ∧
    (quietPP p → quietMM p → pureMixed p) := by
  rcases p with ⟨x,X,z,Z,k⟩
  simp only [quietPP, quietPM, quietMP, quietMM, pureMixed, zero, Pivot.mk.injEq]
  omega

/-- Finite support shapes: 0=all, 1=missing ++, 2=missing +-,
    3=missing -+, 4=missing --, 5=only the two mixed signs. -/
def on (s : Fin 6) (i : Fin 4) : Bool :=
  if s.val = 0 then true else if s.val = 5 then (i.val = 1 || i.val = 2)
  else s.val != i.val+1

def allowed (a b c : Fin 6) : Prop :=
    ((a=5 ∧ b=2 ∧ c=3) ∨ (a=5 ∧ b=3 ∧ c=2) ∨
     (a=2 ∧ b=5 ∧ c=3) ∨ (a=3 ∧ b=5 ∧ c=2) ∨
     (a=2 ∧ b=3 ∧ c=5) ∨ (a=3 ∧ b=2 ∧ c=5))

instance (a b c : Fin 6) : Decidable (allowed a b c) := by unfold allowed; infer_instance

def overlap (a b c : Fin 6) : Bool := (List.finRange 4).any fun i => on a i && on b i && on c i

def supportCheck : Bool := (List.finRange 6).all fun a => (List.finRange 6).all fun b =>
  (List.finRange 6).all fun c => overlap a b c || decide (allowed a b c)

theorem support_check : supportCheck = true := by decide

/-- If no sign contains all three active pivots, a triple necessarily consists
    of the mixed-only shape and the two shapes missing opposite mixed signs. -/
theorem triple_support (a b c : Fin 6)
    (h : ∀ i : Fin 4, ¬ (on a i = true ∧ on b i = true ∧ on c i = true)) :
    allowed a b c := by
  have h1 := (List.all_eq_true.mp support_check) a (List.mem_finRange a)
  have h2 := (List.all_eq_true.mp h1) b (List.mem_finRange b)
  have h3 := (List.all_eq_true.mp h2) c (List.mem_finRange c)
  have ho : overlap a b c = false := by
    unfold overlap
    apply Bool.eq_false_iff.mpr
    intro hx
    obtain ⟨i,_,hi⟩ := List.any_eq_true.mp hx
    simp only [Bool.and_eq_true] at hi
    exact h i ⟨hi.1.1,hi.1.2,hi.2⟩
  rw [ho] at h3
  exact of_decide_eq_true (by simpa using h3)

/-- Two nonzero integers cannot have both sum and difference in [-1,1].
    Applied to a pivot quiet on one mixed sign when all remaining widths are 1. -/
theorem one_jump (a b : Int) (ha : -1 ≤ a ∧ a ≤ 1) (hb : -1 ≤ b ∧ b ≤ 1)
    (hs : -1 ≤ a+b ∧ a+b ≤ 1) (hd : -1 ≤ a-b ∧ a-b ≤ 1)
    (hn : a ≠ 0 ∨ b ≠ 0) :
    ((a = -1 ∨ a = 1) ∧ b = 0) ∨ (a = 0 ∧ (b = -1 ∨ b = 1)) := by omega

def bit (b : Bool) (x : Int) : Int := if b then x else 0

def range02 (x : Int) : Prop := 0 ≤ x ∧ x ≤ 2

/-- For the two non-mixed-only pivots, their above-all increments in the
    two outer y-subgaps are opposite and each is ±1.  Some shared choice
    of below/above makes BOTH outer slopes equal 1. -/
theorem outer_ones (s t hi lo : Int)
    (hs : s = -1 ∨ s = 1) (ht : t = -1 ∨ t = 1)
    (hh : ∀ a b : Bool, range02 (hi + bit a s + bit b t))
    (hl : ∀ a b : Bool, range02 (lo - bit a s - bit b t)) :
    ∃ a b : Bool, hi + bit a s + bit b t = 1 ∧ lo - bit a s - bit b t = 1 := by
  have h00 := hh false false
  have h01 := hh false true
  have h10 := hh true false
  have h11 := hh true true
  have l00 := hl false false
  have l01 := hl false true
  have l10 := hl true false
  have l11 := hl true true
  simp [range02, bit] at h00 h01 h10 h11 l00 l01 l10 l11
  rcases hs with hs|hs <;> rcases ht with ht|ht
  · exact ⟨true,false,by simp [bit]; omega⟩
  · exact ⟨false,false,by simp [bit]; omega⟩
  · exact ⟨false,false,by simp [bit]; omega⟩
  · exact ⟨true,false,by simp [bit]; omega⟩

/-- The mixed-only pivot can independently force the middle slope to 1. -/
theorem middle_one (k e : Int) (hk : k = -1 ∨ k = 1)
    (h0 : range02 e) (h1 : range02 (e+k)) :
    ∃ b : Bool, e + bit b k = 1 := by
  simp [range02] at h0 h1
  by_cases h : e=1
  · exact ⟨false,by simp [bit,h]⟩
  · exact ⟨true,by simp [bit]; omega⟩

/-- Exact arithmetic contradiction for three pivots after their support
    types and unit-width jumps have been identified.  The final hypothesis
    is the spike prohibition against three slope-1 subgaps in one gap. -/
theorem triple_spike_impossible (s t hi lo k e : Int)
    (hs : s = -1 ∨ s = 1) (ht : t = -1 ∨ t = 1)
    (hk : k = -1 ∨ k = 1)
    (hh : ∀ a b : Bool, range02 (hi + bit a s + bit b t))
    (hl : ∀ a b : Bool, range02 (lo - bit a s - bit b t))
    (hm0 : range02 e) (hm1 : range02 (e+k))
    (spike : ∀ a b c : Bool, ¬ (hi+bit a s+bit b t=1 ∧
        lo-bit a s-bit b t=1 ∧ e+bit c k=1)) : False := by
  obtain ⟨a,b,ha,hb⟩ := outer_ones s t hi lo hs ht hh hl
  obtain ⟨c,hc⟩ := middle_one k e hk hm0 hm1
  exact spike a b c ⟨ha,hb,hc⟩

/-- A single pivot contributes its cumulative jumps in each marker order.
    Orders: acy, ayc, cay, cya, yac, yca. -/
def cumulative (a b c : Int) : List Int := [0,a,a+b,a+b+c]

def table (p : Pivot) : List (List Int) :=
  [cumulative p.x p.z (-p.X-p.Z),
   cumulative p.x p.k p.Z,
   cumulative p.z p.x (-p.X-p.Z),
   cumulative p.z (-p.x-p.X-p.z-p.Z-p.k) p.X,
   cumulative (-p.x-p.z) p.X p.Z,
   cumulative (-p.x-p.z) p.Z p.X]

def width (r : List Int) : Int := r.foldl max 0 - r.foldl min 0

def widths (p : Pivot) : List Int := (table p).map width

def small : List Int := [-2,-1,0,1,2]

def allTypes : List Pivot := small.flatMap fun x => small.flatMap fun X =>
  small.flatMap fun z => small.flatMap fun Z => small.map fun k => ⟨x,X,z,Z,k⟩

def types : List Pivot := allTypes.filter fun p => p != zero && (widths p).all (· ≤ 2)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- Kernel reduction of the complete five-integer width restriction. -/
theorem type_count : types.length = 394 := by decide

#print axioms quiet_pairs
#print axioms triple_support
#print axioms one_jump
#print axioms outer_ones
#print axioms middle_one
#print axioms triple_spike_impossible
#print axioms type_count

end TwoSidedPivot86
