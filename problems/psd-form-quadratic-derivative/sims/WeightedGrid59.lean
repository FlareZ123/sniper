import Std

namespace WeightedGrid59

-- The coefficient identity for a pair of real scaled directions is a
-- polynomial identity; this rational kernel version checks it universally.
theorem pair_identity (a b x y : Rat) :
    ((a*x+b*y)^6+(a*x-b*y)^6)/2 =
      a^6*x^6+b^6*y^6+15*(a^4*b^2*x^4*y^2+a^2*b^4*x^2*y^4) := by
  grind

-- Denominator-free cancellation in the additive reserve formula.
theorem reserve_cancel (l r n total : Rat) (h : l*l*(r+n)=1) :
    l*l*r-(total-n*l*l) = 1-total := by
  grind

-- Finite dimension count of the degree <= 2 interaction space.
def interactionRank (ks : List Nat) : Nat :=
  1 + ks.sum + ((ks.mapIdx fun i k => k * (ks.drop (i+1)).sum).sum)

def checkRank (ks : List Nat) : Bool :=
  2 * interactionRank ks + (ks.map fun k => k*k).sum ==
    2 + 2*ks.sum + ks.sum^2

-- The induction step of the interaction-rank identity.
theorem squares_pair_bound (a b s q : Nat)
    (h : 2*a+q=2+2*s+s*s) :
    2*(a+b+b*s)+(q+b*b)=2+2*(s+b)+(s+b)*(s+b) := by
  simp only [Nat.add_mul, Nat.mul_add] 
  rw [Nat.mul_comm s b]
  omega

-- The needed scalar rank bound: sum k_i^2 >= sum k_i.
theorem rank_bound_six (h s q : Nat) (hs : s<=5) (hq : s<=q)
    (he : 2*h+q=2+2*s+s*s) : h<=16 := by
  have hs2 : s*s<=25 := Nat.mul_le_mul hs hs
  omega

def mass (ws : List (Nat × Nat)) (mask : Nat) : Nat :=
  (ws.filter fun p => p.1 &&& mask == mask).foldl (fun s p => s+p.2) 0

def valid (ms : List Nat) (den num : Nat) (ws : List (Nat × Nat)) : Bool :=
  mass ws 0 == den &&
  ws.all (fun p => p.1 < 2 ^ ms.length) &&
  (List.range ms.length).all (fun i =>
    mass ws (2^i) * ms[i]! == den &&
    (List.range i).all (fun j => mass ws (2^i + 2^j) * ms[i]! * ms[j]! == den)) &&
  mass ws (2^ms.length - 1) == num

theorem c22222 : valid [2,2,2,2,2] 12 2
    [(24,1),(20,1),(12,1),(18,1),(10,1),(6,1),(17,1),(9,1),(5,1),(3,1),(31,2)] = true := by decide

theorem c2223 : valid [2,2,2,3] 36 5
    [(8,4),(4,4),(12,1),(2,4),(10,1),(6,4),(1,4),(9,1),(5,4),(3,4),(15,5)] = true := by decide

theorem c224 : valid [2,2,4] 8 1
    [(0,1),(4,1),(2,2),(1,2),(3,1),(7,1)] = true := by decide

theorem c222 : valid [2,2,2] 4 1
    [(4,1),(2,1),(1,1),(7,1)] = true := by decide

theorem rank225 : interactionRank [1,1,4] = 16 := by decide

theorem budget_one_binary : 2*6<=16 ∧ 2*36<=16*5 ∧ 2*8<=16 := by decide

#print axioms pair_identity
#print axioms reserve_cancel
#print axioms squares_pair_bound
#print axioms rank_bound_six
#print axioms c22222
#print axioms c2223
#print axioms c224
#print axioms c222
#print axioms rank225
#print axioms budget_one_binary
end WeightedGrid59
