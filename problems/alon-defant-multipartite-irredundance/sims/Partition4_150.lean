import Std
namespace Partition4_150

abbrev Labels := List Nat

def maxLabel (p : Labels) : Nat := p.foldl max 0

def grow : Nat → Labels → List Labels
  | 0, p => [p]
  | n+1, p => (List.range (maxLabel p+2)).flatMap (fun x => grow n (p++[x]))

def groupSmall (p : Labels) : Bool := (List.range (maxLabel p+1)).all
  (fun a => p.count a ≤ 3)

def allLabels : List Labels := (grow 5 [0]).filter groupSmall

def pairs : List (Nat × Nat) := (List.range 6).flatMap (fun i => (List.range i).map (fun j => (i,j)))

def pairMask (p : Labels) : Nat := (pairs.zipIdx).foldl (fun m (ij,k) =>
  if p[ij.1]! == p[ij.2]! then m + 2^k else m) 0

def bitCount (m : Nat) : Nat := (List.range 15).countP m.testBit

def rowsMask (p : Labels) (a : Nat) : Nat := (p.zipIdx).foldl
  (fun m (v,i) => if a==v then m+2^i else m) 0

structure Part where
  labels : Labels
  mask : Nat
  pairs : Nat
  alphabet : Nat
  rowMatches : Array Nat
  deriving Inhabited

def makePart (p : Labels) : Part :=
  let mask := pairMask p
  let q := max 3 (maxLabel p+1)
  ⟨p,mask,bitCount mask,q,((List.range q).map (rowsMask p)).toArray⟩

def parts : List Part := allLabels.map makePart

def first0 : Part := makePart [0,0,0,1,1,1]
def first1 : Part := makePart [0,0,0,1,1,2]

def grid (a b c d : Part) : List (Nat × Nat × Nat × Nat) :=
  (List.range a.alphabet).flatMap fun w =>
  (List.range b.alphabet).flatMap fun x =>
  (List.range c.alphabet).flatMap fun y =>
  (List.range d.alphabet).filterMap fun z =>
    if a.rowMatches[w]! ||| b.rowMatches[x]! ||| c.rowMatches[y]! ||| d.rowMatches[z]! == 63
    then some (w,x,y,z) else none

abbrev Cell := Nat × Nat × Nat × Nat

def adj (a b : Cell) : Bool := a.1 != b.1 && a.2.1 != b.2.1 && a.2.2.1 != b.2.2.1 && a.2.2.2 != b.2.2.2

def residual (a b c d : Part) : List Cell :=
  let C := grid a b c d
  C.filter (fun x => C.any (adj x))

def getCoord (i : Nat) (x : Cell) : Nat :=
  match i with | 0 => x.1 | 1 => x.2.1 | 2 => x.2.2.1 | _ => x.2.2.2

def sliceFour (a b c d : Part) : Bool :=
  let R := residual a b c d
  (List.range 4).any (fun i => (List.range 6).any (fun v => 4 ≤ R.countP (fun x => getCoord i x == v)))

-- Sorted by numerical pair masks (pair order i>j).
def exception (a b c d : Part) : Bool :=
  a.labels == [0,0,0,1,1,1] &&
    ((b.labels == [0,1,2,1,2,0] && c.labels == [0,1,2,2,0,1] && d.labels == [0,1,2,0,1,2]) ||
     (b.labels == [0,1,2,2,1,0] && c.labels == [0,1,2,0,2,1] && d.labels == [0,1,2,1,0,2]))

def valid (a b c d : Part) : Bool :=
  (a.mask ||| b.mask ||| c.mask ||| d.mask == 32767) &&
  (a.mask &&& b.mask &&& c.mask &&& d.mask == 0)

def qualified (a b c d : Part) : Bool :=
  b.pairs ≤ a.pairs && c.pairs ≤ a.pairs && d.pairs ≤ a.pairs &&
  b.mask ≤ c.mask && c.mask ≤ d.mask && valid a b c d

def good (a b c d : Part) : Bool := !qualified a b c d || sliceFour a b c d || exception a b c d

-- Prune a prefix if fewer pair equalities remain possible than uncovered
-- row pairs.  Both this enumeration and the later reflection theorem use
-- the same literal bit-mask tests.
def eligible (a : Part) : List Part := parts.filter (fun p => p.pairs ≤ a.pairs)

def checkThird (a b c : Part) : Bool :=
  if b.mask > c.mask || bitCount (32767 ^^^ (a.mask ||| b.mask ||| c.mask)) > a.pairs then true else
    (eligible a).all (good a b c)

def checkSecond (a b : Part) : Bool :=
  if bitCount (a.mask ||| b.mask) + 2*a.pairs < 15 then true else
    (eligible a).all (checkThird a b)

def checkFirst (a : Part) : Bool := (eligible a).all (checkSecond a)

def chunk (a : Part) (i : Nat) : List Part := ((eligible a).drop (i*4)).take 4

def checkChunk (a : Part) (i : Nat) : Bool := (chunk a i).all (checkSecond a)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_0 : checkChunk first0 0 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_1 : checkChunk first0 1 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_2 : checkChunk first0 2 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_3 : checkChunk first0 3 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_4 : checkChunk first0 4 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_5 : checkChunk first0 5 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_6 : checkChunk first0 6 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_7 : checkChunk first0 7 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_8 : checkChunk first0 8 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_9 : checkChunk first0 9 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_10 : checkChunk first0 10 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_11 : checkChunk first0 11 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_12 : checkChunk first0 12 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_13 : checkChunk first0 13 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_14 : checkChunk first0 14 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_15 : checkChunk first0 15 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_16 : checkChunk first0 16 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_17 : checkChunk first0 17 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_18 : checkChunk first0 18 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_19 : checkChunk first0 19 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_20 : checkChunk first0 20 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_21 : checkChunk first0 21 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_22 : checkChunk first0 22 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_23 : checkChunk first0 23 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_24 : checkChunk first0 24 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_25 : checkChunk first0 25 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_26 : checkChunk first0 26 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_27 : checkChunk first0 27 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_28 : checkChunk first0 28 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_29 : checkChunk first0 29 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_30 : checkChunk first0 30 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_31 : checkChunk first0 31 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_32 : checkChunk first0 32 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_33 : checkChunk first0 33 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_34 : checkChunk first0 34 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_35 : checkChunk first0 35 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_36 : checkChunk first0 36 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_37 : checkChunk first0 37 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_38 : checkChunk first0 38 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_39 : checkChunk first0 39 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_40 : checkChunk first0 40 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk0_41 : checkChunk first0 41 = true := by decide

theorem first0_checked : checkFirst first0 = true := by
  have h : eligible first0 = chunk first0 0 ++ chunk first0 1 ++ chunk first0 2 ++ chunk first0 3 ++ chunk first0 4 ++ chunk first0 5 ++ chunk first0 6 ++ chunk first0 7 ++ chunk first0 8 ++ chunk first0 9 ++ chunk first0 10 ++ chunk first0 11 ++ chunk first0 12 ++ chunk first0 13 ++ chunk first0 14 ++ chunk first0 15 ++ chunk first0 16 ++ chunk first0 17 ++ chunk first0 18 ++ chunk first0 19 ++ chunk first0 20 ++ chunk first0 21 ++ chunk first0 22 ++ chunk first0 23 ++ chunk first0 24 ++ chunk first0 25 ++ chunk first0 26 ++ chunk first0 27 ++ chunk first0 28 ++ chunk first0 29 ++ chunk first0 30 ++ chunk first0 31 ++ chunk first0 32 ++ chunk first0 33 ++ chunk first0 34 ++ chunk first0 35 ++ chunk first0 36 ++ chunk first0 37 ++ chunk first0 38 ++ chunk first0 39 ++ chunk first0 40 ++ chunk first0 41 := by rfl
  unfold checkFirst
  rw [h]
  simp only [List.all_append, ← checkChunk, chunk0_0, chunk0_1, chunk0_2, chunk0_3, chunk0_4, chunk0_5, chunk0_6, chunk0_7, chunk0_8, chunk0_9, chunk0_10, chunk0_11, chunk0_12, chunk0_13, chunk0_14, chunk0_15, chunk0_16, chunk0_17, chunk0_18, chunk0_19, chunk0_20, chunk0_21, chunk0_22, chunk0_23, chunk0_24, chunk0_25, chunk0_26, chunk0_27, chunk0_28, chunk0_29, chunk0_30, chunk0_31, chunk0_32, chunk0_33, chunk0_34, chunk0_35, chunk0_36, chunk0_37, chunk0_38, chunk0_39, chunk0_40, chunk0_41, Bool.and_self]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_0 : checkChunk first1 0 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_1 : checkChunk first1 1 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_2 : checkChunk first1 2 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_3 : checkChunk first1 3 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_4 : checkChunk first1 4 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_5 : checkChunk first1 5 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_6 : checkChunk first1 6 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_7 : checkChunk first1 7 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_8 : checkChunk first1 8 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_9 : checkChunk first1 9 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_10 : checkChunk first1 10 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_11 : checkChunk first1 11 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_12 : checkChunk first1 12 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_13 : checkChunk first1 13 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_14 : checkChunk first1 14 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_15 : checkChunk first1 15 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_16 : checkChunk first1 16 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_17 : checkChunk first1 17 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_18 : checkChunk first1 18 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_19 : checkChunk first1 19 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_20 : checkChunk first1 20 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_21 : checkChunk first1 21 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_22 : checkChunk first1 22 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_23 : checkChunk first1 23 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_24 : checkChunk first1 24 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_25 : checkChunk first1 25 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_26 : checkChunk first1 26 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_27 : checkChunk first1 27 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_28 : checkChunk first1 28 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_29 : checkChunk first1 29 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_30 : checkChunk first1 30 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_31 : checkChunk first1 31 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_32 : checkChunk first1 32 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_33 : checkChunk first1 33 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_34 : checkChunk first1 34 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_35 : checkChunk first1 35 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_36 : checkChunk first1 36 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_37 : checkChunk first1 37 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_38 : checkChunk first1 38 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_39 : checkChunk first1 39 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_40 : checkChunk first1 40 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chunk1_41 : checkChunk first1 41 = true := by decide

theorem first1_checked : checkFirst first1 = true := by
  have h : eligible first1 = chunk first1 0 ++ chunk first1 1 ++ chunk first1 2 ++ chunk first1 3 ++ chunk first1 4 ++ chunk first1 5 ++ chunk first1 6 ++ chunk first1 7 ++ chunk first1 8 ++ chunk first1 9 ++ chunk first1 10 ++ chunk first1 11 ++ chunk first1 12 ++ chunk first1 13 ++ chunk first1 14 ++ chunk first1 15 ++ chunk first1 16 ++ chunk first1 17 ++ chunk first1 18 ++ chunk first1 19 ++ chunk first1 20 ++ chunk first1 21 ++ chunk first1 22 ++ chunk first1 23 ++ chunk first1 24 ++ chunk first1 25 ++ chunk first1 26 ++ chunk first1 27 ++ chunk first1 28 ++ chunk first1 29 ++ chunk first1 30 ++ chunk first1 31 ++ chunk first1 32 ++ chunk first1 33 ++ chunk first1 34 ++ chunk first1 35 ++ chunk first1 36 ++ chunk first1 37 ++ chunk first1 38 ++ chunk first1 39 ++ chunk first1 40 ++ chunk first1 41 := by rfl
  unfold checkFirst
  rw [h]
  simp only [List.all_append, ← checkChunk, chunk1_0, chunk1_1, chunk1_2, chunk1_3, chunk1_4, chunk1_5, chunk1_6, chunk1_7, chunk1_8, chunk1_9, chunk1_10, chunk1_11, chunk1_12, chunk1_13, chunk1_14, chunk1_15, chunk1_16, chunk1_17, chunk1_18, chunk1_19, chunk1_20, chunk1_21, chunk1_22, chunk1_23, chunk1_24, chunk1_25, chunk1_26, chunk1_27, chunk1_28, chunk1_29, chunk1_30, chunk1_31, chunk1_32, chunk1_33, chunk1_34, chunk1_35, chunk1_36, chunk1_37, chunk1_38, chunk1_39, chunk1_40, chunk1_41, Bool.and_self]

theorem certified (a b c d : Part)
    (ha : a = first0 ∨ a = first1)
    (hb : b ∈ eligible a) (hc : c ∈ eligible a) (hd : d ∈ eligible a)
    (hprefix : 15 ≤ bitCount (a.mask ||| b.mask) + 2*a.pairs)
    (horder : b.mask ≤ c.mask)
    (hmissing : bitCount (32767 ^^^ (a.mask ||| b.mask ||| c.mask)) ≤ a.pairs)
    (hq : qualified a b c d = true) :
    sliceFour a b c d = true ∨ exception a b c d = true := by
  have hf : checkFirst a = true := by
    rcases ha with h | h <;> subst a
    · exact first0_checked
    · exact first1_checked
  have hs : checkSecond a b = true := List.all_eq_true.mp hf b hb
  simp [checkSecond, Nat.not_lt.mpr hprefix] at hs
  have ht : checkThird a b c = true := hs c hc
  simp [checkThird, Nat.not_lt.mpr horder, Nat.not_lt.mpr hmissing] at ht
  have hg : good a b c d = true := ht d hd
  simpa [good, hq, Bool.or_eq_true] using hg

#print axioms certified

end Partition4_150
