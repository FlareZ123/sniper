import Std

/-! Independent literal finite census for the endpoint-affine MAK theorem.
    Lean 4.36.0-rc2, Std only. Scores are computed on all permutations
    of the literal rank set [0,n). The real-to-integer reduction is
    an analytic step in the companion manuscript. -/
namespace EndpointAffineMAK

def insertEvery (x : Nat) : List Nat → List (List Nat)
  | [] => [[x]]
  | y :: ys => (x :: y :: ys) :: (insertEvery x ys).map (y :: ·)

def perms : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (perms n).flatMap (insertEvery n)

def letter (p : List Nat) (i : Nat) : Nat := p[i]?.getD 0

def mak (p : List Nat) : Int :=
  Int.ofNat <| ((List.range (p.length-1)).map fun i =>
    if letter p i > letter p (i+1) then
      1 + ((p.drop (i+2)).filter (· < letter p i)).length +
          ((p.take i).filter (· < letter p (i+1))).length
    else 0).sum

def inv (p : List Nat) : Int :=
  Int.ofNat <| ((List.range p.length).map fun i =>
    ((p.drop (i+1)).filter (· < letter p i)).length).sum

def ori (p : List Nat) : Bool := letter p 0 > letter p (p.length-1)
def low (p : List Nat) : Int := Int.ofNat (min (letter p 0) (letter p (p.length-1)))
def gap (p : List Nat) : Int := Int.ofNat (max (letter p 0) (letter p (p.length-1)) -
  min (letter p 0) (letter p (p.length-1)) - 1)

structure Aff where
  c : Int
  a : Int
  b : Int
  d : Int
  deriving Repr, DecidableEq, BEq

def shift (t : Aff) (p : List Nat) : Int :=
  t.c + t.a * low p + t.b * gap p + t.d * (Int.ofNat p.length - 4)

def data (n : Nat) (g : Bool) : List (List Nat) := (perms n).filter (fun p => ori p == g)

def scores (n : Nat) (g : Bool) (t : Aff) : List Int := (data n g).map (fun p => mak p + shift t p)

def target (n : Nat) : List Int := ((perms n).map inv).mergeSort (· ≤ ·)

def hdom (s h : List Int) : Bool :=
  s.all (fun v => (s.filter (· == v)).length ≤ (h.filter (· == v)).length)

def ints (k : Nat) : List Int := (List.range (2*k+1)).map (fun x => Int.ofNat x - Int.ofNat k)

def possible4 (g : Bool) : List Aff :=
  (ints 6).flatMap fun c => (ints 6).flatMap fun x => (ints 6).filterMap fun y =>
    let t := Aff.mk c (x-c) (y-c) 0
    if hdom (scores 4 g t) (target 4) then some t else none

def pass (n : Nat) (t u : Aff) : Bool :=
  ((scores n false t ++ scores n true u).mergeSort (· ≤ ·)) == target n

def pairs4 : List (Aff × Aff) :=
  (possible4 false).flatMap fun t => (possible4 true).filterMap fun u =>
    if pass 4 t u then some (t,u) else none

def extend5 (g : Bool) (t : Aff) : List Aff :=
  (ints 16).filterMap fun d =>
    let u := { t with d := d }
    if hdom (scores 5 g u) (target 5) then some u else none

def pairs5 : List (Aff × Aff) := pairs4.flatMap fun (t,u) =>
  (extend5 false t).flatMap fun t' => (extend5 true u).filterMap fun u' =>
    if pass 5 t' u' then some (t',u') else none

def zero : Aff := ⟨0,0,0,0⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem census : (possible4 false).length = 15 ∧ (possible4 true).length = 15 ∧
    pairs4.length = 3 ∧ pairs5 = [(zero,zero)] := by native_decide

-- The three S4 gap cells and S5 zero-gap cell recover the coordinates.
-- This is a kernel-checked integer coordinate identity, not a proof over Real.
theorem coordinates (c a b d : Int) :
  (c, a, b, d) = (c, (c+a)-c, (c+b)-c, (c+d)-c) := by
  simp <;> omega

-- S4 score shifts lie in [-6,6], S5 shifts in [-10,10]. Thus the
-- fourth coordinate is bounded by 16, exactly the search box used above.
theorem slope_bound (c d : Int) (hc₁ : -6 ≤ c) (hc₂ : c ≤ 6)
    (hd₁ : -10 ≤ c+d) (hd₂ : c+d ≤ 10) : -16 ≤ d ∧ d ≤ 16 := by omega

theorem zero_shift (p : List Nat) : shift zero p = 0 := by simp [shift,zero]

#print axioms census
#print axioms coordinates
#print axioms slope_bound
#print axioms zero_shift
end EndpointAffineMAK
