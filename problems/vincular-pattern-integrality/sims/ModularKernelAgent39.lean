import Std

namespace ModularKernelAgent39

/-- Sum of least nonnegative residues for a list of integer differences. -/
def residueSum (m : Int) (xs : List Int) : Int := (xs.map (fun x => x % m)).sum

theorem residueSum_mod (m : Int) (xs : List Int) :
    residueSum m xs % m = xs.sum % m := by
  induction xs with
  | nil => simp [residueSum]
  | cons x xs ih =>
    change (x % m + residueSum m xs) % m = (x + xs.sum) % m
    calc
      (x % m + residueSum m xs) % m = (x + residueSum m xs) % m :=
        Int.emod_add_emod x m _
      _ = (x + residueSum m xs % m) % m := (Int.add_emod_emod x _ m).symm
      _ = (x + xs.sum % m) % m := by rw [ih]
      _ = (x + xs.sum) % m := Int.add_emod_emod x _ m

theorem residueSum_nonneg (m : Int) (hm : m ≠ 0) (xs : List Int) :
    0 ≤ residueSum m xs := by
  induction xs with
  | nil => simp [residueSum]
  | cons x xs ih =>
    change 0 ≤ x % m + residueSum m xs
    have hx := Int.emod_nonneg x hm
    omega

/-- Two directed four-cycles with opposite unit holonomy. -/
def differences (a b c d e f g h : Int) : List Int :=
  [b-a, c-b, d-c, a-d-1, f-e, g-f, h-g, e-h+1]

def numerator (m a b c d e f g h : Int) : Int :=
  residueSum m (differences a b c d e f g h)

theorem differences_sum_zero (a b c d e f g h : Int) :
    (differences a b c d e f g h).sum = 0 := by
  simp [differences]
  omega

theorem numerator_dvd (m a b c d e f g h : Int) :
    m ∣ numerator m a b c d e f g h := by
  apply Int.dvd_of_emod_eq_zero
  rw [numerator, residueSum_mod, differences_sum_zero]
  simp

theorem numerator_integral_nonneg (m a b c d e f g h : Int) (hm : 0 < m) :
    ∃ k : Int, 0 ≤ k ∧ numerator m a b c d e f g h = m * k := by
  let n := numerator m a b c d e f g h
  have hn : 0 ≤ n := residueSum_nonneg m (by omega) _
  have hd : n % m = 0 := Int.emod_eq_zero_of_dvd (numerator_dvd m a b c d e f g h)
  exact ⟨n / m, Int.ediv_nonneg hn (by omega), (Int.mul_ediv_cancel_of_emod_eq_zero hd).symm⟩

/-- Vanishing rectangular mixed differences give an exact additive gauge. -/
theorem rectangular_gauge {A B : Type} (D : A → B → Int) (a0 : A) (b0 : B)
    (h : ∀ a b, D a b - D a b0 - D a0 b + D a0 b0 = 0) :
    ∀ a b, D a b = D a b0 + (D a0 b - D a0 b0) := by
  intro a b
  have hh := h a b
  omega

theorem step_iter (g : Int → Int) (c : Int)
    (hs : ∀ z, g (z+1) = g z + c) :
    ∀ n : Nat, ∀ z : Int, g (z+(n:Int)) = g z + (n:Int)*c := by
  intro n
  induction n with
  | zero => intro z; simp
  | succ n ih =>
    intro z
    have hh := hs (z+(n:Int))
    have he : z + ((n+1 : Nat):Int) = z + (n:Int) + 1 := by omega
    rw [he, hh, ih, Int.natCast_succ, Int.add_mul, Int.one_mul]
    omega

/-- A periodic integer potential with constant unit-step increment is constant. -/
theorem periodic_unit_shift_constant (m : Nat) (hm : 0 < m) (g : Int → Int) (c : Int)
    (hper : ∀ z, g (z+(m:Int)) = g z)
    (hs : ∀ z, g (z+1) = g z+c) :
    c = 0 ∧ ∀ z, g z = g 0 := by
  have h0 := step_iter g c hs m 0
  have hp := hper 0
  have hc : (m:Int)*c = 0 := by omega
  have hn : (m:Int) ≠ 0 := by omega
  have hz : c = 0 := (Int.mul_eq_zero.mp hc).resolve_left hn
  refine ⟨hz, ?_⟩
  intro z
  by_cases h : 0 ≤ z
  · have hi := step_iter g c hs z.natAbs 0
    rw [Int.natAbs_of_nonneg h, hz] at hi
    simpa using hi
  · have hn := Int.ofNat_natAbs_of_nonpos (a := z) (by omega)
    have hi := step_iter g c hs z.natAbs z
    rw [hn, hz] at hi
    have hsum : z + -z = 0 := by omega
    rw [hsum] at hi
    simpa using hi.symm

/-- Four zero-edge transport equations and four vertex balances imply the
unit holonomy identity for a potential on the first outgoing edge. -/
theorem four_cycle_transport
    (a b c d A B C D : Int → Int) (p q r s : Int)
    (e1 : ∀ z, a z + A z = 0)
    (e2 : ∀ z, b z + B z = 0)
    (e3 : ∀ z, c z + C z = 0)
    (e4 : ∀ z, d z + D (z+1) = 0)
    (v1 : ∀ z, D z + a z = p)
    (v2 : ∀ z, A z + b z = q)
    (v3 : ∀ z, B z + c z = r)
    (v4 : ∀ z, C z + d z = s) :
    ∀ z, a (z+1) = a z + (p+q+r+s) := by
  intro z
  have h1 := e1 z
  have h2 := e2 z
  have h3 := e3 z
  have h4 := e4 z
  have h5 := v1 (z+1)
  have h6 := v2 z
  have h7 := v3 z
  have h8 := v4 z
  omega

/-- A private residue-one cell of an integral scaled table forces divisibility. -/
theorem residue_one_forces_divisibility (m t k : Int)
    (h : m*k = t) : m ∣ t := ⟨k, h.symm⟩

#print axioms residueSum_mod
#print axioms numerator_integral_nonneg
#print axioms rectangular_gauge
#print axioms periodic_unit_shift_constant
#print axioms four_cycle_transport
#print axioms residue_one_forces_divisibility

end ModularKernelAgent39
