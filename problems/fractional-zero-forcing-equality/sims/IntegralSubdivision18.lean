import Std
namespace IntegralSubdivision18

-- A positive label visits an interval of cycle blocks.  Count its block
-- incidences and adjacent-block incidences exactly.
def hits : List Bool → Nat
  | [] => 0
  | b::bs => (if b then 1 else 0) + hits bs

def adjacent : List Bool → Nat
  | [] => 0
  | [_] => 0
  | a::b::bs => (if a && b then 1 else 0) + adjacent (b::bs)

theorem hits_append (xs ys : List Bool) : hits (xs++ys) = hits xs+hits ys := by
  induction xs with
  | nil => simp [hits]
  | cons a xs ih => simp [hits, ih, Nat.add_assoc]

theorem hits_false (n : Nat) : hits (List.replicate n false) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, hits, ih]

theorem hits_true (n : Nat) : hits (List.replicate n true) = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, hits, ih, Nat.add_comm]

theorem adjacent_false_prefix (n : Nat) (xs : List Bool) :
    adjacent (List.replicate n false ++ xs) = adjacent xs := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [List.replicate_succ, List.cons_append]
    cases h : List.replicate n false ++ xs with
    | nil => simp [adjacent, h] at ih ⊢; exact ih
    | cons a bs => simp [adjacent, h] at ih ⊢; exact ih

theorem adjacent_false (n : Nat) : adjacent (List.replicate n false) = 0 := by
  simpa [adjacent] using adjacent_false_prefix n []

theorem adjacent_true_run (t b : Nat) :
    adjacent (List.replicate t true ++ List.replicate b false) = t-1 := by
  induction t with
  | zero => simp [adjacent_false]
  | succ t ih =>
    cases t with
    | zero =>
      cases b with
      | zero => rfl
      | succ b =>
        have h := adjacent_false (b+1)
        simpa [List.replicate_succ, adjacent] using h
    | succ t =>
      simp only [List.replicate_succ, List.cons_append, adjacent, Bool.and_self, ite_true]
      simp only [List.replicate_succ, List.cons_append] at ih
      omega

theorem interval_counts (a t b : Nat) (ht : 1 ≤ t) :
    hits (List.replicate a false ++ List.replicate t true ++ List.replicate b false)
    = adjacent (List.replicate a false ++ List.replicate t true ++ List.replicate b false)+1 := by
  rw [List.append_assoc, hits_append, hits_false, hits_append, hits_true, hits_false,
      adjacent_false_prefix, adjacent_true_run]
  omega

-- Summing the pointwise interval identity with arbitrary scaled weights.
theorem weighted_interval_identity (xs : List (Nat × Nat × Nat))
    (H : ∀ x ∈ xs, x.2.1 = x.2.2+1) :
    (xs.map (fun x => x.1*x.2.1)).sum =
      (xs.map (fun x => x.1*x.2.2)).sum + (xs.map Prod.fst).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := H x (by simp)
    have ht : ∀ y ∈ xs, y.2.1 = y.2.2+1 := by
      intro y hy
      exact H y (by simp [hy])
    have hh := ih ht
    simp only [List.map_cons, List.sum_cons]
    rw [hx, Nat.mul_add, Nat.mul_one, hh]
    omega

-- Equality W=(s+1) units implies total adjacent intersection (s-1)
-- units, with the obvious nonempty-chain assumption.
theorem chain_overlap_total (u s total overlap : Nat) (hs : 1 ≤ s)
    (hw : total = u*(s+1)) (h : total+overlap = u*(s+s)) :
    overlap = u*(s-1) := by
  have he : s = (s-1)+1 := by omega
  rw [hw, Nat.mul_add, Nat.mul_one, Nat.mul_add] at h
  have he' : u*s = u*(s-1)+u := by
    calc
      u*s = u*((s-1)+1) := congrArg (u*·) he
      _ = u*(s-1)+u := by simp [Nat.mul_add]
  omega

theorem tight_intersection (unit overlap leftOnly rightOnly : Nat)
    (hi : overlap = unit) (hl : overlap+leftOnly = unit)
    (hr : overlap+rightOnly = unit) : leftOnly = 0 ∧ rightOnly = 0 := by omega

-- The two terminal leaf classes agree and are each unit mass, so a
-- different unit-mass port class cannot also be contained in the same
-- unit-mass adjacent-cycle intersection.
theorem common_class_unique (unit intersection shared other : Nat)
    (hi : intersection = unit) (hs : shared = unit)
    (hc : shared+other ≤ intersection) : other = 0 := by omega

theorem glued_colors (s colors merges : Nat) (hs : 1 ≤ s)
    (hm : merges = s-1) (hc : colors+merges = 2*s) : colors = s+1 := by omega

theorem final_color_count (mainRank offRank total colors : Nat)
    (hr : total = mainRank+offRank)
    (hc : colors = mainRank+1+offRank) : colors = total+1 := by omega

end IntegralSubdivision18
#print axioms IntegralSubdivision18.hits_append
#print axioms IntegralSubdivision18.hits_false
#print axioms IntegralSubdivision18.hits_true
#print axioms IntegralSubdivision18.adjacent_false_prefix
#print axioms IntegralSubdivision18.adjacent_false
#print axioms IntegralSubdivision18.adjacent_true_run
#print axioms IntegralSubdivision18.interval_counts
#print axioms IntegralSubdivision18.weighted_interval_identity
#print axioms IntegralSubdivision18.chain_overlap_total
#print axioms IntegralSubdivision18.tight_intersection
#print axioms IntegralSubdivision18.common_class_unique
#print axioms IntegralSubdivision18.glued_colors
#print axioms IntegralSubdivision18.final_color_count
