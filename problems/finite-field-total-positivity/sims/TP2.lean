import Std

/-! Independent arithmetic and missing-fiber completion checks for TP Q5.7.
    No custom axioms, no `sorry`. All external finite-field/MDS facts remain
    explicit hypotheses at the arithmetic interface. -/
namespace TP2

structure AddGroupData (A : Type) where
  zero : A
  add : A → A → A
  neg : A → A
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zero_add : ∀ a, add zero a = a
  neg_add : ∀ a, add (neg a) a = zero

def gsum {A : Type} (G : AddGroupData A) : List A → A
  | [] => G.zero
  | a :: xs => G.add a (gsum G xs)

theorem add_zero {A : Type} (G : AddGroupData A) (a : A) : G.add a G.zero = a := by
  rw [G.comm, G.zero_add]

theorem add_neg {A : Type} (G : AddGroupData A) (a : A) : G.add a (G.neg a) = G.zero := by
  rw [G.comm, G.neg_add]

theorem eq_neg_of_add_zero {A : Type} (G : AddGroupData A) {x y : A}
    (h : G.add x y = G.zero) : x = G.neg y := by
  calc
    x = G.add x G.zero := (add_zero G x).symm
    _ = G.add x (G.add y (G.neg y)) := by rw [add_neg]
    _ = G.add (G.add x y) (G.neg y) := (G.assoc ..).symm
    _ = G.neg y := by rw [h, G.zero_add]

theorem sum_perm {A : Type} (G : AddGroupData A) {l₁ l₂ : List A}
    (h : l₁.Perm l₂) : gsum G l₁ = gsum G l₂ := by
  induction h with
  | nil => rfl
  | cons a _ ih => simp only [gsum, ih]
  | swap a b l =>
    simp only [gsum]
    rw [← G.assoc, G.comm b a, G.assoc]
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

structure AddMap {A B : Type} (G : AddGroupData A) (H : AddGroupData B) where
  f : A → B
  zero_map : f G.zero = H.zero
  add_map : ∀ x y, f (G.add x y) = H.add (f x) (f y)

theorem map_neg {A B : Type} {G : AddGroupData A} {H : AddGroupData B}
    (F : AddMap G H) (a : A) : F.f (G.neg a) = H.neg (F.f a) := by
  apply eq_neg_of_add_zero H
  rw [← F.add_map, G.neg_add, F.zero_map]

theorem map_sum {A B : Type} {G : AddGroupData A} {H : AddGroupData B}
    (F : AddMap G H) (xs : List A) : F.f (gsum G xs) = gsum H (xs.map F.f) := by
  induction xs with
  | nil => exact F.zero_map
  | cons a xs ih => simp only [gsum, List.map_cons, F.add_map, ih]

/-- Exact cardinality-one complement, not an assumed missing value. -/
theorem complement_one {A : Type} (univ sub : List A)
    (hu : univ.Nodup) (hs : sub.Nodup) (hsub : sub ⊆ univ)
    (hlen : sub.length + 1 = univ.length) :
    ∃ x, x ∈ univ ∧ x ∉ sub ∧ univ.Perm (x :: sub) := by
  classical
  by_cases h : ∃ x, x ∈ univ ∧ x ∉ sub
  · obtain ⟨x, hxu, hxs⟩ := h
    have hnod : (x :: sub).Nodup := List.nodup_cons.mpr ⟨hxs, hs⟩
    have hsub' : x :: sub ⊆ univ := by
      intro y hy
      rcases List.mem_cons.mp hy with rfl | hy
      · exact hxu
      · exact hsub hy
    have hback : univ ⊆ x :: sub := by
      intro y hy
      by_cases hy' : y ∈ x :: sub
      · exact hy'
      · exfalso
        have hnn : (y :: x :: sub).Nodup := List.nodup_cons.mpr ⟨hy', hnod⟩
        have hss : y :: x :: sub ⊆ univ := by
          intro z hz
          rcases List.mem_cons.mp hz with rfl | hz
          · exact hy
          · exact hsub' hz
        have hle := hnn.length_le_of_subset hss
        simp only [List.length_cons] at hle
        omega
    exact ⟨x, hxu, hxs, (List.perm_ext_iff_of_nodup hu hnod).2 (fun _ => ⟨fun h => hback h, fun h => hsub' h⟩)⟩
  · exfalso
    have hback : univ ⊆ sub := by
      intro x hx
      by_cases hxs : x ∈ sub
      · exact hxs
      · exact False.elim (h ⟨x, hx, hxs⟩)
    have hle := hu.length_le_of_subset hback
    omega

/-- For each forbidden direction, its projection has exactly one missing value.
    These values are simultaneously attained by the negative sum of the points.
    Thus all projected lists, after adding this single point, are permutations
    of the full target enumeration. This proves the completion step for any
    finite plane with additive projections and zero target sum. -/
theorem complete_projections {V F D : Type} (G : AddGroupData V) (H : AddGroupData F)
    (proj : D → AddMap G H) (univ : List F) (C : List V)
    (hu : univ.Nodup) (hzero : gsum H univ = H.zero)
    (hall : ∀ y : F, y ∈ univ) (hlen : C.length + 1 = univ.length)
    (hinj : ∀ d : D, (C.map (proj d).f).Nodup) :
    let P := G.neg (gsum G C)
    ∀ d : D, univ.Perm ((P :: C).map (proj d).f) ∧
      (proj d).f P ∉ C.map (proj d).f := by
  dsimp only
  intro d
  let Fd := proj d
  have hsub : C.map Fd.f ⊆ univ := fun {_} _ => hall _
  have hlen' : (C.map Fd.f).length + 1 = univ.length := by simpa using hlen
  obtain ⟨x, _, hmiss, hp⟩ := complement_one univ (C.map Fd.f) hu (hinj d) hsub hlen'
  have heq : H.add x (gsum H (C.map Fd.f)) = H.zero := by
    change gsum H (x :: C.map Fd.f) = H.zero
    exact (sum_perm H hp).symm.trans hzero
  have hx : x = Fd.f (G.neg (gsum G C)) := by
    calc
      x = H.neg (gsum H (C.map Fd.f)) := eq_neg_of_add_zero H heq
      _ = Fd.f (G.neg (gsum G C)) := by rw [map_neg, map_sum]
  subst x
  exact ⟨hp, hmiss⟩

/-- The extension is genuinely a new point, provided a forbidden direction exists. -/
theorem completion_not_mem {V F D : Type} (G : AddGroupData V) (H : AddGroupData F)
    (proj : D → AddMap G H) (univ : List F) (C : List V) (d : D)
    (hu : univ.Nodup) (hzero : gsum H univ = H.zero)
    (hall : ∀ y : F, y ∈ univ) (hlen : C.length + 1 = univ.length)
    (hinj : ∀ d : D, (C.map (proj d).f).Nodup) :
    G.neg (gsum G C) ∉ C := by
  intro h
  have hh := (complete_projections G H proj univ C hu hzero hall hlen hinj d).2
  exact hh (List.mem_map.mpr ⟨_, h, rfl⟩)

/-- Apply the exact even-MDS bound to dimensions r,M both at least four.
    Exceptional dimension q-1 cannot survive the two-dimensional ratio bound. -/
theorem even_mds_nonexception (q r M : Nat) (hr : 4 ≤ r) (hM : r ≤ M)
    (hq : M + 1 ≤ q)
    (hbound : r + M ≤ if r = 3 ∨ r = q - 1 then q + 2 else q + 1) :
    r + M - 1 ≤ q := by
  split at hbound <;> omega

/-- Minimal exponent of two meeting a positive integer threshold. -/
def leastPow2AtLeast (t a : Nat) : Prop :=
  t ≤ 2 ^ a ∧ ∀ b : Nat, b < a → 2 ^ b < t

theorem leastPow2_upper (t a : Nat) (ht : 0 < t)
    (h : leastPow2AtLeast t a) : 2 ^ a < 2 * t := by
  cases a with
  | zero => simp; omega
  | succ a =>
    have hh := h.2 a (by omega)
    rw [Nat.pow_succ]
    omega

theorem leastPow2_compare (t a b : Nat) (h : leastPow2AtLeast t a)
    (hb : t ≤ 2 ^ b) : 2 ^ a ≤ 2 ^ b := by
  have hab : a ≤ b := by
    by_cases hab : a ≤ b
    · exact hab
    · have hh := h.2 b (by omega)
      omega
  exact Nat.pow_le_pow_right (by decide) hab

/-- Character compression inequalities imply every odd feasible field is
    bigger than the Vandermonde power of two. `hOdd` is the analytic input. -/
theorem odd_dominance (q r M a : Nat) (hr : 2 ≤ r) (hM : r ≤ M)
    (ha : leastPow2AtLeast (r + M - 1) a) (hqodd : q % 2 = 1)
    (hOdd : (M + 1)^2 ≤ q ∨ (M + 2)^2 ≤ 3*q + 1) : 2 ^ a < q := by
  have hpos : 0 < r + M - 1 := by omega
  have hbig := leastPow2_upper _ _ hpos ha
  have hM2 : 2 ≤ M := by omega
  rcases hOdd with hsym | hskew
  · have hh : 4*M - 2 ≤ (M+1)^2 := by
      obtain ⟨k, hk⟩ : ∃ k : Nat, M = k+2 := ⟨M-2, by omega⟩
      subst M
      grind
    omega
  · by_cases h7 : 7 ≤ M
    · have hh : 12*M - 5 ≤ (M+2)^2 := by
        obtain ⟨k, hk⟩ : ∃ k : Nat, M = k+7 := ⟨M-7, by omega⟩
        subst M
        grind
      omega
    · have hcases : M = 2 ∨ M = 3 ∨ M = 4 ∨ M = 5 ∨ M = 6 := by omega
      rcases hcases with h | h | h | h | h <;> subst M
      · have hb := leastPow2_compare _ _ 2 ha (by omega)
        change 2 ^ a ≤ 4 at hb
        change 16 ≤ 3*q+1 at hskew
        omega
      · have hb := leastPow2_compare _ _ 3 ha (by omega)
        change 2 ^ a ≤ 8 at hb
        change 25 ≤ 3*q+1 at hskew
        omega
      · have hb := leastPow2_compare _ _ 3 ha (by omega)
        change 2 ^ a ≤ 8 at hb
        change 36 ≤ 3*q+1 at hskew
        omega
      · have hb := leastPow2_compare _ _ 4 ha (by omega)
        change 2 ^ a ≤ 16 at hb
        change 49 ≤ 3*q+1 at hskew
        omega
      · have hb := leastPow2_compare _ _ 4 ha (by omega)
        change 2 ^ a ≤ 16 at hb
        change 64 ≤ 3*q+1 at hskew
        omega

/-- The exact minimum theorem at its arithmetic interface. Field existence,
    ratio bound, odd compression, and MDS length are explicit assumptions.
    Even prime powers are explicitly represented by a power of two. -/
theorem exact_min_large (Feasible : Nat → Prop) (r M a : Nat)
    (hr : 4 ≤ r) (hM : r ≤ M)
    (ha : leastPow2AtLeast (r+M-1) a)
    (hex : Feasible (2^a))
    (hRatio : ∀ q, Feasible q → M+1 ≤ q)
    (hOdd : ∀ q, Feasible q → q % 2 = 1 →
       (M+1)^2 ≤ q ∨ (M+2)^2 ≤ 3*q+1)
    (hEven : ∀ q, Feasible q → q % 2 = 0 →
       (∃ b : Nat, q = 2^b) ∧
       r+M ≤ if r=3 ∨ r=q-1 then q+2 else q+1) :
    Feasible (2^a) ∧ ∀ q, Feasible q → 2^a ≤ q := by
  refine ⟨hex, ?_⟩
  intro q hq
  by_cases he : q % 2 = 0
  · obtain ⟨⟨b, hb⟩, hmds⟩ := hEven q hq he
    have hlen := even_mds_nonexception q r M hr hM (hRatio q hq) hmds
    rw [hb] at hlen ⊢
    exact leastPow2_compare _ _ b ha hlen
  · exact Nat.le_of_lt (odd_dominance q r M a (by omega) hM ha (by omega)
      (hOdd q hq (by omega)))

/-- Dimensions two and three require only the ratio bound in even characteristic.
    Existence at their sharper threshold is a separate (Vandermonde/hyperoval) input. -/
theorem exact_min_small (Feasible : Nat → Prop) (r M a b : Nat)
    (hr : 2 ≤ r) (hM : r ≤ M)
    (ha : leastPow2AtLeast (M+1) a)
    (hb : leastPow2AtLeast (r+M-1) b)
    (hex : Feasible (2^a))
    (hRatio : ∀ q, Feasible q → M+1 ≤ q)
    (hOdd : ∀ q, Feasible q → q % 2 = 1 →
       (M+1)^2 ≤ q ∨ (M+2)^2 ≤ 3*q+1)
    (hEven : ∀ q, Feasible q → q % 2 = 0 → ∃ k : Nat, q=2^k) :
    Feasible (2^a) ∧ ∀ q, Feasible q → 2^a ≤ q := by
  refine ⟨hex, ?_⟩
  intro q hq
  by_cases he : q % 2 = 0
  · obtain ⟨k, hk⟩ := hEven q hq he
    have hlen := hRatio q hq
    rw [hk] at hlen ⊢
    exact leastPow2_compare _ _ k ha hlen
  · have hle : 2^a ≤ 2^b := leastPow2_compare _ _ b ha (by have := hb.1; omega)
    exact Nat.le_trans hle (Nat.le_of_lt (odd_dominance q r M b hr hM hb (by omega)
      (hOdd q hq (by omega))))

#print axioms complete_projections
#print axioms completion_not_mem
#print axioms even_mds_nonexception
#print axioms odd_dominance
#print axioms exact_min_large
#print axioms exact_min_small
end TP2
