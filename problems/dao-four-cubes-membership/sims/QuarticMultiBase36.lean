import Lean

namespace QuarticMultiBase36

-- The numerical premises of the relaxed transverse lane bound.
def lane (d l h : Nat) : Prop :=
  d ≤ 16 ∧ l ≤ 16 ∧ h < max d 1 ∧
  l + 2*d ≤ 25+h ∧ (25+h-l-2*d)%3=0 ∧
  16 + 2*((h+1)/2) ≤ l+2*d ∧
  2*(16-l-4*(h/2)) ≤ (d-h)*(d-h-1)/2 ∧
  (d=0 → l=16)

instance (d l h : Nat) : Decidable (lane d l h) := by
  unfold lane
  infer_instance

def minL (d : Nat) : Nat :=
  if d=0 then 16 else if d=1 then 17 else if d=2 then 16 else
  if d=3 then 12 else if d=4 then 13 else if d=5 then 10 else
  if d=6 then 8 else if d=7 then 7 else if d=8 then 3 else
  if d=9 then 1 else 0

-- Kernel reduction of finite table, without native_decide.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem table_fin : ∀ d l h : Fin 17, lane d.val l.val h.val → minL d.val ≤ l.val := by decide

theorem table (d l h : Nat) (H : lane d l h) : minL d ≤ l := by
  have hd : d < 17 := by have := H.1; omega
  have hl : l < 17 := by have := H.2.1; omega
  have hh : h < 17 := by have := H.2.2.1; omega
  exact table_fin ⟨d,hd⟩ ⟨l,hl⟩ ⟨h,hh⟩ H

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem triple_fin : ∀ a b c : Fin 17,
    a.val+b.val+c.val ≤ 15 → 24 < minL a.val+minL b.val+minL c.val := by decide

theorem total_excess (a b c la lb lc ha hb hc : Nat)
    (H₁ : lane a la ha) (H₂ : lane b lb hb) (H₃ : lane c lc hc)
    (Hsum : a+b+c≤16) (Hline : la+lb+lc≤24) : a+b+c=16 := by
  have h₁ := table a la ha H₁
  have h₂ := table b lb hb H₂
  have h₃ := table c lc hc H₃
  by_cases hd : a+b+c ≤ 15
  · have h₄ := triple_fin ⟨a,by omega⟩ ⟨b,by omega⟩ ⟨c,by omega⟩ hd
    change 24 < minL a + minL b + minL c at h₄
    omega
  · omega

-- Classification of residue degrees of simple curves, including quad points.
theorem cubic_or_line (e c q : Nat) (he : e=1 ∨ e=3) (hc : 1≤c)
    (hdeg : e*(c+2*q)≤3) (hdiv : e=1 → q=0 → c%3=0) :
    (e=3 ∧ c=1 ∧ q=0) ∨ (e=1 ∧ c=3 ∧ q=0) ∨ (e=1 ∧ c=1 ∧ q=1) := by
  rcases he with he|he <;> subst e
  · by_cases h : q=0
    · have h' := hdiv rfl h
      omega
    · omega
  · omega

-- Sixteen units of repeated degree contradict the restricted Jacobian bound.
theorem terminal (n : Nat) (hn : n=16) (H : 4*n≤2*4*7) : False := by omega

-- Maximal branch degree follows even after ordinary multi-point blowups.
theorem maximal_branch (d e c q : Nat) (hd : d≤16) (he : e=1 ∨ e=3)
    (hc : 1≤c) (hb : e*((34-2*d)*c+4*q)≤6)
    (hdiv : e=1 → q=0 → c%3=0) : d=16 := by
  by_cases hh : d=16
  · exact hh
  · have hd' : d≤15 := by omega
    have hf : 4≤34-2*d := by omega
    have hm := Nat.mul_le_mul_right c hf
    rcases he with he|he <;> subst e
    · simp at hb
      have hq : q=0 := by omega
      have hdiv' := hdiv rfl hq
      omega
    · omega

-- Relative canonical difference: use denominator three on the base.
theorem triple_difference : -1 - (3+2*(1-3 : Int)) = 0 := by decide

theorem quad_difference : -1 - (3+2*(0-4 : Int)) = 4 := by decide

-- Half-coefficient log discrepancy in units of one half.
theorem free_discrepancy (A s : Int) (hA : 0≤A) (hs : s≤2) : 0≤A+2-s := by omega

theorem satellite_discrepancy (A B s : Int) (hA : 1≤A) (hB : 1≤B)
    (hs : s≤2) : 0≤A+B-s := by omega

theorem unit_satellite (A B : Int) (hA : 1≤A) (hB : 1≤B) : 1≤A+B-1 := by omega

-- Global Euler/square corrections and simple-curve basepoint credit.
theorem net_multibase_cost (t q : Int) :
    3*(9*t+45*q)-(3*t+75*q)-6*(t+q)=18*t+54*q := by omega

theorem lift_cost (e c : Nat) (he : e=1 ∨ e=3)
    (_hc : 1≤c) (h : e*c=3 ∨ (e=1 ∧ c=1)) : 27*c ≤ 25*c+6/e := by
  rcases he with he|he <;> subst e <;> omega

-- A quad point plus a quadruple lane and contact excess >=16 is impossible.
theorem quad_h4_terminal (M X q : Nat) (hM : 90≤M) (hX : 16≤X) (hq : 1≤q) :
    2976 < 27*M+32*X+54*q := by omega

#print axioms table_fin
#print axioms table
#print axioms triple_fin
#print axioms total_excess
#print axioms cubic_or_line
#print axioms terminal
#print axioms maximal_branch
#print axioms triple_difference
#print axioms quad_difference
#print axioms free_discrepancy
#print axioms satellite_discrepancy
#print axioms unit_satellite
#print axioms net_multibase_cost
#print axioms lift_cost
#print axioms quad_h4_terminal

end QuarticMultiBase36
