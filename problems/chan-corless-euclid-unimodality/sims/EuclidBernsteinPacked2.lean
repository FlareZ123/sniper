import Lean
open Lean Elab Term Meta
elab "stagePoly!" t:term : term => do
  let ty := mkApp (mkConst ``List [Level.zero]) (mkConst ``Int)
  let e ← elabTermEnsuringType t ty
  synthesizeSyntheticMVarsNoPostponing
  let e ← instantiateMVars e
  let v ← unsafe evalExpr (List Int) ty e
  return toExpr v

macro "stage_poly " n:ident " := " t:term : command => do
  let eq := mkIdent (n.getId.appendAfter "_eq")
  `(def $n : List Int := stagePoly! $t
    theorem $eq : $n = $t := by rfl)

/-! Independent polynomial certificate for Euclid-polynomial tilted moments.
H[p](y)=(D*(1+y))^32*p((A+B*y)/(D*(1+y))) for degree <=32.
The six homogeneous inequalities are computed on the full rational intervals,
without grid subdivision. Analytic implications are established in prose. -/
namespace EuclidBernstein2
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev Poly := List Int

def add : Poly -> Poly -> Poly
  | [], b => b
  | a, [] => a
  | a::as, b::bs => (a+b)::add as bs

def scale (s : Int) (a : Poly) : Poly := a.map (s*·)

def directMul : Poly -> Poly -> Poly
  | [], _ => []
  | a::as, b => add (scale a b) (0::directMul as b)

def pack (a : Poly) (base : Int) : Int := a.foldr (fun c q => c+base*q) 0
def norm1 (a : Poly) : Nat := a.foldl (fun s c => s+c.natAbs) 0
def unpack (base bound : Int) : Nat -> Int -> Poly
  | 0, _ => []
  | n+1, q =>
    let r := q%base
    let digit := if r>bound then r-base else r
    digit :: unpack base bound n ((q-digit)/base)
def mul (a b : Poly) : Poly :=
  if a.isEmpty || b.isEmpty then [] else
    let h : Int := Int.ofNat (norm1 a*norm1 b)
    let base := 2*h+1
    unpack base h (a.length+b.length-1) (pack a base*pack b base)
def cut (a : Poly) : Poly := (a.reverse.dropWhile (· == 0)).reverse

def step (a : Poly) : Poly := cut (add a (directMul a a))

def pol : Nat -> Poly
  | 0 => [0,1]
  | n+1 => step (pol n)

def B : Poly := [0,1,5,20,70,220,630,1656,4014,8994,18654,35832,63750,105024,160120,225696,293685,352074,387820,391232,359992,300664,226580,152952,91656,48204,21924,8456,2692,680,128,16,1]

theorem B_eq : B = pol 5 := by rfl

-- Binomial expansion of (A+U*y)^i (D+D*y)^(32-i).
def fact : Nat -> Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def choose (n k : Nat) : Nat := if k<=n then fact n/(fact k*fact (n-k)) else 0

def binrow (n : Nat) (a b : Int) : Poly :=
  (List.range (n+1)).map fun j => (Int.ofNat (choose n j))*a^(n-j)*b^j

def monTrans (A U D : Int) (i : Nat) : Poly := cut (directMul (binrow i A U) (binrow (32-i) D D))

def mons (A U D : Int) : List Poly := (List.range 33).map (monTrans A U D)

def H (m : List Poly) (r : Nat) : Poly :=
  ((m.zipIdx).map fun (p,i) => scale ((B.getD i 0)*(Int.ofNat i)^r) p).foldl add []

elab "stagePolys!" t:term : term => do
  let ty := mkApp (mkConst ``List [Level.zero]) (mkApp (mkConst ``List [Level.zero]) (mkConst ``Int))
  let e ← elabTermEnsuringType t ty
  synthesizeSyntheticMVarsNoPostponing
  let e ← instantiateMVars e
  let v ← unsafe evalExpr (List (List Int)) ty e
  return toExpr v

macro "stage_polys " n:ident " := " t:term : command => do
  let eq := mkIdent (n.getId.appendAfter "_eq")
  `(def $n : List (List Int) := stagePolys! $t
    theorem $eq : $n = $t := by rfl)

def positive (a : Poly) : Bool := !a.isEmpty && a.all (fun c => 0<c)

def posDegree (deg : Nat) (a : Poly) : Bool := (a.length == deg+1) && positive a

def sub (a b : Poly) : Poly := add a (scale (-1) b)

def vnum (s n r2 : Poly) : Poly := sub (mul s r2) (mul n n)

def m3num (s n r2 r3 : Poly) : Poly :=
  add (sub (mul (mul s s) r3) (scale 3 (mul (mul n s) r2))) (scale 2 (mul (mul n n) n))

def m4num (s n r2 r3 r4 : Poly) : Poly :=
  let s2:=mul s s; let n2:=mul n n
  sub (add (sub (mul (mul s2 s) r4) (scale 4 (mul (mul n s2) r3)))
    (scale 6 (mul (mul n2 s) r2))) (scale 3 (mul n2 n2))

def m6num (s n r2 r3 r4 r5 r6 : Poly) : Poly :=
  let s2:=mul s s; let s3:=mul s2 s; let s4:=mul s2 s2; let s5:=mul s4 s
  let n2:=mul n n; let n3:=mul n2 n; let n4:=mul n2 n2; let n6:=mul n3 n3
  sub (add (sub (add (sub (mul r6 s5) (scale 6 (mul (mul r5 n) s4)))
    (scale 15 (mul (mul r4 n2) s3))) (scale 20 (mul (mul r3 n3) s2)))
    (scale 15 (mul (mul r2 n4) s))) (scale 5 n6)

-- Whole interval [2/3,5/3]: 13*S^2 - C2.
stage_polys wm := mons 2 5 3
stage_poly ws := H wm 0
stage_poly wn := H wm 1
stage_poly wr2 := H wm 2
stage_poly ws2 := mul ws ws
stage_poly wn2 := mul wn wn
stage_poly ws_r2 := mul ws wr2
stage_poly wv := sub ws_r2 wn2
stage_poly wide := cut (sub (scale 13 ws2) wv)
theorem wide_positive : posDegree 64 wide = true := by rfl

theorem wide_certificate :
  let m := mons 2 5 3
  let s := H m 0; let n := H m 1; let r2 := H m 2
  posDegree 64 (cut (sub (scale 13 (mul s s)) (vnum s n r2))) = true := by
  dsimp only [vnum]
  simp only [← wm_eq, ← ws_eq, ← wn_eq, ← wr2_eq, ← ws2_eq,
    ← wn2_eq, ← ws_r2_eq, ← wv_eq, ← wide_eq]
  exact wide_positive

-- Whole interval [3/4,3/2]. Stage each computed polynomial as a literal;
-- every stage equality is checked by rfl, not by native_decide.
stage_polys cm := mons 3 6 4
stage_poly s := H cm 0
stage_poly n := H cm 1
stage_poly r2 := H cm 2
stage_poly r3 := H cm 3
stage_poly r4 := H cm 4
stage_poly r5 := H cm 5
stage_poly r6 := H cm 6
stage_poly s2 := mul s s
stage_poly s3 := mul s2 s
stage_poly s4 := mul s2 s2
stage_poly s5 := mul s4 s
stage_poly s6 := mul s3 s3
stage_poly n2 := mul n n
stage_poly n3 := mul n2 n
stage_poly n4 := mul n2 n2
stage_poly n6 := mul n3 n3
stage_poly sr2 := mul s r2
stage_poly v := sub sr2 n2
stage_poly lo := cut (sub v (scale 8 s2))

stage_poly r3s2 := mul s2 r3
stage_poly ns := mul n s
stage_poly nsr2 := mul ns r2
stage_poly m3 := add (sub r3s2 (scale 3 nsr2)) (scale 2 n3)
stage_poly thirdPos := cut (sub (scale 7 s3) m3)
stage_poly thirdNeg := cut (add (scale 7 s3) m3)

stage_poly r4s3 := mul s3 r4
stage_poly ns2 := mul n s2
stage_poly ns2r3 := mul ns2 r3
stage_poly n2s := mul n2 s
stage_poly n2sr2 := mul n2s r2
stage_poly m4 := sub (add (sub r4s3 (scale 4 ns2r3)) (scale 6 n2sr2)) (scale 3 n4)
stage_poly v2 := mul v v
stage_poly fourth := cut (sub (scale 13 v2) (scale 4 m4))

stage_poly r6s5 := mul r6 s5
stage_poly r5n := mul r5 n
stage_poly r5ns4 := mul r5n s4
stage_poly r4n2 := mul r4 n2
stage_poly r4n2s3 := mul r4n2 s3
stage_poly r3n3 := mul r3 n3
stage_poly r3n3s2 := mul r3n3 s2
stage_poly r2n4 := mul r2 n4
stage_poly r2n4s := mul r2n4 s
stage_poly m6 := sub (add (sub (add (sub r6s5 (scale 6 r5ns4)) (scale 15 r4n2s3))
  (scale 20 r3n3s2)) (scale 15 r2n4s)) (scale 5 n6)
stage_poly sixth := cut (sub (scale 30000 s6) m6)

theorem central_low :
  let m := mons 3 6 4; let s := H m 0; let n := H m 1; let r2 := H m 2
  posDegree 64 (cut (sub (vnum s n r2) (scale 8 (mul s s)))) = true := by
  dsimp only [vnum]
  simp only [← cm_eq, ← s_eq, ← n_eq, ← r2_eq, ← s2_eq, ← n2_eq, ← sr2_eq, ← v_eq, ← lo_eq]
  rfl

theorem central_third_upper :
  let m := mons 3 6 4; let s := H m 0; let n := H m 1; let r2 := H m 2; let r3 := H m 3
  posDegree 96 (cut (sub (scale 7 (mul (mul s s) s)) (m3num s n r2 r3))) = true := by
  dsimp only [m3num]
  simp only [← cm_eq, ← s_eq, ← n_eq, ← r2_eq, ← r3_eq, ← s2_eq, ← s3_eq, ← n2_eq, ← n3_eq,
    ← r3s2_eq, ← ns_eq, ← nsr2_eq, ← m3_eq, ← thirdPos_eq]
  rfl

theorem central_third_lower :
  let m := mons 3 6 4; let s := H m 0; let n := H m 1; let r2 := H m 2; let r3 := H m 3
  posDegree 96 (cut (add (scale 7 (mul (mul s s) s)) (m3num s n r2 r3))) = true := by
  dsimp only [m3num]
  simp only [← cm_eq, ← s_eq, ← n_eq, ← r2_eq, ← r3_eq, ← s2_eq, ← s3_eq, ← n2_eq, ← n3_eq,
    ← r3s2_eq, ← ns_eq, ← nsr2_eq, ← m3_eq, ← thirdNeg_eq]
  rfl

theorem central_fourth :
  let m := mons 3 6 4; let s := H m 0; let n := H m 1; let r2 := H m 2; let r3 := H m 3; let r4 := H m 4
  let v := vnum s n r2
  posDegree 128 (cut (sub (scale 13 (mul v v)) (scale 4 (m4num s n r2 r3 r4)))) = true := by
  dsimp only [vnum,m4num]
  simp only [← cm_eq, ← s_eq, ← n_eq, ← r2_eq, ← r3_eq, ← r4_eq, ← s2_eq, ← s3_eq, ← n2_eq, ← n4_eq,
    ← sr2_eq, ← v_eq, ← v2_eq, ← r4s3_eq, ← ns2_eq, ← ns2r3_eq, ← n2s_eq, ← n2sr2_eq, ← m4_eq, ← fourth_eq]
  rfl

theorem central_sixth :
  let m := mons 3 6 4; let s := H m 0; let n := H m 1; let r2 := H m 2; let r3 := H m 3; let r4 := H m 4; let r5 := H m 5; let r6 := H m 6
  let s3 := mul (mul s s) s
  posDegree 192 (cut (sub (scale 30000 (mul s3 s3)) (m6num s n r2 r3 r4 r5 r6))) = true := by
  dsimp only [m6num]
  simp only [← cm_eq, ← s_eq, ← n_eq, ← r2_eq, ← r3_eq, ← r4_eq, ← r5_eq, ← r6_eq,
    ← s2_eq, ← s3_eq, ← s4_eq, ← s5_eq, ← s6_eq, ← n2_eq, ← n3_eq, ← n4_eq, ← n6_eq,
    ← r6s5_eq, ← r5n_eq, ← r5ns4_eq, ← r4n2_eq, ← r4n2s3_eq, ← r3n3_eq, ← r3n3s2_eq,
    ← r2n4_eq, ← r2n4s_eq, ← m6_eq, ← sixth_eq]
  rfl

-- Coefficient positivity implies positivity of the Horner polynomial at every
-- nonnegative integer argument. The rational and real statement uses the same
-- ordered-ring proof, and the interval substitution is justified in prose.
def eval (a : Poly) (y : Int) : Int := a.foldr (fun c q => c+y*q) 0

theorem eval_nonneg (a : Poly) (y : Int) (hy : 0<=y)
    (ha : ∀ c ∈ a, 0<=c) : 0<=eval a y := by
  induction a with
  | nil => simp [eval]
  | cons c cs ih =>
    have hc := ha c (by simp)
    have hs : ∀ d ∈ cs, 0<=d := fun d hd => ha d (by simp [hd])
    exact Int.add_nonneg hc (Int.mul_nonneg hy (ih hs))

theorem eval_pos (a : Poly) (y : Int) (hy : 0<=y) (ha : positive a = true) : 0<eval a y := by
  cases a with
  | nil => simp [positive] at ha
  | cons c cs =>
    have hp : ∀ d ∈ c::cs, 0<d := by
      simpa [positive, List.all_eq_true] using ha
    exact Int.add_pos_of_pos_of_nonneg (hp c (by simp))
      (Int.mul_nonneg hy (eval_nonneg cs y hy (fun d hd => Int.le_of_lt (hp d (by simp [hd])))))

#print axioms B_eq
#print axioms wide_certificate
#print axioms central_low
#print axioms central_third_upper
#print axioms central_third_lower
#print axioms central_fourth
#print axioms central_sixth
#print axioms eval_pos
end EuclidBernstein2
