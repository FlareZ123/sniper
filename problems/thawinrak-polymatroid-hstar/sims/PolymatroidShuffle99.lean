import Std

/-! Independent full homogeneous evaluation using the two-chain shuffle
coefficient formula. No intervals, truncation, or native_decide. The paper
proves the combinatorial coefficient bridge; this file checks the resulting
finite integer certificate, including all six binomial product polynomials
and the exact small-class subtraction. -/
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option exponentiation.threshold 20000
namespace PolymatroidShuffle99

def choose (n k : Nat) : Nat :=
  if k > n then 0 else
    (List.range (min k (n-k))).foldl (fun c i => c*(n-i)/(i+1)) 1

abbrev Triple := Int × Int × Int

def add3 (a b : Triple) : Triple := (a.1+b.1,a.2.1+b.2.1,a.2.2+b.2.2)
def sub3 (a b : Triple) : Triple := (a.1-b.1,a.2.1-b.2.1,a.2.2-b.2.2)
def scale3 (a : Int) (b : Triple) : Triple := (a*b.1,a*b.2.1,a*b.2.2)

def p : Int := -120341
def q : Int := 79524000
def d : Nat := 564

def monomial (e : Nat) (c : Int) : Triple :=
  let v := c*p^e*q^(d-e)
  (v, (e:Int)*v, (e:Int)*((e:Int)-1)*v)

-- A binomial product term z^k sum_i choose(562,i) choose(601,b+i) z^i.
-- The state holds the two exact binomials, p^e, and the homogeneous sums.
-- Ascending Horner multiplies previous partial sums by q at each step.
def term (k b w : Nat) : Triple :=
  let m := min 562 (601-b)
  let start : Nat × Nat × Int × Triple := (1,choose 601 b,p^k,(0,0,0))
  let endState := (List.range (m+1)).foldl (fun (state : Nat × Nat × Int × Triple) i =>
    let (u,v,power,acc) := state
    let c := (w*u*v : Nat)
    let e : Int := (k+i : Nat)
    let h := (c:Int)*power
    let updated := add3 (scale3 q acc) (h,e*h,e*(e-1)*h)
    (u*(562-i)/(i+1),v*(601-b-i)/(b+i+1),p*power,updated)) start
  scale3 (q^(d-k-m)) endState.2.2.2

-- The correction for a=3 is C_1=6, C_2=4N-15, C_3=choose(N-4,2).
def correction : Triple :=
  add3 (monomial (d-1) 6)
    (add3 (monomial (d-2) (4*1165-15)) (monomial (d-3) (choose 1161 2)))

def value : Triple :=
  sub3 ([(2,39,1),(2,40,2),(1,38,2),(2,41,1),(1,39,1),(0,37,1)].foldl
    (fun s (k,b,w) => add3 s (term k b w)) (0,0,0)) correction

-- Homogeneous evaluation of R,zR',z²R''; p² times the author's determinant.
theorem exact_negative : let (A,B,C) := value; A>0 ∧ C>0 ∧ B*B<A*C := by decide

-- Independently reproduce the original high-bit values of the unweighted
-- homogeneous derivative evaluations (B/p and C/p²).
theorem high_bits : let (A,B,C) := value;
    A / 2^14920 = 1240764685398 ∧ (B/p) / 2^14920 = 2476049 ∧
      (C/(p*p)) / 2^14920 = 92488300 := by decide

#print axioms exact_negative
#print axioms high_bits
end PolymatroidShuffle99
