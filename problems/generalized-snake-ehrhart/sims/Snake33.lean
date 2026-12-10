import Std

/-! Exact finite disk census, algebraic branch certificate and abstract
alternating-sequence positivity for the generalized-snake investigation.
No external libraries or native_decide. The order-polynomial combinatorics
and complex analysis reducing the statements to these checks are analytic. -/
namespace Snake33
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def choose (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => choose n k * (n-k) / (k+1)

def coeff (p : List Int) (i : Nat) : Int := p.getD i 0

def padd (a b : List Int) : List Int :=
  (List.range (max a.length b.length)).map (fun i => coeff a i+coeff b i)

def pscale (c : Int) (a : List Int) := a.map (c*·)

def pmul (a b : List Int) : List Int :=
  (List.range (a.length+b.length-1)).map fun k =>
    ((List.range (k+1)).map (fun i => coeff a i * coeff b (k-i))).sum

def gammaLadder (r : Nat) : List Int :=
  (List.range (r/2+1)).map fun j => Int.ofNat (choose r (2*j) * (choose (2*j) j / (j+1)))

def gammaAppend (s : List Int × List Int) (b : Nat) : List Int × List Int :=
  let L := gammaLadder b
  let P := gammaLadder (b-1)
  let N := gammaLadder (b+1)
  (padd (pmul s.1 L) (pmul s.2 (padd N (pscale (-1) L))),
   padd (pmul s.1 P) (pmul s.2 (padd L (pscale (-1) P))))

def gammaRuns (runs : List Nat) : List Int := (runs.foldl gammaAppend ([1],[1])).1

def hRuns (runs : List Nat) : List Int :=
  let r := runs.sum+1
  let g := gammaRuns runs
  (List.range (r+1)).map fun j =>
    ((List.range (min j (r/2)+1)).map fun i => coeff g i * Int.ofNat (choose (r-2*i) (j-i))).sum

def delannoy (a b : Nat) : Int :=
  Int.ofNat (((List.range (min a b+1)).map fun j => choose a j * choose b j * 2^j).sum)

def hReg (r : Nat) : List Int := (List.range (r+1)).map fun j => delannoy (r-j) j

def term (r j : Nat) : List Int :=
  let p := (List.range j).foldl (fun p i => pmul p [-Int.ofNat (r+3+2*i),1]) [1]
  (List.range (r-j)).foldl (fun p i => pmul p [Int.ofNat (r+3+2*i),1]) p

def residual (h : List Int) : List Int :=
  let r := h.length-1
  (List.range (r+1)).foldl (fun p j => padd p (pscale (coeff h j) (term r j))) [0]

def scaledEven (h : List Int) : List Int :=
  let r := h.length-1
  let p := residual h
  (List.range (r/2+1)).map fun j => coeff p (2*j+r%2)*(Int.ofNat (r+1))^(2*j)

def primitive (p : List Int) : List Int :=
  let g := p.foldl (fun a b => Int.ofNat (Int.gcd a b)) 0
  if g=0 then p else p.map (· / g)

def schur : Nat → List Int → Int
  | 0, _ => 0
  | fuel+1, p =>
    if p.length≤1 then 1 else
    let n := p.length-1
    let lo := coeff p 0
    let hi := coeff p n
    if lo.natAbs > hi.natAbs then -1
    else if lo.natAbs = hi.natAbs then 0
    else schur fuel (primitive ((List.range n).map fun i => hi*coeff p (i+1)-lo*coeff p (n-i-1)))

def disk (h : List Int) : Int := schur (h.length/2+1) (primitive (scaledEven h))

def comps : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (comps n).flatMap fun c =>
    match c with
    | [] => [[1]]
    | a::s => [1::a::s,(a+1)::s]

def outside (n : Nat) : List (List Nat) := (comps n).filter (fun c => disk (hRuns c) == -1)

def allInside (n : Nat) : Bool := (comps n).all (fun c => disk (hRuns c) == 1)

theorem composition_counts : (List.range 10).map (fun n => (comps n).length) =
    [1,1,2,4,8,16,32,64,128,256] := by decide +kernel

def h10 : List Int := [1,19,145,575,1289,1683,1289,575,145,19,1]
def q10 : List Int := [-64103928525,0,60497241057,0,3484847806,0,120707202,0,1126719,0,5741]
def p10 : List Int := [-64103928525,7320166167897,51021656727646,213840171482322,241522224041439,148906754634341]

theorem reg10 : hReg 10=h10 := by decide +kernel
theorem residual10 : residual h10=q10 := by decide +kernel
theorem scale10 : primitive (scaledEven h10)=p10 := by decide +kernel
theorem disk10 : schur 6 p10 = -1 := by decide +kernel

-- Algebraic critical values of P(u,z)=(2u^2-1)(2u-z)^2-1.
-- These are polynomial identities over rationals, and hence over C.
theorem derivative_factor (u z : Rat) :
    4*u*(2*u-z)^2+4*(2*u*u-1)*(2*u-z) =
    4*(2*u-z)*(4*u*u-u*z-1) := by grind

theorem critical_factor (v : Rat) : (2*v-1)^3-v=(v-1)*(8*v*v-4*v+1) := by grind

theorem critical_v_relation (v : Rat) (h : 8*v*v-4*v+1=0) :
    v*(4-8*v)=1 := by grind

theorem critical_zsquare (u z : Rat) (h1 : u*z=4*u*u-1)
    (h2 : 8*(u*u)^2-4*u*u+1=0) :
    u*u*(z*z-(8*u*u-4))=0 := by grind
-- Correct value z^2=8v-4, i.e. -2 +/- 2i. The modulus^4 is 8.
theorem critical_w (v w : Rat) (h : 8*v*v-4*v+1=0) (h2 : w=8*v-4) :
    w*w+4*w+8=0 := by grind

def alt : List Rat → Rat
  | [] => 0
  | a::l => a-alt l

theorem alt_bounds (l : List Rat) (hn : ∀ a ∈ l, 0≤a)
    (hd : l.Pairwise (fun a b => b≤a)) :
    0≤alt l ∧ alt l≤l.headD 0 := by
  induction l with
  | nil => simp [alt]
  | cons a l ih =>
    have hp := List.pairwise_cons.mp hd
    have ha := hn a (by simp)
    have ht := ih (fun x hx => hn x (by simp [hx])) hp.2
    have hh : l.headD 0 ≤ a := by
      cases l with
      | nil => simpa using ha
      | cons b ls => exact hp.1 b (by simp)
    simp only [alt,List.headD_cons]
    grind

theorem alt_first_pair (a b : Rat) (l : List Rat)
    (hn : ∀ x ∈ l, 0≤x) (hd : l.Pairwise (fun x y => y≤x)) :
    a-b≤alt (a::b::l) := by
  have h := (alt_bounds l hn hd).1
  simp [alt]
  grind

theorem ratio_cross (a b A B j t : Rat) (hj : 0<j)
    (hA : 0<A) (hB : 0<B) (hc : j*b≤t*a) (hbin : j*B=t*A) :
    b*A≤a*B := by
  have h := Rat.mul_le_mul_of_nonneg_right hc (show 0≤A by grind)
  apply Rat.le_of_mul_le_mul_left (c := j) _ hj
  grind

#print axioms composition_counts
#print axioms reg10
#print axioms residual10
#print axioms scale10
#print axioms disk10
#print axioms derivative_factor
#print axioms critical_factor
#print axioms critical_v_relation
#print axioms critical_zsquare
#print axioms critical_w
#print axioms alt_bounds
#print axioms alt_first_pair
#print axioms ratio_cross
end Snake33
