import Std

namespace SelectorTrade78

-- All weights are integer multiples of a common positive denominator D.
-- The three row families sum to hs0, hs1, hs2, and the endpoint rows
-- and a=1 middle row supply he0, he2 and hm.
theorem mixed_trade_impossible
    (b D A1 Ab1 C0 C2 B2 sa sb : Nat)
    (hb : 3 ≤ b) (hD : 0 < D)
    (hs0 : 2*sa + 2*sb + b*C0 = b*D)
    (hs2 : 2*sa + 2*sb + b*C2 = b*D)
    (hs1 : 2*sa + 2*sb = (b-1)*D)
    (he0 : A1+C0=D) (he2 : Ab1+C2=D)
    (hm : A1+Ab1+B2=D) : False := by
  have hsplit : b*D = (b-1)*D+D := by
    calc
      b*D = ((b-1)+1)*D := by rw [Nat.sub_add_cancel (by omega : 1 ≤ b)]
      _ = (b-1)*D+D := by simp [Nat.add_mul]
  have hc0 : b*C0=D := by omega
  have hc2 : b*C2=D := by omega
  have h3c0 := Nat.mul_le_mul_right C0 hb
  have h3c2 := Nat.mul_le_mul_right C2 hb
  omega

-- If the complements of two candidate families give the same star test on
-- all sufficiently small subsets, the anchors either coincide or both are
-- outside the shared ground set.  The following is the combinatorial end
-- of the two-free-set core obstruction, abstracted to membership predicates.
theorem mutually_contained_impossible {X : Type} (x y z : X)
    (W W' W'' : X → Prop)
    (hdisj : ∀ a, W a → W' a → False)
    (hx'' : W'' x) (hy'' : W'' y) (hz'' : ¬ W'' z)
    (hfirst : x ≠ z → W'' x → W z)
    (hsecond : y ≠ z → W'' y → W' z) : False := by
  have hxz : x ≠ z := by intro h; exact hz'' (h ▸ hx'')
  have hyz : y ≠ z := by intro h; exact hz'' (h ▸ hy'')
  exact hdisj z (hfirst hxz hx'') (hsecond hyz hy'')

#print axioms mixed_trade_impossible
#print axioms mutually_contained_impossible
end SelectorTrade78
