import Std
namespace Pentagon102

def toggle (a b : Nat) (q : Bool × Nat) : Nat :=
  if q.1 then if q.2 == a then b else if q.2 == b then a else q.2 else q.2

theorem new_color_source (a b : Nat) (q : Bool × Nat)
    (h : toggle a b q ≠ q.2) :
    (toggle a b q = a ∧ q.2 = b) ∨ (toggle a b q = b ∧ q.2 = a) := by
  rcases q with ⟨on,c⟩
  cases on with
  | false => simp [toggle] at h
  | true =>
    by_cases h1 : c = a
    · subst c
      simp [toggle]
    · by_cases h2 : c = b
      · subst c
        simp [toggle, h1]
      · simp [toggle, h1, h2] at h

theorem at_most_one_new (a b : Nat) (old : List (Bool × Nat))
    (x y : Nat) (hx : x ∈ old.map (toggle a b))
    (hy : y ∈ old.map (toggle a b))
    (hnx : x ∉ old.map Prod.snd) (hny : y ∉ old.map Prod.snd) : x = y := by
  rcases List.mem_map.mp hx with ⟨u,hu,ex⟩
  rcases List.mem_map.mp hy with ⟨v,hv,ey⟩
  have huv : u.2 ∈ old.map Prod.snd := List.mem_map.mpr ⟨u,hu,rfl⟩
  have hvv : v.2 ∈ old.map Prod.snd := List.mem_map.mpr ⟨v,hv,rfl⟩
  have hux : toggle a b u ≠ u.2 := by
    intro h; exact hnx (ex ▸ h ▸ huv)
  have hvy : toggle a b v ≠ v.2 := by
    intro h; exact hny (ey ▸ h ▸ hvv)
  rcases new_color_source a b u hux with ⟨h1,h2⟩ | ⟨h1,h2⟩ <;>
    rcases new_color_source a b v hvy with ⟨h3,h4⟩ | ⟨h3,h4⟩
  · exact ex.symm.trans (h1.trans (h3.symm.trans ey))
  · exfalso; apply hnx; rw [← ex,h1,← h4]; exact hvv
  · exfalso; apply hnx; rw [← ex,h1,← h4]; exact hvv
  · exact ex.symm.trans (h1.trans (h3.symm.trans ey))

def closeOK (c : Fin 5 → Fin 3) : Bool :=
  c 0 != c 1 && c 0 != c 2 && c 1 != c 2 && c 3 == c 4

def flip (c : Fin 5 → Fin 3) (r s : Fin 3) (i j k : Fin 5) : Fin 3 :=
  if k == i || k == j then if c k == r then s else r else c k

-- Precise local boundary condition for the second switch.
theorem second_switch (r s t : Fin 3) (i j : Fin 5)
    (h : (r != s && r != t && s != t) = true)
    (hij : (i != j) = true)
    (hi : (([r,r,t,r,s][i.val]!) == r || ([r,r,t,r,s][i.val]!) == s) = true)
    (hj : (([r,r,t,r,s][j.val]!) == r || ([r,r,t,r,s][j.val]!) == s) = true) :
    closeOK (flip (fun k => [r,r,t,r,s][k.val]!) r s i j) =
      (((i.val < 2) && (j.val >= 3)) || ((j.val < 2) && (i.val >= 3))) := by
  revert r s t i j
  decide

structure G where
  n : Nat
  edges : Array (Nat × Nat)
  inc : Array (List Nat)
  leaves : Array Nat
  deriving Inhabited

def build (m : Nat) (p : List Nat) : G := Id.run do
  let n := 2*m+1
  let mut es : Array (Nat × Nat) := #[]
  for l in [0,1] do
    let a := l*m
    let b := a+m+l-1
    es := es.push (n+4*l,a) |>.push (n+4*l+1,a)
    for i in [a:b] do
      es := es.push (i,i+1) |>.push (i,i+1)
    es := es.push (b,n+4*l+2) |>.push (b,n+4*l+3)
  for i in [:m] do
    let j := p.idxOf i
    es := es.push (i,m+j)
  es := es.push (m+p.idxOf m,n+8)
  let inc := (List.range (n+9)).toArray.map fun v => (List.range es.size).filter fun i =>
    (es[i]!).1 == v || (es[i]!).2 == v
  let leaves := (List.range 9).toArray.map fun j => (inc[n+j]!).head!
  return ⟨n,es,inc,leaves⟩

def initial (m seed : Nat) : Array Nat := Id.run do
  let mut cs : Array Nat := #[]
  let blue := if seed==0 then [1,2] else if seed==1 then [1,3] else [3,4]
  for l in [0,1] do
    let p := if l==0 then [1,2] else blue
    let q := [1,2,3,4].filter fun c => !(p.contains c)
    for j in [:m+l+1] do
      cs := cs ++ (if j%2==0 then p else q).toArray
  return cs ++ Array.replicate (m+1) 0

def walk : Nat → List Nat → Option Nat
  | A, [] => some A
  | A, c::cs => if A.testBit c then none else walk (31-A-2^c) cs

def duplicateMasks (j t r b : Nat) : List Nat :=
  (List.range 4).map fun k =>
    let F := 3-j
    let M := if k==F then 24 else if k==t then 3 else 5
    if k==r || k==2+b then if M.testBit 0 then M+7 else M-7 else M

theorem duplicate_cross (j : Fin 2) (t : Fin 4) (r b : Fin 2)
    (ht : t.val = 1-j.val ∨ t.val = 2+j.val) :
    let v := duplicateMasks j.val t.val r.val b.val
    let q := if t.val == 2+j.val then 1 else 2
    let a := if j.val == 0 then 4 else q
    let z := if j.val == 0 then q else 4
    walk v[0]! [a,2,z] = some v[1]! ∧ walk v[2]! [a,z] = some v[3]! := by
  revert j t r b
  decide

def accept (g : G) (c : Array Nat) : Bool :=
  let t := g.leaves.map fun e => c[e]!
  let A := 2^t[0]! + 2^t[1]!
  let B := 2^t[2]! + 2^t[3]!
  let C := 2^t[4]! + 2^t[5]!
  let D := 2^t[6]! + 2^t[7]!
  let x := t[8]!
  (List.range 5).any fun a => (List.range 5).any fun b =>
    walk A [a,x,b] == some B && walk C [a,b] == some D

def trace (g : G) (c : Array Nat) (a b : Nat) : Nat → Nat → Nat → List Nat → Nat × List Nat
  | 0, v, _, acc => (v,acc)
  | fuel+1, v, e, acc =>
    let (u,w) := g.edges[e]!
    let v' := if v == u then w else u
    if v' >= g.n then (v',e::acc) else
      let f := (g.inc[v']!).find? (fun i => c[i]! == a+b-c[e]!)
      match f with
      | none => (v',e::acc)
      | some i => trace g c a b fuel v' i (e::acc)

def exchange (c : Array Nat) (a b : Nat) (q : List Nat) : Array Nat :=
  q.foldl (fun d e => d.set! e (a+b-c[e]!)) c

def moves (g : G) (c : Array Nat) : List (Array Nat) :=
  (List.range 5).flatMap fun a => (List.range 5).flatMap fun b =>
    if a >= b then [] else (List.range 9).filterMap fun k =>
      let e := g.leaves[k]!
      if c[e]! != a && c[e]! != b then none else
        let (v,q) := trace g c a b (g.edges.size+1) (g.n+k) e []
        if v > g.n+k then some (exchange c a b q) else none

def search (g : G) : Nat → Array Nat → Bool
  | 0,c => accept g c
  | d+1,c => accept g c || (moves g c).any (search g d)

def depthTest (p : List Nat) (d : Nat) : Bool :=
  let m := p.length-1
  let g := build m p
  [0,1,2].any fun s => search g d (initial m s)

def bad : List Nat := [2,0,3,6,8,1,4,7,5]

def good4 (p : List Nat) : Bool := Id.run do
  let m := p.length-1
  let g := build m p
  let mut c := initial m 0
  for (a,b,k) in [(0,1,0),(0,3,0),(0,2,1),(2,4,8)] do
    let e := g.leaves[k]!
    if c[e]! != a && c[e]! != b then return false
    let (_,q) := trace g c a b (g.edges.size+1) (g.n+k) e []
    c := exchange c a b q
  return accept g c

#eval depthTest bad 3
#eval depthTest bad 4
#eval good4 bad
theorem explicit_depth4_certificate : good4 bad = true := by native_decide

def colors4 : List Nat := [1,1,1,1,1,3,4,0,2,2,2]
def R4 : List Nat := [9,8,10,7,6,5,4,3,2,1,0]
def B4 : List Nat := [9,10,5,7,4,1,8,6,3,0,2]
def cyclicGaps (L : List Nat) (cs : List Nat) (col : Nat) : Bool :=
  let t := (List.range L.length).filter (fun j => cs[L[j]!]! == col)
  match t with
  | [] => false
  | a::rest => ((List.zip (a::rest) (rest++[a+L.length])).all fun (i,j) => (j-i)%2==1)
def allGaps (L cs : List Nat) : Bool := (List.range 5).all (cyclicGaps L cs)
theorem literal_cover : allGaps R4 colors4 = true ∧ allGaps B4 colors4 = true := by decide

-- Finite exhaustive reflection, with native evaluator trust.
theorem depth3_obstruction : depthTest bad 3 = false := by native_decide
theorem depth4_certificate : depthTest bad 4 = true := by native_decide

#print axioms new_color_source
#print axioms at_most_one_new
#print axioms second_switch
#print axioms duplicate_cross
#print axioms depth3_obstruction
#print axioms depth4_certificate
#print axioms explicit_depth4_certificate
#print axioms literal_cover
end Pentagon102
