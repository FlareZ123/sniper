import Std

namespace MixedCycle8

-- All deviations here are scaled by 12Q, with Q=2^s-1.
def Chain : Int → List Int → Prop
  | _, [] => True
  | x, y :: ys => 2*y = -x ∧ Chain y ys

def endOf (x : Int) : List Int → Int
  | [] => x
  | y :: ys => endOf y ys

theorem chain_sum (x : Int) (xs : List Int) (h : Chain x xs) :
    3*xs.sum = endOf x xs - x := by
  induction xs generalizing x with
  | nil => simp [endOf]
  | cons y ys ih =>
    rcases h with ⟨hy, hys⟩
    have he := ih y hys
    simp only [List.sum_cons, endOf]
    omega

theorem cycle_sum_scaled (Q B z1 z2 z3 : Int) (tail : List Int)
    (hB : B = Q+1) (h1 : z1 = 3*B) (h2 : z1+z2 = 2*Q)
    (h3 : z3 = -2*z2) (hc : Chain z1 tail)
    (hend : endOf z1 tail = -6) :
    z1+z2+z3+tail.sum = z1 := by
  have ht := chain_sum z1 tail hc
  omega

-- Numerator of beta=2*t/3+w/Q when 9 divides Q and Q+1=4w.
def numer (t Q w : Nat) := 2*t*(Q/3)+w

theorem numerator_coprime (t Q w : Nat) (hq : 9 ∣ Q)
    (hw : Q+1=4*w) (h3w : ¬3 ∣ w) : Nat.Coprime (numer t Q w) Q := by
  have hq3 : 3 ∣ Q := Nat.dvd_trans (by decide : 3 ∣ 9) hq
  have hdiv : 3*(Q/3)=Q := by
    have := Nat.div_mul_cancel hq3
    omega
  let N := numer t Q w
  let g := Nat.gcd N Q
  have hgN : g ∣ N := Nat.gcd_dvd_left N Q
  have hgQ : g ∣ Q := Nat.gcd_dvd_right N Q
  have heq : 3*N = (2*t)*Q + 3*w := by
    dsimp [N,numer]
    rw [Nat.mul_add]
    calc
      3 * (2*t*(Q/3)) + 3*w = (2*t)*(3*(Q/3)) + 3*w := by ac_rfl
      _ = (2*t)*Q + 3*w := by rw [hdiv]
  have ha : g ∣ 3*N := Nat.dvd_mul_left_of_dvd hgN 3
  have hb : g ∣ (2*t)*Q := Nat.dvd_mul_left_of_dvd hgQ (2*t)
  have hc : g ∣ 3*w := by
    have h := Nat.dvd_sub ha hb
    rwa [heq, Nat.add_sub_cancel_left] at h
  have hd : g ∣ 4*(3*w) := Nat.dvd_mul_left_of_dvd hc 4
  have he : g ∣ 3*Q := Nat.dvd_mul_left_of_dvd hgQ 3
  have hf : 4*(3*w)=3*Q+3 := by omega
  have hg3 : g ∣ 3 := by
    have h := Nat.dvd_sub hd he
    rwa [hf, Nat.add_sub_cancel_left] at h
  have hQdiv : 3 ∣ Q/3 := by
    obtain ⟨k,hk⟩ := hq
    refine ⟨k, ?_⟩
    omega
  have hN3 : ¬3 ∣ N := by
    intro h
    have h' : 3 ∣ 2*t*(Q/3) := Nat.dvd_mul_left_of_dvd hQdiv (2*t)
    have h'' := Nat.dvd_sub h h'
    apply h3w
    dsimp [N,numer] at h''
    rwa [Nat.add_sub_cancel_left] at h''
  have hgpos : 0<g := by
    have hn : g ≠ 0 := by
      intro hz
      rw [hz] at hg3
      simp at hg3
    omega
  have hgle : g≤3 := Nat.le_of_dvd (by decide) hg3
  have hg1 : g=1 := by
    have hc : g=1 ∨ g=2 ∨ g=3 := by omega
    rcases hc with h | h | h
    · exact h
    · rw [h] at hg3
      contradiction
    · rw [h] at hgN
      exact False.elim (hN3 hgN)
  exact hg1

-- For every positive multiple of six, the explicit odd denominator survives.
theorem power_mod_nine (j : Nat) : 2^(6*j)%9=1 := by
  rw [Nat.pow_mul]
  change 64^j%9=1
  induction j with
  | zero => decide
  | succ j ih => rw [Nat.pow_succ, Nat.mul_mod, ih]

theorem explicit_denominator (j : Nat) (hj : 0<j) :
    Nat.Coprime (numer (6*j+2) (2^(6*j)-1) (2^(6*j-2))) (2^(6*j)-1) := by
  have hpos : 0<2^(6*j) := Nat.pow_pos (by decide)
  have hq : 9 ∣ 2^(6*j)-1 := by
    apply Nat.dvd_of_mod_eq_zero
    have h := power_mod_nine j
    omega
  have hpow : 2^(6*j-2)*4 = 2^(6*j) := by
    calc
      2^(6*j-2)*4 = 2^(6*j-2)*2^2 := by rfl
      _ = 2^(6*j-2+2) := (Nat.pow_add 2 _ _).symm
      _ = 2^(6*j) := by congr 1; omega
  apply numerator_coprime _ _ _ hq
  · omega
  · intro hd
    have hc := Nat.Coprime.pow_left (6*j-2) (by decide : Nat.Coprime 2 3)
    have he := Nat.Coprime.dvd_of_dvd_mul_left hc.symm (show 3 ∣ 2^(6*j-2)*1 by simpa using hd)
    contradiction

-- The degree equations for the gadget's random-tree certificate, scaled by 4.
-- U,V are the incoming middle and total low cross-edge marginals, in a common
-- denominator D. R is the root marginal. The four internal triples give
-- 4D-scaled expected degrees as below. All non-high vertices have degree 2.
theorem degree_certificate (D U V R : Int)
    (_hD : 0 ≤ D) (_hU : 0 ≤ U) (hU' : U ≤ D)
    (_hR : 0 ≤ R) (hR' : R ≤ D) (hUV : U+2*V=D) :
    4*D+(3*D+U) ≤ 8*D ∧
    4*D+4*R ≤ 8*D ∧
    4*D+4*(D-U)+4*U=8*D ∧
    4*D+2*(D-U)+2*(D+U)=8*D ∧
    2*(3*D+U)+4*V=8*D := by omega

-- The maximal-tree estimate: the budget of 6 internal edges per gadget,
-- at most 3 matching, and nonnegative excess over external weight 1.
theorem internal_excess_bound (x D k j : Int)
    (hx : x ≤ D) (hx' : D ≤ 2*x)
    (hk : k≤6) (hj : j≤3) (_hk0 : 0≤k) (_hj0 : 0≤j) :
    k*(2*x-D)+j*(D-x) ≤ 9*x-3*D := by
  have h1 := Int.mul_le_mul_of_nonneg_right hk (show 0≤2*x-D by omega)
  have h2 := Int.mul_le_mul_of_nonneg_right hj (show 0≤D-x by omega)
  omega

-- Complementary pin: the internal tree exchanges require D-x <= y,
-- and a new cross-copy edge cannot have weight y+x>D at an optimum.
theorem pin_coordinate (D x y : Int) (hlo : D-x≤y) (hedge : y+x≤D) :
    y=D-x := by omega

theorem free_coordinate_interval (D x y : Int)
    (hattach : D≤x+y) (hcycle : x+y≤2*x) : D-x≤y ∧ y≤x := by omega

-- A reduced fraction A/Q cannot attain its exact slope at a positive
-- integer level strictly less than Q.
theorem strict_gap_below (Q A k u : Nat) (hc : Nat.Coprime A Q)
    (hk : 0<k) (hkQ : k<Q) (h : Q*u≤k*A) : Q*u<k*A := by
  have hn : Q*u≠k*A := by
    intro he
    have hd : Q ∣ k*A := ⟨u,he.symm⟩
    have hdk := Nat.Coprime.dvd_of_dvd_mul_right hc.symm hd
    have hle := Nat.le_of_dvd hk hdk
    omega
  omega

-- After sufficiently many bridged copies, the global maximum occurs at
-- level Q if the local slope is A/Q and is attained at that level.
-- Here u is any integer value bounded by kA/Q for an individual base.
theorem stabilized_upper (Q A k u r : Int)
    (hQ : 0<Q) (hk : 0<k) (hr : Q≤r)
    (h : Q*u≤k*A) (hs : k<Q → Q*u<k*A) :
    Q*(r*u+1)≤k*(r*A+1) := by
  have hr0 : 0≤r := by omega
  have hleft : Q*(r*u+1)=r*(Q*u)+Q := by
    rw [Int.mul_add,Int.mul_one];congr 1;ac_rfl
  have hright : k*(r*A+1)=r*(k*A)+k := by
    rw [Int.mul_add,Int.mul_one];congr 1;ac_rfl
  rw [hleft,hright]
  by_cases hsmall : k<Q
  · have hgap : Q*u+1≤k*A := by have := hs hsmall;omega
    have hm := Int.mul_le_mul_of_nonneg_left hgap hr0
    rw [Int.mul_add,Int.mul_one] at hm
    omega
  · have hm := Int.mul_le_mul_of_nonneg_left h hr0
    omega

#print axioms chain_sum
#print axioms cycle_sum_scaled
#print axioms numerator_coprime
#print axioms explicit_denominator
#print axioms degree_certificate
#print axioms internal_excess_bound
#print axioms pin_coordinate
#print axioms free_coordinate_interval
#print axioms strict_gap_below
#print axioms stabilized_upper
end MixedCycle8
