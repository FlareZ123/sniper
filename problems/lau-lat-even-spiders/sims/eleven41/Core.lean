import Std
namespace SpiderEleven41
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.unusedVariables false

def edge (r : List Nat) (j : Nat) : Nat := r.getD j 0
def vertex (r : List Nat) (j : Nat) : Nat := r.getD (11+j) 0
def wt (r : List Nat) (j : Nat) : Nat :=
  vertex r j + edge r j + (if j+1 < 11 then edge r (j+1) else 0)
def parityWeight (H O j : Nat) : Nat := if j % 2 = 0 then O else H
def rowOK (H O : Nat) (r : List Nat) : Bool :=
  (r.length == 22) && (List.range 11).all (fun j => wt r j == parityWeight H O j)
def flatLabels (h : Nat) (rs : List (List Nat)) : List Nat := h :: rs.flatten
def targetLabels (k : Nat) : List Nat := (List.range (22*k+1)).map (·+1)
def hubWeight (h : Nat) (rs : List (List Nat)) : Nat := h + (rs.map (fun r => edge r 0)).sum

-- A68's transparent bounded radix sort, with independently checked permutation proof.
def sortB : Nat → Nat → List Nat → List Nat
  | 0, _, xs => xs
  | _+1, _, [] => []
  | _+1, _, [x] => [x]
  | f+1, lo, x::y::xs =>
    let mid := lo + 2^f
    let ys := x::y::xs
    sortB f lo (ys.filter (fun z => z < mid)) ++
      sortB f mid (ys.filter (fun z => !(z < mid)))

theorem sortB_perm (f lo : Nat) (xs : List Nat) : (sortB f lo xs).Perm xs := by
  induction f generalizing lo xs with
  | zero => exact List.Perm.refl _
  | succ f ih =>
    cases xs with
    | nil => exact List.Perm.refl _
    | cons x xs =>
      cases xs with
      | nil => exact List.Perm.refl _
      | cons y ys =>
        simp only [sortB]
        exact ((ih _ _).append (ih _ _)).trans (List.filter_append_perm _ _)

def check (k H O h : Nat) (rs : List (List Nat)) : Bool :=
  (rs.length == k) && (H != O) && (hubWeight h rs == H) &&
  rs.all (rowOK H O) && (sortB 11 0 (flatLabels h rs) == targetLabels k)

def LiteralTwo (k H O h : Nat) (rs : List (List Nat)) : Prop :=
  rs.length = k ∧ H ≠ O ∧ hubWeight h rs = H ∧
  (flatLabels h rs).Perm (targetLabels k) ∧
  ∀ r ∈ rs, r.length = 22 ∧ ∀ j < 11, wt r j = parityWeight H O j

theorem check_sound {k H O h : Nat} {rs : List (List Nat)}
    (hc : check k H O h rs = true) : LiteralTwo k H O h rs := by
  simp only [check, Bool.and_eq_true, beq_iff_eq, bne_iff_ne] at hc
  obtain ⟨⟨⟨⟨hl, hne⟩, hh⟩, hr⟩, hp⟩ := hc
  refine ⟨hl, hne, hh, ?_, ?_⟩
  · have hs := (sortB_perm 11 0 (flatLabels h rs)).symm
    rw [hp] at hs
    exact hs
  · intro r hm
    have hb := List.all_eq_true.mp hr r hm
    unfold rowOK at hb
    simp only [Bool.and_eq_true, beq_iff_eq] at hb
    refine ⟨hb.1, ?_⟩
    intro j hj
    have hx := List.all_eq_true.mp hb.2 j (List.mem_range.mpr hj)
    simpa only [beq_iff_eq] using hx

def decodeDigit (c : Char) : Nat :=
  if c >= '0' && c <= '9' then c.toNat - '0'.toNat
  else if c >= 'A' && c <= 'Z' then c.toNat - 'A'.toNat + 10
  else if c >= 'a' && c <= 'z' then c.toNat - 'a'.toNat + 36
  else if c == '-' then 62 else 63

def decodePairs : List Char → List Nat
  | a::b::cs => (64*decodeDigit a + decodeDigit b) :: decodePairs cs
  | _ => []
def makeRow (H O : Nat) (es : List Nat) : List Nat :=
  es ++ (List.range 11).map (fun j => parityWeight H O j - es.getD j 0 -
      (if j+1 < 11 then es.getD (j+1) 0 else 0))
def unpack (k H O : Nat) (s : String) : List (List Nat) :=
  let es := decodePairs s.toList
  (List.range k).map (fun i => makeRow H O ((es.drop (11*i)).take 11))

theorem parity_alternates (H O j : Nat) (hne : H ≠ O) :
    parityWeight H O j ≠ parityWeight H O (j+1) := by
  unfold parityWeight
  split <;> split <;> omega

#print axioms check_sound
#print axioms sortB_perm
#print axioms parity_alternates
end SpiderEleven41
