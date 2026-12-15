import Std

/-! Supporting kernel lemmas for the star-erasing rank projection.
The ambient finite-set correspondence and the rank-eight optimum are analytic
premises, not axioms declared in this file. Counts at the first two available
vertices determine which of the three deleted positions is appended. -/
namespace StarErasingProjection19

def slot (p₁ p₂ : Nat) : Nat :=
  if p₁ > 0 then 1 else if p₂ > 0 then 2 else 3

def hit (q s : Nat) : Nat := if s ≤ q then 1 else 0

theorem slot_pos (p₁ p₂ : Nat) : 1 ≤ slot p₁ p₂ ∧ slot p₁ p₂ ≤ 3 := by
  unfold slot
  split <;> try omega
  split <;> omega

theorem slot_star (p₁ p₂ : Nat) (h : p₁ ≤ p₂) :
    slot p₁ p₂ ≤ 2 ↔ 0 < p₂ := by
  unfold slot
  split <;> try omega
  split <;> omega

theorem selector_monotone (a₁ a₂ b₁ b₂ : Nat)
    (h₁ : b₁ ≤ a₁) (h₂ : b₂ ≤ a₂) :
    slot a₁ a₂ ≤ slot b₁ b₂ := by
  unfold slot
  repeat' first | split | omega

theorem one_quota (a₁ a₂ b₁ b₂ c₁ c₂ : Nat)
    (h : a₁+b₁+c₁ ≤ 1) :
    hit 1 (slot a₁ a₂) + hit 1 (slot b₁ b₂) + hit 1 (slot c₁ c₂) ≤ 1 := by
  unfold hit slot
  repeat' first | split | omega

theorem two_quota (a₁ a₂ b₁ b₂ c₁ c₂ : Nat)
    (ha : a₁ ≤ a₂) (hb : b₁ ≤ b₂) (hc : c₁ ≤ c₂)
    (h : a₂+b₂+c₂ ≤ 2) :
    hit 2 (slot a₁ a₂) + hit 2 (slot b₁ b₂) + hit 2 (slot c₁ c₂) ≤ 2 := by
  unfold hit slot
  repeat' first | split | omega

theorem extension_quota (a₁ a₂ b₁ b₂ c₁ c₂ q : Nat)
    (ha : a₁ ≤ a₂) (hb : b₁ ≤ b₂) (hc : c₁ ≤ c₂)
    (h₁ : a₁+b₁+c₁ ≤ 1) (h₂ : a₂+b₂+c₂ ≤ 2) (hq : q ≤ 3) :
    hit q (slot a₁ a₂) + hit q (slot b₁ b₂) + hit q (slot c₁ c₂) ≤ q := by
  have ha' := slot_pos a₁ a₂
  have hb' := slot_pos b₁ b₂
  have hc' := slot_pos c₁ c₂
  have hcase : q = 0 ∨ q = 1 ∨ q = 2 ∨ q = 3 := by omega
  rcases hcase with hq | hq | hq | hq
  · subst q; unfold hit; simp [show ¬slot a₁ a₂ ≤ 0 by omega, show ¬slot b₁ b₂ ≤ 0 by omega, show ¬slot c₁ c₂ ≤ 0 by omega]
  · subst q; exact one_quota _ _ _ _ _ _ h₁
  · subst q; exact two_quota _ _ _ _ _ _ ha hb hc h₂
  · subst q; unfold hit; simp [ha'.2, hb'.2, hc'.2]

theorem lifted_prefix (a₁ a₂ b₁ b₂ c₁ c₂ q t a b c : Nat)
    (ha : a₁ ≤ a₂) (hb : b₁ ≤ b₂) (hc : c₁ ≤ c₂)
    (h₁ : a₁+b₁+c₁ ≤ 1) (h₂ : a₂+b₂+c₂ ≤ 2)
    (hq : q ≤ 3) (hcut : a+b+c+q ≤ t) :
    (a+hit q (slot a₁ a₂)) + (b+hit q (slot b₁ b₂)) +
      (c+hit q (slot c₁ c₂)) ≤ t := by
  have h := extension_quota _ _ _ _ _ _ _ ha hb hc h₁ h₂ hq
  omega

theorem lifted_repeated_pair (a₁ a₂ b₁ b₂ q t a b : Nat)
    (ha : a₁ ≤ a₂) (hb : b₁ ≤ b₂)
    (h₁ : 2*a₁+b₁ ≤ 1) (h₂ : 2*a₂+b₂ ≤ 2)
    (hq : q ≤ 3) (hcut : 2*a+b+q ≤ t) :
    2*(a+hit q (slot a₁ a₂)) + (b+hit q (slot b₁ b₂)) ≤ t := by
  have h := lifted_prefix a₁ a₂ a₁ a₂ b₁ b₂ q t a a b ha ha hb (by omega) (by omega) hq (by omega)
  omega

theorem lifted_threshold (a₁ a₂ q t a : Nat)
    (ha : a₁ ≤ a₂) (h₁ : 3*a₁ ≤ 1) (h₂ : 3*a₂ ≤ 2)
    (hq : q ≤ 3) (hcut : 3*a+q ≤ t) :
    3*(a+hit q (slot a₁ a₂)) ≤ t := by
  have h := lifted_prefix a₁ a₂ a₁ a₂ a₁ a₂ q t a a a ha ha ha (by omega) (by omega) hq (by omega)
  omega

-- At the binary two-star point, the adaptive extension sends exactly lower
-- star sets to original star sets. The ordinary rank-(r-1) bound therefore
-- gives a tight inequality between the sum of outside gains and star losses.
theorem tight_projected_deficits (U D Y : Int) (h : U-D+Y ≤ U) : Y ≤ D := by omega

theorem stable_projected_deficits (U D Y a b : Int)
    (h : U-D+Y+a+b ≤ U) : Y+a+b ≤ D := by omega

-- Weighted aggregate rows + individual rows, followed by shift routing.
-- The result needs no assertion that the heuristic found an optimum.
theorem partial_transport (K U D Y H F C routed dropped : Int)
    (h₁ : K*Y ≤ routed+dropped)
    (h₂ : routed ≤ K*D) (h₃ : dropped ≤ C*(H-F)) :
    K*(U-D+Y) ≤ K*U+C*(H-F) := by
  rw [Int.mul_add, Int.mul_sub]
  omega

#print axioms slot_pos
#print axioms slot_star
#print axioms selector_monotone
#print axioms one_quota
#print axioms two_quota
#print axioms extension_quota
#print axioms lifted_prefix
#print axioms lifted_repeated_pair
#print axioms lifted_threshold
#print axioms tight_projected_deficits
#print axioms stable_projected_deficits
#print axioms partial_transport
end StarErasingProjection19
