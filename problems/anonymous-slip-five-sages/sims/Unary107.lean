import Std.Tactic

theorem threshold_eq_iff (n a b : Nat) (ha : a ≤ n) (hb : b ≤ n) :
    (∀ k : Nat, 1 ≤ k → k ≤ n → (k ≤ a ↔ k ≤ b)) ↔ a = b := by
  constructor
  · intro h
    rcases Nat.lt_trichotomy a b with hl | he | hl
    · have h' := (h b (by omega) hb).mpr (Nat.le_refl b)
      omega
    · exact he
    · have h' := (h a (by omega) ha).mp (Nat.le_refl a)
      omega
  · intro h
    subst b
    simp

theorem hist_two_coordinate (n a b c x y z : Nat)
    (h₁ : a+b+c=n) (h₂ : x+y+z=n) :
    (a=x ∧ b=y) ↔ (a=x ∧ b=y ∧ c=z) := by
  constructor
  · rintro ⟨rfl,rfl⟩
    exact ⟨rfl,rfl,by omega⟩
  · rintro ⟨ha,hb,_⟩
    exact ⟨ha,hb⟩

theorem unary_hist_eq (n a b c x y z : Nat)
    (h₁ : a+b+c=n) (h₂ : x+y+z=n) :
    ((∀ k : Nat, 1 ≤ k → k ≤ n → (k ≤ a ↔ k ≤ x)) ∧
     (∀ k : Nat, 1 ≤ k → k ≤ n → (k ≤ b ↔ k ≤ y))) ↔
    (a=x ∧ b=y ∧ c=z) := by
  rw [threshold_eq_iff n a x (by omega) (by omega),
      threshold_eq_iff n b y (by omega) (by omega)]
  exact hist_two_coordinate n a b c x y z h₁ h₂

theorem boundary_count (n a m : Nat) (ha : a ≤ n) (hm : m ≤ n) :
    ((0 < m → m ≤ a) ∧ (m < n → ¬ m+1 ≤ a)) ↔ a=m := by
  constructor
  · rintro ⟨hl,hu⟩
    by_cases h : m=0
    · by_cases h' : m=n
      · omega
      · have hh := hu (by omega)
        omega
    · have hh := hl (by omega)
      by_cases h' : m=n
      · omega
      · have hh' := hu (by omega)
        omega
  · intro h
    subst m
    constructor <;> omega

theorem selector_union {ι α : Type} (core : ι → α → Prop) (sat : α → Prop) :
    (∃ sel : ι → Prop, (∃ i, sel i) ∧
       (∀ i, sel i → ∀ l, core i l → sat l)) ↔
    (∃ i, ∀ l, core i l → sat l) := by
  constructor
  · rintro ⟨sel,⟨i,hi⟩,hs⟩
    exact ⟨i,hs i hi⟩
  · rintro ⟨i,hi⟩
    refine ⟨fun j => j=i, ⟨i,rfl⟩, ?_⟩
    intro j hj l hl
    subst j
    exact hi l hl

#print axioms threshold_eq_iff
#print axioms hist_two_coordinate
#print axioms unary_hist_eq
#print axioms boundary_count
#print axioms selector_union
