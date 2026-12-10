import Std

namespace CriticalCut104

def count {n : Nat} (p : Fin n → Bool) : Nat := (List.finRange n).countP p

def rowsum {n : Nat} (f : Fin n → Nat) : Nat := ((List.finRange n).map f).sum

def rectDiff {n : Nat} (I J K L : Fin n → Bool) : Nat :=
  rowsum (fun i => count (fun j => (I i && J j) == (K i && L j)))

-- The Boolean predicate above is exactly the symmetric difference of R and S^c.

private theorem count_le_n {n} (p : Fin n → Bool) : count p ≤ n := by
  unfold count
  simpa using List.countP_le_length (p := p) (l := List.finRange n)

private theorem count_congr {n} (p q : Fin n → Bool) (h : ∀ i, p i = q i) : count p = count q := by
  rw [show p = q from funext h]

private theorem count_true {n} : count (fun _ : Fin n => true) = n := by
  unfold count
  calc
    (List.finRange n).countP (fun _ => true) = (List.finRange n).length := List.countP_eq_length.mpr (by intro a ha; rfl)
    _ = n := List.length_finRange

private theorem count_pos {n} (p : Fin n → Bool) (i : Fin n) (h : p i = true) : 0 < count p := by
  exact List.countP_pos_iff.mpr ⟨i, List.mem_finRange i, h⟩

private theorem count_mono_list {α : Type} (p q : α → Bool) (h : ∀ i, p i = true → q i = true) (l : List α) :
    l.countP p ≤ l.countP q := by
  induction l with
  | nil => simp
  | cons a t ih =>
    rw [List.countP_cons, List.countP_cons]
    cases hp : p a <;> cases hq : q a <;> simp_all <;> omega

private theorem count_mono {n} (p q : Fin n → Bool) (h : ∀ i, p i = true → q i = true) : count p ≤ count q :=
  count_mono_list p q h _

private theorem count_split_list {α : Type} (p q : α → Bool) (l : List α) :
    l.countP p = l.countP (fun i => p i && q i) + l.countP (fun i => p i && !q i) := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.countP_cons]
    cases hp : p a <;> cases hq : q a <;> simp_all <;> omega

private theorem count_split {n} (p q : Fin n → Bool) :
    count p = count (fun i => p i && q i) + count (fun i => p i && !q i) :=
  count_split_list p q _

private theorem sum_mono_list {α : Type} (f g : α → Nat) (h : ∀ x, f x ≤ g x) (l : List α) :
    (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a t ih => simp only [List.map_cons, List.sum_cons]; have := h a; omega

private theorem sum_mono {n} (f g : Fin n → Nat) (h : ∀ x, f x ≤ g x) : rowsum f ≤ rowsum g :=
  sum_mono_list f g h _

private theorem sum_ge_mem_list {α : Type} (f : α → Nat) (l : List α) (a : α) (h : a ∈ l) :
    f a ≤ (l.map f).sum := by
  induction l with
  | nil => simp at h
  | cons b t ih =>
    simp only [List.mem_cons] at h
    simp only [List.map_cons, List.sum_cons]
    rcases h with h | h
    · subst b; omega
    · have := ih h; omega

private theorem sum_ge_row {n} (f : Fin n → Nat) (i : Fin n) : f i ≤ rowsum f :=
  sum_ge_mem_list f _ i (List.mem_finRange i)

private theorem sum_indicator_list {α : Type} (p : α → Bool) (l : List α) :
    (l.map (fun x => if p x then 1 else 0)).sum = l.countP p := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons, List.countP_cons]
    omega

private theorem sum_indicator {n} (p : Fin n → Bool) : rowsum (fun x => if p x then 1 else 0) = count p :=
  sum_indicator_list p _

private theorem sum_map_add_nat {α : Type} (l : List α) (f g : α → Nat) :
    (l.map (fun x => f x + g x)).sum = (l.map f).sum + (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a t ih => simp only [List.map_cons, List.sum_cons, ih]; omega

private theorem sum_comm {α β : Type} (l : List α) (r : List β) (f : α → β → Nat) :
    (l.map (fun a => (r.map (f a)).sum)).sum = (r.map (fun b => (l.map (fun a => f a b)).sum)).sum := by
  induction l with
  | nil =>
    simp only [List.map_nil, List.sum_nil]
    induction r with
    | nil => simp
    | cons b t ih =>
      simp only [List.map_cons, List.sum_cons, Nat.zero_add]
      exact ih
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    rw [sum_map_add_nat]

private theorem count_as_sum {n} (p : Fin n → Bool) :
    count p = rowsum (fun x => if p x then 1 else 0) := (sum_indicator p).symm

theorem transpose_diff {n} (I J K L : Fin n → Bool) : rectDiff I J K L = rectDiff J I L K := by
  unfold rectDiff
  simp only [count_as_sum, rowsum]
  rw [sum_comm]
  congr 1
  apply List.map_congr_left
  intro a ha
  congr 1
  apply List.map_congr_left
  intro b hb
  rw [Bool.and_comm (I b) (J a), Bool.and_comm (K b) (L a)]

private theorem row_lemma {n} (I J K L : Fin n → Bool)
    (hI : n ≤ 4 * count I) (hJ : n ≤ 4 * count J) (hK : n ≤ 4 * count K)
    (hd : 8 * rectDiff I J K L < n) (i0 : Fin n) (hi0 : I i0 = false) :
    (∀ i, J i = true) ∧ (∀ i, L i = true) ∧ (∀ i, K i = !I i) := by
  let f := fun i => count (fun j => (I i && J j) == (K i && L j))
  have hrow (i : Fin n) : 8 * f i < n := by
    have h := sum_ge_row f i
    change 8 * rowsum f < n at hd
    omega
  have hout (i : Fin n) (hi : I i = false) : K i = true := by
    cases hk : K i with
    | true => rfl
    | false =>
      have hr := hrow i
      simp only [f, hi, hk, Bool.false_and, beq_self_eq_true, count_true] at hr
      omega
  have hsmallL : 8 * count (fun j => !L j) < n := by
    have hr := hrow i0
    have hk := hout i0 hi0
    have he : f i0 = count (fun j => !L j) := by
      apply count_congr
      intro j
      simp [hi0, hk]
    omega
  have hin (i : Fin n) (hi : I i = true) : K i = false := by
    cases hk : K i with
    | false => rfl
    | true =>
      have hr := hrow i
      have hcap : count (fun j => J j && L j) ≤ f i := by
        apply count_mono
        intro j hj
        rw [Bool.and_eq_true] at hj
        simp [hi, hk, hj.1, hj.2]
      have hs := count_split J L
      have hpart : count (fun j => J j && !L j) ≤ count (fun j => !L j) := by
        apply count_mono
        intro j hj
        exact ((Bool.and_eq_true _ _).mp hj).2
      omega
  have hKexact : ∀ i, K i = !I i := by
    intro i
    cases hi : I i <;> simp [hi, hin, hout]
  have hJall : ∀ i, J i = true := by
    intro j
    cases hj : J j with
    | true => rfl
    | false =>
      have hpos := count_pos (fun i => !J i) j (by simp [hj])
      have hsum : count I ≤ rowsum f := by
        rw [← sum_indicator]
        apply sum_mono
        intro i
        cases hi : I i with
        | false => simp
        | true =>
          have hk := hin i hi
          have he : f i = count (fun j => !J j) := by
            apply count_congr
            intro j
            simp [hi, hk]
          simp only [ite_true]
          omega
      change 8 * rowsum f < n at hd
      omega
  have hLall : ∀ i, L i = true := by
    intro j
    cases hj : L j with
    | true => rfl
    | false =>
      have hpos := count_pos (fun i => !L i) j (by simp [hj])
      have hsum : count K ≤ rowsum f := by
        rw [← sum_indicator]
        apply sum_mono
        intro i
        cases hk : K i with
        | false => simp
        | true =>
          have hi : I i = false := by
            have := hKexact i
            cases hi : I i <;> simp_all
          have he : f i = count (fun j => !L j) := by
            apply count_congr
            intro j
            simp [hi, hk]
          simp only [ite_true]
          omega
      change 8 * rowsum f < n at hd
      omega
  exact ⟨hJall, hLall, hKexact⟩

private theorem side_bound {n a b : Nat} (hn : 0 < n) (ha : a ≤ n) (hb : b ≤ n) (h : n*n ≤ 4*(a*b)) :
    n ≤ 4*a ∧ n ≤ 4*b := by
  constructor
  · apply Nat.le_of_mul_le_mul_right (c := n) _ hn
    calc
      n*n ≤ 4*(a*b) := h
      _ = (4*a)*b := by rw [Nat.mul_assoc]
      _ ≤ (4*a)*n := Nat.mul_le_mul_left _ hb
  · apply Nat.le_of_mul_le_mul_right (c := n) _ hn
    calc
      n*n ≤ 4*(a*b) := h
      _ = (4*b)*a := by rw [Nat.mul_comm a b, Nat.mul_assoc]
      _ ≤ (4*b)*n := Nat.mul_le_mul_left _ ha

-- All n, actual finite Boolean rectangles, exact symmetric-difference count.
theorem near_complement_strips {n} (I J K L : Fin n → Bool) (hn : 0 < n)
    (hR : n*n ≤ 4*(count I * count J)) (hS : n*n ≤ 4*(count K * count L))
    (hd : 8 * rectDiff I J K L < n) :
    ((∀ i, J i = true) ∧ (∀ i, L i = true) ∧ (∀ i, K i = !I i)) ∨
    ((∀ i, I i = true) ∧ (∀ i, K i = true) ∧ (∀ i, L i = !J i)) := by
  have hR' := side_bound hn (count_le_n I) (count_le_n J) hR
  have hS' := side_bound hn (count_le_n K) (count_le_n L) hS
  by_cases hI : ∃ i, I i = false
  · obtain ⟨i,hi⟩ := hI
    exact Or.inl (row_lemma I J K L hR'.1 hR'.2 hS'.1 hd i hi)
  · by_cases hJ : ∃ j, J j = false
    · obtain ⟨j,hj⟩ := hJ
      have hd' : 8 * rectDiff J I L K < n := by rw [← transpose_diff I J K L]; exact hd
      exact Or.inr (row_lemma J I L K hR'.2 hR'.1 hS'.2 hd' j hj)
    · have hIa : ∀ i, I i = true := by
        intro i; cases hi : I i <;> simp_all
      have hJa : ∀ i, J i = true := by
        intro i; cases hi : J i <;> simp_all
      have hsum : count K * count L ≤ rectDiff I J K L := by
        unfold rectDiff
        have he (i : Fin n) : count (fun j => (I i && J j) == (K i && L j)) = if K i then count L else 0 := by
          cases hk : K i <;> simp [hIa, hJa]
          unfold count
          simp
        have hprod {α : Type} (p : α → Bool) (c : Nat) (l : List α) :
            (l.map (fun i => if p i then c else 0)).sum = l.countP p * c := by
          induction l with
          | nil => simp
          | cons a t ih =>
            simp only [List.map_cons, List.sum_cons, List.countP_cons, ih, Nat.add_mul]
            cases ha : p a <;> simp [Nat.add_comm]
        have hEq : (fun i => count (fun j => (I i && J j) == (K i && L j))) = (fun i => if K i then count L else 0) := funext he
        rw [hEq]
        exact Nat.le_of_eq (hprod K (count L) _).symm
      have hbig := Nat.mul_le_mul_left 4 hsum
      have hn2 : n ≤ n*n := by
        have := Nat.mul_le_mul_left n (show 1 ≤ n by omega)
        simpa using this
      omega

-- Exact rational algebra underlying the continuous geometric argument.
theorem parabola (r : Rat) : r * (1-r) ≤ (1:Rat)/4 := by
  by_cases h : 0 ≤ r - 1/2
  · have hs : 0 ≤ (r - 1/2)*(r - 1/2) := Rat.mul_nonneg h h
    grind
  · have h' : 0 ≤ 1/2 - r := by grind
    have hs : 0 ≤ (1/2 - r)*(1/2 - r) := Rat.mul_nonneg h' h'
    grind

theorem cut_deficit (mu r a : Rat) :
    mu*(1-mu) - (a-mu*r) = (1-mu)*(mu-a)+mu*(r-a) := by grind

theorem almost_indicator (mu r a h : Rat) (hm : 1/4 ≤ mu) (hm' : mu ≤ 3/4)
    (h1 : a ≤ mu) (h2 : a ≤ r) (h3 : (1-mu)*(mu-a)+mu*(r-a) < h) :
    (mu-a)+(r-a) < 4*h := by
  have h4 : (1/4:Rat)*(mu-a) ≤ (1-mu)*(mu-a) := Rat.mul_le_mul_of_nonneg_right (by grind) (by grind)
  have h5 : (1/4:Rat)*(r-a) ≤ mu*(r-a) := Rat.mul_le_mul_of_nonneg_right (by grind) (by grind)
  grind

theorem rounding_excess (p q : Rat) (d : Rat) (hd : d = max (p-q) (q-p)) :
    max p q - p*q - 1/4 = d/2-(p-1/2)*(q-1/2) := by
  by_cases h : p ≤ q
  · simp only [Rat.max_def, h, ite_true]
    have he : p-q ≤ q-p := by grind
    simp only [Rat.max_def, he, ite_true] at hd
    grind
  · have h' : q ≤ p := by grind
    simp only [Rat.max_def, h, ite_false]
    have he : q-p ≤ p-q := by grind
    have he' : ¬ p-q ≤ q-p := by grind
    simp only [Rat.max_def, he', ite_false] at hd
    grind

-- Bracketed scalar centers: the rectangle fraction must lie strictly inside the bracket.
theorem strict_bracket (a b r : Rat) (h0 : 0 < r) (h1 : r < 1)
    (ha : (1:Rat)/4 < (1-a)*r) (hb : (1:Rat)/4 < b*(1-r)) : a < r ∧ r < b := by
  have hpar := parabola r
  constructor
  · by_cases h : a < r
    · exact h
    · have hr : r ≤ a := by grind
      have hp : (1-a)*r ≤ (1-r)*r := Rat.mul_le_mul_of_nonneg_right (by grind) (Rat.le_of_lt h0)
      grind [Rat.mul_comm]
  · by_cases h : r < b
    · exact h
    · have hr : b ≤ r := by grind
      have hp : b*(1-r) ≤ r*(1-r) := Rat.mul_le_mul_of_nonneg_right hr (by grind)
      grind

-- Integer grid count and adaptive release arithmetic (real linear algebra is a written bridge).
theorem shrink_active (m a : Nat) (hm : 2 ≤ m) (ha : 4*a ≤ m) : a+1 < m := by omega

theorem bad_grid_budget (M T A : Nat) (hT : 1 ≤ T) (hA : A ≤ 4*M) :
    49*(1+T)*A ≤ 392*M*T := by
  calc
    49*(1+T)*A ≤ 49*(1+T)*(4*M) := Nat.mul_le_mul_left _ hA
    _ = 196*M*(1+T) := by grind
    _ ≤ 196*M*(2*T) := Nat.mul_le_mul_left _ (by omega)
    _ = 392*M*T := by grind

#print axioms transpose_diff
#print axioms near_complement_strips
#print axioms parabola
#print axioms cut_deficit
#print axioms almost_indicator
#print axioms rounding_excess
#print axioms strict_bracket
#print axioms shrink_active
#print axioms bad_grid_budget

end CriticalCut104
