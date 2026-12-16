import Std

/-! Independent literal finite-graph review of Bhardwaj et al., Remark 4.4.
No assumed independence polynomial; deletion recursion enumerates every independent subset,
with an all-graphs proof of completeness, soundness and no duplication. -/
namespace CubicEnumeration61

set_option maxHeartbeats 10000000
set_option maxRecDepth 100000

abbrev Adj := Nat → Nat → Bool

def independent (a : Adj) (vs s : List Nat) : Prop :=
  s.Sublist vs ∧ s.Pairwise (fun u v => a u v = false)

def enum (a : Adj) : List Nat → List (List Nat)
  | [] => [[]]
  | v :: vs =>
    let t := enum a vs
    t ++ (t.filter (fun s => s.all (fun u => !(a v u)))).map (fun s => v :: s)

theorem mem_enum (a : Adj) (vs s : List Nat) : s ∈ enum a vs ↔ independent a vs s := by
  induction vs generalizing s with
  | nil => simp [enum,independent,List.sublist_nil]; intro h; subst s; simp
  | cons v vs ih =>
    simp only [enum,List.mem_append,List.mem_map,List.mem_filter,List.all_eq_true,
      Bool.not_eq_true',independent,List.sublist_cons_iff]
    constructor
    · intro h
      rcases h with h | ⟨t,⟨ht,ha⟩,rfl⟩
      · exact ⟨Or.inl ((ih s).mp h).1, ((ih s).mp h).2⟩
      · have ht' := (ih t).mp ht
        exact ⟨Or.inr ⟨t,rfl,ht'.1⟩, List.pairwise_cons.mpr ⟨ha,ht'.2⟩⟩
    · rintro ⟨hsub,hp⟩
      rcases hsub with hsub | ⟨t,rfl,ht⟩
      · exact Or.inl ((ih s).mpr ⟨hsub,hp⟩)
      · have hp' := List.pairwise_cons.mp hp
        exact Or.inr ⟨t,⟨(ih t).mpr ⟨ht,hp'.2⟩,hp'.1⟩,rfl⟩

theorem enum_nodup (a : Adj) (vs : List Nat) (hv : vs.Nodup) : (enum a vs).Nodup := by
  induction vs with
  | nil => simp [enum]
  | cons v vs ih =>
    have hv' := List.nodup_cons.mp hv
    have ht := ih hv'.2
    rw [enum,List.nodup_append]
    refine ⟨ht, ?_, ?_⟩
    · rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
      have hf : ((enum a vs).filter (fun s => s.all (fun u => !(a v u)))).Nodup :=
        List.Sublist.nodup List.filter_sublist ht
      exact (List.nodup_iff_pairwise_ne.mp hf).imp (by simp)
    · intro s hs t hmem hst
      obtain ⟨l,hl,rfl⟩ := List.mem_map.mp hmem
      exact hv'.1 (((mem_enum a vs s).mp hs).1.subset (by simp [hst]))

-- A subset of a fixed duplicate-free vertex list is represented by its filter.
theorem sublist_filter_own (vs s : List Nat) (hv : vs.Nodup) (hs : s.Sublist vs) :
    vs.filter (fun u => decide (u ∈ s)) = s := by
  induction vs generalizing s with
  | nil => have h := List.sublist_nil.mp hs; subst s; rfl
  | cons v vs ih =>
    have hn := List.nodup_cons.mp hv
    rcases List.sublist_cons_iff.mp hs with h | ⟨r,rfl,hr⟩
    · have hnot : v ∉ s := fun hmem => hn.1 (h.subset hmem)
      simp only [List.filter_cons,decide_eq_true_eq,hnot,ite_false]
      exact ih s hn.2 h
    · simp only [List.filter_cons,List.mem_cons, true_or,decide_true,ite_true]
      congr 1
      calc
        _ = vs.filter (fun u => decide (u ∈ r)) := by
          apply List.filter_congr
          intro u hu
          have hne : ¬u = v := fun h => hn.1 (h ▸ hu)
          simp [hne]
        _ = r := ih r hn.2 hr

-- The three conditions pin a simple finite graph and actual subsets of its vertices.
def simple (a : Adj) : Prop := (∀ u, a u u = false) ∧ (∀ u v, a u v = a v u)

def graphSets (a : Adj) (n : Nat) : List (List Nat) := enum a (List.range n)

def coefficient (a : Adj) (n k : Nat) : Nat :=
  ((graphSets a n).filter (fun s => s.length == k)).length

def coeffs (a : Adj) (n d : Nat) : List Nat :=
  (List.range (d+1)).map (coefficient a n)

theorem graphSets_exact (a : Adj) (n : Nat) :
    (graphSets a n).Nodup ∧ ∀ s, s ∈ graphSets a n ↔ independent a (List.range n) s :=
  ⟨enum_nodup a _ List.nodup_range, mem_enum a _⟩

-- No graph formula is presupposed. Vertices 0,...,r*4-1 form four disjoint
-- r-cliques; remaining vertices are the universal clique.
def equalAdj (r : Nat) (u v : Nat) : Bool :=
  (u != v) && ((u >= 4*r) || (v >= 4*r) || (u/r == v/r))

theorem equalAdj_simple (r : Nat) : simple (equalAdj r) := by
  constructor
  · intro u; simp [equalAdj]
  · intro u v
    unfold equalAdj
    have hb : (u/r == v/r) = (v/r == u/r) := by
      apply Bool.eq_iff_iff.mpr
      simp only [beq_iff_eq]
      exact eq_comm
    rw [bne_comm (a:=u) (b:=v), Bool.or_comm (decide (u >= 4*r)) (decide (v >= 4*r)), hb]

-- A second literal graph uses unequal clique sizes (3,4,5,5) and 96 universal vertices.
def unequalGroup (u : Nat) : Nat :=
  if u < 3 then 0 else if u < 7 then 1 else if u < 12 then 2 else if u < 17 then 3 else 4

def unequalAdj (u v : Nat) : Bool :=
  (u != v) && ((u >= 17) || (v >= 17) || (unequalGroup u == unequalGroup v))

theorem unequalAdj_simple : simple unequalAdj := by
  constructor
  · intro u; simp [unequalAdj]
  · intro u v
    unfold unequalAdj
    have hb : (unequalGroup u == unequalGroup v) = (unequalGroup v == unequalGroup u) := by
      apply Bool.eq_iff_iff.mpr
      simp only [beq_iff_eq]
      exact eq_comm
    rw [bne_comm (a:=u) (b:=v), Bool.or_comm (decide (u >= 17)) (decide (v >= 17)), hb]

def maxSize (a : Adj) (n : Nat) : Nat :=
  ((graphSets a n).map List.length).foldl max 0

def allSizeBound (a : Adj) (n d : Nat) : Bool :=
  (graphSets a n).all (fun s => decide (s.length ≤ d))

theorem zero_above_bound {a : Adj} {n d : Nat} (h : allSizeBound a n d = true) :
    ∀ k > d, coefficient a n k = 0 := by
  intro k hk
  unfold coefficient
  rw [List.length_eq_zero_iff]
  apply List.filter_eq_nil_iff.mpr
  intro s hs he
  have hle := List.all_eq_true.mp h s hs
  simp only [decide_eq_true_eq] at hle
  simp only [beq_iff_eq] at he
  omega

theorem witness97_coeffs : coeffs (equalAdj 4) 97 4 = [1,97,96,256,256] := by decide

theorem witness97_bound : allSizeBound (equalAdj 4) 97 4 = true := by decide

theorem witness113_coeffs : coeffs unequalAdj 113 4 = [1,113,107,295,300] := by decide

theorem witness113_bound : allSizeBound unequalAdj 113 4 = true := by decide

-- A coefficientwise polynomial model, not an assumed list of coefficients.
def exactDegree (adj : Adj) (n d : Nat) : Prop :=
  0 < coefficient adj n d ∧ ∀ k > d, coefficient adj n k = 0

def cubic (a b c : Int) (k : Nat) : Int :=
  match k with
  | 0 => 1
  | 1 => a
  | 2 => b
  | 3 => c
  | _ => 0

def mulOnePlus (p : Nat → Int) (k : Nat) : Int :=
  p k + (match k with | 0 => 0 | j+1 => p j)

def powMulOnePlus : Nat → (Nat → Int) → (Nat → Int)
  | 0, p => p
  | m+1, p => mulOnePlus (powMulOnePlus m p)

-- Polynomial exact multiplicity M is expressed by coefficient equality with
-- (1+X)^M times the cubic and by its nonzero evaluation 1-a+b-c at -1.
-- The elementary polynomial factor theorem identifies this with mult_{-1}=M.
def remark44 : Prop :=
  ∀ (adj : Adj) (n alpha M : Nat) (a b c : Int),
    simple adj → exactDegree adj n alpha → alpha = M+3 →
    (∀ k, (coefficient adj n k : Int) = powMulOnePlus M (cubic a b c) k) →
    1-a+b-c ≠ 0 → 0 < b

def unimodal (adj : Adj) (n : Nat) : Prop :=
  ∃ peak : Nat, (∀ k < peak, coefficient adj n k ≤ coefficient adj n (k+1)) ∧
    (∀ k, peak ≤ k → coefficient adj n (k+1) ≤ coefficient adj n k)

theorem coeffs_lookup {adj : Adj} {n d k : Nat} (h : k ≤ d) :
    (coeffs adj n d)[k]? = some (coefficient adj n k) := by
  have hk : k < d+1 := by omega
  simp [coeffs,List.getElem?_map,List.getElem?_range hk]

theorem witness97_small (k : Nat) (hk : k ≤ 4) :
    coefficient (equalAdj 4) 97 k = ([1,97,96,256,256] : List Nat).getD k 0 := by
  have h := coeffs_lookup (adj:=equalAdj 4) (n:=97) hk
  rw [witness97_coeffs] at h
  simp [List.getD_eq_getElem?_getD,h]

theorem witness113_small (k : Nat) (hk : k ≤ 4) :
    coefficient unequalAdj 113 k = ([1,113,107,295,300] : List Nat).getD k 0 := by
  have h := coeffs_lookup (adj:=unequalAdj) (n:=113) hk
  rw [witness113_coeffs] at h
  simp [List.getD_eq_getElem?_getD,h]

theorem witness97_degree : exactDegree (equalAdj 4) 97 4 := by
  refine ⟨?_,zero_above_bound witness97_bound⟩
  rw [witness97_small 4 (by decide)]; decide

theorem witness113_degree : exactDegree unequalAdj 113 4 := by
  refine ⟨?_,zero_above_bound witness113_bound⟩
  rw [witness113_small 4 (by decide)]; decide

theorem witness97_factor : ∀ k, (coefficient (equalAdj 4) 97 k : Int) =
    powMulOnePlus 1 (cubic 96 0 256) k := by
  intro k
  by_cases hk : k ≤ 4
  · rw [witness97_small k hk]
    have h : k=0 ∨ k=1 ∨ k=2 ∨ k=3 ∨ k=4 := by omega
    rcases h with h|h|h|h|h <;> subst k <;> decide
  · rw [zero_above_bound witness97_bound k (by omega)]
    obtain ⟨m,rfl⟩ : ∃ m, k=m+5 := ⟨k-5,by omega⟩
    rfl

theorem witness113_factor : ∀ k, (coefficient unequalAdj 113 k : Int) =
    powMulOnePlus 1 (cubic 112 (-5) 300) k := by
  intro k
  by_cases hk : k ≤ 4
  · rw [witness113_small k hk]
    have h : k=0 ∨ k=1 ∨ k=2 ∨ k=3 ∨ k=4 := by omega
    rcases h with h|h|h|h|h <;> subst k <;> decide
  · rw [zero_above_bound witness113_bound k (by omega)]
    obtain ⟨m,rfl⟩ : ∃ m, k=m+5 := ⟨k-5,by omega⟩
    rfl

-- Source counterexample even to the weaker b >= 0 assertion.
theorem source_counterexample : ¬ remark44 := by
  intro h
  have hb := h unequalAdj 113 4 1 112 (-5) 300 unequalAdj_simple witness113_degree
    (by decide) witness113_factor (by decide)
  omega

theorem strict_negative_witness : ∃ (adj : Adj) (n : Nat) (a b c : Int),
    simple adj ∧ exactDegree adj n 4 ∧
    (∀ k, (coefficient adj n k : Int) = powMulOnePlus 1 (cubic a b c) k) ∧
    1-a+b-c ≠ 0 ∧ b < 0 :=
  ⟨unequalAdj,113,112,-5,300,unequalAdj_simple,witness113_degree,witness113_factor,by decide,by decide⟩

theorem nonunimodal_witness : ¬ unimodal (equalAdj 4) 97 := by
  rintro ⟨m,hi,hd⟩
  have h1 := witness97_small 1 (by decide)
  have h2 := witness97_small 2 (by decide)
  have h3 := witness97_small 3 (by decide)
  change coefficient (equalAdj 4) 97 1 = 97 at h1
  change coefficient (equalAdj 4) 97 2 = 96 at h2
  change coefficient (equalAdj 4) 97 3 = 256 at h3
  by_cases hm : 1 < m
  · have hh := hi 1 hm
    change coefficient (equalAdj 4) 97 1 ≤ coefficient (equalAdj 4) 97 2 at hh
    omega
  · have hh := hd 2 (by omega)
    change coefficient (equalAdj 4) 97 3 ≤ coefficient (equalAdj 4) 97 2 at hh
    omega

theorem source_nonunimodal_at_deficit_three :
    ∃ (adj : Adj) (n : Nat) (a b c : Int), simple adj ∧ exactDegree adj n 4 ∧
    (∀ k, (coefficient adj n k : Int) = powMulOnePlus 1 (cubic a b c) k) ∧
    1-a+b-c ≠ 0 ∧ ¬ unimodal adj n :=
  ⟨equalAdj 4,97,96,0,256,equalAdj_simple 4,witness97_degree,witness97_factor,by decide,nonunimodal_witness⟩

#print axioms mem_enum
#print axioms enum_nodup
#print axioms sublist_filter_own
#print axioms graphSets_exact
#print axioms equalAdj_simple
#print axioms unequalAdj_simple
#print axioms zero_above_bound
#print axioms witness97_coeffs
#print axioms witness97_bound
#print axioms witness113_coeffs
#print axioms witness113_bound
#print axioms coeffs_lookup
#print axioms witness97_small
#print axioms witness113_small
#print axioms witness97_degree
#print axioms witness113_degree
#print axioms witness97_factor
#print axioms witness113_factor
#print axioms source_counterexample
#print axioms strict_negative_witness
#print axioms nonunimodal_witness
#print axioms source_nonunimodal_at_deficit_three

end CubicEnumeration61
