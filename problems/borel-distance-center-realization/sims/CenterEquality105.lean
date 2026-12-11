import Std

/-! Strict far-midpoint equality classification: certificate for the
interval-forcing step with additional seed 17/32. -/
namespace CenterEquality105

def FarClosed (H : Int → Prop) (q : Int) : Prop :=
  ∀ x y m, H x → H y → 224*q < y-x → 2*m = x+y → H m

theorem seed (H : Int → Prop) (q : Int) (hq : 0 < q)
    (mc : FarClosed H q) (h0 : H 0) (h512 : H (512*q)) (h272 : H (272*q)) :
    H (128*q) ∧ H (129*q) ∧ H (384*q) ∧ H (385*q) ∧ H (386*q) ∧ H (387*q) := by
  have h136 : H (136*q) := mc 0 (272*q) (136*q) h0 h272 (by omega) (by omega)
  have h256 : H (256*q) := mc 0 (512*q) (256*q) h0 h512 (by omega) (by omega)
  have h392 : H (392*q) := mc (272*q) (512*q) (392*q) h272 h512 (by omega) (by omega)
  have h128 : H (128*q) := mc 0 (256*q) (128*q) h0 h256 (by omega) (by omega)
  have h264 : H (264*q) := mc (136*q) (392*q) (264*q) h136 h392 (by omega) (by omega)
  have h384 : H (384*q) := mc (256*q) (512*q) (384*q) h256 h512 (by omega) (by omega)
  have h132 : H (132*q) := mc 0 (264*q) (132*q) h0 h264 (by omega) (by omega)
  have h260 : H (260*q) := mc (128*q) (392*q) (260*q) h128 h392 (by omega) (by omega)
  have h388 : H (388*q) := mc (264*q) (512*q) (388*q) h264 h512 (by omega) (by omega)
  have h258 : H (258*q) := mc (128*q) (388*q) (258*q) h128 h388 (by omega) (by omega)
  have h262 : H (262*q) := mc (132*q) (392*q) (262*q) h132 h392 (by omega) (by omega)
  have h386 : H (386*q) := mc (260*q) (512*q) (386*q) h260 h512 (by omega) (by omega)
  have h129 : H (129*q) := mc 0 (258*q) (129*q) h0 h258 (by omega) (by omega)
  have h385 : H (385*q) := mc (258*q) (512*q) (385*q) h258 h512 (by omega) (by omega)
  have h387 : H (387*q) := mc (262*q) (512*q) (387*q) h262 h512 (by omega) (by omega)
  exact ⟨h128,h129,h384,h385,h386,h387⟩

theorem quarter_step (H : Int → Prop) (q x a y : Int) (hq : 0 < q)
    (mc : FarClosed H q) (h0 : H 0) (hx : H x) (ha : H a)
    (hxlo : 128*q ≤ x) (hxhi : x ≤ 129*q)
    (halo : 384*q ≤ a) (hahi : a ≤ 387*q) (heq : 4*y=x+a) : H y := by
  have hmid : H (2*y) := mc x a (2*y) hx ha (by omega) (by omega)
  exact mc 0 (2*y) y h0 hmid (by omega) (by omega)

theorem cover_scaled (p y : Int) (hp : 0 < p) (hlo : 512*p ≤ y) (hhi : y ≤ 516*p) :
    ∃ x a : Int, 128*p ≤ x ∧ x ≤ 129*p ∧
      (a = 384*p ∨ a = 385*p ∨ a = 386*p ∨ a = 387*p) ∧ y = x+a := by
  by_cases h1 : y ≤ 513*p
  · exact ⟨y-384*p,384*p,by omega,by omega,Or.inl rfl,by omega⟩
  by_cases h2 : y ≤ 514*p
  · exact ⟨y-385*p,385*p,by omega,by omega,Or.inr (Or.inl rfl),by omega⟩
  by_cases h3 : y ≤ 515*p
  · exact ⟨y-386*p,386*p,by omega,by omega,Or.inr (Or.inr (Or.inl rfl)),by omega⟩
  · exact ⟨y-387*p,387*p,by omega,by omega,Or.inr (Or.inr (Or.inr rfl)),by omega⟩

theorem pow4_pos (n : Nat) : 0 < (4:Int)^n := by
  induction n with
  | zero => decide
  | succ n ih => rw [Int.pow_succ]; omega

theorem filled_grid (n : Nat) (H : Int → Prop)
    (mc : FarClosed H ((4:Int)^n)) (h0 : H 0)
    (h512 : H (512*(4:Int)^n)) (h272 : H (272*(4:Int)^n)) :
    ∀ y : Int, 128*(4:Int)^n ≤ y → y ≤ 129*(4:Int)^n → H y := by
  induction n generalizing H with
  | zero =>
    simp only [Int.pow_zero, Int.mul_one] at *
    have s := seed H 1 (by decide) mc h0 h512 h272
    intro y hlo hhi
    have heq : y=128 ∨ y=129 := by omega
    rcases heq with heq|heq
    · simpa [heq] using s.1
    · simpa [heq] using s.2.1
  | succ n ih =>
    let p : Int := (4:Int)^n
    have hp : 0 < p := pow4_pos n
    have he : (4:Int)^(n+1)=4*p := by rw [Int.pow_succ]; simp [p,Int.mul_comm]
    rw [he] at mc h512 h272 ⊢
    let H' : Int → Prop := fun t => H (4*t)
    have mc' : FarClosed H' p := by
      intro x y m hx hy hgap hm
      exact mc (4*x) (4*y) (4*m) hx hy (by omega) (by omega)
    have h0' : H' 0 := by simpa [H'] using h0
    have h512' : H' (512*p) := by
      change H (4*(512*p))
      rw [show 4*(512*p) = 512*(4*p) by omega]
      exact h512
    have h272' : H' (272*p) := by
      change H (4*(272*p))
      rw [show 4*(272*p) = 272*(4*p) by omega]
      exact h272
    have prev := ih H' mc' h0' h512' h272'
    have s := seed H (4*p) (by omega) mc h0 h512 h272
    intro y hlo hhi
    obtain ⟨x,a,hxl,hxh,ha,hy⟩ := cover_scaled p y hp (by omega) (by omega)
    have hx : H (4*x) := prev x hxl hxh
    have haH : H (4*a) := by
      rcases ha with ha|ha|ha|ha
      · have heq : 4*a = 384*(4*p) := by omega
        rw [heq]; exact s.2.2.1
      · have heq : 4*a = 385*(4*p) := by omega
        rw [heq]; exact s.2.2.2.1
      · have heq : 4*a = 386*(4*p) := by omega
        rw [heq]; exact s.2.2.2.2.1
      · have heq : 4*a = 387*(4*p) := by omega
        rw [heq]; exact s.2.2.2.2.2
    have har : 384*p ≤ a ∧ a ≤ 387*p := by rcases ha with h|h|h|h <;> omega
    exact quarter_step H (4*p) (4*x) (4*a) y (by omega) mc h0 hx haH
      (by omega) (by omega) (by omega) (by omega) (by omega)

#print axioms seed
#print axioms quarter_step
#print axioms cover_scaled
#print axioms filled_grid
end CenterEquality105
