import Std

theorem reflectedDepth (u v h b : Int) (p r : Nat)
    (hb : 0 < b) (hu : u + v + (p : Int)*b = h+b)
    (hv : u + v + (r : Int)*b = h+b) : p = r := by
  have he : (p : Int)*b = (r : Int)*b := by omega
  have hm : (p : Int) = (r : Int) := Int.eq_of_mul_eq_mul_right (Int.ne_of_gt hb) he
  omega

theorem maxDepth (u v star b : Int) (p p0 : Nat)
    (hb : 0 < b) (hbase : star ≤ u+v)
    (he : u+v+(p : Int)*b = star+(p0 : Int)*b) : p ≤ p0 := by
  by_cases hn : p ≤ p0
  · exact hn
  · exfalso
    have hp : (p0 : Int) < (p : Int) := by omega
    have hx := Int.mul_lt_mul_of_pos_right hp hb
    omega

theorem interiorOffset (b a j : Int) (k p : Nat) (hb : 0<b)
    (_ha : 0<j*a) (hja : j*a<b) (hk : k<p) :
    (k : Int)*b+j*a < (p : Int)*b := by
  have hkp : (k : Int)+1 ≤ (p : Int) := by omega
  have hmul := Int.mul_le_mul_of_nonneg_right hkp (Int.le_of_lt hb)
  rw [Int.add_mul, Int.one_mul] at hmul
  omega

theorem activeCarry (g b : Int) (period k r : Nat) (delta : Int)
    (hperiod : (period : Int)*g = delta*b)
    (_hr : r≤k) (hk : k<period) :
    ((r : Int) - (k : Int)-1)*g+delta*b =
      ((r : Int)+(period : Int)-(k : Int)-1)*g ∧
      0 ≤ (r : Int)+(period : Int)-(k : Int)-1 := by
  constructor
  · rw [← hperiod]
    simp only [Int.sub_mul, Int.add_mul, Int.one_mul]
    omega
  · omega

theorem cornerBelowTop (pc p0 : Nat) (b offset : Int)
    (hb : 0<b) (hp : pc<p0) (ho : offset<b) :
    (pc : Int)*b+offset < (p0 : Int)*b := by
  have hp' : (pc : Int)+1 ≤ (p0 : Int) := by omega
  have hmul := Int.mul_le_mul_of_nonneg_right hp' (Int.le_of_lt hb)
  rw [Int.add_mul, Int.one_mul] at hmul
  omega

theorem periodMinusCorner (b jalpha : Int) (p0 : Nat)
    (hb : 0<b) (hp : 1≤p0) (hj : 0<jalpha) :
    (1-(p0 : Int))*b-jalpha < 0 := by
  have h : 1-(p0 : Int) ≤ 0 := by omega
  have hm := Int.mul_nonpos_of_nonpos_of_nonneg h (Int.le_of_lt hb)
  omega

theorem cornerCount (t k e n : Nat) (hk : 1≤k) (hn : n=k+t+e) :
    t+1≤n ∧ (n=t+1 → k=1 ∧ e=0) := by omega

#print axioms reflectedDepth
#print axioms maxDepth
#print axioms interiorOffset
#print axioms activeCarry
#print axioms cornerBelowTop
#print axioms periodMinusCorner
#print axioms cornerCount
