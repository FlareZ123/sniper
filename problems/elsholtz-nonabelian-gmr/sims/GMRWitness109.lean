import Std

namespace GMRWitness109

/-- Literal products, followed by exact counting of distinct integer codes.
A code is injective on the relevant group or on the reachable free words. -/
def prod {α : Type} (mul : α → α → α) (a b : List α) : List α :=
  a.flatMap (fun x => b.map (mul x))

def prodAll {α : Type} (mul : α → α → α) (e : α) (as : List (List α)) : List α :=
  as.foldl (prod mul) [e]

def fixAt {α : Type} (as : List (List α)) (i : Nat) (a : α) : List (List α) :=
  as.zipIdx |>.map (fun (b,j) => if i == j then [a] else b)

def distinctCount (xs : List Nat) : Nat :=
  (xs.foldl (fun (mask,n) x => if mask.testBit x then (mask,n)
    else (mask.lor (1 <<< x),n+1)) (0,0)).2

def fullSize {α : Type} (code : α → Nat) (mul : α → α → α) (e : α) (as : List (List α)) : Nat :=
  distinctCount ((prodAll mul e as).map code)

def sliceSizes {α : Type} (code : α → Nat) (mul : α → α → α) (e : α) (as : List (List α)) : List Nat :=
  as.zipIdx |>.map (fun (b,i) => (b.map (fun a => fullSize code mul e (fixAt as i a))).foldl max 0)

/-- Literal 4-factor witness in F_61 semidirect C_3. Pair coordinates
are translation u and multiplier k. -/
abbrev Aff := Nat × Nat
def affCode (a : Aff) : Nat := a.1*100+a.2

def affineMul (q : Nat) (a b : Aff) : Aff := ((a.1 + a.2*b.1)%q, a.2*b.2%q)
def affineAs (xs ks : List Nat) (q : Nat) : List (List Aff) :=
  let h := ks.map (fun k => (0,k))
  let y := xs.map (fun x => (x,1))
  let yi := xs.map (fun x => ((q-x)%q,1))
  [h,y,yi,h]

def as183 := affineAs [0,1,3,21,55] [1,13,47] 61

def as155 := affineAs [0,1,6] [1,2,4,8,16] 31

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness183 : fullSize affCode (affineMul 61) (0,1) as183 = 183 ∧
    sliceSizes affCode (affineMul 61) (0,1) as183 = [63,39,39,63] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness155 : fullSize affCode (affineMul 31) (0,1) as155 = 155 ∧
    sliceSizes affCode (affineMul 31) (0,1) as155 = [35,55,55,35] := by decide

/-- Modular 7-group, actual multiplication in C_49 semidirect C_7. -/
def modularMul (p : Nat) (a b : Aff) : Aff :=
  ((a.1 + (1+p*a.2)*b.1)%(p*p),(a.2+b.2)%p)
def as343 : List (List Aff) :=
  let h := (List.range 7).map (fun v => (0,v))
  [h,[(0,0),(1,0),(3,0)],[(0,0),(48,0),(46,0)],h]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness343 : fullSize affCode (modularMul 7) (0,0) as343 = 301 ∧
    sliceSizes affCode (modularMul 7) (0,0) as343 = [49,105,105,49] := by decide

/-- Abelian-by-index-two example: (x,y,u,v,z,epsilon). -/
structure IndexTwo where
  x : Nat
  y : Nat
  u : Nat
  v : Nat
  z : Nat
  eps : Nat
  deriving BEq, DecidableEq, Repr

def itCode (a : IndexTwo) : Nat := (((((a.x*5+a.y)*3+a.u)*3+a.v)*3+a.z)*2+a.eps)
def unitIT : IndexTwo := ⟨0,0,0,0,0,0⟩
def itMul (a b : IndexTwo) : IndexTwo :=
  let x := if a.eps == 0 then b.x else b.y
  let y := if a.eps == 0 then b.y else b.x
  ⟨(a.x+x)%5,(a.y+y)%5,(a.u+b.u)%3,(a.v+b.v)%3,(a.z+b.z)%3,(a.eps+b.eps)%2⟩
def as1350 : List (List IndexTwo) :=
  let h : List IndexTwo := (List.range 5).map (fun x => ⟨x,0,0,0,0,0⟩)
  let y0 : List IndexTwo := (List.range 3).map (fun i => ⟨0,0,i,0,0,0⟩)
  let y1 : List IndexTwo := (List.range 3).map (fun j => ⟨0,0,0,j,1,1⟩)
  let y0i : List IndexTwo := (List.range 3).map (fun i => ⟨0,0,(3-i)%3,0,0,0⟩)
  let y1i : List IndexTwo := (List.range 3).map (fun j => ⟨0,0,0,(3-j)%3,2,1⟩)
  [h,y0++y1,y0i++y1i,h]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness1350 : fullSize itCode itMul unitIT as1350 = 475 ∧
    sliceSizes itCode itMul unitIT as1350 = [115,90,90,115] := by decide

/-- Literal free-word multiplication. A word is a list of signed nonzero
powers of alternating a (false) and b (true). The fold maintains reduced
normal form in reverse order. -/
abbrev Syllable := Bool × Int
abbrev Word := List Syllable

def pushSyllable (w : Word) (s : Syllable) : Word :=
  if s.2 == 0 then w else
    match w with
    | [] => [s]
    | t :: ts => if t.1 == s.1 then
        let k := t.2+s.2
        if k == 0 then ts else (t.1,k)::ts
      else s::w

def freeMul (a b : Word) : Word := (b.foldl pushSyllable a.reverse).reverse

def powers (g : Bool) (xs : List Int) : List Word :=
  xs.map (fun i => if i == 0 then [] else [(g,i)])
def asFree : List (List Word) :=
  let h := powers false ((List.range 13).map (fun n : Nat => (Int.ofNat n)-6))
  [h,powers true [0,1,4,6],powers true [0,-1,-4,-6],h]

def threeCode (u j v : Int) : Nat :=
  if -6 ≤ u ∧ u ≤ 6 ∧ -6 ≤ j ∧ j ≤ 6 ∧ j != 0 ∧ -6 ≤ v ∧ v ≤ 6 then
    25+(u+6).toNat*169+(j+6).toNat*13+(v+6).toNat
  else 3000

def freeCode : Word → Nat
  | [] => 12
  | [(false,u)] => if -12 ≤ u ∧ u ≤ 12 then (u+12).toNat else 3000
  | [(true,j)] => threeCode 0 j 0
  | [(false,u),(true,j)] => threeCode u j 0
  | [(true,j),(false,v)] => threeCode 0 j v
  | [(false,u),(true,j),(false,v)] => threeCode u j v
  | _ => 3000

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem freeCodeValid : ((prodAll freeMul [] asFree).map freeCode).all (fun n => n < 3000) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witnessFree : fullSize freeCode freeMul [] asFree = 2053 ∧
    sliceSizes freeCode freeMul [] asFree = [169,532,532,169] := by decide

/-- The four computed violations and the smaller companion witness. -/
theorem numericStrict : 183^3 > 63^2*39^2 ∧ 155^3 > 35^2*55^2 ∧
    301^3 > 49^2*105^2 ∧ 475^3 > 115^2*90^2 ∧ 2053^3 > 169^2*532^2 := by decide

/-- Normalized polynomial for the modular p^3 witness. -/
theorem modularStrict (p : Nat) (hp : 7 ≤ p) :
    (6*p+1)^3 > 49*p*(2*p+1)^2 := by
  obtain ⟨k,rfl⟩ : ∃ k : Nat, p = 7+k := ⟨p-7, by omega⟩
  have eq : (6*(7+k)+1)^3 = 49*(7+k)*(2*(7+k)+1)^2 + (20*k^3+332*k^2+1677*k+2332) := by grind
  rw [eq]
  omega

-- Exact r=64 threshold in Q9.5, as a natural integer inequality.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem deficit64 : 3^4097 > 2^4097 * 4098^2 * 4096^128 := by decide

#print axioms witness183
#print axioms witness155
#print axioms witness343
#print axioms witness1350
#print axioms freeCodeValid
#print axioms witnessFree
#print axioms numericStrict
#print axioms modularStrict
#print axioms deficit64

end GMRWitness109
