import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ShortScale89

abbrev Ray := Int × Int
abbrev Pair := Ray × Ray

def absZ (x : Int) : Int := Int.ofNat x.natAbs
def dot (p q : Ray) : Int := p.1*q.1 + p.2*q.2
def reflect (p : Ray) : Ray := (-p.1,p.2)
def normal (p : Ray) : Ray := (p.2,-p.1)

def parent (a b : Nat) : Nat × Nat :=
  let x := if a = 1 then 1 else ((List.range a).map (·+1)).find? (fun x => (x*b)%a == 1) |>.getD 0
  (x,(x*b-1)/a)

def ancestors : Nat → Nat → Nat → List (Nat × Nat)
  | 0, _, _ => []
  | fuel+1, a, b =>
    if a = 0 ∨ b = 0 then [] else
      let (x,y) := parent a b
      (a,b) :: (ancestors fuel x y ++ ancestors fuel (a-x) (b-y))

def signedAnc (p : Ray) : List Ray :=
  let a := p.1.natAbs
  let b := p.2.toNat
  ((ancestors (a+b+1) a b).map (fun (x,y) => (if p.1 < 0 then -Int.ofNat x else Int.ofNat x,Int.ofNat y))).eraseDups

def terminals : List Ray :=
  ((List.range 14).flatMap fun ai => (List.range 9).map fun bi => (ai+1,bi+1)).filterMap fun (a,b) =>
    let r := min (a%b) (b-a%b)
    if Nat.gcd a b = 1 ∧ b-r < 5 ∧ a-r < 10 then some (Int.ofNat a,Int.ofNat b) else none

def rayLE (p q : Ray) : Bool := decide (p.1 < q.1 ∨ (p.1 = q.1 ∧ p.2 ≤ q.2))
def sortPair (p q : Ray) : Pair := if rayLE p q then (p,q) else (q,p)
def pairLE (p q : Pair) : Bool := (rayLE p.1 q.1 && !(p.1 == q.1)) || (p.1 == q.1 && rayLE p.2 q.2)
def canon (p q : Ray) : Pair :=
  let k := sortPair p q
  let l := sortPair (reflect p) (reflect q)
  if pairLE k l then k else l

def mcount (p q : Ray) : Nat := ((signedAnc p ++ signedAnc q).eraseDups).length+2

def orientedTerminals : List Ray := terminals ++ terminals.map reflect

def pairsFor (p : Ray) : List Pair :=
  (orientedTerminals.filter fun q => (p,q) == canon p q &&
    !(p.2 == 1 && q.2 == 1) && !(signedAnc q).contains p && !(signedAnc p).contains q && mcount p q > 11).map (fun q => (p,q))

def pairs : List Pair := orientedTerminals.flatMap pairsFor

structure Cert where
  d : Int
  t : Int
  l : Int
  m : Int
  n : Int
  deriving Repr

def seeds : List Cert := [
  ⟨12,5,0,0,0⟩,⟨17,12,0,0,0⟩,⟨32,7,0,0,0⟩,⟨1,0,5,9,0⟩,
  ⟨1,0,5,0,9⟩,⟨15,4,0,36,0⟩,⟨1,0,5,0,6⟩,⟨22,7,0,0,0⟩,
  ⟨2,1,10,0,0⟩,⟨5,3,0,14,0⟩,⟨2,1,0,0,0⟩,⟨1,0,5,6,0⟩,
  ⟨5,4,0,0,0⟩,⟨31,11,0,40,0⟩,⟨7,6,0,14,0⟩,⟨5,1,0,0,0⟩,
  ⟨6,5,32,0,0⟩,⟨31,6,0,0,0⟩,⟨5,4,25,0,0⟩,⟨1,0,5,0,7⟩,
  ⟨1,0,5,0,8⟩,⟨1,0,0,5,0⟩,⟨5,4,32,0,0⟩,⟨1,1,5,6,0⟩]

def certs : List Cert := seeds.flatMap fun c =>
  [c, {c with t := c.d-c.t}, {c with m := c.n, n := c.m}, {c with t := c.d-c.t, m := c.n, n := c.m}]

def checkAt (p q : Ray) (c : Cert) (g : Ray) : Bool :=
  let u := absZ g.1
  let v := absZ g.2
  let up := absZ (g.1+g.2)
  let um := absZ (g.2-g.1)
  decide (c.t*absZ (dot p g)+(c.d-c.t)*absZ (dot q g) >= 5*c.d*u+c.l*(v-u)+c.m*(up-v)+c.n*(um-v))

def certValid (p q : Ray) (c : Cert) : Bool :=
  decide (c.d > 0 ∧ c.t >= 0 ∧ c.t <= c.d ∧ c.l >= 0 ∧ c.m >= 0 ∧ c.n >= 0) &&
  ([(1,0),(0,1),(1,1),(-1,1),p,q].map normal).all (checkAt p q c)

def hasCert (P : Pair) : Bool := certs.any (certValid P.1 P.2)
def residual : List Pair := pairs.filter (!hasCert ·)

def expected : List Pair := ([( (1,5),(-5,1)),((1,5),(-5,4)),((1,5),(6,1)),((1,5),(-7,3)),((1,5),(-7,4)),((1,5),(9,4)),((3,7),(-5,1)),((3,7),(6,1)),((4,5),(-5,1)),((4,5),(-5,4)),((4,5),(6,1)),((4,5),(9,4)),((4,7),(-5,1)),((4,7),(6,1))] : List Pair).map (fun (p,q) => canon p q)

theorem terminal_rectangle (a b r : Nat) (hb : b < 5+r) (ha : a < 10+r) (hr : 2*r ≤ b) : b<10 ∧ a<15 := by omega

theorem single_terminal_bound : (terminals.filter (fun p => p.2 > 1)).all (fun p => decide ((signedAnc p).length+2 ≤ 11)) = true := by decide

theorem pair_count : pairs.length = 474 := by decide


def classified (p : Ray) : Bool :=
  let rs := (pairsFor p).filter (!hasCert ·)
  let ex := expected.filter (fun q => q.1 == p)
  (rs.length == ex.length) && rs.all (fun q => ex.contains q && mcount q.1 q.2 == 12) && ex.all rs.contains

theorem oriented_eval : orientedTerminals = [(1,1),(1,2),(1,3),(1,4),(1,5),(2,1),(2,3),(2,5),(3,1),(3,2),(3,4),(3,5),(3,7),(4,1),(4,3),(4,5),(4,7),(5,1),(5,2),(5,3),(5,4),(6,1),(6,5),(7,1),(7,2),(7,3),(7,4),(7,5),(8,1),(8,3),(8,5),(9,1),(9,2),(9,4),(9,5),(10,3),(10,7),(11,7),(-1,1),(-1,2),(-1,3),(-1,4),(-1,5),(-2,1),(-2,3),(-2,5),(-3,1),(-3,2),(-3,4),(-3,5),(-3,7),(-4,1),(-4,3),(-4,5),(-4,7),(-5,1),(-5,2),(-5,3),(-5,4),(-6,1),(-6,5),(-7,1),(-7,2),(-7,3),(-7,4),(-7,5),(-8,1),(-8,3),(-8,5),(-9,1),(-9,2),(-9,4),(-9,5),(-10,3),(-10,7),(-11,7)] := by decide
theorem block_0 : classified (1,1) = true := by decide
theorem block_1 : classified (1,2) = true := by decide
theorem block_2 : classified (1,3) = true := by decide
theorem block_3 : classified (1,4) = true := by decide
theorem block_4 : classified (1,5) = true := by decide
theorem block_5 : classified (2,1) = true := by decide
theorem block_6 : classified (2,3) = true := by decide
theorem block_7 : classified (2,5) = true := by decide
theorem block_8 : classified (3,1) = true := by decide
theorem block_9 : classified (3,2) = true := by decide
theorem block_10 : classified (3,4) = true := by decide
theorem block_11 : classified (3,5) = true := by decide
theorem block_12 : classified (3,7) = true := by decide
theorem block_13 : classified (4,1) = true := by decide
theorem block_14 : classified (4,3) = true := by decide
theorem block_15 : classified (4,5) = true := by decide
theorem block_16 : classified (4,7) = true := by decide
theorem block_17 : classified (5,1) = true := by decide
theorem block_18 : classified (5,2) = true := by decide
theorem block_19 : classified (5,3) = true := by decide
theorem block_20 : classified (5,4) = true := by decide
theorem block_21 : classified (6,1) = true := by decide
theorem block_22 : classified (6,5) = true := by decide
theorem block_23 : classified (7,1) = true := by decide
theorem block_24 : classified (7,2) = true := by decide
theorem block_25 : classified (7,3) = true := by decide
theorem block_26 : classified (7,4) = true := by decide
theorem block_27 : classified (7,5) = true := by decide
theorem block_28 : classified (8,1) = true := by decide
theorem block_29 : classified (8,3) = true := by decide
theorem block_30 : classified (8,5) = true := by decide
theorem block_31 : classified (9,1) = true := by decide
theorem block_32 : classified (9,2) = true := by decide
theorem block_33 : classified (9,4) = true := by decide
theorem block_34 : classified (9,5) = true := by decide
theorem block_35 : classified (10,3) = true := by decide
theorem block_36 : classified (10,7) = true := by decide
theorem block_37 : classified (11,7) = true := by decide
theorem block_38 : classified (-1,1) = true := by decide
theorem block_39 : classified (-1,2) = true := by decide
theorem block_40 : classified (-1,3) = true := by decide
theorem block_41 : classified (-1,4) = true := by decide
theorem block_42 : classified (-1,5) = true := by decide
theorem block_43 : classified (-2,1) = true := by decide
theorem block_44 : classified (-2,3) = true := by decide
theorem block_45 : classified (-2,5) = true := by decide
theorem block_46 : classified (-3,1) = true := by decide
theorem block_47 : classified (-3,2) = true := by decide
theorem block_48 : classified (-3,4) = true := by decide
theorem block_49 : classified (-3,5) = true := by decide
theorem block_50 : classified (-3,7) = true := by decide
theorem block_51 : classified (-4,1) = true := by decide
theorem block_52 : classified (-4,3) = true := by decide
theorem block_53 : classified (-4,5) = true := by decide
theorem block_54 : classified (-4,7) = true := by decide
theorem block_55 : classified (-5,1) = true := by decide
theorem block_56 : classified (-5,2) = true := by decide
theorem block_57 : classified (-5,3) = true := by decide
theorem block_58 : classified (-5,4) = true := by decide
theorem block_59 : classified (-6,1) = true := by decide
theorem block_60 : classified (-6,5) = true := by decide
theorem block_61 : classified (-7,1) = true := by decide
theorem block_62 : classified (-7,2) = true := by decide
theorem block_63 : classified (-7,3) = true := by decide
theorem block_64 : classified (-7,4) = true := by decide
theorem block_65 : classified (-7,5) = true := by decide
theorem block_66 : classified (-8,1) = true := by decide
theorem block_67 : classified (-8,3) = true := by decide
theorem block_68 : classified (-8,5) = true := by decide
theorem block_69 : classified (-9,1) = true := by decide
theorem block_70 : classified (-9,2) = true := by decide
theorem block_71 : classified (-9,4) = true := by decide
theorem block_72 : classified (-9,5) = true := by decide
theorem block_73 : classified (-10,3) = true := by decide
theorem block_74 : classified (-10,7) = true := by decide
theorem block_75 : classified (-11,7) = true := by decide

theorem all_classified : orientedTerminals.all classified = true := by
  rw [oriented_eval]
  simp only [List.all_cons, List.all_nil, block_0,block_1,block_2,block_3,block_4,block_5,block_6,block_7,block_8,block_9,block_10,block_11,block_12,block_13,block_14,block_15,block_16,block_17,block_18,block_19,block_20,block_21,block_22,block_23,block_24,block_25,block_26,block_27,block_28,block_29,block_30,block_31,block_32,block_33,block_34,block_35,block_36,block_37,block_38,block_39,block_40,block_41,block_42,block_43,block_44,block_45,block_46,block_47,block_48,block_49,block_50,block_51,block_52,block_53,block_54,block_55,block_56,block_57,block_58,block_59,block_60,block_61,block_62,block_63,block_64,block_65,block_66,block_67,block_68,block_69,block_70,block_71,block_72,block_73,block_74,block_75, Bool.true_and]

theorem expected_count : expected.length = 14 := by decide
#print axioms terminal_rectangle
#print axioms single_terminal_bound
#print axioms pair_count
#print axioms all_classified
#print axioms expected_count
end ShortScale89
