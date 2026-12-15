import HodgeCoinvariant117

namespace HodgeZero690
open HodgeCoinvariant117
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev Sheet := Fin 15
abbrev Row := Fin 16
abbrev Col := Fin 45
abbrev V := Vec 13
inductive Gen where | a | b deriving DecidableEq, BEq, Inhabited
open Gen

def perm (side : Bool) (g : Gen) (i : Sheet) : Sheet :=
  match side,g with
  | false,a => (#[7,8,0,12,4,3,11,2,10,9,1,13,5,6,14] : Array Sheet)[i.val]!
  | true,a => (#[10,6,11,3,14,2,7,1,8,4,13,5,12,0,9] : Array Sheet)[i.val]!
  | false,b => (#[13,5,7,9,3,11,1,4,10,2,12,14,0,8,6] : Array Sheet)[i.val]!
  | true,b => (#[14,9,4,6,7,12,1,0,13,10,3,5,8,11,2] : Array Sheet)[i.val]!

def inv (side : Bool) (g : Gen) (i : Sheet) : Sheet :=
  ((List.finRange 15).find? fun j => perm side g j == i).getD 0

def gens : List Gen := [a,b]

theorem permutations : ∀ (side : Bool) (i : Sheet), gens.all (fun g =>
    inv side g (perm side g i) == i && perm side g (inv side g i) == i) = true := by decide

def dot (i j : Sheet) : Nat :=
  ((List.range 4).map (fun k => ((i.val+1)/2^k)%2*(((j.val+1)/2^k)%2))).sum%2

def C (i j : Sheet) : Int := if dot i j=0 then 1 else 0
def Z (i j : Sheet) : Int := 7*C i j-3

theorem incidence_intertwines : ∀ i j : Sheet, gens.all (fun g =>
    C i (perm false g j) == C (inv true g i) j &&
    C i (inv false g j) == C (perm true g i) j) = true := by decide

theorem gram : ∀ i j : Sheet,
    ((List.finRange 15).map (fun k => C k i*C k j)).sum = if i=j then 7 else 3 := by decide

theorem scaled_inverse : ∀ i j : Sheet,
    (((List.finRange 15).map (fun k => C i k*Z k j)).sum = if i=j then 28 else 0) ∧
    (((List.finRange 15).map (fun k => Z i k*C k j)).sum = if i=j then 28 else 0) := by decide

-- Letter's inverse bit is true. Flow indexes the initial sheet in the
-- forward orientation even when the path traverses the edge backwards.
abbrev Letter := Gen × Bool
def words : Array (List Letter) := #[
  [(a,true),(a,true),(a,true),(b,true),(b,true),(b,true),(b,true),(b,true)],
  List.flatten (List.replicate 3 [(a,true),(a,true),(b,false),(a,false),(b,false)]),
  List.flatten (List.replicate 2 [(a,true),(b,true),(a,false),(b,true),(b,true),(a,false),(b,false),(b,false)])]

def step (side : Bool) (l : Letter) (i : Sheet) : Sheet :=
  if l.2 then inv side l.1 i else perm side l.1 i

def travel (side : Bool) (w : List Letter) (i : Sheet) : Sheet := w.foldl (fun j l => step side l j) i

theorem relators_close : ∀ (side : Bool) (i : Sheet) (w : Fin 3), travel side words[w.val]! i = i := by decide

def rest (side : Bool) : Array (Gen × Sheet) := if side then
  #[(a,1),(a,2),(a,3),(a,8),(a,9),(a,10),(a,11),(a,12),(a,14),(b,1),(b,2),(b,3),(b,4),(b,5),(b,6),(b,11)]
else
  #[(a,1),(a,4),(a,5),(a,6),(a,7),(a,8),(a,9),(a,10),(a,14),(b,1),(b,2),(b,3),(b,4),(b,5),(b,8),(b,14)]

def treeEdges (side : Bool) : List (Gen × Sheet) :=
  (gens.flatMap fun g => (List.finRange 15).map fun i => (g,i)).filter fun e => !(rest side).toList.contains e

def reachStep (side : Bool) (seen : List Sheet) : List Sheet :=
  (seen ++ ((treeEdges side).flatMap fun (g,i) =>
    let j := perm side g i
    if seen.contains i || seen.contains j then [i,j] else [])).eraseDups

def reachable (side : Bool) := (List.range 15).foldl (fun s _ => reachStep side s) [0]

theorem spanning_trees : ∀ side : Bool,
    (rest side).toList.eraseDups.length = 16 ∧ (treeEdges side).length = 14 ∧
    (reachable side).length = 15 := by decide

def flow (side : Bool) (w : List Letter) (start : Sheet) (e : Gen × Sheet) : Int :=
  (w.foldl (fun (i,c) l =>
    let j := step side l i
    let add := if l.1 == e.1 && (if l.2 then j else i) == e.2 then
      (if l.2 then -1 else 1) else 0
    (j,c+add)) (start,(0 : Int))).2

def relation (side : Bool) (i : Row) (j : Col) : Int :=
  flow side words[j.val/15]! (Fin.ofNat 15 (j.val%15)) (rest side)[i.val]!

def column (side : Bool) (j : Col) : V := fun i => relation side i j

def lin (v : V) : Int := v 0+v 7+v 10+v 12

def proj (v : V) : V := sub v (basis 0 (lin v))

def target (side : Bool) (i : Row) : V :=
  if side then basis i 1 else if i=0 then basis 0 2 else proj (basis i 1)

-- Explicit integer coefficient certificates, indexed by target row and then
-- relation column. Each was independently checked against the exact flows.
def coeff0 : Array (Array Int) := #[
  #[-1,0,-1,0,2,0,-1,0,0,-1,0,0,0,-1,1,-1,0,0,0,-1,0,0,0,0,0,1,-1,-1,0,-1,1,0,-1,0,-1,-1,-1,0,-1,1,-1,-1,0,-2,0],
  #[0,-1,0,0,-1,-1,0,1,1,0,0,-1,-1,0,1,-1,-1,0,0,0,-1,0,0,0,-1,0,0,0,-1,0,-2,0,0,0,-1,-1,-1,-1,0,-1,0,0,-1,0,-2],
  #[-1,2,0,1,0,1,0,0,0,0,-1,1,-1,-1,-1,0,0,1,0,0,0,0,0,-1,0,1,0,0,0,0,0,0,0,0,0,1,1,0,-1,1,-1,0,0,0,2],
  #[-2,1,0,1,1,-1,0,1,0,-1,0,0,-1,1,0,1,-1,0,0,0,0,0,1,-1,0,1,0,0,0,0,0,1,0,0,-1,1,0,0,1,0,0,0,1,-1,1],
  #[0,1,0,1,-1,0,-1,0,0,0,0,0,0,0,0,0,0,1,1,1,0,0,0,-1,0,0,0,0,0,-1,-1,0,0,0,1,0,0,-1,1,0,-2,0,1,1,3],
  #[-2,0,1,1,0,0,0,1,1,0,0,0,-1,0,1,1,1,0,0,1,0,0,1,1,1,0,0,0,1,0,1,1,1,1,0,2,2,1,1,0,0,1,1,1,1],
  #[-2,0,0,0,1,-1,0,-1,0,0,0,0,0,0,1,-1,0,0,0,0,0,0,0,0,-1,0,-1,-1,0,-1,0,0,-1,-1,-1,-1,-1,0,0,0,-1,-1,-1,-2,0],
  #[0,-1,-1,0,1,1,-1,-1,0,0,1,-1,1,0,1,0,0,0,0,0,0,0,0,-1,0,0,0,0,0,-1,1,-2,0,-1,-1,-1,0,0,0,1,-1,0,0,0,0],
  #[0,0,0,0,-1,0,0,1,1,0,0,0,-1,0,-2,0,-1,0,0,0,0,-1,0,0,-1,0,-1,0,-1,0,-1,-1,0,0,0,-1,-1,-2,0,-2,-2,0,0,0,0],
  #[0,0,-1,0,-1,1,0,0,-1,1,0,-1,0,-1,1,0,1,0,-1,0,0,0,-1,-1,-1,0,0,0,0,-1,-1,0,-1,-1,0,-1,0,0,-1,0,-1,-1,-2,0,0],
  #[2,0,-1,0,0,2,0,0,0,0,0,0,1,0,-1,0,0,1,1,1,1,0,0,1,0,1,0,0,1,0,2,0,1,0,1,0,1,1,1,1,0,0,1,2,2],
  #[0,0,0,0,-1,0,-1,1,0,0,0,0,1,0,1,1,0,1,0,1,0,0,0,0,0,1,0,0,0,-1,-1,1,0,0,1,0,1,0,1,0,-1,0,1,1,2],
  #[1,-1,0,-1,-1,-1,-1,-1,-1,0,0,0,1,1,1,0,0,-1,0,0,-1,0,-1,-1,-1,0,0,0,-1,-1,-1,-1,-1,-2,0,-1,-1,-1,0,-2,0,-2,-1,-1,-1],
  #[0,0,0,0,0,1,0,0,0,0,0,1,0,0,-1,1,1,0,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,1,0,1,0,1,1,0,0,0,0,2],
  #[1,-2,0,-1,0,-1,0,0,0,0,1,-1,0,1,1,0,0,-1,0,0,0,0,0,1,0,-1,0,0,0,0,0,0,0,0,0,-1,-1,0,1,-1,1,0,0,0,-2],
  #[0,0,0,-1,1,1,0,0,0,-1,0,1,0,0,-1,0,-1,0,-1,0,0,1,0,0,0,0,0,0,0,1,1,0,0,0,-1,0,-1,-1,0,0,1,0,0,0,0],
]
def coeff1 : Array (Array Int) := #[
  #[0,0,0,1,0,0,0,1,1,0,-1,-1,0,0,-1,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,-1,0,0,0,1,1,1,-1,-1,2],
  #[-1,0,-2,-1,0,-1,0,0,0,0,0,-1,1,1,1,0,-1,0,-1,-1,0,0,0,0,-1,-1,-1,0,-1,0,-2,0,-1,0,-1,-1,-2,-1,-2,0,-1,-1,-2,0,0],
  #[1,-1,0,-1,1,0,-1,0,0,0,-1,0,0,0,0,0,-1,0,-1,0,0,-1,1,0,-1,0,-1,0,0,-1,-1,-2,-1,-1,0,0,-1,-1,1,0,-2,0,-1,-1,0],
  #[0,0,2,0,0,-1,-1,0,0,0,0,0,0,-2,0,0,0,0,-1,0,0,0,-1,0,0,-1,-1,0,0,-1,0,-1,0,-1,-1,-1,-1,0,0,-2,-1,-1,0,0,-1],
  #[0,0,-1,0,0,0,0,1,0,-1,-1,-1,1,0,0,-1,-1,1,0,0,0,-1,0,0,-1,-1,-1,0,0,0,-1,-1,-1,0,-1,-2,-2,-1,0,1,0,0,-1,-1,1],
  #[-1,1,0,1,0,0,0,1,1,-1,-1,-1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,-1,0,0,0,1,1,1,-1,-1,2],
  #[0,0,-1,1,0,0,0,1,1,-1,-2,-1,-1,0,0,-1,-1,-1,0,0,0,-1,-1,0,-1,-1,-1,0,0,0,0,0,-1,-2,-2,-2,-2,-1,-2,0,-1,0,-1,-1,-1],
  #[0,0,-1,-1,0,-1,0,1,0,-1,0,0,0,1,0,0,-1,-1,0,0,-1,0,0,0,0,-1,-1,0,0,0,-1,-1,-1,-1,1,0,-2,-1,-1,0,-1,-1,-1,0,0],
  #[0,1,1,1,-1,0,0,0,1,0,0,0,-1,0,0,1,1,0,0,0,0,1,0,0,1,0,1,1,0,0,1,1,1,0,1,1,1,1,0,0,2,1,1,0,1],
  #[0,1,1,-1,0,0,0,0,0,0,-1,1,0,0,0,0,0,1,0,0,0,0,0,-1,1,1,0,0,1,0,0,0,0,1,1,1,1,0,2,0,-1,0,0,1,0],
  #[0,-1,1,1,1,-1,-1,0,0,0,0,0,0,0,0,-1,0,1,0,0,1,0,0,0,-1,0,1,0,0,0,1,0,1,0,-1,-1,1,1,0,0,0,0,0,0,0],
  #[0,1,1,-1,0,0,0,0,0,0,0,0,0,-1,-1,0,0,0,1,-1,0,0,-1,0,1,0,-1,0,0,0,0,-1,0,1,1,0,0,0,0,-1,0,-1,0,0,-1],
  #[0,0,1,0,1,-1,0,-1,1,0,0,-1,0,-1,0,1,0,-1,0,0,0,0,0,0,0,-1,-1,0,0,0,0,0,0,-1,0,0,-1,0,-1,-1,0,0,-1,0,0],
  #[1,0,0,0,0,1,0,0,-1,-1,0,0,0,0,-1,-1,0,1,0,0,0,-1,0,0,0,0,0,0,0,0,-1,-1,0,0,0,-1,1,0,1,0,-1,0,0,-1,0],
  #[0,0,-1,1,0,0,-1,0,0,0,0,0,-1,1,0,0,0,0,-1,-1,0,0,0,0,-1,0,1,-1,0,0,0,0,0,-1,-1,-1,0,0,-2,0,0,-1,0,-1,0],
  #[0,0,-1,2,1,0,0,0,1,-1,-1,0,-1,0,0,0,0,0,-1,1,0,0,0,1,-1,0,0,0,0,0,1,1,0,-1,-2,-1,0,0,-1,1,1,1,0,-1,1],
]

def coeff (side : Bool) (i : Row) (j : Col) : Int :=
  (if side then coeff1 else coeff0)[i.val]![j.val]!

def comboList (side : Bool) (f : Col → Int) (l : List Col) : V :=
  fun i => (l.map (fun j => f j * relation side i j)).sum

def combo (side : Bool) (f : Col → Int) : V := comboList side f (List.finRange 45)

theorem certificates : ∀ (side : Bool) (i k : Row), combo side (coeff side i) k = target side i k := by decide

theorem even_columns : ∀ j : Col, lin (column false j)%2=0 := by decide

-- Actual integral relation lattice (additive span of integer multiples of
-- the columns), with proof of both inclusions, not only a Smith label.
def relGen (side : Bool) (v : V) : Prop := ∃ (j : Col) (c : Int), v=scale c (column side j)

theorem comboList_span (side : Bool) (f : Col → Int) (l : List Col) :
    Span (relGen side) (comboList side f l) := by
  induction l with
  | nil => exact Span.zero
  | cons j l ih =>
    have eq : comboList side f (j::l) = add (scale (f j) (column side j)) (comboList side f l) := by
      funext i
      simp [comboList,add,scale,column]
    rw [eq]
    exact Span.add (Span.ofGen ⟨j,f j,rfl⟩) ih

theorem target_span (side : Bool) (i : Row) : Span (relGen side) (target side i) := by
  have eq : combo side (coeff side i) = target side i := by
    funext k
    exact certificates side i k
  rw [← eq]
  exact comboList_span side _ _

theorem scale_add (c : Int) (v w : V) : scale c (add v w) = add (scale c v) (scale c w) := by
  funext i
  simp [scale,add,Int.mul_add]

theorem scale_span (side : Bool) (c : Int) (v : V) (h : Span (relGen side) v) :
    Span (relGen side) (scale c v) := by
  induction h with
  | zero =>
    have eq : scale c (zero : V) = zero := by funext i; simp [scale,zero]
    rw [eq]; exact Span.zero
  | @ofGen v h =>
    rcases h with ⟨j,d,eq⟩
    apply Span.ofGen
    refine ⟨j,c*d,?_⟩
    rw [eq]
    funext i
    simp [scale,Int.mul_assoc]
  | @add v w hv hw ihv ihw =>
    rw [scale_add]
    exact Span.add ihv ihw

theorem basis_scale (i : Row) (c : Int) : basis i c = scale c (basis i 1 : V) := by
  funext k
  by_cases h : k=i <;> simp [basis,scale,h]

theorem line_lattice_all (v : V) : Span (relGen true) v := by
  apply span_of_basis
  intro i
  rw [basis_scale]
  apply scale_span
  simpa [target] using target_span true i

theorem lin_add (v w : V) : lin (add v w) = lin v+lin w := by
  simp [lin,add] <;> omega

theorem lin_scale (c : Int) (v : V) : lin (scale c v) = c*lin v := by
  simp [lin,scale,Int.mul_add]

theorem proj_add (v w : V) : proj (add v w) = add (proj v) (proj w) := by
  funext k
  unfold proj
  rw [lin_add]
  by_cases h : k=0 <;> simp [sub,basis,add,h] <;> omega

theorem proj_scale (c : Int) (v : V) : proj (scale c v) = scale c (proj v) := by
  funext k
  unfold proj
  rw [lin_scale]
  by_cases h : k=0 <;> simp [sub,basis,scale,h,Int.mul_sub]

theorem proj_zero_basis : proj (basis (0 : Row) 1 : V) = zero := by
  funext k
  have h : lin (basis (0 : Row) 1 : V)=1 := by decide
  simp [proj,h,sub,zero]

theorem proj_basis_span (i : Row) : Span (relGen false) (proj (basis i 1 : V)) := by
  by_cases h : i=0
  · subst i; rw [proj_zero_basis]; exact Span.zero
  · simpa [target,h] using target_span false i

theorem projection_span (v : V) : Span (relGen false) (proj v) := by
  have aux : ∀ l : List Row, Span (relGen false) (proj (sumBasis v l)) := by
    intro l
    induction l with
    | nil =>
      have eq : proj (sumBasis v [])=zero := by
        funext k
        simp [sumBasis,proj,lin,sub,basis,zero]
      rw [eq]; exact Span.zero
    | cons i l ih =>
      rw [sumBasis_cons,proj_add]
      apply Span.add _ ih
      rw [basis_scale,proj_scale]
      exact scale_span false _ _ (proj_basis_span i)
  rw [← sumBasis_full v]
  exact aux _

theorem point_lattice_even (v : V) (h : Span (relGen false) v) : 2 ∣ lin v := by
  induction h with
  | zero => exact ⟨0,by simp [lin,zero]⟩
  | @ofGen v h =>
    rcases h with ⟨j,c,eq⟩
    have hd : (2:Int) ∣ lin (column false j) := Int.dvd_iff_emod_eq_zero.mpr (even_columns j)
    rcases hd with ⟨d,hd⟩
    refine ⟨c*d,?_⟩
    rw [eq,lin_scale,hd]
    simp [Int.mul_assoc,Int.mul_comm]
  | @add v w hv hw ihv ihw =>
    rcases ihv with ⟨a,ha⟩
    rcases ihw with ⟨b,hb⟩
    exact ⟨a+b,by rw [lin_add,ha,hb,Int.mul_add]⟩

theorem point_lattice_of_even (v : V) (h : 2 ∣ lin v) : Span (relGen false) v := by
  rcases h with ⟨q,hq⟩
  have hv : add (proj v) (scale q (basis (0 : Row) 2 : V))=v := by
    funext i
    by_cases hi : i=0 <;> simp [proj,add,sub,basis,scale,hq,hi] <;> omega
  rw [← hv]
  apply Span.add (projection_span v)
  apply scale_span
  simpa [target] using target_span false (0 : Row)

theorem point_lattice_exact (v : V) : Span (relGen false) v ↔ 2 ∣ lin v :=
  ⟨point_lattice_even v,point_lattice_of_even v⟩

theorem parity_nontrivial : lin (basis (0 : Row) 1 : V)=1 := by decide

#print axioms permutations
#print axioms incidence_intertwines
#print axioms gram
#print axioms scaled_inverse
#print axioms relators_close
#print axioms spanning_trees
#print axioms certificates
#print axioms even_columns
#print axioms comboList_span
#print axioms target_span
#print axioms scale_span
#print axioms line_lattice_all
#print axioms projection_span
#print axioms point_lattice_even
#print axioms point_lattice_of_even
#print axioms point_lattice_exact
#print axioms parity_nontrivial

end HodgeZero690
