import Std

namespace SmallOddTorsion3
set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev Edge := Nat × Nat
abbrev Tri := Nat × Nat × Nat
abbrev Mat := List (List Int)

def decode (t : Nat) : Tri := (t/100,(t/10)%10,t%10)
def facets5 : List Nat := [14,15,16,23,25,27,36,38,47,48,123,124,126,135,245,267,345,346,347,378,468,678]
def facets7 : List Nat := [12,14,25,28,34,37,46,56,78,126,145,158,167,178,237,238,246,247,257,268,348,457,478,567,568]
def edges (fs : List Nat) : List Edge := (fs.flatMap fun t => let (a,b,c) := decode t; [(a,b),(b,c),(a,c)]).eraseDups

def verts (fs : List Nat) : List Nat := (fs.flatMap fun t => let (a,b,c) := decode t; [a,b,c]).eraseDups

def tree : List Edge := (List.range' 1 8).map (fun i => (0,i))
def valid (fs : List Nat) : Bool :=
  decide fs.Nodup && fs.all (fun t => let (a,b,c) := decode t; decide (a<b ∧ b<c ∧ c≤8)) &&
  tree.all (fun e => (edges fs).contains e) && (verts fs).length==9

def coeff (e : Edge) (t : Nat) : Int := let (a,b,c) := decode t
  if e==(a,b) || e==(b,c) then 1 else if e==(a,c) then -1 else 0

def matrix (fs : List Nat) : Mat := ((edges fs).filter (fun e => !tree.contains e)).map fun e => fs.map (coeff e)
def entry (m : Mat) (i j : Nat) : Int := (m[i]?.getD [])[j]?.getD 0

def pivot (m : Mat) : Option (Nat × Nat) :=
  ((List.range m.length).flatMap (fun j => (List.range m.length).map (fun i => (i,j)))).find? (fun (i,j) => (entry m i j).natAbs==1)

def elim (m : Mat) (i j : Nat) : Mat :=
  ((List.range m.length).filter (· != i)).map fun r =>
    ((List.range m.length).filter (· != j)).map fun c => entry m r c-entry m r j*entry m i j*entry m i c

def reduce (fuel : Nat) (m : Mat) : Nat × Mat := match fuel with
  | 0 => (0,m)
  | n+1 => match pivot m with
    | none => (0,m)
    | some (i,j) => let (k,r) := reduce n (elim m i j); (k+1,r)

theorem witness5 : valid facets5=true ∧ (edges facets5).length=30 ∧ facets5.length=22 ∧
  (reduce 22 (matrix facets5)=(21,[[5]]) ∨ reduce 22 (matrix facets5)=(21,[[-5]])) := by decide

theorem witness7 : valid facets7=true ∧ (edges facets7).length=33 ∧ facets7.length=25 ∧
  (reduce 25 (matrix facets7)=(24,[[7]]) ∨ reduce 25 (matrix facets7)=(24,[[-7]])) := by decide

theorem five_lower (v e t D : Nat) (hv : 9≤v) (hr : t+v≤e+1) (hd : 3*t=2*e+D) (hD : 6≤D) : 30≤e ∧ 22≤t := by omega

theorem seven_profiles (v e t D : Nat) (hv : 9≤v) (he : e≤32) (hr : t+v≤e+1) (hd : 3*t=2*e+D) (hD : 7≤D) :
  (v=9 ∧ e=31 ∧ t=23 ∧ D=7) ∨ (v=9 ∧ e=32 ∧ t=24 ∧ D=8) := by omega

theorem seven_triangles (e t D : Nat) (he : 33≤e) (hD : 7≤D) (hd : 3*t=2*e+D) : 25≤t := by omega

theorem larger_prime_bound (v e t D : Nat) (hv : 9≤v) (hD : 9≤D) (hr : t+v≤e+1) (hd : 3*t=2*e+D) : 33≤e ∧ 25≤t := by omega

abbrev Row := Int × Int × Int

def coord (r : Row) (j : Nat) : Int := if j=0 then r.1 else if j=1 then r.2.1 else r.2.2

def norm (r : Row) : Nat := r.1.natAbs+r.2.1.natAbs+r.2.2.natAbs

def supp (r : Row) : Nat := (if r.1=0 then 0 else 1)+(if r.2.1=0 then 0 else 1)+(if r.2.2=0 then 0 else 1)

def good (r : Row) : Bool := norm r==3 && decide (2≤supp r)

def vals : List Int := [-3,-2,-1,0,1,2,3]

def rows : List Row := (vals.flatMap (fun a => vals.flatMap (fun b => vals.map (fun c => (a,b,c))))).filter good

theorem mem_vals (x : Int) (h : x.natAbs≤3) : x∈vals := by
  have h' : -3≤x ∧ x≤3 := by omega
  simp [vals]
  omega

theorem mem_rows (r : Row) (h : good r=true) : r∈rows := by
  rcases r with ⟨a,b,c⟩
  have hs : a.natAbs+b.natAbs+c.natAbs=3 := by
    have hh := h
    simp [good,norm] at hh
    exact hh.1
  have ha := mem_vals a (by omega)
  have hb := mem_vals b (by omega)
  have hc := mem_vals c (by omega)
  apply List.mem_filter.mpr
  refine ⟨?_,h⟩
  simp only [List.mem_flatMap,List.mem_map]
  exact ⟨a,ha,b,hb,c,hc,rfl⟩

def det (a b c : Row) : Int := a.1*(b.2.1*c.2.2-b.2.2*c.2.1)-a.2.1*(b.1*c.2.2-b.2.2*c.1)+a.2.2*(b.1*c.2.1-b.2.1*c.1)

-- This finite check is on the 32 rows of l1-norm 3 and support >=2,
-- not on any alleged list of simplicial complexes.
theorem determinant_check : rows.all (fun a => rows.all (fun b => rows.all (fun c => decide ((det a b c).natAbs≤10))))=true := by decide

theorem determinant_bound (a b c : Row) (ha : good a=true) (hb : good b=true) (hc : good c=true) : (det a b c).natAbs≤10 := by
  have h1 := List.all_eq_true.mp determinant_check a (mem_rows a ha)
  have h2 := List.all_eq_true.mp h1 b (mem_rows b hb)
  have h3 := List.all_eq_true.mp h2 c (mem_rows c hc)
  simpa using h3

-- A rank-three determinant of absolute value seven, with four good rows
-- summing to zero, has after signs and permutation the canonical rows
-- (1,-2,0), (0,1,-2), (-2,0,1), (1,1,1); the analytic parity proof is
-- in the manuscript. Check all 24 assignments to the labeled singular graph.
def canon (i : Fin 4) : Row := if i=0 then (1,-2,0) else if i=1 then (0,1,-2) else if i=2 then (-2,0,1) else (1,1,1)

def plus (a b : Row) : Row := (a.1+b.1,a.2.1+b.2.1,a.2.2+b.2.2)

abbrev Quad := Fin 4 × Fin 4 × Fin 4 × Fin 4
abbrev Ds := Fin 6 × Fin 6 × Fin 6
abbrev SEdge := Nat × Nat × Row

def quadruples : List Quad := ((List.ofFn (fun i : Fin 4 => i)).flatMap fun a =>
  (List.ofFn (fun i : Fin 4 => i)).flatMap fun b =>
  (List.ofFn (fun i : Fin 4 => i)).flatMap fun c =>
  (List.ofFn (fun i : Fin 4 => i)).map fun d => (a,b,c,d)).filter fun (a,b,c,d) => decide [a,b,c,d].Nodup

def splits (n : Nat) : List Ds := ((List.ofFn (fun i : Fin 6 => i)).flatMap fun a =>
  (List.ofFn (fun i : Fin 6 => i)).flatMap fun b =>
  (List.ofFn (fun i : Fin 6 => i)).map fun c => (a,b,c)).filter fun (a,b,c) => a.val+b.val+c.val==n

def sCount (sh : Fin 5) : Nat := if sh=0 then 4 else if sh=1 || sh=2 then 5 else 6

-- Shape 0: K4 with 4-incidence diagonals.
-- Shape 1: two triangles meeting at 0 plus 4-incidence chord 13.
-- Shape 2: four paths of lengths 1,2,2,2.
-- Shape 3: four paths of lengths 2,2,2,2.
-- Shape 4: four paths of lengths 1,2,2,3 (long path 0-5-4-1).
-- Signs of whole rows do not affect these incidence and label calculations.
def sedges (sh : Fin 5) (q : Quad) : List SEdge :=
  let (a,b,c,d) := q; let a := canon a; let b := canon b; let c := canon c; let d := canon d
  if sh=0 then [(0,1,d),(0,2,plus b c),(0,3,a),(1,2,b),(1,3,plus a c),(2,3,c)]
  else if sh=1 then [(0,1,d),(0,2,b),(0,3,a),(0,4,c),(1,2,b),(1,3,plus a c),(3,4,c)]
  else if sh=2 then [(0,1,d),(0,2,a),(0,3,b),(0,4,c),(1,2,a),(1,3,b),(1,4,c)]
  else if sh=3 then [(0,2,a),(1,2,a),(0,3,b),(1,3,b),(0,4,c),(1,4,c),(0,5,d),(1,5,d)]
  else [(0,1,d),(0,2,a),(1,2,a),(0,3,b),(1,3,b),(0,5,c),(4,5,c),(1,4,c)]

def blen (es : List SEdge) (j : Nat) : Nat := (es.map (fun (_,_,r) => (coord r j).natAbs)).sum

def labels (es : List SEdge) (j : Nat) : List Nat := ((es.filter (fun (_,_,r) => coord r j != 0)).flatMap (fun (u,v,_) => [u,v])).eraseDups

def chords (n : Nat) (es : List SEdge) : List Edge :=
  ((List.range n).flatMap (fun u => (List.range n).filterMap (fun v => if u<v then some (u,v) else none))).filter
    (fun (u,v) => !es.any (fun (x,y,_) => (x,y)==(u,v)))

def di (ds : Ds) (j : Nat) : Nat := if j=0 then ds.1.val else if j=1 then ds.2.1.val else ds.2.2.val

def need (es : List SEdge) (ds : Ds) (j : Nat) : Nat :=
  let d := di ds j; 3*d+blen es j-3-(d*(d-1)/2+(labels es j).length*d)

def active (mask j : Nat) : Bool := (mask/2^j)%2==1

def budget (sh : Fin 5) (q : Quad) (ds : Ds) : Bool :=
  let es := sedges sh q; let cs := chords (sCount sh) es
  (List.range' 1 7).all fun mask =>
    let js := (List.range 3).filter (active mask)
    let req := (js.map (need es ds)).sum
    let avail := (cs.filter fun (u,v) => js.any fun j => (labels es j).contains u && (labels es j).contains v).length
    decide (req≤avail)

-- For the only surviving arithmetic configuration in shape 4, the zero-
-- interior disk uses precisely the four chords on five labels, omitting
-- one of 2,3. The one-interior disk needs all six spokes and the remaining
-- three chords, including the two to labels 4 and 5 from the omitted label.
-- Those three boundary labels each occur once, and 45 is a boundary edge.
def survivor (q : Quad) (ds : Ds) : Bool :=
  let es := sedges 4 q
  let (a,b,c,_) := q
  c==3 && (List.range 3).any (fun j0 => (List.range 3).any (fun j1 =>
    di ds j0==0 && di ds j1==1 && blen es j0==7 && blen es j1==9 &&
    (labels es j0).length==5 && (labels es j1).length==6 &&
    ((!(labels es j0).contains 2 && (coord (canon a) j1).natAbs==1) ||
     (!(labels es j0).contains 3 && (coord (canon b) j1).natAbs==1)) &&
    [0,1,4,5].all (fun u => (labels es j0).contains u) &&
    (coord (canon c) j1).natAbs==1))

def shapeTest (sh : Fin 5) : Bool := quadruples.all fun q => (splits (9-sCount sh)).all fun ds =>
  !(budget sh q ds) || (sh==4 && survivor q ds)

theorem shape0_checked : shapeTest 0=true := by decide
theorem shape1_checked : shapeTest 1=true := by decide
theorem shape2_checked : shapeTest 2=true := by decide
theorem shape3_checked : shapeTest 3=true := by decide
theorem shape4_checked : shapeTest 4=true := by decide

theorem quad_mem (a b c d : Fin 4) (h : [a,b,c,d].Nodup) : (a,b,c,d) ∈ quadruples := by
  apply List.mem_filter.mpr
  refine ⟨?_,by simpa using h⟩
  simp only [List.mem_flatMap,List.mem_map,List.mem_ofFn]
  exact ⟨a,⟨a,rfl⟩,b,⟨b,rfl⟩,c,⟨c,rfl⟩,d,⟨d,rfl⟩,rfl⟩

theorem splits_mem (n : Nat) (a b c : Fin 6) (h : a.val+b.val+c.val=n) : (a,b,c)∈splits n := by
  apply List.mem_filter.mpr
  refine ⟨?_,by simpa using h⟩
  simp only [List.mem_flatMap,List.mem_map,List.mem_ofFn]
  exact ⟨a,⟨a,rfl⟩,b,⟨b,rfl⟩,c,⟨c,rfl⟩,rfl⟩

theorem shape_checked (sh : Fin 5) : shapeTest sh=true := by
  have h : sh=0 ∨ sh=1 ∨ sh=2 ∨ sh=3 ∨ sh=4 := by omega
  rcases h with h|h|h|h|h <;> subst sh
  · exact shape0_checked
  · exact shape1_checked
  · exact shape2_checked
  · exact shape3_checked
  · exact shape4_checked

theorem shape_sound (sh : Fin 5) (a b c d : Fin 4) (x y z : Fin 6)
    (hq : [a,b,c,d].Nodup) (hs : x.val+y.val+z.val=9-sCount sh)
    (hb : budget sh (a,b,c,d) (x,y,z)=true) : sh=4 ∧ survivor (a,b,c,d) (x,y,z)=true := by
  have h := List.all_eq_true.mp (shape_checked sh) (a,b,c,d) (quad_mem a b c d hq)
  have h' := List.all_eq_true.mp h (x,y,z) (splits_mem (9-sCount sh) x y z hs)
  simpa [hb] using h'

#print axioms quad_mem
#print axioms splits_mem
#print axioms shape_sound
#print axioms witness5
#print axioms witness7
#print axioms five_lower
#print axioms seven_profiles
#print axioms seven_triangles
#print axioms larger_prime_bound
#print axioms mem_rows
#print axioms determinant_bound
#print axioms shape0_checked
#print axioms shape1_checked
#print axioms shape2_checked
#print axioms shape3_checked
#print axioms shape4_checked
end SmallOddTorsion3
