import Lean

/-!
Exact finite arithmetic for the D = 11 first-zero-one four-pair extension.
The spectral reductions that lead to the endpoint equation and the T identity
are analytic and are recorded in the accompanying manuscript. This file
kernel-checks the complete finite endpoint classification and all remaining
integer exclusions; it does not formalize that spectral bridge.
-/

def kDen (b h bp hp : Nat) : Int :=
  ((bp : Int) - b) * h * (hp - 1) - (b : Int) * (bp + 1) * (h - hp)

def endpointRow (b h bp hp : Nat) : Option (Nat × Nat × Nat × Nat × Nat) := Id.run do
  if !(0 < b && 2 <= h && b < bp && b + 2 <= hp && hp < h && bp + 2 <= h && b + h <= 9 && bp + hp <= 9) then
    return none
  let k := kDen b h bp hp
  if k <= 0 then return none
  let den := k.toNat
  let num := 2 * h * hp * (bp - b)
  if num % den != 0 then return none
  let t := num / den
  if t < 5 then return none
  return some (b,h,bp,hp,t)

def endpointCandidates : List (Nat × Nat × Nat × Nat × Nat) :=
  (List.range 11).flatMap fun b =>
  (List.range 11).flatMap fun h =>
  (List.range 11).flatMap fun bp =>
  (List.range 11).filterMap fun hp => endpointRow b h bp hp

theorem endpoint_candidates_exact : endpointCandidates = [
  (1,5,3,3,5),
  (1,6,2,3,12),
  (1,6,3,3,6),
  (1,7,2,3,21),
  (1,7,3,3,7),
  (1,8,2,3,48),
  (1,8,3,3,8),
  (2,6,3,4,24),
  (2,6,4,4,6)
] := by decide

def zDen (b hp t : Nat) : Int :=
  (t : Int) * (b + 1) - (hp : Int) * ((t : Int) - 2 - 4*b)

def tNum (b hp t : Nat) : Nat := 2*b*hp*23^2*(t+2)

def q (t z : Nat) : Nat := 8*z^2 + t*(4*z-1)

theorem endpoint_T_data :
  (zDen 1 3 5 = 13 ∧ tNum 1 3 5 = 22218) ∧
  (zDen 1 3 12 = 6 ∧ tNum 1 3 12 = 44436) ∧
  (zDen 1 3 6 = 12 ∧ tNum 1 3 6 = 25392) ∧
  (zDen 1 3 21 = -3 ∧ tNum 1 3 21 = 73002) ∧
  (zDen 1 3 7 = 11 ∧ tNum 1 3 7 = 28566) ∧
  (zDen 1 3 48 = -30 ∧ tNum 1 3 48 = 158700) ∧
  (zDen 1 3 8 = 10 ∧ tNum 1 3 8 = 31740) ∧
  (zDen 2 4 24 = 16 ∧ tNum 2 4 24 = 220064) ∧
  (zDen 2 4 6 = 34 ∧ tNum 2 4 6 = 67712) := by decide

theorem nonintegral_T_rows :
  22218 % 13 = 1 ∧ 28566 % 11 = 10 ∧ 67712 % 34 = 18 := by decide

theorem case_A_no_positive (f c e g : Nat)
    (hf : f = 1 ∨ f = 2 ∨ f = 3)
    (hc : 0 < c) (he : 0 < e) (hg : 0 < g)
    (h : 317*c + (q 12 (f+6) / 4)*e + 141*g = 966) : False := by
  rcases hf with rfl | rfl | rfl
  all_goals
    simp [q] at h
    have hc' : c = 1 ∨ c = 2 := by omega
    have he' : e = 1 ∨ e = 2 := by omega
    have hg' : g = 1 ∨ g = 2 ∨ g = 3 := by omega
    rcases hc' with rfl | rfl <;>
      rcases he' with rfl | rfl <;>
      rcases hg' with rfl | rfl | rfl <;> omega

theorem case_B_no_positive (c e g : Nat)
    (hc : 0 < c) (he : 0 < e) (hg : 0 < g)
    (h : 1034*c + 554*e + 426*g ≤ 92) : False := by omega

theorem case_C_no_positive (c e g : Nat)
    (_hc : 0 < c) (_he : 0 < e) (_hg : 0 < g)
    (h : 1112*c + 928*e + 760*g = 644) : False := by omega

theorem case_D1_no_positive (c e g : Nat)
    (hc : 0 < c) (he : 0 < e) (hg : 0 < g)
    (h : 186*c + 130*e + 105*g = 897) : False := by
  have hc' : c ≤ 3 := by omega
  have hmod : c % 5 = 2 := by omega
  have hc2 : c = 2 := by omega
  subst c
  have he' : e ≤ 3 := by omega
  have hdiv : 26*e + 21*g = 105 := by omega
  have he'' : e = 1 ∨ e = 2 ∨ e = 3 := by omega
  rcases he'' with rfl | rfl | rfl <;> omega

theorem case_D2_no_positive (c e g : Nat)
    (hc : 0 < c) (he : 0 < e) (hg : 0 < g)
    (h : 186*c + 157*e + 105*g = 897) : False := by
  have hc' : c ≤ 3 := by omega
  have he' : e ≤ 3 := by omega
  have hmod : (4*c + 3*e) % 7 = 1 := by omega
  have hce : c = 3 ∧ e = 1 := by omega
  rcases hce with ⟨rfl,rfl⟩
  omega

theorem case_A_coefficients (f : Nat) (hf : f = 1 ∨ f = 2 ∨ f = 3) :
    q 12 10 = 1268 ∧ q 12 (f+6) / 4 = 179 ∨
    q 12 10 = 1268 ∧ q 12 (f+6) / 4 = 221 ∨
    q 12 10 = 1268 ∧ q 12 (f+6) / 4 = 267 := by
  rcases hf with rfl | rfl | rfl <;> decide

theorem case_B_coefficients (f : Nat) (hf : f = 1 ∨ f = 2 ∨ f = 3) :
    q 6 10 = 1034 ∧ 554 ≤ q 6 (f+6) ∧ q 6 6 = 426 := by
  rcases hf with rfl | rfl | rfl <;> decide

theorem case_C_coefficients : q 8 10 = 1112 ∧ q 8 9 = 928 ∧ q 8 8 = 760 := by decide

theorem case_D_coefficients :
    q 24 9 = 1488 ∧ q 24 7 = 1040 ∧ q 24 8 = 1256 ∧ q 24 6 = 840 := by decide
