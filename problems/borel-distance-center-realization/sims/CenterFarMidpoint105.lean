import Std

/-! Exact integer-grid certificate for the sharp far-midpoint diameter bound.
The real-line argument uses density of the grids and closedness separately. -/
namespace CenterFarMidpoint105

def FarClosed (H : Int → Prop) (q : Int) : Prop :=
  ∀ x y m, H x → H y → 56*q ≤ y-x → 2*m = x+y → H m

theorem seed (H : Int → Prop) (q : Int) (hq : 0 < q)
    (mc : FarClosed H q) (h0 : H 0) (h128 : H (128*q)) :
    H (31*q) ∧ H (32*q) ∧ H (93*q) ∧ H (94*q) ∧ H (95*q) ∧ H (96*q) := by
  have h64 : H (64*q) := mc 0 (128*q) (64*q) h0 h128 (by omega) (by omega)
  have h32 : H (32*q) := mc 0 (64*q) (32*q) h0 h64 (by omega) (by omega)
  have h96 : H (96*q) := mc (64*q) (128*q) (96*q) h64 h128 (by omega) (by omega)
  have h48 : H (48*q) := mc 0 (96*q) (48*q) h0 h96 (by omega) (by omega)
  have h88 : H (88*q) := mc (48*q) (128*q) (88*q) h48 h128 (by omega) (by omega)
  have h44 : H (44*q) := mc 0 (88*q) (44*q) h0 h88 (by omega) (by omega)
  have h60 : H (60*q) := mc (32*q) (88*q) (60*q) h32 h88 (by omega) (by omega)
  have h30 : H (30*q) := mc 0 (60*q) (30*q) h0 h60 (by omega) (by omega)
  have h86 : H (86*q) := mc (44*q) (128*q) (86*q) h44 h128 (by omega) (by omega)
  have h94 : H (94*q) := mc (60*q) (128*q) (94*q) h60 h128 (by omega) (by omega)
  have h58 : H (58*q) := mc (30*q) (86*q) (58*q) h30 h86 (by omega) (by omega)
  have h62 : H (62*q) := mc (30*q) (94*q) (62*q) h30 h94 (by omega) (by omega)
  have h93 : H (93*q) := mc (58*q) (128*q) (93*q) h58 h128 (by omega) (by omega)
  have h95 : H (95*q) := mc (62*q) (128*q) (95*q) h62 h128 (by omega) (by omega)
  have h31 : H (31*q) := mc 0 (62*q) (31*q) h0 h62 (by omega) (by omega)
  exact ⟨h31,h32,h93,h94,h95,h96⟩

theorem quarter_step (H : Int → Prop) (q x a y : Int) (hq : 0 < q)
    (mc : FarClosed H q) (h0 : H 0) (hx : H x) (ha : H a)
    (hxlo : 31*q ≤ x) (hxhi : x ≤ 32*q)
    (halo : 93*q ≤ a) (hahi : a ≤ 96*q) (heq : 4*y=x+a) : H y := by
  have hmid : H (2*y) := mc x a (2*y) hx ha (by omega) (by omega)
  exact mc 0 (2*y) y h0 hmid (by omega) (by omega)

theorem cover_scaled (p y : Int) (hp : 0 < p) (hlo : 124*p ≤ y) (hhi : y ≤ 128*p) :
    ∃ x a : Int, 31*p ≤ x ∧ x ≤ 32*p ∧
      (a = 93*p ∨ a = 94*p ∨ a = 95*p ∨ a = 96*p) ∧ y = x+a := by
  by_cases h1 : y ≤ 125*p
  · exact ⟨y-93*p,93*p,by omega,by omega,Or.inl rfl,by omega⟩
  by_cases h2 : y ≤ 126*p
  · exact ⟨y-94*p,94*p,by omega,by omega,Or.inr (Or.inl rfl),by omega⟩
  by_cases h3 : y ≤ 127*p
  · exact ⟨y-95*p,95*p,by omega,by omega,Or.inr (Or.inr (Or.inl rfl)),by omega⟩
  · exact ⟨y-96*p,96*p,by omega,by omega,Or.inr (Or.inr (Or.inr rfl)),by omega⟩

theorem pow4_pos (n : Nat) : 0 < (4:Int)^n := by
  induction n with
  | zero => decide
  | succ n ih => rw [Int.pow_succ]; omega

theorem filled_grid (n : Nat) (H : Int → Prop)
    (mc : FarClosed H ((4:Int)^n)) (h0 : H 0) (h128 : H (128*(4:Int)^n)) :
    ∀ y : Int, 31*(4:Int)^n ≤ y → y ≤ 32*(4:Int)^n → H y := by
  induction n generalizing H with
  | zero =>
    simp only [Int.pow_zero, Int.mul_one] at *
    have s := seed H 1 (by decide) mc h0 h128
    intro y hlo hhi
    have heq : y=31 ∨ y=32 := by omega
    rcases heq with heq|heq
    · simpa [heq] using s.1
    · simpa [heq] using s.2.1
  | succ n ih =>
    let p : Int := (4:Int)^n
    have hp : 0 < p := pow4_pos n
    have he : (4:Int)^(n+1)=4*p := by rw [Int.pow_succ]; simp [p,Int.mul_comm]
    rw [he] at mc h128 ⊢
    let H' : Int → Prop := fun t => H (4*t)
    have mc' : FarClosed H' p := by
      intro x y m hx hy hgap hm
      exact mc (4*x) (4*y) (4*m) hx hy (by omega) (by omega)
    have h0' : H' 0 := by simpa [H'] using h0
    have h128' : H' (128*p) := by
      change H (4*(128*p))
      rw [show 4*(128*p) = 128*(4*p) by omega]
      exact h128
    have prev := ih H' mc' h0' h128'
    have s := seed H (4*p) (by omega) mc h0 h128
    intro y hlo hhi
    obtain ⟨x,a,hxl,hxh,ha,hy⟩ := cover_scaled p y hp (by omega) (by omega)
    have hx : H (4*x) := prev x hxl hxh
    have haH : H (4*a) := by
      rcases ha with ha|ha|ha|ha
      · have heq : 4*a = 93*(4*p) := by omega
        rw [heq]; exact s.2.2.1
      · have heq : 4*a = 94*(4*p) := by omega
        rw [heq]; exact s.2.2.2.1
      · have heq : 4*a = 95*(4*p) := by omega
        rw [heq]; exact s.2.2.2.2.1
      · have heq : 4*a = 96*(4*p) := by omega
        rw [heq]; exact s.2.2.2.2.2
    have har : 93*p ≤ a ∧ a ≤ 96*p := by rcases ha with h|h|h|h <;> omega
    exact quarter_step H (4*p) (4*x) (4*a) y (by omega) mc h0 hx haH
      (by omega) (by omega) (by omega) (by omega) (by omega)

#print axioms seed
#print axioms quarter_step
#print axioms cover_scaled
#print axioms filled_grid
end CenterFarMidpoint105
