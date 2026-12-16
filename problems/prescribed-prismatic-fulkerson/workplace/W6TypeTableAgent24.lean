import Std

namespace W6TypeTableAgent24

def blueOrder (boundary : Fin 2) : List Nat :=
  if boundary.val = 0 then [0, 3, 1, 4, 2, 5] else [0, 2, 4, 1, 3, 5]

def redOrder : List Nat := [0, 1, 2, 3, 4, 5]

def hasBit (mask label : Nat) : Bool :=
  (mask / (2 ^ label)) % 2 == 1

def maskParity (mask : Nat) : Nat :=
  ((mask / 1) % 2 + (mask / 2) % 2 + (mask / 4) % 2 +
   (mask / 8) % 2 + (mask / 16) % 2 + (mask / 32) % 2) % 2

def evenMask (mask : Nat) : Bool := maskParity mask == 0

def lastValue : List Nat -> Nat
  | [] => 0
  | [x] => x
  | _ :: xs => lastValue xs

def alternatingFrom (previous : Nat) : List Nat -> Bool
  | [] => true
  | x :: xs => (x != previous) && alternatingFrom x xs

def oddAlternating (bits : List Nat) : Bool :=
  match bits with
  | [] => false
  | first :: rest =>
      bits.length % 2 == 1 &&
      lastValue bits == first &&
      alternatingFrom first rest

def withSingleton (order : List Nat) (block : Nat) : List Nat :=
  order.take (2 * (block + 1)) ++ [6] ++ order.drop (2 * (block + 1))

def paritySequence (order : List Nat) (block parity mask : Nat) : List Nat :=
  (withSingleton order block).filterMap fun label =>
    if label == 6 then some parity
    else if hasBit mask label then some ((order.idxOf label) % 2)
    else none

/-- Type index: (((redBlock * 3 + blueBlock) * 2 + redParity) * 2 + blueParity). -/
def allowed (boundary : Fin 2) (type : Fin 36) (mask : Nat) : Bool :=
  let t := type.val
  let redBlock := t / 12
  let blueBlock := (t / 4) % 3
  let redParity := (t / 2) % 2
  let blueParity := t % 2
  evenMask mask &&
    oddAlternating (paritySequence redOrder redBlock redParity mask) &&
    oddAlternating (paritySequence (blueOrder boundary) blueBlock blueParity mask)

def colorings : Nat -> List (List Nat)
  | 0 => [[]]
  | n + 1 =>
      (List.range 3).flatMap fun color =>
        (colorings n).map fun tail => color :: tail

def maskFor (color : Nat) (colors : List Nat) : Nat :=
  (List.range colors.length).foldl
    (fun acc i => if colors.getD i 3 == color then acc + 2 ^ i else acc) 0

/-- All assignments of six W labels to three labelled even-sized groups. -/
def evenAssignments : List (Nat × Nat × Nat) :=
  (colorings 6).filterMap fun colors =>
    let m0 := maskFor 0 colors
    let m1 := maskFor 1 colors
    let m2 := maskFor 2 colors
    if evenMask m0 && evenMask m1 && evenMask m2 then some (m0, m1, m2)
    else none

def localExtension (boundary : Fin 2) (t1 t2 t3 : Fin 36) : Bool :=
  evenAssignments.any fun masks =>
    allowed boundary t1 masks.1 &&
    allowed boundary t2 masks.2.1 &&
    allowed boundary t3 masks.2.2

theorem odd_add_even (oddPart evenPart : Nat)
    (hOdd : oddPart % 2 = 1) (hEven : evenPart % 2 = 0) :
    (oddPart + evenPart) % 2 = 1 := by
  calc
    (oddPart + evenPart) % 2 = (oddPart % 2 + evenPart % 2) % 2 :=
      Nat.add_mod oddPart evenPart 2
    _ = (1 + 0) % 2 := by rw [hOdd, hEven]
    _ = 1 := by decide

theorem even_pair_insertion_preserves_odd_gap (gap : Nat)
    (hGap : gap % 2 = 1) :
    (gap + 2) % 2 = 1 := by
  exact odd_add_even gap 2 hGap (by decide)

theorem evenAssignments_count : evenAssignments.length = 183 := by decide

def eeoCompositions : List (Nat × Nat × Nat) :=
  (List.range 18).flatMap fun a =>
    (List.range 18).filterMap fun b =>
      if a % 2 = 0 && b % 2 = 0 && a + b <= 17 then
        let c := 17 - a - b
        if c % 2 = 1 then some (a, b, c) else none
      else none

theorem eeoCompositions_count : eeoCompositions.length = 45 := by decide

theorem eeoCompositions_complete (a b c : Nat)
    (ha : a % 2 = 0) (hb : b % 2 = 0) (hc : c % 2 = 1)
    (hs : a + b + c = 17) :
    (a, b, c) ∈ eeoCompositions := by
  have haLt : a < 18 := by omega
  have hbLt : b < 18 := by omega
  simp [eeoCompositions, haLt, hbLt, ha, hb, hc, hs]

def exactlyOnce (m0 m1 m2 i : Nat) : Bool :=
  ((if hasBit m0 i then 1 else 0) +
   (if hasBit m1 i then 1 else 0) +
   (if hasBit m2 i then 1 else 0)) == 1

def assignmentSound (m : Nat × Nat × Nat) : Bool :=
  evenMask m.1 && evenMask m.2.1 && evenMask m.2.2 &&
    (List.range 6).all (exactlyOnce m.1 m.2.1 m.2.2)

theorem evenAssignments_sound :
    evenAssignments.all assignmentSound = true := by decide

theorem localExtension_iff (boundary : Fin 2) (t1 t2 t3 : Fin 36) :
    localExtension boundary t1 t2 t3 = true ↔
      ∃ masks ∈ evenAssignments,
        allowed boundary t1 masks.1 = true ∧
        allowed boundary t2 masks.2.1 = true ∧
        allowed boundary t3 masks.2.2 = true := by
  simp [localExtension, List.any_eq_true]

def allTypes : List (Fin 36) :=
  (List.range 36).map (Fin.ofNat 36)

def allTypeTriples : List (Fin 36 × Fin 36 × Fin 36) :=
  allTypes.flatMap fun t1 =>
    allTypes.flatMap fun t2 =>
      allTypes.map fun t3 => (t1, t2, t3)

def goodTriples (boundary : Fin 2) : List (Fin 36 × Fin 36 × Fin 36) :=
  allTypeTriples.filter fun ts => localExtension boundary ts.1 ts.2.1 ts.2.2

theorem goodTriples_count_boundary0 :
    (goodTriples ⟨0, by decide⟩).length = 2235 := by decide

theorem goodTriples_count_boundary1 :
    (goodTriples ⟨1, by decide⟩).length = 2235 := by decide

end W6TypeTableAgent24
