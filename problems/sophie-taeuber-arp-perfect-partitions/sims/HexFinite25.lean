import Std

namespace HexFinite25

abbrev Point := Int × Int × Int
abbrev Bounds := Int × Int
abbrev Box := Bounds × Bounds × Bounds
abbrev Sig := Int × Int × Int × Int

def interval (lo hi : Int) : List Int :=
  (List.range (hi-lo+1).toNat).map (fun i => lo+Int.ofNat i)

def validBounds (b : Bounds) : Bool := b.1 < b.2

def low (b : Box) : Point := (b.1.1,b.2.1.1,b.2.2.1)
def high (b : Box) : Point := (b.1.2,b.2.1.2,b.2.2.2)
def posSq (a : Int) : Int := (max 0 a)*(max 0 a)

-- Inclusion-exclusion for the slice z0+z1+z2=0 of an axial box,
-- in units of one triangular lattice face.
def area (B : Box) : Int :=
  if !validBounds B.1 || !validBounds B.2.1 || !validBounds B.2.2 then 0 else
  let (l0,l1,l2) := low B
  let (h0,h1,h2) := high B
  let s := -l0-l1-l2
  let a := h0-l0
  let b := h1-l1
  let c := h2-l2
  posSq s - posSq (s-a) - posSq (s-b) - posSq (s-c) +
    posSq (s-a-b) + posSq (s-a-c) + posSq (s-b-c) - posSq (s-a-b-c)

def tight (B : Box) : Box :=
  let (l0,l1,l2) := low B
  let (h0,h1,h2) := high B
  ((max l0 (-h1-h2),min h0 (-l1-l2)),
   (max l1 (-h0-h2),min h1 (-l0-l2)),
   (max l2 (-h0-h1),min h2 (-l0-l1)))

-- Width multiset and the smaller of the two reflected plane offsets.
-- For positive-area polygons this is a complete congruence invariant.
def signature (B : Box) : Sig :=
  let (l0,l1,l2) := low (tight B)
  let (h0,h1,h2) := high (tight B)
  let a := h0-l0
  let b := h1-l1
  let c := h2-l2
  let mn := min a (min b c)
  let mx := max a (max b c)
  (mn,a+b+c-mn-mx,mx,min (-l0-l1-l2) (h0+h1+h2))

def hexBox (n : Int) : Box := ((-n,n),(-n,n),(-n,n))
def capBox (n x : Int) : Box := ((-n,n),(2*n-x,n),(-n,n))
def residual (n x : Int) : Box := ((-n,n),(-n,2*n-x),(-n,n))

def split (B : Box) (axis : Nat) (w : Int) : Box × Box :=
  let (l0,l1,l2) := low B
  let (h0,h1,h2) := high B
  match axis with
  | 0 => (((l0,w),(l1,h1),(l2,h2)),((w,h0),(l1,h1),(l2,h2)))
  | 1 => (((l0,h0),(l1,w),(l2,h2)),((l0,h0),(w,h1),(l2,h2)))
  | _ => (((l0,h0),(l1,h1),(l2,w)),((l0,h0),(l1,h1),(w,h2)))

def cuts (B : Box) : List (Box × Box) :=
  let (l0,l1,l2) := low B
  let (h0,h1,h2) := high B
  ((interval (l0+1) (h0-1)).map (split B 0)) ++
  ((interval (l1+1) (h1-1)).map (split B 1)) ++
  ((interval (l2+1) (h2-1)).map (split B 2))

def piecesOK (P : List Box) : Bool :=
  let a := P.map area
  a.all (fun z => z>0) && a.all (fun z => a.all (fun w => z-w≤2)) &&
    (P.map signature).eraseDups.length == P.length

-- All partitions of the residual into three pieces by two straight cuts,
-- including T networks and two disjoint full chords.
def chordSearch (n x : Int) : Bool :=
  let cap := capBox n x
  (cuts (residual n x)).any (fun (A,B) =>
    (cuts B).any (fun (C,D) => piecesOK [cap,A,C,D]) ||
    (cuts A).any (fun (C,D) => piecesOK [cap,B,C,D]))

-- The two orientations of a Y are isometric by exchanging axes 0 and 2.
def yPieces (n x p q : Int) : List Box :=
  let r := -p-q
  [capBox n x, ((-n,p),(q,2*n-x),(-n,n)),
    ((-n,n),(-n,q),(r,n)), ((p,n),(-n,2*n-x),(-n,r))]

def ySearch (n x : Int) : Bool :=
  (interval (-n+1) (n-1)).any (fun p =>
    (interval (-n+1) (2*n-x-1)).any (fun q =>
      decide (-n < -p-q ∧ -p-q < n) && piecesOK (yPieces n x p q)))

-- n=2 requires a full check, since the nonchord area bound was n>=3.
-- A unit face is represented by its centroid multiplied by 3. Integer
-- axial lines never pass through such a centroid; a face belongs to a
-- box iff the centroid satisfies its inequalities.
def inBox3 (B : Box) (p : Point) : Bool :=
  let (l0,l1,l2) := low B
  let (h0,h1,h2) := high B
  decide (3*l0≤p.1 ∧ p.1≤3*h0 ∧ 3*l1≤p.2.1 ∧ p.2.1≤3*h1 ∧
          3*l2≤p.2.2 ∧ p.2.2≤3*h2)

def faces (n : Int) : List Point :=
  (((interval (-n) (n-1)).flatMap (fun i =>
    (interval (-n) (n-1)).flatMap (fun j =>
      [(3*i+1,3*j+1,-3*i-3*j-2),(3*i+2,3*j+2,-3*i-3*j-4)]))).filter
      (inBox3 (hexBox n)))

def boxMask (B : Box) (F : List Point) : Nat :=
  F.zipIdx.foldl (fun s (p,i) => if inBox3 B p then s + 2^i else s) 0

def intervals (n : Int) : List Bounds :=
  (interval (-n) (n-1)).flatMap (fun l => (interval (l+1) n).map (fun h => (l,h)))

def allBoxes (n : Int) : List Box :=
  let I := intervals n
  (I.flatMap (fun a => I.flatMap (fun b => I.map (fun c => (a,b,c)))))

def cover (F : Nat) (E : List (Nat × Sig)) (used : Nat) (S : List Sig) : Nat → Bool
  | 0 => used==2^F-1
  | k+1 =>
    match (List.range F).find? (fun i => !(used.testBit i)) with
    | none => false
    | some i => E.any (fun (m,s) =>
        m.testBit i && Nat.land m used == 0 && !S.contains s &&
        cover F E (Nat.lor m used) (s::S) k)

def smallFourSearch (n : Int) : Bool :=
  let F := faces n
  let E := ((allBoxes n).filter (fun B =>
    let a := area B
    decide (5≤a ∧ a≤7))).map (fun B => (boxMask B F,signature B))
  cover F.length E.eraseDups 0 [] 4

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem n2_no_four : smallFourSearch 2 = false := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem n5_no_residual : chordSearch 5 8 = false ∧ ySearch 5 8 = false := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem n7_no_residual : chordSearch 7 11 = false ∧ ySearch 7 11 = false := by decide

-- Structural binary search for an exact square root, with a proved
-- completeness bound. Unlike well-founded Nat.sqrt this reduces directly
-- in the kernel for the finite arithmetic table below.
def searchSquare (q : Nat) : Nat → Nat → Nat → Option Nat
  | 0, lo, hi => if lo*lo=q then some lo else none
  | f+1, lo, hi =>
    let mid := (lo+hi)/2
    if mid*mid=q then some mid
    else if mid*mid<q then searchSquare q f (mid+1) hi
    else searchSquare q f lo mid

theorem searchSquare_complete (x f lo hi : Nat) (hl : lo≤x) (hh : x≤hi)
    (hw : hi-lo+1≤2^f) : searchSquare (x*x) f lo hi = some x := by
  induction f generalizing lo hi with
  | zero =>
    simp at hw
    have he : lo=x := by omega
    simp [searchSquare,he]
  | succ f ih =>
    rw [Nat.pow_succ] at hw
    let m := (lo+hi)/2
    change (if m*m=x*x then some m else if m*m<x*x then
      searchSquare (x*x) f (m+1) hi else searchSquare (x*x) f lo m) = some x
    by_cases h : m=x
    · simp [h]
    · have hne : m*m≠x*x := by
        intro he
        have h1 := Nat.mul_self_le_mul_self_iff.mp (Nat.le_of_eq he)
        have h2 := Nat.mul_self_le_mul_self_iff.mp (Nat.le_of_eq he.symm)
        omega
      rw [if_neg hne]
      by_cases hlt : m<x
      · have hlt' := Nat.mul_self_lt_mul_self hlt
        rw [if_pos hlt']
        apply ih <;> (dsimp [m] at *; omega)
      · have hlt' : ¬m*m<x*x := by
          intro he
          exact hlt (Nat.mul_self_lt_mul_self_iff.mp he)
        rw [if_neg hlt']
        apply ih <;> (dsimp [m] at *; omega)

-- x is at most 2n in all geometrically legal cases.
def pellCandidates (maxN : Nat) (e : Int) : List (Nat × Nat) :=
  ((List.range (maxN+1)).filter (fun n => n≥1 && ((n%2==0)==(e== -2)))).filterMap
    (fun n => let q := 5*(Int.ofNat n)*(Int.ofNat n)+e
              match searchSquare (q/2).toNat 12 0 (2*n) with
              | none => none
              | some x => if 2*(Int.ofNat x)*(Int.ofNat x)==q then some (n,x) else none)

theorem sqrt_square (x : Nat) : Nat.sqrt (x*x)=x := by
  have h1 := Nat.mul_self_le_mul_self_iff.mp (Nat.sqrt_le (x*x))
  have h2 := Nat.mul_self_lt_mul_self_iff.mp (Nat.lt_succ_sqrt (x*x))
  omega

-- Pell descent reduces all larger solutions to this small exact seed table.
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem pell_seeds : pellCandidates 14 (-2)=[(2,3)] ∧
    pellCandidates 14 3=[(1,2),(5,8)] ∧ pellCandidates 14 (-3)=[(1,1),(7,11)] := by decide

-- At n=74 the required left-piece area is 3n^2/2+1.
-- Adding alpha^2 gives 9176, strictly between 95^2 and 96^2.
theorem n74_left_not_square (z : Nat) : z*z≠9176 := by
  intro h
  have h1 : 95*95<z*z := by omega
  have h2 : z*z<96*96 := by omega
  have hh1 := Nat.mul_self_lt_mul_self_iff.mp h1
  have hh2 := Nat.mul_self_lt_mul_self_iff.mp h2
  omega

end HexFinite25

#print axioms HexFinite25.n2_no_four
#print axioms HexFinite25.n5_no_residual
#print axioms HexFinite25.n7_no_residual
#print axioms HexFinite25.searchSquare_complete
#print axioms HexFinite25.sqrt_square
#print axioms HexFinite25.pell_seeds
#print axioms HexFinite25.n74_left_not_square
