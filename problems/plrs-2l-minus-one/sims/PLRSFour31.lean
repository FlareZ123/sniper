import Lean
import Std

namespace PLRSFour31

-- A residue can be certified with an explicit quotient, avoiding modular
-- cancellation assumptions at even moduli.
theorem residue_of_eq (n a r q : Int) (he : n = r+a*q)
    (hr : 0 ≤ r) (ha : r < a) : n % a = r := by
  rw [he, Int.add_mul_emod_self_left, Int.emod_eq_of_lt hr ha]

-- The even-modulus A contribution, n even and n odd respectively.
-- x is the even member of the pair after multiplication by 3^{-1}.
theorem a_mod_one (k x : Int) (hk : 1 ≤ k) (hko : k % 2 = 1)
    (hx : 0 ≤ x ∧ x < 3*k+1) (hxe : x % 2 = 0) :
    let a := 3*k+1
    let u := 2*k+1
    1 ≤ x+(x-u)%a-(3*x)%a ∧ x+(x-u)%a-(3*x)%a ≤ a-1 ∧
    1 ≤ x+(x+u)%a-(3*x)%a ∧ x+(x+u)%a-(3*x)%a ≤ a-1 := by
  dsimp
  have hy : (x-(2*k+1))%(3*k+1) =
      if x < 2*k+1 then x+k else x-(2*k+1) := by
    split
    · apply residue_of_eq _ _ _ (-1) <;> omega
    · apply Int.emod_eq_of_lt <;> omega
  have hz : (x+(2*k+1))%(3*k+1) =
      if x < k then x+(2*k+1) else x-k := by
    split
    · apply Int.emod_eq_of_lt <;> omega
    · apply residue_of_eq _ _ _ 1 <;> omega
  have hr : (3*x)%(3*k+1) =
      if x ≤ k then 3*x else if x ≤ 2*k then 3*x-(3*k+1) else 3*x-2*(3*k+1) := by
    split
    · apply Int.emod_eq_of_lt <;> omega
    · split
      · apply residue_of_eq _ _ _ 1 <;> omega
      · apply residue_of_eq _ _ _ 2 <;> omega
  rw [hy,hz,hr]
  split <;> split <;> split
  all_goals (try split)
  all_goals omega

theorem a_mod_two (k x : Int) (hk : 0 ≤ k) (hke : k % 2 = 0)
    (hx : 0 ≤ x ∧ x < 3*k+2) (hxe : x % 2 = 0) :
    let a := 3*k+2
    let u := k+1
    1 ≤ x+(x-u)%a-(3*x)%a ∧ x+(x-u)%a-(3*x)%a ≤ a-1 ∧
    1 ≤ x+(x+u)%a-(3*x)%a ∧ x+(x+u)%a-(3*x)%a ≤ a-1 := by
  dsimp
  have hy : (x-(k+1))%(3*k+2) =
      if x < k+1 then x+2*k+1 else x-(k+1) := by
    split
    · apply residue_of_eq _ _ _ (-1) <;> omega
    · apply Int.emod_eq_of_lt <;> omega
  have hz : (x+(k+1))%(3*k+2) =
      if x < 2*k+1 then x+(k+1) else x-(2*k+1) := by
    split
    · apply Int.emod_eq_of_lt <;> omega
    · apply residue_of_eq _ _ _ 1 <;> omega
  have hr : (3*x)%(3*k+2) =
      if x ≤ k then 3*x else if x ≤ 2*k+1 then 3*x-(3*k+2) else 3*x-2*(3*k+2) := by
    split
    · apply Int.emod_eq_of_lt <;> omega
    · split
      · apply residue_of_eq _ _ _ 1 <;> omega
      · apply residue_of_eq _ _ _ 2 <;> omega
  rw [hy,hz,hr]
  split <;> split <;> split
  all_goals (try split)
  all_goals omega

-- Exact maxima in the even-time branch of the A contribution.
theorem a_mod_one_max (k : Int) (hk : 1 ≤ k) :
    let a := 3*k+1
    let x := k+1
    let u := 2*k+1
    (3*x)%a = 2 ∧ x+(x-u)%a-(3*x)%a = a-1 := by
  dsimp
  have h1 : (3*(k+1))%(3*k+1) = 2 := by
    apply residue_of_eq _ _ _ 1 <;> omega
  have h2 : (k+1-(2*k+1))%(3*k+1) = 2*k+1 := by
    apply residue_of_eq _ _ _ (-1) <;> omega
  rw [h1,h2]
  omega

theorem a_mod_two_max (k : Int) (hkp : 2 ≤ k) :
    let a := 3*k+2
    let x := 2*k+2
    let u := k+1
    (3*x)%a = 2 ∧ x+(x-u)%a-(3*x)%a = a-1 := by
  dsimp
  have h1 : (3*(2*k+2))%(3*k+2) = 2 := by
    apply residue_of_eq _ _ _ 2 <;> omega
  have h2 : (2*k+2-(k+1))%(3*k+2) = k+1 := by
    apply residue_of_eq _ _ _ 0 <;> omega
  rw [h1,h2]
  omega

-- Odd-modulus B contribution; t is n mod B. The 2-inverse pair
-- has sum (2t-1+B)/2 when t>0 and (B-1)/2 at the wrap.
theorem b_bounds (b t : Int) (_hb : 1 ≤ b) (hbo : b % 2 = 1)
    (ht : 0 ≤ t ∧ t < b) :
    let v := if t=0 then (b-1)/2 else t-(b+1)/2
    (-(b-1) ≤ 2*v ∧ 2*v ≤ b-1) := by
  dsimp
  split <;> omega

-- Odd-modulus D contribution: for the two consecutive residues u,u+1,
-- the two inverse-three quotient digits are distinct members of {0,1,2}.
-- The inverse-two quotient digits are 0 and 1.
theorem d_nonwrap_bounds (d u a b e : Int) (hd : 1 ≤ d)
    (hdo : d % 2 = 1) (hu : 0 ≤ u ∧ u ≤ d-2)
    (ha : 0 ≤ a ∧ a ≤ 2) (hb : 0 ≤ b ∧ b ≤ 2) (hab : a ≠ b)
    (he : 6*e = -(2*u+1)+d*(2*(a+b)-3)) :
    -(d-1) ≤ 2*e ∧ 2*e ≤ d-1 := by
  have h : a+b=1 ∨ a+b=2 ∨ a+b=3 := by omega
  rcases h with h | h | h <;> rw [h] at he <;> omega

theorem d_wrap_bounds (d a e : Int) (hd : 1 ≤ d)
    (hdo : d % 2 = 1) (ha : 0 ≤ a ∧ a ≤ 2)
    (he : 6*e = -d+1+2*a*d) :
    -(d-1) ≤ 2*e ∧ 2*e ≤ d-1 := by
  have h : a=0 ∨ a=1 ∨ a=2 := by omega
  rcases h with h | h | h <;> rw [h] at he <;> omega

theorem d_max (d e : Int) (he : 6*e = 3*d-3) : 2*e = d-1 := by omega

-- Cleared exact formula for the sum of the two consecutive denumerant
-- differences. All factors are positive and the local bounds above are
-- combined with coefficient positivity, without rational division.
def margin (a b c d : Int) : Int := 2*b*c*d+2*a*b*d+a*c*d+a*b*c

theorem local_sum_bounds (a b c d ra rb rc rd : Int)
    (ha : 1 ≤ a) (hb : 1 ≤ b) (hc : 1 ≤ c) (hd : 1 ≤ d)
    (hra : 1 ≤ ra ∧ ra ≤ a-1) (hrc : 1 ≤ rc ∧ rc ≤ c-1)
    (hrb : -(b-1) ≤ 2*rb ∧ 2*rb ≤ b-1)
    (hrd : -(d-1) ≤ 2*rd ∧ 2*rd ≤ d-1) :
    let p := a*b*c*d
    let q := 2*b*c*d*ra+2*a*c*d*rb+2*a*b*d*rc+2*a*b*c*rd
    (-2*p+margin a b c d ≤ q ∧ q ≤ 6*p-margin a b c d) := by
  dsimp [margin]
  have hbc : 0 ≤ b*c*d := Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  have hac : 0 ≤ a*c*d := Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  have hab : 0 ≤ a*b*d := Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  have habc : 0 ≤ a*b*c := Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  have h1 := Int.mul_le_mul_of_nonneg_left (show 2 ≤ 2*ra by omega) hbc
  have h2 := Int.mul_le_mul_of_nonneg_left (show 2*ra ≤ 2*(a-1) by omega) hbc
  have h3 := Int.mul_le_mul_of_nonneg_left hrb.1 hac
  have h4 := Int.mul_le_mul_of_nonneg_left hrb.2 hac
  have h5 := Int.mul_le_mul_of_nonneg_left (show 2 ≤ 2*rc by omega) hab
  have h6 := Int.mul_le_mul_of_nonneg_left (show 2*rc ≤ 2*(c-1) by omega) hab
  have h7 := Int.mul_le_mul_of_nonneg_left hrd.1 habc
  have h8 := Int.mul_le_mul_of_nonneg_left hrd.2 habc
  grind

theorem value_bounds (p bd mar q n e v : Int)
    (hp : 0 < p) (hbd : 0 ≤ bd) (hm : 2*bd < mar) (hn : 1 ≤ n)
    (he : e = bd ∨ e = -bd)
    (hq : -2*p+mar ≤ q ∧ q ≤ 6*p-mar)
    (hv : 2*p*v = 4*n-2+2*e-2*p+q) :
    -1 ≤ v ∧ (4*n-2+2*bd < mar → v ≤ 1) := by
  have hp2 : 0 ≤ 2*p := by omega
  have he2 : -bd ≤ e ∧ e ≤ bd := by omega
  constructor
  · by_cases h : -1 ≤ v
    · exact h
    · have hl := Int.mul_le_mul_of_nonneg_left (show v ≤ -2 by omega) hp2
      omega
  · intro hn2
    by_cases h : v ≤ 1
    · exact h
    · have hu := Int.mul_le_mul_of_nonneg_left (show 2 ≤ v by omega) hp2
      omega

-- u=m/2. Polynomial threshold and exact simultaneous congruences.
def nStar (u : Int) : Int := (2*u-1)*(6*u*u-2*u-2)

theorem star_identity (u : Int) :
    let a := 2*u-2
    let b := 2*u-1
    let c := 2*u
    let d := 2*u+1
    4*nStar u-2+2*b*d = margin a b c d := by
  dsimp [nStar, margin]
  grind

theorem star_congruences (u : Int) (hu : 3 ≤ u) :
    let n := nStar u
    n%(2*u-2)=2 ∧ n%(2*u-1)=0 ∧ n%(2*u)=2 ∧ n%(2*u+1)=2*u := by
  dsimp
  constructor
  · apply residue_of_eq _ _ _ (6*u*u+u)
    · unfold nStar; grind
    · omega
    · omega
  constructor
  · apply residue_of_eq _ _ _ (6*u*u-2*u-2)
    · unfold nStar; grind
    · omega
    · omega
  constructor
  · apply residue_of_eq _ _ _ (6*u*u-5*u-1)
    · unfold nStar; grind
    · omega
    · omega
  · apply residue_of_eq _ _ _ (6*u*u-8*u+2)
    · unfold nStar; grind
    · omega
    · omega

theorem star_index (u : Int) :
    4*(nStar u-(2*u-2)-2*u)+1 =
      6*(2*u)^3-10*(2*u)^2-12*(2*u)+17 := by
  unfold nStar
  grind

theorem coefficient_two (p v : Int) (hp : 0 < p) (h : 2*p*v = 4*p) : v=2 := by
  by_cases he : v=2
  · exact he
  · have hh : v ≤ 1 ∨ 3 ≤ v := by omega
    rcases hh with hh | hh
    · have h1 := Int.mul_le_mul_of_nonneg_left hh (show 0 ≤ 2*p by omega)
      omega
    · have h1 := Int.mul_le_mul_of_nonneg_left hh (show 0 ≤ 2*p by omega)
      omega

#print axioms residue_of_eq
#print axioms a_mod_one
#print axioms a_mod_two
#print axioms a_mod_one_max
#print axioms a_mod_two_max
#print axioms b_bounds
#print axioms d_nonwrap_bounds
#print axioms d_wrap_bounds
#print axioms d_max
#print axioms local_sum_bounds
#print axioms value_bounds
#print axioms star_identity
#print axioms star_congruences
#print axioms star_index
#print axioms coefficient_two

end PLRSFour31
