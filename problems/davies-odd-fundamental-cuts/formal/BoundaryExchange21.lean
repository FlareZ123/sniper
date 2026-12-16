import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace BoundaryExchange21

-- All three pair graphs together have 3m port edges, t paths, c cycles,
-- and d excess edges beyond one per path and two per cycle.
theorem excess_bound (m t c d : Nat) (count : 3*m = t+2*c+d)
    (breaks : 2*m <= t+c) : m+d <= t := by omega

theorem equality_saturation (m t c d : Nat) (count : 3*m = t+2*c+d)
    (breaks : 2*m <= t+c) (eq : m = t) : d = 0 /\ c = m := by omega

theorem four_deficit (m h1 h2 h3 : Nat) (hm : 5 <= m)
    (hs : h1+h2+h3 <= 4) : (m+h1)/2+(m+h2)/2+(m+h3)/2 < 2*m := by omega

def ix : List Nat := [0,1,2]
def colors : List Nat := [1,2,3]
def triples (xs : List Nat) : List (List Nat) :=
  xs.flatMap fun a => xs.flatMap fun b => xs.map fun c => [a,b,c]
def assignments : List (List Nat) := triples colors
def distinct (xs : List Nat) : Bool := xs[0]! != xs[1]! && xs[0]! != xs[2]! && xs[1]! != xs[2]!
def good (xs : List Nat) : Bool := !distinct xs
def allowed (xs : List Nat) (om : Nat) : Bool := xs[(om+1)%3]! != xs[(om+2)%3]!
def matched (f : List Nat) : List Nat := ix.filter fun i => f[i]! < 3
def matching (f : List Nat) : Bool :=
  let is := matched f
  is.length <= 2 && is.all (fun i => is.all fun j => i == j || f[i]! != f[j]!)
def support (f : List Nat) : Nat :=
  6 - (matched f).length - ((matched f).filter fun i => f[i]! == i).length
def matches4 : List (List Nat) := (triples [0,1,2,3]).filter fun f => matching f && support f == 4

def compatible (f a b : List Nat) : Bool :=
  ix.all (fun i =>
    let j := f[i]!
    if j < 3 then Nat.xor a[i]! b[j]! == Nat.xor (i+1) (j+1) else a[i]! == i+1) &&
  ix.all (fun j => f.contains j || b[j]! == j+1)

def forced (f : List Nat) (o1 o2 : Nat) : Bool :=
  assignments.all fun a => assignments.all fun b =>
    !(compatible f a b && allowed a o1 && allowed b o2) || (distinct a && distinct b)

-- If the matching has one edge, it joins equal colors.  If it has two,
-- both colors differ and the private indices either coincide (transposition)
-- or differ (cyclic pattern).
def obstruction (f : List Nat) (o1 o2 : Nat) : Bool :=
  let is := matched f
  if is.length == 1 then
    let i := is[0]!
    o1 != i && o2 != i && o1 != o2
  else
    let p1 := (ix.filter fun i => f[i]! == 3)[0]!
    let p2 := (ix.filter fun j => !f.contains j)[0]!
    if p1 == p2 then o1 == p1 || o2 == p2
    else
      let q1 := (ix.filter fun i => f[i]! == p1)[0]!
      let q2 := f[p2]!
      o1 != p1 && o1 != q1 && o2 != p2 && o2 != q2

theorem matching_count : matches4.length = 12 := by decide

theorem exact_two_row_obstruction : matches4.all (fun f => ix.all fun o1 => ix.all fun o2 => forced f o1 o2 == obstruction f o1 o2) = true := by decide

def forcedCount (k : Nat) : Nat :=
  (matches4.filter fun f => (matched f).length == k).foldl (fun n f => n + (ix.flatMap fun o1 => ix.map fun o2 => forced f o1 o2).count true) 0

theorem two_row_counts : (forcedCount 1, forcedCount 2) = (6,21) := by decide

-- The only possible three-row equality-budget pattern, modulo colors and
-- row renaming, has group tuples (0,1,2),(2,3,0),(4,2,1).
-- Enumerate exactly the relabelings of the two boundary pairs and the
-- internal triple; the singleton labels are fixed.
def canonical3 : List (List (List Nat)) :=
  [1,3].flatMap fun x => [2,3].flatMap fun y =>
    (assignments.filter distinct).map fun z =>
      [[x,y,z[0]!],[z[1]!,2,Nat.xor x 2],[1,z[2]!,Nat.xor y 1]]

def canonicalBalance (rs : List (List Nat)) : Bool :=
  let r := rs[0]!; let s := rs[1]!; let t := rs[2]!
  Nat.xor r[0]! s[2]! == 2 && Nat.xor r[1]! t[2]! == 1 &&
    Nat.xor (Nat.xor r[2]! s[0]!) t[1]! == 0 && s[1]! == 2 && t[0]! == 1

theorem canonical_three_balanced : canonical3.length == 24 && canonical3.all canonicalBalance = true := by decide

theorem canonical_three_repairs : ix.all (fun i => ix.all fun j => ix.all fun k =>
    canonical3.any (fun rs => allowed rs[0]! i && allowed rs[1]! j && allowed rs[2]! k && rs.any good)) = true := by decide

#print axioms excess_bound
#print axioms equality_saturation
#print axioms four_deficit
#print axioms matching_count
#print axioms exact_two_row_obstruction
#print axioms two_row_counts
#print axioms canonical_three_balanced
#print axioms canonical_three_repairs

end BoundaryExchange21
