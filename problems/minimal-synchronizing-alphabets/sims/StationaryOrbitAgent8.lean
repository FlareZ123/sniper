import Std

/- Finite minimum-rank transport and averaging in the rational dual of the
   row space. No assumption of transitivity or permutation letters.
   Existence of stationary mixtures and composition length are proved in prose. -/
namespace StationaryOrbit

variable {Q : Type} [DecidableEq Q]

abbrev Word (Q : Type) := List (Q → Q)

def run : Word Q → Q → Q
  | [], x => x
  | a :: w, x => run w (a x)

def allowed (A : (Q → Q) → Prop) (w : Word Q) : Prop :=
  ∀ a ∈ w, A a

omit [DecidableEq Q] in
theorem run_append (u v : Word Q) (x : Q) :
    run (u ++ v) x = run v (run u x) := by
  induction u generalizing x with
  | nil => rfl
  | cons a u ih => simpa [run] using ih (a x)

omit [DecidableEq Q] in
theorem allowed_append {A : (Q → Q) → Prop} {u v : Word Q}
    (hu : allowed A u) (hv : allowed A v) : allowed A (u ++ v) := by
  intro a ha
  rcases List.mem_append.mp ha with h | h
  · exact hu a h
  · exact hv a h

def Image (w : Word Q) (S : List Q) : Prop :=
  S.Nodup ∧ ∀ x, x ∈ S ↔ ∃ y, run w y = x

def MinRank (A : (Q → Q) → Prop) (k : Nat) : Prop :=
  ∀ w, allowed A w → ∀ S, Image w S → k ≤ S.length

/- An enumerated set of size k contained in a k-entry list uses every
   entry exactly once. Useful even when the latter list was not deduplicated. -/
theorem perm_of_nodup_subset_length {xs ys : List Q}
    (hn : xs.Nodup) (hs : xs ⊆ ys) (hl : xs.length = ys.length) : xs.Perm ys := by
  induction xs generalizing ys with
  | nil =>
    have he : ys = [] := List.eq_nil_of_length_eq_zero (by simpa using hl.symm)
    subst ys
    exact List.Perm.nil
  | cons a xs ih =>
    have ha : a ∈ ys := hs (List.mem_cons_self ..)
    rw [List.nodup_cons] at hn
    have hsub : xs ⊆ ys.erase a := by
      intro b hb
      have hba : b ≠ a := by
        intro e
        exact hn.1 (e ▸ hb)
      exact (List.mem_erase_of_ne hba).2 (hs (List.mem_cons_of_mem _ hb))
    have hlen : xs.length = (ys.erase a).length := by
      rw [List.length_erase, ite_eq_left ha]
      simp only [List.length_cons] at hl
      omega
    exact ((ih hn.2 hsub hlen).cons a).trans (List.perm_cons_erase ha).symm

/- The exact finite transport lemma: any minimum image is sent bijectively
   onto the chosen minimum image by any word followed by its defining word. -/
theorem minimal_image_transport {A : (Q → Q) → Prop} {u v w : Word Q}
    {I S : List Q} (hu : allowed A u) (hv : allowed A v) (hw : allowed A w)
    (hI : Image u I) (hS : Image v S) (hlen : I.length = S.length)
    (hmin : MinRank A S.length) : (I.map (run (w ++ v))).Perm S := by
  let M := I.map (run (w ++ v))
  have sub : M ⊆ S := by
    intro x hx
    obtain ⟨i, _, hi⟩ := List.mem_map.mp hx
    exact (hS.2 x).2 ⟨run w i, by rwa [run_append] at hi⟩
  let J := S.filter (fun x => decide (x ∈ M))
  have hj : ∀ x, x ∈ J ↔ x ∈ M := by
    intro x
    simp only [J, List.mem_filter, decide_eq_true_eq]
    exact ⟨And.right, fun h => ⟨sub h, h⟩⟩
  have jnodup : J.Nodup := (List.filter_sublist).nodup hS.1
  have jimage : Image (u ++ (w ++ v)) J := by
    refine ⟨jnodup, ?_⟩
    intro x
    rw [hj]
    change x ∈ I.map (run (w ++ v)) ↔ _
    rw [List.mem_map]
    constructor
    · rintro ⟨i, hi, he⟩
      obtain ⟨y, hy⟩ := (hI.2 i).1 hi
      exact ⟨y, by rw [run_append, hy, he]⟩
    · rintro ⟨y, hy⟩
      exact ⟨run u y, (hI.2 _).2 ⟨y, rfl⟩, by simpa [run_append] using hy⟩
  have hlow := hmin _ (allowed_append hu (allowed_append hw hv)) _ jimage
  have hupper : J.length ≤ S.length := List.filter_sublist.length_le
  have hJS : J.length = S.length := Nat.le_antisymm hupper hlow
  have hJM : J.length = M.length := by simpa [M, hlen] using hJS
  have p1 : J.Perm M := perm_of_nodup_subset_length jnodup (fun _ hx => (hj _).1 hx) hJM
  have p2 : J.Perm S := perm_of_nodup_subset_length jnodup (fun _ hx => sub ((hj _).1 hx)) hJS
  exact p1.symm.trans p2

theorem perm_sum_rat {xs ys : List Rat} (h : xs.Perm ys) : xs.sum = ys.sum := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [ih]
  | swap x y l => simp only [List.sum_cons]; rw [← Rat.add_assoc, Rat.add_comm y x, Rat.add_assoc]
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

def mix (T : List (Rat × List Q)) (phi : Q → Rat) : Rat :=
  (T.map (fun p => p.1 * (p.2.map phi).sum)).sum

def weights (T : List (Rat × List Q)) : Rat := (T.map Prod.fst).sum

/- A mixture of equal-cardinality minimum images gives exactly the same
   measure on the target, independent of the preceding word. Coefficients
   may be rational of either sign; probability is not needed in this step. -/
theorem mixture_transport {A : (Q → Q) → Prop} {v w : Word Q} {S : List Q}
    (hv : allowed A v) (hw : allowed A w) (hS : Image v S)
    (hmin : MinRank A S.length) (T : List (Rat × List Q))
    (hT : ∀ p ∈ T, ∃ u, allowed A u ∧ Image u p.2 ∧ p.2.length = S.length)
    (phi : Q → Rat) :
    mix T (fun x => phi (run (w ++ v) x)) = weights T * (S.map phi).sum := by
  induction T with
  | nil => simp [mix, weights, Rat.zero_mul]
  | cons p T ih =>
    obtain ⟨u, hu, hI, hl⟩ := hT p (List.mem_cons_self ..)
    have hp := minimal_image_transport hu hv hw hI hS hl hmin
    have he := perm_sum_rat (hp.map phi)
    rw [List.map_map] at he
    have ht : ∀ p ∈ T, ∃ u, allowed A u ∧ Image u p.2 ∧ p.2.length = S.length :=
      fun q hq => hT q (List.mem_cons_of_mem _ hq)
    have hi := ih ht
    simp only [mix, weights, List.map_cons, List.sum_cons] at hi ⊢
    rw [show (List.map (fun x => phi (run (w ++ v) x)) p.2).sum = (List.map phi S).sum from he]
    rw [hi, Rat.add_mul]

abbrev Row (Q : Type) := (Q → Rat) → Rat

def diff (mu : Row Q) (w : Word Q) : Row Q :=
  fun phi => mu (fun x => phi (run w x)) - mu phi

/- Explicit finite-span presentation (no hidden linear-algebra axiom). -/
inductive OrbitSpan (A : (Q → Q) → Prop) (mu : Row Q) : Row Q → Prop where
  | zero : OrbitSpan A mu (fun _ => 0)
  | seed (w : Word Q) (h : allowed A w) : OrbitSpan A mu (diff mu w)
  | add {f g} : OrbitSpan A mu f → OrbitSpan A mu g →
      OrbitSpan A mu (fun phi => f phi + g phi)
  | scale (c : Rat) {f} : OrbitSpan A mu f →
      OrbitSpan A mu (fun phi => c * f phi)

theorem span_annihilated {A : (Q → Q) → Prop} {v : Word Q} {S : List Q}
    (hv : allowed A v) (hS : Image v S) (hmin : MinRank A S.length)
    (T : List (Rat × List Q))
    (hT : ∀ p ∈ T, ∃ u, allowed A u ∧ Image u p.2 ∧ p.2.length = S.length)
    {f : Row Q} (hf : OrbitSpan A (mix T) f) (phi : Q → Rat) :
    f (fun x => phi (run v x)) = 0 := by
  induction hf with
  | zero => rfl
  | seed w hw =>
    have h1 := mixture_transport hv hw hS hmin T hT phi
    have h2 := mixture_transport hv (show allowed A [] from by simp [allowed]) hS hmin T hT phi
    simp only [run_append, List.nil_append] at h1 h2
    simp only [diff]
    rw [h1, h2, Rat.sub_self]
  | add _ _ ih1 ih2 => simp only [ih1, ih2, Rat.zero_add]
  | scale c _ ih => simp only [ih, Rat.mul_zero]

def pairDiff (x y : Q) : Row Q := fun phi => phi x - phi y

/- If all differences on a support are in the orbit span and one minimum
   image is contained in the support, the chosen minimum image is a singleton
   (or empty in the degenerate empty-state setting). -/
theorem rank_one_criterion {A : (Q → Q) → Prop} {v u : Word Q} {I S : List Q}
    (hv : allowed A v) (hu : allowed A u) (hS : Image v S) (hI : Image u I)
    (hlen : I.length = S.length) (hmin : MinRank A S.length)
    (T : List (Rat × List Q))
    (hT : ∀ p ∈ T, ∃ w, allowed A w ∧ Image w p.2 ∧ p.2.length = S.length)
    (R : Q → Prop) (hR : ∀ x ∈ I, R x)
    (hspan : ∀ x y, R x → R y → OrbitSpan A (mix T) (pairDiff x y)) :
    S.length ≤ 1 := by
  have hp := minimal_image_transport hu hv (show allowed A [] from by simp [allowed]) hI hS hlen hmin
  simp only [List.nil_append] at hp
  have hsame : ∀ s ∈ S, ∀ t ∈ S, s = t := by
    intro s hs t ht
    obtain ⟨x, hx, ex⟩ := List.mem_map.mp (hp.mem_iff.mpr hs)
    obtain ⟨y, hy, ey⟩ := List.mem_map.mp (hp.mem_iff.mpr ht)
    have h := span_annihilated hv hS hmin T hT (hspan x y (hR x hx) (hR y hy))
      (fun z => if z = s then 1 else 0)
    by_cases hn : s = t
    · exact hn
    · simp [pairDiff, ex, ey, Ne.symm hn] at h
      rw [Rat.sub_eq_add_neg, Rat.neg_zero, Rat.add_zero] at h
      exact False.elim ((by decide : (1 : Rat) ≠ 0) h)
  cases S with
  | nil => simp
  | cons s rest =>
    cases rest with
    | nil => simp
    | cons t tail =>
      have eq := hsame s (List.mem_cons_self ..) t (List.mem_cons_of_mem _ (List.mem_cons_self ..))
      have ne := (List.nodup_cons.mp hS.1).1
      exfalso
      exact ne (eq ▸ List.mem_cons_self ..)

/- Numerical form of the funnel bound. `spent` is the number of transient
   vertices charged outside the selected root basin, `c` recurrent cycles,
   `r` recurrent states, and `d` the sum of cyclotomic composition lengths. -/
theorem funnel_n_bound (n r c spent d : Nat) (hr : r ≤ n)
    (_hc : 1 ≤ c) (hgain : spent + c + d ≤ r + 1) :
    spent + c + (n-r) + d - 1 ≤ n := by omega

theorem long_cycles_strict (n c d : Nat) (hc : 1 ≤ c) (h : c+d ≤ n) :
    c+d-1 < n := by omega

#print axioms minimal_image_transport
#print axioms mixture_transport
#print axioms span_annihilated
#print axioms rank_one_criterion
#print axioms funnel_n_bound
#print axioms long_cycles_strict
end StationaryOrbit
