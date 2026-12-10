import Std

/-! Pressing-signature reconstruction: arbitrary-field translation rigidity and
    arbitrary-length diagonal completion. No determinant library is assumed. -/
namespace PressingSignature85
open Lean.Grind

section Field
variable {K : Type u} [Field K]

def Period (P : K → Prop) (h : K) : Prop := ∀ x, P (x+h) ↔ P x

theorem period_sub {P : K → Prop} {a b : K}
    (ha : Period P a) (hb : Period P b) : Period P (a-b) := by
  intro x
  have h1 := ha (x-b)
  have h2 := hb (x-b)
  have e1 : x-b+a = x+(a-b) := by grind
  have e2 : x-b+b = x := by grind
  rw [e1] at h1
  rw [e2] at h2
  exact h1.trans h2.symm

theorem period_scale {P : K → Prop} {a h : K} (ha : a ≠ 0)
    (scale : ∀ x, P (a*x) ↔ P x) (hh : Period P h) : Period P (a*h) := by
  intro x
  have e1 : a*(a⁻¹*x) = x := by
    rw [← Semiring.mul_assoc, Field.mul_inv_cancel ha, Semiring.one_mul]
  have e2 : a*(a⁻¹*x+h) = x+a*h := by
    rw [Semiring.left_distrib, e1]
  have hs := scale (a⁻¹*x+h)
  rw [e2] at hs
  have ht := scale (a⁻¹*x)
  rw [e1] at ht
  exact hs.trans ((hh (a⁻¹*x)).trans ht.symm)

/-- Every multiplicative subgroup containing the nonzero squares has trivial
    additive period group, over *any* field, including imperfect fields. -/
theorem positive_no_period (P : K → Prop) (zero : ¬ P 0) (one : P 1)
    (sq : ∀ a : K, a ≠ 0 → P (a*a))
    (scale : ∀ a, P a → ∀ x, P (a*x) ↔ P x)
    (h : K) (hp : Period P h) : h = 0 := by
  apply Classical.byContradiction
  intro hn
  have pa : P (1+h) := (hp 1).mpr one
  have na : 1+h ≠ 0 := by
    intro eq
    exact zero (eq ▸ pa)
  have q := period_sub (period_scale na (scale (1+h) pa) hp) hp
  have e : (1+h)*h-h = h*h := by grind
  rw [e] at q
  have hz : P (0+h*h) := by
    rw [AddCommMonoid.zero_add]
    exact sq h hn
  exact zero ((q 0).mp hz)

/-- Positive-pivot acceptance under all possible additive diagonal shifts
    identifies the underlying pivot exactly. -/
theorem translates_injective (P : K → Prop) (zero : ¬ P 0) (one : P 1)
    (sq : ∀ a : K, a ≠ 0 → P (a*a))
    (scale : ∀ a, P a → ∀ x, P (a*x) ↔ P x)
    (a b : K) (h : ∀ t, P (t+a) ↔ P (t+b)) : a = b := by
  have hp : Period P (a-b) := by
    intro x
    have hx := h (x-b)
    have e1 : x-b+a = x+(a-b) := by grind
    have e2 : x-b+b = x := by grind
    simpa only [e1,e2] using hx
  have hz := positive_no_period P zero one sq scale (a-b) hp
  grind

/-- A nonzero pivot discrepancy can be exposed with one of three explicit
    shifts: 1, -h, -h/(1+h). The third is used only when 1+h is positive. -/
theorem three_test_witness (P : K → Prop) (zero : ¬ P 0) (one : P 1)
    (sq : ∀ a : K, a ≠ 0 → P (a*a))
    (scale : ∀ a, P a → ∀ x, P (a*x) ↔ P x)
    (h : K) (hn : h ≠ 0) :
    (P 1 ∧ ¬ P (1+h)) ∨ (P (-h) ∧ ¬ P (-h+h)) ∨
    (¬ P ((-h)/(1+h)) ∧ P ((-h)/(1+h)+h)) := by
  by_cases ha : P (1+h)
  · by_cases hm : P (-h)
    · right; left
      refine ⟨hm,?_⟩
      have e : -h+h = 0 := by grind
      rw [e]
      exact zero
    · right; right
      have na : 1+h ≠ 0 := by intro e; exact zero (e ▸ ha)
      have e1 : (1+h)*((-h)/(1+h)) = -h := by
        rw [Field.div_eq_mul_inv]
        calc
          (1+h)*(-h*(1+h)⁻¹) = -h*((1+h)*(1+h)⁻¹) := by grind
          _ = -h := by rw [Field.mul_inv_cancel na,Semiring.mul_one]
      have e2 : (1+h)*((-h)/(1+h)+h) = h*h := by
        rw [Semiring.left_distrib,e1]
        grind
      refine ⟨?_,?_⟩
      · intro hp
        have q := (scale (1+h) ha ((-h)/(1+h))).mpr hp
        rw [e1] at q
        exact hm q
      · apply (scale (1+h) ha ((-h)/(1+h)+h)).mp
        rw [e2]
        exact sq h hn
  · exact Or.inl ⟨one,ha⟩

abbrev Mat (K : Type u) (V : Type v) := V → V → K

def OffEq {V : Type v} (A B : Mat K V) : Prop := ∀ i j, i ≠ j → A i j = B i j

def press {V : Type v} (A : Mat K V) (w : V) : Mat K V :=
  fun i j => A i j - A i w * A w j / A w w

def Valid {V : Type v} (P : K → Prop) (A : Mat K V) : List V → Prop
  | [] => True
  | w :: ws => P (A w w) ∧ Valid P (press A w) ws

theorem press_offEq {V : Type v} {A B : Mat K V} (ho : OffEq A B)
    {w : V} (hd : A w w = B w w) : OffEq (press A w) (press B w) := by
  intro i j hij
  have h1 : A i w = B i w := by
    by_cases h : i = w
    · subst i; exact hd
    · exact ho i w h
  have h2 : A w j = B w j := by
    by_cases h : w = j
    · subst j; exact hd
    · exact ho w j h
  simp only [press, ho i j hij,h1,h2,hd]

theorem press_diag_transport {V : Type v} {A B : Mat K V} (ho : OffEq A B)
    {w : V} (hd : A w w = B w w) (i : V) :
    press A w i i - press B w i i = A i i - B i i := by
  have h1 : A i w = B i w := by
    by_cases h : i = w
    · subst i; exact hd
    · exact ho i w h
  have h2 : A w i = B w i := by
    by_cases h : w = i
    · subst i; exact hd
    · exact ho w i h
  simp only [press,h1,h2,hd]
  grind

/-- Legal prefix cannot depend on unpressed diagonal entries. -/
theorem valid_diag_agree {V : Type v} (P : K → Prop) (xs : List V)
    {A B : Mat K V} (ho : OffEq A B) (hd : ∀ i, i ∈ xs → A i i = B i i) :
    Valid P A xs ↔ Valid P B xs := by
  induction xs generalizing A B with
  | nil => simp [Valid]
  | cons w ws ih =>
    have hw := hd w (by simp)
    have ht : ∀ i, i ∈ ws → press A w i i = press B w i i := by
      intro i hi
      have he := press_diag_transport ho hw i
      have hdi := hd i (by simp [hi])
      grind
    simp only [Valid, hw, ih (press_offEq ho hw) ht]

/-- An arbitrary distinct order can always be made legal by choosing pivots
    equal to one, changing only diagonal entries in that order. -/
theorem complete_diagonal {V : Type v} [DecidableEq V] (A : Mat K V) (xs : List V)
    (nd : xs.Nodup) : ∃ B : Mat K V, OffEq A B ∧
      (∀ i, i ∉ xs → A i i = B i i) ∧ Valid (fun t => t = 1) B xs := by
  induction xs generalizing A with
  | nil => exact ⟨A, fun _ _ _ => rfl, fun _ _ => rfl, trivial⟩
  | cons w ws ih =>
    let A0 : Mat K V := fun i j => if i = w ∧ j = w then 1 else A i j
    have hw : A0 w w = 1 := by simp [A0]
    obtain ⟨C,hC,hout,hvalid⟩ := ih (press A0 w) (List.nodup_cons.mp nd).2
    let B : Mat K V := fun i j => if i = j then C i i + A0 i w * A0 w i else A0 i j
    have hcww : C w w = 0 := by
      have hc := hout w (List.nodup_cons.mp nd).1
      simp only [press,hw] at hc
      grind [Field.div_eq_mul_inv, Field.inv_one]
    have hbww : B w w = 1 := by
      simp [B,hcww,hw,AddCommMonoid.zero_add,Semiring.one_mul]
    have hbo : OffEq A0 B := by
      intro i j hn
      simp [B,hn]
    have hp : press B w = C := by
      funext i j
      by_cases hij : i = j
      · subst j
        have e1 : B i w = A0 i w := by
          by_cases h : i = w
          · subst i; rw [hbww,hw]
          · exact (hbo i w h).symm
        have e2 : B w i = A0 w i := by
          by_cases h : w = i
          · subst i; rw [hbww,hw]
          · exact (hbo w i h).symm
        simp only [press,hbww,e1,e2,B,ite_eq_left rfl]
        grind [Field.div_eq_mul_inv, Field.inv_one]
      · exact (press_offEq hbo (hw.trans hbww.symm) i j hij).symm.trans (hC i j hij)
    refine ⟨B, ?_, ?_, ?_⟩
    · intro i j hij
      rw [← hbo i j hij]
      have hn : ¬ (i = w ∧ j = w) := by grind
      simp [A0,hn]
    · intro i hi
      have hiw : i ≠ w := fun he => hi (by simp [he])
      have hit : i ∉ ws := fun hm => hi (by simp [hm])
      have hci := hout i hit
      simp only [press,hw] at hci
      simp only [B,ite_eq_left rfl]
      have hae : A0 i i = A i i := by simp [A0,hiw]
      grind [Field.div_eq_mul_inv, Field.inv_one]
    · exact ⟨hbww, hp.symm ▸ hvalid⟩

/-- If all chosen pivots are one, legal diagonal choices are unique on the
    given order. This does not assume symmetric matrices or a determinant. -/
theorem unique_unit_diagonal {V : Type v} (xs : List V) {A B : Mat K V}
    (ho : OffEq A B) (ha : Valid (fun t => t = 1) A xs)
    (hb : Valid (fun t => t = 1) B xs) : ∀ i, i ∈ xs → A i i = B i i := by
  induction xs generalizing A B with
  | nil => simp
  | cons w ws ih =>
    have hw : A w w = B w w := ha.1.trans hb.1.symm
    have ht := ih (press_offEq ho hw) ha.2 hb.2
    intro i hi
    rcases List.mem_cons.mp hi with rfl | hi
    · exact hw
    · have h := press_diag_transport ho hw i
      have ht' := ht i hi
      grind

/-- The diagonal changes are deliberately additive, so the same changes can
    be used when comparing two different off-diagonal matrices. -/
def addDiag {V : Type v} [DecidableEq V] (A : Mat K V) (d : V → K) : Mat K V :=
  fun i j => if i = j then A i j + d i else A i j

theorem addDiag_offEq {V : Type v} [DecidableEq V] (A : Mat K V) (d : V → K) :
    OffEq A (addDiag A d) := by
  intro i j h
  simp [addDiag,h]

theorem press_addDiag {V : Type v} [DecidableEq V] (A : Mat K V) (d : V → K)
    (w : V) (hw : d w = 0) : press (addDiag A d) w = addDiag (press A w) d := by
  funext i j
  have h1 : addDiag A d i w = A i w := by
    by_cases h : i = w <;> simp [addDiag,h,hw,Semiring.add_zero]
  have h2 : addDiag A d w j = A w j := by
    by_cases h : w = j
    · subst j; simp [addDiag,hw,Semiring.add_zero]
    · simp [addDiag,h]
  have h3 : addDiag A d w w = A w w := by simp [addDiag,hw,Semiring.add_zero]
  simp only [press,h1,h2,h3]
  by_cases h : i = j
  · subst j
    simp only [addDiag,press]
    simp
    grind
  · simp [addDiag,h,press]

def pressList {V : Type v} (A : Mat K V) : List V → Mat K V
  | [] => A
  | w :: ws => pressList (press A w) ws

theorem pressList_addDiag {V : Type v} [DecidableEq V] (A : Mat K V) (d : V → K)
    (xs : List V) (hd : ∀ i, i ∈ xs → d i = 0) :
    pressList (addDiag A d) xs = addDiag (pressList A xs) d := by
  induction xs generalizing A with
  | nil => rfl
  | cons w ws ih =>
    simp only [pressList,press_addDiag A d w (hd w (by simp))]
    exact ih (press A w) (fun i hi => hd i (by simp [hi]))

theorem valid_append {V : Type v} (P : K → Prop) (A : Mat K V) (xs ys : List V) :
    Valid P A (xs ++ ys) ↔ Valid P A xs ∧ Valid P (pressList A xs) ys := by
  induction xs generalizing A with
  | nil => simp [Valid,pressList]
  | cons w ws ih => simp [Valid,pressList,ih,and_assoc]

theorem unit_is_valid {V : Type v} (P : K → Prop) (h1 : P 1) (A : Mat K V)
    (xs : List V) (h : Valid (fun t => t = 1) A xs) : Valid P A xs := by
  induction xs generalizing A with
  | nil => trivial
  | cons w ws ih => exact ⟨h.1.symm ▸ h1, ih (press A w) h.2⟩

/-- A legal prefix always admits a completion along any disjoint distinct
    suffix, modifying only suffix diagonals. -/
theorem extend_prefix {V : Type v} [DecidableEq V] (P : K → Prop) (h1 : P 1)
    (A : Mat K V) (xs ys : List V) (hy : ys.Nodup)
    (disj : ∀ i, i ∈ xs → i ∉ ys) (hv : Valid P A xs) :
    ∃ d : V → K, (∀ i, i ∉ ys → d i = 0) ∧ Valid P (addDiag A d) (xs++ys) := by
  let R := pressList A xs
  obtain ⟨C,hC,hout,hvalid⟩ := complete_diagonal R ys hy
  let d : V → K := fun i => C i i - R i i
  have hd : ∀ i, i ∉ ys → d i = 0 := by
    intro i hi
    have e := hout i hi
    simp only [d]
    grind
  have hzero : ∀ i, i ∈ xs → d i = 0 := fun i hi => hd i (disj i hi)
  have hR : addDiag R d = C := by
    funext i j
    by_cases he : i = j
    · subst j
      simp only [addDiag,d]
      simp
      grind
    · simp [addDiag,he,hC i j he]
  refine ⟨d,hd,(valid_append P (addDiag A d) xs ys).mpr ⟨?_,?_⟩⟩
  · apply (valid_diag_agree P xs (addDiag_offEq A d) _).mp hv
    intro i hi
    simp [addDiag,hzero i hi,Semiring.add_zero]
  · rw [pressList_addDiag A d xs hzero]
    change Valid P (addDiag R d) ys
    rw [hR]
    exact unit_is_valid P h1 C ys hvalid

/-- Equality of full-order acceptance for every common diagonal change
    forces equality of acceptance for every prefix of that order. -/
theorem full_to_prefix {V : Type v} [DecidableEq V] (P : K → Prop) (h1 : P 1)
    (A B : Mat K V) (xs ys : List V) (hy : ys.Nodup)
    (disj : ∀ i, i ∈ xs → i ∉ ys)
    (hfull : ∀ d, Valid P (addDiag A d) (xs++ys) ↔ Valid P (addDiag B d) (xs++ys)) :
    Valid P A xs ↔ Valid P B xs := by
  constructor
  · intro hA
    obtain ⟨d,hd,hav⟩ := extend_prefix P h1 A xs ys hy disj hA
    have hb := ((valid_append P (addDiag B d) xs ys).mp ((hfull d).mp hav)).1
    apply (valid_diag_agree P xs (addDiag_offEq B d) _).mpr hb
    intro i hi
    simp [addDiag,hd i (disj i hi),Semiring.add_zero]
  · intro hB
    obtain ⟨d,hd,hbv⟩ := extend_prefix P h1 B xs ys hy disj hB
    have ha := ((valid_append P (addDiag A d) xs ys).mp ((hfull d).mpr hbv)).1
    apply (valid_diag_agree P xs (addDiag_offEq A d) _).mpr ha
    intro i hi
    simp [addDiag,hd i (disj i hi),Semiring.add_zero]

/-- Recover the next *value* (not just legality) from prefix-signature
    equality. Together with full_to_prefix this is the central bridge of
    the principal-minor reconstruction argument. -/
theorem next_pivot_eq {V : Type v} [DecidableEq V] (P : K → Prop)
    (zero : ¬ P 0) (one : P 1) (sq : ∀ a : K, a ≠ 0 → P (a*a))
    (scale : ∀ a, P a → ∀ x, P (a*x) ↔ P x)
    (A B : Mat K V) (xs : List V) (w : V) (hw : w ∉ xs)
    (ha : Valid P A xs) (hb : Valid P B xs)
    (h : ∀ d, Valid P (addDiag A d) (xs++[w]) ↔ Valid P (addDiag B d) (xs++[w])) :
    pressList A xs w w = pressList B xs w w := by
  apply translates_injective P zero one sq scale
  intro t
  let d : V → K := fun i => if i = w then t else 0
  have hd : ∀ i, i ∈ xs → d i = 0 := by
    intro i hi
    have hn : i ≠ w := fun he => hw (he ▸ hi)
    simp [d,hn]
  have hva : Valid P (addDiag A d) xs := by
    apply (valid_diag_agree P xs (addDiag_offEq A d) _).mp ha
    intro i hi
    simp [addDiag,hd i hi,Semiring.add_zero]
  have hvb : Valid P (addDiag B d) xs := by
    apply (valid_diag_agree P xs (addDiag_offEq B d) _).mp hb
    intro i hi
    simp [addDiag,hd i hi,Semiring.add_zero]
  have hh := h d
  rw [valid_append,valid_append,pressList_addDiag A d xs hd,pressList_addDiag B d xs hd] at hh
  simp only [hva,hvb,true_and,Valid,and_true,addDiag,ite_eq_left rfl,d] at hh
  simpa [Semiring.add_comm] using hh

#print axioms positive_no_period
#print axioms translates_injective
#print axioms three_test_witness
#print axioms valid_diag_agree
#print axioms complete_diagonal
#print axioms unique_unit_diagonal
#print axioms pressList_addDiag
#print axioms extend_prefix
#print axioms full_to_prefix
#print axioms next_pivot_eq
end Field
end PressingSignature85
