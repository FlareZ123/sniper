import Std

/- Integer-scaled independent replay of Agent142's seven rational Jacobi rows.
All polynomial lists have ascending coefficients; normalization removes only
trailing zeros and (for Sturm) positive integer content. No native_decide. -/
namespace DPVUpperReview110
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
def eval (p : Poly) (x : Int) : Int := p.foldr (fun a v => a + x*v) 0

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

def jacobi (ab : List (Int × Int)) : List Poly :=
  let (_,_,out) := ab.foldl (fun (prev,cur,out) (a,b) =>
    let next := sub (mul [-a,1] cur) (scale b prev)
    (cur,next,out++[next])) ([1],[0,1],[[1],[0,1]])
  out

def wronskian (p q r : Poly) : Poly :=
  let p1 := deriv p; let q1 := deriv q; let r1 := deriv r
  let p2 := deriv p1; let q2 := deriv q1; let r2 := deriv r1
  add (sub (mul p (sub (mul q1 r2) (mul q2 r1)))
           (mul p1 (sub (mul q r2) (mul q2 r))))
      (mul p2 (sub (mul q r1) (mul q1 r)))

def monicQuot (p q u : Poly) (fuel : Nat) : Poly × Poly :=
  match fuel with
  | 0 => (u,p)
  | n+1 => if p.length < q.length then (u,p) else
      let t := shift (p.length-q.length) [lc p]
      monicQuot (sub p (mul t q)) q (add u t) n

-- Integer change x = y / D, Q_j(y) = D^j P_j(y/D).
-- For each row a_i' = D*a_i, b_i' = D^2*b_i, z' = D*z.
def cert (ab : List (Int × Int)) (z : Option Int) (count : Nat) : Bool :=
  let ps := jacobi ab
  let w := wronskian (ps[1]!) (ps[3]!) (ps[5]!)
  let (p,exact) := match z with
    | none => (w,true)
    | some t =>
      let (q,r) := monicQuot w [t*t,-2*t,1] [] 8
      (q,r.isEmpty && eval q t != 0 && eval (deriv (deriv ps[3]!)) t != 0)
  let s := sturm p
  let lo := infSigns s true; let hi := infSigns s false
  ab.length == 4 && ab.all (fun (_,b) => b > 0) &&
  w.length == 7 && lc w == 16 && exact &&
  s.getLast!.length == 1 && s.all (fun r => !r.isEmpty) &&
  variations lo - variations hi + (if z.isSome then 1 else 0) == count

def row0 : List (Int × Int) := [(-3776,218000),(833,5000),(-1844,173000),(-858,210000)]
def row1 : List (Int × Int) := [(12,32),(4,432),(-5,128),(13,64)]
def row2 : List (Int × Int) := [(-195,200),(-244,100),(296,24000),(-126,2600)]
def row3 : List (Int × Int) := [(-432,78732),(54,2189916),(-622,708588),(217,26244)]
def row4 : List (Int × Int) := [(-226,5300),(32,5500),(120,5700),(15,200)]
def row5 : List (Int × Int) := [(-6838290000,16019736000000000),(4812130000,40010850721500000000),(-12939502367,202916656000000000000),(6452522367,2669956000000000000)]
def row6 : List (Int × Int) := [(-4185,6000),(2945,8137000),(-64298,1000000),(60333,1000000)]

set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem row0_cert : cert row0 none 0 = true := by decide
theorem row1_cert : cert row1 (some 0) 1 = true := by decide
theorem row2_cert : cert row2 none 2 = true := by decide
theorem row3_cert : cert row3 (some 0) 3 = true := by decide
theorem row4_cert : cert row4 none 4 = true := by decide
theorem row5_cert : cert row5 (some (-490200000)) 5 = true := by decide
theorem row6_cert : cert row6 none 6 = true := by decide

#print axioms row0_cert
#print axioms row1_cert
#print axioms row2_cert
#print axioms row3_cert
#print axioms row4_cert
#print axioms row5_cert
#print axioms row6_cert
end DPVUpperReview110
