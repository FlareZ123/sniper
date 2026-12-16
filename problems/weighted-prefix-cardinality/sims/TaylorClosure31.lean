import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 6000000

namespace TaylorClosure31

def fac : Nat → Nat | 0 => 1 | n+1 => (n+1)*fac n
def choose (n k : Nat) : Nat := if k <= n then fac n / (fac k * fac (n-k)) else 0

def shor : List Nat := [1,2,4,6,8,8,9,10,11,12,13,13,14,14,15,15]
def cordero : List (List Nat) := [
 [1,3,9,11,10,12,5,7,6,9,12,10,12],
 [2,4,10,12,10,12,5,7,6,9,12,10,12],
 [3,9,11,2,10,12,7,6,9,12,7,12,11],
 [3,9,11,10,12,3,7,9,12,7,8,12,12]]

def row (ws : List Nat) (n j : Nat) : Int :=
  (choose n j : Int) - (if j=0 then 0 else ((ws.filter (· ≤ n)).map (fun k => choose (n-k) (j-1))).sum : Nat)

def singleBad (ws : List Nat) (N : Nat) : Bool :=
  (List.range (N+2)).all (fun n => (List.range (n+1)).all (fun j =>
    if n==N && j==1 then row ws n j == -1 else row ws n j >= 0))

def dominates (ws : List Nat) (N r : Nat) : Bool :=
  ((List.range N).filter (· >= r)).foldl
    (fun s n => s + row ws n 1 * (choose (n-1) (r-1) : Int)) 0 >= (choose (N-1) (r-1):Int)

theorem shor_bad : singleBad shor 15 = true := by decide
theorem cordero_bad : cordero.all (fun ws => singleBad ws 12) = true := by decide
theorem shor_dom : (List.range 6).all (fun i => dominates shor 15 (i+1)) = true := by decide
theorem cordero_dom : cordero.all (fun ws => (List.range 6).all (fun i => dominates ws 12 (i+1))) = true := by decide

structure Cert where
  r : Nat
  h : Nat
  q : Nat -- q/100
  m : Nat -- M/1000
  t : Nat -- T/1000
  u : Nat -- U/1000
  c : Nat -- c/10000
  d : Nat -- d/10000
  en : Nat
  ed : Nat
  deriving Repr

def st : List Cert := [
 ⟨7,6,39,598,4,551,1904,1794,36,7⟩,
 ⟨8,6,37,573,19,473,1904,1428,49,8⟩,
 ⟨9,7,36,553,7,377,1794,1080,64,9⟩,
 ⟨10,7,37,537,36,237,1794,765,81,10⟩,
 ⟨11,8,38,523,21,143,1428,490,100,11⟩,
 ⟨12,8,40,512,115,70,1428,263,121,12⟩,
 ⟨13,9,43,502,119,26,1080,95,144,13⟩,
 ⟨14,9,39,494,160,59,1080,95,155,14⟩,
 ⟨15,10,37,487,51,97,765,95,2128,195⟩]

def ct : List Cert := [
 ⟨7,7,39,598,0,551,1500,1500,36,7⟩,
 ⟨8,8,35,573,0,572,1500,1500,49,8⟩,
 ⟨9,9,33,553,0,522,1500,1500,64,9⟩,
 ⟨10,10,31,537,0,496,1500,1500,81,10⟩,
 ⟨11,10,32,523,1,331,1500,833,100,11⟩,
 ⟨12,10,33,512,1,316,1500,833,109,12⟩]

def maxOne (x : Cert) : Bool :=
  x.m^x.r * x.r^((x.r-1)^2) >= 1000^x.r * x.r * (x.r-1)^((x.r-1)^2)

def manyB (x : Cert) : Bool :=
  if x.h==x.r then x.t==0 else
    x.t^x.r * 100^((x.h+1)*(x.r-1)) >=
      (1000*choose x.r (x.h+1))^x.r * x.q^((x.h+1)*(x.r-1))

def farQ (x : Cert) : Bool :=
  x.u^x.ed * 100^x.en >= (1000*x.r)^x.ed * (100-x.q)^x.en

def margins (N : Nat) (x : Cert) : Bool :=
  x.m+x.t<=1000 && N*x.c*(1000-x.m-x.t)>=10000*x.m &&
  1000*N*x.d >= (N*x.d+10000)*x.u

def positiveRows (ws : List Nat) (N last : Nat) (x : Cert) : Bool :=
  (List.range (x.h-1)).all (fun j => 10000*row ws N (j+2) >= (x.c*choose N (j+2):Nat)) &&
  (List.range ((min last x.r)-1)).all (fun j => 10000*row ws N (j+2) >= (x.d*choose N (j+2):Nat))

theorem shor_maxOne : st.all maxOne = true := by decide
theorem cordero_maxOne : ct.all maxOne = true := by decide
theorem shor_manyB : st.all manyB = true := by decide
theorem cordero_manyB : ct.all manyB = true := by decide
theorem shor_farQ : st.all farQ = true := by decide
theorem cordero_farQ : ct.all farQ = true := by decide
theorem shor_margins : st.all (margins 15) = true := by decide
theorem cordero_margins : ct.all (margins 12) = true := by decide
theorem shor_positiveRows : st.all (positiveRows shor 15 13) = true := by decide
theorem cordero_positiveRows : cordero.all (fun ws => ct.all (positiveRows ws 12 11)) = true := by decide

#print axioms shor_bad
#print axioms cordero_bad
#print axioms shor_dom
#print axioms cordero_dom
#print axioms shor_maxOne
#print axioms cordero_maxOne
#print axioms shor_manyB
#print axioms cordero_manyB
#print axioms shor_farQ
#print axioms cordero_farQ
#print axioms shor_margins
#print axioms cordero_margins
#print axioms shor_positiveRows
#print axioms cordero_positiveRows
end TaylorClosure31
