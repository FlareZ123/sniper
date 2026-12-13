import Std

set_option maxRecDepth 8192
set_option maxHeartbeats 3000000

namespace AllTie91

def strip (p : Nat) : Nat → Nat → Nat × Nat
  | 0, n => (0,n)
  | fuel+1, n =>
    if n > 0 && n % p == 0 then
      let z := strip p fuel (n/p)
      (z.1+1,z.2)
    else (0,n)

def ap (p c n : Nat) : Nat × Nat :=
  (List.range n).foldl (fun (v,u) i =>
    let t := strip p 12 (4*i+c)
    (v+t.1,(u*t.2)%p)) (0,1)

def rc (p N c v u : Nat) : Bool :=
  let a := ap p c N
  let b := ap p 4 N
  a.1 == b.1+v && a.2 == (u*b.2)%p

def pair (p c1 c3 n m a b c d x y : Nat) : Bool :=
  rc p n c1 0 a && rc p (3*n) c3 0 b &&
  rc p m c1 0 c && rc p (3*m) c3 0 d &&
  (x*a^(2*m))%p == (c^(2*n))%p &&
  (y*b^(2*m))%p == (d^(2*n))%p &&
  x%p != 0 && y%p != 0 && x%p != y%p

theorem exceptional_pairs :
  pair 11 3 1 1 2 9 10 1 6 9 3 = true ∧
  pair 19 3 1 1 3 15 16 15 12 17 7 = true ∧
  pair 23 3 1 1 2 18 10 10 2 2 13 = true ∧
  pair 43 1 3 1 3 11 9 28 33 24 25 = true ∧
  pair 71 3 1 1 2 54 4 65 56 27 30 = true ∧
  pair 7 1 3 5 7 6 4 6 4 1 2 = true := by decide

theorem exceptional_nontrivial :
  (9%11 != 1 && 3%11 != 1 && 17%19 != 1 && 7%19 != 1 &&
  2%23 != 1 && 13%23 != 1 && 24%43 != 1 && 25%43 != 1 &&
  27%71 != 1 && 30%71 != 1) = true := by decide

theorem seven_single :
  rc 7 1 1 0 2 = true ∧ rc 7 3 1 0 4 = true ∧
  rc 7 3 3 1 2 = true ∧ rc 7 9 3 1 4 = true ∧
  (2*2^6)%7 = 4^2%7 := by decide

theorem three_last : rc 3 30 3 0 1 = true ∧ rc 3 50 1 3 1 = true := by decide

theorem generic_ratios :
  (5*308-2*437 = 2*3*3*37) ∧
  (5*308+2*437 = 2*17*71) ∧
  (437-308 = 3*43) ∧ (437+308 = 5*149) := by decide

def good (u v e : Nat) : Bool :=
  (u+3*v+e)%9 != 0 && (u+3*v+9-e%9)%9 != 0

theorem ternary_affine_rotation : ∀ u e : Fin 9, ∀ v : Fin 3,
    u.val%3 ≠ 0 → e.val%3 ≠ 0 →
    ((good u.val v.val e.val).toNat + (good (4*u.val) v.val e.val).toNat +
      (good (7*u.val) v.val e.val).toNat = 2) := by decide

#print axioms exceptional_pairs
#print axioms exceptional_nontrivial
#print axioms seven_single
#print axioms three_last
#print axioms generic_ratios
#print axioms ternary_affine_rotation
end AllTie91
