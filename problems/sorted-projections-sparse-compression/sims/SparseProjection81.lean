import Std

/-! Finite support gate for the sparse sorted-projection compressor.
No mathlib dependency. The linear Hall theorem, real ranks and probabilistic
existence of the two support graphs are analytic in the accompanying proof. -/
namespace SparseProjection81

def rows (d : Nat) (T : Nat → Bool) : List Nat :=
  (List.range d).filter T

def hit (S : Nat → Nat → Bool) (d : Nat) (T : Nat → Bool) (j : Nat) : Bool :=
  (rows d T).any (fun i => S i j)

def unseen (S : Nat → Nat → Bool) (d p : Nat) (T : Nat → Bool) : List Nat :=
  (List.range p).filter (fun j => !(hit S d T j))

def nbr (S : Nat → Nat → Bool) (d : Nat) (J : List Nat) : List Nat :=
  (List.range d).filter (fun i => J.any (S i))

theorem filter_complement_length (xs : List Nat) (T : Nat → Bool) :
    (xs.filter T).length + (xs.filter (fun i => !(T i))).length = xs.length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    cases h : T a <;> simp [h] <;> omega

theorem unseen_neighbors_subset (S : Nat → Nat → Bool) (d p : Nat)
    (T : Nat → Bool) : nbr S d (unseen S d p T) ⊆ rows d (fun i => !(T i)) := by
  intro i hi
  have hi' := List.mem_filter.mp hi
  obtain ⟨j, hj, hij⟩ := List.any_eq_true.mp hi'.2
  have hj' := List.mem_filter.mp hj
  apply List.mem_filter.mpr
  refine ⟨hi'.1, ?_⟩
  cases hT : T i with
  | false => simp
  | true =>
    have hrow : i ∈ rows d T := List.mem_filter.mpr ⟨hi'.1, hT⟩
    have hhit : hit S d T j = true := List.any_eq_true.mpr ⟨i, hrow, hij⟩
    simp [hhit] at hj'

theorem unseen_neighbors_bound (S : Nat → Nat → Bool) (d p : Nat)
    (T : Nat → Bool) : (nbr S d (unseen S d p T)).length ≤ d - (rows d T).length := by
  have hsub := unseen_neighbors_subset S d p T
  have hn : (nbr S d (unseen S d p T)).Nodup := by
    exact (List.filter_sublist ..).nodup List.nodup_range
  have h := List.Nodup.length_le_of_subset hn hsub
  have hc := filter_complement_length (List.range d) T
  simp only [List.length_range] at hc
  change (List.range d |>.filter T).length + _ = d at hc
  unfold rows at h ⊢
  omega

theorem nbr_mono (S : Nat → Nat → Bool) (d : Nat) (J K : List Nat) (h : J ⊆ K) :
    (nbr S d J).length ≤ (nbr S d K).length := by
  apply List.Nodup.length_le_of_subset
  · exact (List.filter_sublist ..).nodup List.nodup_range
  · intro i hi
    have hi' := List.mem_filter.mp hi
    obtain ⟨j, hj, hij⟩ := List.any_eq_true.mp hi'.2
    exact List.mem_filter.mpr ⟨hi'.1, List.any_eq_true.mpr ⟨j, h hj, hij⟩⟩

def ColumnExpands (S : Nat → Nat → Bool) (d p b : Nat) : Prop :=
  ∀ J : List Nat, J.Nodup → (∀ j ∈ J, j < p) → J.length ≤ b →
    J.length ≤ (nbr S d J).length

theorem unseen_nodup (S : Nat → Nat → Bool) (d p : Nat) (T : Nat → Bool) :
    (unseen S d p T).Nodup := by
  exact (List.filter_sublist ..).nodup List.nodup_range

theorem unseen_in_range (S : Nat → Nat → Bool) (d p : Nat) (T : Nat → Bool) :
    ∀ j ∈ unseen S d p T, j < p := by
  intro j hj
  exact List.mem_range.mp (List.mem_filter.mp hj).1

theorem large_rows_unseen_bound (S : Nat → Nat → Bool) (d p b : Nat)
    (T : Nat → Bool) (hexp : ColumnExpands S d p b)
    (hlarge : d - (rows d T).length < b) :
    (unseen S d p T).length ≤ d - (rows d T).length := by
  let J := unseen S d p T
  have hn := unseen_nodup S d p T
  have hr := unseen_in_range S d p T
  have hnb := unseen_neighbors_bound S d p T
  by_cases hsmall : J.length ≤ b
  · exact Nat.le_trans (hexp J hn hr hsmall) hnb
  · have htake : (J.take b).length = b := by rw [List.length_take, Nat.min_eq_left (by omega)]
    have hnt : (J.take b).Nodup := (List.take_sublist ..).nodup hn
    have hrt : ∀ j ∈ J.take b, j < p := fun j hj => hr j (List.take_subset _ _ hj)
    have he := hexp (J.take b) hnt hrt (by omega)
    have hm := nbr_mono S d (J.take b) J (List.take_subset _ _)
    change (nbr S d J).length ≤ d - (rows d T).length at hnb
    omega

def basisHits (S : Nat → Nat → Bool) (d q : Nat) (T : Nat → Bool) : List Nat :=
  (List.range q).filter (hit S d T)

/-- Hall-type rank inequality from the two support-expansion conditions.
`rank` represents the dimension of the span of the coordinate restrictions
seen by the selected rows, on any one of the difference subspaces.
The two rank hypotheses express independence on B and loss at most one
per omitted coordinate, respectively. -/
theorem rank_gate (S : Nat → Nat → Bool) (d p q tau r : Nat)
    (rank : (Nat → Bool) → Nat) (hr : r ≤ d) (htau : tau ≤ d)
    (hcol : ColumnExpands S d p (d - tau))
    (hrow : ∀ T, (rows d T).length ≤ tau → (rows d T).length ≤ (basisHits S d q T).length)
    (hb : ∀ T, (basisHits S d q T).length ≤ rank T)
    (hmiss : ∀ T, r ≤ rank T + (unseen S d p T).length) :
    ∀ T, r ≤ rank T + (d - (rows d T).length) := by
  intro T
  by_cases h : (rows d T).length ≤ tau
  · have h1 := hrow T h
    have h2 := hb T
    have hlen : (rows d T).length ≤ d := by
      simpa [rows] using List.length_filter_le T (List.range d)
    omega
  · have hlen : (rows d T).length ≤ d := by
      simpa [rows] using List.length_filter_le T (List.range d)
    have hlarge : d - (rows d T).length < d - tau := by omega
    have h1 := large_rows_unseen_bound S d p (d-tau) T hcol hlarge
    have h2 := hmiss T
    omega

/-- The basis-projection coordinate block is surjective, in basis
coordinates, for arbitrary per-direction sorting permutations. -/
def witness (inv : Nat → Nat → Nat) (v : Nat → Nat → Int) (a j : Nat) : Int :=
  v j (inv j a)

theorem basis_surjective_coordinate (sigma inv : Nat → Nat → Nat)
    (v : Nat → Nat → Int) (hinv : ∀ j i, inv j (sigma j i) = i) :
    ∀ j i, witness inv v (sigma j i) j - 0 = v j i := by
  intro j i
  simp [witness, hinv]

theorem common_translation_kernel (x y c : Int) : (x+c)-(y+c) = x-y := by omega

theorem tau_bounds (q k d tau : Nat) (hk : 2 ≤ k) (hq : k ≤ q)
    (hd : d = 2*q-k) (ht : tau = q/2) :
    tau ≤ d ∧ 2*tau ≤ q ∧ d ≤ 4*tau ∧ 4*(d-tau) ≤ 3*d := by omega

theorem small_row_probability_constant : 18 * 8 < 256 := by decide

theorem power_decay_constant (h : Nat) : 2^h * 3^(4*h) ≤ 4^(4*h) := by
  rw [Nat.pow_mul, Nat.pow_mul, ← Nat.mul_pow]
  exact Nat.pow_le_pow_left (by decide : 2*3^4 ≤ 4^4) h

#print axioms filter_complement_length
#print axioms unseen_neighbors_subset
#print axioms unseen_neighbors_bound
#print axioms nbr_mono
#print axioms unseen_nodup
#print axioms unseen_in_range
#print axioms large_rows_unseen_bound
#print axioms rank_gate
#print axioms basis_surjective_coordinate
#print axioms common_translation_kernel
#print axioms tau_bounds
#print axioms small_row_probability_constant
#print axioms power_decay_constant
end SparseProjection81
