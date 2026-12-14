import Std
set_option warningAsError true
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace SmallRanks48

def tri (p : Nat) := p*(p+1)/2

def F (p n : Nat) : Nat :=
  if p=0 then 0 else
    let q := (n-tri p)/p
    let t := (n-tri p)%p
    p*q*q+q*p*(p+1)+p*(p+1)*(2*p+1)/6+t*(2*q+2*p-t+2)

def cMin (p n : Nat) := (n-tri p)/p+1

def cMax (p n : Nat) := (n-tri p)/p+p+(if (n-tri p)%p=0 then 0 else 1)

def critical (r n p : Nat) : Bool :=
  p==r && ((r==4 && (n==12 || n==13)) || (r==5 && (n==17 || n==18 || n==19 || n==23 || n==24)))

-- Extra capacity e=r-p is placed on the first label, then greedy
-- allocation fills the prefix. For e<=4, canonical compression minimizes
-- square sum + e*firstLabel without increasing the maximum.
def greedyTest (r n p : Nat) : Bool :=
  let e := r-p
  let a := n-(p-1)
  let b := max 1 (a-e)
  decide (F r n ≤ n*b+p*(p-1)/2+1) &&
  (List.range (p-1)).all fun i =>
    let j := i+2
    let k := p-j
    (List.range (n-k-e-tri (j-1))).all fun x =>
      let a := x+1
      let m := n-k-a-e
      let b := max a (cMax (j-1) m+1)
      decide (F r n ≤ F (j-1) m+e*cMin (j-1) m+(a+k)*b+k*(k+1)/2+1)

def smallRankTest (r : Nat) : Bool :=
  (List.range (r*r)).all fun i =>
    let n := tri r+i
    (List.range r).all fun j =>
      let p := j+1
      critical r n p || greedyTest r n p

theorem rankThree : smallRankTest 3 = true := by decide
theorem rankFour : smallRankTest 4 = true := by decide
theorem rankFive : smallRankTest 5 = true := by decide

-- All positive size/label profiles with distinct increasing labels,
-- sizes<=labels, given total size and cost at most budget. The lower
-- bound for the next label b is n*b+k*(k-1)/2. Subtract the cost of the
-- chosen pair and recurse on one fewer part. Empty profile iff total=0.
def profiles : Nat → Nat → Nat → Nat → List (List (Nat × Nat))
  | 0,n,_,_ => if n=0 then [[]] else []
  | k+1,n,prev,budget =>
    if n<k+1 then [] else
      let maxB := (budget-k*(k+1)/2)/n
      (List.range (maxB-prev)).flatMap fun i =>
        let b := prev+i+1
        (List.range (min b (n-k))).flatMap fun j =>
          let a := j+1
          if a*b>budget then [] else
            (profiles k (n-a) b (budget-a*b)).map (fun xs => (a,b)::xs)

def loss (x : Nat × Nat) : Nat := x.1*(x.2-x.1)
def cost (xs : List (Nat × Nat)) : Nat := (xs.map (fun x => x.1*x.2)).sum

def incidenceNeed (xs : List (Nat × Nat)) : Nat :=
  let ds := xs.map loss
  2*ds.foldl max 0-ds.sum

def survivors (r n : Nat) : List (List (Nat × Nat)) :=
  let budget := F r n-2
  (profiles r n 0 budget).filter fun xs => decide (cost xs+incidenceNeed xs≤budget)

theorem four12 : survivors 4 12 = [] := by decide
theorem four13 : survivors 4 13 = [] := by decide
theorem five17 : survivors 5 17 = [] := by decide
theorem five18 : survivors 5 18 = [[(2,2),(3,3),(4,4),(4,5),(5,6)]] := by decide
theorem five19 : survivors 5 19 = [] := by decide
theorem five23 : survivors 5 23 = [] := by decide
theorem five24 : survivors 5 24 = [] := by decide

-- The unique surviving profile has budget for exactly one extra incidence;
-- the last minimum loss budget exceeds the total of all other minima by 1.
theorem uniqueProfile :
  let xs : List (Nat × Nat) := [(2,2),(3,3),(4,4),(4,5),(5,6)]
  cost xs=79 ∧ F 5 18=82 ∧ incidenceNeed xs=1 ∧ xs.map loss=[0,0,0,4,5] := by decide

-- Tail at n>=T_r+r^2 (q>=r, mu>=(3r+1)/2), r=3,4,5.
-- Cross-multiplied U_r <= mu^2-2mu, hence also U_r <= (mu-1)^2.
theorem tailVariance (r : Int) (hr : 3≤r ∧ r≤5) :
    r*(r+1)*(r+2) ≤ 3*(3*r+1)*(3*r-3) := by
  have h : r=3 ∨ r=4 ∨ r=5 := by omega
  rcases h with h|h|h <;> subst r <;> decide

theorem tailMonotone (mu m : Int) (hm : 2≤m) (hmu : m≤mu) :
    m*m-2*m≤mu*mu-2*mu := by
  have h := Int.mul_nonneg (a := mu-m) (b := mu+m-2) (by omega) (by omega)
  grind

theorem tailSmallSlack (p q d : Int) (hq : p≤q) (hd : 1≤d) :
    d ≤ d*(q-p+d+1) := by
  have h := Int.mul_nonneg (a := d) (b := q-p+d) (by omega) (by omega)
  grind

theorem tailLargeSlack (p d m : Int) (hp : 3≤p) (hd : p+1≤d) (hm : 3*p+1≤m) :
    p*(p+1) ≤ 2*d*(m-p-1) := by
  have h1 := Int.mul_nonneg (a := 2*d) (b := m-3*p-1) (by omega) (by omega)
  have h2 := Int.mul_nonneg (a := p) (b := d-p-1) (by omega) (by omega)
  have h3 := Int.mul_nonneg (a := p) (b := d) (by omega) (by omega)
  grind

#print axioms rankThree
#print axioms rankFour
#print axioms rankFive
#print axioms four12
#print axioms four13
#print axioms five17
#print axioms five18
#print axioms five19
#print axioms five23
#print axioms five24
#print axioms uniqueProfile
#print axioms tailVariance
#print axioms tailMonotone
#print axioms tailSmallSlack
#print axioms tailLargeSlack
end SmallRanks48
