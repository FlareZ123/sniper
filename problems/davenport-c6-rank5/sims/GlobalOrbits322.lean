import Std
set_option maxHeartbeats 0
set_option maxRecDepth 1000000

namespace GlobalOrbits322

def bit (n k : Nat) : Nat := n / (2^k) % 2

def localImage (h k : Nat) : Nat :=
  let a := bit h 0
  let b := bit h 1
  let c := bit h 2
  let t := bit h 3
  let x := bit k 0
  let y := bit k 1
  let z := bit k 2
  (x + a*y + b*z + t) % 2 + 2*y + 4*((z + c*y) % 2)

abbrev Global := Nat × Nat × Nat

def globalGroup : List Global :=
  (List.range 2).flatMap (fun a =>
    (List.range 2).flatMap (fun b =>
      (List.range 2).flatMap (fun t0 =>
        (List.range 2).flatMap (fun t1 =>
          (List.range 2).filterMap (fun t2 =>
            if (t0+t1+t2)%2 = 0 then
              some (a+2*b+8*t0, a+2*b+8*t1, a+2*b+8*t2)
            else none)))))

def xorTriples : List (Nat × Nat × Nat) :=
  (List.range 8).flatMap (fun p =>
    (List.range 8).map (fun q => (p,q,p ^^^ q)))

def actTriple (g : Global) (t : Nat × Nat × Nat) : Nat × Nat × Nat :=
  (localImage g.1 t.1,
   localImage g.2.1 t.2.1,
   localImage g.2.2 t.2.2)

def key (t : Nat × Nat × Nat) : Nat × Nat × Nat :=
  let xpar := (bit t.1 0 + bit t.2.1 0 + bit t.2.2 0) % 2
  let ycode := bit t.1 1 + 2*bit t.2.1 1 + 4*bit t.2.2 1
  let zcode := bit t.1 2 + 2*bit t.2.1 2 + 4*bit t.2.2 2
  (ycode,zcode,xpar)

def orbit (t : Nat × Nat × Nat) : List (Nat × Nat × Nat) :=
  (globalGroup.map (fun g => actTriple g t)).eraseDups

def keys : List (Nat × Nat × Nat) := (xorTriples.map key).eraseDups

theorem group_order : globalGroup.length = 16 := by decide
theorem triple_count : xorTriples.length = 64 := by decide
theorem key_count : keys.length = 16 := by decide

theorem group_preserves_triples :
    ∀ g ∈ globalGroup, ∀ t ∈ xorTriples, actTriple g t ∈ xorTriples := by decide

theorem orbit_size_four :
    ∀ t ∈ xorTriples, (orbit t).length = 4 := by decide

theorem orbit_eq_key_fiber :
    ∀ t ∈ xorTriples, ∀ u ∈ xorTriples,
      (key t = key u ↔ u ∈ orbit t) := by decide

-- The 3+2+2 pure set has local coordinates {0,1,2} in block 0
-- and {0,1} in each of blocks 1 and 2. Every element of globalGroup
-- has c=0; the two pure pairs are therefore preserved automatically,
-- and the extra pure point 2 in block 0 is fixed exactly when t0=a.
def purePreserving (g : Global) : Bool := localImage g.1 2 == 2

def pureStabilizer : List Global := globalGroup.filter purePreserving

theorem pure_stabilizer_order : pureStabilizer.length = 8 := by decide

theorem pure_stabilizer_t0_eq_a :
    ∀ g ∈ pureStabilizer, bit g.1 3 = bit g.1 0 := by decide

-- In a two-pure block, order the six nonpure positions as [4,5,2,3,6,7].
-- Their induced permutation is a product of the three displayed pair swaps.
def localPairSwapCode (h : Nat) : Nat :=
  bit (localImage h 4) 0 +
  2 * bit (localImage h 2) 0 +
  4 * bit (localImage h 6) 0

def pairSwapImage (u k : Nat) : Nat :=
  if k = 4 then 4 + bit u 0 else
  if k = 5 then 5 - bit u 0 else
  if k = 2 then 2 + bit u 1 else
  if k = 3 then 3 - bit u 1 else
  if k = 6 then 6 + bit u 2 else
  if k = 7 then 7 - bit u 2 else k

def localGlobalParams : List Nat :=
  (List.range 2).flatMap (fun a =>
    (List.range 2).flatMap (fun b =>
      (List.range 2).map (fun t => a + 2*b + 8*t)))

theorem local_pair_swap_formula :
    ∀ h ∈ localGlobalParams, ∀ k ∈ [4,5,2,3,6,7],
      localImage h k = pairSwapImage (localPairSwapCode h) k := by decide

def coupledPhi (u : Nat) : Nat :=
  bit u 2 +
  2 * ((bit u 0 + bit u 1 + bit u 2) % 2) +
  4 * bit u 0

def firstBlockSwapCodes : List Nat :=
  (pureStabilizer.map (fun g => localPairSwapCode g.2.1)).eraseDups

def secondBlockSwapCodes : List Nat :=
  (pureStabilizer.map (fun g => localPairSwapCode g.2.2)).eraseDups

theorem first_block_swap_codes : firstBlockSwapCodes.length = 8 := by decide
theorem second_block_swap_codes : secondBlockSwapCodes.length = 8 := by decide

theorem coupled_pair_swap_formula :
    ∀ g ∈ pureStabilizer,
      localPairSwapCode g.2.2 = coupledPhi (localPairSwapCode g.2.1) := by decide

theorem coupled_phi_bijective :
    ((List.range 8).map coupledPhi).eraseDups.length = 8 := by decide

theorem coupled_phi_involution :
    ∀ u ∈ List.range 8, coupledPhi (coupledPhi u) = u := by decide

end GlobalOrbits322
