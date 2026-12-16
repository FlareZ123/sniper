import Std

/-! Independent strict row-once construction. The general matching and
three-block C2/C3 lemmas are kernel proved; finite small cases and the
monotone two-block patch are checked by literal finite predicates. -/
namespace RowOnce22

abbrev Cell (R C : Type) := R × C
abbrev Edge (R C : Type) := Cell R C × Cell R C

def ends {A : Type} (P : List (A × A)) : List A := P.flatMap (fun p => [p.1,p.2])

def occupied {R C : Type} (B : R → C → Prop) (E : List (Edge R C)) (r : R) (c : C) : Prop :=
  B r c ∨ (r,c) ∈ ends E

def Legal {R C : Type} (O : R → C → Prop) (e : Edge R C) : Prop :=
  (e.1.1 ≠ e.2.1 → e.1.2 ≠ e.2.2 → ¬ (O e.1.1 e.2.2 ∧ O e.2.1 e.1.2)) ∧
  ∀ k : R, ∀ l : C, k ≠ e.1.1 → k ≠ e.2.1 → l ≠ e.1.2 → l ≠ e.2.2 →
    ¬ (O k l ∧ O k e.1.2 ∧ O k e.2.2 ∧ O e.1.1 l ∧ O e.2.1 l)

def Admissible {R C : Type} (B : R → C → Prop) (E : List (Edge R C)) : Prop :=
  (ends E).Nodup ∧ (∀ p ∈ ends E, ¬ B p.1 p.2) ∧ ∀ e ∈ E, Legal (occupied B E) e

def RowOnce {R C : Type} (E : List (Edge R C)) : Prop := ((ends E).map Prod.fst).Nodup

def Nondegenerate {R C : Type} (E : List (Edge R C)) : Prop :=
  ∀ e ∈ E, e.1.1 ≠ e.2.1 ∧ e.1.2 ≠ e.2.2

theorem no_four : ∀ a b c d : Fin 3, a ≠ b → c ≠ a → c ≠ b → a ≠ d → b ≠ d → c ≠ d → False := by
  intro a b c d h1 h2 h3 h4 h5 h6
  have t1 : a.val ≠ b.val := fun h => h1 (Fin.ext h)
  have t2 : c.val ≠ a.val := fun h => h2 (Fin.ext h)
  have t3 : c.val ≠ b.val := fun h => h3 (Fin.ext h)
  have t4 : a.val ≠ d.val := fun h => h4 (Fin.ext h)
  have t5 : b.val ≠ d.val := fun h => h5 (Fin.ext h)
  have t6 : c.val ≠ d.val := fun h => h6 (Fin.ext h)
  omega

theorem three_block_legal {R C : Type} (g : C → Fin 3) (miss : R → Fin 3)
    (O : R → C → Prop) (confined : ∀ r j, O r j → g j ≠ miss r)
    {r s : R} {j q : C} (diff : miss r ≠ miss s) (hj : g j = miss s) (hq : g q = miss r) :
    Legal O ((r,j),(s,q)) := by
  constructor
  · intro _ _ bad
    exact confined r q bad.1 hq
  · intro k l _ _ _ _ bad
    have hl1 : g l ≠ g j := by rw [hj]; exact confined s l bad.2.2.2.2
    have hl2 : g l ≠ g q := by rw [hq]; exact confined r l bad.2.2.2.1
    have hjq : g j ≠ g q := by rw [hj,hq]; exact Ne.symm diff
    exact no_four (g j) (g q) (g l) (miss k) hjq hl1 hl2
      (confined k j bad.2.1) (confined k q bad.2.2.1) (confined k l bad.1)

theorem ends_length {A : Type} (P : List (A × A)) : (ends P).length = 2*P.length := by
  induction P with
  | nil => rfl
  | cons p P ih => simp [ends, List.flatMap_cons] at *; omega

theorem nodup_of_map {A B : Type} (f : A → B) (L : List A) (h : (L.map f).Nodup) : L.Nodup := by
  induction L with
  | nil => simp
  | cons a L ih =>
    simp only [List.map_cons,List.nodup_cons] at h ⊢
    exact ⟨fun hm => h.1 (List.mem_map.mpr ⟨a,hm,rfl⟩), ih h.2⟩

theorem pair_row_distinct {A : Type} (P : List (A × A)) (h : (ends P).Nodup) :
    ∀ p ∈ P, p.1 ≠ p.2 := by
  induction P with
  | nil => simp
  | cons q P ih =>
    simp [ends,List.flatMap_cons,List.nodup_cons] at h
    intro p hp
    rcases List.mem_cons.mp hp with he | he
    · subst p; exact h.1.1
    · exact ih h.2.2 p he

def lift {R C : Type} (miss : R → Fin 3) (pick : R → Fin 3 → C) (P : List (R × R)) : List (Edge R C) :=
  P.map (fun p => ((p.1,pick p.1 (miss p.2)),(p.2,pick p.2 (miss p.1))))

theorem lift_rows {R C : Type} (miss : R → Fin 3) (pick : R → Fin 3 → C) (P : List (R × R)) :
    (ends (lift miss pick P)).map Prod.fst = ends P := by
  induction P with
  | nil => rfl
  | cons p P ih => simpa [ends,lift,List.flatMap_cons] using ih

/-- Turning a row-disjoint, distinct-type matching into strict cell pairs.
The hole choices must be in the other row's missing block. -/
theorem lift_admissible {R C : Type} (B : R → C → Prop) (g : C → Fin 3) (miss : R → Fin 3)
    (pick : R → Fin 3 → C) (P : List (R × R))
    (baseConf : ∀ r j, B r j → g j ≠ miss r)
    (rows : (ends P).Nodup)
    (diff : ∀ p ∈ P, miss p.1 ≠ miss p.2)
    (holes : ∀ p ∈ P,
       (g (pick p.1 (miss p.2)) = miss p.2 ∧ ¬ B p.1 (pick p.1 (miss p.2))) ∧
       (g (pick p.2 (miss p.1)) = miss p.1 ∧ ¬ B p.2 (pick p.2 (miss p.1)))) :
    Admissible B (lift miss pick P) ∧ RowOnce (lift miss pick P) ∧ Nondegenerate (lift miss pick P) := by
  let E := lift miss pick P
  have rowN : ((ends E).map Prod.fst).Nodup := by simpa [E,lift_rows] using rows
  have added : ∀ r j, (r,j) ∈ ends E → ¬ B r j ∧ g j ≠ miss r := by
    intro r j hm
    rcases List.mem_flatMap.mp hm with ⟨e,he,hmem⟩
    rcases List.mem_map.mp he with ⟨p,hp,rfl⟩
    have hd := diff p hp
    have hh := holes p hp
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hmem
    rcases hmem with he | he
    · cases he
      exact ⟨hh.1.2, fun eq => hd (eq.symm.trans hh.1.1)⟩
    · cases he
      exact ⟨hh.2.2, fun eq => hd (hh.2.1.symm.trans eq)⟩
  have allConf : ∀ r j, occupied B E r j → g j ≠ miss r := by
    intro r j h; exact h.elim (baseConf r j) (fun hm => (added r j hm).2)
  refine ⟨⟨nodup_of_map Prod.fst _ rowN,?_,?_⟩,rowN,?_⟩
  · intro c hc; exact (added c.1 c.2 hc).1
  · intro e he
    rcases List.mem_map.mp he with ⟨p,hp,rfl⟩
    exact three_block_legal g miss (occupied B E) allConf (diff p hp) (holes p hp).1.1 (holes p hp).2.1
  · intro e he
    rcases List.mem_map.mp he with ⟨p,hp,rfl⟩
    refine ⟨pair_row_distinct P rows p hp,?_⟩
    intro eq
    have h := holes p hp
    exact diff p hp (h.2.1.symm.trans ((congrArg g eq).symm.trans h.1.1))

theorem zip_ends_perm {A : Type} (L M : List A) (h : L.length = M.length) :
    (ends (L.zip M)).Perm (L++M) := by
  induction L generalizing M with
  | nil => cases M <;> simp_all [ends]
  | cons a L ih =>
    cases M with
    | nil => simp at h
    | cons b M =>
      have h' : L.length = M.length := by simpa using h
      have hp := (ih M h').cons b |>.cons a
      have hm : (a :: b :: (L++M)).Perm (a :: (L++b::M)) :=
        List.Perm.cons a List.perm_middle.symm
      simpa [ends,List.flatMap_cons] using hp.trans hm

theorem row_pair_counts (x y z k : Nat) (hs : x+y+z=2*k) (hx:x≤k) (hy:y≤k) (hz:z≤k) :
    (k-z)+(k-y)=x ∧ (k-z)+(k-x)=y ∧ (k-y)+(k-x)=z := by omega

/-- Construct the three cross-type matchings by splitting lists and zipping.
The theorem proves both full coverage (permutation) and distinct types. -/
theorem tripartite_match {R : Type} (miss : R → Fin 3) (A B C : List R) (k : Nat)
    (hs : A.length+B.length+C.length=2*k)
    (ha:A.length≤k) (hb:B.length≤k) (hc:C.length≤k)
    (ta:∀ r∈A, miss r=0) (tb:∀ r∈B, miss r=1) (tc:∀ r∈C, miss r=2) :
    ∃ P : List (R × R), (ends P).Perm (A++B++C) ∧ P.length=k ∧
      (∀ p∈P, miss p.1 ≠ miss p.2) := by
  let ab := k-C.length
  let ac := k-B.length
  let bc := k-A.length
  have hcnt := row_pair_counts A.length B.length C.length k hs ha hb hc
  have eqA : ab+ac=A.length := hcnt.1
  have eqB : ab+bc=B.length := hcnt.2.1
  have eqC : ac+bc=C.length := hcnt.2.2
  let A0:=A.take ab; let A1:=A.drop ab
  let B0:=B.take ab; let B1:=B.drop ab
  let C0:=C.take ac; let C1:=C.drop ac
  have A0len : A0.length=ab := by simp [A0,List.length_take]; omega
  have A1len : A1.length=ac := by simp [A1,List.length_drop]; omega
  have B0len : B0.length=ab := by simp [B0,List.length_take]; omega
  have B1len : B1.length=bc := by simp [B1,List.length_drop]; omega
  have C0len : C0.length=ac := by simp [C0,List.length_take]; omega
  have C1len : C1.length=bc := by simp [C1,List.length_drop]; omega
  let P0:=A0.zip B0; let P1:=A1.zip C0; let P2:=B1.zip C1
  let P := P0++P1++P2
  have p0 := zip_ends_perm A0 B0 (A0len.trans B0len.symm)
  have p1 := zip_ends_perm A1 C0 (A1len.trans C0len.symm)
  have p2 := zip_ends_perm B1 C1 (B1len.trans C1len.symm)
  have pp : (ends P).Perm ((A0++B0)++(A1++C0)++(B1++C1)) := by
    simpa [P,P0,P1,P2,ends,List.flatMap_append] using (p0.append p1).append p2
  have swap1 : (A0++(B0++(A1++(C0++(B1++C1))))).Perm
      (A0++(A1++(B0++(C0++(B1++C1))))) :=
    (List.perm_append_comm_assoc B0 A1 (C0++(B1++C1))).append_left A0
  have swap2 : (A0++(A1++(B0++(C0++(B1++C1))))).Perm
      (A0++(A1++(B0++(B1++(C0++C1))))) :=
    (((List.perm_append_comm_assoc C0 B1 C1).append_left B0).append_left A1).append_left A0
  have pp2 : ((A0++B0)++(A1++C0)++(B1++C1)).Perm ((A0++A1)++(B0++B1)++(C0++C1)) := by
    simpa only [List.append_assoc] using swap1.trans swap2
  have pp3 : (ends P).Perm (A++B++C) := by
    simpa [A0,A1,B0,B1,C0,C1,List.take_append_drop] using pp.trans pp2
  refine ⟨P,pp3,?_,?_⟩
  · have hl := pp3.length_eq
    rw [ends_length] at hl
    simp only [List.length_append] at hl
    omega
  · intro p hp
    simp only [P,List.mem_append] at hp
    rcases hp with (hp|hp)|hp
    · have h := List.of_mem_zip (l₁:=A0) (l₂:=B0) hp
      have h0 := ta p.1 ((List.take_sublist ab A).subset h.1)
      have h1 := tb p.2 ((List.take_sublist ab B).subset h.2)
      rw [h0,h1]; decide
    · have h := List.of_mem_zip (l₁:=A1) (l₂:=C0) hp
      have h0 := ta p.1 ((List.drop_sublist ab A).subset h.1)
      have h1 := tc p.2 ((List.take_sublist ac C).subset h.2)
      rw [h0,h1]; decide
    · have h := List.of_mem_zip (l₁:=B1) (l₂:=C1) hp
      have h0 := tb p.1 ((List.drop_sublist ab B).subset h.1)
      have h1 := tc p.2 ((List.drop_sublist ac C).subset h.2)
      rw [h0,h1]; decide

/-- General row-once upper bound: disjoint endpoint rows in a list of m rows. -/
theorem row_once_upper {R C : Type} (E : List (Edge R C)) (L : List R)
    (h : RowOnce E) (cover : ∀ r∈(ends E).map Prod.fst, r∈L) : E.length≤L.length/2 := by
  have hle := h.length_le_of_subset cover
  rw [List.length_map,ends_length] at hle
  omega

/-- Main abstract existence theorem: if the three row classes are balanced
and every row has a hole in both assigned blocks, the literal strict
augmentation uses exactly the entire prescribed row list, once each. -/
theorem complete_three_block {R C : Type} (base : R → C → Prop)
    (g : C → Fin 3) (miss : R → Fin 3) (pick : R → Fin 3 → C)
    (A B D : List R) (k : Nat)
    (hs : A.length+B.length+D.length=2*k)
    (ha:A.length≤k) (hb:B.length≤k) (hd:D.length≤k)
    (ta:∀ r∈A, miss r=0) (tb:∀ r∈B, miss r=1) (td:∀ r∈D, miss r=2)
    (nd : (A++B++D).Nodup)
    (conf : ∀ r c, base r c → g c ≠ miss r)
    (holes : ∀ r b, b ≠ miss r → g (pick r b)=b ∧ ¬ base r (pick r b)) :
    ∃ E : List (Edge R C), E.length=k ∧ ((ends E).map Prod.fst).Perm (A++B++D) ∧
      Admissible base E ∧ RowOnce E ∧ Nondegenerate E := by
  obtain ⟨P,hP,hLen,hDiff⟩ := tripartite_match miss A B D k hs ha hb hd ta tb td
  have hN := hP.symm.nodup nd
  have hH : ∀ p∈P,
      (g (pick p.1 (miss p.2))=miss p.2 ∧ ¬ base p.1 (pick p.1 (miss p.2))) ∧
      (g (pick p.2 (miss p.1))=miss p.1 ∧ ¬ base p.2 (pick p.2 (miss p.1))) := by
    intro p hp
    exact ⟨holes p.1 (miss p.2) (Ne.symm (hDiff p hp)),holes p.2 (miss p.1) (hDiff p hp)⟩
  refine ⟨lift miss pick P, ?_, ?_, lift_admissible base g miss pick P conf hN hDiff hH⟩
  · simpa [lift] using hLen
  · simpa only [lift_rows] using hP

-- Twice a row-class size: 2ab+a(a-1). The other classes are cyclic.
def count2 (a b : Int) : Int := 2*a*b + a*(a-1)

theorem count2_max (a b c : Int) (hc : 1≤c) (hcb : c≤b) (hba : b≤a) :
    count2 b c ≤ count2 a b ∧ count2 c a ≤ count2 a b := by
  have h0 : 0≤a := by omega
  have h1 : 0≤b := by omega
  have h2 : 0≤c := by omega
  have h3 : 0≤a-1 := by omega
  have h4 : 0≤b-1 := by omega
  have h5 : 0≤c-1 := by omega
  have hbc : b*c ≤ b*a := Int.mul_le_mul_of_nonneg_left (by omega) h1
  have hac : a*c ≤ a*b := Int.mul_le_mul_of_nonneg_left hcb h0
  have hbb : b*(b-1)≤a*(b-1) := Int.mul_le_mul_of_nonneg_right hba h4
  have hba' : a*(b-1)≤a*(a-1) := Int.mul_le_mul_of_nonneg_left (by omega) h0
  have hcc : c*(c-1)≤a*(c-1) := Int.mul_le_mul_of_nonneg_right (by omega) h5
  have hca' : a*(c-1)≤a*(a-1) := Int.mul_le_mul_of_nonneg_left (by omega) h0
  unfold count2
  simp only [Int.mul_assoc,Int.mul_comm b a,Int.mul_comm c a] at hbc hac ⊢
  constructor <;> omega

theorem balance0 (d : Int) (h : 1≤d) :
    2*count2 d d ≤ (3*d)*(3*d-1) := by
  have hp := Int.mul_le_mul_of_nonneg_left h (show 0≤d by omega)
  have hd3 : d*(3*d)=3*(d*d) := by rw [← Int.mul_assoc,Int.mul_comm d 3,Int.mul_assoc]
  unfold count2
  simp only [Int.mul_sub,Int.mul_add,Int.mul_assoc,hd3] at *
  omega

theorem balance1 (d : Int) (h : 1≤d) :
    2*count2 (d+1) d ≤ (3*d+1)*(3*d) := by
  have hp := Int.mul_le_mul_of_nonneg_left h (show 0≤d by omega)
  have hd3 : d*(3*d)=3*(d*d) := by rw [← Int.mul_assoc,Int.mul_comm d 3,Int.mul_assoc]
  unfold count2
  simp only [Int.mul_sub,Int.mul_add,Int.add_mul,Int.mul_assoc,hd3] at *
  omega

theorem balance2 (d : Int) (h : 1≤d) :
    2*count2 (d+1) (d+1) ≤ (3*d+2)*(3*d+1) := by
  have hp := Int.mul_le_mul_of_nonneg_left h (show 0≤d by omega)
  have hd3 : d*(3*d)=3*(d*d) := by rw [← Int.mul_assoc,Int.mul_comm d 3,Int.mul_assoc]
  unfold count2
  simp only [Int.mul_sub,Int.mul_add,Int.add_mul,Int.mul_assoc,hd3] at *
  omega

-- Literal finite witnesses on a lexicographic K_n incidence list.
def rowMasks (n : Nat) : List Nat := (List.range n).flatMap (fun i => ((List.range n).filter (i < ·)).map (fun j => (1 <<< i) ||| (1 <<< j)))

def base (m n : Nat) (r : Fin m) (c : Fin n) : Prop := (rowMasks n)[r.val]!.testBit c.val = true
instance (m n : Nat) (r : Fin m) (c : Fin n) : Decidable (base m n r c) := by unfold base; infer_instance
instance {m n : Nat} (E : List (Edge (Fin m) (Fin n))) (r : Fin m) (c : Fin n) : Decidable (occupied (base m n) E r c) := by unfold occupied; infer_instance
instance {m n : Nat} (O : Fin m → Fin n → Prop) [∀ r c, Decidable (O r c)] (e : Edge (Fin m) (Fin n)) : Decidable (Legal O e) := by unfold Legal; infer_instance
instance {m n : Nat} (E : List (Edge (Fin m) (Fin n))) : Decidable (Admissible (base m n) E) := by unfold Admissible; infer_instance
instance {m n : Nat} (E : List (Edge (Fin m) (Fin n))) : Decidable (RowOnce E) := by unfold RowOnce; infer_instance
instance {m n : Nat} (E : List (Edge (Fin m) (Fin n))) : Decidable (Nondegenerate E) := by unfold Nondegenerate; infer_instance

def w5 : List (Edge (Fin 10) (Fin 5)) := [((0,2),(1,3)), ((2,1),(3,3)), ((4,0),(5,4)), ((6,2),(8,0)), ((7,1),(9,2))]

theorem witness5 : w5.length=5 ∧ Admissible (base 10 5) w5 ∧ RowOnce w5 ∧ Nondegenerate w5 := by decide

def w6 : List (Edge (Fin 15) (Fin 6)) := [((2,1),(9,4)),((5,0),(10,5)),((0,2),(3,5)),((6,2),(4,4)),((11,3),(14,0)),((12,2),(7,0)),((13,2),(8,0))]

theorem witness6 : w6.length=7 ∧ Admissible (base 15 6) w6 ∧ RowOnce w6 ∧ Nondegenerate w6 := by decide

def w7 : List (Edge (Fin 21) (Fin 7)) := [((0,2),(15,5)),((1,1),(16,6)),((3,1),(17,5)),((6,3),(4,6)),((7,4),(5,5)),((8,3),(9,6)),((11,4),(10,5)),((12,3),(13,6)),((18,3),(20,0)),((19,3),(14,0))]

theorem witness7 : w7.length=10 ∧ Admissible (base 21 7) w7 ∧ RowOnce w7 ∧ Nondegenerate w7 := by decide

def w8 : List (Edge (Fin 28) (Fin 8)) := [((0,2),(18,6)),((1,1),(19,6)),((2,1),(20,7)),((3,1),(21,6)),((4,1),(22,6)),((7,0),(23,7)),((8,0),(24,6)),((9,3),(5,7)),((10,3),(6,6)),((13,4),(11,7)),((14,3),(12,6)),((15,3),(16,7)),((25,3),(27,0)),((26,3),(17,0))]

theorem witness8 : w8.length=14 ∧ Admissible (base 28 8) w8 ∧ RowOnce w8 ∧ Nondegenerate w8 := by decide

def patch8 : List (Edge (Fin 28) (Fin 8)) := [((0,2),(1,3)),((8,0),(13,1)),((22,6),(23,7)),((26,4),(27,5)),((4,6),(11,3)),((11,7),(17,0)),((17,4),(18,1)),((18,5),(4,2)),((9,2),(15,7)),((15,3),(20,4)),((20,0),(6,5)),((6,1),(9,6)),((3,3),(10,7)),((12,4),(19,2)),((5,5),(12,0)),((3,6),(10,2)),((5,3),(14,7)),((9,0),(21,6)),((16,5),(21,1)),((5,4),(14,1)),((6,2),(16,4)),((12,2),(19,6))]

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem patch8_legal : patch8.length=22 ∧ Admissible (base 28 8) patch8 ∧ Nondegenerate patch8 := by decide

#print axioms complete_three_block
#print axioms count2_max
#print axioms balance0
#print axioms balance1
#print axioms balance2
#print axioms witness6
#print axioms witness7
#print axioms witness8
#print axioms patch8_legal
#print axioms three_block_legal
#print axioms lift_admissible
#print axioms tripartite_match
#print axioms row_once_upper
#print axioms witness5
end RowOnce22
