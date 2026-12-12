import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace FiskNewtonDiagonal43

abbrev Poly := List Rat

def trim (p : Poly) : Poly := (p.reverse.dropWhile (· == 0)).reverse

def pa : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::pa p q

def ps (c : Rat) (p : Poly) : Poly := p.map (c*·)

def pm : Poly → Poly → Poly
  | [], _ => []
  | a::p, q => pa (ps a q) (0::pm p q)

def ppow (p : Poly) : Nat → Poly
  | 0 => [1]
  | n+1 => pm p (ppow p n)

def pd (p : Poly) : Poly := p.tail.mapIdx (fun i a => a * (i+1 : Nat))

def zpow (n : Nat) : Poly := List.replicate n 0 ++ [1]

def w : Poly := [1,-4]

/-- A formal function p(z)*(1-4z)^(-e/2). The valid flag detects parity mistakes. -/
structure F where
  e : Int
  p : Poly
  valid : Bool := true
  deriving Repr

def zeroF : F := ⟨0, [], true⟩
def oneF : F := ⟨0,[1],true⟩
def scaleF (a : F) (c : Rat) : F := ⟨a.e, trim (ps c a.p), a.valid⟩
def addF (a b : F) : F :=
  if a.p.isEmpty then {b with valid := a.valid && b.valid}
  else if b.p.isEmpty then {a with valid := a.valid && b.valid}
  else
    let e := max a.e b.e
    let da := e-a.e
    let db := e-b.e
    ⟨e, trim (pa (pm a.p (ppow w (da/2).toNat)) (pm b.p (ppow w (db/2).toNat))),
      a.valid && b.valid && da%2==0 && db%2==0⟩
def mulF (a b : F) : F := ⟨a.e+b.e, trim (pm a.p b.p), a.valid && b.valid⟩
def derivF (a : F) : F := ⟨a.e+2, trim (pa (pm (pd a.p) w) (ps (2*(a.e : Rat)) a.p)), a.valid⟩
def dn (a : F) : Nat → F
  | 0 => a
  | n+1 => derivF (dn a n)
def zF (n : Nat) : F := ⟨0,zpow n,true⟩
def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def sumF (xs : List F) : F := xs.foldl addF zeroF

def sameF (a b : F) : Bool :=
  let c := addF a (scaleF b (-1))
  c.valid && c.p.isEmpty

abbrev Series := List F

def R := 6
def base (a : F) : Series := a :: List.replicate R zeroF
def atS (s : Series) (i : Nat) : F := s[i]?.getD zeroF
def sscale (s : Series) (c : Rat) : Series := s.map (fun a => scaleF a c)
def sadd (xs : List Series) : Series := (List.range (R+1)).map (fun i => sumF (xs.map (fun x => atS x i)))
def sh (s : Series) : Series := zeroF :: s.take R

/-- Truncated in overlap t, but exact as functions of z (no z-degree truncation). -/
def star (a b : Series) : Series := (List.range (R+1)).map fun k =>
  sumF ((List.range (k+1)).flatMap fun i => (List.range (k-i+1)).map fun j =>
    let r := k-i-j
    let x := atS a i
    let y := atS b j
    if x.p.isEmpty || y.p.isEmpty then {zeroF with valid := x.valid && y.valid}
    else scaleF (dn (mulF (zF (2*r)) (mulF (dn x r) (dn y r))) r) (1 / (fact r : Rat)))

def P : Series := base ⟨1,[1],true⟩
def C : Series := base ⟨-1,[1],true⟩
def Q : Series := base (mulF (zF 1) (derivF (atS P 0)))
def Z : Series := base (zF 1)
def O : Series := base oneF
def D : Series := sadd [star C C, sscale O (-1), sscale Z 4]
def PC : Series := star P C
def PP : Series := star P P

def G : Series := sadd [
  star D (sadd [sscale (star Z P) 4, sscale P (-1), sscale C 2, sscale (sh Q) (-4)]),
  sh (sadd [star P (sadd [PP,sscale O (-3),sscale Z 4]),sscale C 2,
     sscale (star Q (sadd [sscale O 2,sscale PC (-1),sh O])) (-4)])]
def M : Series := sadd [D,sscale (star Z D) (-4),sscale (sh (sadd [PP,O,sscale Z 4])) (-1),
  sscale (sh PC) 2,sscale (sh (star Z PP)) 8,sscale (sh (star Q (sadd [C,sh P]))) (-4)]

def form (e : Int) (a : Nat) (c : Rat) (p : Poly) : F := ⟨e, List.replicate a 0 ++ ps c p,true⟩

def gTable : Series := [zeroF,zeroF,
  form 9 2 16 [1],
  form 15 1 32 [1,24,48,128],
  form 21 2 1152 [15,408,1904,2304,2048],
  form 27 2 4608 [3,3528,105840,748800,1566720,1179648,524288],
  form 33 3 921600 [63,26952,866160,7984512,26028032,31457280,15728640,4194304]]

def mTable : Series := [zeroF,zeroF,
  form 8 2 48 [1],
  form 14 1 96 [1,20,12,48],
  form 20 2 34560 [1,24,85,40,48],
  form 26 3 4838400 [5,140,854,1288,448,256],
  form 32 4 812851200 [35,1120,9471,26096,22240,5760,1920]]

def checkSeries (a b : Series) : Bool := (List.range (R+1)).all (fun k => sameF (atS a k) (atS b k))

-- Keep separate declarations so a failed row is easy to identify.
theorem g0 : sameF (atS G 0) (atS gTable 0) = true := by decide +kernel
theorem g1 : sameF (atS G 1) (atS gTable 1) = true := by decide +kernel
theorem g2 : sameF (atS G 2) (atS gTable 2) = true := by decide +kernel
theorem g3 : sameF (atS G 3) (atS gTable 3) = true := by decide +kernel
theorem g4 : sameF (atS G 4) (atS gTable 4) = true := by decide +kernel
theorem g5 : sameF (atS G 5) (atS gTable 5) = true := by decide +kernel
theorem g6 : sameF (atS G 6) (atS gTable 6) = true := by decide +kernel
theorem m0 : sameF (atS M 0) (atS mTable 0) = true := by decide +kernel
theorem m1 : sameF (atS M 1) (atS mTable 1) = true := by decide +kernel
theorem m2 : sameF (atS M 2) (atS mTable 2) = true := by decide +kernel
theorem m3 : sameF (atS M 3) (atS mTable 3) = true := by decide +kernel
theorem m4 : sameF (atS M 4) (atS mTable 4) = true := by decide +kernel
theorem m5 : sameF (atS M 5) (atS mTable 5) = true := by decide +kernel
theorem m6 : sameF (atS M 6) (atS mTable 6) = true := by decide +kernel

/-- (a+b*h) falling/rising product, as a polynomial in h. -/
def pf (a b : Rat) (n : Nat) : Poly :=
  (List.range n).foldl (fun p (j : Nat) => pm p [a-(j:Rat), b]) [1]
def pr (a : Rat) (n : Nat) : Poly :=
  (List.range n).foldl (fun p (j : Nat) => pm p [a+(j:Rat),1]) [1]
def rise (a : Rat) (n : Nat) : Rat :=
  (List.range n).foldl (fun p (j : Nat) => p*(a+(j:Rat))) 1

def pSum (pss : List Poly) : Poly := trim (pss.foldl pa [])
def pShift1 (p : Poly) : Poly := p.foldr (fun a q => pa [a] (pm [1,1] q)) []

-- Normalization by the leading diagonal, h=k-4. Every nonzero
-- numerator monomial satisfies 0 <= r+j-4 <= 3(r-2).
def normValid (tab : Series) (r : Nat) : Bool :=
  let p := (atS tab r).p
  (List.range p.length).all (fun j => p[j]! == 0 || (4 <= r+j && r+j-4 <= 3*(r-2)))
def norm (tab : Series) (a c : Rat) (r : Nat) : Poly :=
  let p := (atS tab r).p
  let d := 3*(r-2)
  pSum ((List.range p.length).map fun j =>
    let x := p[j]!
    let n := r+j-4
    if x == 0 then [] else
      ps (x/(c*(4^n:Nat)*rise a d)) (pm (pr a (d-n)) (pf 0 1 n)))

def gn (r : Nat) := norm gTable (9/2) 16 r
def mn (r : Nat) := norm mTable 4 48 r

def linear (r t u : Nat) : Poly :=
  let a := 4-(r:Rat)
  let b := 5-(t:Rat)
  ps (1/(fact u:Rat)) (pm (pf a 1 u) (pm (pf b 1 u) (pf (a+b) 2 u)))

/-- Coefficient of f_(2k-3-d) in H_k, after multiplying by
(k-3)/(2*g_(k,2)*m_(k,2)). The polynomial variable is h=k-4. -/
def cross (d : Nat) : Poly := pSum ((List.range (d+1)).flatMap fun i =>
  (List.range (d-i+1)).map fun j =>
    let r := i+2
    let t := j+2
    let u := d-i-j
    pm (linear r t u) (pa
       (pm [9,2] (pm (mn r) (pShift1 (gn t))))
       (ps (-1) (pm [8,2] (pm (gn r) (pShift1 (mn t)))))))

def nonnegPoly (p : Poly) : Bool := p.all (fun a => decide (0<=a))

def eval (p : Poly) (h : Rat) : Rat := p.foldr (fun a v => a+h*v) 0

theorem eval_nonneg (p : Poly) (h : Rat) (hh : 0<=h) (hp : nonnegPoly p = true) : 0<=eval p h := by
  induction p with
  | nil => simp [eval]
  | cons a p ih =>
    simp only [nonnegPoly, List.all_cons, Bool.and_eq_true, decide_eq_true_eq] at hp
    change 0 <= a + h * eval p h
    exact Rat.add_nonneg hp.1 (Rat.mul_nonneg hh (ih hp.2))

theorem validNorms : (List.range 5).all (fun i => normValid gTable (i+2) && normValid mTable (i+2)) = true := by decide +kernel

theorem c0 : nonnegPoly (cross 0) = true := by decide +kernel
theorem c1 : nonnegPoly (cross 1) = true := by decide +kernel
theorem c2 : nonnegPoly (cross 2) = true := by decide +kernel
theorem c3 : nonnegPoly (cross 3) = true := by decide +kernel
theorem c4 : nonnegPoly (cross 4) = true := by decide +kernel

theorem all_h (d : Nat) (hd : d<=4) (h : Rat) (hh : 0<=h) : 0<=eval (cross d) h := by
  apply eval_nonneg _ _ hh
  have hc : d=0 ∨ d=1 ∨ d=2 ∨ d=3 ∨ d=4 := by omega
  rcases hc with h0|h1|h2|h3|h4
  · simpa [h0] using c0
  · simpa [h1] using c1
  · simpa [h2] using c2
  · simpa [h3] using c3
  · simpa [h4] using c4

#print axioms g6
#print axioms m6
#print axioms validNorms
#print axioms c0
#print axioms c1
#print axioms c2
#print axioms c3
#print axioms c4
#print axioms all_h
end FiskNewtonDiagonal43
