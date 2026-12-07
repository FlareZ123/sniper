import Std

def mulG (x y : Int × Int) : Int × Int :=
  (x.1*y.1-x.2*y.2, x.1*y.2+x.2*y.1)

def gp : Nat → Int × Int
  | 0 => (1,0)
  | n+1 => mulG (-3,4) (gp n)

def normG (x : Int × Int) : Int := x.1*x.1+x.2*x.2

theorem mulG_assoc (x y z : Int × Int) : mulG (mulG x y) z = mulG x (mulG y z) := by
  apply Prod.ext <;> simp [mulG] <;> grind

theorem mulG_comm (x y : Int × Int) : mulG x y = mulG y x := by
  apply Prod.ext <;> simp [mulG] <;> grind

theorem normG_mul (x y : Int × Int) : normG (mulG x y) = normG x * normG y := by
  simp [normG, mulG]
  grind

theorem gp_add (m n : Nat) : gp (m+n) = mulG (gp m) (gp n) := by
  induction m with
  | zero => simp [gp, mulG]
  | succ m ih =>
    rw [Nat.succ_add, gp, ih, gp, mulG_assoc]

theorem gp_norm (n : Nat) : normG (gp n) = 25^n := by
  induction n with
  | zero => decide
  | succ n ih => rw [gp, normG_mul, ih, Int.pow_succ]; simp [normG]; grind

def A (n : Nat) := (gp n).1
def B (n : Nat) := (gp n).2

theorem gp_res (n : Nat) : (A (n+1) % 5 = 2 ∧ B (n+1) % 5 = 4) ∨ (A (n+1) % 5 = 3 ∧ B (n+1) % 5 = 1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    have hA : A (n+1+1) = -3*A (n+1)-4*B (n+1) := rfl
    have hB : B (n+1+1) = -3*B (n+1)+4*A (n+1) := by simp [A,B,gp,mulG]
    rcases ih with h | h
    · right; constructor
      · rw [hA, Int.sub_emod, Int.mul_emod (-3), Int.mul_emod 4, h.1, h.2]; decide
      · rw [hB, Int.add_emod, Int.mul_emod (-3), Int.mul_emod 4, h.1, h.2]; decide
    · left; constructor
      · rw [hA, Int.sub_emod, Int.mul_emod (-3), Int.mul_emod 4, h.1, h.2]; decide
      · rw [hB, Int.add_emod, Int.mul_emod (-3), Int.mul_emod 4, h.1, h.2]; decide

theorem A_unit (n : Nat) : Int.gcd 5 (A n) = 1 := by
  cases n with
  | zero => decide
  | succ n =>
    have h := gp_res n
    have h₁ : ¬ (5 : Int) ∣ A (n+1) := by
      intro hd
      have hm := Int.emod_eq_zero_of_dvd hd
      omega
    have hd := Int.gcd_dvd_left 5 (A (n+1))
    have hd' := Int.gcd_dvd_right 5 (A (n+1))
    have hs : (Int.gcd 5 (A (n+1)) : Int) = 1 ∨ (Int.gcd 5 (A (n+1)) : Int) = 5 := by
      have hg := Int.gcd_dvd_natAbs_left 5 (A (n+1))
      have hg' : Int.gcd 5 (A (n+1)) ∣ 5 := by simpa using hg
      have hbound := Nat.le_of_dvd (by decide : 0 < 5) hg'
      have hcases : Int.gcd 5 (A (n+1)) = 0 ∨ Int.gcd 5 (A (n+1)) = 1 ∨ Int.gcd 5 (A (n+1)) = 2 ∨ Int.gcd 5 (A (n+1)) = 3 ∨ Int.gcd 5 (A (n+1)) = 4 ∨ Int.gcd 5 (A (n+1)) = 5 := by omega
      rcases hcases with hh|hh|hh|hh|hh|hh <;> rw [hh] at hg' <;> simp_all
    rcases hs with h | h
    · omega
    · rw [h] at hd'; exact False.elim (h₁ hd')

theorem B_nonzero {n : Nat} (hn : 0 < n) : B n ≠ 0 := by
  cases n with
  | zero => omega
  | succ n => have h := gp_res n; omega

theorem recurrence (k t : Nat) : A (k+t+t) = 2*A t*A (k+t) - 25^t*A k := by
  have h := gp_norm t
  change (gp t).1*(gp t).1+(gp t).2*(gp t).2 = _ at h
  simp [A, gp_add, mulG]
  grind

theorem step_nonzero {t : Nat} (ht : 0 < t) : 1 - 2*A t + (25 : Int)^t ≠ 0 := by
  have h := gp_norm t
  change A t * A t + B t * B t = _ at h
  have hb := B_nonzero ht
  have hb2 : 0 < B t * B t := by
    rcases Int.lt_or_gt_of_ne hb with h | h
    · exact Int.mul_pos_of_neg_of_neg h h
    · exact Int.mul_pos h h
  have ha2 : 0 ≤ (A t - 1) * (A t - 1) := by
    rcases Int.le_total 0 (A t - 1) with h | h
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos h h
  grind

def evalP : List Int → Int → Int
  | [], _ => 0
  | a::as, x => a + x * evalP as x

def countNum (k : Nat) : Int :=
  let q : Int := 5^k
  (q-1)^4*(q*q-20*q+81+2*A k)

theorem pow5_dvd (n k : Nat) (h : n ≤ k) : (5 : Int)^n ∣ (5 : Int)^k := by
  obtain ⟨i,hi⟩ := Nat.exists_eq_add_of_le h
  rw [hi, Int.pow_add]
  exact Int.dvd_mul_of_dvd_left (Int.dvd_refl _)

theorem polynomial_mod (cs : List Int) (x m : Int) (h : m ∣ x) : m ∣ evalP cs x - evalP cs 0 := by
  cases cs with
  | nil => simp [evalP]
  | cons a cs =>
    have he : evalP (a::cs) x - evalP (a::cs) 0 = x * evalP cs x := by simp [evalP]; omega
    rw [he]
    exact Int.dvd_mul_of_dvd_left h

theorem count_mod (k m : Nat) (h : m ≤ k) : (5 : Int)^m ∣ countNum k - (81+2*A k) := by
  let q : Int := 5^k
  let c : Int := 81+2*A k
  have hd := pow5_dvd m k h
  have he : countNum k - c = q*((q*q*q-4*q*q+6*q-4)*(q*q-20*q+c)+q-20) := by
    change (q-1)^4*(q*q-20*q+81+2*A k)-c = _
    dsimp [c]
    grind
  change (5 : Int)^m ∣ countNum k - c
  rw [he]
  exact Int.dvd_mul_of_dvd_left hd

theorem residue_of_poly (cs : List Int) (d : Int) (m k : Nat) (hm : m ≤ k)
    (h : evalP cs (5^k) = d*countNum k) :
    (5 : Int)^m ∣ 2*d*A k - (evalP cs 0 - 81*d) := by
  have hp := polynomial_mod cs (5^k) (5^m) (pow5_dvd m k hm)
  rw [h] at hp
  have hc := Int.dvd_mul_of_dvd_right (c := countNum k - (81+2*A k)) (b := d) (count_mod k m hm)
  have he : 2*d*A k - (evalP cs 0 - 81*d) = (d*countNum k-evalP cs 0)-d*(countNum k-(81+2*A k)) := by grind
  rw [he]
  exact Int.dvd_sub hp hc

theorem count_no_eventual_poly (t k0 J : Nat) (ht : 0 < t)
    (cs : List Int) (d : Int) (hd : d ≠ 0) :
    ¬ (∀ j : Nat, J ≤ j → evalP cs (5^(k0+j*t)) = d*countNum (k0+j*t)) := by
  intro h
  let c : Int := 1-2*A t+25^t
  let D : Int := 2*d*c
  have hD : D ≠ 0 := Int.mul_ne_zero (Int.mul_ne_zero (by decide : (2:Int) ≠ 0) hd) (step_nonzero ht)
  let N := D.natAbs+1
  let j := J+N
  let k := k0+j*t
  have hj : J ≤ j := by omega
  have hk : N ≤ k := by
    have ht1 : 1 ≤ t := by omega
    have hh := Nat.mul_le_mul_left j ht1
    simp at hh
    omega
  have h0 := h j hj
  have h1 := h (j+1) (by omega)
  have h2 := h (j+2) (by omega)
  have he1 : k0+(j+1)*t = k+t := by simp [k, Nat.add_mul]; omega
  have he2 : k0+(j+2)*t = k+t+t := by simp [k, Nat.add_mul]; omega
  rw [he1] at h1
  rw [he2] at h2
  have r0 := residue_of_poly cs d N k hk h0
  have r1 := residue_of_poly cs d N (k+t) (by omega) h1
  have r2 := residue_of_poly cs d N (k+t+t) (by omega) h2
  have r10 : (5 : Int)^N ∣ 2*d*A (k+t)-2*d*A k := by
    have hr := Int.dvd_sub r1 r0
    have hh : (2*d*A (k+t)-(evalP cs 0-81*d))-(2*d*A k-(evalP cs 0-81*d)) = 2*d*A (k+t)-2*d*A k := by grind
    rw [hh] at hr
    exact hr
  have r20 : (5 : Int)^N ∣ 2*d*A (k+t+t)-2*d*A k := by
    have hr := Int.dvd_sub r2 r0
    have hh : (2*d*A (k+t+t)-(evalP cs 0-81*d))-(2*d*A k-(evalP cs 0-81*d)) = 2*d*A (k+t+t)-2*d*A k := by grind
    rw [hh] at hr
    exact hr
  have hm := Int.dvd_mul_of_dvd_right (b := 2*A t) r10
  have r := Int.dvd_sub hm r20
  have he : 2*A t*(2*d*A (k+t)-2*d*A k)-(2*d*A (k+t+t)-2*d*A k) = D*A k := by
    rw [recurrence]
    dsimp [D,c]
    grind
  rw [he] at r
  have hcop := Int.gcd_pow_left_of_gcd_eq_one (k:=N) (A_unit k)
  have rD := (Int.dvd_mul_gcd_iff_dvd_mul (k:=(5:Int)^N) (n:=D) (m:=A k)).mpr r
  rw [hcop] at rD
  simp at rD
  have rN := Int.natAbs_dvd_natAbs.mpr rD
  have hDN : 0 < D.natAbs := by have := Int.natAbs_ne_zero.mpr hD; omega
  have hle := Nat.le_of_dvd hDN rN
  rw [Int.natAbs_pow] at hle
  have hlt : N < (5 : Nat)^N := Nat.lt_pow_self (by decide)
  change (5:Nat)^N ≤ D.natAbs at hle
  omega

#print axioms count_no_eventual_poly
#print axioms gp_norm
#print axioms A_unit
#print axioms recurrence
#print axioms step_nonzero

-- Primitive two-squares representation and bridge to the Paley formula.
def hp : Nat → Int × Int
  | 0 => (1,0)
  | n+1 => mulG (1,2) (hp n)

theorem hp_norm (n : Nat) : normG (hp n) = 5^n := by
  induction n with
  | zero => decide
  | succ n ih => rw [hp, normG_mul, ih, Int.pow_succ]; simp [normG]; grind

theorem hp_square (n : Nat) : gp n = mulG (hp n) (hp n) := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [gp, hp, ih]
    have he : mulG (1,2) (1,2) = (-3,4) := by decide
    rw [← he]
    apply Prod.ext <;> simp [mulG] <;> grind

theorem hp_parity (n : Nat) : (hp n).1 % 2 = 1 ∧ (hp n).2 % 2 = 0 := by
  induction n with
  | zero => decide
  | succ n ih =>
    have ha : (hp (n+1)).1 = (hp n).1-2*(hp n).2 := by simp [hp, mulG]
    have hb : (hp (n+1)).2 = 2*(hp n).1+(hp n).2 := by simp [hp, mulG]; omega
    constructor <;> omega

theorem hp_primitive (n : Nat) : ¬ (5 : Int) ∣ (hp n).1 := by
  intro h
  have hn := hp_norm n
  have hg := hp_square n
  have ha : A n = (hp n).1*(hp n).1-(hp n).2*(hp n).2 := by unfold A; rw [hg]; rfl
  have hnorm : (hp n).1*(hp n).1+(hp n).2*(hp n).2 = 5^n := hn
  have hn0 : n ≠ 0 := by intro hh; subst n; simp [hp] at h
  have h5 : (5 : Int) ∣ 5^n := by
    have := pow5_dvd 1 n (by omega)
    simpa using this
  have hsum : (5 : Int) ∣ (hp n).1*(hp n).1+(hp n).2*(hp n).2 := by rwa [hnorm]
  have hsq : (5 : Int) ∣ (hp n).1*(hp n).1 := Int.dvd_mul_of_dvd_left h
  have htwo := Int.dvd_mul_of_dvd_right (b := 2) hsq
  have he : A n = 2*((hp n).1*(hp n).1)-((hp n).1*(hp n).1+(hp n).2*(hp n).2) := by grind
  have hd : (5 : Int) ∣ A n := by rw [he]; exact Int.dvd_sub htwo hsum
  have hbad := Int.dvd_gcd (c:=5) (Int.dvd_refl 5) hd
  rw [A_unit n] at hbad
  exact (by decide : ¬ (5:Nat) ∣ 1) hbad

theorem paley_bridge (n : Nat) :
    (5^n-1 : Int)^4*((5^n-9)^2-4*(hp n).2^2) = countNum n := by
  have h := hp_norm n
  have hg := hp_square n
  have ha : A n = (hp n).1*(hp n).1-(hp n).2*(hp n).2 := by unfold A; rw [hg]; rfl
  change (hp n).1*(hp n).1+(hp n).2*(hp n).2 = 5^n at h
  unfold countNum
  grind

#print axioms hp_norm
#print axioms hp_square
#print axioms hp_parity
#print axioms hp_primitive
#print axioms paley_bridge
