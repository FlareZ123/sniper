import Std
namespace LinearGap24
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def bx (a b : Bool) := Bool.xor a b
-- Chronological ordered pairs: arcs reverse iff the types differ.
def altArc (i j : Nat) : Bool := bx (i < j) ((i % 2 == 1) != (j % 2 == 1))
def altFlip (mask i j : Nat) : Bool := bx (altArc i j) (mask.testBit i && mask.testBit j)
def cycle3 (a b c : Bool) : Bool := (a && b && c) || (!a && !b && !c)
def altCycle (mask : Nat) (i j k : Fin 5) : Bool :=
  decide (i < j ∧ j < k) && cycle3 (altFlip mask i j) (altFlip mask j k) (altFlip mask k i)
def altTriples : List (Fin 5 × Fin 5 × Fin 5) := [(0,1,2),(0,1,4),(0,3,4),(1,2,3),(2,3,4)]
theorem alt_five_not_rank_one : ∀ mask : Fin 32,
    altTriples.any (fun (i,j,k) => altCycle mask i j k) = true := by decide

theorem alt_five_one_deletion_cyclic : ∀ d : Fin 5,
    altTriples.any (fun (i,j,k) => i != d && j != d && k != d && altCycle 0 i j k) = true := by decide

-- The binary dot products below use ordinary 14-coordinate inversion labels.
def dot (x y : Nat) : Bool := ((List.range 14).foldl (fun p t => bx p (x.testBit t && y.testBit t)) false)
def localBase (v : Nat) : Nat :=
  if v == 0 then 30 else if v ≤ 5 then 6 ^^^ (if v % 2 == 0 then 3 else 0)
  else 24 ^^^ (if v % 2 == 1 then 15 else 0)
def baseArc (v w : Nat) : Bool := bx (v < w) (dot (localBase v) (localBase w))
def localUnit (v : Nat) : Nat := if v == 1 then 31 else 2^(v+3)
def blowLabel (v : Nat) : Nat :=
  let b := v / 3
  let r := v % 3
  if b == 0 then if r == 0 then 30 else if r == 1 then 29 else 18
  else if r == 1 then localBase b else localBase b ^^^ localUnit b
def blowArc (v w : Nat) : Bool :=
  if v / 3 == w / 3 then
    if v / 3 == 0 then (v+2)%3 == w%3 else (v+1)%3 == w%3
  else baseArc (v/3) (w/3)
def target (v : Nat) : Nat :=
  if v == 0 then 0 else if v == 1 then 16 else if v == 2 then 32
  else if v / 3 ≤ 5 then v-2 else v-1

theorem target_injective : ∀ v w : Fin 33, target v = target w → v = w := by decide
theorem labels_fit : ∀ v : Fin 33, blowLabel v < 2^14 := by decide
theorem base_groups_alternate : ∀ v w : Fin 5, v ≠ w →
    baseArc (v+1) (w+1) = altArc v w ∧
    baseArc (v+6) (w+6) = altArc v w := by decide
theorem group_cross_forward : ∀ v w : Fin 5, baseArc (v+1) (w+6) = true := by decide

theorem literal_blowup_decycling : ∀ v w : Fin 33, v ≠ w →
    bx (blowArc v w) (dot (blowLabel v) (blowLabel w)) = decide (target v < target w) := by decide

-- Rank-one/two pivot correction can reverse two consecutive intervals
-- independently and interchange them, without moving the zero interval.
def cmp3 (a b : Fin 3) : Bool := decide (a < b)
def corr (p : Bool) (a b : Fin 3) : Bool :=
  if (a.val == 0 && b.val == 1) || (a.val == 1 && b.val == 0) then p else false
theorem pivot_cross_no_cycle : ∀ p : Bool, ∀ a b c : Fin 3,
    a ≠ b → b ≠ c → a ≠ c →
    cycle3 (bx (cmp3 a b) (corr p a b))
      (bx (cmp3 b c) (corr p b c))
      (bx (cmp3 c a) (corr p c a)) = false := by decide

theorem gap_exact (n m rho k : Nat) (hn : n = 11*m) (hr : rho = 4*m)
    (hl : 3*rho+4*n ≤ 4*k) (hu : k ≤ 14*m) :
    k = 14*m ∧ n+rho-k = m := by omega

theorem gap_padded (m r rho k : Nat) (hr : rho = 4*m)
    (hl : 3*rho+4*(11*m+r) ≤ 4*k) (hu : k ≤ 14*m+r) :
    k = 14*m+r ∧ 11*m+r+rho-k = m := by omega

#print axioms alt_five_not_rank_one
#print axioms alt_five_one_deletion_cyclic
#print axioms target_injective
#print axioms labels_fit
#print axioms base_groups_alternate
#print axioms group_cross_forward
#print axioms literal_blowup_decycling
#print axioms pivot_cross_no_cycle
#print axioms gap_exact
#print axioms gap_padded
end LinearGap24
