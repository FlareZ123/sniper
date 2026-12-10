import Std

namespace ExtremalFiber64

theorem pure_block_count (p n ext pairs blocks : Nat)
    (hp : 5 <= p) (hn : n=3*p-4) (he : ext+n=8*p-2)
    (hpair : 2*pairs+3=ext) (hb : blocks=n-p+pairs+1) : 4*p-3 < blocks := by omega

theorem no_two_same_saturations (p : Nat) (hp : 2 <= p) : p <= 2*(p-1) := by omega

theorem tail_disjoint (p k i a b : Nat) (hk : k < p)
    (hi : i <= k) (ha : p <= a+i) (hb : p <= b+(k-i)) : p <= a+b := by omega

def geom7 (r n : Nat) : Nat := ((List.range n).map (fun i => r^i % 7)).foldl (· + ·) 0 % 7

def tail7 (a b n : Nat) : Nat :=
  if a=0 then 0 else geom7 (((6*(b+1))*(a^5))%7) n

def sig7 (a b : Fin 7) : List Nat :=
  (List.range 4).map (fun i =>
    ((if (a.val+b.val+1)%7=0 then 0 else 1)+14-tail7 a.val b.val i-tail7 b.val a.val (3-i))%7)

def label7 (i : Nat) : Fin 7 × Fin 7 := (⟨i/7%7, Nat.mod_lt _ (by decide)⟩, ⟨i%7, Nat.mod_lt _ (by decide)⟩)

def checkPair7 (i j : Nat) : Bool :=
  let (a,b) := label7 i
  let (c,d) := label7 j
  sig7 a b != sig7 c d || i == j ||
    (a.val != 0 && b.val != 0 && (a.val+b.val+1)%7 == 0 &&
     c.val != 0 && d.val != 0 && (c.val+d.val+1)%7 == 0)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem collision7 : (List.range 49).all (fun i => (List.range 49).all (checkPair7 i)) = true := by decide

#print axioms pure_block_count
#print axioms no_two_same_saturations
#print axioms tail_disjoint
#print axioms collision7

end ExtremalFiber64
