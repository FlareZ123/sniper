import Std

/-! Independent integer-operator obstruction. The generic operators below
    cover convolution on any finite group, including nonabelian groups. -/
namespace DiagonalOperators65

abbrev Vec (A : Type) := A → Int

def scale {A : Type} (r : Int) (v : Vec A) : Vec A := fun x => r * v x

def weighted {A : Type} (terms : List (Int × (A → A))) (v : Vec A) : Vec A :=
  fun x => (terms.map (fun t => t.1 * v (t.2 x))).sum

def op {A : Type} (d : Nat) (terms : List (Int × (A → A))) (v : Vec A) : Vec A :=
  fun x => v x + (d : Int) * weighted terms v x

theorem weighted_scale {A : Type} (terms : List (Int × (A → A))) (r : Int) (v : Vec A) :
    weighted terms (scale r v) = scale r (weighted terms v) := by
  funext x
  induction terms with
  | nil => simp [weighted, scale]
  | cons a t ih =>
    simp only [weighted, scale, List.map_cons, List.sum_cons] at *
    rw [ih, Int.mul_add]
    congr 1
    ac_rfl

theorem weighted_sub {A : Type} (terms : List (Int × (A → A))) (v w : Vec A) :
    weighted terms (fun x => v x - w x) = fun x => weighted terms v x - weighted terms w x := by
  funext x
  induction terms with
  | nil => simp [weighted]
  | cons a t ih =>
    simp only [weighted, List.map_cons, List.sum_cons] at *
    rw [ih, Int.mul_sub]
    omega

-- The descent proof does not use finiteness of A, commutativity of the
-- shifts, or any restriction on the integral coefficients.
theorem zero_kernel {A : Type} (d : Nat) (hd : 1 < d)
    (N : Vec A → Vec A)
    (hs : ∀ r v, N (scale r v) = scale r (N v)) :
    ∀ v, (∀ x, v x + (d : Int) * N v x = 0) → ∀ x, v x = 0 := by
  have descend : ∀ v : Vec A, (∀ x, v x + (d : Int) * N v x = 0) →
      ∃ w : Vec A, v = scale (d : Int) w ∧ (∀ x, w x + (d : Int) * N w x = 0) := by
    intro v hv
    let w : Vec A := fun x => -(N v x)
    have he : v = scale (d : Int) w := by
      funext x
      unfold scale w
      rw [Int.mul_neg]
      have hh := hv x
      omega
    refine ⟨w, he, ?_⟩
    intro x
    have hh := hv x
    rw [he, hs] at hh
    change (d : Int) * w x + (d : Int) * ((d : Int) * N w x) = 0 at hh
    rw [← Int.mul_add] at hh
    have hd0 : (d : Int) ≠ 0 := by omega
    exact (Int.mul_eq_zero.mp hh).resolve_left hd0
  have core : ∀ n : Nat, ∀ v : Vec A, (∀ x, v x + (d : Int) * N v x = 0) →
      ∀ a, (v a).natAbs = n → v a = 0 := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro v hv a ha
      by_cases hnz : v a = 0
      · exact hnz
      exfalso
      obtain ⟨w, he, hw⟩ := descend v hv
      have hwa : w a ≠ 0 := by
        intro hh
        apply hnz
        rw [he]
        simp [scale, hh]
      have hn : n = d * (w a).natAbs := by
        rw [← ha, he]
        simp [scale, Int.natAbs_mul]
      have hpos : 0 < (w a).natAbs := Int.natAbs_pos.mpr hwa
      have hlt : (w a).natAbs < n := by
        rw [hn]
        have h := Nat.mul_lt_mul_of_pos_right hd hpos
        simpa using h
      exact hwa (ih (w a).natAbs hlt w hw a rfl)
  intro v hv a
  exact core (v a).natAbs v hv a rfl

theorem op_injective {A : Type} (d : Nat) (hd : 1 < d)
    (terms : List (Int × (A → A))) (v w : Vec A) (he : op d terms v = op d terms w) : v = w := by
  have hz : ∀ x, (v x - w x) + (d : Int) * weighted terms (fun x => v x - w x) x = 0 := by
    intro x
    have hh := congrFun he x
    unfold op at hh
    rw [weighted_sub, Int.mul_sub]
    omega
  have h := zero_kernel d hd (weighted terms) (weighted_scale terms) (fun x => v x - w x) hz
  funext x
  have hh := h x
  omega

def shift {A : Type} (tau : A → A) (v : Vec A) : Vec A := fun x => v (tau x)

theorem weighted_commute {A : Type} (terms : List (Int × (A → A))) (tau : A → A)
    (hc : ∀ t ∈ terms, ∀ x, tau (t.2 x) = t.2 (tau x)) (v : Vec A) :
    weighted terms (shift tau v) = shift tau (weighted terms v) := by
  funext x
  induction terms with
  | nil => simp [weighted, shift]
  | cons a t ih =>
    have hh := ih (fun b hb => hc b (List.mem_cons_of_mem a hb))
    simp only [weighted, shift, List.map_cons, List.sum_cons] at *
    rw [hc a (by simp) x, hh]

theorem op_commute {A : Type} (d : Nat) (terms : List (Int × (A → A))) (tau : A → A)
    (hc : ∀ t ∈ terms, ∀ x, tau (t.2 x) = t.2 (tau x)) (v : Vec A) :
    op d terms (shift tau v) = shift tau (op d terms v) := by
  funext x
  unfold op shift
  have hh := congrFun (weighted_commute terms tau hc v) x
  change weighted terms (shift tau v) x = weighted terms v (tau x) at hh
  change v (tau x) + (d : Int) * weighted terms (shift tau v) x = v (tau x) + (d : Int) * weighted terms v (tau x)
  rw [hh]

abbrev Layer (A : Type) := Nat × List (Int × (A → A))

def layers {A : Type} (ls : List (Layer A)) (v : Vec A) : Vec A :=
  ls.foldr (fun l w => op l.1 l.2 w) v

theorem layers_injective {A : Type} (ls : List (Layer A))
    (hd : ∀ l ∈ ls, 1 < l.1) (v w : Vec A) (he : layers ls v = layers ls w) : v = w := by
  induction ls with
  | nil => exact he
  | cons l t ih =>
    apply ih (fun m hm => hd m (List.mem_cons_of_mem l hm))
    exact op_injective l.1 (hd l (by simp)) l.2 _ _ he

theorem layers_commute {A : Type} (ls : List (Layer A)) (tau : A → A)
    (hc : ∀ l ∈ ls, ∀ t ∈ l.2, ∀ x, tau (t.2 x) = t.2 (tau x)) (v : Vec A) :
    layers ls (shift tau v) = shift tau (layers ls v) := by
  induction ls with
  | nil => rfl
  | cons l t ih =>
    change op l.1 l.2 (layers t (shift tau v)) = shift tau (op l.1 l.2 (layers t v))
    rw [ih (fun m hm => hc m (List.mem_cons_of_mem l hm))]
    exact op_commute l.1 l.2 tau (hc l (by simp)) _

-- If the initial distribution is not fixed by a translation, a chain
-- of I+d*N operators with d>1 cannot make it translation invariant.
theorem no_invariant_output {A : Type} (ls : List (Layer A)) (tau : A → A)
    (hd : ∀ l ∈ ls, 1 < l.1)
    (hc : ∀ l ∈ ls, ∀ t ∈ l.2, ∀ x, tau (t.2 x) = t.2 (tau x))
    (v : Vec A) (hv : v ≠ shift tau v) : layers ls v ≠ shift tau (layers ls v) := by
  intro he
  apply hv
  apply layers_injective ls hd
  rw [layers_commute ls tau hc]
  exact he

def spike {A : Type} [DecidableEq A] (e : A) : Vec A := fun x => if x = e then 1 else 0

theorem no_uniform_product {A : Type} [DecidableEq A] (ls : List (Layer A)) (tau : A → A)
    (hd : ∀ l ∈ ls, 1 < l.1)
    (hc : ∀ l ∈ ls, ∀ t ∈ l.2, ∀ x, tau (t.2 x) = t.2 (tau x))
    (e : A) (hne : tau e ≠ e) : ¬ ∃ c : Int, ∀ x, layers ls (spike e) x = c := by
  rintro ⟨c, h⟩
  apply no_invariant_output ls tau hd hc (spike e)
  · intro he
    have hh := congrFun he e
    simp [spike, shift, hne] at hh
  · funext x
    unfold shift
    rw [h x, h (tau x)]

end DiagonalOperators65

#print axioms DiagonalOperators65.zero_kernel
#print axioms DiagonalOperators65.op_injective
#print axioms DiagonalOperators65.layers_injective
#print axioms DiagonalOperators65.layers_commute
#print axioms DiagonalOperators65.no_uniform_product
