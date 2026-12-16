import Agent34LowOrderThresholds

/-
Exact finite moment comparisons for Agent 36, §§6–7. This checks only
integer/rational arithmetic and the complete finite profile enumeration;
the analytic links from graph moments to logarithms remain separate proofs.
All divisions below are Rat divisions and all signed polynomial numerators
use Int. No floating point, native_decide, or custom axioms are used.
-/
namespace ErdosAgent34

set_option maxRecDepth 1000000
set_option maxHeartbeats 0

private def q (z : Int) (d : Nat) : Rat := mkRat z d

-- Decreasing r, then decreasing s, with r<s<t and sum 2n−4.
def increasingTriples (n : Nat) : List Arms :=
  let T := 2*n-4
  ((List.range ((T-3)/3)).reverse).flatMap fun i =>
    let r := i+1
    ((List.range (((T-r-1)/2)-r)).reverse).map fun j =>
      let s := r+j+1
      ⟨r,s,T-r-s⟩

def selectedFiniteArms (n : Nat) : Arms :=
  ((increasingTriples n).find? fun u => decide (primitive n u)).getD ⟨0,0,0⟩

def t1 (n : Nat) : Rat :=
  4-q 8 n+q 3 (n^2)

def t2 (n : Nat) (S : Int) : Rat :=
  q 12 n+q (S-42) (n^2)+q (36-2*S) (n^3)+q 9 (n^4)

def t3 (n : Nat) (S E R : Int) : Rat :=
  let N := (n : Int)
  let m := 2*N-3
  let W1 := 8*N-24+S
  let W2 := 32*N+8*S-144+R
  q (40*N+9*S-144+E) (n^3)-q (3*W2) (n^4)+q (3*m*W1) (n^5)-q (m^3) (n^6)

def t4 (n : Nat) (S R U C3 C4 : Int) : Rat :=
  let N := (n : Int)
  let m := 2*N-3
  let W1 := 8*N-24+S
  let W2 := 32*N+8*S-144+R
  let W3 := 128*N+48*S-768+8*R+U
  let B4 := 140*N-582+31*S+2*R+48*C3+8*C4
  q B4 (n^4)-q (4*W3) (n^5)+q (4*m*W2+2*W1^2) (n^6)
    -q (4*m^2*W1) (n^7)+q (m^4) (n^8)

def logLower (z : Rat) : Rat :=
  2 * ((List.range 12).foldl (fun (s : Rat) (j : Nat) => s+z^(2*j+1)/(q (2*(j : Int)+1) 1)) 0)

def logUpper (z : Rat) : Rat :=
  logLower z+2*z^25/(25*(1-z*z))

def witnessLossUpper (n : Nat) (h : Int) : Rat :=
  let r := q (64*h) (n^(2*n-2))
  let z := (r-1)/(r+1)
  6*logUpper (q 1 3)-logLower z

def momentLoss3 (n : Nat) (S E R : Int) : Rat :=
  let a := t1 n
  let b := t2 n S
  let c := t3 n S E R
  a+b/2+((List.range 18).foldl (fun (s : Rat) (i : Nat) => s+c*(c/b)^i/(q ((i : Int)+3) 1)) 0)

def momentLoss4 (n : Nat) (S E R U C3 C4 : Int) : Rat :=
  let a := t1 n
  let b := t2 n S
  let c := t3 n S E R
  let d := t4 n S R U C3 C4
  a+b/2+c/3+((List.range 17).foldl (fun (s : Rat) (i : Nat) => s+d*(d/c)^i/(q ((i : Int)+4) 1)) 0)

structure Profile where
  k1 : Nat
  k2 : Nat
  b1 : Nat
  b2 : Nat
  deriving DecidableEq, Repr

def allProfiles : List Profile :=
  (List.range 4).flatMap fun k1 =>
    (List.range 4).flatMap fun k2 =>
      (List.range (k1+1)).flatMap fun b1 =>
        (List.range (k2+1)).map fun b2 => ⟨k1,k2,b1,b2⟩

def admissibleProfile (n : Nat) (p : Profile) : Bool :=
  decide (6+p.k1+p.k2+p.b1+p.b2 ≤ 2*n-4) &&
  (p.b1+p.b2 != 0 || decide (6+p.k1+p.k2 = 2*n-4))

def profiles (n : Nat) : List Profile := allProfiles.filter (admissibleProfile n)

def profileR (p : Profile) : Int := 4+2*((p.k1 : Int)+p.k2)

def profileU (p : Profile) : Int :=
  8+(p.k1 : Int)^2+(p.k2 : Int)^2+p.k1+p.k2+2*((p.b1 : Int)+p.b2)

def checkProfile (n : Nat) (W : Rat) (p : Profile) : Bool :=
  let R := profileR p
  let U := profileU p
  let a := t1 n
  let b := t2 n 10
  let c := t3 n 10 (-6) R
  let d := t4 n 10 R U 2 0
  decide (0<a ∧ 0<b ∧ 0<c ∧ 0<d ∧ 0<d/c ∧ d/c<1 ∧
    W < momentLoss4 n 10 (-6) R U 2 0)

def finiteMomentCheck (n : Nat) : Bool :=
  let u := selectedFiniteArms n
  let data := mixedData n u
  let h := data.h
  let r := q (64*h) (n^(2*n-2))
  let z := (r-1)/(r+1)
  let W := witnessLossUpper n h
  let a := t1 n
  let b := t2 n 12
  let c := t3 n 12 (-18) 12
  let beta := t2 n 13-b
  let alpha := t3 n 13 (-18) 16-c
  decide (primitive n u ∧
    Nat.gcd (Nat.gcd (Nat.gcd data.d.natAbs data.t1.natAbs) data.t2.natAbs) data.t3.natAbs=1 ∧
    1 ≤ r ∧ 0 ≤ z ∧ z < 1 ∧
    0<a ∧ 0<b ∧ 0<c ∧ 0<c/b ∧ c/b<1 ∧
    0<alpha ∧ 0<beta ∧ beta*c ≤ alpha*b ∧
    W < momentLoss3 n 12 (-18) 12) &&
  ((profiles n).all (checkProfile n W))

-- Separate theorem decisions bound the memory needed by each exact kernel reduction.
theorem finiteMomentOrder8 : finiteMomentCheck 8 = true := by decide +kernel
#print axioms finiteMomentOrder8
theorem finiteMomentOrder9 : finiteMomentCheck 9 = true := by decide +kernel
#print axioms finiteMomentOrder9
theorem finiteMomentOrder10 : finiteMomentCheck 10 = true := by decide +kernel
#print axioms finiteMomentOrder10
theorem finiteMomentOrder11 : finiteMomentCheck 11 = true := by decide +kernel
#print axioms finiteMomentOrder11
theorem finiteMomentOrder12 : finiteMomentCheck 12 = true := by decide +kernel
#print axioms finiteMomentOrder12
theorem finiteMomentOrder13 : finiteMomentCheck 13 = true := by decide +kernel
#print axioms finiteMomentOrder13
theorem finiteMomentOrder14 : finiteMomentCheck 14 = true := by decide +kernel
#print axioms finiteMomentOrder14
theorem finiteMomentOrder15 : finiteMomentCheck 15 = true := by decide +kernel
#print axioms finiteMomentOrder15
theorem finiteMomentOrder16 : finiteMomentCheck 16 = true := by decide +kernel
#print axioms finiteMomentOrder16
theorem finiteMomentOrder17 : finiteMomentCheck 17 = true := by decide +kernel
#print axioms finiteMomentOrder17
theorem finiteMomentOrder18 : finiteMomentCheck 18 = true := by decide +kernel
#print axioms finiteMomentOrder18
theorem finiteMomentOrder19 : finiteMomentCheck 19 = true := by decide +kernel
#print axioms finiteMomentOrder19
theorem finiteMomentOrder20 : finiteMomentCheck 20 = true := by decide +kernel
#print axioms finiteMomentOrder20
theorem finiteMomentOrder21 : finiteMomentCheck 21 = true := by decide +kernel
#print axioms finiteMomentOrder21
theorem finiteMomentOrder22 : finiteMomentCheck 22 = true := by decide +kernel
#print axioms finiteMomentOrder22
theorem finiteMomentOrder23 : finiteMomentCheck 23 = true := by decide +kernel
#print axioms finiteMomentOrder23
theorem finiteMomentOrder24 : finiteMomentCheck 24 = true := by decide +kernel
#print axioms finiteMomentOrder24
theorem finiteMomentOrder25 : finiteMomentCheck 25 = true := by decide +kernel
#print axioms finiteMomentOrder25
theorem finiteMomentOrder26 : finiteMomentCheck 26 = true := by decide +kernel
#print axioms finiteMomentOrder26
theorem finiteMomentOrder27 : finiteMomentCheck 27 = true := by decide +kernel
#print axioms finiteMomentOrder27
theorem finiteMomentOrder28 : finiteMomentCheck 28 = true := by decide +kernel
#print axioms finiteMomentOrder28
theorem finiteMomentOrder29 : finiteMomentCheck 29 = true := by decide +kernel
#print axioms finiteMomentOrder29
theorem finiteMomentOrder30 : finiteMomentCheck 30 = true := by decide +kernel
#print axioms finiteMomentOrder30
theorem finiteMomentOrder31 : finiteMomentCheck 31 = true := by decide +kernel
#print axioms finiteMomentOrder31
theorem finiteMomentOrder32 : finiteMomentCheck 32 = true := by decide +kernel
#print axioms finiteMomentOrder32
theorem finiteMomentOrder33 : finiteMomentCheck 33 = true := by decide +kernel
#print axioms finiteMomentOrder33
theorem finiteMomentOrder34 : finiteMomentCheck 34 = true := by decide +kernel
#print axioms finiteMomentOrder34
theorem finiteMomentOrder35 : finiteMomentCheck 35 = true := by decide +kernel
#print axioms finiteMomentOrder35
theorem finiteMomentOrder36 : finiteMomentCheck 36 = true := by decide +kernel
#print axioms finiteMomentOrder36
theorem finiteMomentOrder37 : finiteMomentCheck 37 = true := by decide +kernel
#print axioms finiteMomentOrder37
theorem finiteMomentOrder38 : finiteMomentCheck 38 = true := by decide +kernel
#print axioms finiteMomentOrder38
theorem finiteMomentOrder39 : finiteMomentCheck 39 = true := by decide +kernel
#print axioms finiteMomentOrder39
theorem finiteMomentOrder40 : finiteMomentCheck 40 = true := by decide +kernel
#print axioms finiteMomentOrder40
theorem finiteMomentOrder41 : finiteMomentCheck 41 = true := by decide +kernel
#print axioms finiteMomentOrder41
theorem finiteMomentOrder42 : finiteMomentCheck 42 = true := by decide +kernel
#print axioms finiteMomentOrder42
theorem finiteMomentOrder43 : finiteMomentCheck 43 = true := by decide +kernel
#print axioms finiteMomentOrder43
theorem finiteMomentOrder44 : finiteMomentCheck 44 = true := by decide +kernel
#print axioms finiteMomentOrder44
theorem finiteMomentOrder45 : finiteMomentCheck 45 = true := by decide +kernel
#print axioms finiteMomentOrder45
theorem finiteMomentOrder46 : finiteMomentCheck 46 = true := by decide +kernel
#print axioms finiteMomentOrder46
theorem finiteMomentOrder47 : finiteMomentCheck 47 = true := by decide +kernel
#print axioms finiteMomentOrder47
theorem finiteMomentOrder48 : finiteMomentCheck 48 = true := by decide +kernel
#print axioms finiteMomentOrder48
theorem finiteMomentOrder49 : finiteMomentCheck 49 = true := by decide +kernel
#print axioms finiteMomentOrder49
theorem finiteMomentOrder50 : finiteMomentCheck 50 = true := by decide +kernel
#print axioms finiteMomentOrder50
theorem finiteMomentOrder51 : finiteMomentCheck 51 = true := by decide +kernel
#print axioms finiteMomentOrder51
theorem finiteMomentOrder52 : finiteMomentCheck 52 = true := by decide +kernel
#print axioms finiteMomentOrder52
theorem finiteMomentOrder53 : finiteMomentCheck 53 = true := by decide +kernel
#print axioms finiteMomentOrder53
theorem finiteMomentOrder54 : finiteMomentCheck 54 = true := by decide +kernel
#print axioms finiteMomentOrder54
theorem finiteMomentOrder55 : finiteMomentCheck 55 = true := by decide +kernel
#print axioms finiteMomentOrder55
theorem finiteMomentOrder56 : finiteMomentCheck 56 = true := by decide +kernel
#print axioms finiteMomentOrder56
theorem finiteMomentOrder57 : finiteMomentCheck 57 = true := by decide +kernel
#print axioms finiteMomentOrder57
theorem finiteMomentOrder58 : finiteMomentCheck 58 = true := by decide +kernel
#print axioms finiteMomentOrder58
theorem finiteMomentOrder59 : finiteMomentCheck 59 = true := by decide +kernel
#print axioms finiteMomentOrder59
theorem finiteMomentOrder60 : finiteMomentCheck 60 = true := by decide +kernel
#print axioms finiteMomentOrder60
theorem finiteMomentOrder61 : finiteMomentCheck 61 = true := by decide +kernel
#print axioms finiteMomentOrder61
theorem finiteMomentOrder62 : finiteMomentCheck 62 = true := by decide +kernel
#print axioms finiteMomentOrder62
theorem finiteMomentOrder63 : finiteMomentCheck 63 = true := by decide +kernel
#print axioms finiteMomentOrder63
theorem finiteMomentOrder64 : finiteMomentCheck 64 = true := by decide +kernel
#print axioms finiteMomentOrder64
theorem finiteMomentOrder65 : finiteMomentCheck 65 = true := by decide +kernel
#print axioms finiteMomentOrder65
theorem finiteMomentOrder66 : finiteMomentCheck 66 = true := by decide +kernel
#print axioms finiteMomentOrder66
theorem finiteMomentOrder67 : finiteMomentCheck 67 = true := by decide +kernel
#print axioms finiteMomentOrder67
theorem finiteMomentOrder68 : finiteMomentCheck 68 = true := by decide +kernel
#print axioms finiteMomentOrder68
theorem finiteMomentOrder69 : finiteMomentCheck 69 = true := by decide +kernel
#print axioms finiteMomentOrder69
theorem finiteMomentOrder70 : finiteMomentCheck 70 = true := by decide +kernel
#print axioms finiteMomentOrder70
theorem finiteMomentOrder71 : finiteMomentCheck 71 = true := by decide +kernel
#print axioms finiteMomentOrder71
theorem finiteMomentOrder72 : finiteMomentCheck 72 = true := by decide +kernel
#print axioms finiteMomentOrder72
theorem finiteMomentOrder73 : finiteMomentCheck 73 = true := by decide +kernel
#print axioms finiteMomentOrder73
theorem finiteMomentOrder74 : finiteMomentCheck 74 = true := by decide +kernel
#print axioms finiteMomentOrder74
theorem finiteMomentOrder75 : finiteMomentCheck 75 = true := by decide +kernel
#print axioms finiteMomentOrder75
theorem finiteMomentOrder76 : finiteMomentCheck 76 = true := by decide +kernel
#print axioms finiteMomentOrder76
theorem finiteMomentOrder77 : finiteMomentCheck 77 = true := by decide +kernel
#print axioms finiteMomentOrder77
theorem finiteMomentOrder78 : finiteMomentCheck 78 = true := by decide +kernel
#print axioms finiteMomentOrder78
theorem finiteMomentOrder79 : finiteMomentCheck 79 = true := by decide +kernel
#print axioms finiteMomentOrder79
theorem finiteMomentOrder80 : finiteMomentCheck 80 = true := by decide +kernel
#print axioms finiteMomentOrder80
theorem finiteMomentOrder81 : finiteMomentCheck 81 = true := by decide +kernel
#print axioms finiteMomentOrder81
theorem finiteMomentOrder82 : finiteMomentCheck 82 = true := by decide +kernel
#print axioms finiteMomentOrder82
theorem finiteMomentOrder83 : finiteMomentCheck 83 = true := by decide +kernel
#print axioms finiteMomentOrder83
theorem finiteMomentOrder84 : finiteMomentCheck 84 = true := by decide +kernel
#print axioms finiteMomentOrder84
theorem finiteMomentOrder85 : finiteMomentCheck 85 = true := by decide +kernel
#print axioms finiteMomentOrder85
theorem finiteMomentOrder86 : finiteMomentCheck 86 = true := by decide +kernel
#print axioms finiteMomentOrder86
theorem finiteMomentOrder87 : finiteMomentCheck 87 = true := by decide +kernel
#print axioms finiteMomentOrder87
theorem finiteMomentOrder88 : finiteMomentCheck 88 = true := by decide +kernel
#print axioms finiteMomentOrder88
theorem finiteMomentOrder89 : finiteMomentCheck 89 = true := by decide +kernel
#print axioms finiteMomentOrder89
theorem finiteMomentOrder90 : finiteMomentCheck 90 = true := by decide +kernel
#print axioms finiteMomentOrder90
theorem finiteMomentOrder91 : finiteMomentCheck 91 = true := by decide +kernel
#print axioms finiteMomentOrder91
theorem finiteMomentOrder92 : finiteMomentCheck 92 = true := by decide +kernel
#print axioms finiteMomentOrder92
theorem finiteMomentOrder93 : finiteMomentCheck 93 = true := by decide +kernel
#print axioms finiteMomentOrder93
theorem finiteMomentOrder94 : finiteMomentCheck 94 = true := by decide +kernel
#print axioms finiteMomentOrder94
theorem finiteMomentOrder95 : finiteMomentCheck 95 = true := by decide +kernel
#print axioms finiteMomentOrder95
theorem finiteMomentOrder96 : finiteMomentCheck 96 = true := by decide +kernel
#print axioms finiteMomentOrder96
theorem finiteMomentOrder97 : finiteMomentCheck 97 = true := by decide +kernel
#print axioms finiteMomentOrder97
theorem finiteMomentOrder98 : finiteMomentCheck 98 = true := by decide +kernel
#print axioms finiteMomentOrder98
theorem finiteMomentOrder99 : finiteMomentCheck 99 = true := by decide +kernel
#print axioms finiteMomentOrder99

-- All 92 orders assembled from the individual kernel-checked declarations.
theorem allFiniteMomentChecks : ∀ i : Fin 92, finiteMomentCheck (i.val+8) = true :=
  (Fin.cases finiteMomentOrder8 (Fin.cases finiteMomentOrder9 (Fin.cases finiteMomentOrder10 (Fin.cases finiteMomentOrder11 (Fin.cases finiteMomentOrder12 (Fin.cases finiteMomentOrder13 (Fin.cases finiteMomentOrder14 (Fin.cases finiteMomentOrder15 (Fin.cases finiteMomentOrder16 (Fin.cases finiteMomentOrder17 (Fin.cases finiteMomentOrder18 (Fin.cases finiteMomentOrder19 (Fin.cases finiteMomentOrder20 (Fin.cases finiteMomentOrder21 (Fin.cases finiteMomentOrder22 (Fin.cases finiteMomentOrder23 (Fin.cases finiteMomentOrder24 (Fin.cases finiteMomentOrder25 (Fin.cases finiteMomentOrder26 (Fin.cases finiteMomentOrder27 (Fin.cases finiteMomentOrder28 (Fin.cases finiteMomentOrder29 (Fin.cases finiteMomentOrder30 (Fin.cases finiteMomentOrder31 (Fin.cases finiteMomentOrder32 (Fin.cases finiteMomentOrder33 (Fin.cases finiteMomentOrder34 (Fin.cases finiteMomentOrder35 (Fin.cases finiteMomentOrder36 (Fin.cases finiteMomentOrder37 (Fin.cases finiteMomentOrder38 (Fin.cases finiteMomentOrder39 (Fin.cases finiteMomentOrder40 (Fin.cases finiteMomentOrder41 (Fin.cases finiteMomentOrder42 (Fin.cases finiteMomentOrder43 (Fin.cases finiteMomentOrder44 (Fin.cases finiteMomentOrder45 (Fin.cases finiteMomentOrder46 (Fin.cases finiteMomentOrder47 (Fin.cases finiteMomentOrder48 (Fin.cases finiteMomentOrder49 (Fin.cases finiteMomentOrder50 (Fin.cases finiteMomentOrder51 (Fin.cases finiteMomentOrder52 (Fin.cases finiteMomentOrder53 (Fin.cases finiteMomentOrder54 (Fin.cases finiteMomentOrder55 (Fin.cases finiteMomentOrder56 (Fin.cases finiteMomentOrder57 (Fin.cases finiteMomentOrder58 (Fin.cases finiteMomentOrder59 (Fin.cases finiteMomentOrder60 (Fin.cases finiteMomentOrder61 (Fin.cases finiteMomentOrder62 (Fin.cases finiteMomentOrder63 (Fin.cases finiteMomentOrder64 (Fin.cases finiteMomentOrder65 (Fin.cases finiteMomentOrder66 (Fin.cases finiteMomentOrder67 (Fin.cases finiteMomentOrder68 (Fin.cases finiteMomentOrder69 (Fin.cases finiteMomentOrder70 (Fin.cases finiteMomentOrder71 (Fin.cases finiteMomentOrder72 (Fin.cases finiteMomentOrder73 (Fin.cases finiteMomentOrder74 (Fin.cases finiteMomentOrder75 (Fin.cases finiteMomentOrder76 (Fin.cases finiteMomentOrder77 (Fin.cases finiteMomentOrder78 (Fin.cases finiteMomentOrder79 (Fin.cases finiteMomentOrder80 (Fin.cases finiteMomentOrder81 (Fin.cases finiteMomentOrder82 (Fin.cases finiteMomentOrder83 (Fin.cases finiteMomentOrder84 (Fin.cases finiteMomentOrder85 (Fin.cases finiteMomentOrder86 (Fin.cases finiteMomentOrder87 (Fin.cases finiteMomentOrder88 (Fin.cases finiteMomentOrder89 (Fin.cases finiteMomentOrder90 (Fin.cases finiteMomentOrder91 (Fin.cases finiteMomentOrder92 (Fin.cases finiteMomentOrder93 (Fin.cases finiteMomentOrder94 (Fin.cases finiteMomentOrder95 (Fin.cases finiteMomentOrder96 (Fin.cases finiteMomentOrder97 (Fin.cases finiteMomentOrder98 (Fin.cases finiteMomentOrder99 (fun i : Fin 0 => Fin.elim0 i)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

def totalProfileCount : Nat :=
  (List.range 92).foldl (fun s i => s+(profiles (i+8)).length) 0

theorem exactProfileCount : totalProfileCount = 7668 := by decide +kernel

def lexCheck (n : Nat) : Bool :=
  let u := selectedFiniteArms n
  (increasingTriples n).all fun v =>
    if primitive n v ∧ v ≠ u then decide ((mixedData n v).h < (mixedData n u).h)
    else true

theorem fiveSmallLexChecks : ∀ i : Fin 5, lexCheck (i.val+8) = true := by decide +kernel

theorem finiteSelectionAgreement : ∀ i : Fin 13,
    selectedFiniteArms (i.val+5) = selectedArms (i.val+5) := by decide +kernel

theorem everyFiniteMomentCheck (n : Nat) (hn : 8 ≤ n) (hn' : n ≤ 99) :
    finiteMomentCheck n = true := by
  have h := allFiniteMomentChecks ⟨n-8, by omega⟩
  have he : n-8+8=n := by omega
  simpa only [he] using h

#print axioms allFiniteMomentChecks
#print axioms exactProfileCount
#print axioms fiveSmallLexChecks
#print axioms finiteSelectionAgreement
#print axioms everyFiniteMomentCheck
#print everyFiniteMomentCheck

end ErdosAgent34
