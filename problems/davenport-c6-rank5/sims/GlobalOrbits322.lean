import Std
set_option maxHeartbeats 0
set_option maxRecDepth 1000000

namespace GlobalOrbits322

-- A local affine parameter is encoded as a+2b+4c+8t.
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

end GlobalOrbits322
