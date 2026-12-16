import Std

/-! Exact discrete core of the two-pass radius and record-minimum argument.
The real-valued logarithmic and probability estimates are in the manuscript. -/
namespace ModalRadius99

variable {V : Type}

inductive Walk (E : V → V → Prop) : V → V → Prop where
  | nil (x : V) : Walk E x x
  | cons {x z y : V} : E x z → Walk E z y → Walk E x y

/-- A unit-step path with endpoints on opposite sides of an integer level
contains a vertex of exactly that level, in the designated future core. -/
theorem hit_level (E : V → V → Prop) (U : V → Prop) (d : V → Nat)
    (inside : ∀ x z, E x z → U z)
    (lip : ∀ x z, E x z → d z ≤ d x + 1)
    {x y : V} (w : Walk E x y) (hx : U x) (i : Nat)
    (hlo : d x ≤ i) (hhi : i ≤ d y) : ∃ z, U z ∧ d z = i := by
  induction w with
  | nil x => exact ⟨x, hx, by omega⟩
  | @cons x z y e rest ih =>
    by_cases h : d x = i
    · exact ⟨x, hx, h⟩
    · have hstep := lip x z e
      exact ih (inside x z e) (by omega) hhi

/-- Separated level neighborhoods are disjoint: this is independent of
which actual vertex of the future core supplied the level. -/
theorem separated_indices (a i j z : Nat)
    (hi : a + 3*i ≤ z + 1 ∧ z ≤ a + 3*i + 1)
    (hj : a + 3*j ≤ z + 1 ∧ z ≤ a + 3*j + 1) : i = j := by omega

/-- A neighbor of any sampled level below D-1 cannot be in the D-sphere. -/
theorem neighbor_omitted (a i z D : Nat)
    (hlevel : a + 3*i + 1 < D)
    (hnear : z ≤ a + 3*i + 1) : z ≠ D := by omega

/-- At least (D-a-1)/3 sampled levels, including the integer rounding. -/
theorem sampled_levels (a D : Nat) (h : a + 2 ≤ D) :
    let n := (D-a+1)/3
    (∀ i, i < n → a+3*i+1 < D) ∧ D ≤ a+3*n+1 := by
  dsimp
  constructor
  · intro i hi
    omega
  · omega

/-- The selected neighbors of all sampled levels inject into the omitted
list. This is a genuine finite counting lemma (not a scalar postulate). -/
theorem rectangle_count (n t a : Nat) (ht : 0 < t)
    (d : V → Nat) (f : Fin n → Fin t → V) (L : List V)
    (near : ∀ i j, a+3*i.val ≤ d (f i j)+1 ∧ d (f i j) ≤ a+3*i.val+1)
    (row_inj : ∀ i j k, f i j = f i k → j = k)
    (covered : ∀ i j, f i j ∈ L) : n*t ≤ L.length := by
  let g : Fin (n*t) → V := fun x => f
    ⟨x.val/t, (Nat.div_lt_iff_lt_mul ht).2 x.isLt⟩
    ⟨x.val%t, Nat.mod_lt _ ht⟩
  have inj : ∀ i j, g i = g j → i = j := by
    intro i j h
    let ii : Fin n := ⟨i.val/t, (Nat.div_lt_iff_lt_mul ht).2 i.isLt⟩
    let ji : Fin n := ⟨j.val/t, (Nat.div_lt_iff_lt_mul ht).2 j.isLt⟩
    let ir : Fin t := ⟨i.val%t, Nat.mod_lt _ ht⟩
    let jr : Fin t := ⟨j.val%t, Nat.mod_lt _ ht⟩
    change f ii ir = f ji jr at h
    have h1 := near ii ir
    have h2 := near ji jr
    rw [← h] at h2
    have h3 : ii.val = ji.val := separated_indices a ii.val ji.val (d (f ii ir)) h1 h2
    have heq : ii = ji := Fin.ext h3
    have heq2 : ir = jr := row_inj ii ir jr (by simpa only [← heq] using h)
    have hdiv : i.val/t = j.val/t := congrArg Fin.val heq
    have hmod : i.val%t = j.val%t := congrArg Fin.val heq2
    apply Fin.ext
    calc
      i.val = t*(i.val/t)+i.val%t := (Nat.div_add_mod _ _).symm
      _ = t*(j.val/t)+j.val%t := by rw [hdiv,hmod]
      _ = j.val := Nat.div_add_mod _ _
  have hn : (List.ofFn g).Nodup := by
    rw [List.nodup_iff_eq_of_getElem_eq]
    intro i j hi hj h
    have hi' : i < n*t := by simpa using hi
    have hj' : j < n*t := by simpa using hj
    have h' : g ⟨i,hi'⟩ = g ⟨j,hj'⟩ := by simpa using h
    exact congrArg Fin.val (inj ⟨i,hi'⟩ ⟨j,hj'⟩ h')
  have hs : List.ofFn g ⊆ L := by
    intro x hx
    obtain ⟨i, hi⟩ := List.mem_ofFn.mp hx
    subst x
    exact covered _ _
  simpa using hn.length_le_of_subset hs

/-- The first pass bounds d_u; the second pass starts at d_u and bounds D.
Writing the exact lower bound on omitted vertices as k times the number of
levels avoids any future-weight assumption. -/
theorem two_pass_scaled (d D k E : Nat) (_hk : 0 < k)
    (hfirst : (d-1)*k ≤ 9*E)
    (hsecond : (D-d-1)*k ≤ 9*E) :
    D*k ≤ 2*k+18*E := by
  have hsplit : D ≤ (d-1)+(D-d-1)+2 := by omega
  have h := Nat.mul_le_mul_right k hsplit
  rw [Nat.add_mul, Nat.add_mul] at h
  omega

/-- Record-minimality in a^4 / L_a forces a bounded edge-count ratio across
half the rank, even if the slack-weight ratio is polynomial. The actual
paper uses L_a = log a; this is the exact integer cross-multiplied version. -/
theorem half_rank_edge_ratio (A B M m LA LB : Nat)
    (hb : 0 < B) (hl : 0 < LA) (ha : A ≤ 2*B) (hlog : LB ≤ LA)
    (record : M*LA*B^4 ≤ m*LB*A^4) : M ≤ 16*m := by
  have hp : A^4 ≤ 16*B^4 := by
    have h := Nat.pow_le_pow_left ha 4
    simpa [Nat.mul_pow] using h
  have hq : m*LB*A^4 ≤ m*LA*(16*B^4) :=
    Nat.mul_le_mul (Nat.mul_le_mul_left m hlog) hp
  have ht := Nat.le_trans record hq
  have ht' : (LA*B^4)*M ≤ (LA*B^4)*(16*m) := by
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using ht
  exact Nat.le_of_mul_le_mul_left ht' (Nat.mul_pos hl (Nat.pow_pos hb))

end ModalRadius99

#print axioms ModalRadius99.hit_level
#print axioms ModalRadius99.separated_indices
#print axioms ModalRadius99.neighbor_omitted
#print axioms ModalRadius99.sampled_levels
#print axioms ModalRadius99.rectangle_count
#print axioms ModalRadius99.two_pass_scaled
#print axioms ModalRadius99.half_rank_edge_ratio
