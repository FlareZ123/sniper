import Std

/-
Exact finite and arbitrary-length arithmetic support for the thin BFS
layer theorem. The graph-to-local-cut bridge is the analytic argument in
thin-layer-agent129.md; this file does not substitute a grammar definition
for the original graph assumptions.
-/
namespace ThinEulerian129

def bit (b : Bool) : Nat := if b then 1 else 0

def cutOK (a b c d : Bool) : Prop :=
  (a = true ∨ c = true) ∧ (b = true ∨ d = true) ∧
  (bit a + bit b + bit c + bit d) % 2 = 0

def full (a b c d : Bool) : Prop := a = true ∧ b = true ∧ c = true ∧ d = true
def star0 (a b c d : Bool) : Prop := a = true ∧ b = true ∧ c = false ∧ d = false
def star1 (a b c d : Bool) : Prop := a = false ∧ b = false ∧ c = true ∧ d = true
def match0 (a b c d : Bool) : Prop := a = true ∧ b = false ∧ c = false ∧ d = true
def match1 (a b c d : Bool) : Prop := a = false ∧ b = true ∧ c = true ∧ d = false

/-- All 2-by-2 crossing matrices with nonzero columns and even size. -/
theorem exactCutCensus (a b c d : Bool) : cutOK a b c d ↔
    full a b c d ∨ star0 a b c d ∨ star1 a b c d ∨
    match0 a b c d ∨ match1 a b c d := by
  unfold cutOK full star0 star1 match0 match1
  cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- A 1-by-2 or 2-by-1 nonempty even cut is full. -/
theorem exactTwoPotentialEdges (a b : Bool) :
    (0 < bit a + bit b ∧ (bit a + bit b) % 2 = 0) ↔
      (a = true ∧ b = true) := by
  cases a <;> cases b <;> decide

/-- Within-pair edge forced by equal incoming/outgoing parity at both vertices. -/
theorem pairParity (inOdd outOdd inside : Bool) :
    ((bit inOdd + bit outOdd + bit inside) % 2 = 0) ↔
      inside = (inOdd != outOdd) := by
  cases inOdd <;> cases outOdd <;> cases inside <;> decide

inductive State where
  | single | oddPair | evenPair
  deriving DecidableEq, Repr

inductive Cut where
  | up | star | full | down
  deriving DecidableEq, Repr

inductive Piece where
  | triangle | book | core
  deriving DecidableEq, Repr

open State Cut Piece

/-- The state remembers width and incoming parity. The two missing transitions
    oddPair/down and evenPair/full are excluded by chordality in the manuscript. -/
def next : State → Cut → Option State
  | single, up => some oddPair
  | oddPair, star => some oddPair
  | oddPair, Cut.full => some evenPair
  | evenPair, star => some oddPair
  | evenPair, down => some single
  | _, _ => none

def valid : State → List Cut → Bool
  | _, [] => true
  | s, c :: cs => match next s c with
    | none => false
    | some s' => valid s' cs

/-- Decode arbitrary valid cut words. Pending pairs are absorbed into the next
    completed T/B/D piece; a terminal pending pair gives T or B. -/
def decode : State → List Cut → Option (List Piece)
  | single, [] => some []
  | oddPair, [] => some [triangle]
  | evenPair, [] => some [book]
  | single, up :: cs => decode oddPair cs
  | oddPair, star :: cs => (decode oddPair cs).map (triangle :: ·)
  | oddPair, Cut.full :: cs => decode evenPair cs
  | evenPair, star :: cs => (decode oddPair cs).map (book :: ·)
  | evenPair, down :: cs => (decode single cs).map (core :: ·)
  | _, _ :: _ => none

theorem decodeValid (s : State) (cs : List Cut) :
    (decode s cs).isSome = valid s cs := by
  induction cs generalizing s with
  | nil => cases s <;> rfl
  | cons c cs ih =>
    cases s <;> cases c <;> simp [decode, valid, next, ih]

def vcost : Piece → Nat
  | triangle => 2
  | book => 4
  | core => 5

def dcost : Piece → Nat
  | triangle => 1
  | book => 2
  | core => 3

def vsum : List Piece → Nat
  | [] => 0
  | p :: ps => vcost p + vsum ps

def dsum : List Piece → Nat
  | [] => 0
  | p :: ps => dcost p + dsum ps

def widthCost : Cut → Nat
  | down => 1
  | _ => 2

def widths : List Cut → Nat
  | [] => 0
  | c :: cs => widthCost c + widths cs

def pendingV : State → Nat
  | single => 0
  | oddPair => 2
  | evenPair => 4

def pendingD : State → Nat
  | single => 0
  | oddPair => 1
  | evenPair => 2

theorem decodedCosts (s : State) (cs : List Cut) (ps : List Piece)
    (h : decode s cs = some ps) :
    vsum ps = pendingV s + widths cs ∧ dsum ps = pendingD s + cs.length := by
  induction cs generalizing s ps with
  | nil => cases s <;> simp [decode] at h <;> subst ps <;> decide
  | cons c cs ih =>
    cases s <;> cases c <;> simp [decode] at h
    · -- single/up
      have hh := ih oddPair ps h
      simp [pendingV, pendingD, widths, widthCost] at hh ⊢
      omega
    · -- oddPair/star
      cases hd : decode oddPair cs with
      | none => simp [hd] at h
      | some qs =>
        simp [hd] at h
        subst ps
        have hh := ih oddPair qs hd
        simp [vsum, dsum, vcost, dcost, pendingV, pendingD, widths, widthCost] at hh ⊢
        omega
    · -- oddPair/full
      have hh := ih evenPair ps h
      simp [pendingV, pendingD, widths, widthCost] at hh ⊢
      omega
    · -- evenPair/star
      cases hd : decode oddPair cs with
      | none => simp [hd] at h
      | some qs =>
        simp [hd] at h
        subst ps
        have hh := ih oddPair qs hd
        simp [vsum, dsum, vcost, dcost, pendingV, pendingD, widths, widthCost] at hh ⊢
        omega
    · -- evenPair/down
      cases hd : decode single cs with
      | none => simp [hd] at h
      | some qs =>
        simp [hd] at h
        subst ps
        have hh := ih single qs hd
        simp [vsum, dsum, vcost, dcost, pendingV, pendingD, widths, widthCost] at hh ⊢
        omega

/-- Piece counts, not counts of marked cut words. -/
def counts : List Piece → Nat × Nat × Nat
  | [] => (0,0,0)
  | p :: ps =>
    let (a,b,c) := counts ps
    match p with
    | core => (a+1,b,c)
    | book => (a,b+1,c)
    | triangle => (a,b,c+1)

theorem pieceCosts (ps : List Piece) :
    vsum ps = 5 * (counts ps).1 + 4 * (counts ps).2.1 + 2 * (counts ps).2.2 ∧
    dsum ps = 3 * (counts ps).1 + 2 * (counts ps).2.1 + (counts ps).2.2 := by
  induction ps with
  | nil => decide
  | cons p ps ih =>
    cases h : counts ps with
    | mk a bc =>
      cases bc with
      | mk b c =>
        cases p <;> simp [counts, h, vsum, dsum, vcost, dcost] at ih ⊢ <;> omega

/-- Exact residue classification, without an upper bound on the number of blocks. -/
theorem minimumPieceCounts (a b c : Nat)
    (h : 1 + 5*a + 4*b + 2*c = 5*(3*a + 2*b + c + 1)/3) :
    (b = 0 ∧ c = 0) ∨ (b = 0 ∧ c = 1) ∨
    (b = 0 ∧ c = 2) ∨ (b = 1 ∧ c = 0) := by
  omega

theorem minimumPieceResidues (a b c : Nat) :
    1 + 5*a + 4*b + 2*c = 5*(3*a + 2*b + c + 1)/3 ↔
    2*b + c ≤ 2 := by
  omega

theorem minimumPieceResiduesExact (a b c : Nat)
    (h : 1 + 5*a + 4*b + 2*c = 5*(3*a + 2*b + c + 1)/3) :
    2*b+c + (5*(3*a + 2*b + c + 1))%3 = 2 := by
  omega

/-- A triple of positive sizes with sum five cannot contain a width above two
    if adjacent singleton layers are forbidden and a singleton's next layer has
    even width (the exact BFS parity constraints). -/
theorem exactMinimumTriple (a b c : Nat)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hs : a+b+c = 5)
    (_hab : ¬ (a = 1 ∧ b = 1)) (hbc : ¬ (b = 1 ∧ c = 1))
    (hpar : a = 1 → b % 2 = 0) :
    (a = 1 ∧ b = 2 ∧ c = 2) ∨ (a = 2 ∧ b = 1 ∧ c = 2) ∨
    (a = 2 ∧ b = 2 ∧ c = 1) := by
  omega

/-- Literal local layer consequences of even cuts, BFS, and no induced C4. -/
def pairGood (a b : Nat) : Prop :=
  0 < a ∧ 0 < b ∧ ¬ (a = 1 ∧ b = 1) ∧ (a = 1 → b % 2 = 0)

def goodLayers : List Nat → Prop
  | [] => True
  | [a] => 0 < a
  | [a,b] => pairGood a b
  | a :: b :: c :: rest => pairGood a b ∧ ¬ (a = 1 ∧ b = 2 ∧ c = 1) ∧
      goodLayers (b :: c :: rest)

theorem goodTail (a : Nat) (ws : List Nat) (h : goodLayers (a::ws)) : goodLayers ws := by
  cases ws with
  | nil => trivial
  | cons b ws =>
    cases ws with
    | nil => exact h.2.1
    | cons c rest => exact h.2.2

theorem goodFirstPair (a b : Nat) (ws : List Nat) (h : goodLayers (a::b::ws)) : pairGood a b := by
  cases ws with
  | nil => exact h
  | cons c rest => exact h.1

theorem goodTripleSum (a b c : Nat) (ws : List Nat)
    (h : goodLayers (a::b::c::ws)) : 5 ≤ a+b+c := by
  have p := goodFirstPair a b (c::ws) h
  have q := goodFirstPair b c ws (goodTail a (b::c::ws) h)
  have bad := h.2.1
  unfold pairGood at p q
  omega

theorem goodLayerOrder (ws : List Nat) (h : goodLayers ws) : 5*ws.length/3 ≤ ws.sum := by
  cases ws with
  | nil => decide
  | cons a ws =>
    cases ws with
    | nil =>
      have ha : 0 < a := h
      simp
      omega
    | cons b ws =>
      cases ws with
      | nil =>
        have p : pairGood a b := h
        unfold pairGood at p
        simp
        omega
      | cons c rest =>
        have hp := goodTripleSum a b c rest h
        have hr := goodTail c rest (goodTail b (c::rest) (goodTail a (b::c::rest) h))
        have ih := goodLayerOrder rest hr
        simp
        omega
termination_by ws.length

theorem goodEqualityThin (ws : List Nat) (h : goodLayers ws)
    (heq : ws.sum = 5*ws.length/3) : ∀ x ∈ ws, x ≤ 2 := by
  cases ws with
  | nil => simp
  | cons a ws =>
    cases ws with
    | nil =>
      simp at heq
      simp [heq]
    | cons b ws =>
      cases ws with
      | nil =>
        have p : pairGood a b := h
        unfold pairGood at p
        simp at heq
        intro x hx
        simp at hx
        rcases hx with rfl | rfl <;> omega
      | cons c rest =>
        have hp := goodTripleSum a b c rest h
        have p := goodFirstPair a b (c::rest) h
        have q := goodFirstPair b c rest (goodTail a (b::c::rest) h)
        have hr := goodTail c rest (goodTail b (c::rest) (goodTail a (b::c::rest) h))
        have ih0 := goodLayerOrder rest hr
        simp at heq
        have he : a+b+c=5 := by omega
        have het : rest.sum = 5*rest.length/3 := by omega
        have ih := goodEqualityThin rest hr het
        rcases p with ⟨ha,hb,hab,hpar⟩
        rcases q with ⟨_,hc,hbc,_⟩
        have hmin := exactMinimumTriple a b c ha hb hc he hab hbc hpar
        intro x hx
        simp at hx
        rcases hx with rfl | rfl | rfl | hx
        · omega
        · omega
        · omega
        · exact ih x hx
termination_by ws.length

/-- Exact count of unordered outside core-block counts at two triangles.
    Count by fixing the number between the triangles. -/
def triangularOrbits : Nat → Nat
  | 0 => 1
  | n+1 => triangularOrbits n + (n+1)/2 + 1

theorem triangularOrbitsPair (k : Nat) :
    triangularOrbits (2*k) = (k+1)*(k+1) ∧
    triangularOrbits (2*k+1) = (k+1)*(k+2) := by
  induction k with
  | zero => decide
  | succ k ih =>
    have he : 2*(k+1) = 2*k+1+1 := by omega
    have ho : 2*(k+1)+1 = (2*k+1+1)+1 := by omega
    have hd : (2*k+1+1)/2 = k+1 := by omega
    have hd' : ((2*k+1+1)+1)/2 = k+1 := by omega
    constructor
    · rw [he, triangularOrbits, ih.2, hd]
      simp [Nat.add_mul, Nat.mul_add]
      omega
    · rw [ho, triangularOrbits, triangularOrbits, ih.2, hd, hd']
      simp [Nat.add_mul, Nat.mul_add]
      omega

theorem triangularOrbitsFormula (n : Nat) :
    triangularOrbits n = (n+2)*(n+2)/4 := by
  let k := n/2
  have h : n = 2*k ∨ n = 2*k+1 := by omega
  rcases h with he | ho
  · rw [he, (triangularOrbitsPair k).1]
    have hh : (2*k+2)*(2*k+2) = 4*((k+1)*(k+1)) := by
      have hh2 : 2*k*2 = 4*k := by omega
      simp [Nat.add_mul, Nat.mul_add, ← Nat.mul_assoc, hh2] <;> omega
    rw [hh]
    omega
  · rw [ho, (triangularOrbitsPair k).2]
    have hh : (2*k+1+2)*(2*k+1+2) = 4*((k+1)*(k+2))+1 := by
      have hh2 : 2*k*2 = 4*k := by omega
      simp [Nat.add_mul, Nat.mul_add, ← Nat.mul_assoc, hh2] <;> omega
    rw [hh]
    omega

#print axioms exactCutCensus
#print axioms exactTwoPotentialEdges
#print axioms pairParity
#print axioms decodeValid
#print axioms decodedCosts
#print axioms pieceCosts
#print axioms minimumPieceCounts
#print axioms minimumPieceResidues
#print axioms minimumPieceResiduesExact
#print axioms exactMinimumTriple
#print axioms goodLayerOrder
#print axioms goodEqualityThin
#print axioms triangularOrbitsPair
#print axioms triangularOrbitsFormula

end ThinEulerian129
