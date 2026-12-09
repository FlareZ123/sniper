import Std

namespace RectangleSlope78

-- The two separate safe relations suffice.  If neither is safe in both
-- directions, their ratios straddle in the opposite order from that
-- required for both signed transfers to fail.
theorem separate_slopes (xr yr xl yl A B Xmax Ymax : Int)
    (hA : 0<A) (hB : 0<B)
    (hr : yr≤Ymax) (hl : xl≤Xmax) :
    (yr≤Ymax ∧ yr*A≤xr*B) ∨ (xr≤Xmax ∧ xr*B≤yr*A) ∨
    (yl≤Ymax ∧ yl*A≤xl*B) ∨ (xl≤Xmax ∧ xl*B≤yl*A) := by
  by_cases hrr : yr*A≤xr*B
  · exact Or.inl ⟨hr,hrr⟩
  · by_cases hll : xl*B≤yl*A
    · exact Or.inr (Or.inr (Or.inr ⟨hl,hll⟩))
    · by_cases hxr : xr≤Xmax
      · exact Or.inr (Or.inl ⟨hxr,by omega⟩)
      · by_cases hyl : yl≤Ymax
        · exact Or.inr (Or.inr (Or.inl ⟨hyl,by omega⟩))
        · exfalso
          have hx : xl<xr := by omega
          have hy : yr<yl := by omega
          have h1 := Int.mul_lt_mul_of_pos_right hx hB
          have h2 := Int.mul_lt_mul_of_pos_right hy hA
          omega

-- c < max(m_u,m_v) forces c<=1 and costs two remainder units at c=1.
theorem new_surplus (Q c mu mv du dv D : Int)
    (hq : 2≤Q) (hc : 0≤c) (hm : c<mu ∨ c<mv)
    (hu : 0≤mu ∧ mu≤2) (hv : 0≤mv ∧ mv≤2)
    (hdu : 0≤du) (hdv : 0≤dv)
    (hcu : mu=2 → 2≤du) (hcv : mv=2 → 2≤dv)
    (hD : D≤Q*(c+1)-du-dv) : D≤2*Q-2 := by
  have hcase : c=0 ∨ c=1 := by omega
  rcases hcase with rfl|rfl
  · simp only [Int.zero_add, Int.mul_one] at hD
    omega
  · rw [show (1:Int)+1=2 by decide, Int.mul_comm Q 2] at hD
    have ht : mu=2 ∨ mv=2 := by omega
    rcases ht with h|h
    · have := hcu h; omega
    · have := hcv h; omega

theorem new_lift_threshold (k R Q n S T : Int)
    (h : k+2*n≤S+T+1) (h' : S+T≤R+2*Q-2) :
    k<R+2*Q-2*n := by omega

theorem three_block_all_rows (R n : Int) (hn : 4≤n) :
    R+2*3-2*n≤R := by omega

end RectangleSlope78

#print axioms RectangleSlope78.separate_slopes
#print axioms RectangleSlope78.new_surplus
#print axioms RectangleSlope78.new_lift_threshold
#print axioms RectangleSlope78.three_block_all_rows
