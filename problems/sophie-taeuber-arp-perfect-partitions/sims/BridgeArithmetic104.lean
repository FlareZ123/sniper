import Std

namespace BridgeArithmetic104

-- The only positive same-square-class pair at distance six is 2,8.
theorem no_same_squareclass_six (d u v : Nat) (hd : 0 < d)
    (hu : 0 < u) (huv : u < v) (ha : 3 <= d * u * u)
    (he : d * v * v = d * u * u + 6) : False := by
  have hfac : d * ((v - u) * (v + u)) = 6 := by
    have hv : v - u + u = v := Nat.sub_add_cancel (Nat.le_of_lt huv)
    grind
  have hp : 1 <= v - u := by omega
  have hs : 3 <= v + u := by omega
  have hthree : 3 <= (v - u) * (v + u) := by
    calc
      3 = 1 * 3 := by decide
      _ <= (v - u) * (v + u) := by exact Nat.mul_le_mul hp hs
  have hdle : d <= 2 := by
    by_cases h : d <= 2
    · exact h
    · have hh : 3 <= d := by omega
      have hm := Nat.mul_le_mul hh hthree
      omega
  rcases Nat.eq_zero_or_pos (d - 1) with hz | hz
  · have hd1 : d = 1 := by omega
    subst d
    have hu4 : u * u % 4 = 0 ∨ u * u % 4 = 1 := by
      rw [Nat.mul_mod]
      have h : u % 4 < 4 := Nat.mod_lt _ (by decide)
      have hc : u % 4 = 0 ∨ u % 4 = 1 ∨ u % 4 = 2 ∨ u % 4 = 3 := by omega
      rcases hc with h0 | h1 | h2 | h3 <;> simp [*]
    have hv4 : v * v % 4 = 0 ∨ v * v % 4 = 1 := by
      rw [Nat.mul_mod]
      have h : v % 4 < 4 := Nat.mod_lt _ (by decide)
      have hc : v % 4 = 0 ∨ v % 4 = 1 ∨ v % 4 = 2 ∨ v % 4 = 3 := by omega
      rcases hc with h0 | h1 | h2 | h3 <;> simp [*]
    simp at he
    omega
  · have hd2 : d = 2 := by omega
    subst d
    have hprod : (v - u) * (v + u) = 3 := by omega
    have hsum : v + u <= 3 := by
      have hm := Nat.mul_le_mul_right (v + u) hp
      omega
    have hu1 : u = 1 := by omega
    subst u
    omega

-- At distance twelve the only positive same-square-class pair is 4,16.
private theorem small_twelve : ∀ (d : Fin 5) (u v : Fin 13),
    0 < d.val → 0 < u.val → u.val < v.val → 5 <= d.val * u.val * u.val →
    d.val * v.val * v.val = d.val * u.val * u.val + 12 → False := by decide

theorem no_same_squareclass_twelve (d u v : Nat) (hd : 0 < d)
    (hu : 0 < u) (huv : u < v) (ha : 5 <= d * u * u)
    (he : d * v * v = d * u * u + 12) : False := by
  have hfac : d * ((v - u) * (v + u)) = 12 := by
    have hv : v - u + u = v := Nat.sub_add_cancel (Nat.le_of_lt huv)
    grind
  have hp : 1 <= v-u := by omega
  have hs : 3 <= v+u := by omega
  have hthree : 3 <= (v-u)*(v+u) := by
    exact Nat.mul_le_mul hp hs
  have hdle : d <= 4 := by
    by_cases h : d <= 4
    · exact h
    · have h5 : 5 <= d := by omega
      have hm := Nat.mul_le_mul h5 hthree
      omega
  have hsum : v+u <= 12 := by
    have hm := Nat.mul_le_mul_right (v+u) hp
    have hm2 := Nat.mul_le_mul_right ((v-u)*(v+u)) (show 1 <= d by omega)
    omega
  exact small_twelve ⟨d, by omega⟩ ⟨u, by omega⟩ ⟨v, by omega⟩ hd hu huv ha he

theorem cap_residual_scale (r m a b g p q : Int)
    (hn : a = g * p) (hz : b = g * q) :
    r*b*b - a*a*(r + 6*m) = g*g*(r*q*q - p*p*(r+6*m)) := by
  grind

theorem residual_divisor_bound (g e k : Int) (hg : 0 < g)
    (he : e = g*g*k) (hk : k ≠ 0) : g*g <= e.natAbs := by
  have h : 0 < g*g := Int.mul_pos hg hg
  have h2 : 1 <= k.natAbs := by omega
  have habs : e.natAbs = (g*g).natAbs * k.natAbs := by
    rw [he, Int.natAbs_mul]
  have hm := Nat.mul_le_mul_left (g*g).natAbs h2
  omega

theorem band_mean_scale (r n z z' g n0 z0 z0' : Int)
    (hn : n = g*n0) (hz : z = g*z0) (hz' : z' = g*z0') :
    r*(z*z-z'*z')-6*n*n = g*g*(r*(z0*z0-z0'*z0')-6*n0*n0) := by
  grind

theorem band_cap_scale (m n z z' g n0 z0 z0' : Int)
    (hn : n = g*n0) (hz : z = g*z0) (hz' : z' = g*z0') :
    z*z-n*n-m*(z*z-z'*z') = g*g*(z0*z0-n0*n0-m*(z0*z0-z0'*z0')) := by
  grind

theorem width_anchor_det (b n n' z z' g g' : Int)
    (hn : n=b*g) (hn' : n'=b*g') : b ∣ z*n'-z'*n := by
  refine ⟨z*g'-z'*g, ?_⟩
  grind

theorem high_congruence (w j q b : Int) (hb : b=9*w-2*q*j) :
    2*j ∣ 9*w-b := by
  refine ⟨q, ?_⟩
  grind

theorem high_identity (w z k B j q : Int)
    (hB : B=6*z*z-k*w*(2*z-w)) (hj : j=(2*k-3)*w-6*z)
    (hq : q=k-3) : 9*w*w-2*q*w*j+j*j=6*B := by
  grind

#print axioms no_same_squareclass_twelve
#print axioms band_mean_scale
#print axioms band_cap_scale
#print axioms width_anchor_det
#print axioms high_congruence
#print axioms high_identity
#print axioms no_same_squareclass_six
#print axioms cap_residual_scale
#print axioms residual_divisor_bound
end BridgeArithmetic104
