import Std

namespace HeightPaletteAgent33

/-- Integer-coordinate right-facing L: horizontal segment ends at right,
    and vertical segment runs from the x-axis to top. -/
structure Shape where
  x : Int
  right : Int
  top : Int
  deriving DecidableEq

def Valid (s : Shape) : Prop := s.x ≤ s.right ∧ 0 ≤ s.top

def InShape (s : Shape) (p : Int × Int) : Prop :=
  (s.x ≤ p.1 ∧ p.1 ≤ s.right ∧ p.2 = s.top) ∨
  (p.1 = s.x ∧ 0 ≤ p.2 ∧ p.2 ≤ s.top)

def Adj (s t : Shape) : Prop := ∃ p, InShape s p ∧ InShape t p

theorem same_anchor (s t : Shape) (hs : Valid s) (ht : Valid t)
    (hx : s.x = t.x) : Adj s t := by
  obtain ⟨_, hs⟩ := hs
  obtain ⟨_, ht⟩ := ht
  exact ⟨(s.x, 0), Or.inr ⟨rfl, by omega, by omega⟩,
    Or.inr ⟨hx, by omega, by omega⟩⟩

/-- Literal contact criterion, including coincident horizontal heights.
    Integer endpoints guarantee that an intersection has an integer witness. -/
theorem ordered_contact (s t : Shape) (hs : Valid s) (ht : Valid t)
    (hx : s.x < t.x) : Adj s t ↔ t.x ≤ s.right ∧ s.top ≤ t.top := by
  obtain ⟨hsr, hsy⟩ := hs
  obtain ⟨htr, hty⟩ := ht
  constructor
  · rintro ⟨⟨x,y⟩, h1, h2⟩
    rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2
    · obtain ⟨h11,h12,h13⟩ := h1
      obtain ⟨h21,h22,h23⟩ := h2
      exact ⟨by omega, by omega⟩
    · obtain ⟨h11,h12,h13⟩ := h1
      obtain ⟨h21,h22,h23⟩ := h2
      exact ⟨by omega, by omega⟩
    · obtain ⟨h11,h12,h13⟩ := h1
      obtain ⟨h21,h22,h23⟩ := h2
      omega
    · obtain ⟨h11,h12,h13⟩ := h1
      obtain ⟨h21,h22,h23⟩ := h2
      omega
  · rintro ⟨hr, hy⟩
    exact ⟨(t.x, s.top), Or.inl ⟨by omega, hr, rfl⟩,
      Or.inr ⟨rfl, hsy, hy⟩⟩

/-- Two narrow anchor bands, equal horizontal lengths L, and palette
    heights L+b.  The scaled geometry realizes rectangular dominance. -/
def leftShape (q L a b : Int) : Shape :=
  ⟨-(2*q)*a+b, -(2*q)*a+b+L, L+b⟩

def rightShape (q L c d : Int) : Shape :=
  ⟨L-(2*q)*c-q+d, L-(2*q)*c-q+d+L, L+d⟩

theorem left_valid (q L a b : Int) (hL : 0 ≤ L) (hb : 0 ≤ b) :
    Valid (leftShape q L a b) := by
  simp [Valid, leftShape]
  omega

theorem right_valid (q L c d : Int) (hL : 0 ≤ L) (hd : 0 ≤ d) :
    Valid (rightShape q L c d) := by
  simp [Valid, rightShape]
  omega

theorem band_order (q L a b c d m k : Int)
    (hq : k < q) (hk : 0 ≤ k) (_hm : 0 ≤ m)
    (ha : 0 ≤ a) (hc : 0 ≤ c ∧ c ≤ m)
    (hb : 0 ≤ b ∧ b ≤ k) (hd : 0 ≤ d ∧ d ≤ k)
    (hL : 2*q*m + q + k < L) :
    (leftShape q L a b).x < (rightShape q L c d).x := by
  have hqa : 0 ≤ (2*q)*a := Int.mul_nonneg (by omega) ha
  have hqc : (2*q)*c ≤ (2*q)*m := Int.mul_le_mul_of_nonneg_left hc.2 (by omega)
  simp [leftShape, rightShape, Int.neg_mul]
  omega

theorem horizontal_threshold (q L a b c d k : Int)
    (hq : k < q) (hk : 0 ≤ k)
    (hb : 0 ≤ b ∧ b ≤ k) (hd : 0 ≤ d ∧ d ≤ k) :
    (rightShape q L c d).x ≤ (leftShape q L a b).right ↔ a ≤ c := by
  have hq0 : 0 ≤ 2*q := by omega
  simp [leftShape, rightShape, Int.neg_mul]
  constructor
  · intro h
    by_cases hn : a ≤ c
    · exact hn
    · have hc : c+1 ≤ a := by omega
      have ht := Int.mul_le_mul_of_nonneg_left hc hq0
      rw [Int.mul_add, Int.mul_one] at ht
      omega
  · intro h
    have ht := Int.mul_le_mul_of_nonneg_left h hq0
    omega

theorem literal_dominance (q L a b c d m k : Int)
    (hq : k < q) (hk : 0 ≤ k) (hm : 0 ≤ m)
    (ha : 0 ≤ a) (hc : 0 ≤ c ∧ c ≤ m)
    (hb : 0 ≤ b ∧ b ≤ k) (hd : 0 ≤ d ∧ d ≤ k)
    (hL : 2*q*m + q + k < L) :
    Adj (leftShape q L a b) (rightShape q L c d) ↔ a ≤ c ∧ b ≤ d := by
  have hqm : 0 ≤ 2*q*m := Int.mul_nonneg (by omega) hm
  have hl : 0 ≤ L := by omega
  rw [ordered_contact _ _ (left_valid _ _ _ _ hl hb.1)
    (right_valid _ _ _ _ hl hd.1) (band_order _ _ _ _ _ _ _ _ hq hk hm ha hc hb hd hL),
    horizontal_threshold _ _ _ _ _ _ _ hq hk hb hd]
  simp [leftShape,rightShape]

/-- In a band, bounded perturbations make each integer anchor distinct. -/
theorem band_injective (q a b c d k : Int) (hq : k < q) (hk : 0 ≤ k)
    (hb : 0 ≤ b ∧ b ≤ k) (hd : 0 ≤ d ∧ d ≤ k)
    (he : -(2*q)*a+b = -(2*q)*c+d) : a = c ∧ b = d := by
  have hq0 : 0 ≤ 2*q := by omega
  have hn : a = c := by
    rcases Int.lt_trichotomy a c with h | h | h
    · have h' : a+1 ≤ c := by omega
      have ht := Int.mul_le_mul_of_nonneg_left h' hq0
      rw [Int.mul_add, Int.mul_one] at ht
      rw [Int.neg_mul, Int.neg_mul] at he
      omega
    · exact h
    · have h' : c+1 ≤ a := by omega
      have ht := Int.mul_le_mul_of_nonneg_left h' hq0
      rw [Int.mul_add, Int.mul_one] at ht
      rw [Int.neg_mul, Int.neg_mul] at he
      omega
  subst c
  exact ⟨rfl, by omega⟩

/-- Product rectangles with one side labelled by a strict x-comparison
    cannot contain a common vertex label. -/
theorem no_self_rectangle (x : Nat → Int) (P Q : Nat → Prop)
    (h : ∀ i j, P i → Q j → x i < x j) : ∀ i, ¬ (P i ∧ Q i) := by
  intro i hi
  have := h i i hi.1 hi.2
  omega

#print axioms same_anchor
#print axioms ordered_contact
#print axioms horizontal_threshold
#print axioms literal_dominance
#print axioms band_injective
#print axioms no_self_rectangle

/-- An equal-arm L on the line y = -x. -/
structure CornerShape where
  x : Int
  len : Int

def InCorner (s : CornerShape) (p : Int × Int) : Prop :=
  (s.x ≤ p.1 ∧ p.1 ≤ s.x+s.len ∧ p.2 = -s.x) ∨
  (p.1 = s.x ∧ -s.x ≤ p.2 ∧ p.2 ≤ -s.x+s.len)

def CornerAdj (s t : CornerShape) : Prop := ∃ p, InCorner s p ∧ InCorner t p

theorem corner_contact (s t : CornerShape) (hx : s.x < t.x) :
    CornerAdj s t ↔ t.x-s.x ≤ s.len ∧ t.x-s.x ≤ t.len := by
  constructor
  · rintro ⟨⟨x,y⟩, h1, h2⟩
    rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2
    · obtain ⟨h11,h12,h13⟩ := h1
      obtain ⟨h21,h22,h23⟩ := h2
      omega
    · obtain ⟨h11,h12,h13⟩ := h1
      obtain ⟨h21,h22,h23⟩ := h2
      exact ⟨by omega, by omega⟩
    · obtain ⟨h11,h12,h13⟩ := h1
      obtain ⟨h21,h22,h23⟩ := h2
      omega
    · obtain ⟨h11,h12,h13⟩ := h1
      obtain ⟨h21,h22,h23⟩ := h2
      omega
  · rintro ⟨h1,h2⟩
    exact ⟨(t.x,-s.x), Or.inl ⟨by omega, by omega, rfl⟩,
      Or.inr ⟨rfl, by omega, by omega⟩⟩

/-- For strict anchor order the two shorter-arm cases are an exact partition. -/
theorem shorter_partition (s t : CornerShape) (hx : s.x < t.x) :
    CornerAdj s t ↔
      (s.len ≤ t.len ∧ t.x-s.x ≤ s.len) ∨
      (t.len < s.len ∧ t.x-s.x ≤ t.len) := by
  rw [corner_contact _ _ hx]
  omega

theorem shorter_disjoint (s t : CornerShape) :
    ¬ ((s.len ≤ t.len ∧ t.x-s.x ≤ s.len) ∧
       (t.len < s.len ∧ t.x-s.x ≤ t.len)) := by omega

/-- A common palette L-B*j suffices for both sides.  Each corner shape has
    exactly equal horizontal and vertical arm lengths. -/
def cornerLeft (q B L a b : Int) : CornerShape :=
  ⟨B*b+2*q*a, L-B*b⟩

def cornerRight (q B L c d : Int) : CornerShape :=
  ⟨L+2*q*c-q+d, L-B*d⟩

theorem corner_band_order (q B L a b c d m k : Int)
    (hq : k < q) (hk : 0 ≤ k) (_hm : 0 ≤ m)
    (hB : 0 ≤ B) (ha : 0 ≤ a ∧ a ≤ m) (hc : 0 ≤ c)
    (hb : 0 ≤ b ∧ b ≤ k) (hd : 0 ≤ d)
    (hL : B*k+2*q*m+q < L) :
    (cornerLeft q B L a b).x < (cornerRight q B L c d).x := by
  have hqa := Int.mul_le_mul_of_nonneg_left ha.2 (show 0 ≤ 2*q by omega)
  have hqc := Int.mul_nonneg (show 0 ≤ 2*q by omega) hc
  have hBb := Int.mul_le_mul_of_nonneg_left hb.2 hB
  simp [cornerLeft,cornerRight]
  omega

theorem corner_first (q B L a b c d k : Int)
    (hq : k < q) (hk : 0 ≤ k) (hd : 0 ≤ d ∧ d ≤ k) :
    (cornerRight q B L c d).x-(cornerLeft q B L a b).x ≤
      (cornerLeft q B L a b).len ↔ c ≤ a := by
  simp [cornerLeft,cornerRight]
  constructor
  · intro h
    by_cases hca : c ≤ a
    · exact hca
    · have h' : a+1 ≤ c := by omega
      have ht := Int.mul_le_mul_of_nonneg_left h' (show 0 ≤ 2*q by omega)
      rw [Int.mul_add,Int.mul_one] at ht
      omega
  · intro h
    have ht := Int.mul_le_mul_of_nonneg_left h (show 0 ≤ 2*q by omega)
    omega

theorem corner_second (q B L a b c d m k : Int)
    (hq : k < q) (hk : 0 ≤ k) (hm : 0 ≤ m)
    (hB : 2*q*m+q < B) (ha : 0 ≤ a ∧ a ≤ m) (hc : 0 ≤ c ∧ c ≤ a)
    (hd : 0 ≤ d ∧ d ≤ k) :
    (cornerRight q B L c d).x-(cornerLeft q B L a b).x ≤
      (cornerRight q B L c d).len ↔ d ≤ b := by
  have hqm := Int.mul_nonneg (show 0 ≤ 2*q by omega) hm
  have hB0 : 0 ≤ B := by omega
  have hqa := Int.mul_le_mul_of_nonneg_left ha.2 (show 0 ≤ 2*q by omega)
  have hqc := Int.mul_nonneg (show 0 ≤ 2*q by omega) hc.1
  have hqca := Int.mul_le_mul_of_nonneg_left hc.2 (show 0 ≤ 2*q by omega)
  simp [cornerLeft,cornerRight]
  constructor
  · intro h
    by_cases hdb : d ≤ b
    · exact hdb
    · have h' : b+1 ≤ d := by omega
      have ht := Int.mul_le_mul_of_nonneg_left h' hB0
      rw [Int.mul_add,Int.mul_one] at ht
      omega
  · intro h
    have ht := Int.mul_le_mul_of_nonneg_left h hB0
    omega

theorem corner_dominance (q B L a b c d m k : Int)
    (hq : k < q) (hk : 0 ≤ k) (hm : 0 ≤ m)
    (hB : 2*q*m+q < B) (ha : 0 ≤ a ∧ a ≤ m) (hc : 0 ≤ c)
    (hb : 0 ≤ b ∧ b ≤ k) (hd : 0 ≤ d ∧ d ≤ k)
    (hL : B*k+2*q*m+q < L) :
    CornerAdj (cornerLeft q B L a b) (cornerRight q B L c d) ↔
      c ≤ a ∧ d ≤ b := by
  have hqm := Int.mul_nonneg (show 0 ≤ 2*q by omega) hm
  have hB0 : 0 ≤ B := by omega
  rw [corner_contact _ _ (corner_band_order _ _ _ _ _ _ _ _ _ hq hk hm hB0 ha hc hb hd.1 hL),
    corner_first _ _ _ _ _ _ _ _ hq hk hd]
  constructor
  · rintro ⟨h1,h2⟩
    exact ⟨h1,(corner_second _ _ _ _ _ _ _ _ _ hq hk hm hB ha ⟨hc,h1⟩ hd).1 h2⟩
  · rintro ⟨h1,h2⟩
    exact ⟨h1,(corner_second _ _ _ _ _ _ _ _ _ hq hk hm hB ha ⟨hc,h1⟩ hd).2 h2⟩

theorem corner_positive (B L b k : Int) (hB : 0 ≤ B) (hb : b ≤ k)
    (hL : B*k < L) : 0 < L-B*b := by
  have ht := Int.mul_le_mul_of_nonneg_left hb hB
  omega

#print axioms corner_contact
#print axioms shorter_partition
#print axioms shorter_disjoint
#print axioms corner_dominance
#print axioms corner_positive
/-- General diagonal-grounded Ls with independent arm lengths. -/
structure UnequalCorner where
  x : Int
  hor : Int
  ver : Int

def InUnequal (s : UnequalCorner) (p : Int × Int) : Prop :=
  (s.x ≤ p.1 ∧ p.1 ≤ s.x+s.hor ∧ p.2 = -s.x) ∨
  (p.1 = s.x ∧ -s.x ≤ p.2 ∧ p.2 ≤ -s.x+s.ver)

def UnequalAdj (s t : UnequalCorner) : Prop :=
  ∃ p, InUnequal s p ∧ InUnequal t p

theorem unequal_contact (s t : UnequalCorner) (hx : s.x < t.x) :
    UnequalAdj s t ↔ t.x-s.x ≤ s.hor ∧ t.x-s.x ≤ t.ver := by
  constructor
  · rintro ⟨⟨x,y⟩, h1, h2⟩
    rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2
    · obtain ⟨h11,h12,h13⟩ := h1
      obtain ⟨h21,h22,h23⟩ := h2
      omega
    · obtain ⟨h11,h12,h13⟩ := h1
      obtain ⟨h21,h22,h23⟩ := h2
      exact ⟨by omega, by omega⟩
    · obtain ⟨h11,h12,h13⟩ := h1
      obtain ⟨h21,h22,h23⟩ := h2
      omega
    · obtain ⟨h11,h12,h13⟩ := h1
      obtain ⟨h21,h22,h23⟩ := h2
      omega
  · rintro ⟨h1,h2⟩
    exact ⟨(t.x,-s.x), Or.inl ⟨by omega, by omega, rfl⟩,
      Or.inr ⟨rfl, by omega, by omega⟩⟩

theorem unequal_partition (s t : UnequalCorner) (hx : s.x < t.x) :
    UnequalAdj s t ↔
      (s.hor ≤ t.ver ∧ t.x-s.x ≤ s.hor) ∨
      (t.ver < s.hor ∧ t.x-s.x ≤ t.ver) := by
  rw [unequal_contact _ _ hx]
  omega

theorem unequal_disjoint (s t : UnequalCorner) :
    ¬ ((s.hor ≤ t.ver ∧ t.x-s.x ≤ s.hor) ∧
       (t.ver < s.hor ∧ t.x-s.x ≤ t.ver)) := by omega

#print axioms unequal_contact
#print axioms unequal_partition
#print axioms unequal_disjoint
end HeightPaletteAgent33
