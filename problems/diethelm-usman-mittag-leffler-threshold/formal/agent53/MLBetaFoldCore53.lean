import Std

/-! Independent exact integer checker for the beta fold of E_(7/5,beta).
The gamma interval endpoints are supplied by the directed MPFR companion.
All polynomial signs and dyadic Bernstein subdivision checks use only
integer kernel arithmetic. The analytic tail and gamma/real-function
bridges are stated and proved in the accompanying manuscript. -/
namespace MLBeta53
set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev Z := Int
abbrev Coeffs := List (Z × Z)

def fact (n : Nat) : Nat := (List.range n).foldl (fun a j => a*(j+1)) 1

def choose (n k : Nat) : Nat :=
  if k > n then 0 else fact n / (fact k * fact (n-k))

def truncPoly (C : Coeffs) (der : Nat) (upper : Bool) : List Z :=
  (List.range ((if upper then 65 else 66)-der)).map fun i =>
    let k := i+der
    let bounds := C[k]!
    let z := if k%2=0 then (if upper then bounds.2 else bounds.1)
             else -(if upper then bounds.1 else bounds.2)
    z * (fact k / fact (k-der) : Nat)

def evalNumerator (P : List Z) (p q : Nat) : Z :=
  let D := P.length-1
  (List.range P.length).foldl (fun s i => s + P[i]! * (p^i * q^(D-i) : Nat)) 0

-- A dyadic leaf (m,d) covers the interval [l+(r-l)m/2^d,
-- l+(r-l)(m+1)/2^d].  Bernstein coefficients are multiplied by
-- the positive common factor (2^d)^D * D!, so signs are unchanged.
-- Independent Horner conversion: a degree-n Bernstein vector scaled
-- by n! is elevated after multiplying by (L+(R-L)y). Adding a constant
-- c*den^n uses the same n! scale. This avoids repeated power transforms.
def bernstein (P : List Z) (l r m d : Nat) : List Z :=
  let den : Nat := 2^d
  let L : Z := l*den+(r-l)*m
  let R : Z := L+(r-l : Nat)
  match P.reverse with
  | [] => []
  | c :: cs =>
    let (B, _, _) := cs.foldl (fun (B, fac, dp) c =>
      let n := B.length
      let fac' : Nat := fac*n
      let dp' : Nat := dp*den
      let pairs := (B++[0]).zip (0::B)
      let B' := (List.range (n+1)).zipWith (fun i (bl,br) =>
        (n-i : Nat)*L*bl + (i : Z)*R*br + c*(fac'*dp' : Nat)) pairs
      (B',fac',dp')) ([c],(1:Nat),(1:Nat))
    B

def leafPositive (P : List Z) (l r m d : Nat) : Bool :=
  (bernstein P l r m d).all (fun x => x>0)

-- A full binary tree provides a coverage certificate independently of
-- the arithmetic signs at its leaves. The root is (m,d)=(0,0).
inductive Partition where
  | leaf
  | branch : Partition → Partition → Partition

def EveryLeaf (p : Partition) (pred : Nat → Nat → Prop) (m d : Nat) : Prop :=
  match p with
  | .leaf => pred m d
  | .branch L R => EveryLeaf L pred (2*m) (d+1) ∧ EveryLeaf R pred (2*m+1) (d+1)

-- Cross-multiplied rational membership; covers all nonnegative
-- rational coordinates with nonzero denominator (and no division).
def Covers (p : Partition) (pred : Nat → Nat → Prop) (m d x y : Nat) : Prop :=
  match p with
  | .leaf => pred m d ∧ m*y ≤ x*2^d ∧ x*2^d ≤ (m+1)*y
  | .branch L R => Covers L pred (2*m) (d+1) x y ∨ Covers R pred (2*m+1) (d+1) x y

theorem coverage (p : Partition) (pred : Nat → Nat → Prop) (m d x y : Nat)
    (h : EveryLeaf p pred m d) (hlo : m*y ≤ x*2^d) (hhi : x*2^d ≤ (m+1)*y) :
    Covers p pred m d x y := by
  induction p generalizing m d with
  | leaf => exact ⟨h,hlo,hhi⟩
  | branch L R ihL ihR =>
    have hL : EveryLeaf L pred (2*m) (d+1) := h.1
    have hR : EveryLeaf R pred (2*m+1) (d+1) := h.2
    have he : x*2^(d+1) = 2*(x*2^d) := by simp [Nat.pow_succ, Nat.mul_comm, Nat.mul_left_comm]
    have ha : (2*m)*y = 2*(m*y) := by simp [Nat.mul_assoc]
    have hb : (2*m+1)*y = 2*(m*y)+y := by simp [Nat.add_mul, Nat.mul_assoc]
    have hc : (2*m+1+1)*y = 2*((m+1)*y) := by
      rw [show 2*m+1+1=2*(m+1) by omega, Nat.mul_assoc]
    by_cases hmid : x*2^(d+1) ≤ (2*m+1)*y
    · apply Or.inl
      apply ihL (2*m) (d+1) hL
      · omega
      · exact hmid
    · apply Or.inr
      apply ihR (2*m+1) (d+1) hR
      · omega
      · omega

-- Scalar rational comparisons in the analytic tail proof.
theorem tail_comparisons :
  (2/3:Rat)^7 < (7/12:Rat)^5 ∧ 18^5 < (8:Nat)^7 ∧ (8:Nat)^7 < 20^5 ∧
  (5:Rat) < ((10-16*(7/12:Rat)^2)/2)^2 ∧ 0 < 10-16*(7/12:Rat)^2 ∧
  (2:Rat)^2 < 5 ∧ (5:Rat) < (7/3:Rat)^2 ∧
  3/5 < 1-(44/49:Rat)^2/2+(44/49:Rat)^4/24-(44/49:Rat)^6/720 ∧
  (100:Rat) < (List.range 9).foldl (fun s k => s+(24/5:Rat)^k/(fact k : Nat)) 0 ∧
  (3325/28512:Rat)=(19/36:Rat)*(7/22:Rat)*(25/36:Rat) ∧
  (8:Nat)^4 < 6^5 ∧ ((10/7:Rat)*6+1/2)/(100*(3325/28512:Rat))<1 ∧
  (20:Rat)*(65/63:Rat)<(7/5:Rat)*64+8/5 := by decide +kernel

end MLBeta53
#print axioms MLBeta53.tail_comparisons
#print axioms MLBeta53.coverage
