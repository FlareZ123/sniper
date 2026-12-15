import Std
namespace TwoPlusTwoProfile65

def profile (m e n f : Nat) : Nat × Nat × Nat × Nat :=
  (m + n, e + f + m * n, m * f + e * n, e * f)
def c1 (m e n f : Nat) := (profile m e n f).1
def c2 (m e n f : Nat) := (profile m e n f).2.1
def c3 (m e n f : Nat) := (profile m e n f).2.2.1
def c4 (m e n f : Nat) := (profile m e n f).2.2.2

theorem clique_product_expansion (m e n f x : Nat) :
    (1 + m*x + e*x*x) * (1 + n*x + f*x*x) =
      1 + c1 m e n f*x + c2 m e n f*x*x +
        c3 m e n f*x*x*x + c4 m e n f*x*x*x*x := by
  simp [c1,c2,c3,c4,profile,Nat.add_mul,Nat.mul_add]
  ac_rfl

theorem choose_two_le_square (m : Nat) : m*(m-1)/2 ≤ m*m := by
  calc
    m*(m-1)/2 ≤ m*(m-1) := Nat.div_le_self _ _
    _ ≤ m*m := Nat.mul_le_mul_left m (Nat.sub_le m 1)

theorem edge_count_le_square (m e : Nat)
    (hedges : e ≤ m*(m-1)/2) : e ≤ m*m :=
  Nat.le_trans hedges (choose_two_le_square m)

theorem logc1_identity_aux (m e n f a b : Nat)
    (ha : a+e = m*m) (hb : b+f = n*n) :
    (e+f+m*n)*(e+f+m*n) =
      (m+n)*(m*f+e*n) + a*b + e*e + f*f + e*f + m*n*e + m*n*f := by
  have hmn : m*n*(m*n) = (a+e)*(b+f) := by
    calc
      m*n*(m*n) = (m*m)*(n*n) := by ac_rfl
      _ = (a+e)*(b+f) := by rw [← ha, ← hb]
  calc
    (e+f+m*n)*(e+f+m*n) =
        e*e + f*f + m*n*(m*n) + e*f + e*f + m*n*e + m*n*e + m*n*f + m*n*f := by
      simp only [Nat.add_mul, Nat.mul_add]
      ac_rfl
    _ = (m+n)*(m*f+e*n) + a*b + e*e + f*f + e*f + m*n*e + m*n*f := by
      rw [hmn]
      have hmf : m*(m*f) = (a+e)*f := by calc
        m*(m*f) = (m*m)*f := by ac_rfl
        _ = (a+e)*f := by rw [← ha]
      have hne : n*(e*n) = e*(b+f) := by calc
        n*(e*n) = e*(n*n) := by ac_rfl
        _ = e*(b+f) := by rw [← hb]
      simp only [Nat.add_mul, Nat.mul_add]
      rw [hmf, hne]
      simp only [Nat.add_mul, Nat.mul_add]
      ac_rfl

theorem logc2_identity_aux (m e n f a b : Nat)
    (ha : a+e = m*m) (hb : b+f = n*n) :
    (m*f+e*n)*(m*f+e*n) =
      (e+f+m*n)*(e*f) + f*f*a + e*e*b + m*n*e*f := by
  have hmf : m*m*f*f = f*f*(a+e) := by
    calc
      m*m*f*f = (m*m)*(f*f) := by ac_rfl
      _ = (a+e)*(f*f) := by rw [← ha]
      _ = f*f*(a+e) := by ac_rfl
  have hen : e*e*n*n = e*e*(b+f) := by calc
    e*e*n*n = e*e*(n*n) := by ac_rfl
    _ = e*e*(b+f) := by rw [← hb]
  calc
    (m*f+e*n)*(m*f+e*n) = m*m*f*f + e*e*n*n + m*n*e*f + m*n*e*f := by
      simp only [Nat.add_mul, Nat.mul_add]
      ac_rfl
    _ = (e+f+m*n)*(e*f) + f*f*a + e*e*b + m*n*e*f := by
      rw [hmf, hen]
      simp only [Nat.add_mul, Nat.mul_add]
      ac_rfl

theorem logc1_identity (m e n f : Nat) (he : e ≤ m*m) (hf : f ≤ n*n) :
    c2 m e n f * c2 m e n f =
      c1 m e n f * c3 m e n f +
      (m*m-e)*(n*n-f) + e*e + f*f + e*f + m*n*e + m*n*f := by
  have ha : (m*m-e)+e = m*m := Nat.sub_add_cancel he
  have hb : (n*n-f)+f = n*n := Nat.sub_add_cancel hf
  simpa [c1,c2,c3,profile] using logc1_identity_aux m e n f (m*m-e) (n*n-f) ha hb

theorem logc2_identity (m e n f : Nat) (he : e ≤ m*m) (hf : f ≤ n*n) :
    c3 m e n f * c3 m e n f =
      c2 m e n f * c4 m e n f +
      f*f*(m*m-e) + e*e*(n*n-f) + m*n*e*f := by
  have ha : (m*m-e)+e = m*m := Nat.sub_add_cancel he
  have hb : (n*n-f)+f = n*n := Nat.sub_add_cancel hf
  simpa [c2,c3,c4,profile] using logc2_identity_aux m e n f (m*m-e) (n*n-f) ha hb

theorem log_concave_bottom (m e n f : Nat)
    (he : e ≤ m*m) (hf : f ≤ n*n) :
    c2 m e n f ≤ c1 m e n f * c1 m e n f := by
  have hsum : e+f+m*n ≤ m*m+n*n+m*n := by omega
  have hle : m*m+n*n+m*n ≤ m*m+n*n+m*n + m*n := Nat.le_add_right _ _
  calc
    c2 m e n f = e+f+m*n := rfl
    _ ≤ m*m+n*n+m*n := hsum
    _ ≤ m*m+n*n+m*n + m*n := hle
    _ = c1 m e n f * c1 m e n f := by
      simp only [c1,profile,Nat.add_mul,Nat.mul_add]
      ac_rfl

theorem log_concave_middle (m e n f : Nat) (he : e ≤ m*m) (hf : f ≤ n*n) :
    c1 m e n f * c3 m e n f ≤ c2 m e n f * c2 m e n f := by
  rw [logc1_identity m e n f he hf]
  omega

theorem log_concave_top (m e n f : Nat) (he : e ≤ m*m) (hf : f ≤ n*n) :
    c2 m e n f * c4 m e n f ≤ c3 m e n f * c3 m e n f := by
  rw [logc2_identity m e n f he hf]
  omega

theorem log_concave_bottom_strict (m e n f : Nat)
    (hm : 0 < m) (hn : 0 < n)
    (he : e ≤ m*m) (hf : f ≤ n*n) :
    c2 m e n f < c1 m e n f * c1 m e n f := by
  have hsum : e+f+m*n ≤ m*m+n*n+m*n := by omega
  have hmn : 0 < m*n := Nat.mul_pos hm hn
  have hstrict : m*m+n*n+m*n < (m+n)*(m+n) := by
    calc
      m*m+n*n+m*n < m*m+n*n+m*n + m*n := Nat.lt_add_of_pos_right hmn
      _ = (m+n)*(m+n) := by simp only [Nat.add_mul, Nat.mul_add]; ac_rfl
  exact Nat.lt_of_le_of_lt hsum hstrict

theorem log_concave_middle_strict (m e n f : Nat)
    (hm : 0 < m) (hn : 0 < n)
    (he : e ≤ m*m) (hf : f ≤ n*n) :
    c1 m e n f * c3 m e n f < c2 m e n f * c2 m e n f := by
  rw [logc1_identity m e n f he hf]
  by_cases he0 : e = 0
  · by_cases hf0 : f = 0
    · have hm2 : 0 < m*m := Nat.mul_pos hm hm
      have hn2 : 0 < n*n := Nat.mul_pos hn hn
      have hprod : 0 < (m*m)*(n*n) := Nat.mul_pos hm2 hn2
      simpa [he0,hf0] using hprod
    · have hfpos : 0 < f := Nat.pos_of_ne_zero hf0
      have hprod : 0 < f*f := Nat.mul_pos hfpos hfpos
      omega
  · have hepos : 0 < e := Nat.pos_of_ne_zero he0
    have hprod : 0 < e*e := Nat.mul_pos hepos hepos
    omega

theorem log_concave_top_strict (m e n f : Nat)
    (hm : 0 < m) (hn : 0 < n)
    (he : e ≤ m*m) (hf : f ≤ n*n)
    (hedge : 0 < e ∨ 0 < f) :
    c2 m e n f * c4 m e n f < c3 m e n f * c3 m e n f := by
  rw [logc2_identity m e n f he hf]
  by_cases he0 : e = 0
  · have hfpos : 0 < f := by omega
    have hm2 : 0 < m*m := Nat.mul_pos hm hm
    have hprod : 0 < f*f*(m*m) := Nat.mul_pos (Nat.mul_pos hfpos hfpos) hm2
    simpa [he0] using hprod
  · have hepos : 0 < e := Nat.pos_of_ne_zero he0
    by_cases hf0 : f = 0
    · have hn2 : 0 < n*n := Nat.mul_pos hn hn
      have hprod : 0 < e*e*(n*n) := Nat.mul_pos (Nat.mul_pos hepos hepos) hn2
      simpa [hf0] using hprod
    · have hfpos : 0 < f := Nat.pos_of_ne_zero hf0
      have hprod : 0 < m*n*e*f :=
        Nat.mul_pos (Nat.mul_pos (Nat.mul_pos hm hn) hepos) hfpos
      omega


def linearWeight (w1 w2 w3 w4 m e n f : Nat) : Nat :=
  w1*c1 m e n f + w2*c2 m e n f + w3*c3 m e n f + w4*c4 m e n f

def hankelWeight (w1 w2 w3 w4 m e n f : Nat) : Nat :=
  w1*m + w1*n + w2*e + w2*f + w2*m*n + w3*m*f + w3*e*n + w4*e*f

/-- Every linear functional on the four profile coordinates is a symmetric
    Hankel bilinear form on the two side profiles (1,m,e) and (1,n,f). -/
theorem support_weight_hankel (w1 w2 w3 w4 m e n f : Nat) :
    linearWeight w1 w2 w3 w4 m e n f =
      hankelWeight w1 w2 w3 w4 m e n f := by
  simp [linearWeight,hankelWeight,c1,c2,c3,c4,profile,Nat.mul_add]
  ac_rfl

end TwoPlusTwoProfile65
