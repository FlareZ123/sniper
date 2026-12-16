import Std

namespace SidonCoding101

-- Integer analogues of the ordered-edge collision and AP identities.
-- The manuscript proves the same cancellation in arbitrary abelian groups.
theorem diff_collision (a b c d : Int) (h : a-b=c-d) : a+d=c+b := by omega
theorem ap_pair_sum (a b c : Int) (h : a-b=b-c) : a+c=2*b := by omega
theorem two_centres_three_torsion (a b c : Int)
    (h1 : b+c=2*a) (h2 : a+c=2*b) : 3*(a-b)=0 := by omega

theorem repetition_pairs (m : Nat) (hm : 2≤m) : 2*(m-1)≤m*(m-1) := by
  exact Nat.mul_le_mul_right (m-1) hm

theorem difference_bound (H H2 total repeats nonTwo orderTwo distinct : Nat)
    (h1 : total=distinct+repeats) (h2 : repeats≤nonTwo+orderTwo)
    (h3 : orderTwo+1≤H2) (h4 : distinct+1≤H) : total+2≤H+H2+nonTwo := by omega

-- Construct a balanced integer representative of every even binary support.
def ones : List Bool → Nat
  | [] => 0
  | x::xs => (if x then 1 else 0)+ones xs

def liftSupport : Nat → List Bool → List Int
  | _,[] => []
  | n,x::xs => if x then (if n=0 then -1 else 1)::liftSupport (n-1) xs
              else 0::liftSupport n xs

theorem lift_sum (n : Nat) (xs : List Bool) :
    (liftSupport n xs).sum=2*((min n (ones xs) : Nat) : Int)-(ones xs:Int) := by
  induction xs generalizing n with
  | nil => simp [liftSupport,ones]
  | cons x xs ih =>
    cases x
    · simp [liftSupport,ones,ih]
    · by_cases hn : n=0
      · subst n; simp [liftSupport,ones,ih]; omega
      · simp only [liftSupport,ones,ite_true,ite_false,hn,List.sum_cons]
        rw [ih]
        have hmin : min n (1+ones xs)=1+min (n-1) (ones xs) := by omega
        rw [hmin]
        omega

theorem lift_parity (n : Nat) (xs : List Bool) :
    (liftSupport n xs).map (fun x => x%2) = xs.map (fun x => if x then (1:Int) else 0) := by
  induction xs generalizing n with
  | nil => rfl
  | cons x xs ih =>
    cases x
    · simp [liftSupport,ih]
    · by_cases hn : n=0 <;> simp [liftSupport,hn,ih]

theorem lift_ternary (n : Nat) (xs : List Bool) :
    ∀ a ∈ liftSupport n xs, -1≤a ∧ a≤1 := by
  induction xs generalizing n with
  | nil => simp [liftSupport]
  | cons x xs ih =>
    intro a ha
    cases x
    · have hm : a=0 ∨ a∈liftSupport n xs := by simpa [liftSupport] using ha
      rcases hm with he|he
      · omega
      · exact ih n a he
    · by_cases hn : n=0
      · have hm : a=(-1) ∨ a∈liftSupport (n-1) xs := by simpa [liftSupport,hn] using ha
        rcases hm with he|he
        · omega
        · exact ih (n-1) a he
      · have hm : a=1 ∨ a∈liftSupport (n-1) xs := by simpa [liftSupport,hn] using ha
        rcases hm with he|he
        · omega
        · exact ih (n-1) a he

theorem balanced_even (xs : List Bool) (he : ones xs%2=0) :
    (liftSupport (ones xs/2) xs).sum=0 := by
  rw [lift_sum]
  omega

-- Griesmer residual-code arithmetic. A minimum word u of weight d is
-- removed. For v not in its span, v and v+u both have weight >=d;
-- their weights inside u's support are complementary.
theorem residual_distance (d i o : Nat) (hi : i≤d)
    (h1 : d≤i+o) (h2 : d≤(d-i)+o) : (d+1)/2≤o := by omega

def griesmer : Nat → Nat → Nat
  | 0,_ => 0
  | k+1,d => d+griesmer k ((d+1)/2)

theorem griesmer_step (n k d : Nat) (hd : d≤n)
    (h : griesmer k ((d+1)/2)≤n-d) : griesmer (k+1) d≤n := by
  rw [griesmer]
  omega

theorem binary_subspace_budget (q j : Nat) (_hq : 2≤q) :
    (min q (2*j+1))/2≤j := by omega

#print axioms diff_collision
#print axioms ap_pair_sum
#print axioms two_centres_three_torsion
#print axioms repetition_pairs
#print axioms difference_bound
#print axioms lift_sum
#print axioms lift_parity
#print axioms lift_ternary
#print axioms balanced_even
#print axioms residual_distance
#print axioms griesmer_step
#print axioms binary_subspace_budget
end SidonCoding101
