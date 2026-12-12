import Std.Tactic

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Mask4098Local56

abbrev Color := Fin 3
abbrev Pair := Color × Color
abbrev Word4 := Color × Color × Color × Color

def edgeType (a b : Color) : Pair :=
  if a ≤ b then (a, b) else (b, a)

def pathEdges (w : Word4) : List Pair :=
  [edgeType w.1 w.2.1, edgeType w.2.1 w.2.2.1, edgeType w.2.2.1 w.2.2.2]

def allDifferent : List Pair → Bool
  | [] => true
  | x :: xs => !(xs.contains x) && allDifferent xs

def allEdgeTypes (p q : Word4) : Bool :=
  allDifferent (pathEdges p ++ pathEdges q)

def colorCount (p q : Word4) (c : Color) : Nat :=
  [p.1, p.2.1, p.2.2.1, p.2.2.2,
   q.1, q.2.1, q.2.2.1, q.2.2.2].count c

def word4 (n : Nat) : Word4 :=
  (⟨n % 3, by omega⟩,
   ⟨(n / 3) % 3, by omega⟩,
   ⟨(n / 9) % 3, by omega⟩,
   ⟨(n / 27) % 3, by omega⟩)

def encode4 (w : Word4) : Nat :=
  w.1.val + 3 * w.2.1.val + 9 * w.2.2.1.val + 27 * w.2.2.2.val

theorem encode4_lt (w : Word4) : encode4 w < 81 := by
  rcases w with ⟨a, b, c, d⟩
  have ha : a.val < 3 := a.isLt
  have hb : b.val < 3 := b.isLt
  have hc : c.val < 3 := c.isLt
  have hd : d.val < 3 := d.isLt
  simp [encode4]
  omega

theorem word4_encode (w : Word4) : word4 (encode4 w) = w := by
  rcases w with ⟨a, b, c, d⟩
  apply Prod.ext
  · apply Fin.ext
    simp [word4, encode4]
    omega
  · apply Prod.ext
    · apply Fin.ext
      simp [word4, encode4]
      omega
    · apply Prod.ext
      · apply Fin.ext
        simp [word4, encode4]
        omega
      · apply Fin.ext
        simp [word4, encode4]
        omega

theorem word4_period (n m : Nat) : word4 (n + 81 * m) = word4 n := by
  apply Prod.ext
  · apply Fin.ext
    simp [word4]
    omega
  · apply Prod.ext
    · apply Fin.ext
      simp [word4]
      omega
    · apply Prod.ext
      · apply Fin.ext
        simp [word4]
        omega
      · apply Fin.ext
        simp [word4]
        omega

theorem encode4_word4 (n : Nat) : encode4 (word4 n) = n % 81 := by
  simp [encode4, word4]
  omega

def pairCode (k : Fin 6561) : Word4 × Word4 :=
  (word4 k.val, word4 (k.val / 81))

def allPairs : List (Word4 × Word4) := List.ofFn pairCode

def validPairs : List (Word4 × Word4) :=
  allPairs.filter (fun pq => allEdgeTypes pq.1 pq.2)

def colors : List Color := [0, 1, 2]

def pairSupport (p : Pair) : Finset Color := {p.1, p.2}

def pairTypes : List Pair := [(0, 0), (0, 1), (0, 2), (1, 1), (1, 2), (2, 2)]

def pairTypesCompatible (p q : Pair) : Bool :=
  decide (∃ c : Color, c ∈ pairSupport p ∧ c ∈ pairSupport q)

def compatiblePairTypes : List (Pair × Pair) :=
  pairTypes.flatMap (fun p => (pairTypes.filter (fun q => pairTypesCompatible p q)).map (fun q => (p, q)))

def distinctCompatiblePairTypes : List (Pair × Pair) :=
  compatiblePairTypes.filter (fun pq => decide (pq.1 ≠ pq.2))

def commonSupportCount (p q : Pair) : Nat :=
  (pairSupport p ∩ pairSupport q).card

theorem compatiblePairTypes_count : compatiblePairTypes.length = 24 := by
  decide

theorem distinctCompatiblePairTypes_count : distinctCompatiblePairTypes.length = 18 := by
  decide

theorem distinctCompatiblePairTypes_share_one_color :
    distinctCompatiblePairTypes.all
      (fun pq => decide (commonSupportCount pq.1 pq.2 = 1)) = true := by
  decide

/-- Joined endpoint-table multiplicity under the checked geometry: each star
    has four tree components, and the two shared views lie in distinct
    components of each star. -/
theorem endpointTableCount_eq_51 : 3 + 3 * 16 = 51 := by
  norm_num

def pairTypeMultiplicity (p q : Pair) : Nat :=
  if pairTypesCompatible p q then
    if p = q then
      if p.1 = p.2 then 1 else 64
    else if p.1 = p.2 || q.1 = q.2 then 4
    else 16
  else 0

def endpointJoinCount : Nat :=
  (compatiblePairTypes.map (fun pq => pairTypeMultiplicity pq.1 pq.2)).sum

theorem endpointJoinCount_eq_339 : endpointJoinCount = 339 := by
  decide

def profileOK (pq : Word4 × Word4) : Bool :=
  colors.all (fun c => decide (2 ≤ colorCount pq.1 pq.2 c ∧ colorCount pq.1 pq.2 c ≤ 3))

def profileExact (pq : Word4 × Word4) : Bool :=
  (colors.filter (fun c => decide (colorCount pq.1 pq.2 c = 2))).length == 1 &&
  (colors.filter (fun c => decide (colorCount pq.1 pq.2 c = 3))).length == 2

/-- Each of the two disjoint P4 components contributes three distinct unordered
    edge-colour types. Across both paths, all six types occur exactly once. -/
theorem validPairs_profile : validPairs.all profileOK = true := by
  decide

theorem validPairs_exact_profile : validPairs.all profileExact = true := by
  decide

theorem encode4_word4_leftInverse (n : Nat) (hn : n < 81) :
    encode4 (word4 n) = n := by
  rw [encode4_word4, Nat.mod_eq_of_lt hn]

theorem pairCode_injective : Function.Injective pairCode := by
  intro i j h
  have h₁ : i.val % 81 = j.val % 81 := by
    have h' := congrArg (fun p : Word4 × Word4 => encode4 p.1) h
    simpa [pairCode, encode4_word4] using h'
  have h₂ : i.val / 81 = j.val / 81 := by
    have h' := congrArg (fun p : Word4 × Word4 => encode4 p.2) h
    have hi : i.val / 81 < 81 := by omega
    have hj : j.val / 81 < 81 := by omega
    simpa [pairCode, encode4_word4, Nat.mod_eq_of_lt hi, Nat.mod_eq_of_lt hj] using h'
  apply Fin.ext
  have hi := Nat.mod_add_div i.val 81
  have hj := Nat.mod_add_div j.val 81
  omega

theorem pairCode_surjective (p q : Word4) : ∃ k : Fin 6561, pairCode k = (p, q) := by
  let n := encode4 p + 81 * encode4 q
  have hp := encode4_lt p
  have hq := encode4_lt q
  have hn : n < 6561 := by dsimp [n]; omega
  refine ⟨⟨n, hn⟩, ?_⟩
  apply Prod.ext
  · dsimp [pairCode, n]
    rw [word4_period, word4_encode]
  · dsimp [pairCode, n]
    have hdiv : (encode4 p + 81 * encode4 q) / 81 = encode4 q := by omega
    rw [hdiv, word4_encode]

theorem ofFn_nodup_of_injective {α : Type} [DecidableEq α] :
    ∀ (n : Nat) (f : Fin n → α), Function.Injective f → (List.ofFn f).Nodup
  | 0, f, hinj => by simp [List.ofFn]
  | n + 1, f, hinj => by
      rw [List.ofFn_succ]
      apply List.nodup_cons.mpr
      constructor
      · intro hmem
        rcases List.mem_ofFn.mp hmem with ⟨i, hi⟩
        have hEq := hinj hi.symm
        have hv : (0 : Nat) = i.val + 1 := by
          simpa using congrArg Fin.val hEq
        omega
      · apply ofFn_nodup_of_injective n (fun i => f i.succ)
        intro i j h
        apply Fin.ext
        have hv : i.val + 1 = j.val + 1 := by
          simpa using congrArg Fin.val (hinj h)
        exact Nat.add_right_cancel hv

theorem allPairs_nodup : allPairs.Nodup := by
  unfold allPairs
  exact ofFn_nodup_of_injective 6561 pairCode pairCode_injective

/-- Exact enumeration of the 3^8 colourings of two disjoint four-vertex paths. -/
theorem p4_pair_coloring_count : validPairs.length = 24 := by
  decide

/-- Four independent component orientations for a nonconstant endpoint
    pair type. The two shared views occupy components 0 and 1. -/
def orientationBit (i : Fin 16) (j : Fin 4) : Bool :=
  decide (i.val / (2 ^ j.val) % 2 = 1)

def orientations : List (Fin 4 → Bool) :=
  List.ofFn (fun i : Fin 16 => fun j : Fin 4 => orientationBit i j)

def starPattern (p : Pair) (bits : Fin 4 → Bool) : Fin 4 → Color :=
  fun j => if p.1 = p.2 then p.1 else if bits j then p.2 else p.1

def starPatterns (p : Pair) : List (Fin 4 → Color) :=
  if p.1 = p.2 then [fun _ => p.1] else orientations.map (starPattern p)

def sharedAgree (a b : Fin 4 → Color) : Bool :=
  decide (a (0 : Fin 4) = b (0 : Fin 4) ∧ a (1 : Fin 4) = b (1 : Fin 4))

def joinedPatternCount (p q : Pair) : Nat :=
  ((starPatterns p).flatMap (fun a =>
    ((starPatterns q).filter (sharedAgree a)).map (fun b => (a, b)))).length

def pairTypeJoinChecks : List Bool :=
  pairTypes.flatMap (fun p => pairTypes.map (fun q =>
    decide (joinedPatternCount p q = pairTypeMultiplicity p q)))

theorem pairTypeJoinChecks_all : pairTypeJoinChecks.all id = true := by
  decide

def endpointJoinCountByPatterns : Nat :=
  (compatiblePairTypes.map (fun pq => joinedPatternCount pq.1 pq.2)).sum

theorem endpointJoinCountByPatterns_eq_339 : endpointJoinCountByPatterns = 339 := by
  decide

def pairTypePatternCountChecks : List Bool :=
  pairTypes.map (fun p => decide ((starPatterns p).length = if p.1 = p.2 then 1 else 16))

theorem pairTypePatternCountChecks_all : pairTypePatternCountChecks.all id = true := by
  decide

def endpointTableCountByPatterns : Nat :=
  (pairTypes.map (fun p => (starPatterns p).length)).sum

theorem endpointTableCountByPatterns_eq_51 : endpointTableCountByPatterns = 51 := by
  decide

end Mask4098Local56
