import Std

/-! Discrete core of the separated-geodesic-tail packing argument.
The graph chain, degree/probability measures and asymptotic escalation are
proved in the accompanying manuscript, not assumed as Lean theorems. -/
namespace TailPacking109

variable {V : Type}

inductive Walk (E : V → V → Prop) : V → V → Nat → Prop where
  | nil (x : V) : Walk E x x 0
  | cons {x z y : V} {n : Nat} : E x z → Walk E z y n → Walk E x y (n+1)

/-- The suffix of a walk bounds the ambient metric distance. -/
theorem walk_distance (E : V → V → Prop) (d : V → V → Nat)
    (diag : ∀ x, d x x = 0)
    (tri : ∀ x y z, d x z ≤ d x y + d y z)
    (step : ∀ x y, E x y → d x y ≤ 1)
    {x y : V} {n : Nat} (w : Walk E x y n) : d x y ≤ n := by
  induction w with
  | nil x => simp [diag]
  | @cons x z y n e rest ih =>
    have h := tri x z y
    have hs := step x z e
    omega

/-- A walk crossing a level has a vertex at that level with a sufficiently
short suffix. The walk lies in the prescribed future core U. -/
theorem hit_level_suffix (E : V → V → Prop) (U : V → Prop)
    (d : V → V → Nat) (diag : ∀ x, d x x = 0)
    (tri : ∀ x y z, d x z ≤ d x y + d y z)
    (step : ∀ x y, E x y → d x y ≤ 1)
    (inside : ∀ x y, E x y → U y)
    (r : V) {x y : V} {n : Nat} (w : Walk E x y n) (hx : U x)
    (i : Nat) (lo : d r x ≤ i) (hi : i ≤ d r y) :
    ∃ z, U z ∧ d r z = i ∧ d z y + i ≤ n + d r x := by
  induction w with
  | nil x => exact ⟨x, hx, by omega, by rw [diag]; omega⟩
  | @cons x z y n e rest ih =>
    by_cases h : d r x = i
    · exact ⟨x, hx, h, by
        have hw := walk_distance E d diag tri step (Walk.cons e rest)
        omega⟩
    · have hstep := step x z e
      have ht := tri r x z
      have hz : d r z ≤ i := by omega
      obtain ⟨v, hv, hl, hs⟩ := ih (inside x z e) hz hi
      exact ⟨v, hv, hl, by omega⟩

/-- Integer rounding for the sampled levels in [ceil(3D/4), D-2]. -/
theorem tail_levels (D : Nat) (hD : 16 ≤ D) :
    let a := (3*D+3)/4
    let n := (D-a+1)/3
    D ≤ 24*n ∧ (∀ i, i < n → 3*D ≤ 4*(a+3*i) ∧ a+3*i+1 < D) := by
  dsimp
  constructor
  · omega
  · intro i hi
    omega

/-- A sampled late vertex on a 17/16-near-geodesic is within 5D/16
of its endpoint. The actual path/level existence is hit_level_suffix. -/
theorem tail_radius (D n i b : Nat)
    (hlen : 16*n ≤ 17*D) (hlevel : 3*D ≤ 4*i)
    (hsuffix : b+i ≤ n) : 16*b ≤ 5*D := by omega

/-- F-neighbors of two late tails towards D-separated endpoints cannot
coincide. This is the new inter-path packing step. -/
theorem separate_tails (d : V → V → Nat)
    (sym : ∀ x y, d x y = d y x)
    (tri : ∀ x y z, d x z ≤ d x y + d y z)
    (D : Nat) (hD : 16 ≤ D) (y y' z z' w : V)
    (hsep : D ≤ d y y') (ht : 16*d z y ≤ 5*D)
    (ht' : 16*d z' y' ≤ 5*D) (hn : d z w ≤ 1)
    (hn' : d z' w ≤ 1) : False := by
  have h1 := tri y z y'
  have h2 := tri z w y'
  have h3 := tri w z' y'
  rw [sym y z] at h1
  rw [sym w z'] at h3
  omega

/-- Separation within a single path is by three old distance levels. -/
theorem separate_levels (a i j b : Nat)
    (hi : a+3*i ≤ b+1 ∧ b ≤ a+3*i+1)
    (hj : a+3*j ≤ b+1 ∧ b ≤ a+3*j+1) : i = j := by omega

/-- The F-neighbor of any sampled vertex is omitted from the D-sphere. -/
theorem omitted_neighbor (D i b : Nat) (h : i+1 < D)
    (hnear : b ≤ i+1) : b ≠ D := by omega

/-- A finite injection into a list bounds its number of domain elements. -/
theorem finite_count (N : Nat) (f : Fin N → V) (L : List V)
    (inj : ∀ i j, f i = f j → i = j)
    (covered : ∀ i, f i ∈ L) : N ≤ L.length := by
  have hn : (List.ofFn f).Nodup := by
    rw [List.nodup_iff_eq_of_getElem_eq]
    intro i j hi hj h
    have hi' : i < N := by simpa using hi
    have hj' : j < N := by simpa using hj
    have h' : f ⟨i,hi'⟩ = f ⟨j,hj'⟩ := by simpa using h
    exact congrArg Fin.val (inj ⟨i,hi'⟩ ⟨j,hj'⟩ h')
  have hs : List.ofFn f ⊆ L := by
    intro x hx
    obtain ⟨i, hi⟩ := List.mem_ofFn.mp hx
    subst x
    exact covered _
  simpa using hn.length_le_of_subset hs

/-- The p*n*t selected F-neighbors, indexed by endpoint, level and
lost-neighbor number, are distinct and inject into the omitted list. -/
theorem tail_rectangle_count (d : V → V → Nat)
    (sym : ∀ x y, d x y = d y x)
    (tri : ∀ x y z, d x z ≤ d x y + d y z)
    (D a p n t : Nat) (hD : 16 ≤ D) (hn : 0 < n) (ht : 0 < t)
    (r : V) (y : Fin p → V) (z : Fin p → Fin n → V)
    (f : Fin p → Fin n → Fin t → V) (L : List V)
    (sep : ∀ i j, i ≠ j → D ≤ d (y i) (y j))
    (tail : ∀ i j, 16*d (z i j) (y i) ≤ 5*D)
    (near : ∀ i j l, d (z i j) (f i j l) ≤ 1)
    (level : ∀ i j l, a+3*j.val ≤ d r (f i j l)+1 ∧ d r (f i j l) ≤ a+3*j.val+1)
    (row_inj : ∀ i j l l', f i j l = f i j l' → l = l')
    (covered : ∀ i j l, f i j l ∈ L) : p*n*t ≤ L.length := by
  let row : Fin (p*n*t) → Fin (p*n) := fun x =>
    ⟨x.val/t, (Nat.div_lt_iff_lt_mul ht).2 x.isLt⟩
  let pi : Fin (p*n) → Fin p := fun x =>
    ⟨x.val/n, (Nat.div_lt_iff_lt_mul hn).2 x.isLt⟩
  let ni : Fin (p*n) → Fin n := fun x => ⟨x.val%n, Nat.mod_lt _ hn⟩
  let ti : Fin (p*n*t) → Fin t := fun x => ⟨x.val%t, Nat.mod_lt _ ht⟩
  let g : Fin (p*n*t) → V := fun x => f (pi (row x)) (ni (row x)) (ti x)
  apply finite_count _ g L _ (fun x => covered _ _ _)
  intro x x' h
  let i := pi (row x)
  let i' := pi (row x')
  let j := ni (row x)
  let j' := ni (row x')
  let l := ti x
  let l' := ti x'
  change f i j l = f i' j' l' at h
  have hi : i = i' := by
    by_cases hh : i = i'
    · exact hh
    · have hh' := near i' j' l'
      rw [← h] at hh'
      exact False.elim (separate_tails d sym tri D hD (y i) (y i') (z i j) (z i' j')
        (f i j l) (sep i i' hh) (tail i j) (tail i' j') (near i j l) hh')
  have hjv : j.val = j'.val := by
    have h1 := level i j l
    have h2 := level i' j' l'
    rw [← h] at h2
    exact separate_levels a j.val j'.val (d r (f i j l)) h1 h2
  have hj : j = j' := Fin.ext hjv
  have hl : l = l' := row_inj i j l l' (by simpa only [← hi, ← hj] using h)
  have hd : (row x).val/n = (row x').val/n := congrArg Fin.val hi
  have hm : (row x).val%n = (row x').val%n := congrArg Fin.val hj
  have hr : row x = row x' := by
    apply Fin.ext
    calc
      (row x).val = n*((row x).val/n)+(row x).val%n := (Nat.div_add_mod _ _).symm
      _ = n*((row x').val/n)+(row x').val%n := by rw [hd,hm]
      _ = (row x').val := Nat.div_add_mod _ _
  have hd' : x.val/t = x'.val/t := congrArg Fin.val hr
  have hm' : x.val%t = x'.val%t := congrArg Fin.val hl
  apply Fin.ext
  calc
    x.val = t*(x.val/t)+x.val%t := (Nat.div_add_mod _ _).symm
    _ = t*(x'.val/t)+x'.val%t := by rw [hd',hm']
    _ = x'.val := Nat.div_add_mod _ _

/-- If there are D/24 levels and k/2 neighbors per level, the packing
bound becomes p*D*k <= 48*E, without fractional rounding. -/
theorem scale_count (p D k n t E : Nat) (hD : D ≤ 24*n)
    (hk : k ≤ 2*t) (hcount : p*n*t ≤ E) : p*D*k ≤ 48*E := by
  calc
    p*D*k ≤ (p*(24*n))*(2*t) := Nat.mul_le_mul (Nat.mul_le_mul_left p hD) hk
    _ = 48*(p*n*t) := by simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    _ ≤ 48*E := Nat.mul_le_mul_left _ hcount

/-- Combine packing with the omitted degree budget using eta=100/A. -/
theorem degree_budget (A p D k E M : Nat)
    (hpack : p*D*k ≤ 48*E) (hdegree : A*k*E ≤ 600*M) :
    A*p*D*k*k ≤ 28800*M := by
  have h := Nat.mul_le_mul_left (A*k) hpack
  calc
    A*p*D*k*k = (A*k)*(p*D*k) := by simp [Nat.mul_comm, Nat.mul_left_comm]
    _ ≤ (A*k)*(48*E) := h
    _ = 48*(A*k*E) := by simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    _ ≤ 48*(600*M) := Nat.mul_le_mul_left _ hdegree
    _ = 28800*M := by omega

/-- Half-rank edge mass control from a quartic record (no log factor). -/
theorem half_rank_ratio (A B M m : Nat) (hb : 0 < B) (ha : A ≤ 2*B)
    (record : M*B^4 ≤ m*A^4) : M ≤ 16*m := by
  have hp : A^4 ≤ 16*B^4 := by
    have h := Nat.pow_le_pow_left ha 4
    simpa [Nat.mul_pow] using h
  have hh : M*B^4 ≤ m*(16*B^4) := Nat.le_trans record (Nat.mul_le_mul_left m hp)
  have hh' : B^4*M ≤ B^4*(16*m) := by simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hh
  exact Nat.le_of_mul_le_mul_left hh' (Nat.pow_pos hb)

/-- Twelve multiplicative 17/16 steps more than double the radius. -/
theorem geometric_doubling : 2*16^12 ≤ 17^12 := by decide

end TailPacking109

#print axioms TailPacking109.walk_distance
#print axioms TailPacking109.hit_level_suffix
#print axioms TailPacking109.tail_levels
#print axioms TailPacking109.tail_radius
#print axioms TailPacking109.separate_tails
#print axioms TailPacking109.separate_levels
#print axioms TailPacking109.omitted_neighbor
#print axioms TailPacking109.finite_count
#print axioms TailPacking109.tail_rectangle_count
#print axioms TailPacking109.scale_count
#print axioms TailPacking109.degree_budget
#print axioms TailPacking109.half_rank_ratio
#print axioms TailPacking109.geometric_doubling
