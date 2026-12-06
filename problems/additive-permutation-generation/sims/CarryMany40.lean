import Std

namespace CarryMany40

abbrev Row := Fin 3 → Int
abbrev Matching := Row → Prop

def InI (r x : Int) : Prop := -r ≤ x ∧ x ≤ r

def Perfect (r : Int) (P : Matching) : Prop :=
  (∀ a, P a → ∀ j, InI r (a j)) ∧
  (∀ j x, InI r x → ∃ a, P a ∧ a j = x ∧
    ∀ b, P b → b j = x → b = a)

def ZeroSum (a : Row) : Prop := a 0 + a 1 + a 2 = 0

def triple (a b c : Int) : Row := fun j => if j = 0 then a else if j = 1 then b else c

def Digits := Fin 17 → Fin 3 → Int → Int

def DigitPerfect (r : Int) (D : Digits) : Prop :=
  (∀ i j x, InI r x → InI 8 (D i j x)) ∧
  (∀ j x d, InI r x → InI 8 d → ∃ i, D i j x = d ∧
    ∀ k, D k j x = d → k = i)

def encode (r : Int) (D : Digits) (i : Fin 17) (a : Row) : Row :=
  fun j => a j + (2*r+1) * D i j (a j)

def Lift (r : Int) (D : Digits) (M : Fin 17 → Matching) : Matching :=
  fun b => ∃ i a, M i a ∧ b = encode r D i a

theorem balanced_bounds (r x d : Int) (hr : 0 ≤ r)
    (hx : InI r x) (hd : InI 8 d) : InI (17*r+8) (x+(2*r+1)*d) := by
  unfold InI at *
  have hn : 0 ≤ 2*r+1 := by omega
  have h1 := Int.mul_le_mul_of_nonneg_left hd.1 hn
  have h2 := Int.mul_le_mul_of_nonneg_left hd.2 hn
  omega

theorem balanced_unique (r x y d e : Int) (hr : 0 ≤ r)
    (hx : InI r x) (hy : InI r y)
    (h : x+(2*r+1)*d = y+(2*r+1)*e) : x = y ∧ d = e := by
  unfold InI at *
  have hn : 0 ≤ 2*r+1 := by omega
  have hde : d = e := by
    by_cases hc : d = e
    · exact hc
    exfalso
    have ht : d + 1 ≤ e ∨ e + 1 ≤ d := by omega
    rcases ht with ht|ht
    · have hp := Int.mul_le_mul_of_nonneg_left ht hn
      rw [Int.mul_add,Int.mul_one] at hp
      omega
    · have hp := Int.mul_le_mul_of_nonneg_left ht hn
      rw [Int.mul_add,Int.mul_one] at hp
      omega
  subst e
  exact ⟨by omega,rfl⟩

theorem balanced_cover (r y : Int) (_hr : 0 ≤ r) (hy : InI (17*r+8) y) :
    ∃ x d, InI r x ∧ InI 8 d ∧ y = x+(2*r+1)*d := by
  unfold InI at *
  by_cases h0 : y ≤ r+(2*r+1)*(-8)
  · refine ⟨y-(2*r+1)*(-8), -8, ?_, ?_, ?_⟩ <;> omega
  by_cases h1 : y ≤ r+(2*r+1)*(-7)
  · refine ⟨y-(2*r+1)*(-7), -7, ?_, ?_, ?_⟩ <;> omega
  by_cases h2 : y ≤ r+(2*r+1)*(-6)
  · refine ⟨y-(2*r+1)*(-6), -6, ?_, ?_, ?_⟩ <;> omega
  by_cases h3 : y ≤ r+(2*r+1)*(-5)
  · refine ⟨y-(2*r+1)*(-5), -5, ?_, ?_, ?_⟩ <;> omega
  by_cases h4 : y ≤ r+(2*r+1)*(-4)
  · refine ⟨y-(2*r+1)*(-4), -4, ?_, ?_, ?_⟩ <;> omega
  by_cases h5 : y ≤ r+(2*r+1)*(-3)
  · refine ⟨y-(2*r+1)*(-3), -3, ?_, ?_, ?_⟩ <;> omega
  by_cases h6 : y ≤ r+(2*r+1)*(-2)
  · refine ⟨y-(2*r+1)*(-2), -2, ?_, ?_, ?_⟩ <;> omega
  by_cases h7 : y ≤ r+(2*r+1)*(-1)
  · refine ⟨y-(2*r+1)*(-1), -1, ?_, ?_, ?_⟩ <;> omega
  by_cases h8 : y ≤ r+(2*r+1)*(0)
  · refine ⟨y-(2*r+1)*(0), 0, ?_, ?_, ?_⟩ <;> omega
  by_cases h9 : y ≤ r+(2*r+1)*(1)
  · refine ⟨y-(2*r+1)*(1), 1, ?_, ?_, ?_⟩ <;> omega
  by_cases h10 : y ≤ r+(2*r+1)*(2)
  · refine ⟨y-(2*r+1)*(2), 2, ?_, ?_, ?_⟩ <;> omega
  by_cases h11 : y ≤ r+(2*r+1)*(3)
  · refine ⟨y-(2*r+1)*(3), 3, ?_, ?_, ?_⟩ <;> omega
  by_cases h12 : y ≤ r+(2*r+1)*(4)
  · refine ⟨y-(2*r+1)*(4), 4, ?_, ?_, ?_⟩ <;> omega
  by_cases h13 : y ≤ r+(2*r+1)*(5)
  · refine ⟨y-(2*r+1)*(5), 5, ?_, ?_, ?_⟩ <;> omega
  by_cases h14 : y ≤ r+(2*r+1)*(6)
  · refine ⟨y-(2*r+1)*(6), 6, ?_, ?_, ?_⟩ <;> omega
  by_cases h15 : y ≤ r+(2*r+1)*(7)
  · refine ⟨y-(2*r+1)*(7), 7, ?_, ?_, ?_⟩ <;> omega
  · refine ⟨y-(2*r+1)*8, 8, ?_, ?_, ?_⟩ <;> omega

theorem encode_injective (r : Int) (hr : 0 ≤ r) (D : Digits)
    (hD : DigitPerfect r D) (i k : Fin 17) (a b : Row)
    (ha : ∀ j, InI r (a j)) (hb : ∀ j, InI r (b j))
    (he : encode r D i a = encode r D k b) : i = k ∧ a = b := by
  have hh (j : Fin 3) : a j = b j ∧ D i j (a j) = D k j (b j) :=
    balanced_unique r _ _ _ _ hr (ha j) (hb j) (congrFun he j)
  have hab : a = b := funext (fun j => (hh j).1)
  subst b
  obtain ⟨l, hl, hu⟩ := hD.2 0 (a 0) (D i 0 (a 0)) (ha 0) (hD.1 i 0 _ (ha 0))
  exact ⟨(hu i rfl).trans (hu k (hh 0).2.symm).symm, rfl⟩

theorem lift_perfect (r : Int) (hr : 0 ≤ r) (D : Digits) (M : Fin 17 → Matching)
    (hD : DigitPerfect r D) (hM : ∀ i, Perfect r (M i)) : Perfect (17*r+8) (Lift r D M) := by
  constructor
  · intro b hb j
    obtain ⟨i,a,ha,rfl⟩ := hb
    exact balanced_bounds r _ _ hr ((hM i).1 a ha j) (hD.1 i j _ ((hM i).1 a ha j))
  · intro j y hy
    obtain ⟨x,d,hx,hd,hy⟩ := balanced_cover r y hr hy
    obtain ⟨i,hi,hiu⟩ := hD.2 j x d hx hd
    obtain ⟨a,ha,hax,hau⟩ := (hM i).2 j x hx
    refine ⟨encode r D i a, ⟨i,a,ha,rfl⟩, ?_, ?_⟩
    · simp [encode, hax, hi, hy]
    · intro b hb hby
      obtain ⟨k,c,hc,rfl⟩ := hb
      have hh : c j + (2*r+1)*D k j (c j) = x+(2*r+1)*d := hby.trans hy
      obtain ⟨hcx,hcd⟩ := balanced_unique r _ _ _ _ hr ((hM k).1 c hc j) hx hh
      rw [hcx] at hcd
      have hki := hiu k hcd
      subst k
      have hca := hau c hc hcx
      subst c
      rfl

theorem lift_zero (r : Int) (D : Digits) (M : Fin 17 → Matching)
    (h : ∀ i a, M i a →
      a 0 + a 1 + a 2 + (2*r+1)*(D i 0 (a 0)+D i 1 (a 1)+D i 2 (a 2)) = 0) :
    ∀ b, Lift r D M b → ZeroSum b := by
  intro b hb
  obtain ⟨i,a,ha,rfl⟩ := hb
  unfold ZeroSum encode
  have hh := h i a ha
  simp only [Int.mul_add] at hh
  omega

theorem recover (r : Int) (hr : 0 ≤ r) (D : Digits) (M N : Fin 17 → Matching)
    (hD : DigitPerfect r D) (hM : ∀ i, Perfect r (M i)) (hN : ∀ i, Perfect r (N i))
    (h : ∀ b, Lift r D M b ↔ Lift r D N b) : ∀ i a, M i a ↔ N i a := by
  intro i a
  constructor
  · intro ha
    obtain ⟨k,b,hb,he⟩ := (h (encode r D i a)).mp ⟨i,a,ha,rfl⟩
    obtain ⟨hik,hab⟩ := encode_injective r hr D hD i k a b ((hM i).1 a ha) ((hN k).1 b hb) he
    subst k; subst b; exact hb
  · intro ha
    obtain ⟨k,b,hb,he⟩ := (h (encode r D i a)).mpr ⟨i,a,ha,rfl⟩
    obtain ⟨hik,hab⟩ := encode_injective r hr D hD i k a b ((hN i).1 a ha) ((hM k).1 b hb) he
    subst k; subst b; exact hb

def offsets : Fin 17 → Row := fun i =>
  ([triple (-7) 1 6, triple (-6) (-1) 7, triple (-5) 2 3,
    triple (-4) 3 1, triple 4 (-6) 2, triple 2 (-7) 5,
    triple 3 4 (-7), triple 1 (-5) 4, triple (-3) 5 (-2),
    triple (-2) 6 (-4), triple (-1) 7 (-6), triple 6 (-3) (-3),
    triple 5 (-4) (-1), triple 7 (-2) (-5)] : List Row).getD i.val (triple 0 0 0)

def perm (t : Fin 7) (j : Fin 3) : Fin 3 :=
  (([([0,1,2] : List (Fin 3)), [0,2,1], [1,0,2], [1,2,0], [2,0,1], [2,1,0]] : List (List (Fin 3))).getD (t.val-1) [0,1,2]).getD j.val 0

def rowType (t : Fin 7) : Row :=
  if t = 0 then triple 0 0 0 else fun j => triple 1 0 (-1) (perm t j)

def zeroTail : Nat → Row := fun i =>
  ([triple (-8) 0 8, triple 0 8 (-8), triple 8 (-8) 0] : List Row).getD i (triple 0 0 0)

def nonzeroTail : Nat → Row := fun i =>
  ([triple (-7) 8 (-1), triple 1 (-8) 7, triple (-8) 0 8] : List Row).getD i (triple 0 0 0)

def template (t : Fin 7) (i : Fin 17) (j : Fin 3) : Int :=
  if i.val < 14 then offsets i j + rowType t j
  else if t = 0 then zeroTail (i.val-14) j
  else nonzeroTail (i.val-14) (perm t j)

set_option maxRecDepth 20000
set_option maxHeartbeats 0

theorem offset_zero : ∀ i : Fin 17, ZeroSum (offsets i) := by unfold ZeroSum; decide

theorem template_bound : ∀ t i j, InI 8 (template t i j) := by unfold InI; decide

theorem template_zero : ∀ t i, ZeroSum (template t i) := by unfold ZeroSum; decide

theorem template_inj : ∀ t j i k, template t i j = template t k j → i = k := by decide

theorem template_range : ∀ t j (d : Fin 17), ∃ i, template t i j = (Int.ofNat d.val)-8 := by decide

theorem template_translate (t : Fin 7) (i : Fin 17) (j : Fin 3) (hi : i.val < 14) :
    template t i j = offsets i j + rowType t j := by simp [template, hi]

def digitsFrom (S : Fin 3 → Int → Fin 7) : Digits := fun i j x => template (S j x) i j

theorem digit_template (r : Int) (S : Fin 3 → Int → Fin 7) : DigitPerfect r (digitsFrom S) := by
  constructor
  · intro i j x hx; exact template_bound (S j x) i j
  · intro j x d hx hd
    have hb : 0 ≤ d+8 ∧ d+8 < 17 := by unfold InI at hd; omega
    let k : Fin 17 := ⟨(d+8).toNat, by omega⟩
    obtain ⟨i,hi⟩ := template_range (S j x) j k
    have hk : (Int.ofNat k.val)-8 = d := by dsimp [k]; omega
    rw [hk] at hi
    refine ⟨i,hi,?_⟩
    intro l hl
    exact template_inj (S j x) j l i (hl.trans hi.symm)

-- Fourteen modular slots and three literal slots, for arbitrary inner radius.
-- The modular slots use the same labelwise integral rounding, not the same input.
theorem many_carry_lift (r : Int) (hr : 0 ≤ r) (S : Fin 3 → Int → Fin 7)
    (M : Fin 17 → Matching) (hM : ∀ i, Perfect r (M i))
    (hH : ∀ i a, i.val < 14 → M i a → a 0 + a 1 + a 2 + (2*r+1)*
      (rowType (S 0 (a 0)) 0 + rowType (S 1 (a 1)) 1 + rowType (S 2 (a 2)) 2) = 0)
    (hK : ∀ i a, 14 ≤ i.val → M i a → ZeroSum a ∧
      S 0 (a 0) = S 1 (a 1) ∧ S 1 (a 1) = S 2 (a 2)) :
    Perfect (17*r+8) (Lift r (digitsFrom S) M) ∧
    (∀ b, Lift r (digitsFrom S) M b → ZeroSum b) := by
  refine ⟨lift_perfect r hr _ M (digit_template r S) hM, lift_zero r _ M ?_⟩
  intro i a ha
  by_cases hi : i.val < 14
  · have hh := hH i a hi ha
    have ho := offset_zero i
    unfold ZeroSum at ho
    unfold digitsFrom
    rw [template_translate _ _ _ hi, template_translate _ _ _ hi, template_translate _ _ _ hi]
    have he : offsets i 0 + rowType (S 0 (a 0)) 0 + (offsets i 1 + rowType (S 1 (a 1)) 1) +
      (offsets i 2 + rowType (S 2 (a 2)) 2) =
      rowType (S 0 (a 0)) 0 + rowType (S 1 (a 1)) 1 + rowType (S 2 (a 2)) 2 := by omega
    rw [he]; exact hh
  · obtain ⟨hz,h01,h12⟩ := hK i a (by omega) ha
    unfold digitsFrom
    rw [← h12, ← h01]
    have ht := template_zero (S 0 (a 0)) i
    unfold ZeroSum at hz ht
    rw [hz,ht,Int.mul_zero,Int.zero_add]

theorem many_carry_recover (r : Int) (hr : 0 ≤ r) (S : Fin 3 → Int → Fin 7)
    (M N : Fin 17 → Matching) (hM : ∀ i, Perfect r (M i)) (hN : ∀ i, Perfect r (N i))
    (h : ∀ b, Lift r (digitsFrom S) M b ↔ Lift r (digitsFrom S) N b) :
    ∀ i a, M i a ↔ N i a := recover r hr _ M N (digit_template r S) hM hN h

#print axioms offset_zero
#print axioms template_bound
#print axioms template_zero
#print axioms template_inj
#print axioms template_range
#print axioms template_translate
#print axioms balanced_bounds
#print axioms balanced_unique
#print axioms balanced_cover
#print axioms many_carry_lift
#print axioms many_carry_recover

end CarryMany40
