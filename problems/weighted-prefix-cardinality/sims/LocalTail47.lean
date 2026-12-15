import Std

/-! Core exact dyadic rounding lemmas.  All variables are integers; D is
   the common denominator of an arbitrary fractional profile. -/
namespace LocalTail47

/-- Feasible dyadic step: if the total higher inventory B is even, there
is a payable parity-compatible integer in the interval. -/
theorem parity_interval (n B w : Int) (hn : 1 ≤ n) (hB : 2 ≤ B)
    (he : B % 2 = 0) (hw0 : 0 ≤ w) (hw1 : w ≤ n + B) :
    ∃ x : Int, max 0 (w-B) ≤ x ∧ x ≤ min n w ∧ x % 2 = w % 2 := by
  by_cases h0 : w = 0
  · subst w
    exact ⟨0, by omega, by omega, rfl⟩
  by_cases h1 : w = n+B
  · subst w
    exact ⟨n, by omega, by omega, by omega⟩
  have hlen : max 0 (w-B) + 1 ≤ min n w := by omega
  let l := max 0 (w-B)
  by_cases hp : l % 2 = w % 2
  · exact ⟨l, by omega, by omega, hp⟩
  · exact ⟨l+1, by omega, by omega, by omega⟩

/-- A parity class can be rounded to within one denominator at any
scaled point of a nondegenerate integer interval. -/
theorem near_parity (D l u w z : Int) (hD : 0 < D)
    (hlu : l+1 ≤ u) (hzl : D*l ≤ z) (hzu : z ≤ D*u) :
    ∃ x : Int, l ≤ x ∧ x ≤ u ∧ x % 2 = w % 2 ∧
      -D ≤ D*x-z ∧ D*x-z ≤ D := by
  let a := z / D
  have ha0 : D*a ≤ z := by
    have hr := Int.emod_nonneg z (by omega : D ≠ 0)
    have he := Int.mul_ediv_add_emod z D
    change D*a + z % D = z at he
    omega
  have ha1 : z < D*(a+1) := by
    have hr := Int.emod_lt_of_pos z hD
    have he := Int.mul_ediv_add_emod z D
    change D*a + z % D = z at he
    rw [Int.mul_add, Int.mul_one]
    omega
  have hal : l ≤ a := by
    apply Int.le_of_not_gt
    intro h
    have h' : a+1 ≤ l := by omega
    have hh := Int.mul_le_mul_of_nonneg_left h' (by omega : 0 ≤ D)
    omega
  have hau : a ≤ u := by
    apply Int.le_of_not_gt
    intro h
    have h' : u+1 ≤ a := by omega
    have hh := Int.mul_le_mul_of_nonneg_left h' (by omega : 0 ≤ D)
    rw [Int.mul_add, Int.mul_one] at hh
    omega
  by_cases hp : a % 2 = w % 2
  · refine ⟨a,hal,hau,hp,?_,?_⟩
    · rw [Int.mul_add, Int.mul_one] at ha1
      omega
    · omega
  by_cases hu : a < u
  · refine ⟨a+1,by omega,by omega,by omega,?_,?_⟩
    · rw [Int.mul_add, Int.mul_one]
      rw [Int.mul_add, Int.mul_one] at ha1
      omega
    · rw [Int.mul_add, Int.mul_one]
      omega
  · have hae : a=u := by omega
    have hze : z=D*a := by
      rw [← hae] at hzu
      omega
    refine ⟨a-1,by omega,by omega,by omega,?_,?_⟩
    · rw [Int.mul_sub, Int.mul_one, hze]; omega
    · rw [Int.mul_sub, Int.mul_one, hze]; omega

/-- When y=ideal+carry lies in the shifted feasibility interval, clipping
it to the actual count interval moves toward the ideal, not away. -/
theorem clip_toward (D lo hi ideal y : Int) (hD : 0 < D)
    (hlo : lo ≤ hi) (hi0 : 0 ≤ ideal) (hi1 : ideal ≤ hi)
    (hy0 : -D ≤ y-ideal) (hy1 : y-ideal ≤ D)
    (hnearLo : lo ≤ y ∨ lo ≤ ideal) :
    let c := max lo (min hi y)
    lo ≤ c ∧ c ≤ hi ∧ -D ≤ c-ideal ∧ c-ideal ≤ D := by
  omega

/-- Core carry update; no divisibility of the desired rational counts is
assumed, only exact weighted fractional total. -/
theorem carry_update (D w x F Fnext ideal y : Int)
    (hD : 0 < D) (hwx : (w-x) % 2 = 0)
    (hF : F=ideal+2*Fnext) (hy : y=D*w-2*Fnext)
    (hclose0 : -2*D ≤ y-D*x) (hclose1 : y-D*x ≤ 2*D) :
    -D ≤ D*((w-x)/2)-Fnext ∧ D*((w-x)/2)-Fnext ≤ D := by
  have hw : w-x=2*((w-x)/2) := by omega
  have hm := congrArg (fun t : Int => D*t) hw
  simp only [Int.mul_sub] at hm
  rw [Int.mul_left_comm D 2] at hm
  omega

/-- Single arbitrary-profile rounding step, including exact feasibility,
parity, two-unit approximation, and preserved one-unit carry. -/
theorem fractional_step (D n B w ideal Fnext : Int)
    (hD : 0 < D) (hn : 1 ≤ n) (hB : 2 ≤ B) (he : B % 2 = 0)
    (hw0 : 0 ≤ w) (hw1 : w ≤ n+B)
    (hi0 : 0 ≤ ideal) (hi1 : ideal ≤ D*n)
    (hf0 : 0 ≤ 2*Fnext) (hf1 : 2*Fnext ≤ D*B)
    (hcarry0 : -D ≤ D*w-(ideal+2*Fnext))
    (hcarry1 : D*w-(ideal+2*Fnext) ≤ D) :
    ∃ x : Int, max 0 (w-B) ≤ x ∧ x ≤ min n w ∧ x % 2 = w % 2 ∧
      -2*D ≤ D*x-ideal ∧ D*x-ideal ≤ 2*D ∧
      -D ≤ D*((w-x)/2)-Fnext ∧ D*((w-x)/2)-Fnext ≤ D := by
  let l := max 0 (w-B)
  let u := min n w
  let y := D*w-2*Fnext
  let c := max 0 (min (D*n) y)
  have hnD := Int.mul_le_mul_of_nonneg_left (show 0 ≤ n by omega) (show 0 ≤ D by omega)
  have hwD := Int.mul_le_mul_of_nonneg_left hw0 (show 0 ≤ D by omega)
  have hmaxD := Int.mul_le_mul_of_nonneg_left (show w-B ≤ n by omega) (show 0 ≤ D by omega)
  simp only [Int.mul_zero] at hnD hwD
  rw [Int.mul_sub] at hmaxD
  have hy : D*(w-B) ≤ y ∧ y ≤ D*w := by
    rw [Int.mul_sub]
    dsimp [y]
    omega
  have hc : 0 ≤ c ∧ c ≤ D*n ∧ D*(w-B) ≤ c ∧ c ≤ D*w := by
    rw [Int.mul_sub] at hy ⊢
    dsimp [c]
    omega
  have hcl : D*l ≤ c := by
    dsimp [l]
    by_cases h : w-B ≤ 0
    · rw [Int.max_eq_left h, Int.mul_zero]
      omega
    · rw [Int.max_eq_right (by omega : 0 ≤ w-B)]
      omega
  have hcu : c ≤ D*u := by
    dsimp [u]
    by_cases h : n ≤ w
    · rw [Int.min_eq_left h]; omega
    · rw [Int.min_eq_right (by omega : w ≤ n)]; omega
  have hci : -D ≤ c-ideal ∧ c-ideal ≤ D ∧ -D ≤ c-y ∧ c-y ≤ D := by
    dsimp [c,y]
    omega
  have hround : ∃ x : Int, l ≤ x ∧ x ≤ u ∧ x%2=w%2 ∧ -D ≤ D*x-c ∧ D*x-c ≤ D := by
    by_cases hh : l+1 ≤ u
    · exact near_parity D l u w c hD hh hcl hcu
    · obtain ⟨x,hxl,hxu,hxp⟩ := parity_interval n B w hn hB he hw0 hw1
      change l ≤ x at hxl
      change x ≤ u at hxu
      have hx : x=l := by omega
      have hlu : l=u := by omega
      have hxD := congrArg (fun a : Int => D*a) hx
      have hluD := congrArg (fun a : Int => D*a) hlu
      change D*x=D*l at hxD
      change D*l=D*u at hluD
      exact ⟨x,hxl,hxu,hxp,by omega,by omega⟩
  obtain ⟨x,hxl,hxu,hxp,hx0,hx1⟩ := hround
  have hpar : (w-x)%2=0 := by omega
  have hydef : y=D*w-2*Fnext := rfl
  have hcc := carry_update D w x (ideal+2*Fnext) Fnext ideal y hD hpar rfl hydef (by omega) (by omega)
  exact ⟨x,hxl,hxu,hxp,by omega,by omega,hcc.1,hcc.2⟩

#print axioms parity_interval
#print axioms near_parity
#print axioms clip_toward
#print axioms carry_update
#print axioms fractional_step
end LocalTail47
