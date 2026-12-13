import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace BasicPal

/-- The norm-one unit (4p+1) + v sqrt(8). -/
def Unit (p v : Nat) : Prop := (4*p+1)^2 = 8*v^2+1
/-- The quadratic square equation underlying the nonbinomial palindrome. -/
def Square (a t : Nat) : Prop := t^2 = 2*a^2+3*a+2

/-- Squaring a positive Pell unit. -/
theorem unit_square {p v : Nat} (h : Unit p v) :
    Unit (4*p^2+2*p+2*v^2) (2*(4*p+1)*v) := by
  unfold Unit at *
  grind

/-- The unit acts on solutions to (4a+3)^2-8t^2=-7. -/
theorem square_step {a t p v : Nat} (h : Square a t) (hu : Unit p v) :
    Square ((4*p+1)*a+2*v*t+3*p) (v*(4*a+3)+(4*p+1)*t) := by
  unfold Square at *
  unfold Unit at hu
  grind

/-- At every 2-adic level there is a positive Pell unit with this exact valuation. -/
theorem unit_level (r : Nat) : ∃ p v h : Nat, Unit p v ∧ 0 < p ∧ v = 2^(r+1)*(2*h+1) := by
  induction r with
  | zero => exact ⟨4,6,1,by unfold Unit; decide,by decide,by decide⟩
  | succ r ih =>
    obtain ⟨p,v,h,hu,hp,hv⟩ := ih
    refine ⟨4*p^2+2*p+2*v^2, 2*(4*p+1)*v, 4*p*h+2*p+h, unit_square hu, ?_, ?_⟩
    · grind
    · rw [hv, Nat.pow_succ (n := 2) (m := r+1)]
      grind

/-- A square solution with the specified large 2-power dividing t, with a large anchor. -/
theorem lift_level (r : Nat) : ∃ a t q : Nat,
    Square a t ∧ r+2 ≤ a ∧ 0 < q ∧ t = 2^(r+1)*q := by
  induction r with
  | zero => exact ⟨2,4,2,by unfold Square; decide,by decide,by decide,by decide⟩
  | succ r ih =>
    obtain ⟨a,t,q,h,ha,hq,ht⟩ := ih
    by_cases hEven : q % 2 = 0
    · obtain ⟨p,v,w,hu,hp,hv⟩ := unit_level (r+1)
      obtain ⟨z,hq2⟩ : ∃ z : Nat, q = 2*z := ⟨q/2, by omega⟩
      let a' := (4*p+1)*a+2*v*t+3*p
      let t' := v*(4*a+3)+(4*p+1)*t
      let q' := (2*w+1)*(4*a+3)+(4*p+1)*z
      refine ⟨a',t',q',square_step h hu,?_,?_,?_⟩
      · dsimp [a']; grind
      · dsimp [q']; grind
      · dsimp [t',q']
        rw [hv,ht,hq2]
        rw [Nat.pow_succ (n := 2) (m := r+1)]
        grind
    · obtain ⟨p,v,w,hu,hp,hv⟩ := unit_level r
      obtain ⟨z,hq2⟩ : ∃ z : Nat, q = 2*z+1 := ⟨q/2, by omega⟩
      let a' := (4*p+1)*a+2*v*t+3*p
      let t' := v*(4*a+3)+(4*p+1)*t
      let q' := (2*w+1)*(2*a+1)+w+1+(4*p+1)*z+2*p
      refine ⟨a',t',q',square_step h hu,?_,?_,?_⟩
      · dsimp [a']; grind
      · dsimp [q']; grind
      · dsimp [t',q']
        rw [hv,ht,hq2]
        rw [Nat.pow_succ (n := 2) (m := r+1)]
        grind


/-- Five genuine digits, no leading zero, all digits strictly below the base. -/
def Pal5 (n b : Nat) : Prop := ∃ x y z : Nat,
  0 < x ∧ x < b ∧ y < b ∧ z < b ∧
  n = x*b^4+y*b^3+z*b^2+y*b+x

theorem anchor {a t : Nat} (h : Square a t) :
    t^4 = 4*a^4+12*a^3+17*a^2+12*a+4 := by
  unfold Square at h
  grind

theorem square_bounds {a t : Nat} (h : Square a t) (ha : 2 ≤ a) :
    a+1 < t ∧ t < 2*(a+1) := by
  unfold Square at h
  constructor
  · apply Classical.byContradiction
    intro hn
    have hl : t ≤ a+1 := by omega
    have hs := Nat.pow_le_pow_left hl 2
    grind
  · apply Classical.byContradiction
    intro hn
    have hl : 2*(a+1) ≤ t := by omega
    have hs := Nat.pow_le_pow_left hl 2
    grind

theorem binomial5 {s t b : Nat} (hs : 0 < s) (ht : t = s*(b+1))
    (hb : 6*s^4 < b) : Pal5 (t^4) b := by
  refine ⟨s^4,4*s^4,6*s^4,?_,?_,?_,hb,?_⟩
  · exact Nat.pow_pos hs
  · omega
  · omega
  · rw [ht, Nat.mul_pow]
    grind

theorem two_pow_inj {i j : Nat} (h : 2^i = 2^j) : i = j := by
  by_cases hij : i < j
  · have := Nat.pow_lt_pow_right (a:=2) (by decide) hij
    omega
  · by_cases hji : j < i
    · have := Nat.pow_lt_pow_right (a:=2) (by decide) hji
      omega
    · omega

/-- Literal anchor and K *other* bases. This directly implies Bašić OP3. -/
theorem very_palindromic (K : Nat) : ∃ n a : Nat, ∃ b : Fin K → Nat,
    17 < a ∧ n = 4*a^4+12*a^3+17*a^2+12*a+4 ∧ Pal5 n a ∧
    Function.Injective b ∧ ∀ i, b i ≠ a ∧ Pal5 n (b i) := by
  let r := 5*K+20
  obtain ⟨a,t,q,h,ha,hq,ht⟩ := lift_level r
  let b : Fin K → Nat := fun i => 2^(r+1-i.val)*q-1
  have hpos : ∀ i : Fin K, 0 < 2^(r+1-i.val)*q := by
    intro i
    exact Nat.mul_pos (Nat.two_pow_pos _) hq
  have hbplus : ∀ i : Fin K, b i + 1 = 2^(r+1-i.val)*q := by
    intro i
    dsimp [b]
    have := hpos i
    omega
  have hfactor : ∀ i : Fin K, t = 2^i.val*(b i+1) := by
    intro i
    rw [hbplus, ht, ← Nat.mul_assoc, ← Nat.pow_add]
    have hi := i.isLt
    have he : i.val + (r+1-i.val) = r+1 := by dsimp [r]; omega
    rw [he]
  have hlarge : ∀ i : Fin K, 6*(2^i.val)^4 < b i := by
    intro i
    have hi := i.isLt
    have he : i.val*4+4 ≤ r+1-i.val := by dsimp [r]; omega
    have hp := Nat.pow_le_pow_right (n:=2) (by decide) he
    rw [Nat.pow_add, Nat.pow_mul] at hp
    have hq1 : 1 ≤ q := by omega
    have hq2 := Nat.mul_le_mul_left (2^(r+1-i.val)) hq1
    have hp1 : 0 < (2^i.val)^4 := Nat.pow_pos (Nat.two_pow_pos _)
    have hx := hbplus i
    omega
  have ha17 : 17 < a := by dsimp [r] at ha; omega
  refine ⟨t^4,a,b,ha17,anchor h,?_,?_,?_⟩
  · exact ⟨4,12,17,by decide,by omega,by omega,ha17,anchor h⟩
  · intro i j hij
    apply Fin.ext
    apply two_pow_inj
    have hi := hfactor i
    have hj := hfactor j
    rw [hij] at hi
    have he : 2^i.val*(b j+1) = 2^j.val*(b j+1) := hi.symm.trans hj
    exact Nat.mul_right_cancel (by omega) he
  · intro i
    constructor
    · intro he
      have hf := hfactor i
      rw [he] at hf
      have hbds := square_bounds h (by omega : 2 ≤ a)
      by_cases hi : i.val = 0
      · rw [hi] at hf
        simp at hf
        omega
      · have h2 : 2 ≤ 2^i.val := by
          have hp := Nat.pow_le_pow_right (n:=2) (by decide) (i:=1) (j:=i.val) (by omega)
          simpa using hp
        have hm := Nat.mul_le_mul_right (a+1) h2
        omega
    · exact binomial5 (Nat.two_pow_pos _) (hfactor i) (hlarge i)

/-- The anchor is not even an arbitrary scalar multiple of the binomial pattern. -/
theorem nonbinomial : ¬ ∃ c : Nat, 4 = c ∧ 12 = 4*c ∧ 17 = 6*c := by omega

#print axioms unit_square
#print axioms square_step
#print axioms unit_level
#print axioms lift_level
#print axioms anchor
#print axioms square_bounds
#print axioms binomial5
#print axioms two_pow_inj
#print axioms very_palindromic
#print axioms nonbinomial

end BasicPal
