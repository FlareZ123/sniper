import Lean

namespace QuotientBounded58

-- Congruence is written as divisibility of a difference. All moduli are signed.
theorem mul_congr (a x x' y y' : Int)
    (hx : a ∣ x - x') (hy : a ∣ y - y') : a ∣ x*y - x'*y' := by
  obtain ⟨u, hu⟩ := hx
  obtain ⟨v, hv⟩ := hy
  refine ⟨u*y+x'*v, ?_⟩
  grind

theorem pow_congr (a x y : Int) (n : Nat) (h : a ∣ x-y) : a ∣ x^n-y^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Int.pow_succ, Int.pow_succ]
    exact mul_congr a (x^n) (y^n) x y ih h

theorem quotient_specialize (a k H H0 L w : Int) (h m u v : Nat)
    (hH : a ∣ H-H0)
    (heq : L*H = w*((a-1)^h*(1+a*(a-1)*k)^m*k^u*(a*k-1)^v)) :
    a ∣ L*H0-w*((-1 : Int)^h*k^u*(-1 : Int)^v) := by
  have hq : a ∣ (a-1)-(-1) := by exact ⟨1, by grind⟩
  have hB : a ∣ (1+a*(a-1)*k)-1 := by exact ⟨(a-1)*k, by grind⟩
  have hC : a ∣ (a*k-1)-(-1) := by exact ⟨k, by grind⟩
  have hk : a ∣ k^u-k^u := by simp
  have hw : a ∣ w-w := by simp
  have hL : a ∣ L-L := by simp
  have hd1 := mul_congr a _ _ _ _ (pow_congr a _ _ h hq) (pow_congr a _ _ m hB)
  have hd2 := mul_congr a _ _ _ _ hd1 hk
  have hd3 := mul_congr a _ _ _ _ hd2 (pow_congr a _ _ v hC)
  have hd := mul_congr a _ _ _ _ hw hd3
  have hLH := mul_congr a _ _ _ _ hL hH
  obtain ⟨b,hb⟩ := hd
  obtain ⟨c,hc⟩ := hLH
  refine ⟨b-c, ?_⟩
  grind

-- An explicit inverse certificate suffices; no prime or positive-modulus assumption.
theorem cancel_one (a k z f : Int) (hinv : a ∣ k*z-1) (hf : a ∣ k*f) : a ∣ f := by
  obtain ⟨u,hu⟩ := hinv
  obtain ⟨v,hv⟩ := hf
  refine ⟨z*v-u*f, ?_⟩
  grind

theorem cancel_power (a k z f : Int) (r : Nat)
    (hinv : a ∣ k*z-1) (hf : a ∣ k^r*f) : a ∣ f := by
  induction r with
  | zero => simpa using hf
  | succ r ih =>
    apply ih
    apply cancel_one a k z _ hinv
    have heq : k ^ (r + 1) * f = k * (k ^ r * f) := by
      rw [Int.pow_succ]
      grind
    rw [heq] at hf
    exact hf

theorem bezout_specialize (a F G U V n : Int)
    (hF : a ∣ F) (hG : a ∣ G) (h : U*F+V*G=n) : a ∣ n := by
  obtain ⟨f,hf⟩ := hF
  obtain ⟨g,hg⟩ := hG
  refine ⟨U*f+V*g, ?_⟩
  grind

#print axioms mul_congr
#print axioms pow_congr
#print axioms quotient_specialize
#print axioms cancel_one
#print axioms cancel_power
#print axioms bezout_specialize
end QuotientBounded58
