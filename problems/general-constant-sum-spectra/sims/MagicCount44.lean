import Std

/-! Agent 44. Generic finite counting underlying constant-sum graph spectra.
The graph-specific spanning-tree elimination and profile identities are proved
in the accompanying manuscript, not assumed as axioms. The finite counting
and modulus cutoff below are kernel-checked for arbitrary finite lists. -/
namespace MagicCount44

set_option maxHeartbeats 800000

abbrev Test (A : Type) := A → Bool

def good {A : Type} (xs : List A) (ps : List (Test A)) : List A :=
  xs.filter (fun x => ps.all (fun p => !(p x)))

def signedSubsets {A : Type} : List (Test A) → List (Int × List (Test A))
  | [] => [(1,[])]
  | p :: ps => signedSubsets ps ++ (signedSubsets ps).map (fun (c,qs) => (-c,p::qs))

def intersection {A : Type} (xs : List A) (ps : List (Test A)) : List A :=
  xs.filter (fun x => ps.all (fun p => p x))

def formula {A : Type} (xs : List A) (ps : List (Test A)) : Int :=
  ((signedSubsets ps).map (fun (c,qs) => c*(intersection xs qs).length)).sum

theorem filter_partition {A : Type} (xs : List A) (p : Test A) :
    (xs.filter p).length + (xs.filter (fun x => !(p x))).length = xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih => cases h : p x <;> simp [h] <;> omega

theorem good_cons {A : Type} (xs : List A) (p : Test A) (ps : List (Test A)) :
    good xs (p::ps) = (good xs ps).filter (fun x => !(p x)) := by
  simp [good,List.filter_filter]

theorem good_filter {A : Type} (xs : List A) (p : Test A) (ps : List (Test A)) :
    good (xs.filter p) ps = (good xs ps).filter p := by
  simp [good,List.filter_filter, Bool.and_comm]

theorem intersection_cons {A : Type} (xs : List A) (p : Test A) (ps : List (Test A)) :
    intersection xs (p::ps) = intersection (xs.filter p) ps := by
  simp [intersection,List.filter_filter,Bool.and_comm]

theorem sum_neg_map {A : Type} (xs : List A) (f : A → Int) :
    (xs.map (fun x => -(f x))).sum = -(xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih]; omega

theorem formula_cons {A : Type} (xs : List A) (p : Test A) (ps : List (Test A)) :
    formula xs (p::ps) = formula xs ps - formula (xs.filter p) ps := by
  unfold formula
  rw [signedSubsets,List.map_append,List.sum_append,List.map_map]
  simp only [Function.comp_def,intersection_cons,Int.neg_mul]
  rw [sum_neg_map]; omega

-- Exact inclusion-exclusion, including arbitrary predicate overlaps.
theorem inclusion_exclusion {A : Type} (xs : List A) (ps : List (Test A)) :
    formula xs ps = (good xs ps).length := by
  induction ps generalizing xs with
  | nil => simp [formula,signedSubsets,intersection,good]
  | cons p ps ih =>
    rw [formula_cons,ih xs,ih (xs.filter p),good_cons,good_filter]
    have hp := filter_partition (good xs ps) p
    omega

def badCount {A : Type} (xs : List A) (ps : List (Test A)) : Nat :=
  (ps.map (fun p => (xs.filter p).length)).sum

theorem filter_comm {A : Type} (xs : List A) (p q : Test A) :
    (xs.filter p).filter q = (xs.filter q).filter p := by
  simp [List.filter_filter,Bool.and_comm]

theorem good_bad_bound {A : Type} (xs : List A) (ps : List (Test A)) :
    xs.length ≤ (good xs ps).length + badCount xs ps := by
  induction ps with
  | nil =>
    have he : xs.filter (fun _ => true) = xs := List.filter_eq_self.mpr (by simp)
    simp [good,badCount,he]
  | cons p ps ih =>
    rw [good_cons]
    have h := filter_partition (good xs ps) p
    have hb : ((good xs ps).filter p).length ≤ (xs.filter p).length := by
      unfold good; rw [filter_comm]; exact List.length_filter_le _ _
    simp [badCount] at ih ⊢; omega

def weightedPreds {A : Type} (ps : List (Test A × Nat)) : List (Test A) := ps.map Prod.fst

def weights {A : Type} (ps : List (Test A × Nat)) : Nat := (ps.map Prod.snd).sum

theorem sum_weighted_bound {A : Type} (xs : List A) (ps : List (Test A × Nat)) (k : Nat)
    (hp : ∀ pw ∈ ps, k*(xs.filter pw.1).length ≤ pw.2*xs.length) :
    k*badCount xs (weightedPreds ps) ≤ weights ps*xs.length := by
  induction ps with
  | nil => simp [badCount,weightedPreds,weights]
  | cons pw ps ih =>
    have h1 := hp pw (by simp)
    have h2 := ih (fun q hq => hp q (by simp [hq]))
    simp [badCount,weightedPreds,weights,Nat.mul_add,Nat.add_mul] at h2 ⊢
    omega

-- Weighted union-bound certificate. For the graph applications, xs is the
-- finite set of affine solutions and each predicate is a zero edge. The weight
-- is 1 on nonbridges and |A[2]| on bridges, with k=|A|.
theorem cutoff {A : Type} (xs : List A) (ps : List (Test A × Nat)) (k : Nat)
    (hx : 0<xs.length) (hk : weights ps<k)
    (hp : ∀ pw ∈ ps, k*(xs.filter pw.1).length ≤ pw.2*xs.length) :
    ∃ x ∈ xs, ∀ pw ∈ ps, pw.1 x=false := by
  have hw := sum_weighted_bound xs ps k hp
  have hlt : weights ps*xs.length < k*xs.length := Nat.mul_lt_mul_of_pos_right hk hx
  have hbad : badCount xs (weightedPreds ps) < xs.length := by
    apply Nat.lt_of_not_ge; intro hge
    have H := Nat.mul_le_mul_left k hge; omega
  have hg := good_bad_bound xs (weightedPreds ps)
  have hp' : 0<(good xs (weightedPreds ps)).length := by omega
  obtain ⟨x,hxg⟩ := List.length_pos_iff_exists_mem.mp hp'
  unfold good at hxg; obtain ⟨hxx,hall⟩ := List.mem_filter.mp hxg
  refine ⟨x,hxx,?_⟩
  intro pw hpw
  have hm : pw.1∈weightedPreds ps := by unfold weightedPreds; exact List.mem_map.mpr ⟨pw,hpw,rfl⟩
  have H := List.all_eq_true.mp hall _ hm
  cases hh : pw.1 x <;> simp [hh] at H ⊢

-- All cyclic residues for the final same-sign chord in spanning-tree elimination.
theorem double_mod_cases {k x r : Nat} (_hk : 0<k) (hx : x<k) (hr : r<k) :
    (2*x)%k=r ↔ 2*x=r ∨ 2*x=r+k := by
  by_cases h : 2*x<k
  · rw [Nat.mod_eq_of_lt h]; omega
  · rw [Nat.mod_eq_sub_mod (by omega),Nat.mod_eq_of_lt (by omega)]; omega

theorem odd_mod_unique {k r : Nat} (hk : k%2=1) (hr : r<k) :
    ∃ x<k, ∀ y<k, (2*y)%k=r ↔ y=x := by
  let x := if r%2=0 then r/2 else (r+k)/2
  refine ⟨x,?_,?_⟩
  · dsimp [x]; split <;> omega
  · intro y hy; rw [double_mod_cases (by omega) hy hr]
    dsimp [x]; split <;> omega

theorem even_mod_zero {k r : Nat} (hk : 0<k) (he : k%2=0) (hr : r<k) (ho : r%2=1) :
    ∀ x<k, (2*x)%k≠r := by
  intro x hx h; have H := (double_mod_cases hk hx hr).mp h; omega

theorem even_mod_two {k r : Nat} (hk : 0<k) (he : k%2=0) (hr : r<k) (ho : r%2=0) :
    ∃ x y : Nat, x<y ∧ y<k ∧ ∀ z<k, (2*z)%k=r ↔ z=x∨z=y := by
  refine ⟨r/2,(r+k)/2,by omega,by omega,?_⟩
  intro z hz; rw [double_mod_cases hk hz hr]; omega

#print axioms MagicCount44.inclusion_exclusion
#print axioms MagicCount44.cutoff
#print axioms MagicCount44.odd_mod_unique
#print axioms MagicCount44.even_mod_zero
#print axioms MagicCount44.even_mod_two
end MagicCount44
