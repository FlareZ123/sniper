import Std

/-! Abstract finite-row geometry behind the witness-packing reductions.
The hypotheses encode simple rank-three line intersection and disjoint source rows.
No claim that the full exchange-path theorem is formalized here. -/
namespace WitnessPacking38

private theorem otherTwo : ∀ p : Fin 3, ∃ a b : Fin 3, a ≠ p ∧ b ≠ p ∧ a ≠ b := by
  decide

private theorem pairsIntersect : ∀ a b c d : Fin 3, a ≠ b → c ≠ d →
    ∃ e : Fin 3, (e = a ∨ e = b) ∧ (e = c ∨ e = d) := by
  decide

private theorem noFour : ∀ a b c d : Fin 3, a ≠ b → c ≠ d →
    a ≠ c → a ≠ d → b ≠ c → b ≠ d → False := by
  intro a b c d hab hcd hac had hbc hbd
  have ab : a.val ≠ b.val := fun h => hab (Fin.ext h)
  have cd : c.val ≠ d.val := fun h => hcd (Fin.ext h)
  have ac : a.val ≠ c.val := fun h => hac (Fin.ext h)
  have ad : a.val ≠ d.val := fun h => had (Fin.ext h)
  have bc : b.val ≠ c.val := fun h => hbc (Fin.ext h)
  have bd : b.val ≠ d.val := fun h => hbd (Fin.ext h)
  omega

variable {Row Point Line : Type}
variable (x : Row → Fin 3 → Point) (onLine : Line → Point → Prop)

/-- The labels of distinct rows, and distinct labels in a row, are all distinct. -/
def RowInjective : Prop := Function.Injective (fun t : Row × Fin 3 => x t.1 t.2)

/-- Two distinct common points determine the same actual line. -/
def UniqueLine : Prop := ∀ L H : Line, ∀ p q : Point,
    p ≠ q → onLine L p → onLine L q → onLine H p → onLine H q → L = H

/-- An outsider label of a paired source row on L. -/
def Outsider (L : Line) (p : Point) : Prop :=
  ∃ i : Row, ∃ a : Fin 3, x i a = p ∧
    ¬ onLine L p ∧ ∀ b : Fin 3, b ≠ a → onLine L (x i b)

/-- A row has a pair of its labels on an actual line. -/
def Paired (L : Line) (i : Row) : Prop :=
  ∃ a b : Fin 3, a ≠ b ∧ onLine L (x i a) ∧ onLine L (x i b)

/-- A point can be the outsider of a paired source row on at most one line. -/
theorem outsider_line_unique (hx : RowInjective x) (hL : UniqueLine onLine)
    {L H : Line} {p : Point} (u : Outsider x onLine L p) (v : Outsider x onLine H p) : L = H := by
  obtain ⟨i, a, ha, _, h1⟩ := u
  obtain ⟨j, b, hb, _, h2⟩ := v
  have eq : (i, a) = (j, b) := hx (ha.trans hb.symm)
  cases eq
  obtain ⟨c, d, hc, hd, hcd⟩ := otherTwo a
  have hpoint : x i c ≠ x i d := by
    intro eq
    have e : (i, c) = (i, d) := hx eq
    exact hcd (congrArg Prod.snd e)
  exact hL L H (x i c) (x i d) hpoint (h1 c hc) (h1 d hd) (h2 c hc) (h2 d hd)

/-- Distinct actual lines cannot both pair two distinct source rows. -/
theorem common_paired_rows_unique (hx : RowInjective x) (hL : UniqueLine onLine)
    {L H : Line} {i j : Row} (hij : i ≠ j)
    (a : Paired x onLine L i) (b : Paired x onLine H i)
    (c : Paired x onLine L j) (d : Paired x onLine H j) : L = H := by
  have common : ∀ r : Row, Paired x onLine L r → Paired x onLine H r →
      ∃ t : Fin 3, onLine L (x r t) ∧ onLine H (x r t) := by
    intro r pr qr
    obtain ⟨u, v, huv, hlu, hlv⟩ := pr
    obtain ⟨w, z, hwz, hhw, hhz⟩ := qr
    obtain ⟨t, ht1, ht2⟩ := pairsIntersect u v w z huv hwz
    exact ⟨t, ht1.elim (fun h => h ▸ hlu) (fun h => h ▸ hlv),
      ht2.elim (fun h => h ▸ hhw) (fun h => h ▸ hhz)⟩
  obtain ⟨u, hlu, hhu⟩ := common i a b
  obtain ⟨v, hlv, hhv⟩ := common j c d
  have hpoint : x i u ≠ x j v := by
    intro eq
    have e : (i, u) = (j, v) := hx eq
    exact hij (congrArg Prod.fst e)
  exact hL L H _ _ hpoint hlu hlv hhu hhv

/-- A witness supplies two distinct outsider labels in a three-label target. -/
def Demands (target : Fin 3 → Point) (L : Line) : Prop :=
  ∃ a b : Fin 3, a ≠ b ∧ Outsider x onLine L (target a) ∧ Outsider x onLine L (target b)

/-- The witness line at an indexed target is unique, even without a line cap. -/
theorem witness_line_unique (hx : RowInjective x) (hL : UniqueLine onLine)
    (target : Fin 3 → Point) {L H : Line}
    (a : Demands x onLine target L) (b : Demands x onLine target H) : L = H := by
  obtain ⟨u, v, huv, hu, hv⟩ := a
  obtain ⟨w, z, hwz, hw, hz⟩ := b
  classical
  by_cases hn : L = H
  · exact hn
  exfalso
  have disj : ∀ s t : Fin 3, Outsider x onLine L (target s) →
      Outsider x onLine H (target t) → s ≠ t := by
    intro s t hs ht eq
    subst t
    exact hn (outsider_line_unique x onLine hx hL hs ht)
  exact noFour u v w z huv hwz (disj u w hu hw) (disj u z hu hz)
    (disj v w hv hw) (disj v z hv hz)

/-- All single-center selected lines use exactly three row-pair slots when
    their total is at most three times the number of selected lines. -/
theorem single_center_saturation (qs : List Nat)
    (hmin : ∀ q ∈ qs, 3 ≤ q) (hs : qs.sum ≤ 3 * qs.length) :
    ∀ q ∈ qs, q = 3 := by
  have lower : ∀ l : List Nat, (∀ q ∈ l, 3 ≤ q) → 3 * l.length ≤ l.sum := by
    intro l
    induction l with
    | nil => simp
    | cons h t ih =>
      intro hm
      have hh := hm h (by simp)
      have ht : ∀ q ∈ t, 3 ≤ q := by
        intro q hq
        exact hm q (by simp [hq])
      have hh2 := ih ht
      simp only [List.length_cons, List.sum_cons]
      omega
  induction qs with
  | nil => simp
  | cons a t ih =>
    have ha := hmin a (by simp)
    have ht : ∀ q ∈ t, 3 ≤ q := by
      intro q hq
      exact hmin q (by simp [hq])
    have htl := lower t ht
    simp only [List.length_cons, List.sum_cons] at hs
    have hae : a = 3 := by omega
    have hts : t.sum ≤ 3 * t.length := by omega
    intro q hq
    rcases List.mem_cons.mp hq with h | h
    · exact h.trans hae
    · exact ih ht hts q h

/-- At cap eight a multi-center witness has four paired rows and two centers. -/
theorem cap8_double_center (q w : Nat) (hq : 2*q ≤ 8) (hw : 2*w ≤ q)
    (hm : 2 ≤ w) : q = 4 ∧ w = 2 := by omega

/-- The two centers of a saturated four-outsider pool must demand one another's
    outsiders (normalized as labels 0 and 1). -/
theorem reciprocal_four_pool : ∀ a b c d : Fin 4,
    a ≠ b → c ≠ d → a ≠ c → a ≠ d → b ≠ c → b ≠ d →
    a ≠ 0 → b ≠ 0 → c ≠ 1 → d ≠ 1 →
    (a = 1 ∨ b = 1) ∧ (c = 0 ∨ d = 0) := by
  decide

end WitnessPacking38
