import BitSliced79

open BitSliced79 TwoBasis79

namespace FastLinStep50

/-- A single FastLin pivot update is exactly a scalar F5 row cancellation
    at the selected bit-plane lane. The code's table entry 5-k represents
    the field element -k for nonzero k. -/
theorem lane_pivot_cancel (x y : Packed) (i : Fin 64) (a : F)
    (hx : lane x i = bits a) (hy : lane y i = bits 1) :
    lane (padd x (pscale y (-a))) i = bits 0 := by
  rw [BitSliced79.lane_padd, BitSliced79.lane_pscale, hx, hy,
      plane_scale_exact, plane_add_exact]
  simp

/-- The same update preserves the valid-lane invariant across all 64 slots. -/
theorem valid_pivot_cancel (x y : Packed) (i : Fin 64) (a : F)
    (hx : Valid x) (hy : Valid y)
    (hxi : lane x i = bits a) (hyi : lane y i = bits 1) :
    Valid (padd x (pscale y (-a))) ∧
      lane (padd x (pscale y (-a))) i = bits 0 := by
  constructor
  · exact BitSliced79.valid_padd hx (BitSliced79.valid_pscale hy (-a))
  · exact lane_pivot_cancel x y i a hxi hyi

#print axioms lane_pivot_cancel
#print axioms valid_pivot_cancel

end FastLinStep50
