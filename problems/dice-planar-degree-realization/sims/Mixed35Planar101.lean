import Std

namespace Mixed35Planar101

-- The actual local high increments and low-degree counts.
def inc (k i : Nat) : Nat :=
  if k == 0 then 0 else if k == 1 then 1 else if k == 5 then 4 else
  if i == k - 2 then 3 else 2

def lc (k : Nat) : Nat := if k == 0 then 0 else if k == 1 then 1 else if k == 5 then 3 else 2
def lf (k : Nat) : Nat := if k < 2 then 0 else if k == 5 then 3 else 1

def vert (m n i j : Nat) : Nat := (i % m) * n + j % n

def corners (m n i j a : Nat) : List Nat :=
  if a == 0 then [vert m n i j, vert m n i (j+1), vert m n (i+1) (j+1)]
  else [vert m n i j, vert m n (i+1) j, vert m n (i+1) (j+1)]

def faceList (m n : Nat) : List (Nat × Nat × Nat) :=
  (List.range m).flatMap fun i => (List.range n).flatMap fun j => [(i,j,0),(i,j,1)]

def code (n : Nat) (p : List Nat) (i j a : Nat) : Nat := p[2*(i*n+j)+a]!

def sumAt (m n v : Nat) (p : List Nat) : Nat :=
  6 + ((faceList m n).map fun (i,j,a) =>
    let cs := corners m n i j a
    let k := code n p i j a
    ((List.range 3).map fun r => if cs[r]! == v then inc k r else 0).sum).sum

def profile (m n d c f : Nat) (p : List Nat) : Bool :=
  p.length == 2*m*n && p.all (fun k => k <= 5) &&
  (List.range (m*n)).all (fun v => sumAt m n v p == d) &&
  (p.map lc).sum == c && (p.map lf).sum == f

def stripReady (n : Nat) (p : List Nat) : Bool :=
  (List.range n).all fun j =>
    let x := code n p 0 j 1
    let y := code n p 0 ((j+n-1)%n) 0
    x == 2 || x == 3 || x == 5 || y == 3 || y == 4 || y == 5

def p13 : List Nat := [1,1,1,1,1,4,1,0,1,3,1,1,1,2,1,1,1,1]
def p21 : List Nat := [1,3,0,0,2,3,2,0,1,0,1,0,1,2,2,2,1,2,0,1].map (·+2)
def p22 : List Nat := [2,3,0,0,0,3,0,0,0,1,1,3,1,2,0,2,3,1,0,1].map (·+2)
def p23 : List Nat := [2,3,0,3,0,1,2,1,1,1,0,3,2,2,2,3,3,3,0,1].map (·+2)
def p24 : List Nat := [1,3,1,3,3,1,2,0,2,1,2,3,3,2,2,0,3,3,1,3].map (·+2)
def p25 : List Nat := [2,3,3,3,3,1,3,3,3,0,0,3,3,1,2,1,3,0,0,2].map (·+2)

theorem cert13 : profile 3 3 13 20 3 p13 = true := by decide
theorem cert21 : profile 2 5 21 42 24 p21 = true ∧ stripReady 5 p21 = true := by decide
theorem cert22 : profile 2 5 22 44 28 p22 = true ∧ stripReady 5 p22 = true := by decide
theorem cert23 : profile 2 5 23 46 32 p23 = true ∧ stripReady 5 p23 = true := by decide
theorem cert24 : profile 2 5 24 48 36 p24 = true ∧ stripReady 5 p24 = true := by decide
theorem cert25 : profile 2 5 25 50 40 p25 = true ∧ stripReady 5 p25 = true := by decide

-- For the analytic orientation construction, t is the extra high degree.
def orient (t i j a : Nat) : Nat :=
  if t == 0 then 1 else if t == 4 then 2 else if t == 2 then
    if (i+j)%2 == 0 then 3 else 1
  else
    let x := if a == 0 then i%2 else j%2
    let y := if a == 0 then j%2 else i%2
    if x == 0 then (if y == 0 then 1 else 2) else (if y == 0 then 3 else 4)

def orientPattern (t u : Nat) : List Nat :=
  (faceList 2 2).map fun (i,j,a) => orient (if a==0 then t else u) i j a

theorem cert14 : profile 2 2 14 10 2 (orientPattern 2 0) = true := by decide
theorem cert15 : profile 2 2 15 11 3 (orientPattern 3 0) = true := by decide
theorem cert16 : profile 2 2 16 12 4 (orientPattern 4 0) = true := by decide
theorem cert17 : profile 2 2 17 13 5 (orientPattern 2 3) = true := by decide
theorem cert18 : profile 2 2 18 14 6 (orientPattern 2 4) = true := by decide
theorem cert19 : profile 2 2 19 15 7 (orientPattern 3 4) = true := by decide
theorem cert20 : profile 2 2 20 16 8 (orientPattern 4 4) = true := by decide

-- Arithmetic after the topological counting lemmas in the manuscript.
theorem quinticBound (H b q S bstar F : Int)
    (h1 : bstar = b-q) (h2 : S = 2*H-4-bstar)
    (h3 : F <= S+3*bstar+2*q) : F <= 2*H-4+2*b := by omega

theorem necessary35 (H D C F O a b : Int)
    (ha : 0<=a) (hb : 0<=b)
    (hD : D=8*H+2*(C+F)-16-2*a-b)
    (hO : O<=4*a+3*b+2*F) (hF : F<=2*H-4+2*b) :
    2*C+2*F>=D-8*H+16 ∧
    6*C+8*F>=3*D-24*H+O+48 ∧
    4*C+3*F>=2*D-18*H+36 := by omega

theorem necessaryFull (H D C F O a b l1 l2 l4 h z : Int)
    (ha : 0<=a) (hb : 0<=b) (_hh : 0<=h) (hz : 0<=z)
    (hleaf : h+z<=l1)
    (hD : D=8*H+2*(l2+C+l4+F)-16-2*a-b+h)
    (hO : O<=4*a+3*b+2*(l2+l4+F+z)+h)
    (hF : F<=2*H-4+2*b+z) :
    let E := l1+2*l2+2*l4
    E+2*C+2*F>=D-8*H+16 ∧
    4*E+6*C+8*F>=3*D-24*H+O+48 ∧
    2*E+4*C+3*F>=2*D-18*H+36 := by omega

theorem lowRange (H D O E C F : Int)
    (_hH : 0<=H) (hD : D+O<=12*H) (ho : 0<=O)
    (he : 0<=E) (hc : 0<=C) (hf : 0<=F)
    (hI : E+3*C+F>=D-6*H) :
    E+2*C+2*F>=D-8*H ∧
    4*E+6*C+8*F>=3*D-24*H+O ∧
    2*E+4*C+3*F>=2*D-18*H := by omega

theorem interior123 (H D O E C F : Int)
    (hI : E+3*C+F=D-6*H) (hII : E+2*C+2*F=D-8*H)
    (hIII : 4*E+6*C+8*F=3*D-24*H+O) :
    E=12*H+2*O-D ∧ 2*C=D-8*H-O ∧ 2*F=D-12*H-O := by omega

theorem interior124 (H D E C F : Int)
    (hI : E+3*C+F=D-6*H) (hII : E+2*C+2*F=D-8*H)
    (hIV : 2*E+4*C+3*F=2*D-18*H) :
    E=D-20*H ∧ C=4*H ∧ F=2*H := by omega

theorem interior134_impossible (H D O E C F : Int)
    (hH : 0<H) (ho : O<=H) (he : 0<=E)
    (hI : E+3*C+F=D-6*H) (hII : E+2*C+2*F>=D-8*H)
    (hIII : 4*E+6*C+8*F=3*D-24*H+O)
    (hIV : 2*E+4*C+3*F=2*D-18*H) : False := by omega

theorem interior234_impossible (H D O E C F : Int)
    (hH : 0<H) (ho : O<=H) (he : 0<=E)
    (hII : E+2*C+2*F=D-8*H) (hIII : 4*E+6*C+8*F=3*D-24*H+O)
    (hIV : 2*E+4*C+3*F=2*D-18*H) : False := by omega

theorem interior124_feasible (H D O : Int) (hH : 0<=H) (hD : 20*H<=D) (ho : O<=H) :
    let E := D-20*H
    let C := 4*H
    let F := 2*H
    0<=E ∧ E+3*C+F=D-6*H ∧ E+2*C+2*F=D-8*H ∧
    4*E+6*C+8*F>=3*D-24*H+O ∧ 2*E+4*C+3*F=2*D-18*H := by omega

theorem strongerSubset (E C F H D k : Int)
    (h : 2*E+4*C+3*(F+k)>=2*D-18*H+36) :
    2*E+4*C+3*F>=2*D-18*H-3*k+36 := by omega

theorem crossingCounterexample (k : Int) (hk : 0<k) :
    let H := 10*k
    let D := 230*k
    let C := 47*k
    let F := 33*k
    3*C+F>D-6*H ∧ 2*C+2*F>D-8*H ∧
    6*C+8*F>3*D-24*H ∧ 4*C+3*F>2*D-18*H ∧
    4*C+3*F<2*(200*k)-18*(5*k)-3*(5*k) := by omega

#print axioms cert13
#print axioms cert21
#print axioms cert22
#print axioms cert23
#print axioms cert24
#print axioms cert25
#print axioms cert14
#print axioms cert15
#print axioms cert16
#print axioms cert17
#print axioms cert18
#print axioms cert19
#print axioms cert20
#print axioms quinticBound
#print axioms necessary35
#print axioms necessaryFull
#print axioms lowRange
#print axioms interior123
#print axioms interior124
#print axioms interior134_impossible
#print axioms interior234_impossible
#print axioms interior124_feasible
#print axioms strongerSubset
#print axioms crossingCounterexample

end Mixed35Planar101
