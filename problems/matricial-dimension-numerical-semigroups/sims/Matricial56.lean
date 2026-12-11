import Std

namespace Matricial56

/-- The arithmetic kernel of the intrinsic dimension-two classification. -/
def gcdList : List Nat → Nat
  | [] => 0
  | x :: xs => Nat.gcd x (gcdList xs)

theorem dvd_gcdList (d : Nat) (xs : List Nat) :
    d ∣ gcdList xs ↔ ∀ x ∈ xs, d ∣ x := by
  induction xs with
  | nil => simp [gcdList]
  | cons x xs ih => simp [gcdList, Nat.dvd_gcd_iff, ih]

def prefixMembers (S : Nat → Bool) (g : Nat) : List Nat :=
  (List.range g).filter S

def pgcd (S : Nat → Bool) (g : Nat) : Nat := gcdList (prefixMembers S g)

theorem dvd_pgcd (S : Nat → Bool) (d g : Nat) :
    d ∣ pgcd S g ↔ ∀ n : Nat, n < g → S n = true → d ∣ n := by
  simp [pgcd, dvd_gcdList, prefixMembers, List.mem_filter, List.mem_range, and_imp]

theorem pgcd_divides_member (S : Nat → Bool) (n g : Nat)
    (hn : n < g) (hs : S n = true) : pgcd S g ∣ n :=
  (dvd_pgcd S (pgcd S g) g).mp (Nat.dvd_refl _) n hn hs

def barrier (d g n : Nat) : Prop := d ∣ n ∨ g < n

theorem barrier_contains (S : Nat → Bool) (g : Nat) (hg : S g = false) :
    ∀ n, S n = true → barrier (pgcd S g) g n := by
  intro n hn
  by_cases h : n < g
  · exact Or.inl (pgcd_divides_member S n g h hn)
  · right
    by_cases ht : g < n
    · exact ht
    · have he : n = g := by omega
      subst n
      simp_all

theorem barrier_excludes (S : Nat → Bool) (g : Nat)
    (h : ¬ pgcd S g ∣ g) : ¬ barrier (pgcd S g) g g := by
  simp [barrier, h]

/-- Every gap is cut off by a canonical cyclic-plus-tail factor, and vice versa. -/
theorem gap_criterion_intersection (S : Nat → Bool)
    (h : ∀ g, S g = false → ¬ pgcd S g ∣ g) (n : Nat) :
    S n = true ↔ ∀ g, S g = false → barrier (pgcd S g) g n := by
  constructor
  · intro hn g hg; exact barrier_contains S g hg n hn
  · intro hn
    by_cases hS : S n = true
    · exact hS
    · have hF : S n = false := (Bool.not_eq_true (S n)) ▸ hS
      exact False.elim ((barrier_excludes S n (h n hF)) (hn n hF))

/-- The least common-prefix gcd is itself a witness against a gap whenever
    some integer divisor separates that gap. -/
theorem gap_divisor_iff (S : Nat → Bool) (g : Nat) :
    (∃ d, (∀ n, n < g → S n = true → d ∣ n) ∧ ¬ d ∣ g) ↔
    ¬ pgcd S g ∣ g := by
  constructor
  · rintro ⟨d,hd,hg⟩ h
    exact hg (Nat.dvd_trans ((dvd_pgcd S d g).mpr hd) h)
  · intro h
    exact ⟨pgcd S g, fun n hn hs => pgcd_divides_member S n g hn hs, h⟩

/-- A positive gap divisible by the gcd of all its earlier members gives a
    quotient whose earlier members have no common divisor >1. -/
theorem quotient_prefix_primitive (S : Nat → Bool) (g d : Nat)
    (hd : 0 < d) (he : pgcd S g = d) (hdiv : d ∣ g) :
    pgcd (fun n => S (d*n)) (g/d) = 1 := by
  have hmul : d * (g/d) = g := Nat.mul_div_cancel' hdiv
  have hD : ∀ n, n < g → S n = true → d ∣ n := by
    rw [← he]; exact fun n hn hs => pgcd_divides_member S n g hn hs
  have h1 : pgcd (fun n => S (d*n)) (g/d) ∣ 1 := by
    let k := pgcd (fun n => S (d*n)) (g/d)
    have hk : d*k ∣ pgcd S g := by
      apply (dvd_pgcd S (d*k) g).mpr
      intro n hn hs
      obtain ⟨q,hq⟩ := hD n hn hs
      have hqg : q < g/d := by
        apply (Nat.mul_lt_mul_left hd).mp
        rw [hmul,← hq]
        exact hn
      have hqs : S (d*q) = true := by simpa [hq] using hs
      have hkq : k ∣ q := pgcd_divides_member (fun n => S (d*n)) q (g/d) hqg hqs
      obtain ⟨u,hu⟩ := hkq
      exact ⟨u, by rw [hq,hu,Nat.mul_assoc]⟩
    rw [he] at hk
    obtain ⟨u,hu⟩ := hk
    have hh : d*1 = d*(k*u) := by simpa [Nat.mul_assoc] using hu
    have hh' : 1 = k*u := Nat.eq_of_mul_eq_mul_left hd hh
    exact ⟨u,hh'⟩
  exact Nat.dvd_one.mp h1

/-- Divisibility is preserved by moving to a later stage of a descending
    divisor chain; this is the closure calculation for the chain form. -/
theorem chain_add (a b c x y : Nat) (hab : b ∣ a) (hbc : c ∣ b)
    (hx : a ∣ x) (hy : b ∣ y) : c ∣ x+y :=
  Nat.dvd_add (Nat.dvd_trans hbc (Nat.dvd_trans hab hx)) (Nat.dvd_trans hbc hy)

/-- Elementary evaluation-separator fact used by the CRT construction:
    if two functions agree termwise they agree on every integral combination. -/
theorem equal_eval_sum (f g : Nat → Int) (xs : List (Int × Nat))
    (h : ∀ p ∈ xs, f p.2 = g p.2) :
    (xs.map (fun p => p.1 * f p.2)).sum = (xs.map (fun p => p.1*g p.2)).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [h x (by simp), ih (fun p hp => h p (by simp [hp]))]

/-- Integral power remainder in a monic cubic, by literal companion multiplication. -/
structure Vec3 where
  x : Int
  y : Int
  z : Int
  deriving DecidableEq, Repr

def step (a b c : Int) (u : Vec3) : Vec3 :=
  ⟨-a*u.z, u.x-b*u.z, u.y-c*u.z⟩

def p (a b c : Int) : Nat → Vec3
  | 0 => ⟨1,0,0⟩
  | n+1 => step a b c (p a b c n)

def D (u v : Vec3) : Int := u.y*v.z-u.z*v.y

set_option maxHeartbeats 0 in
theorem cubic_obstruction_57810 (a b c : Int) :
    let v := p a b c
    (v 11).y = -a*a*(v 5).y + (b*b-a*c)*(v 7).y + (b*c-2*a)*(v 8).y-c*(v 10).y ∧
    (v 11).z = -a*a*(v 5).z + (b*b-a*c)*(v 7).z + (b*c-2*a)*(v 8).z-c*(v 10).z := by
  dsimp [p,step]
  constructor <;> grind

set_option maxHeartbeats 0 in
theorem cubic_obstruction_579 (a b c : Int) :
    let v := p a b c
    (v 11).y = a*a*(v 5).y + (2*a*c-b*b)*(v 7).y + (c*c-2*b)*(v 9).y ∧
    (v 11).z = a*a*(v 5).z + (2*a*c-b*b)*(v 7).z + (c*c-2*b)*(v 9).z := by
  dsimp [p,step]
  constructor <;> grind

set_option maxHeartbeats 0 in
theorem determinant_68 (a b c : Int) :
    D (p a b c 6) (p a b c 8) =
      (a-b*c)*(2*a*a*b+3*a*a*c*c-4*a*b*b*c+b^4) := by
  dsimp [D,p,step]
  grind

/-- The residual scalar in the cubic Hermite-basis closure condition. -/
theorem cubic_hermite_theta (a b c V W : Int) :
    W*(-2*V*W*b+W*W*(b*c-a)) - V*(V*V-2*V*W*c+W*W*(c*c-b)) =
      W^3*(b*c-a)-V*W^2*b-V*(V-W*c)^2 := by grind

/-- Membership test for a full-rank triangular HNF lattice. -/
theorem triangular_membership (U V W y z : Int) (hW : 0 < W) :
    (∃ j k : Int, y = U*j+V*k ∧ z = W*k) ↔
      W ∣ z ∧ U*W ∣ W*y-V*z := by
  constructor
  · rintro ⟨j,k,hy,hz⟩
    exact ⟨⟨k,hz⟩,⟨j,by rw [hy,hz]; grind⟩⟩
  · rintro ⟨⟨k,hz⟩,⟨j,hj⟩⟩
    refine ⟨j,k,?_,hz⟩
    rw [hz] at hj
    have hh : W*y = W*(U*j+V*k) := by grind
    have hw : W ≠ 0 := by omega
    exact Int.eq_of_mul_eq_mul_left hw hh

/-- Literal coefficient recurrence is the proposed scalar test. -/
theorem recurrence_coordinate (a b c : Int) (n : Nat) :
    (p a b c n).y = (p a b c (n+1)).z+c*(p a b c n).z := by
  simp [p,step]

/-- A composite modulus suffices for the infinitely many nonmultiples in
    the arbitrary-semigroup decision theorem: no prime search is necessary. -/
theorem exact_composite_order (a q n : Nat) (ha : 1 < a) (hq : 1 < q) :
    a^n % (a^q-1) = 1 ↔ q ∣ n := by
  let K := a^q-1
  have hK : 1 < K := by
    have H := Nat.pow_lt_pow_right ha hq
    simp at H
    dsimp [K]
    omega
  have hA : a^q = K+1 := by
    have H := Nat.one_lt_pow (n:=q) (by omega) ha
    dsimp [K]
    omega
  have hQ : a^q % K = 1 := by
    rw [hA, Nat.add_mod, Nat.mod_self, Nat.mod_eq_of_lt hK]
    simp [Nat.mod_eq_of_lt hK]
  have hL : ∀ l : Nat, (a^q)^l % K = 1 := by
    intro l
    induction l with
    | zero => simp [Nat.mod_eq_of_lt hK]
    | succ l ih =>
      rw [Nat.pow_succ, Nat.mul_mod, ih, hQ]
      simp [Nat.mod_eq_of_lt hK]
  have hn : n % q + q*(n/q) = n := Nat.mod_add_div n q
  have hR : a^n % K = a^(n%q) % K := by
    conv => lhs; rw [← hn]
    rw [Nat.pow_add, Nat.pow_mul, Nat.mul_mod, hL]
    simp
  change a^n % K = 1 ↔ q ∣ n
  rw [hR, Nat.dvd_iff_mod_eq_zero]
  constructor
  · intro hm
    by_cases hz : n%q = 0
    · exact hz
    · have hlt : n%q < q := Nat.mod_lt _ (by omega)
      have hp := Nat.pow_lt_pow_right ha hlt
      rw [hA] at hp
      have hple : a^(n%q) ≤ K := by omega
      have hp1 : 1 < a^(n%q) := Nat.one_lt_pow hz ha
      by_cases he : a^(n%q) = K
      · rw [he, Nat.mod_self] at hm
        omega
      · rw [Nat.mod_eq_of_lt (by omega : a^(n%q) < K)] at hm
        omega
  · intro hz
    simp [hz, Nat.mod_eq_of_lt hK]

#print axioms exact_composite_order
#print axioms dvd_pgcd
#print axioms gap_criterion_intersection
#print axioms gap_divisor_iff
#print axioms quotient_prefix_primitive
#print axioms chain_add
#print axioms equal_eval_sum
#print axioms cubic_obstruction_57810
#print axioms cubic_obstruction_579
#print axioms determinant_68
#print axioms cubic_hermite_theta
#print axioms triangular_membership
#print axioms recurrence_coordinate
end Matricial56
