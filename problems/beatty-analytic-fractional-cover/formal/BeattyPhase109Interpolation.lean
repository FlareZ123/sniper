import box0
import box1
import lines2
import lines3
import lines5
import lines7
import lines11
namespace BeattyPhase109
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem endpoints_box (j : Nat) (hj : j < N) :
    2919 ≤ w 0 j ∧ w 0 j ≤ 10941 ∧ 2922 ≤ w 1 j ∧ w 1 j ≤ 10938 := by
  have h0 := (List.all_eq_true.mp box0) j (List.mem_range.mpr hj)
  have h1 := (List.all_eq_true.mp box1) j (List.mem_range.mpr hj)
  exact ⟨(of_decide_eq_true h0).1,(of_decide_eq_true h0).2,(of_decide_eq_true h1).1,(of_decide_eq_true h1).2⟩

theorem endpoints_lines (p i : Nat) (hp : p ∈ primes) (hi : i < N/p) :
    base p i % 13860 = 0 ∧ cyc (w 1) p i = cyc (w 0) p i + 3*(p : Int) := by
  have h : linesOK p = true := by
    simp [primes] at hp
    rcases hp with rfl | rfl | rfl | rfl | rfl
    · exact lines2
    · exact lines3
    · exact lines5
    · exact lines7
    · exact lines11
  exact of_decide_eq_true ((List.all_eq_true.mp h) i (List.mem_range.mpr hi))

-- Integral homogenization: u=b/(a+b); coordinates have denominator 3*(a+b).
def blend (a b : Int) (j : Nat) : Int := a*w 0 j+b*w 1 j

theorem blend_box (a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (j : Nat) (hj : j < N) :
    a*2919+b*2922 ≤ blend a b j ∧ blend a b j ≤ a*10941+b*10938 := by
  obtain ⟨h0,l0,h1,l1⟩ := endpoints_box j hj
  exact ⟨Int.add_le_add (Int.mul_le_mul_of_nonneg_left h0 ha) (Int.mul_le_mul_of_nonneg_left h1 hb),
    Int.add_le_add (Int.mul_le_mul_of_nonneg_left l0 ha) (Int.mul_le_mul_of_nonneg_left l1 hb)⟩

theorem sum_blend (a b : Int) (L : List Nat) :
    (L.map (blend a b)).sum = a*(L.map (w 0)).sum+b*(L.map (w 1)).sum := by
  induction L with
  | nil => simp
  | cons j L ih =>
    simp only [List.map_cons, List.sum_cons, ih, blend, Int.mul_add]
    ac_rfl

theorem cyc_blend (a b : Int) (p i : Nat) :
    cyc (blend a b) p i = a*cyc (w 0) p i+b*cyc (w 1) p i := by
  unfold cyc
  simpa only [List.map_map, Function.comp_def] using
    sum_blend a b ((List.range p).map (fun h => i+h*(N/p)))

-- The exact endpoint congruences use the same integer lift.
theorem blend_lines (a b : Int) (p i : Nat) (hp : p ∈ primes) (hi : i < N/p) :
    ∃ t : Int, cyc (blend a b) p i =
      (a+b)*rhs p i + b*(3*(p : Int)) + ((a+b)*13860)*t := by
  obtain ⟨h0,h1⟩ := endpoints_lines p i hp hi
  let t := base p i / 13860
  have hdiv : base p i = 13860*t := by
    have hh := Int.emod_add_mul_ediv (base p i) 13860
    rw [h0] at hh
    simpa [t] using hh.symm
  have he : cyc (w 0) p i = rhs p i + 13860*t := by
    unfold base at hdiv
    omega
  refine ⟨t, ?_⟩
  rw [cyc_blend, h1, he]
  simp only [Int.add_mul, Int.mul_add, Int.mul_assoc]
  ac_rfl

theorem tight_pair : k 1064 = -1 ∧ (1155 + 2*(1064:Int) + 2310*k 1064) = 973 := by decide +kernel


#print axioms endpoints_box
#print axioms endpoints_lines
#print axioms blend_box
#print axioms blend_lines
#print axioms tight_pair
end BeattyPhase109
