import Std

namespace TP8

def gp (a b : Int) : Nat → Int × Int
  | 0 => (1, 0)
  | n+1 => let z := gp a b n; (a*z.1-b*z.2,b*z.1+a*z.2)

def Q (k : Nat) : Int := 5^k
def X (k : Nat) : Int := (gp (-3) 4 k).1
def Y (k : Nat) : Int := (gp (-3) 4 k).2
def U (k : Nat) : Int := (gp 1 2 k).1
def V (k : Nat) : Int := (gp 1 2 k).2


theorem U_succ (k : Nat) : U (k+1) = U k - 2*V k := by simp [U,V,gp]
theorem V_succ (k : Nat) : V (k+1) = 2*U k + V k := by simp [U,V,gp]
theorem X_succ (k : Nat) : X (k+1) = -3*X k - 4*Y k := by simp [X,Y,gp]
theorem Y_succ (k : Nat) : Y (k+1) = 4*X k - 3*Y k := by simp [X,Y,gp]; grind

theorem gp_norm (a b : Int) (n : Nat) :
    (gp a b n).1^2 + (gp a b n).2^2 = (a^2+b^2)^n := by
  induction n with
  | zero => simp [gp]
  | succ n ih =>
    simp only [gp, Int.pow_succ (n := n)]
    grind

theorem gp_add (a b : Int) (m n : Nat) :
    gp a b (m+n) = ((gp a b m).1*(gp a b n).1-(gp a b m).2*(gp a b n).2,
      (gp a b m).1*(gp a b n).2+(gp a b m).2*(gp a b n).1) := by
  induction n with
  | zero => simp [gp]
  | succ n ih =>
    rw [Nat.add_succ, gp, ih]
    simp only [gp]
    apply Prod.ext <;> grind

theorem pi_parity (k : Nat) : U k % 2 = 1 ∧ V k % 2 = 0 := by
  induction k with
  | zero => decide
  | succ k ih =>
    simp only [U, V, gp] at *
    omega

theorem pi_nondiv (k : Nat) :
    U (k+1) % 5 ≠ 0 ∧ (V (k+1) - 2*U (k+1)) % 5 = 0 := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [U_succ (k+1), V_succ (k+1)]
    omega

theorem alpha_nondiv (k : Nat) :
    X (k+1) % 5 ≠ 0 ∧ Y (k+1) % 5 ≠ 0 ∧ (Y (k+1) - 2*X (k+1)) % 5 = 0 := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [X_succ (k+1), Y_succ (k+1)]
    omega

theorem alpha_norm (k : Nat) : X k^2 + Y k^2 = Q k^2 := by
  have h := gp_norm (-3) 4 k
  simp only [X, Y, Q]
  change (gp (-3) 4 k).1^2 + (gp (-3) 4 k).2^2 = (5^k : Int)^2
  rw [h, ← Int.pow_mul, Nat.mul_comm, Int.pow_mul]
  have hbase : (-3 : Int)^2+4^2 = 5^2 := by decide
  rw [hbase]

theorem pi_norm (k : Nat) : U k^2 + V k^2 = Q k := by
  simpa [U,V,Q] using gp_norm 1 2 k

theorem square_bridge (k : Nat) : X k = U k^2 - V k^2 ∧ Y k = 2*U k*V k := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [X_succ, Y_succ, U_succ, V_succ]
    rw [ih.1, ih.2]
    grind


theorem X_add (k t : Nat) : X (k+t) = X k*X t - Y k*Y t := by
  exact congrArg Prod.fst (gp_add (-3) 4 k t)

theorem Y_add (k t : Nat) : Y (k+t) = X k*Y t + Y k*X t := by
  exact congrArg Prod.snd (gp_add (-3) 4 k t)

theorem gcd5_of_mod_ne (y : Int) (h : y % 5 ≠ 0) : Int.gcd 5 y = 1 := by
  have hy : y = y % 5 + 5*(y/5) := by omega
  calc
    Int.gcd 5 y = Int.gcd 5 (y % 5 + 5*(y/5)) := congrArg (Int.gcd 5) hy
    _ = Int.gcd 5 (y % 5) := Int.gcd_add_mul_left_right 5 (y%5) (y/5)
    _ = 1 := by
      have hs : y%5 = 1 ∨ y%5 = 2 ∨ y%5 = 3 ∨ y%5 = 4 := by omega
      rcases hs with h1|h1|h1|h1 <;> rw [h1] <;> decide

theorem gcd_q_y (k : Nat) (hk : k > 0) : Int.gcd (Q k) (Y k) = 1 := by
  obtain ⟨i,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : k ≠ 0)
  exact Int.gcd_pow_left_of_gcd_eq_one (gcd5_of_mod_ne _ (alpha_nondiv i).2.1)

theorem q_pos (k : Nat) : 0 < Q k := Int.pow_pos (by decide)

theorem q_add (k t : Nat) : Q (k+t) = Q k * Q t := by
  simp [Q, Int.pow_add]

theorem q_dvd_add (k t : Nat) : Q k ∣ Q (k+t) := ⟨Q t, q_add k t⟩

-- If the real projection of a Gaussian product vanishes modulo q,
-- coprimality of the imaginary coordinate forces the fixed factor's norm to vanish.
theorem dot_norm_dvd (q x y a b : Int) (hnorm : x^2+y^2 = q^2)
    (hgcd : Int.gcd q y = 1) (hd : q ∣ a*x-b*y) : q ∣ a^2+b^2 := by
  have h1 : q ∣ (a*x-b*y)*(a*x+b*y) := Int.dvd_mul_of_dvd_left hd
  have h2 : q ∣ a^2*(x^2+y^2) := by
    rw [hnorm]
    exact ⟨a^2*q, by grind⟩
  have he : a^2*(x^2+y^2) - (a*x-b*y)*(a*x+b*y) = (a^2+b^2)*y^2 := by grind
  have h3 := Int.dvd_sub h2 h1
  rw [he] at h3
  have hg : Int.gcd q (y^2) = 1 := Int.gcd_pow_right_of_gcd_eq_one hgcd
  have h4 := Int.dvd_mul_gcd_iff_dvd_mul.mpr h3
  rw [hg] at h4
  simpa using h4

-- This numerator is exactly 512 times the count, under the imported clique theorem.
def numerator (k : Nat) : Int := (Q k-1)^4*((Q k-9)^2-4*V k^2)

theorem numerator_decomp (k : Nat) :
    numerator k = (Q k-1)^4*(Q k^2-20*Q k+81+2*X k) := by
  unfold numerator
  have h := pi_norm k
  have h2 := (square_bridge k).1
  grind

theorem numerator_mod (k : Nat) : Q k ∣ numerator k - (81 + 2*X k) := by
  rw [numerator_decomp]
  refine ⟨(Q k^3-4*Q k^2+6*Q k-4)*(Q k^2-20*Q k+81+2*X k)+(Q k-20), ?_⟩
  grind

theorem numerator_diff (D : Int) (k t : Nat)
    (hd : Q k ∣ D*(numerator (k+t) - numerator k)) :
    Q k ∣ (2*D*(X t-1))*X k-(2*D*Y t)*Y k := by
  have ha := numerator_mod k
  have hb := Int.dvd_trans (q_dvd_add k t) (numerator_mod (k+t))
  have hc : Q k ∣ D*((numerator (k+t)-(81+2*X (k+t)))-(numerator k-(81+2*X k))) :=
    Int.dvd_mul_of_dvd_right (Int.dvd_sub hb ha)
  have he : D*(numerator (k+t) - numerator k) - D*((numerator (k+t)-(81+2*X (k+t)))-(numerator k-(81+2*X k)))
      = 2*D*(X (k+t)-X k) := by grind
  have hg := Int.dvd_sub hd hc
  rw [he, X_add] at hg
  have hr : 2*D*(X k*X t-Y k*Y t-X k) = (2*D*(X t-1))*X k-(2*D*Y t)*Y k := by grind
  rw [hr] at hg
  exact hg

def bound (D : Int) (t : Nat) : Int := (2*D*(X t-1))^2 + (2*D*Y t)^2

theorem bound_pos (D : Int) (hD : D ≠ 0) (t : Nat) (ht : t > 0) : 0 < bound D t := by
  have hY : Y t ≠ 0 := by
    obtain ⟨i,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : t ≠ 0)
    have h := (alpha_nondiv i).2.1
    intro hy
    rw [hy] at h
    exact h (by decide)
  have h2 : 2*D*Y t ≠ 0 := Int.mul_ne_zero (Int.mul_ne_zero (by decide) hD) hY
  have hsq := Int.sq_nonneg (2*D*(X t-1))
  have hsq2 : 0 < (2*D*Y t)^2 := by
    rw [Int.pow_succ, Int.pow_one]
    have hsign : 2*D*Y t > 0 ∨ 2*D*Y t < 0 := by omega
    rcases hsign with hp|hn
    · exact Int.mul_pos hp hp
    · exact Int.mul_pos_of_neg_of_neg hn hn
  unfold bound
  omega

theorem obstruction (D : Int) (hD : D ≠ 0) (k t : Nat) (hk : k > 0) (ht : t > 0)
    (hd : Q k ∣ D*(numerator (k+t) - numerator k)) : Q k ≤ bound D t := by
  have hn := dot_norm_dvd (Q k) (X k) (Y k) (2*D*(X t-1)) (2*D*Y t)
    (alpha_norm k) (gcd_q_y k hk) (numerator_diff D k t hd)
  exact Int.le_of_dvd (bound_pos D hD t ht) hn

-- Integer coefficient Horner evaluation and the exact fixed-denominator obstruction.
def evalI : List Int → Int → Int
  | [], _ => 0
  | c::cs, x => c+x*evalI cs x

theorem eval_dvd (cs : List Int) (q r : Int) (h : q ∣ r) : q ∣ evalI cs r - evalI cs q := by
  cases cs with
  | nil => simp [evalI]
  | cons c cs =>
    simp only [evalI]
    have he : c+r*evalI cs r-(c+q*evalI cs q) = r*evalI cs r-q*evalI cs q := by omega
    rw [he]
    exact Int.dvd_sub (Int.dvd_mul_of_dvd_left h) (Int.dvd_mul_right _ _)

theorem q_gt_index (k : Nat) : (k : Int) < Q k := by
  induction k with
  | zero => decide
  | succ k ih =>
    have hp := q_pos k
    rw [show Q (k+1) = Q k*5 by simp [Q, Int.pow_succ]]
    omega

theorem no_eventual_integer_scaled (D : Int) (hD : D ≠ 0) (cs : List Int)
    (k0 t J : Nat) (ht : t > 0) :
    ¬ ∀ j : Nat, J ≤ j → D*numerator (k0+j*t) = evalI cs (Q (k0+j*t)) := by
  intro h
  let j := J + (bound D t).natAbs + 1
  let k := k0 + j*t
  have hj : J ≤ j := by dsimp [j]; omega
  have hj1 : J ≤ j+1 := by omega
  have hmul : j ≤ j*t := Nat.le_mul_of_pos_right j ht
  have hjk : j ≤ k := by dsimp [k]; omega
  have hjpos : j > 0 := by dsimp [j]; omega
  have hk : k > 0 := by omega
  have hbig : bound D t < (k : Int) := by
    have hb := bound_pos D hD t ht
    have hnat : ((bound D t).natAbs : Int) = bound D t := by omega
    have hjbig : (bound D t).natAbs < j := by dsimp [j]; omega
    omega
  have he1 : k0+(j+1)*t = k+t := by simp [k, Nat.add_mul, Nat.add_assoc]
  have h0 := h j hj
  have h1 := h (j+1) hj1
  change D*numerator k = evalI cs (Q k) at h0
  rw [he1] at h1
  have hd := eval_dvd cs (Q k) (Q (k+t)) (q_dvd_add k t)
  rw [← h1, ← h0] at hd
  have hde : D*numerator (k+t)-D*numerator k = D*(numerator (k+t)-numerator k) := by grind
  rw [hde] at hd
  have hb := obstruction D hD k t hk ht hd
  have hq := q_gt_index k
  omega


def evalR : List Rat → Rat → Rat
  | [], _ => 0
  | c::cs, x => c+x*evalR cs x

theorem evalI_scale (cs : List Int) (d x : Int) :
    evalI (cs.map (fun c => d*c)) x = d*evalI cs x := by
  induction cs with
  | nil => simp [evalI]
  | cons c cs ih =>
    simp only [List.map_cons, evalI]
    rw [ih]
    grind

theorem rat_den_mul (c : Rat) : ((c.den : Int) : Rat)*c = (c.num : Rat) := by
  have hd : ((c.den : Int) : Rat) ≠ 0 := by simp [c.den_nz]
  have he : c = (c.num : Rat) / ((c.den : Int) : Rat) := by
    simpa only [Rat.divInt_eq_div] using (Rat.num_divInt_den c).symm
  calc
    ((c.den : Int) : Rat)*c = c*((c.den : Int) : Rat) := Rat.mul_comm _ _
    _ = (c.num : Rat) / ((c.den : Int) : Rat) * ((c.den : Int) : Rat) := congrArg (fun z => z*((c.den : Int) : Rat)) he
    _ = (c.num : Rat) := Rat.div_mul_cancel hd

theorem clear_denominators (cs : List Rat) :
    ∃ D : Int, D ≠ 0 ∧ ∃ zs : List Int, ∀ x : Int,
      (D : Rat)*evalR cs (x : Rat) = (evalI zs x : Rat) := by
  induction cs with
  | nil => exact ⟨1, by decide, [], by simp [evalR, evalI]⟩
  | cons c cs ih =>
    obtain ⟨D,hD,zs,hzs⟩ := ih
    let d : Int := c.den
    have hd : d ≠ 0 := by simp [d, c.den_nz]
    refine ⟨D*d, Int.mul_ne_zero hD hd, D*c.num :: zs.map (fun z => d*z), ?_⟩
    intro x
    simp only [evalR, evalI, evalI_scale, Rat.intCast_mul, Rat.intCast_add]
    have hc : (d : Rat)*c = (c.num : Rat) := rat_den_mul c
    have hz := hzs x
    grind

-- The literal original rational-polynomial assertion is excluded for all degrees,
-- even eventual agreement on just one arithmetic progression.
theorem no_eventual_rational (cs : List Rat) (k0 t J : Nat) (ht : t > 0) :
    ¬ ∀ j : Nat, J ≤ j → (numerator (k0+j*t) : Rat) / 512 = evalR cs (Q (k0+j*t) : Rat) := by
  obtain ⟨D,hD,zs,hzs⟩ := clear_denominators cs
  intro h
  apply no_eventual_integer_scaled D hD (zs.map (fun z => 512*z)) k0 t J ht
  intro j hj
  have he := h j hj
  have hz := hzs (Q (k0+j*t))
  rw [← he] at hz
  have hdiv : ((numerator (k0+j*t) : Int) : Rat) / 512 * 512 = (numerator (k0+j*t) : Rat) :=
    Rat.div_mul_cancel (by decide)
  have hmul := congrArg (fun z : Rat => z*512) hz
  rw [Rat.mul_assoc, hdiv] at hmul
  rw [evalI_scale]
  apply Rat.intCast_inj.mp
  simp only [Rat.intCast_mul]
  rw [hmul, Rat.mul_comm]
  rfl

end TP8

namespace TP8

-- A finite-field enumeration function with the stated exact count cannot satisfy
-- the proposed rational quasipolynomial property, even on a single residue class.
theorem no_eventual_count_of_formula (T : Nat → Nat)
    (hT : ∀ k : Nat, k > 0 → (T k : Rat) = (numerator k : Rat) / 512)
    (cs : List Rat) (k0 t J : Nat) (ht : t > 0) :
    ¬ ∀ j : Nat, J ≤ j → (T (k0+j*t) : Rat) = evalR cs (Q (k0+j*t) : Rat) := by
  intro h
  apply no_eventual_rational cs k0 t (J+1) ht
  intro j hj
  have hk : k0+j*t > 0 := by
    have hmul := Nat.le_mul_of_pos_right j ht
    omega
  rw [← hT _ hk]
  exact h j (by omega)

end TP8

#print axioms TP8.no_eventual_count_of_formula
#print axioms TP8.no_eventual_rational
#print axioms TP8.obstruction
#print axioms TP8.pi_nondiv
#print axioms TP8.pi_norm
#check TP8.no_eventual_count_of_formula
