import Std
import Std.Tactic

/-! Independent finite checks for the Baker--Jin order-five classification.
Labels 0,1,2,3 are multiplicative, with identity 0; additive zero is 4.
This file does not formalize fields, valuations, or the genus-three theorem. -/
namespace HyperfiveReview64
abbrev G := Fin 4
abbrev H := Fin 5
abbrev Triple := G × G × G

def mul (v : Bool) (a b : G) : G :=
  if v then Fin.ofNat 4 (a.val ^^^ b.val) else a + b

def inv (v : Bool) (a : G) : G := if v then a else -a

def sub (v : Bool) (a b : G) : G := mul v a (inv v b)

def orb (v : Bool) (a b c : G) : Fin 5 :=
  if a = b then (if b = c then 0 else Fin.ofNat 5 (sub v c a).val)
  else if a = c then Fin.ofNat 5 (sub v b a).val
  else if b = c then Fin.ofNat 5 (sub v a b).val else 4

def rep (i : Fin 5) : Triple :=
  if i = 4 then (0,1,2) else (0,0,Fin.ofNat 4 i.val)

def perm (p : Fin 6) (t : Triple) : Triple :=
  let (a,b,c) := t
  match p.val with
  | 0 => (a,b,c) | 1 => (a,c,b) | 2 => (b,a,c)
  | 3 => (b,c,a) | 4 => (c,a,b) | _ => (c,b,a)

def trans (v : Bool) (d : G) (t : Triple) : Triple :=
  (mul v d t.1, mul v d t.2.1, mul v d t.2.2)

theorem orbit_witness : ∀ (v : Bool) (a b c : G),
    ∃ (d : G) (p : Fin 6),
      (a,b,c) = trans v d (perm p (rep (orb v a b c))) := by decide

theorem distinct_orbits : ∀ (v : Bool) (i j : Fin 5) (d : G) (p : Fin 6),
    trans v d (perm p (rep i)) = rep j → i = j := by decide

-- All symmetric, translation-invariant Boolean ternary relations are determined
-- by the five representatives, with no search over arbitrary addition tables.
theorem relation_determined (v : Bool) (T : Triple → Bool)
    (hp : ∀ p t, T (perm p t) = T t)
    (ht : ∀ d t, T (trans v d t) = T t) (a b c : G) :
    T (a,b,c) = T (rep (orb v a b c)) := by
  obtain ⟨d,p,h⟩ := orbit_witness v a b c
  rw [h, ht, hp]

def fiveBits (b0 b1 b2 b3 b4 : Bool) : Nat :=
  b0.toNat + 2*b1.toNat + 4*b2.toNat + 8*b3.toNat + 16*b4.toNat

theorem fiveBits_bound : ∀ (b0 b1 b2 b3 b4 : Bool), fiveBits b0 b1 b2 b3 b4 < 32 := by decide

theorem fiveBits_correct : ∀ (b0 b1 b2 b3 b4 : Bool) (i : Fin 5),
    (fiveBits b0 b1 b2 b3 b4).testBit i.val =
      (if i = 0 then b0 else if i = 1 then b1 else if i = 2 then b2
       else if i = 3 then b3 else b4) := by decide

theorem all_masks (v : Bool) (T : Triple → Bool)
    (hp : ∀ p t, T (perm p t) = T t)
    (ht : ∀ d t, T (trans v d t) = T t) :
    ∃ (w : Fin 32), ∀ (a b c : G), T (a,b,c) = w.val.testBit (orb v a b c).val := by
  let f := fun i => T (rep i)
  refine ⟨⟨fiveBits (f 0) (f 1) (f 2) (f 3) (f 4), fiveBits_bound ..⟩, ?_⟩
  intro a b c
  rw [relation_determined v T hp ht, fiveBits_correct]
  generalize he : orb v a b c = i
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 := by
    have h : ∀ i : Fin 5, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 := by decide
    exact h i
  rcases hi with h|h|h|h|h <;> simp [he, h, f]

def asG (a : H) : G := Fin.ofNat 4 a.val
def asH (a : G) : H := Fin.ofNat 5 a.val

def plus (v : Bool) (e : G) (w : Nat) (a b c : H) : Bool :=
  if a = 4 then c == b
  else if b = 4 then c == a
  else if c = 4 then asG b == mul v e (asG a)
  else w.testBit (orb v (asG a) (asG b) (mul v e (asG c))).val

def allH (f : H → Bool) : Bool := (List.finRange 5).all f
def anyH (f : H → Bool) : Bool := (List.finRange 5).any f

def lhs (v : Bool) (e : G) (w : Nat) (a b c d : H) : Bool :=
  anyH fun x => plus v e w a b x && plus v e w x c d

def rhs (v : Bool) (e : G) (w : Nat) (a b c d : H) : Bool :=
  anyH fun x => plus v e w b c x && plus v e w a x d

def valid (v : Bool) (e : G) (w : Nat) : Bool :=
  allH (fun b => anyH (plus v e w 0 b)) &&
  allH (fun b => allH (fun c => allH (fun d =>
    lhs v e w 0 b c d == rhs v e w 0 b c d)))

def scale (v : Bool) (u : G) (a : H) : H :=
  if a = 4 then 4 else asH (mul v u (asG a))

def fullValid (v : Bool) (e : G) (w : Nat) : Bool :=
  allH (fun a => allH (fun b => anyH (plus v e w a b))) &&
  allH (fun a => allH (fun b => allH (fun c =>
    (plus v e w a b c == plus v e w b a c) &&
    (plus v e w a b c == plus v e w c (scale v e b) a) &&
    (plus v e w 4 a c == (a == c)) &&
    (plus v e w a b 4 == (b == scale v e a)) &&
    (List.finRange 4).all (fun u => plus v e w a b c ==
      plus v e w (scale v u a) (scale v u b) (scale v u c)) &&
    allH (fun d => lhs v e w a b c d == rhs v e w a b c d))))

-- Full nonemptiness, commutativity, inverse, zero, reversibility,
-- distributivity, and associativity, not just the normalized tests.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem normalized_checks_exact : ∀ (v : Bool) (e : G) (w : Fin 32),
    mul v e e = 0 → valid v e w.val = fullValid v e w.val := by decide

-- Four group automorphism families. For V4 all permutations of the three
-- nonidentity elements are allowed; for C4 the only possibilities are ±1.
def auto (v : Bool) (p : Fin 6) (a : G) : G :=
  if !v then (if p.val % 2 = 0 then a else -a)
  else if a = 0 then 0 else
    let (b,c,d) := perm p (1,2,3)
    if a = 1 then b else if a = 2 then c else d

def autoH (v : Bool) (p : Fin 6) (a : H) : H :=
  if a = 4 then 4 else asH (auto v p (asG a))

theorem auto_preserves_group : ∀ (v : Bool) (p : Fin 6) (a b : G),
    auto v p (mul v a b) = mul v (auto v p a) (auto v p b) := by decide

def row (v : Bool) (e : G) (w : Nat) (p : Fin 6) : List Nat :=
  (List.finRange 4).map fun b =>
    ((List.finRange 5).filter (fun c =>
      plus v e w 0 (asH (auto v p b)) (autoH v p c))).foldl
      (fun z c => z + 2^c.val) 0

def lexLE : List Nat → List Nat → Bool
  | [], _ => true
  | _::_, [] => false
  | a::as, b::bs => a < b || (a == b && lexLE as bs)

def canonical (v : Bool) (e : G) (w : Nat) : List Nat :=
  ((List.finRange 6).filter (fun p => auto v p e == e)).foldl
    (fun z p => let t := row v e w p; if lexLE t z then t else z)
    (row v e w 0)

def insertRow (r : List Nat) : List (List Nat) → List (List Nat)
  | [] => [r]
  | x::xs => if lexLE r x then r::x::xs else x::insertRow r xs

def census (v : Bool) (e : G) : List (List Nat) :=
  (((List.range 32).filter (valid v e)).map (canonical v e)).eraseDups.foldl
    (fun z r => insertRow r z) []

def c0 : List (List Nat) := [[17,12,10,6],[22,13,15,14],[23,13,15,14],[30,3,5,9],
  [30,15,15,15],[31,3,5,9],[31,15,15,15]]
def c2 : List (List Nat) := [[1,3,31,9],[2,8,16,4],[3,11,31,13],[5,3,31,9],[6,11,26,13],
  [7,11,31,13],[11,15,31,15],[14,15,26,15],[15,15,31,15]]
def v0 : List (List Nat) := [[17,12,10,6],[30,3,5,9],[30,15,15,15],[31,3,5,9],[31,15,15,15]]
def v1 : List (List Nat) := [[1,31,5,9],[3,31,5,9],[5,31,5,15],[13,31,15,15],
  [14,28,15,15],[15,31,15,15]]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem census_c0 : census false 0 = c0 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem census_c2 : census false 2 = c2 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem census_v0 : census true 0 = v0 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem census_v1 : census true 1 = v1 := by decide

def allRows := [c0,c2,v0,v1]
def infRows : List (List (List Nat)) :=
  (allRows.zip [0,2,0,1]).map fun (rs,e) => rs.filter (fun r => r[e]! == 31)

theorem total_count : (allRows.map List.length).sum = 27 := by decide
theorem infinite_count : (infRows.map List.length).sum = 15 := by decide

/-! Finite quotients independently computed from fourth-power subgroup cosets,
not from the given primitive generator. Elements encoded a+p*b in quadratic
fields; d is a nonsquare. Label cosets by an element of quotient order four,
which need not generate the full multiplicative group. -/
structure FSpec where
  p : Nat
  d : Nat  -- 0 prime field; otherwise quadratic X^2-d
  deriving DecidableEq, Repr

def FSpec.q (s : FSpec) : Nat := if s.d == 0 then s.p else s.p*s.p

def fmul (s : FSpec) (x y : Nat) : Nat :=
  let p := s.p
  if s.d == 0 then x*y % p else
  let (a,b,c,d) := (x%p,x/p,y%p,y/p)
  (a*c + s.d*b*d)%p + p*((a*d+b*c)%p)

def add1 (s : FSpec) (x : Nat) : Nat := (x%s.p+1)%s.p + s.p*(x/s.p)
def nonzero (s : FSpec) : List Nat := (List.range s.q).drop 1

def subgroup (s : FSpec) : List Nat :=
  ((nonzero s).map fun x => let z := fmul s x x; fmul s z z).eraseDups

def cosets (s : FSpec) (g : Nat) : List (List Nat) :=
  let h := subgroup s
  let g2 := fmul s g g
  [h, h.map (fmul s g), h.map (fmul s g2), h.map (fmul s (fmul s g g2))]

def cover (s : FSpec) (g : Nat) : Bool :=
  let xs := (cosets s g).flatten
  xs.length == s.q-1 && xs.eraseDups.length == s.q-1 &&
    (nonzero s).all (fun x => xs.contains x)

def cosetG (s : FSpec) : Nat := ((nonzero s).find? (cover s)).getD 0

def label (cs : List (List Nat)) (x : Nat) : Nat :=
  if x == 0 then 4 else ((List.range 4).find? (fun i => cs[i]!.contains x)).getD 5

def frow (s : FSpec) : List Nat :=
  let cs := cosets s (cosetG s)
  cs.map fun xs => ((xs.map (fun x => label cs (add1 s x))).eraseDups.map (fun l => 2^l)).sum

def invRow (r : List Nat) : List Nat :=
  [r[0]!,r[3]!,r[2]!,r[1]!].map fun x =>
    (if x.testBit 0 then 1 else 0) + (if x.testBit 1 then 8 else 0) +
    (if x.testBit 2 then 4 else 0) + (if x.testBit 3 then 2 else 0) +
    (if x.testBit 4 then 16 else 0)

def fcanonical (s : FSpec) : List Nat :=
  let r := frow s; let t := invRow r; if lexLE r t then r else t

def specs : List FSpec := [⟨5,0⟩,⟨3,2⟩,⟨13,0⟩,⟨17,0⟩,⟨5,2⟩,
  ⟨29,0⟩,⟨37,0⟩,⟨41,0⟩,⟨7,3⟩,⟨53,0⟩]

def finiteRows := [[2,8,16,4],[17,12,10,6],[6,11,26,13],[22,13,15,14],[23,13,15,14],
  [11,15,31,15],[15,15,31,15],[30,15,15,15],[31,15,15,15],[15,15,31,15]]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_partition : specs.all (fun s => cover s (cosetG s)) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_census : specs.map fcanonical = finiteRows := by decide

theorem finite_count : finiteRows.eraseDups.length = 9 := by decide
theorem both_count : (finiteRows.eraseDups.filter (fun r => r.contains 31)).length = 3 := by decide

-- Exact integer witness for positivity of q-6*sqrt(q)-11 beyond q=56.
-- q>56 implies sqrt(q)>7.5; alternatively (q-11)^2-36q
-- equals (q-57)(q-1)+64, strictly positive for q>=57.
theorem cutoff_poly (q : Nat) (h : 57 ≤ q) : 36*q < (q-11)*(q-11) := by
  have h1 : q-11 = (q-57)+46 := by omega
  have h2 : q = (q-57)+57 := by omega
  rw [h1, h2]
  simp only [Nat.add_mul, Nat.mul_add]
  omega

/-! Rational characters: independent exhaustive lower-witness enumeration.
Prime stripping works for positive absolute numerator and denominator; all
inputs tested below are nonzero. The upper restrictions remain analytic. -/
def strip (p : Nat) : Nat → Nat → Nat × Nat
  | 0, n => (0,n)
  | k+1, n => if n != 0 && n%p == 0 then
      let (v,u) := strip p k (n/p); (v+1,u)
    else (0,n)

def vp (p n : Nat) : Nat := (strip p 20 n).1
def unit (p n : Nat) : Nat := (strip p 20 n).2

def unitRes (p m : Nat) (a : Int) (b : Nat) : Nat :=
  let u := unit p a.natAbs % m
  let x := if a < 0 then (m-u)%m else u
  let y := unit p b % m
  let yinv := ((List.range m).find? (fun z => y*z%m == 1)).getD 0
  x*yinv%m

def parity (p : Nat) (a : Int) (b : Nat) : Nat := (vp p a.natAbs + vp p b)%2

def char (k : Nat) (a : Int) (b : Nat) : Nat :=
  if a == 0 then 4 else
  match k with
  | 0 => parity 2 a b + 2*parity 3 a b
  | 1 => (if a < 0 then 1 else 0) + 2*parity 2 a b
  | 2 => (if unitRes 2 4 a b == 3 then 1 else 0) + 2*parity 2 a b
  | _ => (if unitRes 3 3 a b == 2 then 1 else 0) +
        2*(if [2,3].contains (unitRes 5 5 a b) then 1 else 0)

def inputs : List (Int × Nat) :=
  ((List.range 21).map (fun (i : Nat) => (i:Int)-10)).flatMap fun a =>
    ((List.range 11).drop 1).filterMap fun b => if a == 0 then none else some (a,b)

def witnessRow (k : Nat) : List Nat :=
  (List.range 4).map fun b =>
    (((inputs.filter (fun (x,y) => char k x y == b)).map
      (fun (x,y) => char k (x+y) y)).eraseDups.map (fun c => 2^c)).sum

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rational_witnesses : (List.range 4).map witnessRow =
  [[31,15,15,15],[5,31,5,15],[13,31,15,15],[15,31,15,15]] := by decide

#print axioms orbit_witness
#print axioms distinct_orbits
#print axioms relation_determined
#print axioms fiveBits_bound
#print axioms fiveBits_correct
#print axioms all_masks
#print axioms normalized_checks_exact
#print axioms auto_preserves_group
#print axioms census_c0
#print axioms census_c2
#print axioms census_v0
#print axioms census_v1
#print axioms total_count
#print axioms infinite_count
#print axioms finite_partition
#print axioms finite_census
#print axioms finite_count
#print axioms both_count
#print axioms cutoff_poly
#print axioms rational_witnesses
end HyperfiveReview64
