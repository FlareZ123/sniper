import JointCharge91

/-! Shift the mandatory internal degree D out of each selected high vertex.
This supplements JointCharge91 with zero-pair handling, which is essential:
a vertex with missing degree zero and internal degree D has zero residual pair.
-/
namespace ShiftedJoint91
open JointCharge91
noncomputable section

/-- Full finite-family charge inequality, allowing zero coordinate pairs. -/
theorem finite_joint_nonnegative (zs : List (Rat × Rat)) (b : Rat)
    (hc : ∀ z ∈ zs, 0 ≤ z.1 ∧ 0 ≤ z.2 ∧ z.1+z.2 ≤ b) :
    0 ≤ sumX zs ∧ 0 ≤ sumY zs ∧
      (sumX zs+sumY zs=0 → sumCharge zs=0) ∧
      sumCharge zs*(sumX zs+sumY zs) ≤ b*sumX zs*sumY zs := by
  induction zs with
  | nil => simp [sumX,sumY,sumCharge]
  | cons z zs ih =>
    have hz := hc z (by simp)
    have htail : ∀ w ∈ zs, 0 ≤ w.1 ∧ 0 ≤ w.2 ∧ w.1+w.2 ≤ b := by
      intro w hw; exact hc w (by simp [hw])
    obtain ⟨hX,hY,hzero,hcharge⟩ := ih htail
    have hX' : 0 ≤ sumX (z::zs) := by simp only [sumX]; grind
    have hY' : 0 ≤ sumY (z::zs) := by simp only [sumY]; grind
    refine ⟨hX',hY',?_,?_⟩
    · intro htotal
      simp only [sumX,sumY] at htotal
      have hx0 : z.1=0 := by grind
      have ht0 : sumX zs+sumY zs=0 := by grind
      have hC0 := hzero ht0
      simp only [sumCharge,hx0,hC0]
      grind
    · by_cases hpair : z.1+z.2=0
      · have hx0 : z.1=0 := by grind
        have hy0 : z.2=0 := by grind
        simp only [sumX,sumY,sumCharge,hx0,hy0]
        grind
      · have hpairpos : 0 < z.1+z.2 := by grind
        by_cases htotal : sumX zs+sumY zs=0
        · have hx0 : sumX zs=0 := by grind
          have hy0 : sumY zs=0 := by grind
          have hc0 := hzero htotal
          have hbase := joint_charge_base z.1 z.2 b hz.1 hz.2.1 hz.2.2
          simp only [sumX,sumY,sumCharge,hx0,hy0,hc0]
          grind
        · have htotalpos : 0 < sumX zs+sumY zs := by grind
          have hstep := joint_charge_step (sumX zs) (sumY zs) (sumCharge zs)
              z.1 z.2 b hX hY hz.1 hz.2.1 htotalpos hpairpos hcharge hz.2.2
          simp only [sumX,sumY,sumCharge]
          grind

def countQ : List (Rat × Rat) → Rat
  | [] => 0
  | _::zs => 1+countQ zs

def shifted (D : Rat) (zs : List (Rat × Rat)) : List (Rat × Rat) :=
  zs.map (fun z => (z.1,z.2-D))

theorem shifted_totals (D : Rat) (zs : List (Rat × Rat)) :
    sumX (shifted D zs)=sumX zs ∧
    sumY (shifted D zs)=sumY zs-D*countQ zs ∧
    sumCharge (shifted D zs)=sumCharge zs-D*sumX zs := by
  induction zs with
  | nil => simp [shifted,sumX,sumY,sumCharge,countQ] <;> grind
  | cons z zs ih =>
    simp only [shifted,List.map_cons,sumX,sumY,sumCharge,countQ] at *
    rcases ih with ⟨hX,hY,hC⟩
    constructor
    · grind
    constructor <;> grind

/-- The shifted high charge, with denominators cleared. Write R=sumX zs,
Z=sumY zs, h=countQ zs and V=Z-hD. It asserts V>=0, zero original charge
when R+V=0, and S(R+V)<=D*R*(R+V)+(b-D)*R*V. -/
theorem finite_shifted_joint (zs : List (Rat × Rat)) (D b : Rat)
    (hc : ∀ z ∈ zs, 0 ≤ z.1 ∧ D ≤ z.2 ∧ z.1+z.2 ≤ b) :
    0 ≤ sumY zs-D*countQ zs ∧
    (sumX zs+sumY zs-D*countQ zs=0 → sumCharge zs=0) ∧
    sumCharge zs*(sumX zs+sumY zs-D*countQ zs) ≤
      D*sumX zs*(sumX zs+sumY zs-D*countQ zs)+
      (b-D)*sumX zs*(sumY zs-D*countQ zs) := by
  have hr : ∀ w ∈ shifted D zs,
      0 ≤ w.1 ∧ 0 ≤ w.2 ∧ w.1+w.2 ≤ b-D := by
    intro w hw
    simp only [shifted,List.mem_map] at hw
    rcases hw with ⟨z,hz,rfl⟩
    have h := hc z hz
    dsimp
    constructor
    · exact h.1
    constructor <;> grind
  obtain ⟨hX,hY,hzero,hcharge⟩ := finite_joint_nonnegative (shifted D zs) (b-D) hr
  rcases shifted_totals D zs with ⟨heX,heY,heC⟩
  rw [heX,heY,heC] at hcharge
  rw [heX,heY,heC] at hzero
  rw [heX] at hX
  rw [heY] at hY
  refine ⟨hY,?_,?_⟩
  · intro htotal
    have hr0 : sumX zs=0 := by grind
    have ht0 : sumX zs+(sumY zs-D*countQ zs)=0 := by grind
    have hs0 := hzero ht0
    grind
  · grind

/-- The same guard used for the unshifted charge applies to residual V. -/
theorem shifted_slope_guard (V R r B : Rat)
    (hV : 0 ≤ V) (hB : 0 ≤ B) (hr : 0 ≤ r) (hrR : r ≤ R)
    (hguard : V*R ≤ B*(V+R)) : V*r ≤ B*(V+r) :=
  joint_slope_guard V R r B hV hB hr hrR hguard

#print axioms finite_joint_nonnegative
#print axioms shifted_totals
#print axioms finite_shifted_joint
#print axioms shifted_slope_guard
end
end ShiftedJoint91
