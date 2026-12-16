import box0
import box1
import lines2
import lines3
import lines5
import lines7
import lines11
import rows3
import rows5
import rows7
import rows11
import dualNonneg
import dualZ
import dualU
import dualC
import dualRhs
namespace BeattyPhase2
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem endpoints_box (j : Nat) (hj : j < N) :
    A ≤ w 0 j ∧ w 0 j ≤ 2*D*2310-A ∧ A-B ≤ w 1 j ∧ w 1 j ≤ 2*D*2310-A+B := by
  have h0 := of_decide_eq_true ((List.all_eq_true.mp box0) j (List.mem_range.mpr hj))
  have h1 := of_decide_eq_true ((List.all_eq_true.mp box1) j (List.mem_range.mpr hj))
  exact ⟨by simpa using h0.1, by simpa using h0.2, by simpa using h1.1, by simpa using h1.2⟩

theorem endpoints_lines (p i : Nat) (hp : p ∈ primes) (hi : i < N/p) :
    base p i % (2*D*2310) = 0 ∧ cyc (w 1) p i = cyc (w 0) p i+D*(p:Int) := by
  have h : linesOK p = true := by
    simp [primes] at hp
    rcases hp with rfl | rfl | rfl | rfl | rfl
    · exact lines2
    · exact lines3
    · exact lines5
    · exact lines7
    · exact lines11
  exact of_decide_eq_true ((List.all_eq_true.mp h) i (List.mem_range.mpr hi))

def blend (a b : Int) (j : Nat) : Int := a*w 0 j+b*w 1 j

theorem blend_box (a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (j : Nat) (hj : j < N) :
    a*A+b*(A-B) ≤ blend a b j ∧
    blend a b j ≤ a*(2*D*2310-A)+b*(2*D*2310-A+B) := by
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

theorem blend_lines (a b : Int) (p i : Nat) (hp : p ∈ primes) (hi : i < N/p) :
    ∃ t : Int, cyc (blend a b) p i =
      (a+b)*rhs p i + b*(D*(p:Int)) + ((a+b)*(2*D*2310))*t := by
  obtain ⟨h0,h1⟩ := endpoints_lines p i hp hi
  let t := base p i / (2*D*2310)
  have hdiv : base p i = (2*D*2310)*t := by
    have hh := Int.emod_add_mul_ediv (base p i) (2*D*2310)
    rw [h0] at hh
    simpa [t] using hh.symm
  have he : cyc (w 0) p i = rhs p i+(2*D*2310)*t := by
    unfold base at hdiv
    omega
  refine ⟨t, ?_⟩
  rw [cyc_blend, h1, he]
  simp only [Int.add_mul, Int.mul_add, Int.mul_assoc]
  ac_rfl

-- Literal original phase problem, represented with positive common denominator.
def Feasible (den c u : Int) (v : Nat → Int) : Prop :=
  0 < den ∧ (∀ j, j < N → c ≤ v j ∧ v j ≤ den*2310-c) ∧
  ∀ p i, p ∈ primes → i < N/p → ∃ t : Int,
    cyc v p i = den*((p:Int)*(i:Int)+1155*((p:Int)-1))+(p:Int)*u+den*2310*t

theorem affine_feasible (a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (hn : 0 < a+b) :
    Feasible (2*D*(a+b)) (a*A+b*(A-B)) (b*D) (blend a b) := by
  refine ⟨?_, ?_, ?_⟩
  · simp [D]; omega
  · intro j hj
    have h := blend_box a b ha hb j hj
    refine ⟨h.1, ?_⟩
    simp [A,B,D,Int.mul_add,Int.add_mul] at h ⊢
    omega
  · intro p i hp hi
    obtain ⟨t, ht⟩ := blend_lines a b p i hp hi
    refine ⟨t, ?_⟩
    rw [ht]
    unfold rhs
    simp only [Int.mul_assoc]
    ac_rfl

theorem coefficient_cancellation (j : Nat) (hj : j < M) : coeffZ j = 0 :=
  of_decide_eq_true ((List.all_eq_true.mp dualZ) j (List.mem_range.mpr hj))

theorem multiplier_nonnegative (j : Nat) (hj : j < 4*M) : 0 ≤ lam j :=
  of_decide_eq_true ((List.all_eq_true.mp dualNonneg) j (List.mem_range.mpr hj))

#print axioms endpoints_box
#print axioms endpoints_lines
#print axioms blend_box
#print axioms blend_lines
#print axioms affine_feasible
#print axioms coefficient_cancellation
#print axioms multiplier_nonnegative
end BeattyPhase2
