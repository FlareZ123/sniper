import Std

/-! Finite certificate at the sharp closed-core threshold 2/5 of the
hull diameter. Real density, interval amplification and Baire remain analytic. -/
namespace CenterCore105

def FarClosed (H : Int → Prop) (q : Int) : Prop :=
  ∀ x y m, H x → H y → 512*q < 5*(y-x) → 2*m = x+y → H m

theorem seed (H : Int → Prop) (q : Int) (hq : 0 < q)
    (mc : FarClosed H q) (h0 : H 0) (h256 : H (256*q)) :
    H (128*q) ∧ H (144*q) ∧ H (64*q) ∧ H (72*q) ∧ H (80*q) ∧ H (88*q) := by
  have h128 : H (128*q) := mc 0 (256*q) (128*q) h0 h256 (by omega) (by omega)
  have h64 : H (64*q) := mc 0 (128*q) (64*q) h0 h128 (by omega) (by omega)
  have h192 : H (192*q) := mc (128*q) (256*q) (192*q) h128 h256 (by omega) (by omega)
  have h96 : H (96*q) := mc 0 (192*q) (96*q) h0 h192 (by omega) (by omega)
  have h160 : H (160*q) := mc (64*q) (256*q) (160*q) h64 h256 (by omega) (by omega)
  have h80 : H (80*q) := mc 0 (160*q) (80*q) h0 h160 (by omega) (by omega)
  have h176 : H (176*q) := mc (96*q) (256*q) (176*q) h96 h256 (by omega) (by omega)
  have h88 : H (88*q) := mc 0 (176*q) (88*q) h0 h176 (by omega) (by omega)
  have h120 : H (120*q) := mc (64*q) (176*q) (120*q) h64 h176 (by omega) (by omega)
  have h60 : H (60*q) := mc 0 (120*q) (60*q) h0 h120 (by omega) (by omega)
  have h140 : H (140*q) := mc (88*q) (192*q) (140*q) h88 h192 (by omega) (by omega)
  have h172 : H (172*q) := mc (88*q) (256*q) (172*q) h88 h256 (by omega) (by omega)
  have h188 : H (188*q) := mc (120*q) (256*q) (188*q) h120 h256 (by omega) (by omega)
  have h86 : H (86*q) := mc 0 (172*q) (86*q) h0 h172 (by omega) (by omega)
  have h94 : H (94*q) := mc 0 (188*q) (94*q) h0 h188 (by omega) (by omega)
  have h124 : H (124*q) := mc (60*q) (188*q) (124*q) h60 h188 (by omega) (by omega)
  have h198 : H (198*q) := mc (140*q) (256*q) (198*q) h140 h256 (by omega) (by omega)
  have h146 : H (146*q) := mc (94*q) (198*q) (146*q) h94 h198 (by omega) (by omega)
  have h190 : H (190*q) := mc (124*q) (256*q) (190*q) h124 h256 (by omega) (by omega)
  have h95 : H (95*q) := mc 0 (190*q) (95*q) h0 h190 (by omega) (by omega)
  have h201 : H (201*q) := mc (146*q) (256*q) (201*q) h146 h256 (by omega) (by omega)
  have h148 : H (148*q) := mc (95*q) (201*q) (148*q) h95 h201 (by omega) (by omega)
  have h202 : H (202*q) := mc (148*q) (256*q) (202*q) h148 h256 (by omega) (by omega)
  have h144 : H (144*q) := mc (86*q) (202*q) (144*q) h86 h202 (by omega) (by omega)
  have h72 : H (72*q) := mc 0 (144*q) (72*q) h0 h144 (by omega) (by omega)
  exact ⟨h128,h144,h64,h72,h80,h88⟩

theorem quarter_step (H : Int → Prop) (q x a y : Int) (hq : 0 < q)
    (mc : FarClosed H q) (h256 : H (256*q)) (hx : H x) (ha : H a)
    (hxlo : 128*q ≤ x) (hxhi : x ≤ 144*q)
    (halo : 64*q ≤ a) (hahi : a ≤ 88*q)
    (heq : 4*y=x+256*q+2*a) : H y := by
  have hb : H (2*y-a) := mc x (256*q) (2*y-a) hx h256 (by omega) (by omega)
  exact mc a (2*y-a) y ha hb (by omega) (by omega)

theorem pow4_pos (n : Nat) : 0 < (4:Int)^n := by
  induction n with
  | zero => decide
  | succ n ih => rw [Int.pow_succ]; omega

theorem filled_grid (n : Nat) (H : Int → Prop)
    (mc : FarClosed H ((4:Int)^n)) (h0 : H 0) (h256 : H (256*(4:Int)^n)) :
    ∀ k : Int, 0 ≤ k → k ≤ (4:Int)^n → H (128*(4:Int)^n+16*k) := by
  induction n generalizing H with
  | zero =>
    simp only [Int.pow_zero, Int.mul_one] at *
    have s := seed H 1 (by decide) mc h0 h256
    intro k hklo hkhi
    have heq : k=0 ∨ k=1 := by omega
    rcases heq with heq|heq
    · simpa [heq] using s.1
    · simpa [heq] using s.2.1
  | succ n ih =>
    let p : Int := (4:Int)^n
    have hp : 0 < p := pow4_pos n
    have he : (4:Int)^(n+1)=4*p := by rw [Int.pow_succ]; simp [p,Int.mul_comm]
    rw [he] at mc h256 ⊢
    let H' : Int → Prop := fun t => H (4*t)
    have mc' : FarClosed H' p := by
      intro x y m hx hy hgap hm
      exact mc (4*x) (4*y) (4*m) hx hy (by omega) (by omega)
    have h0' : H' 0 := by simpa [H'] using h0
    have h256' : H' (256*p) := by
      change H (4*(256*p))
      rw [show 4*(256*p) = 256*(4*p) by omega]
      exact h256
    have prev := ih H' mc' h0' h256'
    have s := seed H (4*p) (by omega) mc h0 h256
    intro k hklo hkhi
    have step : ∀ j k0 a : Int, 0 ≤ k0 → k0 ≤ p → k=j*p+k0 →
        a=(64+8*j)*(4*p) → 0 ≤ j → j ≤ 3 → H a → H (128*(4*p)+16*k) := by
      intro j k0 a hk0lo hk0hi hk heq hjlo hjhi ha
      have hx : H (4*(128*p+16*k0)) := prev k0 hk0lo hk0hi
      -- Avoid a variable product in omega by fixing the four choices of j.
      have hj : j=0 ∨ j=1 ∨ j=2 ∨ j=3 := by omega
      rcases hj with hj|hj|hj|hj <;> subst j <;> subst a <;>
        exact quarter_step H (4*p) (4*(128*p+16*k0)) _ _ (by omega) mc h256 hx ha
          (by omega) (by omega) (by omega) (by omega) (by omega)
    by_cases h1 : k ≤ p
    · exact step 0 k (64*(4*p)) hklo h1 (by simp) (by simp) (by decide) (by decide) s.2.2.1
    by_cases h2 : k ≤ 2*p
    · exact step 1 (k-p) (72*(4*p)) (by omega) (by omega) (by omega) (by simp) (by decide) (by decide) s.2.2.2.1
    by_cases h3 : k ≤ 3*p
    · exact step 2 (k-2*p) (80*(4*p)) (by omega) (by omega) (by omega) (by simp) (by decide) (by decide) s.2.2.2.2.1
    · exact step 3 (k-3*p) (88*(4*p)) (by omega) (by omega) (by omega) (by simp) (by decide) (by decide) s.2.2.2.2.2

def merge (a b ar br : Bool) : Bool := (a && b) || ((a || b) && ar && br)

theorem merge_oriented (a b ar br : Bool) :
    (merge a b ar br && !(merge ar br a b)) = (a && b && !ar && !br) := by
  cases a <;> cases b <;> cases ar <;> cases br <;> decide

#print axioms seed
#print axioms quarter_step
#print axioms filled_grid
#print axioms merge_oriented
end CenterCore105
