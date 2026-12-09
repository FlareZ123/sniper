import Std

namespace DesaiMixedBlockAgent26

/-- Integer real/imaginary parts of (x+i)^n; this is also an encoding of
    the two real polynomial sequences, up to the factor 2^(1-n). -/
def powPair (x : Int) : Nat → Int × Int
  | 0 => (1,0)
  | n+1 => let (a,b) := powPair x n; (x*a-b,a+x*b)

def imPow (x : Int) (n : Nat) : Int := (powPair x n).2

/-- The characteristic polynomial of x+i is Z^2-2xZ+(1+x^2). -/
theorem im_recurrence (x : Int) (n : Nat) :
    (1+x*x)*imPow x n - 2*x*imPow x (n+1) + imPow x (n+2) = 0 := by
  simp only [imPow, powPair]
  grind

/-- With f'_d=d f_{d-1}, f''_d=d(d-1) f_{d-2} in the unscaled
    imaginary-part polynomials, this is the cleared polynomial ODE. -/
theorem ode_identity (x : Int) (n : Nat) :
    (1+x*x)*((n:Int)+2)*((n:Int)+1)*imPow x n -
    2*((n:Int)+1)*x*((n:Int)+2)*imPow x (n+1) +
    ((n:Int)+2)*((n:Int)+1)*imPow x (n+2) = 0 := by
  have h := im_recurrence x n
  calc
    _ = ((n:Int)+2)*((n:Int)+1)*
          ((1+x*x)*imPow x n-2*x*imPow x (n+1)+imPow x (n+2)) := by grind
    _ = 0 := by rw [h]; simp

/-- Infinite scalar bounds used in the log-curvature and angle comparison. -/
theorem curvature_scalar (d : Nat) (hd : 4 ≤ d) : 6*d+6 < 2*d*d := by
  obtain ⟨k,hk⟩ : ∃ k : Nat, d=4+k := ⟨d-4,by omega⟩
  subst d
  simp only [Nat.mul_add, Nat.add_mul]
  omega

theorem cosine_scalar (d : Nat) (hd : 4 ≤ d) : 5*(d+2) < 2*d*d := by
  obtain ⟨k,hk⟩ : ∃ k : Nat, d=4+k := ⟨d-4,by omega⟩
  subst d
  simp only [Nat.mul_add, Nat.add_mul]
  omega

/-- The mass occupied by parts of size d never exceeds total mass. -/
theorem count_mass_le (d : Nat) (xs : List Nat) : d*xs.count d ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    by_cases h : a=d
    · subst a
      simp [Nat.mul_add]
      omega
    · simp [h]
      omega

/-- Equality in that mass bound, for positive parts, forces a pure block. -/
theorem count_mass_eq_all (d : Nat) (xs : List Nat)
    (hp : ∀ a ∈ xs, 0<a) (h : d*xs.count d=xs.sum) :
    ∀ a ∈ xs, a=d := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have hp' : ∀ b ∈ xs, 0<b := fun b hb => hp b (by simp [hb])
    have hm := count_mass_le d xs
    by_cases ha : a=d
    · have h' : d*xs.count d=xs.sum := by
        simp [ha, Nat.mul_add] at h
        omega
      intro b hb
      rcases List.mem_cons.mp hb with rfl|hb
      · exact ha
      · exact ih hp' h' b hb
    · have ha' := hp a (by simp)
      simp [ha] at h
      omega

/-- First nonzero asymptotic coefficient cancellation has a positive integer
    multiplicity difference m. The equality m W = d(x-y), written without
    subtraction, saturates the total-mass constraint. -/
theorem saturation (W d m x y : Nat) (hW : 0<W) (hd : 0<d) (hm : 0<m)
    (hcap : d*x≤W) (he : m*W+d*y=d*x) : m=1 ∧ y=0 ∧ d*x=W := by
  have hm' : m*W≤W := by omega
  have hm1 : m≤1 := by
    by_cases hh : m≤1
    · exact hh
    · have h2 : 2*W≤m*W := Nat.mul_le_mul_right W (by omega)
      omega
  have hmone : m=1 := by omega
  subst m
  simp at he
  have hy : d*y=0 := by omega
  have hyzero : y=0 := (Nat.mul_eq_zero.mp hy).resolve_left (by omega)
  exact ⟨rfl,hyzero,by omega⟩

theorem affine_slope_rigidity (A B : List Nat) (d m : Nat)
    (hA : ∀ a ∈ A, 0<a) (hW : 0<A.sum) (hd : 0<d) (hm : 0<m)
    (he : m*A.sum+d*B.count d=d*A.count d) :
    m=1 ∧ B.count d=0 ∧ ∀ a ∈ A, a=d := by
  obtain ⟨hm1,hB,hA'⟩ := saturation A.sum d m (A.count d) (B.count d)
    hW hd hm (count_mass_le d A) he
  exact ⟨hm1,hB,count_mass_eq_all d A hA hA'⟩

theorem mass_lower (d : Nat) (xs : List Nat) (h : ∀ a ∈ xs, d≤a) :
    d*xs.length≤xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hh := ih (fun b hb => h b (by simp [hb]))
    simp [Nat.mul_add]
    omega

theorem mass_eq_pure (d : Nat) (xs : List Nat) (h : ∀ a ∈ xs, a=d) :
    xs.sum=d*xs.length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hh := ih (fun b hb => h b (by simp [hb]))
    simp [ha,Nat.mul_add]
    omega

/-- A pure d-block and a block of the same mass supported in >=d+1
    have a strict cycle-count density gap. This quantitative integer form
    avoids rounding of the slopes. -/
theorem pure_block_count_gap (A B : List Nat) (d : Nat)
    (hd : 0<d) (hW : 0<A.sum) (hMass : A.sum=B.sum)
    (hA : ∀ a ∈ A, a=d) (hB : ∀ b ∈ B, d+1≤b) :
    B.length<A.length ∧ A.length≤(d+1)*(A.length-B.length) := by
  have he := mass_eq_pure d A hA
  have hb := mass_lower (d+1) B hB
  rw [← hMass,he] at hb
  have hpos : 0<A.length := by
    by_cases hh : A.length=0
    · simp [hh] at he; omega
    · omega
  have hlt : B.length<A.length := by
    by_cases hh : B.length<A.length
    · exact hh
    · have hmono : (d+1)*A.length≤(d+1)*B.length := Nat.mul_le_mul_left _ (by omega)
      rw [Nat.add_mul, Nat.one_mul] at hmono
      omega
  have hsub : (d+1)*(A.length-B.length)=(d+1)*A.length-(d+1)*B.length := Nat.mul_sub _ _ _
  rw [hsub,Nat.add_mul,Nat.one_mul]
  exact ⟨hlt,by omega⟩

#print axioms im_recurrence
#print axioms ode_identity
#print axioms curvature_scalar
#print axioms cosine_scalar
#print axioms affine_slope_rigidity
#print axioms pure_block_count_gap

end DesaiMixedBlockAgent26
