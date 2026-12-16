import Std

/-! Agent 71: exact integer Pell recurrence and rational scalar domination
    for the fixed-polyhedron projected-recession barrier. No real-number,
    number-field height or polyhedral theorem is claimed formalized here. -/
namespace ProjectedPell71

def pell : Nat -> Nat × Nat
  | 0 => (1,0)
  | n+1 => let p := pell n; (3*p.1+4*p.2,2*p.1+3*p.2)
def X (n : Nat) : Nat := (pell n).1
def Y (n : Nat) : Nat := (pell n).2
@[simp] theorem X_zero : X 0 = 1 := rfl
@[simp] theorem Y_zero : Y 0 = 0 := rfl
@[simp] theorem X_succ (n : Nat) : X (n+1) = 3*X n+4*Y n := rfl
@[simp] theorem Y_succ (n : Nat) : Y (n+1) = 2*X n+3*Y n := rfl

theorem pell_norm (n : Nat) : X n*X n = 2*Y n*Y n+1 := by
  induction n with
  | zero => decide
  | succ n ih => simp only [X_succ,Y_succ]; grind

theorem pell_add (a b : Nat) :
  X (a+b) = X a*X b+2*Y a*Y b ∧
  Y (a+b) = X a*Y b+Y a*X b := by
  induction b with
  | zero => simp
  | succ b ih =>
    rw [Nat.add_succ, X_succ, Y_succ, ih.1, ih.2, X_succ, Y_succ]
    constructor <;> grind

theorem pell_double (n : Nat) : Y (2*n) = 2*(X n*Y n) := by
  have h := (pell_add n n).2
  rw [show 2*n=n+n by omega, h]
  grind

theorem pell_parity (n : Nat) : X n % 2 = 1 ∧ Y n % 4 = (2*n)%4 := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [X_succ,Y_succ]
    have hx := ih.1
    have hy := ih.2
    omega

theorem two_coprime_x (n : Nat) : (2 : Nat).Coprime (X n) := by
  rw [Nat.coprime_iff_gcd_eq_one, Nat.gcd_rec, (pell_parity n).1]
  decide

theorem pell_dvd (k t : Nat) : 2^(k+1) ∣ Y t ↔ 2^k ∣ t := by
  induction k generalizing t with
  | zero =>
    simp only [Nat.zero_add, Nat.pow_one, Nat.pow_zero, Nat.one_dvd, iff_true]
    apply Nat.dvd_of_mod_eq_zero
    have h := (pell_parity t).2
    omega
  | succ k ih =>
    rcases Nat.mod_two_eq_zero_or_one t with he | ho
    · obtain ⟨m, hm⟩ := Nat.dvd_of_mod_eq_zero he
      subst t
      rw [pell_double, Nat.pow_succ', Nat.mul_dvd_mul_iff_left (by decide : 0 < 2)]
      have hc : (2^(k+1)).Coprime (X m) := (two_coprime_x m).pow_left (k+1)
      have hcancel : 2^(k+1) ∣ X m*Y m ↔ 2^(k+1) ∣ Y m := by
        constructor
        · exact hc.dvd_of_dvd_mul_left
        · intro hd; exact Nat.dvd_trans hd (Nat.dvd_mul_left (Y m) (X m))
      rw [hcancel, ih, Nat.pow_succ', Nat.mul_dvd_mul_iff_left (by decide : 0 < 2)]
    · have hY : Y t % 4 = 2 := by
        have h := (pell_parity t).2
        omega
      have hleft : ¬2^(k+1+1) ∣ Y t := by
        intro h
        have h4 : 4 ∣ 2^(k+1+1) := by
          exact Nat.pow_dvd_pow 2 (show 2 <= k+1+1 by omega)
        have hz := Nat.mod_eq_zero_of_dvd (Nat.dvd_trans h4 h)
        omega
      have hright : ¬2^(k+1) ∣ t := by
        intro h
        have h2 : 2 ∣ 2^(k+1) := by
          exact Nat.pow_dvd_pow 2 (show 1 <= k+1 by omega)
        have hz := Nat.mod_eq_zero_of_dvd (Nat.dvd_trans h2 h)
        omega
      exact ⟨fun h => False.elim (hleft h), fun h => False.elim (hright h)⟩

theorem pell_growth (t : Nat) : 3^t <= X t := by
  induction t with
  | zero => decide
  | succ t ih =>
    rw [Nat.pow_succ', X_succ]
    have h := Nat.mul_le_mul_left 3 ih
    omega

theorem pell_y_positive (t : Nat) (ht : 0 < t) : 0 < Y t := by
  cases t with
  | zero => omega
  | succ t =>
    rw [Y_succ]
    have h := pell_growth t
    have hp : 0 < 3^t := Nat.pow_pos (by decide)
    omega

-- All natural norm-one pairs are precisely the recurrence; descend on y.
theorem all_pell (x y : Nat) (hn : x*x = 2*y*y+1) :
    ∃ t : Nat, x = X t ∧ y = Y t := by
  induction y using Nat.strongRecOn generalizing x with
  | ind y ih =>
    by_cases hz : y=0
    · subst y
      have hx : x=1 := by
        have h : x*x=1*1 := by simpa using hn
        have h1 := Nat.mul_self_le_mul_self_iff.mp (Nat.le_of_eq h)
        have h2 := Nat.mul_self_le_mul_self_iff.mp (Nat.le_of_eq h.symm)
        omega
      exact ⟨0, by simpa using hx, by simp⟩
    · have hy2 : 2 <= y := by
        by_cases hy : y=1
        · subst y
          have he : x*x=3 := by simpa using hn
          by_cases h : x<=1
          · have hh := Nat.mul_le_mul h h
            omega
          · have hh := Nat.mul_le_mul (show 2<=x by omega) (show 2<=x by omega)
            omega
        · omega
      have hxy : y < x := by
        apply Nat.mul_self_lt_mul_self_iff.mp
        grind
      have h2x : 2*x <= 3*y := by
        apply Nat.mul_self_le_mul_self_iff.mp
        have hySq := Nat.mul_le_mul hy2 hy2
        grind
      have h4y : 4*y < 3*x := by
        apply Nat.mul_self_lt_mul_self_iff.mp
        grind
      let xp := 3*x-4*y
      let yp := 3*y-2*x
      have hxp : xp+4*y=3*x := by dsimp [xp]; omega
      have hyp : yp+2*x=3*y := by dsimp [yp]; omega
      have hd : yp<y := by dsimp [yp]; omega
      have hxback : 3*xp+4*yp=x := by omega
      have hyback : 2*xp+3*yp=y := by omega
      have hnp : xp*xp=2*yp*yp+1 := by
        grind
      obtain ⟨t, hxt, hyt⟩ := ih yp hd xp hnp
      refine ⟨t+1, ?_, ?_⟩
      · rw [X_succ, ← hxt, ← hyt, hxback]
      · rw [Y_succ, ← hxt, ← hyt, hyback]

-- Concrete exponential bound for every positive solution with divisibility.
theorem pell_exponential (k x y : Nat) (hy : 0 < y)
    (hn : x*x=2*y*y+1) (hd : 2^(k+1) ∣ y) :
    ∃ t : Nat, 2^k <= t ∧ 3^t <= x := by
  obtain ⟨t,hx,ht⟩ := all_pell x y hn
  have htpos : 0 < t := by
    by_cases h : t=0
    · subst t; simp at ht; omega
    · omega
  have hdt : 2^k ∣ t := (pell_dvd k t).mp (ht ▸ hd)
  exact ⟨t, Nat.le_of_dvd htpos hdt, hx ▸ pell_growth t⟩

-- Existence at the smallest admissible exponent, and the mod-four
-- exclusion of negative norm when the second coordinate is even.
theorem pell_exists_divisible (k : Nat) :
    ∃ x y : Nat, 0 < y ∧ x*x=2*y*y+1 ∧ 2^(k+1) ∣ y := by
  refine ⟨X (2^k), Y (2^k), pell_y_positive _ (Nat.pow_pos (by decide)),
    pell_norm _, (pell_dvd k _).mpr (Nat.dvd_refl _)⟩

theorem minus_one_even_impossible (x y : Nat) (he : 2 ∣ y) :
    x*x+1 ≠ 2*y*y := by
  intro h
  have hy : y % 2 = 0 := Nat.mod_eq_zero_of_dvd he
  have hm := congrArg (fun z : Nat => z % 4) h
  rw [Nat.add_mod (x*x) 1 4, Nat.mul_mod x x 4, Nat.mul_mod (2*y) y 4, Nat.mul_mod 2 y 4] at hm
  have hxs : x % 4 < 4 := Nat.mod_lt _ (by decide)
  have hys : y % 4 < 4 := Nat.mod_lt _ (by decide)
  have hyp : (y % 4) % 2 = 0 := by omega
  have hxys : x % 4 = 0 ∨ x % 4 = 1 ∨ x % 4 = 2 ∨ x % 4 = 3 := by omega
  have hyy : y % 4 = 0 ∨ y % 4 = 2 := by omega
  rcases hxys with hx|hx|hx|hx <;> rcases hyy with hy|hy <;> simp [hx,hy] at hm

-- Rational scalar version of the lifted quadratic lower bound. It makes no
-- impossible assumption that a rational square root of 2 exists.
theorem domination (a b x y s : Rat) (hya : 0 <= y)
    (hba : a <= b) (hxa : 0 <= x+a*y)
    (hs : 0 <= s) (hslack : a*y-x <= s) :
    (x-a*y)*(x+a*y) <= (x-a*y)*(x+a*y)+2*s*(x+b*y) ∧
    -( (x-a*y)*(x+a*y) ) <= (x-a*y)*(x+a*y)+2*s*(x+b*y) := by
  have hyb := Rat.mul_le_mul_of_nonneg_right hba hya
  have hxB : 0 <= x+b*y := by grind
  have hnon := Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0:Rat)<=2) hs) hxB
  have h1 := Rat.mul_le_mul_of_nonneg_left (show x+a*y<=x+b*y by grind) hs
  have h2 := Rat.mul_le_mul_of_nonneg_right hslack hxa
  have h3 : (a*y-x)*(x+a*y) <= s*(x+b*y) := by
    have h4 : s*(x+a*y)<=s*(x+b*y) := h1
    have h5 : (a*y-x)*(x+a*y)<=s*(x+a*y) := h2
    grind
  constructor <;> grind

end ProjectedPell71
#print axioms ProjectedPell71.pell_norm
#print axioms ProjectedPell71.pell_add
#print axioms ProjectedPell71.pell_double
#print axioms ProjectedPell71.pell_parity
#print axioms ProjectedPell71.two_coprime_x
#print axioms ProjectedPell71.pell_dvd
#print axioms ProjectedPell71.pell_growth
#print axioms ProjectedPell71.pell_y_positive
#print axioms ProjectedPell71.all_pell
#print axioms ProjectedPell71.pell_exponential
#print axioms ProjectedPell71.domination
#print axioms ProjectedPell71.pell_exists_divisible
#print axioms ProjectedPell71.minus_one_even_impossible
