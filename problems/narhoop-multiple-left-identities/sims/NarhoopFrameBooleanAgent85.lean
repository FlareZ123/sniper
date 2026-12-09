import Init

namespace NarhoopFrameBooleanAgent85

-- The distributivity argument works for each existing supremum, not merely
-- finite joins or already-complete lattices.
section Supremum
variable {A : Type u}

def IsSup (le : A → A → Prop) (S : A → Prop) (s : A) : Prop :=
  (∀ a, S a → le a s) ∧ (∀ z, (∀ a, S a → le a z) → le s z)

def IsInf2 (le : A → A → Prop) (a b c : A) : Prop :=
  le c a ∧ le c b ∧ (∀ z, le z a → le z b → le z c)

theorem meets_preserve_existing_suprema
    (le : A → A → Prop) (meet mul div ldiv : A → A → A)
    (trans : ∀ {a b c}, le a b → le b c → le a c)
    (inf : ∀ a b, IsInf2 le a b (meet a b))
    (bound : ∀ x y, le (mul x y) y)
    (right_divisible : ∀ a b, le a b → mul (div a b) b = a)
    (left_res : ∀ x y z, le (mul x y) z ↔ le y (ldiv x z))
    (refl : ∀ x, le x x)
    (a s : A) (S : A → Prop) (hs : IsSup le S s) :
    IsSup le (fun v => ∃ b, S b ∧ v = meet a b) (meet a s) := by
  constructor
  · intro v hv
    obtain ⟨b,hb,rfl⟩ := hv
    exact (inf a s).2.2 _ (inf a b).1 (trans (inf a b).2.1 (hs.1 b hb))
  · intro z hz
    let x := div (meet a s) s
    have hx : mul x s = meet a s := right_divisible _ _ (inf a s).2.1
    have hmono (b : A) (hb : S b) : le (mul x b) (mul x s) := by
      apply (left_res x b (mul x s)).mpr
      exact trans (hs.1 b hb) ((left_res x s (mul x s)).mp (refl _))
    have hb (b : A) (h : S b) : le (mul x b) z := by
      have hma : le (mul x b) a := by
        have hh := hmono b h
        rw [hx] at hh
        exact trans hh (inf a s).1
      exact trans ((inf a b).2.2 _ hma (bound _ _)) (hz _ ⟨b,h,rfl⟩)
    have hle : le s (ldiv x z) := hs.2 _ (fun b h => (left_res x b z).mp (hb b h))
    have hm := (left_res x s z).mpr hle
    rwa [hx] at hm

end Supremum

section Boolean
variable {I : Type u}

def Sub (I : Type u) := I → Prop

def incl (A B : Sub I) : Prop := ∀ i, A i → B i

def one : Sub I := fun _ => True

def zero : Sub I := fun _ => False

def sing (i : I) : Sub I := fun j => j = i

def inter (A B : Sub I) : Sub I := fun i => A i ∧ B i

def compl (A : Sub I) : Sub I := fun i => ¬ A i

def cup (A B : Sub I) : Sub I := fun i => A i ∨ B i

def image (R : I → I → Prop) (A : Sub I) : Sub I :=
  fun j => ∃ i, A i ∧ R i j

def preimage (R : I → I → Prop) (B : Sub I) : Sub I :=
  fun i => ∃ j, B j ∧ R i j

def pmul (R : I → I → Prop) (A B : Sub I) : Sub I := inter (image R A) B

def pdiv (R : I → I → Prop) (Z B : Sub I) : Sub I :=
  fun i => ∀ j, R i j → B j → Z j

def pldiv (R : I → I → Prop) (A Z : Sub I) : Sub I :=
  fun j => image R A j → Z j

def Private (R : I → I → Prop) : Prop := ∀ j, ∃ i, R i j ∧ (∀ k, R i k → k = j)

theorem sub_ext {A B : Sub I} (h : ∀ i, A i ↔ B i) : A = B :=
  funext (fun i => propext (h i))

theorem incl_refl (A : Sub I) : incl A A := fun _ h => h

theorem incl_antisymm {A B : Sub I} (h : incl A B) (h' : incl B A) : A = B :=
  sub_ext (fun i => ⟨h i,h' i⟩)

theorem incl_trans {A B C : Sub I} (h : incl A B) (h' : incl B C) : incl A C :=
  fun i hi => h' i (h i hi)

theorem right_res (R : I → I → Prop) (A B Z : Sub I) :
    incl (pmul R A B) Z ↔ incl A (pdiv R Z B) := by
  constructor
  · intro h i hi j hij hj
    exact h j ⟨⟨i,hi,hij⟩,hj⟩
  · intro h j hj
    obtain ⟨⟨i,hi,hij⟩,hb⟩ := hj
    exact h i hi j hij hb

theorem left_res (R : I → I → Prop) (A B Z : Sub I) :
    incl (pmul R A B) Z ↔ incl B (pldiv R A Z) := by
  constructor
  · intro h j hj hR
    exact h j ⟨hR,hj⟩
  · intro h j hj
    exact h j hj.2 hj.1

theorem meet_formula (R : I → I → Prop) (h : Private R) (Z B : Sub I) :
    pmul R (pdiv R Z B) B = inter Z B := by
  apply sub_ext
  intro j
  constructor
  · intro hj
    obtain ⟨⟨i,hi,hij⟩,hb⟩ := hj
    exact ⟨hi j hij hb,hb⟩
  · intro hj
    obtain ⟨i,hij,honly⟩ := h j
    refine ⟨⟨i,?_,hij⟩,hj.2⟩
    intro k hik _
    rw [honly k hik]
    exact hj.1

theorem order_law (R : I → I → Prop) (h : Private R) (A B : Sub I) :
    incl A B ↔ pmul R (pdiv R A B) B = A ∧ pmul R (pdiv R B A) A = A := by
  rw [meet_formula R h, meet_formula R h]
  constructor
  · intro hAB
    constructor <;> apply sub_ext <;> intro i
    · exact ⟨fun hi => hi.1,fun hi => ⟨hi,hAB i hi⟩⟩
    · exact ⟨fun hi => hi.2,fun hi => ⟨hAB i hi,hi⟩⟩
  · intro hAB i hi
    have hh : inter A B i := by rw [hAB.1]; exact hi
    exact hh.2

theorem left_identity_iff (R : I → I → Prop) (A : Sub I) :
    (∀ B, pmul R A B = B) ↔ image R A = one := by
  constructor
  · intro h
    apply sub_ext
    intro j
    constructor
    · intro _; trivial
    · intro _
      have hh : pmul R A one j := by rw [h]; trivial
      exact hh.1
  · intro h B
    apply sub_ext
    intro j
    constructor
    · intro hj; exact hj.2
    · intro hj
      refine ⟨?_,hj⟩
      rw [h]; trivial

theorem private_iff_surj (R : I → I → Prop) : Private R ↔ ∀ B : Sub I, ∃ A, image R A = B := by
  constructor
  · intro h B
    let A : Sub I := fun i => ∀ k, R i k → B k
    refine ⟨A,sub_ext ?_⟩
    intro j
    constructor
    · intro hj
      obtain ⟨i,hi,hij⟩ := hj
      exact hi j hij
    · intro hj
      obtain ⟨i,hij,honly⟩ := h j
      refine ⟨i,?_,hij⟩
      intro k hk
      rwa [honly k hk]
  · intro h j
    obtain ⟨A,hA⟩ := h (sing j)
    have hj : image R A j := by rw [hA]; rfl
    obtain ⟨i,hi,hij⟩ := hj
    refine ⟨i,hij,?_⟩
    intro k hik
    have hk : image R A k := ⟨i,hi,hik⟩
    rw [hA] at hk
    exact hk

-- Necessity: arbitrary operations on the entire powerset, not just the
-- relation-based construction, have this exact normal form.
theorem representation
    (m d l : Sub I → Sub I → Sub I)
    (rres : ∀ A B Z, incl (m A B) Z ↔ incl A (d Z B))
    (lres : ∀ A B Z, incl (m A B) Z ↔ incl B (l A Z))
    (unit : ∀ B, m one B = B)
    (divisible : ∀ Z B, incl Z B → m (d Z B) B = Z) :
    ∃ R : I → I → Prop, Private R ∧ (∀ A B, m A B = pmul R A B) := by
  have monoA (A A' B : Sub I) (h : incl A A') : incl (m A B) (m A' B) :=
    (rres A B (m A' B)).mpr (incl_trans h ((rres A' B (m A' B)).mp (incl_refl _)))
  have monoB (A B B' : Sub I) (h : incl B B') : incl (m A B) (m A B') :=
    (lres A B (m A B')).mpr (incl_trans h ((lres A B' (m A B')).mp (incl_refl _)))
  have bound (A B : Sub I) : incl (m A B) B := by
    have hh := monoA A one B (fun _ _ => True.intro)
    rwa [unit] at hh
  have singleton_in (A : Sub I) (i : I) (h : A i) : incl (sing i) A := by
    intro j hj
    exact (show j = i from hj) ▸ h
  have expandA (A B : Sub I) (j : I) : m A B j ↔ ∃ i, A i ∧ m (sing i) B j := by
    let Z : Sub I := fun j => ∃ i, A i ∧ m (sing i) B j
    constructor
    · intro hj
      have hA : incl A (d Z B) := by
        intro i hi
        have hh : incl (m (sing i) B) Z := fun k hk => ⟨i,hi,hk⟩
        exact ((rres (sing i) B Z).mp hh) i rfl
      exact (rres A B Z).mpr hA j hj
    · intro hj
      obtain ⟨i,hi,hj⟩ := hj
      exact monoA (sing i) A B (singleton_in A i hi) j hj
  have expandB (A B : Sub I) (j : I) : m A B j ↔ ∃ k, B k ∧ m A (sing k) j := by
    let Z : Sub I := fun j => ∃ k, B k ∧ m A (sing k) j
    constructor
    · intro hj
      have hB : incl B (l A Z) := by
        intro k hk
        have hh : incl (m A (sing k)) Z := fun j hj => ⟨k,hk,hj⟩
        exact ((lres A (sing k) Z).mp hh) k rfl
      exact (lres A B Z).mpr hB j hj
    · intro hj
      obtain ⟨k,hk,hj⟩ := hj
      exact monoB A (sing k) B (singleton_in B k hk) j hj
  let R : I → I → Prop := fun i j => m (sing i) (sing j) j
  have form (A B : Sub I) : m A B = pmul R A B := by
    apply sub_ext
    intro j
    constructor
    · intro hj
      obtain ⟨i,hi,hh⟩ := (expandA A B j).mp hj
      obtain ⟨k,hk,hjk⟩ := (expandB (sing i) B j).mp hh
      have he : j = k := bound (sing i) (sing k) j hjk
      subst k
      exact ⟨⟨i,hi,hjk⟩,hk⟩
    · intro hj
      obtain ⟨⟨i,hi,hij⟩,hb⟩ := hj
      exact monoA (sing i) A B (singleton_in A i hi) j
        (monoB (sing i) (sing j) B (singleton_in B j hb) j hij)
  refine ⟨R,?_,form⟩
  apply (private_iff_surj R).mpr
  intro Z
  let A := d Z one
  have hh : m A one = Z := divisible Z one (fun _ _ => True.intro)
  rw [form] at hh
  refine ⟨A,sub_ext ?_⟩
  intro j
  constructor
  · intro hj
    have hZ : pmul R A one j := ⟨hj,True.intro⟩
    rwa [hh] at hZ
  · intro hj
    have hR : pmul R A one j := by rwa [hh]
    exact hR.1

-- Boolean operations and both relation images are polynomially definable
-- from the right narhoop operations, allowing the two Boolean constants.
theorem implication_term (R : I → I → Prop) (h : Private R) (A B : Sub I) :
    pmul R (pdiv R A B) one = cup (compl B) A := by
  apply sub_ext
  intro j
  constructor
  · intro hj
    obtain ⟨⟨i,hi,hij⟩,_⟩ := hj
    by_cases hb : B j
    · exact Or.inr (hi j hij hb)
    · exact Or.inl hb
  · intro hj
    obtain ⟨i,hij,honly⟩ := h j
    refine ⟨⟨i,?_,hij⟩,True.intro⟩
    intro k hk hb
    have he := honly k hk
    subst k
    rcases hj with hneg | ha
    · exact False.elim (hneg hb)
    · exact ha

theorem backward_image_term (R : I → I → Prop) (A : Sub I) :
    preimage R A = compl (pdiv R (compl A) one) := by
  classical
  apply sub_ext
  intro i
  constructor
  · intro hi hn
    obtain ⟨j,hj,hij⟩ := hi
    exact hn j hij True.intro hj
  · intro hi
    by_cases hn : preimage R A i
    · exact hn
    exfalso
    apply hi
    intro j hij _ hj
    exact hn ⟨j,hj,hij⟩

end Boolean

#print axioms meets_preserve_existing_suprema
#print axioms right_res
#print axioms left_res
#print axioms meet_formula
#print axioms order_law
#print axioms left_identity_iff
#print axioms private_iff_surj
#print axioms representation
#print axioms implication_term
#print axioms backward_image_term

end NarhoopFrameBooleanAgent85
