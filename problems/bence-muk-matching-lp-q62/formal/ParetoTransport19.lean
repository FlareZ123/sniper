import Std

namespace ParetoTransport19

def bit (a : Bool) : Nat := if a then 1 else 0
def charge (a b : Bool) : Nat := bit a + bit b

/-- Two nested masks encode exactly the ternary charge order. -/
theorem maskOrder (a b c d : Bool) :
    charge a b ≤ charge c d ↔
      (bit (a || b) ≤ bit (c || d) ∧ bit (a && b) ≤ bit (c && d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem maskCharge (a b : Bool) :
    charge a b = bit (a || b) + bit (a && b) := by
  cases a <;> cases b <;> decide

def Covers {α : Type} (rel : α → α → Prop) (xs ys : List α) : Prop :=
  ∀ y ∈ ys, ∃ x ∈ xs, rel x y

theorem coversTrans {α : Type} {rel : α → α → Prop}
    (ht : ∀ a b c, rel a b → rel b c → rel a c)
    {xs ys zs : List α} (h₁ : Covers rel xs ys) (h₂ : Covers rel ys zs) :
    Covers rel xs zs := by
  intro z hz
  obtain ⟨y, hy, hyz⟩ := h₂ z hz
  obtain ⟨x, hx, hxy⟩ := h₁ y hy
  exact ⟨x, hx, ht x y z hxy hyz⟩

/-- Keep a dominating incumbent, or insert the new literal option and
erase only those it dominates. -/
def insert {α : Type} (rel : α → α → Bool) (xs : List α) (x : α) : List α :=
  if xs.any (fun y => rel y x) then xs
  else x :: xs.filter (fun y => !(rel x y))

theorem insertSubset {α : Type} (rel : α → α → Bool) (xs : List α) (x z : α)
    (hz : z ∈ insert rel xs x) : z ∈ x :: xs := by
  unfold insert at hz
  split at hz
  next => exact List.mem_cons.mpr (Or.inr hz)
  next =>
    rcases List.mem_cons.mp hz with h | h
    · exact List.mem_cons.mpr (Or.inl h)
    · exact List.mem_cons.mpr (Or.inr (List.mem_filter.mp h).1)

/-- Every option discarded by one update is dominated by a retained
literal option, including the case of equality. -/
theorem insertCovers {α : Type} (rel : α → α → Bool)
    (hr : ∀ z, rel z z = true) (xs : List α) (x : α) :
    Covers (fun a b => rel a b = true) (insert rel xs x) (x :: xs) := by
  intro z hz
  unfold insert
  split
  next h =>
    rcases List.mem_cons.mp hz with hz | hz
    · subst z
      obtain ⟨y, hy, hyx⟩ := List.any_eq_true.mp h
      exact ⟨y, hy, hyx⟩
    · exact ⟨z, hz, hr z⟩
  next =>
    rcases List.mem_cons.mp hz with hz | hz
    · subst z
      exact ⟨x, by simp, hr x⟩
    · by_cases h : rel x z = true
      · exact ⟨x, by simp, h⟩
      · have hf : rel x z = false := by cases e : rel x z <;> simp_all
        have hm : z ∈ xs.filter (fun y => !(rel x y)) :=
          List.mem_filter.mpr ⟨hz, by simp [hf]⟩
        exact ⟨z, List.mem_cons.mpr (Or.inr hm), hr z⟩

theorem pruneDescendant {α : Type} (rel : α → α → Prop)
    (ht : ∀ a b c, rel a b → rel b c → rel a c)
    (inc lb leaf : α) (h₁ : rel inc lb) (h₂ : rel lb leaf) :
    rel inc leaf := ht inc lb leaf h₁ h₂

/-- Each independent earliest lane has no greater cost than a descendant. -/
theorem laneLowerBound {α : Type} (earlier : α → α → Prop)
    (d₁ d₂ : α → Nat) (mono₁ : ∀ a b, earlier a b → d₁ a ≤ d₁ b)
    (mono₂ : ∀ a b, earlier a b → d₂ a ≤ d₂ b)
    (a₀ a b₀ b : α) (ha : earlier a₀ a) (hb : earlier b₀ b) :
    d₁ a₀ + d₂ b₀ ≤ d₁ a + d₂ b :=
  Nat.add_le_add (mono₁ _ _ ha) (mono₂ _ _ hb)

theorem quotaStep (remaining supply : Nat) :
    remaining - min remaining supply + min remaining supply = remaining ∧
    supply - min remaining supply + min remaining supply = supply := by
  have ha := Nat.min_le_left remaining supply
  have hb := Nat.min_le_right remaining supply
  omega

theorem repairVertex (incoming outgoing lost : Nat) (h : incoming = outgoing)
    (hl : lost ≤ incoming) :
    lost ≤ outgoing ∧ incoming - lost = outgoing - lost := by omega

/-- Nonnegative macro overcoverage is safe. -/
theorem coverOne (gain residual covered scale : Nat)
    (hc : scale ≤ residual + covered) :
    scale * gain ≤ residual * gain + covered * gain := by
  have h := Nat.mul_le_mul_right gain hc
  rw [Nat.add_mul] at h
  exact h

theorem coverSum (rows : List (Nat × Nat × Nat × Nat))
    (h : ∀ row ∈ rows, row.2.2.2 ≤ row.2.1 + row.2.2.1) :
    (rows.map fun row => row.2.2.2 * row.1).sum ≤
      (rows.map fun row => row.2.1 * row.1 + row.2.2.1 * row.1).sum := by
  induction rows with
  | nil => simp
  | cons row rest ih =>
    have hrow := coverOne row.1 row.2.1 row.2.2.1 row.2.2.2 (h row (by simp))
    have hrest := ih (fun r hr => h r (by simp [hr]))
    simp only [List.map_cons, List.sum_cons]
    omega

/-- Threshold selector: a repeated lower member cannot be assigned an
early slot if its two copies already exceed the prefix quota. -/
theorem prefixSelector (h p q r : Nat) (hs : p+q+r ≤ h) :
    ¬(2*p>h ∧ 2*q>h) ∧
    ¬(2*p>h ∧ 2*r>h) ∧
    ¬(2*q>h ∧ 2*r>h) ∧
    ¬(3*p>h ∧ 3*q>h ∧ 3*r>h) := by omega

end ParetoTransport19

#print axioms ParetoTransport19.maskOrder
#print axioms ParetoTransport19.maskCharge
#print axioms ParetoTransport19.coversTrans
#print axioms ParetoTransport19.insertSubset
#print axioms ParetoTransport19.insertCovers
#print axioms ParetoTransport19.pruneDescendant
#print axioms ParetoTransport19.laneLowerBound
#print axioms ParetoTransport19.quotaStep
#print axioms ParetoTransport19.repairVertex
#print axioms ParetoTransport19.coverOne
#print axioms ParetoTransport19.coverSum
#print axioms ParetoTransport19.prefixSelector
