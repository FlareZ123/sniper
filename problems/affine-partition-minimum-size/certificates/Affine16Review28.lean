import Std

namespace Affine16Review28

def reduceAt (n j : Nat) : Nat :=
  if ((n >>> j) &&& 1) == 1 then n ^^^ (19 <<< (j-4)) else n

def mul (a b : Nat) : Nat :=
  let n := (a*(b%2)) ^^^ ((a*2)*((b/2)%2)) ^^^ ((a*4)*((b/4)%2)) ^^^ ((a*8)*((b/8)%2))
  reduceAt (reduceAt (reduceAt n 6) 5) 4

def tr (a : Nat) : Nat :=
  let b := mul a a
  let c := mul b b
  let d := mul c c
  a ^^^ b ^^^ c ^^^ d

def b1 (a b : Nat) := a ^^^ b ^^^ (5*(a%2)) ^^^ (2*(b%2))
def b2 (a b : Nat) := a ^^^ (2*(a%2)) ^^^ (5*(b%2))
def points (t : Nat) : List (Nat × Nat) :=
  (List.range 8).flatMap fun a => (List.range 8).map fun b =>
    (a ^^^ mul t (a ^^^ b1 a b), b ^^^ mul t (b ^^^ b2 a b))

def rowTable : List (Nat × Nat × List Nat) :=
  [(2,14,[0,5,11,14]),(3,15,[0,5,11,14]),
   (4,4,[0,7,11,12]),(5,5,[0,7,11,12]),
   (6,6,[0,3,4,7]),(7,7,[0,3,4,7]),
   (8,8,[0,7,10,13]),(9,9,[0,7,10,13]),
   (10,13,[0,1,14,15]),(11,12,[0,1,14,15]),
   (12,11,[0,1,14,15]),(13,10,[0,1,14,15]),
   (14,2,[0,5,11,14]),(15,3,[0,5,11,14])]

def verifySlice (r : Nat × Nat × List Nat) : Bool :=
  let (t,m,cs) := r
  let p := points t
  p.all (fun (x,y) => x < 16 && y < 16 && cs.contains (y ^^^ mul m x)) &&
  (List.range 16).all (fun x => cs.all (fun c => p.contains (x,mul m x ^^^ c)))

-- Certificate directly computes the field representation and inverse existence.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem inverses : (List.range 15).all (fun x => (List.range 16).any (fun y => mul (x+1) y == 1)) = true := by decide

theorem trace_class : (List.range 16).all (fun x => (tr x == 0) == (x < 8)) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem endpointOne : ((points 0).all (fun p => (points 1).contains p)) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem sliceMembership : rowTable.all verifySlice = true := by decide

def distinct : List (Nat × Nat) → Bool
  | [] => true
  | p :: ps => !(ps.contains p) && distinct ps

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem sliceDistinct : (List.range 16).all (fun t => distinct (points t)) = true := by decide

-- A full row paired with a strict light row at equality must have a count >= 2q.
theorem countJump (k n r : Nat) (hk : k > 0) (hr : r ≤ k)
    (hn : n > 3*k) (hdiv : n % (2*k) = r) : n ≥ 4*k := by
  by_cases h : n ≥ 4*k
  · exact h
  · have hn' : 2*k ≤ n := by omega
    have hdiv' : n % (2*k) = n - 2*k := by
      rw [Nat.mod_eq_sub_mod hn']
      apply Nat.mod_eq_of_lt
      omega
    omega

-- A3 strict tail gap, and the explicit volume identity.
theorem counts : 232*16^3+384*16^2 = (16:Nat)^5 ∧ 232+384=616 ∧ 16^2+15*25=631 := by decide

#print axioms inverses
#print axioms trace_class
#print axioms endpointOne
#print axioms sliceMembership
#print axioms sliceDistinct
#print axioms countJump
#print axioms counts
end Affine16Review28
