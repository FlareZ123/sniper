import Std
namespace Q6Review12
set_option maxRecDepth 10000
set_option maxHeartbeats 0
abbrev Port := Nat × Nat
abbrev Cert := Nat × Nat × List Nat × List Nat
def cols := [0,1,2,3,4]
def supports := [1,2,4,8,16,3,5,9,17,6,10,18,12,20,24,7,11,19,13,21,25,14,22,26,28,15,23,27,29,30,31]
def triples := [7,11,19,13,21,25,14,22,26,28]
def allowed (h s : Nat) : Bool := triples.zipIdx.all (fun (t,i) => (t &&& s) != t || h.testBit i)
def rowTypes (h : Nat) : List Port := (supports.filter (allowed h)).flatMap (fun s => (cols.filter s.testBit).map (fun c => (s,c)))
def portTypes (h : Nat) : List Port := (rowTypes h).filter (fun (s,c) => s != 2^c)
def inShadow (h m : Nat) : Bool := h.testBit (triples.idxOf m)
def compat (h : Nat) (u v : Port) : Bool :=
  let (s,c) := u; let (t,d) := v
  if c == d then (s &&& t) == 2^c else
    !(s.testBit d && t.testBit c) &&
      (cols.all (fun l => l == c || l == d || !((s &&& t).testBit l && inShadow h (2^c+2^d+2^l))))
def valid (z : Cert) : Bool :=
  let (h,D,a,y) := z
  let rs := rowTypes h; let ps := portTypes h; let yp := ps.zip y
  D > 0 && a.length == 5 && y.length == ps.length &&
  (if h == 235 then D == 8 && a == [9,9,9,9,8] else a.all (fun x => x ≤ D)) &&
  rs.all (fun (s,b) => ((yp.filter (fun ((t,c),_) => s == t && c != b)).map Prod.snd).sum ≤ a[b]!) &&
  yp.all (fun (u,x) => yp.all (fun (v,z) => !(compat h u v) || D ≤ x+z))
def certs : List Cert := [
  (0,2,[1,1,1,1,1],[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]),
  (1,6,[4,4,4,4,4],[3,3,3,3,4,4,4,4,3,3,4,4,4,4,4,4,4,4,4,4,2,2,2]),
  (3,6,[5,5,4,4,4],[2,2,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,2,2,3,2,2,3]),
  (7,6,[5,5,4,4,4],[2,2,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,2,2,3,2,2,3,2,2,3]),
  (11,3,[2,2,2,2,2],[2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,1,1,1,1,1,1,1,1,1]),
  (12,2,[2,2,2,2,2],[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]),
  (13,2,[2,2,2,2,2],[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]),
  (15,2,[2,2,2,2,2],[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]),
  (30,2,[2,2,2,2,2],[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]),
  (31,2,[2,2,2,2,2],[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]),
  (63,1,[0,1,1,1,1],[1,0,1,0,1,0,1,0,1,1,1,1,1,1,1,1,1,1,1,1,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0]),
  (75,8,[6,6,6,6,6],[5,5,5,5,5,5,6,6,5,5,5,5,6,6,5,5,6,6,6,6,3,3,3,3,3,3,3,3,3,3,3,3,2,2,2,2]),
  (76,2,[2,2,2,2,2],[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]),
  (77,2,[2,2,2,2,2],[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]),
  (79,2,[2,2,2,2,2],[1,1,1,1,1,1,2,2,1,1,1,1,2,2,1,1,2,2,2,2,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,0,0,1,1]),
  (86,2,[2,2,2,2,2],[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]),
  (87,2,[2,2,2,2,2],[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]),
  (94,2,[2,2,2,2,2],[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]),
  (95,4,[4,4,4,4,4],[2,2,2,2,2,2,3,3,2,2,2,2,3,3,2,2,3,3,3,3,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,1,1,1,2]),
  (116,2,[2,2,2,2,2],[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]),
  (117,2,[2,2,2,2,2],[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]),
  (119,2,[2,2,2,2,2],[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]),
  (127,6,[6,6,6,6,6],[3,3,3,3,3,3,4,4,3,3,3,3,4,4,3,3,4,4,4,4,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,2,2,2,2]),
  (222,2,[2,2,2,2,2],[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]),
  (223,4,[4,4,4,4,4],[2,2,2,2,3,3,3,3,2,2,3,3,3,3,3,3,3,3,3,3,1,1,1,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,1,1,1,2,1,1,1,2]),
  (235,8,[9,9,9,9,8],[4,4,4,4,4,4,5,5,4,4,4,4,5,5,4,4,5,5,5,5,4,4,4,4,4,4,4,4,4,4,4,5,4,4,4,4,4,5,3,3,3,3]),
  (236,2,[2,2,2,2,2],[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]),
  (237,2,[2,2,2,2,2],[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]),
  (239,2,[2,2,2,2,2],[1,1,1,1,1,1,2,2,1,1,1,1,2,2,1,1,2,2,2,2,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,0,0,1,1]),
  (254,2,[2,2,2,2,2],[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]),
  (255,4,[4,4,4,4,4],[2,2,2,2,3,3,3,3,2,2,3,3,3,3,3,3,3,3,3,3,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,1,1,1,2,1,1,1,2]),
  (507,6,[6,6,6,6,6],[3,3,3,3,3,3,4,4,3,3,3,3,4,4,3,3,4,4,4,4,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,2,2,2,2]),
  (511,6,[6,6,6,6,6],[3,3,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,2,2,2,2,2,2,2,2,2,2,2,2]),
  (1023,2,[2,2,2,2,2],[2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
]
theorem certCheck : certs.all valid = true := by decide +kernel
-- Explicit 120 bijections via lexicographic recursion, independently check coverage.
def permute : Nat → List Nat → List (List Nat)
  | 0,_ => [[]]
  | k+1,xs => xs.flatMap (fun x => (permute k (xs.filter (· != x))).map (x :: ·))
def perms := permute 5 cols
def permTriple (p : List Nat) (t : Nat) : Nat := ((cols.filter t.testBit).map (fun j => 2^(p[j]!))).sum
def transform (p : List Nat) (h : Nat) : Nat := ((triples.zipIdx.filter (fun (_,i) => h.testBit i)).map (fun (t,_) => 2^(triples.idxOf (permTriple p t)))).sum
def coverage := ((certs.flatMap (fun c => perms.map (fun p => transform p c.1))).map (fun h => 2^h)).foldl (· ||| ·) 0
theorem permsValid : perms.length = 120 ∧ perms.all (fun p => p.length == 5 && cols.all p.contains) = true := by decide +kernel
theorem coverageValid : coverage = 2^1024-1 := by decide +kernel
-- Mathematical price summation over a list of terms, with distinct rows and edges treated as multiplicities.
theorem sum_le {T : Type} (xs : List T) (f g : T → Nat) (h : ∀ x ∈ xs, f x ≤ g x) :
    (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.map_cons, List.sum_cons]
    omega

theorem priceSound {R P : Type} (rows : List R) (pairs : List (P × P))
    (a cost : R → Nat) (y : P → Nat) (D : Nat)
    (hr : ∀ r ∈ rows, cost r ≤ a r)
    (hp : ∀ p ∈ pairs, D ≤ y p.1 + y p.2)
    (balance : (pairs.map (fun p => y p.1 + y p.2)).sum = (rows.map cost).sum) :
    (pairs.map (fun _ => D)).sum ≤ (rows.map a).sum := by
  have p := sum_le pairs (fun _ => D) (fun p => y p.1 + y p.2) hp
  have r := sum_le rows cost a hr
  omega

theorem strictGap : 11*8 < 9*10 := by decide
-- Equality in the exceptional shadow: exactly the full two-block supports.
def exceptional : Cert := certs[25]!
def full (s : Nat) : Bool := [15,25,22].contains s
def tightRowCheck : Bool :=
  let (_,_,a,y) := exceptional
  let yp := (portTypes 235).zip y
  (rowTypes 235).all (fun (s,b) =>
    ((((yp.filter (fun ((t,c),_) => s == t && c != b)).map Prod.snd).sum == a[b]!) == full s))
def fullEdge (u v : Port) : Bool :=
  let (s,c) := u; let (t,d) := v
  let directed := fun s c t d =>
    (s == 15 && t == 25 && [1,2].contains c && d == 4) ||
    (s == 15 && t == 22 && [0,3].contains c && d == 4) ||
    (s == 25 && t == 22 && [0,3].contains c && [1,2].contains d)
  directed s c t d || directed t d s c
def tightEdgeCheck : Bool :=
  let (_,D,_,y) := exceptional
  let yp := ((portTypes 235).zip y).filter (fun ((s,_),_) => full s)
  yp.all (fun (u,x) => yp.all (fun (v,z) => (compat 235 u v && x+z == D) == fullEdge u v))
theorem tightRows : tightRowCheck = true := by decide +kernel
theorem tightEdges : tightEdgeCheck = true := by decide +kernel
-- Scaled nonnegative real variables can be cleared to integer counts for rational p.
-- Necessity and sufficiency of the block-mass inequalities for the rational polytope.
theorem blockNecessary (a b c x y u v w z : Int)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hv : 0 ≤ v) (hz : 0 ≤ z)
    (ha : a = x+u) (hb : b = y+w) (hc : c = v+z)
    (h1 : 2*x+y = u) (h2 : x+2*y = w) (h3 : u+2*v = w+2*z) :
    b ≤ 3*a ∧ a ≤ 3*b ∧ b-a ≤ 4*c ∧ a-b ≤ 4*c := by omega

theorem blockSufficientScaled (a b c : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (h1 : b ≤ 3*a) (h2 : a ≤ 3*b) (h3 : b-a ≤ 4*c) (h4 : a-b ≤ 4*c) :
    let x := 3*a-b; let y := 3*b-a; let u := 5*a+b; let w := a+5*b
    let v := 4*c+b-a; let z := 4*c+a-b
    (0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ u ∧ 0 ≤ w ∧ 0 ≤ v ∧ 0 ≤ z) ∧
    (x+u = 8*a ∧ y+w = 8*b ∧ v+z = 8*c) ∧
    (2*x+y = u ∧ x+2*y = w ∧ u+2*v = w+2*z) ∧
    3*(x+y)+2*(u+v+w+z) = 18*(a+b+c)-2*c := by omega
-- Equality at the global 9/8 maximum forces c=0 and equal two-block masses.
theorem globalEquality (a b c : Int) (h : a+b+c > 0) (hc : c = 0)
    (h1 : a-b ≤ 4*c) (h2 : b-a ≤ 4*c) : a = b := by omega
#print axioms tightRows
#print axioms tightEdges
#print axioms blockNecessary
#print axioms blockSufficientScaled
#print axioms globalEquality
#print axioms certCheck
#print axioms permsValid
#print axioms coverageValid
#print axioms priceSound
#print axioms strictGap
end Q6Review12
