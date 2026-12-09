import Std

namespace CarryLift32

abbrev Row := Fin 3 → Int
abbrev Matching := Row → Prop

def InI (r x : Int) : Prop := -r ≤ x ∧ x ≤ r

def Perfect (r : Int) (P : Matching) : Prop :=
  (∀ a, P a → ∀ j, InI r (a j)) ∧
  (∀ j x, InI r x → ∃ a, P a ∧ a j = x ∧
    ∀ b, P b → b j = x → b = a)

def ZeroSum (a : Row) : Prop := a 0 + a 1 + a 2 = 0

def Digits := Fin 7 → Fin 3 → Int → Int

def DigitPerfect (r : Int) (D : Digits) : Prop :=
  (∀ i j x, InI r x → InI 3 (D i j x)) ∧
  (∀ j x d, InI r x → InI 3 d → ∃ i, D i j x = d ∧
    ∀ k, D k j x = d → k = i)

def encode (r : Int) (D : Digits) (i : Fin 7) (a : Row) : Row :=
  fun j => a j + (2*r+1) * D i j (a j)

def Lift (r : Int) (D : Digits) (M : Fin 7 → Matching) : Matching :=
  fun b => ∃ i a, M i a ∧ b = encode r D i a

theorem balanced_bounds (r x d : Int) (_hr : 0 ≤ r)
    (hx : InI r x) (hd : InI 3 d) : InI (7*r+3) (x+(2*r+1)*d) := by
  unfold InI at *
  have h : d = -3 ∨ d = -2 ∨ d = -1 ∨ d = 0 ∨ d = 1 ∨ d = 2 ∨ d = 3 := by omega
  rcases h with h|h|h|h|h|h|h <;> subst d <;> omega

theorem balanced_cover (r y : Int) (_hr : 0 ≤ r) (hy : InI (7*r+3) y) :
    ∃ x d, InI r x ∧ InI 3 d ∧ y = x+(2*r+1)*d := by
  unfold InI at *
  by_cases h0 : y ≤ -5*r-3
  · refine ⟨y+3*(2*r+1), -3, ?_, ?_, ?_⟩ <;> omega
  by_cases h1 : y ≤ -3*r-2
  · refine ⟨y+2*(2*r+1), -2, ?_, ?_, ?_⟩ <;> omega
  by_cases h2 : y ≤ -r-1
  · refine ⟨y+(2*r+1), -1, ?_, ?_, ?_⟩ <;> omega
  by_cases h3 : y ≤ r
  · refine ⟨y, 0, ?_, ?_, ?_⟩ <;> omega
  by_cases h4 : y ≤ 3*r+1
  · refine ⟨y-(2*r+1), 1, ?_, ?_, ?_⟩ <;> omega
  by_cases h5 : y ≤ 5*r+2
  · refine ⟨y-2*(2*r+1), 2, ?_, ?_, ?_⟩ <;> omega
  · refine ⟨y-3*(2*r+1), 3, ?_, ?_, ?_⟩ <;> omega

theorem balanced_unique (r x y d e : Int) (_hr : 0 ≤ r)
    (hx : InI r x) (hy : InI r y) (hd : InI 3 d) (he : InI 3 e)
    (h : x+(2*r+1)*d = y+(2*r+1)*e) : x = y ∧ d = e := by
  unfold InI at *
  have h1 : d = -3 ∨ d = -2 ∨ d = -1 ∨ d = 0 ∨ d = 1 ∨ d = 2 ∨ d = 3 := by omega
  have h2 : e = -3 ∨ e = -2 ∨ e = -1 ∨ e = 0 ∨ e = 1 ∨ e = 2 ∨ e = 3 := by omega
  rcases h1 with h1|h1|h1|h1|h1|h1|h1 <;>
    rcases h2 with h2|h2|h2|h2|h2|h2|h2 <;> subst d <;> subst e <;> omega

theorem encode_injective (r : Int) (hr : 0 ≤ r) (D : Digits)
    (hD : DigitPerfect r D) (i k : Fin 7) (a b : Row)
    (ha : ∀ j, InI r (a j)) (hb : ∀ j, InI r (b j))
    (he : encode r D i a = encode r D k b) : i = k ∧ a = b := by
  have hh (j : Fin 3) : a j = b j ∧ D i j (a j) = D k j (b j) :=
    balanced_unique r _ _ _ _ hr (ha j) (hb j) (hD.1 i j _ (ha j))
      (hD.1 k j _ (hb j)) (congrFun he j)
  have hab : a = b := funext (fun j => (hh j).1)
  subst b
  obtain ⟨l, hl, hu⟩ := hD.2 0 (a 0) (D i 0 (a 0)) (ha 0) (hD.1 i 0 _ (ha 0))
  exact ⟨(hu i rfl).trans (hu k (hh 0).2.symm).symm, rfl⟩

theorem lift_perfect (r : Int) (hr : 0 ≤ r) (D : Digits) (M : Fin 7 → Matching)
    (hD : DigitPerfect r D) (hM : ∀ i, Perfect r (M i)) : Perfect (7*r+3) (Lift r D M) := by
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
      obtain ⟨hcx,hcd⟩ := balanced_unique r _ _ _ _ hr ((hM k).1 c hc j) hx
        (hD.1 k j _ ((hM k).1 c hc j)) hd hh
      rw [hcx] at hcd
      have hki := hiu k hcd
      subst k
      have hca := hau c hc hcx
      subst c
      rfl

theorem lift_zero (r : Int) (D : Digits) (M : Fin 7 → Matching)
    (h : ∀ i a, M i a →
      a 0 + a 1 + a 2 + (2*r+1)*(D i 0 (a 0)+D i 1 (a 1)+D i 2 (a 2)) = 0) :
    ∀ b, Lift r D M b → ZeroSum b := by
  intro b hb
  obtain ⟨i,a,ha,rfl⟩ := hb
  unfold ZeroSum encode
  have hh := h i a ha
  simp only [Int.mul_add] at hh
  omega

theorem recover (r : Int) (hr : 0 ≤ r) (D : Digits) (M N : Fin 7 → Matching)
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

def triple (a b c : Int) : Row := fun j => if j = 0 then a else if j = 1 then b else c

def zeroTable : Fin 7 → Row := fun i =>
  ([triple 0 0 0, triple 1 2 (-3), triple 2 (-3) 1, triple (-3) 1 2,
    triple (-1) (-2) 3, triple (-2) 3 (-1), triple 3 (-1) (-2)] : List Row).getD i.val (triple 0 0 0)

def nonzeroTable : Fin 7 → Row := fun i =>
  ([triple 1 0 (-1), triple (-3) 1 2, triple (-2) 2 0, triple (-1) (-2) 3,
    triple 0 3 (-3), triple 2 (-3) 1, triple 3 (-1) (-2)] : List Row).getD i.val (triple 0 0 0)

def perm (t : Fin 7) (j : Fin 3) : Fin 3 :=
  (([([0,1,2] : List (Fin 3)), [0,2,1], [1,0,2], [1,2,0], [2,0,1], [2,1,0]] : List (List (Fin 3))).getD (t.val-1) [0,1,2]).getD j.val 0

def template (t i : Fin 7) (j : Fin 3) : Int :=
  if t = 0 then zeroTable i j else nonzeroTable i (perm t j)

theorem template_bound : ∀ t i j, InI 3 (template t i j) := by unfold InI; decide

theorem template_zero : ∀ t i, ZeroSum (template t i) := by unfold ZeroSum; decide

theorem template_inj : ∀ t j i k, template t i j = template t k j → i = k := by decide

theorem template_range : ∀ t j (d : Fin 7), ∃ i, template t i j = (Int.ofNat d.val)-3 := by decide

def digitsFrom (S : Fin 3 → Int → Fin 7) : Digits := fun i j x => template (S j x) i j

theorem digit_template (r : Int) (S : Fin 3 → Int → Fin 7) : DigitPerfect r (digitsFrom S) := by
  constructor
  · intro i j x hx; exact template_bound (S j x) i j
  · intro j x d hx hd
    have hb : 0 ≤ d+3 ∧ d+3 < 7 := by unfold InI at hd; omega
    let k : Fin 7 := ⟨(d+3).toNat, by omega⟩
    obtain ⟨i,hi⟩ := template_range (S j x) j k
    have hk : (Int.ofNat k.val)-3 = d := by dsimp [k]; omega
    rw [hk] at hi
    refine ⟨i,hi,?_⟩
    intro l hl
    exact template_inj (S j x) j l i (hl.trans hi.symm)

-- Family zero is the modular input. Families 1..6 have literal zero-sum rows
-- and a common type in all three coordinates; template zero sums cancel.
theorem modular_carry_lift (r : Int) (hr : 0 ≤ r) (S : Fin 3 → Int → Fin 7)
    (M : Fin 7 → Matching) (hM : ∀ i, Perfect r (M i))
    (hH : ∀ a, M 0 a → a 0 + a 1 + a 2 + (2*r+1)*
      (template (S 0 (a 0)) 0 0 + template (S 1 (a 1)) 0 1 + template (S 2 (a 2)) 0 2) = 0)
    (hK : ∀ i a, i ≠ 0 → M i a → ZeroSum a ∧
      S 0 (a 0) = S 1 (a 1) ∧ S 1 (a 1) = S 2 (a 2)) :
    Perfect (7*r+3) (Lift r (digitsFrom S) M) ∧
    (∀ b, Lift r (digitsFrom S) M b → ZeroSum b) := by
  refine ⟨lift_perfect r hr _ M (digit_template r S) hM, lift_zero r _ M ?_⟩
  intro i a ha
  by_cases hi : i = 0
  · subst i; exact hH a ha
  · obtain ⟨hz,h01,h12⟩ := hK i a hi ha
    unfold digitsFrom
    rw [← h12, ← h01]
    have ht := template_zero (S 0 (a 0)) i
    unfold ZeroSum at hz ht
    rw [hz,ht,Int.mul_zero,Int.zero_add]

-- Original problem: additive permutations of the *integer* centered interval.
def PermI (r : Int) (p : Int → Int) : Prop :=
  (∀ x, InI r x → InI r (p x)) ∧
  (∀ y, InI r y → ∃ x, InI r x ∧ p x = y ∧
    ∀ z, InI r z → p z = y → z = x)

def Additive (r : Int) (p : Int → Int) : Prop := PermI r p ∧ PermI r (fun x => x+p x)

def RowsOf (r : Int) (p : Int → Int) : Matching := fun a =>
  ∃ x, InI r x ∧ a = triple x (p x) (-x-p x)

theorem triple0 (x y z : Int) : triple x y z 0 = x := rfl
theorem triple1 (x y z : Int) : triple x y z 1 = y := rfl
theorem triple2 (x y z : Int) : triple x y z 2 = z := rfl

theorem rows_from_additive (r : Int) (p : Int → Int) (hp : Additive r p) :
    Perfect r (RowsOf r p) ∧ (∀ a, RowsOf r p a → ZeroSum a) := by
  have hz : ∀ x, InI r x → InI r (-x-p x) := by
    intro x hx
    have h := hp.2.1 x hx
    unfold InI at *; dsimp at h; omega
  constructor
  · constructor
    · intro a ha j
      obtain ⟨x,hx,rfl⟩ := ha
      have hj : j = 0 ∨ j = 1 ∨ j = 2 := by omega
      rcases hj with hj|hj|hj <;> subst j
      · exact hx
      · exact hp.1.1 x hx
      · exact hz x hx
    · intro j y hy
      have hj : j = 0 ∨ j = 1 ∨ j = 2 := by omega
      rcases hj with hj|hj|hj <;> subst j
      · refine ⟨triple y (p y) (-y-p y), ⟨y,hy,rfl⟩,rfl,?_⟩
        intro a ha h; obtain ⟨z,hz,rfl⟩ := ha; rw [triple0] at h; subst z; rfl
      · obtain ⟨x,hx,hxy,hu⟩ := hp.1.2 y hy
        refine ⟨triple x (p x) (-x-p x), ⟨x,hx,rfl⟩,hxy,?_⟩
        intro a ha h; obtain ⟨z,hz,rfl⟩ := ha
        have hzx := hu z hz h; subst z; rfl
      · have hy' : InI r (-y) := by unfold InI at *; omega
        obtain ⟨x,hx,hxy,hu⟩ := hp.2.2 (-y) hy'
        refine ⟨triple x (p x) (-x-p x), ⟨x,hx,rfl⟩,?_,?_⟩
        · rw [triple2]; dsimp at hxy; omega
        · intro a ha h; obtain ⟨z,hz,rfl⟩ := ha
          rw [triple2] at h
          have hzx := hu z hz (by dsimp; omega); subst z; rfl
  · intro a ha
    obtain ⟨x,hx,rfl⟩ := ha
    unfold ZeroSum; rw [triple0,triple1,triple2]; omega

theorem additive_from_rows (r : Int) (P : Matching) (hP : Perfect r P)
    (hz : ∀ a, P a → ZeroSum a) : ∃ p, Additive r p ∧ (∀ a, P a ↔ RowsOf r p a) := by
  classical
  let row : Int → Row := fun x => if hx : InI r x then Classical.choose (hP.2 0 x hx) else triple 0 0 0
  have spec (x : Int) (hx : InI r x) : P (row x) ∧ row x 0 = x ∧
      ∀ a, P a → a 0 = x → a = row x := by
    simp only [row, dite_eq_left hx]; exact Classical.choose_spec (hP.2 0 x hx)
  let p : Int → Int := fun x => row x 1
  have repr (x : Int) (hx : InI r x) : row x = triple x (p x) (-x-p x) := by
    have h := hz (row x) (spec x hx).1
    have h0 := (spec x hx).2.1
    funext j
    have hj : j = 0 ∨ j = 1 ∨ j = 2 := by omega
    rcases hj with hj|hj|hj <;> subst j
    · exact h0
    · rfl
    · rw [triple2]; unfold ZeroSum at h; dsimp [p]; omega
  have get (a : Row) (ha : P a) : InI r (a 0) ∧ row (a 0) = a := by
    have hx := hP.1 a ha 0
    exact ⟨hx,((spec (a 0) hx).2.2 a ha rfl).symm⟩
  refine ⟨p, ⟨?_,?_⟩, ?_⟩
  · constructor
    · intro x hx; exact hP.1 _ (spec x hx).1 1
    · intro y hy
      obtain ⟨a,ha,hay,hu⟩ := hP.2 1 y hy
      obtain ⟨hx,hr⟩ := get a ha
      refine ⟨a 0,hx,?_,?_⟩
      · dsimp [p]; rw [hr,hay]
      · intro z hz hzy
        have hh := hu (row z) (spec z hz).1 hzy
        have h0 := (spec z hz).2.1
        rw [hh] at h0; exact h0.symm
  · constructor
    · intro x hx
      have h := hP.1 _ (spec x hx).1 2
      rw [repr x hx,triple2] at h; unfold InI at *; dsimp; omega
    · intro y hy
      have hy' : InI r (-y) := by unfold InI at *; omega
      obtain ⟨a,ha,hay,hu⟩ := hP.2 2 (-y) hy'
      obtain ⟨hx,hr⟩ := get a ha
      have h := hz a ha
      unfold ZeroSum at h
      refine ⟨a 0,hx,?_,?_⟩
      · dsimp [p]; rw [hr]; omega
      · intro z hzi hzy
        have hh := hu (row z) (spec z hzi).1 (by rw [repr z hzi,triple2]; dsimp at hzy; omega)
        have h0 := (spec z hzi).2.1
        rw [hh] at h0; exact h0.symm
  · intro a
    constructor
    · intro ha
      obtain ⟨hx,hr⟩ := get a ha
      exact ⟨a 0,hx,hr.symm.trans (repr _ hx)⟩
    · intro ha
      obtain ⟨x,hx,rfl⟩ := ha
      rw [← repr x hx]; exact (spec x hx).1

#print axioms rows_from_additive
#print axioms additive_from_rows
#print axioms template_bound
#print axioms template_zero
#print axioms template_inj
#print axioms template_range
#print axioms modular_carry_lift
#print axioms balanced_bounds
#print axioms balanced_cover
#print axioms balanced_unique
#print axioms lift_perfect
#print axioms lift_zero
#print axioms recover

end CarryLift32
