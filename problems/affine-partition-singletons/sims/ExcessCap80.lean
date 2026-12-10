import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace ExcessCap80

-- The Cauchy incidence inequality for F exceptional lines, after
-- division by F (for F > 0). F=0 is included as well.
theorem exceptional_cap (F : Nat) (h : 324 * F <= 174 * (F + 17)) : F <= 19 := by omega

theorem exclude_nine (F J S : Int) (hF : 0 <= F) (hcap : F <= 19)
    (hJ : J <= 12) (hS : 0 <= S)
    (hE : -27*F <= 948 - 187*9 + 17*(J-S)) : False := by omega

theorem excess_at_most_six (e J S E : Int) (hJ : J <= 12) (hS : 0 <= S)
    (hE : 0 <= E) (hid : E = 948 - 187*e + 17*(J-S)) : e <= 6 := by omega

-- A clean direction contains only normals of weight 0 or 6.
theorem clean_line_count : (List.range 19).all (fun n => decide (6*n % 17 != 12 || n = 2)) = true := by decide +kernel

theorem intermediate_energy : (List.range 5).all (fun j => decide (5 <= (j+1)*(6-(j+1)))) = true := by decide +kernel

theorem improved_excess_cap (e J S E I : Int) (hJ : J <= 12) (hS : 0 <= S)
    (hI : 18 <= I) (hE : 5*I <= E) (hid : E = 948 - 187*e + 17*(J-S)) : e <= 5 := by omega

theorem stronger_intermediate_bound (e I n : Int)
    (hn : n <= e) (hI : 36 - n <= I) : 36-e <= I := by omega

theorem excess_five_defect (J S E I : Int) (hJ : J <= 12) (hS : 0 <= S)
    (hI : 31 <= I) (hE : 5*I <= E) (hid : E = 13+17*(J-S))
    (heven : (J-S)%2 = 0) : 10 <= J-S ∧ S <= 2 := by omega

theorem excess_five_v (J S V : Int) (hJ : J <= 12) (hS : 0 <= S)
    (hd : 10 <= J-S) (hid : V = S+20-J) : 8 <= V ∧ V <= 10 := by omega

-- A maximal collinear subset of size 2 or 3 cannot account for
-- >=9 (respectively >=10) marked points with <=12 joining lines.
theorem small_secant_cases : (List.range 13).all (fun n =>
  (List.range 4).all (fun k => decide (¬ (9 <= n ∧ 2 <= k ∧ k <= 3 ∧ k+7 <= n ∧ n*(n-1) <= 12*k*(k-1))))) = true := by decide +kernel

theorem four_secant_case (outside : Nat) (h : 7 <= outside) : 3 <= (outside+2)/3 := by omega

theorem five_secant_case (a b : Nat) (ha : a <= 4) (hb : b <= 4) (h : a+b=7) :
  18 <= a*(a-1)+b*(b-1) := by
  have hcases : a=3 ∧ b=4 ∨ a=4 ∧ b=3 := by omega
  rcases hcases with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> decide

theorem chart_mass (t : Nat) (ht : 1 <= t) (hcap : t <= 6) :
    1 <= 12-t ∧ 12-t <= 11 ∧ 216-(12+17*t) = 17*(12-t) := by omega

#print axioms exceptional_cap
#print axioms exclude_nine
#print axioms excess_at_most_six
#print axioms clean_line_count
#print axioms intermediate_energy
#print axioms improved_excess_cap
#print axioms stronger_intermediate_bound
#print axioms excess_five_defect
#print axioms excess_five_v
#print axioms small_secant_cases
#print axioms four_secant_case
#print axioms five_secant_case
#print axioms chart_mass
end ExcessCap80
