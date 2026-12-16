import Std

namespace ThirdDegree101
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- The cubic norm/direction collapse: w^2+w+1=0.
theorem diagonal_root {R : Type} [Lean.Grind.CommRing R]
    (w x : R) (h : w^2+w+1=0) :
    (1-w)^2+4*x*w=w*(4*x-3) := by grind
#print axioms diagonal_root

theorem norm_off_one {R : Type} [Lean.Grind.CommRing R]
    (w x : R) (h : w^2+w+1=0) :
    ((w-1)*(-x)+w-1)^2+4*x*(1+w)^2 =
      -w*(3*x-1)*(x-3) := by grind
#print axioms norm_off_one

theorem norm_off_two {R : Type} [Lean.Grind.CommRing R]
    (w x : R) (h : w^2+w+1=0) :
    ((w^2-w)*(-x)+w^3-1)^2+4*x*w*(1+w^2)^2 =
      x*(4-3*x) := by grind
#print axioms norm_off_two

theorem direction_off_one {R : Type} [Lean.Grind.CommRing R]
    (x : R) : -3*(x-1)^2+4*x = -(3*x-1)*(x-3) := by grind
#print axioms direction_off_one

theorem direction_off_two {R : Type} [Lean.Grind.CommRing R]
    (x : R) : -3*(x+1)^2+16*x = -(3*x-1)*(x-3) := by grind
#print axioms direction_off_two

theorem direction_equal {R : Type} [Lean.Grind.CommRing R]
    (x : R) : -3*x^2+4*x=x*(4-3*x) := by grind
#print axioms direction_equal

theorem cutoff (q : Nat) (hq : 841<=q) : 104<q ∧ 625*q < (q-104)^2 := by
  constructor
  · omega
  · have h1 : 737<=q-104 := by omega
    have h2 := Nat.mul_le_mul_left (q-104) h1
    simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
    omega
#print axioms cutoff

structure Spec where
  p : Nat
  h : Nat
  low : List Nat
  deriving Repr

def size (s : Spec) : Nat := s.p ^ s.h
def digit (s : Spec) (a i : Nat) : Nat := a / s.p^i % s.p
def add (s : Spec) (a b : Nat) : Nat :=
  if s.h == 1 then (a+b)%s.p else
  (List.range s.h).foldl (fun z i => z + ((digit s a i + digit s b i)%s.p)*s.p^i) 0
def neg (s : Spec) (a : Nat) : Nat :=
  if s.h == 1 then (s.p-a%s.p)%s.p else
  (List.range s.h).foldl (fun z i => z + ((s.p-digit s a i)%s.p)*s.p^i) 0
def sub (s : Spec) (a b : Nat) : Nat := add s a (neg s b)
def scale (s : Spec) (a k : Nat) : Nat :=
  (List.range s.h).foldl (fun z i => z + ((digit s a i*k)%s.p)*s.p^i) 0
def mulX (s : Spec) (a : Nat) : Nat :=
  let t := digit s a (s.h-1)
  let correction := (List.range s.h).foldl
    (fun z i => z+((s.p - (t * s.low[i]?.getD 0)%s.p)%s.p)*s.p^i) 0
  add s ((a*s.p)%size s) correction
def mul (s : Spec) (a b : Nat) : Nat :=
  if s.h == 1 then a*b%s.p else
  (List.range s.h).reverse.foldl (fun z i => add s (mulX s z) (scale s a (digit s b i))) 0
def powLoop (s : Spec) : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, y => y
  | k+1, a, n, y => if n == 0 then y else
      powLoop s k (mul s a a) (n/2) (if n%2==1 then mul s a y else y)
def fpow (s : Spec) (a n : Nat) : Nat := powLoop s 20 a n 1

def primeTest (p : Nat) : Bool := p>1 && (List.range 30).all (fun k => k<2 || k*k>p || p%k != 0)
def fieldTest (s : Spec) : Bool := s.p<841 && primeTest s.p &&
  (s.h==1 || (s.h>=2 && s.low.length==s.h && (List.range (s.h/2)).all (fun k =>
    let j := k+1
    (List.range (s.p^j)).all (fun code =>
      let t : Spec := ⟨s.p,j,(List.range j).map (fun i => digit s code i)⟩
      let x := if j==1 then (s.p - code)%s.p else s.p
      (List.range s.h).reverse.foldl (fun z i => add t (mul t z x) (s.low[i]?.getD 0)) 1 != 0))))

def check (s : Spec) (x : Nat) : Bool :=
  fieldTest s && x>0 && x<size s && x != 1 &&
  (size s%3 != 1 || fpow s x 3 != neg s 1) &&
  [x,sub s (scale s x 4) (3%s.p),sub s (4%s.p) (scale s x 3),
    neg s (mul s (sub s (scale s x 3) 1) (sub s x (3%s.p)))].all
    (fun y => y != 0 && fpow s y ((size s-1)/2)==1)

def primeSpec (p : Nat) : Spec := ⟨p,1,[]⟩

def rows : List (Spec × Nat) := [
  (primeSpec 29,28), (primeSpec 41,2), (primeSpec 43,25), (⟨7,2,[1,0]⟩,2), (primeSpec 53,24),
  (primeSpec 59,27), (primeSpec 61,20), (primeSpec 71,10), (primeSpec 73,18), (primeSpec 79,19),
  (primeSpec 83,49), (primeSpec 89,2), (primeSpec 97,31), (primeSpec 101,43), (primeSpec 103,8),
  (primeSpec 107,10), (primeSpec 109,25), (primeSpec 113,4), (⟨11,2,[1,0]⟩,2), (⟨5,3,[1,1,0]⟩,7),
  (primeSpec 127,19), (primeSpec 131,20), (primeSpec 137,16), (primeSpec 139,46), (primeSpec 149,7),
  (primeSpec 151,10), (primeSpec 157,30), (primeSpec 163,16), (primeSpec 167,7), (⟨13,2,[2,0]⟩,2),
  (primeSpec 173,6), (primeSpec 179,4), (primeSpec 181,42), (primeSpec 191,5), (primeSpec 193,18),
  (primeSpec 197,9), (primeSpec 199,49), (primeSpec 211,14), (primeSpec 223,43), (primeSpec 227,7),
  (primeSpec 229,16), (primeSpec 233,31), (primeSpec 239,9), (primeSpec 241,2), (primeSpec 251,4),
  (primeSpec 257,4), (primeSpec 263,23), (primeSpec 269,6), (primeSpec 271,10), (primeSpec 277,30),
  (primeSpec 281,2), (primeSpec 283,7), (⟨17,2,[3,0]⟩,2), (primeSpec 293,10), (primeSpec 307,26),
  (primeSpec 311,21), (primeSpec 313,4), (primeSpec 317,16), (primeSpec 331,5), (primeSpec 337,64),
  (⟨7,3,[2,0,0]⟩,12), (primeSpec 347,34), (primeSpec 349,66), (primeSpec 353,11), (primeSpec 359,47),
  (⟨19,2,[1,0]⟩,2), (primeSpec 367,7), (primeSpec 373,21), (primeSpec 379,21), (primeSpec 383,8),
  (primeSpec 389,5), (primeSpec 397,36), (primeSpec 401,2), (primeSpec 409,2), (primeSpec 419,4),
  (primeSpec 421,5), (primeSpec 431,25), (primeSpec 433,4), (primeSpec 439,51), (primeSpec 443,4),
  (primeSpec 449,2), (primeSpec 457,6), (primeSpec 461,9), (primeSpec 463,16), (primeSpec 467,4),
  (primeSpec 479,21), (primeSpec 487,35), (primeSpec 491,12), (primeSpec 499,56), (primeSpec 503,7),
  (primeSpec 509,24), (primeSpec 521,2), (primeSpec 523,13), (⟨23,2,[1,0]⟩,2), (primeSpec 541,36),
  (primeSpec 547,14), (primeSpec 557,25), (primeSpec 563,13), (primeSpec 569,2), (primeSpec 571,13),
  (primeSpec 577,96), (primeSpec 587,38), (primeSpec 593,9), (primeSpec 599,5), (primeSpec 601,2),
  (primeSpec 607,7), (primeSpec 613,10), (primeSpec 617,22), (primeSpec 619,23), (⟨5,4,[2,0,0,0]⟩,25),
  (primeSpec 631,5), (primeSpec 641,2), (primeSpec 643,7), (primeSpec 647,14), (primeSpec 653,42),
  (primeSpec 659,12), (primeSpec 661,11), (primeSpec 673,72), (primeSpec 677,6), (primeSpec 683,66),
  (primeSpec 691,16), (primeSpec 701,7), (primeSpec 709,33), (primeSpec 719,16), (primeSpec 727,26),
  (primeSpec 733,10), (primeSpec 739,38), (primeSpec 743,24), (primeSpec 751,20), (primeSpec 757,30),
  (primeSpec 761,2), (primeSpec 769,2), (primeSpec 773,10), (primeSpec 787,7), (primeSpec 797,13),
  (primeSpec 809,2), (primeSpec 811,20), (primeSpec 821,9), (primeSpec 823,9), (primeSpec 827,31),
  (primeSpec 829,9), (primeSpec 839,10)]

theorem finite_certificate : rows.all (fun (s,x) => check s x) = true := by decide
#print axioms finite_certificate

def pp : List Nat :=
  ((List.range 841).filter (fun p => p>=5 && p%2==1 && primeTest p)).flatMap
    (fun p => ((List.range 4).map (fun h => p^(h+1))).filter (fun q => 29<=q && q<841))

theorem coverage : pp.all (fun q => [31,37,47,67].contains q || rows.any (fun t => size t.1==q)) = true := by decide
#print axioms coverage

end ThirdDegree101
