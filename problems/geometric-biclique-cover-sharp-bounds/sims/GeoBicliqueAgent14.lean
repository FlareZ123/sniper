import Std

namespace GeoBicliqueAgent14

-- All coordinates are scaled by four; this preserves every intersection.
structure Point where
  x : Int
  y : Int

structure HSeg where
  l : Int
  r : Int
  y : Int

structure VSeg where
  x : Int
  b : Int
  t : Int

def hh (h k : HSeg) : Prop := h.y = k.y ∧ h.l ≤ k.r ∧ k.l ≤ h.r
def vv (v w : VSeg) : Prop := v.x = w.x ∧ v.b ≤ w.t ∧ w.b ≤ v.t
def hv (h : HSeg) (v : VSeg) : Prop := h.l ≤ v.x ∧ v.x ≤ h.r ∧ v.b ≤ h.y ∧ h.y ≤ v.t

structure LShape where
  h : HSeg
  v : VSeg

def intersects (a b : LShape) : Prop := hh a.h b.h ∨ vv a.v b.v ∨ hv a.h b.v ∨ hv b.h a.v

def aY (m a1 a2 : Int) := 4 * ((2*m+2)*a2+a1)
def aR (m a1 : Int) := 4 * ((2*m+2)*(m-a1)+m) + 2
def bX (m b1 b2 : Int) := 4 * ((2*m+2)*(m-b1)+b2)
def bY (m b1 b2 : Int) := 4 * ((2*m+2)*b2+m+b1)

def idx (m a1 a2 : Int) : Prop := 1 ≤ a1 ∧ a1 ≤ m ∧ 1 ≤ a2 ∧ a2 ≤ m

def dominates (a1 a2 b1 b2 : Int) : Prop := a1 ≤ b1 ∧ a2 ≤ b2

-- Generic lexicographic band ordering, without any nonlinear oracle.
theorem band_order (w i j x y : Int) (hw : 0 < w)
    (hx : 0 ≤ x ∧ x < w) (hy : 0 ≤ y ∧ y < w) :
    w*i+x ≤ w*j+y ↔ i < j ∨ (i=j ∧ x≤y) := by
  constructor
  · intro h
    by_cases hij : i < j
    · exact Or.inl hij
    · by_cases he : i=j
      · subst j
        exact Or.inr ⟨rfl, by omega⟩
      · have hj : j+1 ≤ i := by omega
        have hm : w*(j+1) ≤ w*i := Int.mul_le_mul_of_nonneg_left hj (by omega)
        rw [Int.mul_add] at hm
        omega
  · intro h
    rcases h with hij | ⟨he,hxy⟩
    · have hstep : i+1 ≤ j := by omega
      have hm : w*(i+1) ≤ w*j := Int.mul_le_mul_of_nonneg_left hstep (by omega)
      rw [Int.mul_add] at hm
      omega
    · subst j
      omega

theorem x_band (m a b t : Int) (ha : 1 ≤ a ∧ a ≤ m)
    (hb : 1 ≤ b ∧ b ≤ m) (ht : 1 ≤ t ∧ t ≤ m) :
    bX m b t ≤ aR m a ↔ a ≤ b := by
  have hw : 0 < 2*m+2 := by omega
  have h := band_order (2*m+2) (m-b) (m-a) t m hw (by omega) (by omega)
  unfold bX aR
  omega

theorem y_band (m a1 a2 b1 b2 : Int) (ha : idx m a1 a2) (hb : idx m b1 b2) :
    aY m a1 a2 ≤ bY m b1 b2 ↔ a2 ≤ b2 := by
  unfold idx at ha hb
  have hw : 0 < 2*m+2 := by omega
  have h := band_order (2*m+2) a2 b2 a1 (m+b1) hw (by omega) (by omega)
  unfold aY bY
  omega

theorem ay_pos (m a1 a2 : Int) (ha : idx m a1 a2) : 0 < aY m a1 a2 := by
  unfold idx at ha
  have h : 0 ≤ (2*m+2)*a2 := Int.mul_nonneg (by omega) (by omega)
  unfold aY
  omega

theorem ar_pos (m a1 a2 : Int) (ha : idx m a1 a2) : 0 < aR m a1 := by
  unfold idx at ha
  have h : 0 ≤ (2*m+2)*(m-a1) := Int.mul_nonneg (by omega) (by omega)
  unfold aR
  omega

theorem bx_pos (m b1 b2 : Int) (hb : idx m b1 b2) : 0 < bX m b1 b2 := by
  unfold idx at hb
  have h : 0 ≤ (2*m+2)*(m-b1) := Int.mul_nonneg (by omega) (by omega)
  unfold bX
  omega

theorem by_pos (m b1 b2 : Int) (hb : idx m b1 b2) : 0 < bY m b1 b2 := by
  unfold idx at hb
  have h : 0 ≤ (2*m+2)*b2 := Int.mul_nonneg (by omega) (by omega)
  unfold bY
  omega

-- Four literal families: x-grounded and corner-grounded, with positive arms.
def xa (m a1 a2 : Int) : LShape :=
  ⟨⟨-aY m a1 a2, aR m a1, aY m a1 a2⟩, ⟨-aY m a1 a2,0,aY m a1 a2⟩⟩
def xb (m b1 b2 : Int) : LShape :=
  ⟨⟨bX m b1 b2,bX m b1 b2+1,bY m b1 b2⟩,⟨bX m b1 b2,0,bY m b1 b2⟩⟩
def ca (m a1 a2 : Int) : LShape :=
  ⟨⟨-aY m a1 a2,aR m a1,aY m a1 a2⟩,⟨-aY m a1 a2,aY m a1 a2,aY m a1 a2+1⟩⟩
def cb (m b1 b2 : Int) : LShape :=
  ⟨⟨bX m b1 b2,bX m b1 b2+1,-bX m b1 b2⟩,⟨bX m b1 b2,-bX m b1 b2,bY m b1 b2⟩⟩

theorem y_distinct (m a1 a2 b1 b2 : Int) (ha : idx m a1 a2) (hb : idx m b1 b2)
    (hne : a1 ≠ b1 ∨ a2 ≠ b2) : aY m a1 a2 ≠ aY m b1 b2 := by
  unfold idx at ha hb
  have hw : 0 < 2*m+2 := by omega
  have h1 := band_order (2*m+2) a2 b2 a1 b1 hw (by omega) (by omega)
  have h2 := band_order (2*m+2) b2 a2 b1 a1 hw (by omega) (by omega)
  unfold aY
  omega

theorem bx_distinct (m a1 a2 b1 b2 : Int) (ha : idx m a1 a2) (hb : idx m b1 b2)
    (hne : a1 ≠ b1 ∨ a2 ≠ b2) : bX m a1 a2 ≠ bX m b1 b2 := by
  unfold idx at ha hb
  have hw : 0 < 2*m+2 := by omega
  have h1 := band_order (2*m+2) (m-a1) (m-b1) a2 b2 hw (by omega) (by omega)
  have h2 := band_order (2*m+2) (m-b1) (m-a1) b2 a2 hw (by omega) (by omega)
  unfold bX
  omega

theorem y_types_distinct (m a1 a2 b1 b2 : Int) (ha : idx m a1 a2) (hb : idx m b1 b2) :
    aY m a1 a2 ≠ bY m b1 b2 := by
  unfold idx at ha hb
  have hw : 0 < 2*m+2 := by omega
  have h1 := band_order (2*m+2) a2 b2 a1 (m+b1) hw (by omega) (by omega)
  have h2 := band_order (2*m+2) b2 a2 (m+b1) a1 hw (by omega) (by omega)
  unfold aY bY
  omega

theorem xground_cross (m a1 a2 b1 b2 : Int) (ha : idx m a1 a2) (hb : idx m b1 b2) :
    intersects (xa m a1 a2) (xb m b1 b2) ↔ dominates a1 a2 b1 b2 := by
  have hx := x_band m a1 b1 b2 (by exact ⟨ha.1,ha.2.1⟩) (by exact ⟨hb.1,hb.2.1⟩) (by exact hb.2.2)
  have hy := y_band m a1 a2 b1 b2 ha hb
  have hp := ay_pos m a1 a2 ha
  have hq := bx_pos m b1 b2 hb
  have hd := y_types_distinct m a1 a2 b1 b2 ha hb
  simp only [intersects,xa,xb,hh,vv,hv,dominates]
  omega

theorem cground_cross (m a1 a2 b1 b2 : Int) (ha : idx m a1 a2) (hb : idx m b1 b2) :
    intersects (ca m a1 a2) (cb m b1 b2) ↔ dominates a1 a2 b1 b2 := by
  have hx := x_band m a1 b1 b2 (by exact ⟨ha.1,ha.2.1⟩) (by exact ⟨hb.1,hb.2.1⟩) (by exact hb.2.2)
  have hy := y_band m a1 a2 b1 b2 ha hb
  have hp := ay_pos m a1 a2 ha
  have hq := bx_pos m b1 b2 hb
  simp only [intersects,ca,cb,hh,vv,hv,dominates]
  omega

theorem xground_A_independent (m a1 a2 b1 b2 : Int) (ha : idx m a1 a2) (hb : idx m b1 b2)
    (hne : a1 ≠ b1 ∨ a2 ≠ b2) : ¬ intersects (xa m a1 a2) (xa m b1 b2) := by
  have hd := y_distinct m a1 a2 b1 b2 ha hb hne
  simp only [intersects,xa,hh,vv,hv]
  omega

theorem xground_B_independent (m a1 a2 b1 b2 : Int) (ha : idx m a1 a2) (hb : idx m b1 b2)
    (hne : a1 ≠ b1 ∨ a2 ≠ b2) : ¬ intersects (xb m a1 a2) (xb m b1 b2) := by
  have hd := bx_distinct m a1 a2 b1 b2 ha hb hne
  simp only [intersects,xb,hh,vv,hv]
  unfold bX at *
  omega

theorem cground_A_independent (m a1 a2 b1 b2 : Int) (ha : idx m a1 a2) (hb : idx m b1 b2)
    (hne : a1 ≠ b1 ∨ a2 ≠ b2) : ¬ intersects (ca m a1 a2) (ca m b1 b2) := by
  have hd := y_distinct m a1 a2 b1 b2 ha hb hne
  simp only [intersects,ca,hh,vv,hv]
  unfold aY at *
  omega

theorem cground_B_independent (m a1 a2 b1 b2 : Int) (ha : idx m a1 a2) (hb : idx m b1 b2)
    (hne : a1 ≠ b1 ∨ a2 ≠ b2) : ¬ intersects (cb m a1 a2) (cb m b1 b2) := by
  have hd := bx_distinct m a1 a2 b1 b2 ha hb hne
  simp only [intersects,cb,hh,vv,hv]
  unfold bX at *
  omega

-- Source definitions: standard L, x-grounded bottom, or corner on y=-x.
def valid (s : LShape) : Prop := s.h.l = s.v.x ∧ s.v.b ≤ s.h.y ∧ s.h.y ≤ s.v.t ∧ s.h.l < s.h.r ∧ s.v.b < s.v.t

theorem xa_valid (m a1 a2 : Int) (ha : idx m a1 a2) : valid (xa m a1 a2) ∧ (xa m a1 a2).v.b = 0 := by
  have h1 := ay_pos m a1 a2 ha
  have h2 := ar_pos m a1 a2 ha
  simp [valid,xa]
  omega

theorem xb_valid (m b1 b2 : Int) (hb : idx m b1 b2) : valid (xb m b1 b2) ∧ (xb m b1 b2).v.b = 0 := by
  have h := by_pos m b1 b2 hb
  simp [valid,xb]
  omega

theorem ca_valid (m a1 a2 : Int) (ha : idx m a1 a2) : valid (ca m a1 a2) ∧ (ca m a1 a2).v.b = (ca m a1 a2).h.y ∧ (ca m a1 a2).h.y = -(ca m a1 a2).h.l := by
  have h1 := ay_pos m a1 a2 ha
  have h2 := ar_pos m a1 a2 ha
  simp [valid,ca]
  omega

theorem cb_valid (m b1 b2 : Int) (hb : idx m b1 b2) : valid (cb m b1 b2) ∧ (cb m b1 b2).v.b = (cb m b1 b2).h.y ∧ (cb m b1 b2).h.y = -(cb m b1 b2).h.l := by
  have h1 := bx_pos m b1 b2 hb
  have h2 := by_pos m b1 b2 hb
  simp [valid,cb]
  omega

#print axioms xground_cross
#print axioms cground_cross
#print axioms xground_A_independent
#print axioms xground_B_independent
#print axioms cground_A_independent
#print axioms cground_B_independent
#print axioms xa_valid
#print axioms xb_valid
#print axioms ca_valid
#print axioms cb_valid

end GeoBicliqueAgent14
