import Std
namespace FKArithmetic98
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Carry-free multiplication with reduction after each bit shift.
def mulLoop (p n : Nat) : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | k+1, a, b =>
    if b=0 then 0 else
      let a' := if a.testBit (n-1) then (a <<< 1) ^^^ p else a <<< 1
      (if b.testBit 0 then a else 0) ^^^ mulLoop p n k a' (b >>> 1)
def mul (p a b : Nat) := mulLoop p p.log2 p.log2 a b

def powLoop (p : Nat) : Nat → Nat → Nat → Nat
  | 0, _, _ => 1
  | k+1, a, b =>
    if b=0 then 1 else
      mul p (if b.testBit 0 then a else 1) (powLoop p k (mul p a a) (b >>> 1))
def pow (p a b : Nat) := powLoop p (b.log2+1) a b

def remLoop : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | k+1, a, b =>
    if a=0 || a.log2 < b.log2 then a else
      remLoop k (a ^^^ (b <<< (a.log2-b.log2))) b
def rem (a b : Nat) := remLoop (a.log2+1) a b

def gcdLoop : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | k+1, a, b => if b=0 then a else gcdLoop k b (rem a b)
def gcd (a b : Nat) := gcdLoop (a.log2+1) a b

def trace (q p : Nat) : Nat → Nat → Nat
  | 0, _ => 0
  | k+1, x => x ^^^ trace q p k (pow p x q)

-- A factor Z+s in the quotient by Z^4+Z+x; order of tuple is 0,1,2,3.
structure Quad where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  deriving Repr

def lin (p x s : Nat) (v : Quad) : Quad :=
  ⟨mul p s v.a ^^^ mul p x v.d, mul p s v.b ^^^ v.a ^^^ v.d,
    mul p s v.c ^^^ v.b, mul p s v.d ^^^ v.c⟩

def digits (w e : Nat) : List (Nat × Nat) :=
  if w=67 then [(0,1),(1,3),(2,3),(3,2),(e,1),(e+1,1)] else [(0,1),(1,2),(2,1),(3,2),(e+1,2)]

def original (w e p x : Nat) : Nat :=
  ((digits w e).foldl (fun v (j,k) => (List.range k).foldl (fun u _ => lin p x (trace 4 p j x) u) v) ⟨1,0,0,0⟩).d

def reduced (w e p x : Nat) : Nat :=
  let t:=trace 4 p e x
  let a:=x ^^^ pow p x 4
  let b:=a ^^^ pow p x 16
  if w=67 then pow p b 2 ^^^ mul p (mul p t (t ^^^ x)) (1 ^^^ pow p (pow p x 3 ^^^ pow p x 15) 3)
  else pow p x 32 ^^^ mul p (pow p t 2) (1 ^^^ pow p a 9)

def block (w j : Nat) : Nat :=
  (List.range 32).foldl (fun m i => m ||| (1 <<< original w 4 285 (32*j+i))) 0

def agrees (w j : Nat) : Bool :=
  (List.range 32).all (fun i => original w 4 285 (32*j+i) == reduced w 4 285 (32*j+i))

-- Base irreducibility data: complete distinct prime divisors of degree.
def rabin (p : Nat) (ds : List Nat) : Bool :=
  pow p 2 (2^p.log2) == 2 && ds.all (fun d => gcd p (pow p 2 (2^(p.log2/d)) ^^^ 2) == 1)

theorem rabin285 : rabin 285 [2] = true := by decide
theorem rabin1039 : rabin 1039 [2,5] = true := by decide
theorem rabin4119 : rabin 4119 [2,3] = true := by decide
theorem rabin16427 : rabin 16427 [2,7] = true := by decide
theorem rabin65581 : rabin 65581 [2] = true := by decide

def col (w e p a b y : Nat) : Bool :=
  a < b && b < 2^p.log2 && original w e p a == y && original w e p b == y && reduced w e p a == y && reduced w e p b == y

theorem coll675 : col 67 5 1039 30 36 726 = true := by decide
theorem coll677 : col 67 7 16427 46 169 1131 = true := by decide
theorem coll678 : col 67 8 65581 220 310 60720 = true := by decide
theorem coll686 : col 68 6 4119 47 82 934 = true := by decide
theorem coll688 : col 68 8 65581 76 148 10905 = true := by decide
theorem block67_0 : block 67 0 = 904625704011831741504487119786919178901005174409856747361799705241147146947 ∧ agrees 67 0 = true := by decide
theorem block67_1 : block 67 1 = 11562633743631700526668610258885727090505442040810961542400013493411445211136 ∧ agrees 67 1 = true := by decide
theorem block67_2 : block 67 2 = 113078212145816597877969132231441851901972716855512560227496274866074565632 ∧ agrees 67 2 = true := by decide
theorem block67_3 : block 67 3 = 1818980929062309396260648606646964279294795996505084070296240214738139643904 ∧ agrees 67 3 = true := by decide
theorem block67_4 : block 67 4 = 6319076564042302441097226524719205172947490785605615948292358864896 ∧ agrees 67 4 = true := by decide
theorem block67_5 : block 67 5 = 28965704691310971726603862819600080693607849222926941653106850385856546471936 ∧ agrees 67 5 = true := by decide
theorem block67_6 : block 67 6 = 14530551986254238149498785840714724325624038832143124620900611332608830226492 ∧ agrees 67 6 = true := by decide
theorem block67_7 : block 67 7 = 57896513964580250721114318789724823908715675509041592059558956652898587508992 ∧ agrees 67 7 = true := by decide
theorem block68_0 : block 68 0 = 1780981923440198981019790629007552932084097988164372578286581470259484557315 ∧ agrees 68 0 = true := by decide
theorem block68_1 : block 68 1 = 92277452936321261203232736946234463987507807150907208888733421012250207126320 ∧ agrees 68 1 = true := by decide
theorem block68_2 : block 68 2 = 5181364750394314778627723827430866309373514487139293939826366984749248 ∧ agrees 68 2 = true := by decide
theorem block68_3 : block 68 3 = 21286603350048201277997268199327241258498078504291152394245244462963884032 ∧ agrees 68 3 = true := by decide
theorem block68_4 : block 68 4 = 21711016731998025592333237502792179094177950682245678654847112390143732616192 ∧ agrees 68 4 = true := by decide
theorem block68_5 : block 68 5 = 1345840537720576515444460660208941826900720111956283756911796400219488268 ∧ agrees 68 5 = true := by decide
theorem block68_6 : block 68 6 = 79292755563741922081126716644111505216107000010567184886390599680 ∧ agrees 68 6 = true := by decide
theorem block68_7 : block 68 7 = 20224897719313257651989221508904309166976462342134805083143146618880 ∧ agrees 68 7 = true := by decide

theorem full67 : ([904625704011831741504487119786919178901005174409856747361799705241147146947, 11562633743631700526668610258885727090505442040810961542400013493411445211136, 113078212145816597877969132231441851901972716855512560227496274866074565632, 1818980929062309396260648606646964279294795996505084070296240214738139643904, 6319076564042302441097226524719205172947490785605615948292358864896, 28965704691310971726603862819600080693607849222926941653106850385856546471936, 14530551986254238149498785840714724325624038832143124620900611332608830226492, 57896513964580250721114318789724823908715675509041592059558956652898587508992] : List Nat).foldl (fun a b => a ||| b) 0 = 2^256-1 := by decide

theorem full68 : ([1780981923440198981019790629007552932084097988164372578286581470259484557315, 92277452936321261203232736946234463987507807150907208888733421012250207126320, 5181364750394314778627723827430866309373514487139293939826366984749248, 21286603350048201277997268199327241258498078504291152394245244462963884032, 21711016731998025592333237502792179094177950682245678654847112390143732616192, 1345840537720576515444460660208941826900720111956283756911796400219488268, 79292755563741922081126716644111505216107000010567184886390599680, 20224897719313257651989221508904309166976462342134805083143146618880] : List Nat).foldl (fun a b => a ||| b) 0 = 2^256-1 := by decide

#print axioms rabin285
#print axioms coll675
#print axioms block67_0
#print axioms full67
#print axioms full68
end FKArithmetic98
