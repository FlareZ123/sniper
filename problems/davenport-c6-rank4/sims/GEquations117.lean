import AtomCubicClasses117
open Lean.Grind
set_option maxHeartbeats 50000000
set_option maxRecDepth 10000
set_option linter.unusedSimpArgs false
namespace DavenportGEquations117
open DavenportExact42 DavenportCoefficient117 DavenportCentered117 DavenportCharacter117 DavenportAtomCubic117
abbrev H := BitVec 2
abbrev Row := Fin 3
def pos (r : Row) (i : H) : Fin 12 := ⟨4*r.val+i.toNat,by have := i.isLt; omega⟩
def classes (t : Tr) : List Tr := sortedTriples.filter (fun s => tc s==tc t)
-- All the identities below refer to the three physical rows 4..7,8..11,12..15.
def rowTriple (r : Row) (i j k : H) : Tr := (pos r i,pos r j,pos r k)
def cross (i j k : H) : Tr := (pos 0 i,pos 1 j,pos 2 k)
def hlist : List H := [0,1,2,3]
def orbit (i j k : H) : List Tr := hlist.map (fun h => cross (i^^^h) (j^^^h) (k^^^h))
def zeroCross (i j k : H) : Tr := let h := i^^^j^^^k; cross (i^^^h) (j^^^h) (k^^^h)
def badCross (i j k : H) : Tr := let h := i^^^j^^^k^^^1; cross (i^^^h) (j^^^h) (k^^^h)
def ell (d i : H) : Bool := !(i==0 || i==d)
def pairRep (d : H) (s : Bool) : H := if s then (if d=1 then 2 else 1) else 0
def twoRow (r s : Row) (i j k : H) : Tr := (pos r i,pos r j,pos s k)
def g4second (_r s t : Row) (d i k : H) : Tr :=
  let j := pairRep d (true ^^ ell d i ^^ ell d k)
  twoRow t s j (j^^^d) (k^^^d)

-- Symmetric contraction is invariant under sorting the three actual positions.
theorem contraction_sort (p : Poly) (ys : Fin 12 → V) (t : Tr) : contraction p ys (sort3 t)=contraction p ys t := by
  rcases t with ⟨i,j,k⟩
  simp only [sort3,contraction]
  split <;> split <;> try split
  all_goals
    simp only [Prod.fst,Prod.snd]
    try rfl
    try exact tri_swap23 _ _ _ _
    try exact tri_swap12 _ _ _ _
    try rw [tri_swap12 p (ys k) (ys i) (ys j),tri_swap23 p (ys i) (ys k) (ys j)]
    try rw [tri_swap23 p (ys j) (ys k) (ys i),tri_swap12 p (ys j) (ys i) (ys k)]
    try rw [tri_swap12 p (ys k) (ys j) (ys i),tri_swap23 p (ys j) (ys k) (ys i),tri_swap12 p (ys j) (ys i) (ys k)]

theorem g1_table : ∀ r : Row, ∀ i j k : H, distinct (rowTriple r i j k)=true →
    classes (rowTriple r i j k)=[sort3 (rowTriple r i j k)] := by decide

theorem g2_table : ∀ i j : H, classes (cross i j (i^^^j))=[cross i j (i^^^j)] := by decide

theorem g3_table : ∀ i j k : H, (orbit i j k).Perm (classes (zeroCross i j k)++classes (badCross i j k)) := by decide

theorem g4_table : ∀ r s t : Row, ∀ d i k : H, r≠s → r≠t → s≠t → d≠0 →
    (classes (twoRow r s i (i^^^d) k)).Perm [sort3 (twoRow r s i (i^^^d) k),sort3 (g4second r s t d i k)] := by decide

theorem cross_distinct : ∀ i j k : H, distinct (cross i j k)=true := by decide

theorem twoRow_distinct : ∀ r s : Row, ∀ d i k : H, r≠s → d≠0 → distinct (twoRow r s i (i^^^d) k)=true := by decide

def classEquations (p : Poly) (ys : Fin 12 → V) : Prop := ∀ t : Tr, distinct t=true → sumOver (classes t) (contraction p ys)=1

theorem G1 (p : Poly) (ys : Fin 12 → V) (h : classEquations p ys) (r : Row) (i j k : H) (hd : distinct (rowTriple r i j k)=true) :
    contraction p ys (rowTriple r i j k)=1 := by
  have he := h _ hd
  rw [g1_table r i j k hd] at he
  simpa [sumOver,sumF,contraction_sort,Fin.add_zero] using he

theorem G2 (p : Poly) (ys : Fin 12 → V) (h : classEquations p ys) (i j : H) :
    contraction p ys (cross i j (i^^^j))=1 := by
  have he := h _ (cross_distinct i j (i^^^j))
  rw [g2_table i j] at he
  simpa [sumOver,sumF,Fin.add_zero] using he

theorem G3 (p : Poly) (ys : Fin 12 → V) (h : classEquations p ys) (i j k : H) :
    sumOver (orbit i j k) (contraction p ys)=2 := by
  rw [sumOver_perm (g3_table i j k),sumOver_append]
  have hz : distinct (zeroCross i j k)=true := by unfold zeroCross; apply cross_distinct
  have hb : distinct (badCross i j k)=true := by unfold badCross; apply cross_distinct
  rw [h _ hz,h _ hb]
  decide

theorem G4 (p : Poly) (ys : Fin 12 → V) (h : classEquations p ys) (r s t : Row) (d i k : H)
    (hrs : r≠s) (hrt : r≠t) (hst : s≠t) (hd : d≠0) :
    contraction p ys (twoRow r s i (i^^^d) k)+contraction p ys (g4second r s t d i k)=1 := by
  have he := h _ (twoRow_distinct r s d i k hrs hd)
  rw [sumOver_perm (g4_table r s t d i k hrs hrt hst hd)] at he
  simpa [sumOver,sumF,contraction_sort,Fin.add_zero] using he

-- One occurrence-level theorem passes all the exact necessary conditions to
-- the contraction census, without assuming any property of the odd labels.
theorem original_atom_G (xs : List CRTVec) (bs : List (List CRTVec)) (ys : Fin 12 → V)
    (ha : atomCRT xs) (hp : xs.Perm (bs.flatten++singletonList ys))
    (hbs : ∀ q ∈ bs, q.length=2 ∧ (blockSumCRT q).1=fun _ => 0) (hlen : bs.length=13) :
    ∃ p : Poly,
      (∀ u, tri p (signedVec ys idxs u) (signedVec ys idxs u) (signedVec ys idxs u)+lin p (signedVec ys idxs u)=target u) ∧
      classEquations p ys ∧
      (∀ r i j k, distinct (rowTriple r i j k)=true → contraction p ys (rowTriple r i j k)=1) ∧
      (∀ i j, contraction p ys (cross i j (i^^^j))=1) ∧
      (∀ i j k, sumOver (orbit i j k) (contraction p ys)=2) ∧
      (∀ r s t d i k, r≠s → r≠t → s≠t → d≠0 →
        contraction p ys (twoRow r s i (i^^^d) k)+contraction p ys (g4second r s t d i k)=1) := by
  let blocks := bs++(singletonList ys).map (fun x => [x])
  have hb : xs.Perm blocks.flatten := by
    simpa only [blocks,List.flatten_append,flatten_singletons] using hp
  have hn : ∀ q ∈ blocks, q≠[] := by
    intro q hq
    simp only [blocks,List.mem_append,List.mem_map] at hq
    rcases hq with hq|⟨x,_,rfl⟩
    · have h := (hbs q hq).1
      intro hq'; simp [hq'] at h
    · simp
  have hc := compression_of_perm xs blocks hb ha hn
  simp only [blocks,List.map_append,map_singletons] at hc
  have hz : ∀ x ∈ bs.map blockSumCRT, x.1=fun _ => 0 := by
    intro x hx
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hx
    exact (hbs q hq).2
  obtain ⟨p,hcenter,hclass⟩ := atom_forces_all_cubic_classes _ ys hc hz (by simp [hlen])
  refine ⟨p,hcenter,hclass,?_,?_,?_,?_⟩
  · exact G1 p ys hclass
  · exact G2 p ys hclass
  · exact G3 p ys hclass
  · exact G4 p ys hclass

#print axioms original_atom_G
#print axioms contraction_sort
#print axioms G1
#print axioms G2
#print axioms G3
#print axioms G4
end DavenportGEquations117
