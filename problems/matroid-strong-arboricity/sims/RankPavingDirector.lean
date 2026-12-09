import Std

/- Exact finite line-packing check for the rank-three, k=2 boundary.
   The analytic bridge from matroid lines and the general rank theorems
   is in rank-paving-director.md. No native_decide or external oracle. -/
namespace RankPavingDirector

set_option maxRecDepth 10000
set_option maxHeartbeats 0

def pairs (n : Nat) : List (Nat × Nat) :=
  (List.range n).flatMap fun a =>
    ((List.range n).filter fun b => a < b).map fun b => (a,b)

def pairMask (n s : Nat) : Nat :=
  ((pairs n).zipIdx).foldl (fun u (p,i) =>
    if s.testBit p.1 && s.testBit p.2 then u + 2^i else u) 0

def lines (n : Nat) : List Nat :=
  ((List.range (2^n)).filter fun s =>
    let t := ((List.range n).filter fun a => s.testBit a).length
    t == 3 || t == 4).map (pairMask n)

def packings : List Nat → Nat → List Nat
  | [], u => [u]
  | m::ms, u => packings ms u ++
      if u &&& m == 0 then packings ms (u ||| m) else []

def ordinary (n u : Nat) : List (Nat × Nat) :=
  (((pairs n).zipIdx).filter fun (_,i) => !u.testBit i).map Prod.fst

def disjoint (p q : Nat × Nat) : Bool :=
  p.1 != q.1 && p.1 != q.2 && p.2 != q.1 && p.2 != q.2

def hasTwo (ps : List (Nat × Nat)) : Bool :=
  ps.any fun p => ps.any (disjoint p)

theorem five_count : (packings (lines 5) 0).length = 31 := by decide
theorem six_count : (packings (lines 6) 0).length = 346 := by decide
theorem five_ordinary : (packings (lines 5) 0).all
    (fun u => !(ordinary 5 u).isEmpty) = true := by decide
theorem six_matching : (packings (lines 6) 0).all
    (fun u => hasTwo (ordinary 6 u)) = true := by decide

-- A finite family of masks is a packing exactly when the incremental
-- pair-overlap test accepts it. This establishes that no accepted branch
-- is omitted by the recursive enumeration.
def follows : List Nat → Nat → List Bool → Prop
  | [], _, [] => True
  | _::ms, u, false::bs => follows ms u bs
  | m::ms, u, true::bs => (u &&& m = 0) ∧ follows ms (u ||| m) bs
  | _, _, _ => False

def unionBy : List Nat → Nat → List Bool → Nat
  | m::ms, u, b::bs => unionBy ms (if b then u ||| m else u) bs
  | _, u, _ => u

theorem packing_complete (ms : List Nat) (u : Nat) (bs : List Bool)
    (h : follows ms u bs) : unionBy ms u bs ∈ packings ms u := by
  induction ms generalizing u bs with
  | nil => cases bs <;> simp_all [follows, unionBy, packings]
  | cons m ms ih =>
    cases bs with
    | nil => simp [follows] at h
    | cons b bs =>
      cases b with
      | false =>
        simp only [follows] at h
        simp only [unionBy, Bool.false_eq_true, ite_false, packings, List.mem_append]
        exact Or.inl (ih u bs h)
      | true =>
        simp only [follows] at h
        simp only [unionBy, ite_true, packings, List.mem_append]
        right
        simp [h.1, ih (u ||| m) bs h.2]

-- Scalar parts of the general estimates.
theorem k_two_six_subtract (n : Nat) (h : n ≤ 6) (h' : n ≥ 2) : n-2 ≤ 4 := by omega

theorem odd_cancel (x : Int) (h : x = -x) : x = 0 := by omega

#print axioms five_count
#print axioms six_count
#print axioms five_ordinary
#print axioms six_matching
#print axioms packing_complete
#print axioms k_two_six_subtract
#print axioms odd_cancel
end RankPavingDirector
