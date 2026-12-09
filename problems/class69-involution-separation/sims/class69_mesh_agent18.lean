import Std

/-! Literal meshes use bit x+3*y; the selected points are excluded. -/
namespace Class69

def box (i j x : Nat) : Nat := (if i < x then 1 else 0) + (if j < x then 1 else 0)
def shadeP (x y : Nat) : Prop := (x=0 ∧ y=0) ∨ (x=1 ∧ y=1) ∨ (x=1 ∧ y=2) ∨ (x=2 ∧ y=1)
def shadeQ (x y : Nat) : Prop := (x=0 ∧ y=2) ∨ (x=1 ∧ y=0) ∨ (x=1 ∧ y=1) ∨ (x=2 ∧ y=1)
def Mesh (shade : Nat → Nat → Prop) (p : Nat → Nat) (n i j : Nat) : Prop :=
  i < j ∧ j < n ∧ p i < p j ∧
  ∀ x, x < n → x ≠ i → x ≠ j → ¬ shade (box i j x) (box (p i) (p j) (p x))
def Inj (p : Nat → Nat) (n : Nat) : Prop := ∀ x y, x < n → y < n → p x = p y → x = y

theorem pointP (i j a b x y : Nat) (hij : i < j) (hab : a < b)
    (hxi : x ≠ i) (hxj : x ≠ j) (hya : y ≠ a) (hyb : y ≠ b) :
    ¬ shadeP (box i j x) (box a b y) ↔
    (x < i → a < y) ∧ (i < x → x < j → y < a) ∧ (a < y → y < b → x < i) := by
  unfold box shadeP
  split <;> split <;> split <;> split <;> simp_all <;> omega

theorem pointQ (i j a b x y : Nat) (hij : i < j) (hab : a < b)
    (hxi : x ≠ i) (hxj : x ≠ j) (hya : y ≠ a) (hyb : y ≠ b) :
    ¬ shadeQ (box i j x) (box a b y) ↔
    (x < i → y < b) ∧ (i < x → x < j → b < y) ∧ (a < y → y < b → x < i) := by
  unfold box shadeQ
  split <;> split <;> split <;> split <;> simp_all <;> omega

def RulesP (p : Nat → Nat) (n i j : Nat) : Prop :=
  i < j ∧ j < n ∧ p i < p j ∧
  (∀ x, x < i → p i < p x) ∧
  (∀ x, i < x → x < j → p x < p i) ∧
  (∀ x, x < n → p i < p x → p x < p j → x < i)
def RulesQ (p : Nat → Nat) (n i j : Nat) : Prop :=
  i < j ∧ j < n ∧ p i < p j ∧
  (∀ x, x < i → p x < p j) ∧
  (∀ x, i < x → x < j → p j < p x) ∧
  (∀ x, x < n → p i < p x → p x < p j → x < i)

theorem meshP_iff (p : Nat → Nat) (n i j : Nat) (hinj : Inj p n) :
    Mesh shadeP p n i j ↔ RulesP p n i j := by
  constructor
  · rintro ⟨hij,hjn,hab,h⟩
    have hp : ∀ x, x < n → x ≠ i → x ≠ j →
        (x < i → p i < p x) ∧ (i < x → x < j → p x < p i) ∧
        (p i < p x → p x < p j → x < i) := by
      intro x hx hxi hxj
      have hai : p x ≠ p i := fun e => hxi (hinj x i hx (by omega) e)
      have haj : p x ≠ p j := fun e => hxj (hinj x j hx hjn e)
      exact (pointP i j (p i) (p j) x (p x) hij hab hxi hxj hai haj).mp (h x hx hxi hxj)
    refine ⟨hij,hjn,hab,?_,?_,?_⟩
    · intro x hx
      exact (hp x (by omega) (by omega) (by omega)).1 hx
    · intro x hxi hxj
      exact (hp x (by omega) (by omega) (by omega)).2.1 hxi hxj
    · intro x hx hax hxb
      have hxi : x ≠ i := by intro e; subst x; omega
      have hxj : x ≠ j := by intro e; subst x; omega
      exact (hp x hx hxi hxj).2.2 hax hxb
  · rintro ⟨hij,hjn,hab,h₁,h₂,h₃⟩
    refine ⟨hij,hjn,hab,?_⟩
    intro x hx hxi hxj
    have hai : p x ≠ p i := fun e => hxi (hinj x i hx (by omega) e)
    have haj : p x ≠ p j := fun e => hxj (hinj x j hx hjn e)
    exact (pointP i j (p i) (p j) x (p x) hij hab hxi hxj hai haj).mpr ⟨h₁ x,h₂ x,h₃ x hx⟩

theorem meshQ_iff (p : Nat → Nat) (n i j : Nat) (hinj : Inj p n) :
    Mesh shadeQ p n i j ↔ RulesQ p n i j := by
  constructor
  · rintro ⟨hij,hjn,hab,h⟩
    have hp : ∀ x, x < n → x ≠ i → x ≠ j →
        (x < i → p x < p j) ∧ (i < x → x < j → p j < p x) ∧
        (p i < p x → p x < p j → x < i) := by
      intro x hx hxi hxj
      have hai : p x ≠ p i := fun e => hxi (hinj x i hx (by omega) e)
      have haj : p x ≠ p j := fun e => hxj (hinj x j hx hjn e)
      exact (pointQ i j (p i) (p j) x (p x) hij hab hxi hxj hai haj).mp (h x hx hxi hxj)
    refine ⟨hij,hjn,hab,?_,?_,?_⟩
    · intro x hx
      exact (hp x (by omega) (by omega) (by omega)).1 hx
    · intro x hxi hxj
      exact (hp x (by omega) (by omega) (by omega)).2.1 hxi hxj
    · intro x hx hax hxb
      have hxi : x ≠ i := by intro e; subst x; omega
      have hxj : x ≠ j := by intro e; subst x; omega
      exact (hp x hx hxi hxj).2.2 hax hxb
  · rintro ⟨hij,hjn,hab,h₁,h₂,h₃⟩
    refine ⟨hij,hjn,hab,?_⟩
    intro x hx hxi hxj
    have hai : p x ≠ p i := fun e => hxi (hinj x i hx (by omega) e)
    have haj : p x ≠ p j := fun e => hxj (hinj x j hx hjn e)
    exact (pointQ i j (p i) (p j) x (p x) hij hab hxi hxj hai haj).mpr ⟨h₁ x,h₂ x,h₃ x hx⟩

/-! For Q the left point is exactly one before the first crossing of b. -/
theorem q_first_crossing (p : Nat → Nat) (n i j t : Nat)
    (h : RulesQ p n i j) (ht : t < n) (hb : p j ≤ p t)
    (hprev : ∀ x, x < t → p x < p j) : t = i+1 := by
  rcases h with ⟨hij,hjn,hab,h₁,h₂,h₃⟩
  have hti : i < t := by
    by_cases hn : i < t
    · exact hn
    have : t ≤ i := by omega
    rcases Nat.lt_or_eq_of_le this with hlt | heq
    · have := h₁ t hlt; omega
    · subst t; omega
  have htj : t ≤ j := by
    by_cases hn : t ≤ j
    · exact hn
    have := hprev j (by omega)
    omega
  by_cases hn : t = i+1
  · exact hn
  have hs : i+1 < t := by omega
  have := h₂ (i+1) (by omega) (by omega)
  have := hprev (i+1) hs
  omega

theorem q_next_value (p : Nat → Nat) (n i j t m : Nat)
    (h : RulesQ p n i j) (ht : t < n) (hb : p j ≤ p t)
    (hprev : ∀ x, x < t → p x ≤ m) (hm : m < p j)
    (hsurj : ∀ y, y < n → ∃ x, x < n ∧ p x = y)
    (hrange : ∀ x, x < n → p x < n) : p j = m+1 := by
  have ht' : t=i+1 := q_first_crossing p n i j t h ht hb (by intro x hx; have := hprev x hx; omega)
  have hij := h.1
  have hjn := h.2.1
  have hbi := hprev i (by omega)
  have hbn := hrange j hjn
  by_cases hn : p j = m+1
  · exact hn
  have hlt : m+1 < p j := by omega
  obtain ⟨x,hxn,hx⟩ := hsurj (m+1) (by omega)
  have hxi := h.2.2.2.2.2 x hxn (by omega) (by omega)
  have := hprev x (by omega)
  omega

/-! In a nontrivial Q transition of an involution the two arcs cross. -/
theorem q_crossing (p : Nat → Nat) (n i j : Nat)
    (h : RulesQ p n i j) (hgap : i+1 < p j)
    (hrange : ∀ x, x < n → p x < n)
    (hinv : ∀ x, x < n → p (p x) = x) :
    i < j ∧ j < p i ∧ p i < p j := by
  rcases h with ⟨hij,hjn,hab,h₁,h₂,h₃⟩
  have hin : i<n := by omega
  have ha := hrange i hin
  have hai : i < p i := by
    by_cases hn : i < p i
    · exact hn
    have hxn : i+1<n := by have := hrange j hjn; omega
    have hpx := hrange (i+1) hxn
    have he := hinv (i+1) hxn
    have hp := h₃ (p (i+1)) hpx (by omega) (by omega)
    rcases Nat.lt_or_eq_of_le (show i+1≤j by omega) with hlt | heq
    · have := h₂ (i+1) (by omega) hlt; omega
    · rw [heq] at hp; omega
  have hja : j < p i := by
    by_cases hn : j < p i
    · exact hn
    rcases Nat.lt_or_eq_of_le (show p i ≤ j by omega) with hlt | heq
    · have := h₂ (p i) hai hlt
      have := hinv i hin
      omega
    · have hh := hinv i hin
      rw [heq] at hh
      omega
  exact ⟨hij,hja,hab⟩

/-! The selected P point is the simultaneous northeast row/column minimum. -/
theorem p_ne_minimal (p : Nat → Nat) (n i j x : Nat)
    (h : RulesP p n i j) (hx : x<n) (hix : i<x) (hax : p i<p x) :
    j≤x ∧ p j≤p x := by
  rcases h with ⟨hij,hjn,hab,h₁,h₂,h₃⟩
  constructor
  · by_cases hle : j≤x
    · exact hle
    have := h₂ x hix (by omega)
    omega
  · by_cases hle : p j≤p x
    · exact hle
    have := h₃ x hx hax (by omega)
    omega

theorem p_transpose (p : Nat → Nat) (n i j : Nat)
    (h : RulesP p n i j)
    (hrange : ∀ x, x<n → p x<n)
    (hinv : ∀ x, x<n → p (p x)=x) : RulesP p n (p i) (p j) := by
  rcases h with ⟨hij,hjn,hab,h₁,h₂,h₃⟩
  have hin : i<n := by omega
  have ha := hrange i hin
  have hb := hrange j hjn
  have hi := hinv i hin
  have hj := hinv j hjn
  refine ⟨hab,hb,by omega,?_,?_,?_⟩
  · intro x hx
    have hxn : x<n := by omega
    have hp := hrange x hxn
    have hxp := hinv x hxn
    by_cases hle : i<p x
    · omega
    rcases Nat.lt_or_eq_of_le (show p x≤i by omega) with hlt | heq
    · have := h₁ (p x) hlt
      omega
    · rw [heq] at hxp
      omega
  · intro x hax hxb
    have hxn : x<n := by omega
    have hp := hrange x hxn
    have hxp := hinv x hxn
    have := h₃ (p x) hp (by omega) (by omega)
    omega
  · intro x hxn hix hxj
    have hxp := hinv x hxn
    have := h₂ (p x) (by omega) (by omega)
    omega

theorem p_shape (p : Nat → Nat) (n i j : Nat)
    (h : RulesP p n i j) (hia : i≤p i)
    (hrange : ∀ x, x<n → p x<n)
    (hinv : ∀ x, x<n → p (p x)=x) :
    (j=p j) ∨ (i<j ∧ j<p i ∧ p i<p j) := by
  have hij := h.1
  have hjn := h.2.1
  have hab := h.2.2.1
  have hin : i<n := by omega
  have hb := hrange j hjn
  have hj := hinv j hjn
  have hi := hinv i hin
  have hle : j≤p j := by
    by_cases he : j≤p j
    · exact he
    have hh := p_ne_minimal p n i j (p j) h hb (by omega) (by omega)
    omega
  by_cases heq : j=p j
  · exact Or.inl heq
  right
  refine ⟨hij,?_,hab⟩
  by_cases hlt : j<p i
  · exact hlt
  rcases Nat.lt_or_eq_of_le (show p i≤j by omega) with hgt | he
  · have hh := p_ne_minimal p n i j (p j) h hb (by omega) (by omega)
    omega
  · rw [he] at hi
    omega

/-! A closed nonempty proper prefix always gives one Q occurrence. -/
theorem q_closed_prefix (p : Nat → Nat) (n i : Nat)
    (hi : i+1<n) (hclose : ∀ x, x≤i → p x≤i)
    (hrange : ∀ x, x<n → p x<n)
    (hinv : ∀ x, x<n → p (p x)=x) : RulesQ p n i (p (i+1)) := by
  have hjn := hrange (i+1) hi
  have hj := hinv (i+1) hi
  have hai := hclose i (by omega)
  have hij : i<p (i+1) := by
    by_cases hh : i<p (i+1)
    · exact hh
    have := hclose (p (i+1)) (by omega)
    omega
  refine ⟨hij,hjn,by omega,?_,?_,?_⟩
  · intro x hx
    have := hclose x (by omega)
    omega
  · intro x hix hxj
    have hxn : x<n := by omega
    have hxp := hinv x hxn
    by_cases hgt : i+1<p x
    · omega
    rcases Nat.lt_or_eq_of_le (show p x≤i+1 by omega) with hlt | heq
    · have := hclose (p x) (by omega)
      omega
    · rw [heq] at hxp
      omega
  · intro x hxn hax hxb
    have hxp := hinv x hxn
    have := hclose (p x) (by omega)
    by_cases hlt : x<i
    · exact hlt
    have he : x=i := by omega
    rw [he] at hax
    omega

#print axioms meshP_iff
#print axioms meshQ_iff
#print axioms q_first_crossing
#print axioms q_next_value
#print axioms q_crossing
#print axioms p_ne_minimal
#print axioms p_transpose
#print axioms p_shape
#print axioms q_closed_prefix
end Class69
