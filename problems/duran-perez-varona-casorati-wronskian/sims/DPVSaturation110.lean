import Std

/- Exact integer-scaled arithmetic for the abstract (non-OPS) obstruction.
   Ascending coefficient lists. Sturm pseudo-remainders remove only positive
   factors; the accompanying manuscript explains the analytic Sturm bridge. -/
namespace DPVSaturation110
abbrev Poly := List Int
def trim (p : Poly) : Poly := (p.reverse.dropWhile (· == 0)).reverse
def addRaw : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::addRaw p q
def add (p q : Poly) : Poly := trim (addRaw p q)
def scale (c : Int) (p : Poly) : Poly := trim (p.map (c * ·))
def sub (p q : Poly) : Poly := add p (scale (-1) q)
def shift (n : Nat) (p : Poly) : Poly := trim (List.replicate n 0 ++ p)
def mul : Poly → Poly → Poly
  | [], _ => []
  | a::p, q => add (scale a q) (shift 1 (mul p q))
def deriv (p : Poly) : Poly := trim ((p.drop 1).zipIdx.map (fun (v,i) => v * (Int.ofNat (i+1))))
def jet (p : Poly) (k : Nat) : Poly := Nat.rec p (fun _ q => deriv q) k
def primitive (p : Poly) : Poly :=
  let p := trim p
  let g := p.foldl (fun g a => Nat.gcd g a.natAbs) 0
  if g == 0 then [] else p.map (fun a => a / Int.ofNat g)
def lc (p : Poly) : Int := p.getLastD 0
def prem (p q : Poly) (fuel : Nat) : Poly :=
  match fuel with
  | 0 => p
  | n+1 => if q.isEmpty || p.length < q.length then p else
      let a := lc p; let b := lc q
      let s : Int := if b < 0 then -1 else 1
      let r := primitive (sub (scale (Int.ofNat b.natAbs) p)
                              (shift (p.length-q.length) (scale (s*a) q)))
      prem r q n
def sturmTail (p q : Poly) (fuel : Nat) : List Poly :=
  match fuel with
  | 0 => []
  | n+1 => if q.isEmpty then [] else
      let r := scale (-1) (prem p q (p.length+1))
      q :: sturmTail q r n
def sturm (p : Poly) : List Poly :=
  let p := primitive p
  p :: sturmTail p (primitive (deriv p)) (p.length+1)
def sign (a : Int) : Int := if a > 0 then 1 else if a < 0 then -1 else 0
def infSigns (s : List Poly) (negative : Bool) : List Int :=
  s.map (fun p => sign (lc p) * (if negative && (p.length-1)%2 == 1 then -1 else 1))
def variations : List Int → Nat
  | a::b::s => (if a != b then 1 else 0) + variations (b::s)
  | _ => 0
def exactCount (p : Poly) (n : Nat) : Bool :=
  let s := sturm p
  !p.isEmpty && s.getLast!.length == 1 && s.all (fun r => !r.isEmpty) &&
  (s.zip (s.drop 1)).all (fun (a,b) => b.length < a.length) &&
  variations (infSigns s true) - variations (infSigns s false) == n
def wr2 (p q : Poly) : Poly := sub (mul p (deriv q)) (mul (deriv p) q)
def wr3 (p q r : Poly) : Poly :=
  let p1 := deriv p; let q1 := deriv q; let r1 := deriv r
  let p2 := deriv p1; let q2 := deriv q1; let r2 := deriv r1
  add (sub (mul p (sub (mul q1 r2) (mul q2 r1)))
           (mul p1 (sub (mul q r2) (mul q2 r))))
      (mul p2 (sub (mul q r1) (mul q1 r)))
-- Each of the following is 1000 times the corresponding monic polynomial.
def r : Poly := [-531,2721,-27,1000]
def q : Poly := [-36168,118394,-75665,30320,-6826,1000]
def p : Poly := [-157717,583723,-720187,522489,-229935,61232,-10183,1000]
def oddPositive (f : Poly) (ks : List Nat) : Bool :=
  ks.all (fun k => let g := jet f k; lc g > 0 && exactCount g 0)
def pairCounts (f g : Poly) (ks cs : List Nat) : Bool :=
  (ks.zip cs).all (fun (k,c) => exactCount (wr2 (jet f k) (jet g k)) c)
set_option maxRecDepth 10000
set_option maxHeartbeats 0
theorem eight_simple : exactCount (wr3 r q p) 8 = true := by decide
theorem odd_derivatives_positive :
  (oddPositive r [1,3] && oddPositive q [1,3,5] && oddPositive p [1,3,5,7]) = true := by decide
theorem all_pair_counts :
  (pairCounts r q [0,1,2,3] [3,1,1,1] && pairCounts r p [0,1,2,3] [3,1,1,1] &&
   pairCounts q p [0,1,2,3,4,5] [3,1,1,1,1,1]) = true := by decide
theorem higher_triple_counts :
  ([1,2,3].zip [3,2,1]).all (fun (k,c) => exactCount (wr3 (jet r k) (jet q k) (jet p k)) c) = true := by decide
-- For p/1000 a putative power-mixture moment sequence m_j is
-- (-1)^j p[7-j]/(1000*binom(7,j)). Scale m_0,...,m_4 by 105000.
def m : List Int := [105000,152745,306160,689805,1567467]
def det3 (a b c d e f g h i : Int) : Int := a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)
-- Verify the common scaling directly, then the negative principal minor.
theorem moment_minor_negative :
  (m[0]! * 1 == 105*p[7]! && m[1]! * 7 == -105*p[6]! &&
   m[2]! * 21 == 105*p[5]! && m[3]! * 35 == -105*p[4]! &&
   m[4]! * 35 == 105*p[3]! &&
   det3 m[0]! m[1]! m[2]! m[1]! m[2]! m[3]! m[2]! m[3]! m[4]! < 0) := by decide
#print axioms eight_simple
#print axioms odd_derivatives_positive
#print axioms all_pair_counts
#print axioms higher_triple_counts
#print axioms moment_minor_negative
end DPVSaturation110
