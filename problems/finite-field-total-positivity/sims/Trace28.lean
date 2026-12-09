import Std

namespace Trace28

-- A generic, exact integer-polynomial obstruction. No real/complex limit,
-- no numerical extrapolation, no unproved hypotheses hidden in the theorem.
def evalP : List Int → Int → Int
  | [], _ => 0
  | a::as, x => a + x * evalP as x

theorem pow_dvd (p : Int) (n k : Nat) (h : n ≤ k) : p^n ∣ p^k := by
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

-- The coefficient of the trace at x=0 is nonzero. Any rational polynomial
-- equality can be put in this form by clearing denominators.
theorem no_eventual_poly (p : Nat) (hp : 1 < p) (A U V : Nat → Int)
    (hunit : ∀ k, Int.gcd (p : Int) (A k) = 1)
    (hrec : ∀ k t, A (k+t+t) = U t * A (k+t) - V t * A k)
    (hstep : ∀ t, 0 < t → 1 - U t + V t ≠ 0)
    (t k0 J : Nat) (ht : 0 < t) (cs0 cs1 cs : List Int) (d : Int)
    (hd : d ≠ 0) (hc1 : evalP cs1 0 ≠ 0) :
    ¬ (∀ j : Nat, J ≤ j →
       let k := k0+j*t
       let q : Int := (p : Int)^k
       evalP cs q = d*(evalP cs0 q+evalP cs1 q*A k)) := by
  intro h
  let b := d*evalP cs1 0
  let c := evalP cs 0-d*evalP cs0 0
  let D := b*(1-U t+V t)
  have hb : b ≠ 0 := Int.mul_ne_zero hd hc1
  have hD : D ≠ 0 := Int.mul_ne_zero hb (hstep t ht)
  let N := D.natAbs+1
  let j := J+N
  let k := k0+j*t
  have hj : J ≤ j := by omega
  have hk : N ≤ k := by
    have ht1 : 1 ≤ t := by omega
    have hh := Nat.mul_le_mul_left j ht1
    simp at hh
    omega
  have resid (i : Nat) (hi : N ≤ i)
      (he : evalP cs ((p : Int)^i) = d*(evalP cs0 ((p : Int)^i)+evalP cs1 ((p : Int)^i)*A i)) :
      (p : Int)^N ∣ b*A i-c := by
    let q : Int := (p : Int)^i
    let m : Int := (p : Int)^N
    have hq : m ∣ q := pow_dvd (p : Int) N i hi
    have r := polynomial_mod cs q m hq
    have r0 := polynomial_mod cs0 q m hq
    have r1 := polynomial_mod cs1 q m hq
    have r0d := Int.dvd_mul_of_dvd_right (b := d) r0
    have r1a := Int.dvd_mul_of_dvd_left (c := A i) r1
    have r1d := Int.dvd_mul_of_dvd_right (b := d) r1a
    have heq : b*A i-c = (evalP cs q-evalP cs 0)-d*(evalP cs0 q-evalP cs0 0)-d*((evalP cs1 q-evalP cs1 0)*A i) := by
      change evalP cs q = d*(evalP cs0 q+evalP cs1 q*A i) at he
      dsimp [b,c]
      grind
    rw [heq]
    exact Int.dvd_sub (Int.dvd_sub r r0d) r1d
  have h0 := h j hj
  have h1 := h (j+1) (by omega)
  have h2 := h (j+2) (by omega)
  have he1 : k0+(j+1)*t = k+t := by simp [k, Nat.add_mul]; omega
  have he2 : k0+(j+2)*t = k+t+t := by simp [k, Nat.add_mul]; omega
  dsimp only at h0 h1 h2
  rw [he1] at h1
  rw [he2] at h2
  have r0 := resid k hk h0
  have r1 := resid (k+t) (by omega) h1
  have r2 := resid (k+t+t) (by omega) h2
  have r10 : (p : Int)^N ∣ b*A (k+t)-b*A k := by
    have rr := Int.dvd_sub r1 r0
    have hh : (b*A (k+t)-c)-(b*A k-c) = b*A (k+t)-b*A k := by omega
    rwa [hh] at rr
  have r20 : (p : Int)^N ∣ b*A (k+t+t)-b*A k := by
    have rr := Int.dvd_sub r2 r0
    have hh : (b*A (k+t+t)-c)-(b*A k-c) = b*A (k+t+t)-b*A k := by omega
    rwa [hh] at rr
  have hm := Int.dvd_mul_of_dvd_right (b := U t) r10
  have r := Int.dvd_sub hm r20
  have he : U t*(b*A (k+t)-b*A k)-(b*A (k+t+t)-b*A k) = D*A k := by
    rw [hrec]
    dsimp [D]
    grind
  rw [he] at r
  have hcop := Int.gcd_pow_left_of_gcd_eq_one (k:=N) (hunit k)
  have rD := (Int.dvd_mul_gcd_iff_dvd_mul (k:=(p:Int)^N) (n:=D) (m:=A k)).mpr r
  rw [hcop] at rD
  simp at rD
  have rN := Int.natAbs_dvd_natAbs.mpr rD
  have hDN : 0 < D.natAbs := by have := Int.natAbs_ne_zero.mpr hD; omega
  have hle := Nat.le_of_dvd hDN rN
  rw [Int.natAbs_pow] at hle
  have hlt : N < p^N := Nat.lt_pow_self hp
  change p^N ≤ D.natAbs at hle
  omega

-- The two-dimensional imaginary quadratic multiplication is parameterized by
-- the positive integer D, and is elementary integer arithmetic throughout.
def mulQ (D : Int) (x y : Int × Int) : Int × Int :=
  (x.1*y.1-D*x.2*y.2, x.1*y.2+x.2*y.1)

def normQ (D : Int) (x : Int × Int) : Int := x.1*x.1+D*x.2*x.2

def powQ (D : Int) (a : Int × Int) : Nat → Int × Int
  | 0 => (1,0)
  | n+1 => mulQ D a (powQ D a n)

theorem mulQ_assoc (D : Int) (x y z : Int × Int) : mulQ D (mulQ D x y) z = mulQ D x (mulQ D y z) := by
  apply Prod.ext <;> simp [mulQ] <;> grind

theorem normQ_mul (D : Int) (x y : Int × Int) : normQ D (mulQ D x y) = normQ D x * normQ D y := by
  simp [normQ,mulQ]
  grind

theorem powQ_add (D : Int) (a : Int × Int) (m n : Nat) : powQ D a (m+n) = mulQ D (powQ D a m) (powQ D a n) := by
  induction m with
  | zero => simp [powQ,mulQ]
  | succ m ih => rw [Nat.succ_add,powQ,ih,powQ,mulQ_assoc]

theorem powQ_norm (D : Int) (a : Int × Int) (n : Nat) : normQ D (powQ D a n) = normQ D a ^ n := by
  induction n with
  | zero => simp [powQ,normQ]
  | succ n ih => rw [powQ,normQ_mul,ih,Int.pow_succ]; grind

theorem trace_recurrence (D : Int) (a : Int × Int) (k t : Nat) :
    (powQ D a (k+t+t)).1 = 2*(powQ D a t).1*(powQ D a (k+t)).1 - (normQ D a)^t*(powQ D a k).1 := by
  have h := powQ_norm D a t
  change (powQ D a t).1*(powQ D a t).1+D*(powQ D a t).2*(powQ D a t).2 = _ at h
  simp [powQ_add,mulQ]
  grind

theorem trace_step (D : Int) (a : Int × Int) (t : Nat) (hD : 0 < D)
    (hb : (powQ D a t).2 ≠ 0) :
    1-2*(powQ D a t).1+(normQ D a)^t ≠ 0 := by
  have h := powQ_norm D a t
  let A := (powQ D a t).1
  let B := (powQ D a t).2
  change A*A+D*B*B = _ at h
  have hb2 : 0 < B*B := by
    rcases Int.lt_or_gt_of_ne hb with h | h
    · exact Int.mul_pos_of_neg_of_neg h h
    · exact Int.mul_pos h h
  have hdb : 0 < D*(B*B) := Int.mul_pos hD hb2
  have ha2 : 0 ≤ (A-1)*(A-1) := by
    rcases Int.le_total 0 (A-1) with h | h
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos h h
  change 1-2*A+(normQ D a)^t ≠ 0
  grind

-- PSD5 at p=5: eigenvalues -1 +/- 2 sqrt(-31), product 125.
def psdPair (k : Nat) := powQ 31 (-1,2) k
def psdA (k : Nat) := (psdPair k).1
def psdB (k : Nat) := (psdPair k).2

theorem psd_res (n : Nat) :
    (psdA (n+1) % 5 = 4 ∧ psdB (n+1) % 5 = 2) ∨
    (psdA (n+1) % 5 = 2 ∧ psdB (n+1) % 5 = 1) ∨
    (psdA (n+1) % 5 = 1 ∧ psdB (n+1) % 5 = 3) ∨
    (psdA (n+1) % 5 = 3 ∧ psdB (n+1) % 5 = 4) := by
  induction n with
  | zero => decide
  | succ n ih =>
    have hA : psdA (n+1+1) = (-1)*psdA (n+1)-62*psdB (n+1) := by simp [psdA,psdB,psdPair,powQ,mulQ]
    have hB : psdB (n+1+1) = (-1)*psdB (n+1)+2*psdA (n+1) := by simp [psdA,psdB,psdPair,powQ,mulQ]
    rcases ih with h | h | h | h
    · right; left; constructor
      · rw [hA, Int.sub_emod, Int.mul_emod (-1), Int.mul_emod 62, h.1, h.2]; decide
      · rw [hB, Int.add_emod, Int.mul_emod (-1), Int.mul_emod 2, h.1, h.2]; decide
    · right; right; left; constructor
      · rw [hA, Int.sub_emod, Int.mul_emod (-1), Int.mul_emod 62, h.1, h.2]; decide
      · rw [hB, Int.add_emod, Int.mul_emod (-1), Int.mul_emod 2, h.1, h.2]; decide
    · right; right; right; constructor
      · rw [hA, Int.sub_emod, Int.mul_emod (-1), Int.mul_emod 62, h.1, h.2]; decide
      · rw [hB, Int.add_emod, Int.mul_emod (-1), Int.mul_emod 2, h.1, h.2]; decide
    · left; constructor
      · rw [hA, Int.sub_emod, Int.mul_emod (-1), Int.mul_emod 62, h.1, h.2]; decide
      · rw [hB, Int.add_emod, Int.mul_emod (-1), Int.mul_emod 2, h.1, h.2]; decide

theorem psd_unit (n : Nat) : Int.gcd 5 (psdA n) = 1 := by
  cases n with
  | zero => decide
  | succ n =>
    have h := psd_res n
    have h₁ : ¬ (5 : Int) ∣ psdA (n+1) := by
      intro hd
      have hm := Int.emod_eq_zero_of_dvd hd
      omega
    have hd' := Int.gcd_dvd_right 5 (psdA (n+1))
    have hg := Int.gcd_dvd_natAbs_left 5 (psdA (n+1))
    have hg' : Int.gcd 5 (psdA (n+1)) ∣ 5 := by simpa using hg
    have hbound := Nat.le_of_dvd (by decide : 0 < 5) hg'
    have hcases : Int.gcd 5 (psdA (n+1)) = 0 ∨ Int.gcd 5 (psdA (n+1)) = 1 ∨ Int.gcd 5 (psdA (n+1)) = 2 ∨ Int.gcd 5 (psdA (n+1)) = 3 ∨ Int.gcd 5 (psdA (n+1)) = 4 ∨ Int.gcd 5 (psdA (n+1)) = 5 := by omega
    rcases hcases with hh|hh|hh|hh|hh|hh <;> rw [hh] at hg' <;> simp_all

theorem psd_B_nonzero (t : Nat) (ht : 0 < t) : psdB t ≠ 0 := by
  cases t with
  | zero => omega
  | succ n => have h := psd_res n; omega

theorem psd_norm : normQ 31 (-1,2) = 125 := by decide

theorem psd_rec (k t : Nat) : psdA (k+t+t) = 2*psdA t*psdA (k+t) - 125^t*psdA k := by
  simpa [psdA,psdPair,psd_norm] using trace_recurrence 31 (-1,2) k t

theorem psd_step (t : Nat) (ht : 0 < t) : 1-2*psdA t+(125:Int)^t ≠ 0 := by
  simpa [psdA,psdPair,psd_norm] using trace_step 31 (-1,2) t (by decide) (psd_B_nonzero t ht)

def u (n : Nat) : Int := 2*psdA n

theorem u0 : u 0 = 2 := by decide

theorem u1 : u 1 = -2 := by decide

theorem u_rec (k : Nat) : u (k+2) = -2*u (k+1)-125*u k := by
  have h := psd_rec k 1
  have hA : psdA 1 = -1 := by decide
  unfold u
  rw [hA] at h
  simp at h
  grind

-- A48 exact PSD count multiplied by 128. Use the same polynomial form as the
-- mathematical count, clearing the denominators 2,4,8,16,128.
def psdNum (k : Nat) : Int :=
  let q : Int := 5^k
  let n0 := 2*q^3-(q-1)^3
  let n1 := 2*q^2+(q-1)*(q^2-1+2*q)
  let n2 := 8*q^2+(q-3)*(2*(2*q-1)+(q-1)^2)
  let n3 := q^3+16*q^2-24*q+25-u k
  64*n0+96*(q-1)*n1+24*(q-1)^2*n2+(q-1)^3*n3

-- Expanded polynomial coefficients computed symbolically, then checked by
-- kernel. Trace coefficient is -2(q-1)^3, constant +2.
def baseCoeffs : List Int := [15,-21,29,-80,147,37,1]
def traceCoeffs : List Int := [2,-6,6,-2]

theorem psd_bridge (k : Nat) : psdNum k =
    evalP baseCoeffs (5^k)+evalP traceCoeffs (5^k)*psdA k := by
  unfold psdNum baseCoeffs traceCoeffs u
  simp [evalP]
  grind

theorem psd_no_eventual_poly (t k0 J : Nat) (ht : 0 < t)
    (cs : List Int) (d : Int) (hd : d ≠ 0) :
    ¬ (∀ j : Nat, J ≤ j →
       evalP cs (5^(k0+j*t)) = d*psdNum (k0+j*t)) := by
  intro h
  apply no_eventual_poly 5 (by decide) psdA (fun t => 2*psdA t)
    (fun t => 125^t) psd_unit psd_rec psd_step t k0 J ht
    baseCoeffs traceCoeffs cs d hd (by decide)
  intro j hj
  change evalP cs ((5 : Int)^(k0+j*t)) = d*(evalP baseCoeffs ((5 : Int)^(k0+j*t))+evalP traceCoeffs ((5 : Int)^(k0+j*t))*psdA (k0+j*t))
  simpa only [psd_bridge] using h j hj

#print axioms psd_bridge
#print axioms psd_no_eventual_poly
#print axioms no_eventual_poly
#print axioms powQ_norm
#print axioms trace_recurrence
#print axioms trace_step
#print axioms psd_unit
#print axioms psd_step
#print axioms u_rec

end Trace28
