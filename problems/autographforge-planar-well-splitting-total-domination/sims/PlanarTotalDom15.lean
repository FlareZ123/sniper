import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace PlanarTD15

abbrev Adj (n : Nat) := Fin n → Fin n → Bool

def edges10 : List (Fin 10 × Fin 10) :=
  [(0,1),(1,2),(2,3),(3,4),(4,5),(5,6),(6,7),(7,0),
   (0,2),(2,5),(2,7),(3,5),(5,7),
   (8,0),(8,1),(8,2),(8,3),(8,4),
   (9,4),(9,5),(9,6),(9,7),(9,0),(8,9)]

def fromEdges {n : Nat} (es : List (Fin n × Fin n)) : Adj n :=
  fun a b => es.contains (a,b) || es.contains (b,a)

def E10 := fromEdges edges10

def subsets {α : Type} : List α → List (List α)
  | [] => [[]]
  | x :: xs => subsets xs ++ (subsets xs).map (List.cons x)

theorem filter_mem_subsets {α : Type} (p : α → Bool) (xs : List α) :
    xs.filter p ∈ subsets xs := by
  induction xs with
  | nil => simp [subsets]
  | cons x xs ih =>
    cases h : p x with
    | false => simp [subsets, h, ih]
    | true => simp [subsets, h, ih]

theorem filter_lengths {α : Type} (p : α → Bool) (xs : List α) :
    (xs.filter p).length + (xs.filter (fun v => ! p v)).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases h : p x <;> simp [h] <;> omega

inductive Reach {n : Nat} (E : Adj n) (R : List (Fin n)) (x : Fin n) : Fin n → Prop
  | root : x ∈ R → Reach E R x x
  | step {u v} : Reach E R x u → v ∈ R → E u v = true → Reach E R x v

def IsSplit {n : Nat} (E : Adj n) (R : List (Fin n)) : Prop :=
  ∀ x ∈ R, ∀ L : List (Fin n), L.Nodup →
    (∀ v ∈ L, Reach E R x v) → L.length ≤ (R.length+1)/2

def near {n : Nat} (E : Adj n) (R : List (Fin n)) (x : Fin n) : List (Fin n) :=
  R.filter (fun v => v == x || E x v ||
    R.any (fun w => E x w && E w v))

theorem near_reach {n : Nat} (E : Adj n) (R : List (Fin n))
    (x : Fin n) (hx : x ∈ R) {v : Fin n} (hv : v ∈ near E R x) :
    Reach E R x v := by
  obtain ⟨hR,hb⟩ := List.mem_filter.mp hv
  simp only [Bool.or_eq_true, beq_iff_eq] at hb
  rcases hb with (h | h) | h
  · subst v
    exact .root hx
  · exact .step (.root hx) hR h
  · obtain ⟨w, hw, hwv⟩ := List.any_eq_true.mp h
    have hh : E x w = true ∧ E w v = true := by simpa using hwv
    exact .step (.step (.root hx) hw hh.1) hR hh.2

def violates {n : Nat} (E : Adj n) (R : List (Fin n)) : Bool :=
  R.any (fun x => (R.length+1)/2 < (near E R x).length)

theorem violates_unsplit {n : Nat} (E : Adj n) (R : List (Fin n))
    (hN : R.Nodup) (hV : violates E R = true) : ¬ IsSplit E R := by
  intro hs
  obtain ⟨x,hx,hb⟩ := List.any_eq_true.mp hV
  have hn : (near E R x).Nodup := List.Nodup.sublist List.filter_sublist hN
  have h := hs x hx (near E R x) hn (fun v hv => near_reach E R x hx hv)
  simp only [decide_eq_true_eq] at hb
  omega

theorem finite_lower :
    ((subsets (List.finRange 10)).all
      (fun R => R.length < 6 || violates E10 R)) = true := by decide

theorem no_cut_le_four (S : Fin 10 → Bool)
    (hS : ((List.finRange 10).filter S).length ≤ 4) :
    ¬ IsSplit E10 ((List.finRange 10).filter (fun v => ! S v)) := by
  let R := (List.finRange 10).filter (fun v => ! S v)
  have hlen := filter_lengths S (List.finRange 10)
  rw [List.length_finRange] at hlen
  have hR : 6 ≤ R.length := by
    dsimp [R]
    omega
  have h := List.all_eq_true.mp finite_lower R (filter_mem_subsets _ _)
  have hv : violates E10 R = true := by
    simp only [Bool.or_eq_true,decide_eq_true_eq] at h
    exact h.resolve_left (by omega)
  exact violates_unsplit E10 R (List.Nodup.sublist List.filter_sublist (List.nodup_finRange _)) hv

-- A generic upper certificate: a partition into small lists, with every
-- surviving edge keeping the part index invariant.
def separated {n : Nat} (E : Adj n) (R : List (Fin n))
    (part : Fin n → Nat) : Bool :=
  R.all (fun a => R.all (fun b => ! E a b || part a == part b))

def partSmall {n : Nat} (R : List (Fin n)) (part : Fin n → Nat) : Bool :=
  R.all (fun x => (R.filter (fun y => part y == part x)).length ≤ (R.length+1)/2)

theorem reach_part {n : Nat} (E : Adj n) (R : List (Fin n))
    (part : Fin n → Nat) (hs : separated E R part = true)
    {x v : Fin n} (_hx : x ∈ R) (h : Reach E R x v) :
    v ∈ R ∧ part v = part x := by
  induction h with
  | root hr => exact ⟨hr,rfl⟩
  | @step u v hu hv he ih =>
    have hsep := List.all_eq_true.mp (List.all_eq_true.mp hs u ih.1) v hv
    simp [he] at hsep
    exact ⟨hv, hsep.symm.trans ih.2⟩

theorem partition_split {n : Nat} (E : Adj n) (R : List (Fin n))
    (part : Fin n → Nat) (hsep : separated E R part = true)
    (hsmall : partSmall R part = true) : IsSplit E R := by
  intro x hx L hn hL
  have hsub : L ⊆ R.filter (fun y => part y == part x) := by
    intro v hv
    obtain ⟨hR,hp⟩ := reach_part E R part hsep hx (hL v hv)
    exact List.mem_filter.mpr ⟨hR, by simp [hp]⟩
  have hlen := hn.length_le_of_subset hsub
  have hs := List.all_eq_true.mp hsmall x hx
  simp only [decide_eq_true_eq] at hs
  omega

def remaining10 : List (Fin 10) := [3,4,6,7,8]
def part10 (x : Fin 10) : Nat := if x = 6 ∨ x = 7 then 0 else 1

theorem five_separator : IsSplit E10 remaining10 :=
  partition_split E10 remaining10 part10 (by decide) (by decide)

theorem five_exact : remaining10 = (List.finRange 10).filter
    (fun x => ! ([0,1,2,5,9] : List (Fin 10)).contains x) := by decide

def pairDom {n : Nat} (E : Adj n) (D : List (Fin n)) : Bool :=
  (List.finRange n).all (fun v => D.any (fun u => E v u))

theorem total_pair : pairDom E10 [8,9] = true := by decide

theorem loopless : (List.finRange 10).all (fun v => ! E10 v v) = true := by decide

theorem no_single_total_dom (x : Fin 10) : pairDom E10 [x] = false := by
  cases h : pairDom E10 [x] with
  | false => rfl
  | true =>
    have h1 := List.all_eq_true.mp h x (List.mem_finRange x)
    have h2 := List.all_eq_true.mp loopless x (List.mem_finRange x)
    simp at h1
    simp [h1] at h2

#print axioms no_cut_le_four
#print axioms five_separator
#print axioms five_exact
#print axioms total_pair
#print axioms no_single_total_dom


-- New finite companions.  The 3-sun has centers 0,2,4 and boundary cycle
-- 0,1,2,3,4,5.  Two adjacent dominating hubs 6,7 lie in the exterior disk.
def sun6 : List (Fin 6 × Fin 6) :=
  [(0,1),(1,2),(2,3),(3,4),(4,5),(5,0),(0,2),(2,4),(4,0)]

def sun8 : List (Fin 8 × Fin 8) :=
  [(0,1),(1,2),(2,3),(3,4),(4,5),(5,0),(0,2),(2,4),(4,0),(6,7)]

def fanAttach (a b : Fin 6) (u v : Fin 8) : Bool :=
  if u.val = 6 then decide (a.val ≤ v.val ∧ v.val ≤ b.val)
  else if u.val = 7 then decide (v.val < 6 ∧ (v.val ≤ a.val ∨ b.val ≤ v.val))
  else false

def fan8 (a b : Fin 6) : Adj 8 :=
  fun u v => fromEdges sun8 u v || fanAttach a b u v || fanAttach a b v u

def minusSun (e : Fin 6 × Fin 6) : Adj 6 :=
  fromEdges (sun6.filter (fun f => f != e))

def partOf {n : Nat} (A : List (Fin n)) (x : Fin n) : Nat :=
  if A.contains x then 0 else 1

def cert {n : Nat} (E : Adj n) : Bool :=
  (subsets (List.finRange n)).any (fun R =>
    R.length == 4 && decide R.Nodup &&
    (subsets R).any (fun A =>
      separated E R (partOf A) && partSmall R (partOf A)))

theorem cert_sound {n : Nat} (E : Adj n) (h : cert E = true) :
    ∃ R : List (Fin n), R.length = 4 ∧ R.Nodup ∧ IsSplit E R := by
  obtain ⟨R,_,hR⟩ := List.any_eq_true.mp h
  simp only [Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at hR
  obtain ⟨⟨hl,hn⟩,hc⟩ := hR
  obtain ⟨A,_,ha⟩ := List.any_eq_true.mp hc
  have hh : separated E R (partOf A) = true ∧ partSmall R (partOf A) = true := by
    simpa using ha
  exact ⟨R,hl,hn,partition_split E R (partOf A) hh.1 hh.2⟩

theorem finite_fans :
    ((List.finRange 6).all (fun a =>
      (List.finRange 6).all (fun b =>
        !(decide (a.val < b.val)) || cert (fan8 a b)))) = true := by decide

theorem fan_four_survive (a b : Fin 6) (hab : a.val < b.val) :
    ∃ R : List (Fin 8), R.length = 4 ∧ R.Nodup ∧ IsSplit (fan8 a b) R := by
  have h := List.all_eq_true.mp (List.all_eq_true.mp finite_fans a (List.mem_finRange a)) b (List.mem_finRange b)
  simp [hab] at h
  exact cert_sound _ h

theorem finite_minus : sun6.all (fun e => cert (minusSun e)) = true := by decide

theorem minus_four_survive (e : Fin 6 × Fin 6) (he : e ∈ sun6) :
    ∃ R : List (Fin 6), R.length = 4 ∧ R.Nodup ∧ IsSplit (minusSun e) R :=
  cert_sound _ (List.all_eq_true.mp finite_minus e he)

theorem split_mono {n : Nat} (E F : Adj n) (R : List (Fin n))
    (hEF : ∀ u v, E u v = true → F u v = true)
    (hF : IsSplit F R) : IsSplit E R := by
  have lift (x v : Fin n) (h : Reach E R x v) : Reach F R x v := by
    induction h with
    | root hx => exact .root hx
    | step hu hv he ih => exact .step ih hv (hEF _ _ he)
  intro x hx L hn hL
  exact hF x hx L hn (fun v hv => lift x v (hL v hv))

#print axioms fan_four_survive
#print axioms minus_four_survive
#print axioms split_mono

end PlanarTD15
