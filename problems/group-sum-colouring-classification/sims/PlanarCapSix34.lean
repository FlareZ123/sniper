import Std

namespace PlanarCapSix34
set_option maxRecDepth 1000000
set_option maxHeartbeats 0

abbrev Vec := List Int
abbrev Mat := List Vec

def M : Mat := [[1,-4,0,0,0],[0,0,2,4,-12],[0,0,4,2,-12],[4,-14,0,0,0],[0,0,6,6,-23]]
def U : Vec := [-1,2,2,2,-6]
def V : Vec := [-1,-2,-2,-2,-3]
def B : Mat := [[-63,744,-1008],[-248,3136,-4356],[-504,6534,-9160]]
def u0 : Vec := [-1,6,-6]
def v0 : Vec := [-1,-2,-3]
def u1 : Vec := [7,-72,90]
def v1 : Vec := [7,24,45]
def f : Vec := [24,184,140,17,18,1]
def g : Vec := [-82968,-207664,6087,1]
def h : Vec := [-168,-1280,-1036,-23,-133]
def h0 : Vec := [-10840,-6222,7]
def h1 : Vec := [-106600,-245994,2371]
def qp : Vec := [-426721244472,-2673926903120,-142464604492,-366529963257,-23934909267]
def dp : Int := 1977339227408
def ip : Vec := [137195180728,186927946880,11027744908,22797991249,1303869731]
def ep : Int := 15818713819264
def q0 : Vec := [2039633153690082165172670431857492,5071285001488019047984105874798895,-235642464728033074562832966358338]
def d0 : Int := 2856840584925634270886779620450625
def q1 : Vec := [-1335646342054333506379114014191164972996,-3387472168796056527088698115218900485085,-14804117163594432177890081451959612231]
def d1 : Int := 237026349650110024186934331549547455000
def ir : Vec := [-3934144725524,229956704835,37674561]
def er : Int := 855190732960175600

def dot (a b : Vec) : Int := (List.zipWith (· * ·) a b).sum
def cols (A : Mat) : Mat := (List.range (A.headD []).length).map (fun i => A.map (fun r => r[i]?.getD 0))
def mm (A C : Mat) : Mat := A.map (fun a => (cols C).map (dot a))
def mmMod (p : Int) (A C : Mat) : Mat := (mm A C).map (fun r => r.map (· % p))
def eye (n : Nat) : Mat := (List.range n).map (fun i => (List.range n).map (fun j => if i=j then 1 else 0))
def scaleM (c : Int) (A : Mat) : Mat := A.map (fun r => r.map (c * ·))
def addM (A C : Mat) : Mat := List.zipWith (List.zipWith (· + ·)) A C
def score (u : Vec) (A : Mat) (v : Vec) : Int := dot u (A.map (dot · v))
def mpowLoop (p : Int) : Nat → Nat → Mat → Mat → Mat
  | 0, _, _, b => b
  | fuel+1,n,a,b => if n=0 then b else mpowLoop p fuel (n/2) (mmMod p a a) (if n%2=1 then mmMod p b a else b)
def mpow (p : Int) (A : Mat) (n : Nat) : Mat := mpowLoop p n n A (eye A.length)
def exactPow (A : Mat) : Nat → Mat
  | 0 => eye A.length
  | n+1 => mm (exactPow A n) A
def matPoly (q : Vec) (A : Mat) : Mat := q.reverse.foldl (fun z c => addM (mm z A) (scaleM c (eye A.length))) (scaleM 0 (eye A.length))
def moments (A : Mat) (u v : Vec) (shift n : Nat) : Vec := (List.range n).map (fun i => score u (exactPow A (i+shift)) v)
def numerator (f ms : Vec) : Vec :=
  let n := f.length-1
  ((List.range n).map fun i => ((List.range (i+1)).map fun k => f[n-k]! * ms[i-k]!).sum).reverse

def pmul (a b : Vec) : Vec := (List.range (a.length+b.length-1)).map (fun k => ((List.range a.length).map (fun i => if i≤k then a[i]! * b[k-i]?.getD 0 else 0)).sum)
def ppow (a : Vec) : Nat → Vec
  | 0 => [1]
  | n+1 => pmul a (ppow a n)
def derivative (a : Vec) : Vec := (List.range (a.length-1)).map (fun i => (Int.ofNat (i+1))*a[i+1]!)
def premLoop (f : Vec) : Nat → Vec → Vec
  | 0,a => a.take (f.length-1) ++ List.replicate (f.length-1-a.length) 0
  | fuel+1,a =>
    let n:=f.length-1
    if a.length ≤ n then a ++ List.replicate (n-a.length) 0
    else
      let k:=a.length-1
      let c:=a[k]!
      let b:=(List.range k).map fun i => a[i]! - (if i≥k-n then c*f[i-(k-n)]! else 0)
      premLoop f fuel b

def prem (a f : Vec) : Vec := premLoop f a.length a

theorem path_annihilator : matPoly f M = scaleM 0 (eye 5) := by decide
theorem ring_annihilator : matPoly g B = scaleM 0 (eye 3) := by decide
theorem moment_numerators : (numerator f (moments M U V 1 5), numerator g (moments B u0 v0 0 3), numerator g (moments B u1 v1 0 3)) = (h,h0,h1) := by decide
theorem bezout_path : prem (pmul ip (derivative f)) f = [ep,0,0,0,0] := by decide
theorem bezout_ring : prem (pmul ir (derivative g)) g = [er,0,0] := by decide
theorem spectral_path : prem (pmul qp (derivative f)) f = h.map (dp * ·) := by decide
theorem spectral_ring_zero : prem (pmul q0 (ppow (derivative g) 3)) g = prem (pmul [0,d0] (ppow h0 3)) g := by decide
theorem spectral_ring_one : prem (pmul [0,1] (pmul q1 (ppow (derivative g) 3))) g = prem (pmul [d1] (ppow h1 3)) g := by decide

-- Independent dense action implementation of the integral splitting-ring products.
-- Each basis monomial has 0 <= e_i < n-i.  The relations are successive
-- divided differences; every rewrite strictly decreases reverse lex order.
abbrev Exp := List Nat
abbrev Sparse := List (Exp × Int)
abbrev DV := Array Int

def comps : Nat → Nat → List Exp
  | 0,n => if n=0 then [[]] else []
  | k+1,n => (List.range (n+1)).flatMap (fun i => (comps k (n-i)).map (i::·))
def basis : List Nat → List Exp
  | [] => [[]]
  | b::bs => (List.range b).flatMap (fun i => (basis bs).map (i::·))
def unitExp (m i : Nat) : Exp := (List.range m).map (fun j => if i=j then 1 else 0)
def rel (f : Vec) (i : Nat) : Sparse :=
  let n := f.length-1
  let lead := (List.range (n-1)).map (fun j => if i=j then n-i else 0)
  ((List.range (n+1)).flatMap fun k => if k<i then [] else (comps (i+1) (k-i)).map (fun e => (e ++ List.replicate (n-2-i) 0,-f[k]!))).filter (fun (e,c) => e != lead && c != 0)
abbrev Memo := Std.HashMap Exp Sparse

def mergeSparse (a : Sparse) : Sparse :=
  let m := a.foldl (fun (m : Std.HashMap Exp Int) (e,c) => m.insert e (m.getD e 0+c)) {}
  m.toList.filter (fun (_,c) => c != 0)

def redMon (bounds : List Nat) (rels : Array Sparse) : Nat → Exp → Memo → Option (Sparse × Memo)
  | 0, _, _ => none
  | fuel+1,e,memo => do
    match memo[e]? with
    | some t => return (t,memo)
    | none =>
      let bad := (List.range bounds.length).reverse.find? (fun i => e[i]! ≥ bounds[i]!)
      match bad with
      | none => return ([(e,1)],memo.insert e [(e,1)])
      | some i =>
        let b := e.set i (e[i]! - bounds[i]!)
        let mut ps : Sparse := []
        let mut mm := memo
        for (a,c) in rels[i]! do
          let (t,mm') ← redMon bounds rels fuel (List.zipWith (·+·) b a) mm
          mm := mm'
          ps := (t.map (fun (u,d) => (u,c*d))) ++ ps
        let t := mergeSparse ps
        return (t,mm.insert e t)

structure Split where
  n : Nat
  dim : Nat
  last : Int
  -- for each root except the last, columns as sparse index-coefficient lists
  acts : Array (Array (List (Nat × Int)))

def makeSplit (f : Vec) : Option Split := do
  let n := f.length-1
  let bounds := (List.range (n-1)).map (n-·)
  let bs := basis bounds
  let rs := ((List.range (n-1)).map (rel f)).toArray
  let mut acts := #[]
  let mut memo : Memo := {}
  for i in [0:n-1] do
    let mut cols := #[]
    for e in bs do
      let (m,memo') ← redMon bounds rs 256 (List.zipWith (·+·) e (unitExp (n-1) i)) memo
      memo := memo'
      let c := m.map (fun (a,d) => (bs.idxOf a,d))
      if c.any (fun (j,_) => j≥bs.length) then return ← none
      cols := cols.push c
    acts := acts.push cols
  return {n:=n,dim:=bs.length,last:= -f[n-1]!,acts:=acts}

def dvAdd (a b : DV) : DV := (List.zipWith (·+·) a.toList b.toList).toArray
def dvScale (c : Int) (a : DV) : DV := a.map (c*·)
def zeroV (S : Split) : DV := Array.replicate S.dim 0
def oneV (S : Split) : DV := (zeroV S).set! 0 1
def actBase (S : Split) (i : Nat) (v : DV) : DV := Id.run do
  let mut out := zeroV S
  let cols := S.acts[i]!
  for j in [0:S.dim] do
    let c := v[j]!
    if c != 0 then
      for (k,d) in cols[j]! do
        out := out.set! k (out[k]!+c*d)
  return out

def act (S : Split) (i : Nat) (v : DV) : DV :=
  if i < S.n-1 then actBase S i v
  else (List.range (S.n-1)).foldl (fun z j => dvAdd z (dvScale (-1) (actBase S j v))) (dvScale S.last v)
def polyAct (S : Split) (i : Nat) (q : Vec) (v : DV) : DV := q.reverse.foldl (fun z c => dvAdd (act S i z) (dvScale c v)) (zeroV S)
def termAct (S : Split) (q : Vec) (s : List Nat) (i : Nat) (v : DV) : DV := polyAct S i q (act S s[i]! v)
def sumAct (S : Split) (q : Vec) (s : List Nat) (v : DV) : DV := (List.range S.n).foldl (fun z i => dvAdd z (termAct S q s i v)) (zeroV S)
def factorAct (S : Split) (q : Vec) (ring : Bool) (s : List Nat) (v : DV) : DV :=
  if ring then
    dvAdd (sumAct S q s (sumAct S q s (sumAct S q s v))) (dvScale (-27) (termAct S q s 0 (termAct S q s 1 (termAct S q s 2 v))))
  else sumAct S q s v

def insertions (a : Nat) : List Nat → List (List Nat)
  | [] => [[a]]
  | b::bs => (a::b::bs)::(insertions a bs).map (b::·)
def perms : List Nat → List (List Nat)
  | [] => [[]]
  | a::as => (perms as).flatMap (insertions a)
def splitNorm (f q : Vec) (ring : Bool) : Option Nat := do
  let S ← makeSplit f
  let r := (perms (List.range S.n)).foldl (fun z s => factorAct S q ring s z) (oneV S)
  if (r.toList.drop 1).all (·==0) then return r[0]!.natAbs else none

def normCheck : Bool :=
  match splitNorm f qp false, splitNorm g q0 true, splitNorm g q1 true with
  | some a, some b, some c =>
    Nat.gcd (a*dp.natAbs*ep.natAbs) (b*d0.natAbs*er.natAbs*82968) == 2^34*5^2*43 &&
    Nat.gcd (a*dp.natAbs*ep.natAbs) (c*d1.natAbs*er.natAbs*82968) == 2^48*5^2*7^3*37*43*2371
  | _,_,_ => false

theorem exact_split_norm_gcds : normCheck = true := by native_decide

-- Literal colour-partition transfer, without stored matrix entries for width four.
def extensions : Nat → Nat → List (List Nat × Int)
  | 0,_ => [([],1)]
  | n+1,r => (List.range (r+1)).flatMap fun a => (extensions n (r + if a=r then 1 else 0)).map fun (t,c) => (a::t, c * if a=r then -(Int.ofNat r) else 1)
def parts (n : Nat) : List (List Nat) := (extensions n 0).map Prod.fst
def canon (a : List Nat) : List Nat := a.map (fun x => a.eraseDups.idxOf x)
def rmax (a : List Nat) : Nat := a.foldl max 0
def distinct3 (a b c : Nat) : Int := if a=b then (if b=c then 1 else 2) else if a=c || b=c then 2 else 3
def ringWeight (w : Nat) (a b : List Nat) : Int := ((List.range w).map fun i =>
  let j := (i+1)%w
  distinct3 a[i]! a[j]! b[i]! * distinct3 b[i]! b[j]! a[j]!).prod

def ringRow (w : Nat) (P : List (List Nat)) (a : List Nat) : Vec := Id.run do
  let mut out := Array.replicate P.length (0:Int)
  for (b,c) in extensions w (rmax a+1) do
    let j := P.idxOf (canon b)
    out := out.set! j (out[j]! + c*ringWeight w a b)
  return out.toList

def ringMat (w : Nat) : Mat := let P:=parts w; P.map (ringRow w P)
def faceWeight (a : List Nat) (f : List Nat) : Int := -distinct3 a[f[0]!]! a[f[1]!]! a[f[2]!]!
def capVal (w s : Nat) (fs : List (List Nat)) : Vec := (parts w).map fun a => ((extensions s (rmax a+1)).map fun (b,c) => c*(fs.map (faceWeight (a++b))).prod).sum
def fact : Nat → Int
  | 0 => 1
  | n+1 => (Int.ofNat (n+1))*fact n
def capRow (w : Nat) (v : Vec) : Vec := List.zipWith (fun a c => c * (-1)^(rmax a) * fact (rmax a)) (parts w) v

def capA : List (List Nat) := [[0,1,5],[0,3,4],[0,4,5],[1,2,5],[2,3,4],[2,4,5]]
def capB : List (List Nat) := [[0,1,6],[0,3,4],[0,4,6],[1,2,5],[1,5,6],[2,3,5],[3,4,5],[4,5,6]]
def edges (fs : List (List Nat)) : List (Nat × Nat) := (fs.flatMap (fun f => [(f[0]!,f[1]!),(f[0]!,f[2]!),(f[1]!,f[2]!)])).eraseDups
def degrees (n : Nat) (fs : List (List Nat)) : List Nat := (List.range n).map fun i => ((edges fs).filter (fun (a,b) => a=i || b=i)).length

def compressed3 : Mat := let P:=parts 3; (ringMat 3).map fun r => (List.range 3).map fun s => (List.zipWith (fun a x => if rmax a=s then x else 0) P r).sum
theorem ring_three_matrix : compressed3 = [B[0]!,B[1]!,B[1]!,B[1]!,B[2]!] := by decide
theorem ring_three_caps : (capVal 3 0 [[0,1,2]], capVal 3 1 [[0,1,3],[1,2,3],[0,2,3]]) = ([-1,-2,-2,-2,-3],[7,24,24,24,45]) := by decide
theorem ring_four_caps : (capVal 4 2 capA, capVal 4 3 capB) = ([193,668,896,904,1698,668,2062,2187,904,896,1698,1698,3016,1698,3141],[-3391,-15424,-11772,-15896,-29622,-15424,-42456,-55683,-15896,-14984,-33228,-29622,-47226,-33228,-60453]) := by decide
theorem ring_four_degrees : (degrees 6 capA,degrees 7 capB) = ([4,3,4,3,4,4],[4,4,3,4,4,5,4]) := by decide

-- Periodicity closes an unbounded exponent family from a finite state cycle.
def iter (f : α → α) : Nat → α → α
  | 0,x => x
  | n+1,x => f (iter f n x)
theorem iter_add (f : α → α) (m n : Nat) (x : α) : iter f (m+n) x = iter f n (iter f m x) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change f (iter f (m+n) x) = f (iter f n (iter f m x))
    rw [ih]
theorem iter_period_mul (f : α → α) (x : α) (m : Nat) (h : iter f m x=x) (k : Nat) : iter f (m*k) x=x := by
  induction k with
  | zero => rfl
  | succ k ih => rw [Nat.mul_succ,iter_add,ih,h]
theorem iter_remainder (f : α → α) (x : α) (m n : Nat) (h : iter f m x=x) : iter f n x = iter f (n%m) x := by
  have e : m*(n/m)+n%m=n := by rw [Nat.add_comm]; exact Nat.mod_add_div n m
  conv => lhs; rw [← e]
  rw [iter_add,iter_period_mul f x m h]
theorem cycle_exhaustive (f : α → α) (x : α) (m : Nat) (hm : 0<m) (h : iter f m x=x) (P : α → Prop) (hP : ∀ i<m, P (iter f i x)) (n : Nat) : P (iter f n x) := by
  rw [iter_remainder f x m n h]
  exact hP _ (Nat.mod_lt _ hm)

def pathScore (p : Int) (a : Mat) : Int := score U (mmMod p M a) V % p
def ringScore (p : Int) (a : Mat) : Int := score u1 a v1 % p
def orbitStart (p : Int) (q : Nat) : Mat × Mat := (mpow p M q,mpow p B ((q-1)/3))
def orbitStep (p : Int) (q : Nat) (a : Mat × Mat) : Mat × Mat := (mpow p a.1 q,mmMod p (mpow p a.2 q) (mpow p B ((q-1)/3)))
def pathBad (p : Int) (q L : Nat) : List (Nat × Int) := ((List.range L).filterMap fun k => let a:=iter (orbitStep p q) k (orbitStart p q); if pathScore p a.1=0 then some (k+1,ringScore p a.2) else none)
def orbitCheck (p : Int) (q L : Nat) (bad : List (Nat × Int)) : Bool := iter (orbitStep p q) L (orbitStart p q) == orbitStart p q && pathBad p q L == bad

theorem odd_five : let a:=mpow 5 M 5; let step:=fun a => mpow 5 a 25; iter step 2 a=a ∧ pathScore 5 a ≠ 0 ∧ pathScore 5 (step a) ≠ 0 := by decide
theorem exceptional_five : orbitCheck 5 25 2 [(1,3)] = true := by decide
theorem exceptional_seven : orbitCheck 7 7 18 [] = true := by native_decide
theorem exceptional_37 : orbitCheck 37 37 6 [(2,3),(5,2)] = true := by native_decide
theorem exceptional_43 : orbitCheck 43 43 6 [(3,16)] = true := by native_decide
theorem exceptional_2371 : orbitCheck 2371 2371 6 [(3,21),(6,0)] = true := by native_decide

def widthFourCheck : Bool :=
  let T:=ringMat 4; let u:=capRow 4 (capVal 4 2 capA); let v:=capVal 4 3 capB
  let q:=2371^6; let a:=mpow 2371 T ((q-5)/4); let fix:=mpow 2371 T (5*(q-1)/4)
  let step:=fun a => mmMod 2371 (mpow 2371 a q) fix
  iter step 2 a == a && score u a v % 2371 == 1167 && score u (step a) v % 2371 == 1167

theorem exceptional_width_four : widthFourCheck = true := by native_decide

theorem planar_lower (x y e j : Nat) (h1 : y = x+j) (h2 : 3*y ≤ e) (h3 : e+4 ≤ 2*(x+y)) : 3*j+8 ≤ x+y := by omega
theorem radial_order (x j y : Nat) (hx : x = j+4) (hy : y+4=2*x) : x+y=3*j+8 := by omega

#print axioms path_annihilator
#print axioms ring_annihilator
#print axioms moment_numerators
#print axioms bezout_path
#print axioms bezout_ring
#print axioms spectral_path
#print axioms spectral_ring_zero
#print axioms spectral_ring_one
#print axioms exact_split_norm_gcds
#print axioms ring_three_matrix
#print axioms ring_three_caps
#print axioms ring_four_caps
#print axioms ring_four_degrees
#print axioms cycle_exhaustive
#print axioms odd_five
#print axioms exceptional_five
#print axioms exceptional_seven
#print axioms exceptional_37
#print axioms exceptional_43
#print axioms exceptional_2371
#print axioms exceptional_width_four
#print axioms planar_lower
#print axioms radial_order
end PlanarCapSix34
