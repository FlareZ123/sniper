import Std

/-! Core arithmetic for the common-residue exchange argument.
The monomial, minimal-witness and cyclic subgroup interfaces are explicit in prose. -/
namespace CyclicExchange3

def cap (d r z : Int) : Int := (z-r+d-1)/d

theorem cap_monotone (d r z z' : Int) (hd : 0 < d) (h : z <= z') :
    cap d r z <= cap d r z' := by
  unfold cap
  exact Int.ediv_le_ediv (by omega) (by omega)

theorem cap_period (d r z k : Int) (hd : 0 < d) :
    cap d r (z+d*k) = cap d r z+k := by
  unfold cap
  have h : z+d*k-r+d-1 = (z-r+d-1)+d*k := by omega
  rw [h, Int.mul_comm d k, Int.add_mul_ediv_right _ _ (by omega : d ≠ 0)]

theorem cap_hit_preserved (d r z k b : Int) (h : z-r=d*b+1) :
    z+d*k-r=d*(b+k)+1 := by
  rw [Int.mul_add]
  omega

-- At the left/right extreme axes, the large arm has length at least g-1 blocks.
theorem extreme_arm (g P s A : Int) (hg : 2 <= g) (hP : 0 < P)
    (hs : 0 <= s) (hsP : s < P) (hA : A=g*P-1) :
    (g-1)*P <= A-s := by
  rw [Int.sub_mul, Int.one_mul]
  omega

-- A zero increase along an extreme arm forces its scaled positive row weight to be one.
-- The premise d*a = g*B is the exact scaled block exponent, B=P*u_j.
theorem zero_arm_unit (d g a B inc : Int) (hd : 0 < d) (hg : 2 <= g)
    (ha : 1 <= a) (hB : 0 <= B) (hrel : g*B=d*a)
    (hinc : (g-1)*B <= inc) (hsmall : inc < d) : a = 1 := by
  by_cases hn : a = 1
  · exact hn
  have ha2 : 2 <= a := by omega
  have h1 : g*d <= g*((g-1)*B) := by
    have hb : (g-1)*a >= g := by
      have h := Int.mul_le_mul_of_nonneg_left ha2 (show 0 <= g-1 by omega)
      have h' : (g-1)*2 <= (g-1)*a := h
      rw [Int.mul_comm (g-1) 2, Int.two_mul] at h'
      omega
    have h := Int.mul_le_mul_of_nonneg_left hb (show 0 <= d by omega)
    calc
      g*d = d*g := by ac_rfl
      _ <= d*(g-1)*a := by simpa [Int.mul_assoc] using h
      _ = g*((g-1)*B) := by calc
        d*(g-1)*a = (g-1)*(d*a) := by ac_rfl
        _ = (g-1)*(g*B) := by rw [← hrel]
        _ = g*((g-1)*B) := by ac_rfl
  have h2 := Int.mul_lt_mul_of_pos_left (show (g-1)*B < d by omega) (show 0 < g by omega)
  omega

-- The actual cap equality gives a strict bound on the exponent increment.
theorem cap_equal_inc_lt (d r z inc : Int) (hd : 0 < d)
    (hcap : cap d r (z+inc) = cap d r z) : inc < d := by
  by_cases hn : inc < d
  · exact hn
  have hh : cap d r (z+d) <= cap d r (z+inc) :=
    cap_monotone d r _ _ hd (by omega)
  have he : cap d r (z+d) = cap d r z+1 := by
    simpa using cap_period d r z 1 hd
  omega

-- If a block exchange has positive shift delta, its shift is bounded by the opposite arm.
-- The row exponent change is d*delta = B-lambda*C.
theorem positive_exchange_bounded (d g B C lam delta inc : Int)
    (hd : 0 < d) (hg : 2 <= g) (hB : 0 <= B) (hC : 0 <= C)
    (hl : 0 <= lam) (hdelta : d*delta=B-lam*C) (hinc : (g-1)*B <= inc) :
    d*delta <= inc := by
  have hn := Int.mul_nonneg hl hC
  have hm := Int.mul_nonneg (show 0 <= g-2 by omega) hB
  rw [Int.sub_mul] at hm
  rw [Int.sub_mul, Int.one_mul] at hinc
  omega

-- In a shared row with unit scaled u-weight, its block exchange cannot increase the cap.
theorem unit_exchange_nonpositive (g a b lam delta : Int)
    (hg : 0 < g) (ha : a=1) (hb : 1 <= b) (hl : 1 <= lam)
    (hdelta : g*delta=a-lam*b) : delta <= 0 := by
  have h1 := Int.mul_nonneg (show 0 <= lam-1 by omega) (show 0 <= b by omega)
  rw [Int.sub_mul, Int.one_mul] at h1
  have h2 : 1 <= lam*b := by omega
  have hm : g*delta <= 0 := by omega
  by_cases hh : delta <= 0
  · exact hh
  have hp := Int.mul_pos hg (show 0 < delta by omega)
  omega

-- In a row without u weight, the same exchange cannot increase the cap.
theorem zero_exchange_nonpositive (d B C lam delta : Int)
    (hd : 0 < d) (hB : B=0) (hC : 0 <= C) (hl : 0 <= lam)
    (he : d*delta=B-lam*C) : delta <= 0 := by
  have h := Int.mul_nonneg hl hC
  have hm : d*delta <= 0 := by omega
  by_cases hh : delta <= 0
  · exact hh
  have hp := Int.mul_pos hd (show 0 < delta by omega)
  omega

-- If the left cap equals the meet cap, a shift no larger than the right arm fits the envelope.
theorem exchange_fit (d r zleft zmeet zright delta q : Int)
    (hd : 0 < d) (hleft : cap d r zleft = cap d r zmeet)
    (hshift : d*delta <= zright-zmeet) (hright : cap d r zright <= q) :
    cap d r (zleft+d*delta) <= q := by
  have h := cap_monotone d r (zmeet+d*delta) zright hd (by omega)
  rw [cap_period d r zmeet delta hd] at h
  rw [cap_period d r zleft delta hd, hleft]
  omega

-- A complete row of the exchange: equal-arm saturation plus scaled integral row weights.
theorem saturated_row_exchange (d g r z w zright B C a b lam delta q : Int)
    (hd : 0 < d) (hg : 2 <= g) (hB : 0 <= B) (hC : 0 <= C)
    (ha : 0 <= a) (hb : 0 <= b) (hrelB : g*B=d*a) (hrelC : g*C=d*b)
    (hl : 1 <= lam) (hdelta : d*delta=B-lam*C) (hscaled : g*delta=a-lam*b)
    (hinc : (g-1)*B <= zright-w) (hzero : C=0 -> z=w)
    (hsat : cap d r z=cap d r w ∨ cap d r zright=cap d r w)
    (hfit1 : cap d r z <= q) (hfit2 : cap d r zright <= q) :
    cap d r (z+d*delta) <= q := by
  have hbounded := positive_exchange_bounded d g B C lam delta (zright-w) hd hg hB hC (by omega) hdelta hinc
  by_cases h0 : B=0
  · have hn := zero_exchange_nonpositive d B C lam delta hd h0 hC (by omega) hdelta
    rw [cap_period d r z delta hd]
    omega
  by_cases h1 : C=0
  · exact exchange_fit d r z w zright delta q hd (by rw [hzero h1]) hbounded hfit2
  rcases hsat with h | h
  · exact exchange_fit d r z w zright delta q hd h hbounded hfit2
  · have hsmall : zright-w < d := by
      apply cap_equal_inc_lt d r w _ hd
      have he : w+(zright-w)=zright := by omega
      rw [he,h]
    have ha1 : 1 <= a := by
      by_cases ha0 : a=0
      · rw [ha0,Int.mul_zero] at hrelB
        have hp := Int.mul_pos (show 0 < g by omega) (show 0 < B by omega)
        omega
      omega
    have hb1 : 1 <= b := by
      by_cases hb0 : b=0
      · rw [hb0,Int.mul_zero] at hrelC
        have hp := Int.mul_pos (show 0 < g by omega) (show 0 < C by omega)
        omega
      omega
    have hunit := zero_arm_unit d g a B (zright-w) hd hg ha1 hB hrelB hinc hsmall
    have hn := unit_exchange_nonpositive g a b lam delta (by omega) hunit hb1 hl hscaled
    rw [cap_period d r z delta hd]
    omega

-- If neither exchange is strictly shorter, the only possibility is the equal-size unit exchange.
theorem exchange_length_dichotomy (P Q lam mu : Int)
    (hP : 0 < P) (hQ : 0 < Q) (hl : 1 <= lam) (hm : 1 <= mu) :
    P < lam*Q ∨ Q < mu*P ∨ (P=Q ∧ lam=1 ∧ mu=1) := by
  by_cases h1 : P < lam*Q
  · exact Or.inl h1
  by_cases h2 : Q < mu*P
  · exact Or.inr (Or.inl h2)
  have h3 := Int.mul_nonneg (show 0 <= lam-1 by omega) (show 0 <= Q by omega)
  have h4 := Int.mul_nonneg (show 0 <= mu-1 by omega) (show 0 <= P by omega)
  rw [Int.sub_mul, Int.one_mul] at h3 h4
  have hPQ : P=Q := by omega
  have h5 : (lam-1)*Q <= 0 := by rw [Int.sub_mul, Int.one_mul]; omega
  have h6 : (mu-1)*P <= 0 := by rw [Int.sub_mul, Int.one_mul]; omega
  have h7 : lam-1 <= 0 := by
    by_cases h : lam-1 <= 0
    · exact h
    have hp := Int.mul_pos (show 0 < lam-1 by omega) hQ
    omega
  have h8 : mu-1 <= 0 := by
    by_cases h : mu-1 <= 0
    · exact h
    have hp := Int.mul_pos (show 0 < mu-1 by omega) hP
    omega
  exact Or.inr (Or.inr (by omega))

-- Exact cap increments conserve gain under a residue-preserving exchange.
theorem gain_invariant (len capsum shiftlen shiftcaps : Int)
    (h : shiftlen=shiftcaps) :
    (len+shiftlen)-(capsum+shiftcaps)=len-capsum := by omega

#print axioms cap_monotone
#print axioms cap_period
#print axioms cap_hit_preserved
#print axioms extreme_arm
#print axioms zero_arm_unit
#print axioms cap_equal_inc_lt
#print axioms positive_exchange_bounded
#print axioms unit_exchange_nonpositive
#print axioms zero_exchange_nonpositive
#print axioms exchange_fit
#print axioms saturated_row_exchange
#print axioms exchange_length_dichotomy
#print axioms gain_invariant
end CyclicExchange3
