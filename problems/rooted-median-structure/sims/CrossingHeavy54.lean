import OneHeavy54

namespace CrossingHeavy54
open OneHeavy54

/-- The majority operation is coordinatewise. -/
theorem maj_two_left (a b : Bool) : maj a a b = a := by cases a <;> cases b <;> rfl
theorem maj_two_middle (a b : Bool) : maj a b a = a := by cases a <;> cases b <;> rfl
theorem maj_two_right (a b : Bool) : maj b a a = a := by cases a <;> cases b <;> rfl

/-- Finite majority-closed Boolean relations are determined by their
    two-coordinate projections. The recursive proof makes three witnesses
    matching all coordinates except, respectively, one of three positions. -/
theorem matching_list {I : Type} (S : (I → Bool) → Prop) (p : I → Bool)
    (ne : ∃ x, S x)
    (cl : ∀ x y z, S x → S y → S z → S (BMaj x y z))
    (pair : ∀ i j, ∃ x, S x ∧ x i = p i ∧ x j = p j)
    (L : List I) : ∃ x, S x ∧ ∀ i ∈ L, x i = p i := by
  match L with
  | [] =>
    obtain ⟨x,hx⟩ := ne
    exact ⟨x,hx,by simp⟩
  | [a] =>
    obtain ⟨x,hx,ha,_⟩ := pair a a
    exact ⟨x,hx,by simpa using ha⟩
  | [a,b] =>
    obtain ⟨x,hx,ha,hb⟩ := pair a b
    exact ⟨x,hx,by
      intro i hi
      simp at hi
      rcases hi with rfl | rfl
      · exact ha
      · exact hb⟩
  | a::b::c::L =>
    obtain ⟨x,hx,ex⟩ := matching_list S p ne cl pair (b::c::L)
    obtain ⟨y,hy,ey⟩ := matching_list S p ne cl pair (a::c::L)
    obtain ⟨z,hz,ez⟩ := matching_list S p ne cl pair (a::b::L)
    refine ⟨BMaj x y z,cl x y z hx hy hz,?_⟩
    intro i hi
    simp only [List.mem_cons] at hi
    rcases hi with rfl | rfl | rfl | hi
    · simp [BMaj,ey i (by simp),ez i (by simp),maj_two_right]
    · simp [BMaj,ex i (by simp),ez i (by simp),maj_two_middle]
    · simp [BMaj,ex i (by simp),ey i (by simp),maj_two_left]
    · simp [BMaj,ex i (by simp [hi]),ey i (by simp [hi]),maj_two_left]
termination_by L.length

theorem two_decomposable {I : Type} (S : (I → Bool) → Prop) (p : I → Bool)
    (ne : ∃ x, S x)
    (cl : ∀ x y z, S x → S y → S z → S (BMaj x y z))
    (pair : ∀ i j, ∃ x, S x ∧ x i = p i ∧ x j = p j)
    (L : List I) (complete : ∀ i, i ∈ L) : S p := by
  obtain ⟨x,hx,ex⟩ := matching_list S p ne cl pair L
  have h : x=p := funext (fun i => ex i (complete i))
  simpa [h] using hx

/-- Helly for any finite family of subsets closed under a ternary
    operation whenever at least two inputs belong to that subset. -/
theorem helly_list {X : Type} (m : X → X → X → X) (L : List (X → Prop))
    (ne : ∃ _x : X, True)
    (cl : ∀ A ∈ L, ∀ x y z, (A x ∧ A y) ∨ (A x ∧ A z) ∨ (A y ∧ A z) → A (m x y z))
    (pair : ∀ A ∈ L, ∀ B ∈ L, ∃ x, A x ∧ B x) :
    ∃ x, ∀ A ∈ L, A x := by
  match L with
  | [] =>
    obtain ⟨x,_⟩ := ne
    exact ⟨x,by simp⟩
  | [A] =>
    obtain ⟨x,h,_⟩ := pair A (by simp) A (by simp)
    exact ⟨x,by simpa using h⟩
  | [A,B] =>
    obtain ⟨x,ha,hb⟩ := pair A (by simp) B (by simp)
    refine ⟨x,?_⟩
    intro D hd
    simp at hd
    rcases hd with rfl | rfl <;> assumption
  | A::B::C::L =>
    have incl1 : ∀ D ∈ (B::C::L), D ∈ (A::B::C::L) := by simp; grind
    have incl2 : ∀ D ∈ (A::C::L), D ∈ (A::B::C::L) := by simp; grind
    have incl3 : ∀ D ∈ (A::B::L), D ∈ (A::B::C::L) := by simp; grind
    obtain ⟨x,hx⟩ := helly_list m (B::C::L) ne
      (fun D h => cl D (incl1 D h)) (fun D hd E he => pair D (incl1 D hd) E (incl1 E he))
    obtain ⟨y,hy⟩ := helly_list m (A::C::L) ne
      (fun D h => cl D (incl2 D h)) (fun D hd E he => pair D (incl2 D hd) E (incl2 E he))
    obtain ⟨z,hz⟩ := helly_list m (A::B::L) ne
      (fun D h => cl D (incl3 D h)) (fun D hd E he => pair D (incl3 D hd) E (incl3 E he))
    refine ⟨m x y z,?_⟩
    intro D hd
    apply cl D hd x y z
    simp only [List.mem_cons] at hd
    rcases hd with rfl | rfl | rfl | hd
    · exact Or.inr (Or.inr ⟨hy D (by simp),hz D (by simp)⟩)
    · exact Or.inr (Or.inl ⟨hx D (by simp),hz D (by simp)⟩)
    · exact Or.inl ⟨hx D (by simp),hy D (by simp)⟩
    · exact Or.inl ⟨hx D (by simp [hd]),hy D (by simp [hd])⟩
termination_by L.length

/-- General lattice inflation: all endpoint completions are in S. -/
def Inflated {I : Type} {P : I → Type} (S : (I → Bool) → Prop)
    (bot top : (i : I) → P i) (x : (i : I) → P i) : Prop :=
  ∀ b : I → Bool, (∀ i, allowed (bot i) (top i) (x i) (b i)) → S b

theorem general_inflation_closed {I : Type} {P : I → Type}
    (S : (I → Bool) → Prop) (bot top : (i : I) → P i)
    (m j : (i : I) → P i → P i → P i)
    (hne : ∀ i, bot i ≠ top i)
    (mb : ∀ i a b, a = bot i ∨ b = bot i → m i a b = bot i)
    (mt : ∀ i a b, m i a b = top i ↔ a = top i ∧ b = top i)
    (jt : ∀ i a b, a = top i ∨ b = top i → j i a b = top i)
    (jb : ∀ i a b, j i a b = bot i ↔ a = bot i ∧ b = bot i)
    (cl : ∀ a b c, S a → S b → S c → S (BMaj a b c))
    (r : I → Bool) (x y : (i : I) → P i) (hr : S r)
    (hx : Inflated S bot top x) (hy : Inflated S bot top y) :
    Inflated S bot top (fun i => if r i then j i (x i) (y i) else m i (x i) (y i)) := by
  classical
  intro z hz
  have h : ∀ i, ∃ a b : Bool, allowed (bot i) (top i) (x i) a ∧
      allowed (bot i) (top i) (y i) b ∧ maj (r i) a b = z i := by
    intro i
    have hi := hz i
    cases hri : r i with
    | false =>
      simp only [hri, Bool.false_eq_true, ↓reduceIte] at hi
      exact meet_complete (bot i) (top i) (m i) (hne i) (mb i) (mt i) (x i) (y i) (z i) hi
    | true =>
      simp only [hri, ↓reduceIte] at hi
      exact join_complete (bot i) (top i) (j i) (hne i) (jt i) (jb i) (x i) (y i) (z i) hi
  let a : I → Bool := fun i => Classical.choose (h i)
  let b : I → Bool := fun i => Classical.choose (Classical.choose_spec (h i))
  have ab : ∀ i, allowed (bot i) (top i) (x i) (a i) ∧
      allowed (bot i) (top i) (y i) (b i) ∧ maj (r i) (a i) (b i) = z i :=
    fun i => Classical.choose_spec (Classical.choose_spec (h i))
  have hmed : BMaj r a b = z := funext (fun i => (ab i).2.2)
  rw [← hmed]
  exact cl r a b hr (hx a (fun i => (ab i).1)) (hy b (fun i => (ab i).2.1))

/-- Arbitrary-lattice product splicing under availability of all root masks. -/
theorem lattice_splice {I : Type} {P : I → Type}
    (K : ((i : I) → P i) → Prop) (m j : (i : I) → P i → P i → P i)
    (mmx : ∀ i x y, m i (m i x y) x = m i x y)
    (mmy : ∀ i x y, m i (m i x y) y = m i x y)
    (jmx : ∀ i x y, j i (m i x y) x = x)
    (jmy : ∀ i x y, j i (m i x y) y = y)
    (jxm : ∀ i x y, j i x (m i x y) = x)
    (cl : ∀ (mask : I → Bool) x y, K x → K y →
      K (fun i => if mask i then j i (x i) (y i) else m i (x i) (y i)))
    (x y : (i : I) → P i) (hx : K x) (hy : K y) (mask : I → Bool) :
    K (fun i => if mask i then x i else y i) := by
  let v : (i : I) → P i := fun i => m i (x i) (y i)
  have hv : K v := cl (fun _ => false) x y hx hy
  let a : (i : I) → P i := fun i => if mask i then j i (v i) (x i) else m i (v i) (x i)
  let b : (i : I) → P i := fun i => if !mask i then j i (v i) (y i) else m i (v i) (y i)
  have ha : K a := cl mask v x hv hx
  have hb : K b := cl (fun i => !mask i) v y hv hy
  have h := cl (fun _ => true) a b ha hb
  have he : (fun i => j i (a i) (b i)) = (fun i => if mask i then x i else y i) := by
    funext i
    cases hmask : mask i <;> simp [a,b,v,hmask,mmx,mmy,jmx,jmy,jxm]
  exact he ▸ h

/-- Binary coordinate splicing plus nonemptiness implies the full finite
    Cartesian product of the coordinate projections. -/
theorem finite_product {I : Type} [DecidableEq I] {P : I → Type}
    (K : ((i : I) → P i) → Prop) (p : (i : I) → P i)
    (ne : ∃ x, K x)
    (splice : ∀ (mask : I → Bool) x y, K x → K y → K (fun i => if mask i then x i else y i))
    (proj : ∀ i, ∃ x, K x ∧ x i = p i)
    (L : List I) (complete : ∀ i, i ∈ L) : K p := by
  have h : ∀ A : List I, ∃ x, K x ∧ ∀ i ∈ A, x i = p i := by
    intro A
    induction A with
    | nil =>
      obtain ⟨x,hx⟩ := ne
      exact ⟨x,hx,by simp⟩
    | cons a A ih =>
      obtain ⟨x,hx,ex⟩ := ih
      obtain ⟨y,hy,ey⟩ := proj a
      refine ⟨fun i => if decide (i=a) then y i else x i,splice (fun i => decide (i=a)) y x hy hx,?_⟩
      intro i hi
      by_cases he : i=a
      · subst i; simp [ey]
      · have hi' : i ∈ A := by simpa [he] using hi
        simp [he,ex i hi']
  obtain ⟨x,hx,ex⟩ := h L
  have he : x=p := funext (fun i => ex i (complete i))
  exact he ▸ hx

/-- For an extra product with several costly factors, their product
    strictly exceeds their sum as soon as both have size at least 3. -/
theorem two_costly_strict (a b : Nat) (ha : 3 ≤ a) (hb : 3 ≤ b) : a+b < a*b := by
  have he : 2 ≤ a-1 := by omega
  have hf : 2 ≤ b-1 := by omega
  have h := Nat.mul_le_mul he hf
  have h' : (a-1)*(b-1) + a+b = a*b+1 := by
    obtain ⟨a',rfl⟩ := Nat.exists_eq_add_of_le (show 1≤a by omega)
    obtain ⟨b',rfl⟩ := Nat.exists_eq_add_of_le (show 1≤b by omega)
    simp [Nat.add_mul,Nat.mul_add,Nat.add_assoc,Nat.add_left_comm,Nat.add_comm]
  omega

/-- A nonempty product of positive factors pays the sum of all costly
    (size >=3) factors. Equality is characterized by exactly one costly
    factor, with all others of size one. -/
def prodSize : List Nat → Nat
  | [] => 1
  | a::L => a * prodSize L

def costSum : List Nat → Nat
  | [] => 0
  | a::L => (if 3 ≤ a then a else 0)+costSum L

def eqProfile : List Nat → Prop
  | [] => False
  | a::L => (3 ≤ a ∧ ∀ b ∈ L, b=1) ∨ (a=1 ∧ eqProfile L)

theorem prod_pos (L : List Nat) (pos : ∀ a ∈ L, 0<a) : 0<prodSize L := by
  induction L with
  | nil => simp [prodSize]
  | cons a L ih => exact Nat.mul_pos (pos a (by simp)) (ih (fun b hb => pos b (by simp [hb])))

theorem prod_one (L : List Nat) (pos : ∀ a ∈ L, 0<a) :
    prodSize L = 1 ↔ ∀ a ∈ L, a=1 := by
  induction L with
  | nil => simp [prodSize]
  | cons a L ih =>
    have ha := pos a (by simp)
    have hp := prod_pos L (fun b hb => pos b (by simp [hb]))
    have ht := ih (fun b hb => pos b (by simp [hb]))
    constructor
    · intro h
      simp only [prodSize] at h
      have hma := Nat.mul_le_mul_left a (show 1 ≤ prodSize L by omega)
      have hmb := Nat.mul_le_mul_right (prodSize L) (show 1 ≤ a by omega)
      simp only [Nat.mul_one] at hma
      simp only [Nat.one_mul] at hmb
      have hm : a=1 ∧ prodSize L=1 := by omega
      intro b hb
      simp only [List.mem_cons] at hb
      rcases hb with rfl | hb
      · exact hm.1
      · exact (ht.mp hm.2) b hb
    · intro h
      have h1 := h a (by simp)
      have h2 := ht.mpr (fun b hb => h b (by simp [hb]))
      simp [prodSize,h1,h2]

theorem cost_positive_three (L : List Nat) : 0<costSum L → 3≤costSum L := by
  induction L with
  | nil => simp [costSum]
  | cons a L ih =>
    by_cases h : 3≤a
    · simp [costSum,h]; omega
    · simp [costSum,h]; exact ih

theorem product_charge (L : List Nat) (pos : ∀ a ∈ L, 0<a) :
    costSum L ≤ prodSize L ∧ (costSum L = prodSize L ↔ eqProfile L) := by
  induction L with
  | nil => simp [costSum,prodSize,eqProfile]
  | cons a L ih =>
    have ha := pos a (by simp)
    have pl : ∀ b ∈ L, 0<b := fun b hb => pos b (by simp [hb])
    have hp := prod_pos L pl
    obtain ⟨hbound,heq⟩ := ih pl
    by_cases h : 3≤a
    · simp only [costSum,prodSize,eqProfile,h,↓reduceIte,true_and]
      by_cases hz : costSum L = 0
      · rw [hz,Nat.add_zero]
        have hle := Nat.mul_le_mul_left a (show 1≤prodSize L by omega)
        simp only [Nat.mul_one] at hle
        refine ⟨hle,?_⟩
        constructor
        · intro hEq
          have hp1 : prodSize L=1 := by
            by_cases h1 : prodSize L = 1
            · exact h1
            · have hh := Nat.mul_le_mul_left a (show 2≤prodSize L by omega)
              omega
          exact Or.inl ((prod_one L pl).mp hp1)
        · intro hEq
          rcases hEq with hh | hh
          · simp [(prod_one L pl).mpr hh]
          · omega
      · have hc : 3≤costSum L := cost_positive_three L (by omega)
        have hp3 : 3≤prodSize L := by omega
        have hs := two_costly_strict a (prodSize L) h hp3
        refine ⟨by omega,?_⟩
        constructor
        · intro hh; omega
        · intro hh
          rcases hh with hh | hh
          · have hp1 := (prod_one L pl).mpr hh
            omega
          · omega
    · simp only [costSum,prodSize,eqProfile,h,↓reduceIte,Nat.zero_add,false_and,false_or]
      have hle := Nat.mul_le_mul_right (prodSize L) (show 1≤a by omega)
      simp only [Nat.one_mul] at hle
      refine ⟨by omega,?_⟩
      constructor
      · intro hh
        have ha1 : a=1 := by
          by_cases h1 : a=1
          · exact h1
          · have h2 := Nat.mul_le_mul_right (prodSize L) (show 2≤a by omega)
            omega
        refine ⟨ha1,heq.mp ?_⟩
        simpa [ha1] using hh
      · rintro ⟨rfl,hp'⟩
        simpa using heq.mpr hp'

#print axioms matching_list
#print axioms two_decomposable
#print axioms helly_list
#print axioms general_inflation_closed
#print axioms lattice_splice
#print axioms finite_product
#print axioms two_costly_strict
#print axioms prod_pos
#print axioms prod_one
#print axioms cost_positive_three
#print axioms product_charge

end CrossingHeavy54
