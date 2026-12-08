import Std

namespace GreedyVariance73

-- All weights may be cleared to a common denominator. The identity
-- is valid for arbitrary integer deviations and means, including negatives.
theorem variance_aux (xs : List Int) (m : Int) :
    (xs.map (fun d => d * (d-m))).sum =
      (xs.map (fun d => (d-m)*(d-m))).sum +
        m * (xs.map (fun d => d-m)).sum := by
  induction xs with
  | nil => simp
  | cons d xs ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    have h : d * (d-m) = (d-m)*(d-m) + m*(d-m) := by
      rw [← Int.add_mul]
      have h' : d-m+m=d := by omega
      rw [h']
    rw [h, Int.mul_add]
    omega

theorem variance_centered (xs : List Int) (m : Int)
    (h : (xs.map (fun d => d-m)).sum = 0) :
    (xs.map (fun d => d*(d-m))).sum =
      (xs.map (fun d => (d-m)*(d-m))).sum := by
  rw [variance_aux, h]
  simp

-- For every other edge, linearity means its intersection size is 0 or 1.
def incidentMass (xs : List (Nat × Int)) : Int :=
  (xs.map (fun p => (p.1 : Int) * p.2)).sum

def removedMass (xs : List (Nat × Int)) : Int :=
  (xs.map (fun p => if p.1=0 then 0 else p.2)).sum

theorem other_edge_loss (xs : List (Nat × Int))
    (h : ∀ p ∈ xs, p.1 <= 1) : incidentMass xs = removedMass xs := by
  induction xs with
  | nil => rfl
  | cons p xs ih =>
    have hp := h p (by simp)
    have hx : ∀ q ∈ xs, q.1 <= 1 := by
      intro q hq; exact h q (by simp [hq])
    have ih' := ih hx
    unfold incidentMass removedMass at *
    simp only [List.map_cons, List.sum_cons, ih']
    rcases p with ⟨j,w⟩
    simp only at hp ⊢
    have hj : j=0 ∨ j=1 := by omega
    rcases hj with rfl | rfl <;> simp

theorem selected_edge_loss (k : Nat) (w : Int) (xs : List (Nat × Int))
    (hk : k>0) (h : ∀ p ∈ xs, p.1 <= 1) :
    incidentMass ((k,w)::xs) = removedMass ((k,w)::xs) + ((k:Int)-1)*w := by
  have hz : k ≠ 0 := by omega
  have h' := other_edge_loss xs h
  unfold incidentMass removedMass at *
  simp only [List.map_cons, List.sum_cons, h', ite_eq_right hz]
  rw [Int.sub_mul, Int.one_mul]
  omega

-- Exact falling-factorial baseline recurrence, with denominators cleared.
def falling (a : Int) : Nat → Int
  | 0 => 1
  | k+1 => a * falling (a-1) k

theorem falling_shift (a : Int) (k : Nat) :
    (a-(k:Int))*falling a k = a*falling (a-1) k := by
  induction k generalizing a with
  | zero => simp [falling]
  | succ k ih =>
    simp only [falling, Int.natCast_succ]
    have hc : a-((k:Int)+1) = a-1-(k:Int) := by omega
    rw [hc]
    calc
      (a - 1 - (k:Int)) * (a * falling (a - 1) k) =
          a * ((a-1-(k:Int))*falling (a-1) k) := by ac_rfl
      _ = a * ((a-1)*falling (a-1-1) k) := by rw [ih]

-- If Z starts at a and increments by xs, sum the pre-increment Z's.
def prefixSumFrom (a : Int) : List Int → Int
  | [] => 0
  | x::xs => a + prefixSumFrom (a+x) xs

def suffixWeighted (r : Nat) : List Int → Int
  | [] => 0
  | x::xs => ((r+xs.length : Nat) : Int)*x + suffixWeighted r xs

theorem stopped_telescope (a : Int) (r : Nat) (xs : List Int) :
    prefixSumFrom a xs + (r:Int)*(a+xs.sum) =
       ((r+xs.length : Nat) : Int)*a + suffixWeighted r xs := by
  induction xs generalizing a with
  | nil => simp [prefixSumFrom,suffixWeighted]
  | cons x xs ih =>
    simp only [prefixSumFrom,suffixWeighted,List.sum_cons,List.length_cons]
    have he : a+(x+xs.sum) = a+x+xs.sum := by omega
    rw [he]
    have hh := ih (a+x)
    simp only [Int.natCast_add,Int.natCast_succ] at hh ⊢
    rw [show (r:Int)+((xs.length:Int)+1) = (r:Int)+(xs.length:Int)+1 by omega]
    rw [Int.add_mul,Int.one_mul]
    simp only [Int.mul_add,Int.add_mul,Int.one_mul] at hh ⊢
    omega

-- The exact second difference in normalized greedy products, written
-- as an algebra identity over cleared units.
theorem second_difference (a b : Int) :
    (1+a)*(1+a+b)-2*(1+a)+1 = a*a+(1+a)*b := by
  simp only [Int.mul_add,Int.add_mul,Int.one_mul,Int.mul_one]
  omega

#print axioms variance_centered
#print axioms other_edge_loss
#print axioms selected_edge_loss
#print axioms falling_shift
#print axioms stopped_telescope
#print axioms second_difference
end GreedyVariance73
