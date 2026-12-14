import Std

/- Arithmetic layer only: graph-to-profile and permutation-group arguments
   are in degree739-primitivity-agent124.md. -/
namespace PrimeAtomBlocks124

def divisors (n : Nat) : List Nat :=
  (List.range (n+1)).filter fun k => k > 0 && n % k == 0

def prime (n : Nat) : Bool :=
  n >= 2 && ((List.range n).all fun k => k < 2 || n % k != 0)

structure Profile where
  b : Nat
  c : Nat
  t : Nat
  l : Nat
  m : Nat
  s : Nat
  deriving DecidableEq, Repr

def raw (a r : Nat) : List Profile :=
  (divisors a).flatMap fun b =>
    if b <= 1 || b == a then [] else
    let c := a / b
    (divisors r).flatMap fun t =>
      let l := r / t
      if t > b || l >= c then [] else
      ((List.range c).filter fun m => m >= l && m > 0 && (b*l) % m == 0).filterMap fun m =>
        let s := b*l/m
        if t <= s && s <= b then some ⟨b,c,t,l,m,s⟩ else none

def quotientOK (p : Profile) : Bool :=
  let q := p.c - 1 - p.m
  (p.c*p.m)%2 == 0 &&
    (q == 0 || p.c % (q+1) == 0 || p.m <= q*(q-1))

def pairOK (p : Profile) : Bool :=
  let h := p.s-p.t
  h == 0 || p.s % h == 0 ||
    ((divisors p.t).all fun k => !(prime k) || k <= h)

def survivors (a r : Nat) : List Profile :=
  (raw a r).filter fun p => quotientOK p && pairOK p

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_block_262 : survivors 262 215 = [] := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_block_266 : survivors 266 207 = [] := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_block_268 : survivors 268 203 = [] := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_block_272 : survivors 272 195 = [] := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_block_276 : survivors 276 187 = [] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem prime739 : prime 739 = true := by decide

theorem catalog_order_obstructions :
  175560 % 23 != 0 && (271*270*272 : Nat) % 13 != 0 &&
  (23*22*24 : Nat) % 17 != 0 && (495766656000 : Nat) % 17 != 0 &&
  (244823040 : Nat) % 17 != 0 := by decide

#print axioms no_block_262
#print axioms no_block_266
#print axioms no_block_268
#print axioms no_block_272
#print axioms no_block_276
#print axioms prime739
#print axioms catalog_order_obstructions
end PrimeAtomBlocks124
