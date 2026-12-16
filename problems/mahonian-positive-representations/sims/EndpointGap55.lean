import Std

namespace EndpointGap55

-- The q-binomial endpoint-gap factor and the scalar slot-transfer identity.
-- The combinatorial identification of histories is in the accompanying manuscript.
def geom (q : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => geom q n + q^n

def sumN (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => sumN f n + f n

theorem geom_sum (q n : Nat) : sumN (fun j => q^j) n = geom q n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumN, geom, ih]

theorem geom_left (q n : Nat) : geom q (n+1) = 1 + q*geom q n := by
  induction n with
  | zero => simp [geom]
  | succ n ih =>
    change geom q (n+1) + q^(n+1) = 1 + q*(geom q n+q^n)
    rw [ih, Nat.pow_succ]
    grind

theorem sumN_mul (a : Nat) (f : Nat → Nat) (n : Nat) :
    sumN (fun i => a*f i) n = a*sumN f n := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp [sumN, ih, Nat.mul_add]

-- Index the triangular simplex by s=u+v and 0<=v<=s. Its exponent is s+v.
def triangle (q m : Nat) : Nat :=
  sumN (fun s => sumN (fun v => q^(s+v)) (s+1)) (m+1)

theorem shell (q s : Nat) : sumN (fun v => q^(s+v)) (s+1) =
    q^s * geom q (s+1) := by
  simp only [Nat.pow_add, sumN_mul, geom_sum]

theorem triangle_zero (q : Nat) : triangle q 0 = 1 := by
  simp [triangle, sumN]

theorem triangle_succ (q m : Nat) : triangle q (m+1) =
    triangle q m + q^(m+1)*geom q (m+2) := by
  unfold triangle
  rw [sumN, shell]

theorem triangle_product (q m : Nat) :
    (1+q)*triangle q m = geom q (m+1)*geom q (m+2) := by
  induction m with
  | zero => simp [triangle_zero, geom, Nat.add_comm]
  | succ m ih =>
    rw [triangle_succ, Nat.mul_add, ih]
    have h : geom q (m+3) = geom q (m+1) + q^(m+1) + q^(m+2) := by
      rw [geom, geom]
    rw [h, Nat.pow_succ q (m+1)]
    grind

-- Scalar factor joining the ordinary transfer and the first-left attachment.
theorem slot_mix (q k z : Nat) :
    geom q k*(1+q^(k+1)*z) + q^k*(1+z) =
      geom q (k+1)*(1+q^k*z) := by
  have h := geom_left q k
  have h2 : geom q (k+1) = geom q k+q^k := rfl
  rw [Nat.pow_succ]
  grind

#print axioms geom_sum
#print axioms geom_left
#print axioms shell
#print axioms triangle_product
#print axioms slot_mix

-- Clearing a common power of q turns the weighted diagonal-balance
-- recurrence into an identity of finite integer sums. V A D vanishes for A<D.
def sumZ (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => sumZ f n + f n

theorem sumZ_add (f g : Nat → Int) (n : Nat) :
    sumZ (fun i => f i+g i) n = sumZ f n+sumZ g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumZ, ih]; grind

theorem sumZ_mul (a : Int) (f : Nat → Int) (n : Nat) :
    sumZ (fun i => a*f i) n = a*sumZ f n := by
  induction n with
  | zero => simp [sumZ]
  | succ n ih => simp [sumZ, ih, Int.mul_add]

theorem sumZ_congr (f g : Nat → Int) (n : Nat)
    (h : ∀ i, i<n → f i=g i) : sumZ f n=sumZ g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumZ]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem sumZ_zero (f : Nat → Int) (n : Nat) (h : ∀ i, i<n → f i=0) :
    sumZ f n=0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumZ, ih (fun i hi => h i (by omega)), h n (by omega)]

theorem sumZ_tail (f : Nat → Int) (n m : Nat) (hn : n≤m)
    (h : ∀ i, n≤i → i<m → f i=0) : sumZ f m=sumZ f n := by
  induction m with
  | zero =>
    have he : n=0 := by omega
    subst n
    rfl
  | succ m ih =>
    by_cases he : n=m+1
    · subst n; rfl
    · have hnm : n≤m := by omega
      simp [sumZ, ih hnm (fun i hni him => h i hni (by omega)), h m hnm (by omega)]

theorem sumZ_swap (f : Nat → Nat → Int) (n m : Nat) :
    sumZ (fun i => sumZ (fun j => f i j) m) n =
    sumZ (fun j => sumZ (fun i => f i j) n) m := by
  induction n with
  | zero => symm; exact sumZ_zero _ _ (by intro i hi; rfl)
  | succ n ih =>
    simp only [sumZ, ih]
    rw [sumZ_add]

def rowU (U : Nat → Nat → Int) (D : Nat) : Int := sumZ (fun A => U A D) (D+1)
def rowV (V : Nat → Nat → Int) (m D : Nat) : Int := sumZ (fun A => V A D) (m+1)
def histH (q : Int) (U V : Nat → Nat → Int) (m i : Nat) : Int :=
    sumZ (fun D => rowU U D + rowV V m D + (q-1)*sumZ (fun A => V A D) i) i

theorem diagonal_step (q : Int) (U V : Nat → Nat → Int) (m i : Nat)
    (support : ∀ A D, A<D → V A D=0)
    (balance : sumZ (fun D => V i D) (i+1)=rowU U i) :
    histH q U V m (i+1) = histH q U V m i + q*rowU U i + rowV V m i := by
  have hz : sumZ (fun A => V A i) i=0 := sumZ_zero _ _ (fun A h => support A i h)
  have he : sumZ (fun D => V i D) i + V i i = rowU U i := balance
  unfold histH
  change sumZ (fun D => rowU U D+rowV V m D+(q-1)*(sumZ (fun A => V A D) i+V i D)) i +
    (rowU U i+rowV V m i+(q-1)*(sumZ (fun A => V A i) i+V i i)) = _
  have hc : sumZ (fun D => rowU U D+rowV V m D+(q-1)*(sumZ (fun A => V A D) i+V i D)) i =
      sumZ (fun D => rowU U D+rowV V m D+(q-1)*sumZ (fun A => V A D) i) i +
      (q-1)*sumZ (fun D => V i D) i := by
    rw [← sumZ_mul, ← sumZ_add]
    apply sumZ_congr
    intro D hD
    grind
  rw [hc, hz]
  grind

theorem diagonal_terminal (q : Int) (U V : Nat → Nat → Int) (m : Nat)
    (support : ∀ A D, A<D → V A D=0)
    (balance : ∀ i, i≤m → sumZ (fun D => V i D) (i+1)=rowU U i) :
    histH q U V m (m+1) = (1+q)*sumZ (rowV V m) (m+1) := by
  have hU : sumZ (rowU U) (m+1) = sumZ (rowV V m) (m+1) := by
    change sumZ (rowU U) (m+1) = sumZ (fun D => sumZ (fun A => V A D) (m+1)) (m+1)
    rw [← sumZ_swap (fun A D => V A D) (m+1) (m+1)]
    apply sumZ_congr
    intro i hi
    rw [← balance i (by omega)]
    symm
    apply sumZ_tail _ _ _ (by omega)
    intro D hD hDm
    exact support i D (by omega)
  unfold histH
  rw [sumZ_add, sumZ_add, sumZ_mul]
  change sumZ (rowU U) (m+1)+sumZ (rowV V m) (m+1)+(q-1)*sumZ (rowV V m) (m+1) = _
  rw [hU]
  grind

#print axioms diagonal_step
#print axioms diagonal_terminal

-- Division-free polynomial versions of the two slot operator identities.
-- These hold for arbitrary integer evaluations, including q=1 and z=0.
def gz (q : Int) : Nat → Int
  | 0 => 0
  | n+1 => gz q n+q^n

def wz (q z : Int) : Nat → Int
  | 0 => 1
  | n+1 => wz q z n*(1+q^n*z)

theorem gz_left (q : Int) (n : Nat) : gz q (n+1)=1+q*gz q n := by
  induction n with
  | zero => simp [gz]
  | succ n ih =>
    change gz q (n+1)+q^(n+1)=1+q*(gz q n+q^n)
    rw [ih, Int.pow_succ]
    grind

theorem gz_tel (q : Int) (n : Nat) : (1-q)*gz q n=1-q^n := by
  induction n with
  | zero => simp [gz]
  | succ n ih =>
    change (1-q)*(gz q n+q^n)=1-q^(n+1)
    rw [Int.pow_succ]
    grind

theorem wz_shift (q z : Int) (n : Nat) :
    wz q z (n+1)=(1+z)*wz q (q*z) n := by
  induction n with
  | zero => simp [wz]
  | succ n ih =>
    change wz q z (n+1)*(1+q^(n+1)*z)=(1+z)*(wz q (q*z) n*(1+q^n*(q*z)))
    rw [ih, Int.pow_succ]
    grind

-- D_q W_{k+1}=[k+1] W_k(qz), after multiplying by (1-q)z.
theorem ordinary_qdiff (q z : Int) (k : Nat) :
    wz q z (k+1)-wz q (q*z) (k+1) =
      (1-q)*z*gz q (k+1)*wz q (q*z) k := by
  rw [wz_shift q z k]
  change (1+z)*wz q (q*z) k-wz q (q*z) k*(1+q^k*(q*z)) = _
  have h := gz_tel q (k+1)
  rw [Int.pow_succ] at h
  grind

-- D_q (z W_k), for k+1 terms in the geometric series.
theorem pending_qdiff (q z : Int) (k : Nat) :
    z*wz q z (k+1)-q*z*wz q (q*z) (k+1) =
      (1-q)*z*wz q (q*z) k*(1+gz q (k+2)*z) := by
  rw [wz_shift q z k]
  change z*((1+z)*wz q (q*z) k)-q*z*(wz q (q*z) k*(1+q^k*(q*z))) = _
  have h := gz_tel q (k+2)
  have hp : q^(k+2)=q^k*q*q := by rw [Int.pow_succ, Int.pow_succ]
  rw [hp] at h
  grind

-- (T_i-L)(z W_{i-1})=q[i] z W_i: its cleared polynomial form.
theorem pending_transfer (q z : Int) (k : Nat) :
    wz q z k*((1+q^(k+1)*z)*(1+gz q (k+1)*z)-(1+z)) =
      q*gz q (k+1)*z*wz q z (k+1) := by
  have h : q^(k+1)+gz q (k+1)-1=q*gz q (k+1) := by
    have h1 := gz_left q (k+1)
    change gz q (k+1)+q^(k+1)=1+q*gz q (k+1) at h1
    grind
  change wz q z k*((1+q^(k+1)*z)*(1+gz q (k+1)*z)-(1+z)) =
      q*gz q (k+1)*z*(wz q z k*(1+q^k*z))
  rw [Int.pow_succ] at h ⊢
  grind

#print axioms ordinary_qdiff
#print axioms pending_qdiff
#print axioms pending_transfer

-- Algebraic identities for the two earlier marked-cut laws, with r=m-i+1.
theorem geom_add (q a b : Nat) : geom q (a+b)=geom q a+q^a*geom q b := by
  induction b with
  | zero => simp [geom]
  | succ b ih =>
    change geom q (a+b)+q^(a+b)=geom q a+q^a*(geom q b+q^b)
    rw [ih, Nat.pow_add]
    grind

theorem first_scalar0 (q i r : Nat) :
    geom q (i+1)*(geom q (i+r)+q^(i+1)) =
      geom q i*(geom q (i+r)+q^i)+q^i*(q*geom q (i+1)+q^i*geom q r) := by
  have h := geom_left q i
  have h2 : geom q (i+1)=geom q i+q^i := rfl
  rw [geom_add q i r, Nat.pow_succ]
  grind

theorem first_scalar1 (q i r : Nat) :
    geom q (i+1)*(geom q (i+2)+q^(i+2)*geom (q^2) r) =
      geom q i*(geom q (i+1)+q^(i+1)*geom (q^2) (r+1)) +
      q^i*(q*geom q (i+1)+geom (q^2) (r+1)) := by
  have h := geom_left q i
  have h2 : geom q (i+2)=geom q (i+1)+q^(i+1) := rfl
  have h3 := geom_left (q^2) r
  have h4 : geom q (i+1)=geom q i+q^i := rfl
  rw [h2, h3, Nat.pow_succ q (i+1), Nat.pow_succ q i]
  grind

-- The endpoint-digit convolution, proved by telescoping in the integers.
def triG (q : Int) : Nat → Int
  | 0 => 0
  | n+1 => triG q n+gz q (n+1)
def arithG (q : Int) : Nat → Int
  | 0 => 0
  | n+1 => arithG q n+(Int.ofNat (n+1))*q^n

theorem triG_tel (q : Int) (n : Nat) :
    (1-q)*triG q n=Int.ofNat n-q*gz q n := by
  induction n with
  | zero => simp [triG, gz]
  | succ n ih =>
    change (1-q)*(triG q n+gz q (n+1))=Int.ofNat (n+1)-q*gz q (n+1)
    have h := gz_tel q (n+1)
    have h2 : gz q (n+1)=gz q n+q^n := rfl
    rw [Int.pow_succ] at h
    grind

theorem arithG_tel (q : Int) (n : Nat) :
    (1-q)*arithG q n=gz q n-(Int.ofNat n)*q^n := by
  induction n with
  | zero => simp [arithG, gz]
  | succ n ih =>
    change (1-q)*(arithG q n+(Int.ofNat (n+1))*q^n)=gz q n+q^n-(Int.ofNat (n+1))*q^(n+1)
    rw [Int.pow_succ]
    grind

theorem gz_one (n : Nat) : gz 1 n=Int.ofNat n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [gz, ih, Int.one_pow]

theorem tri_arith_one (n : Nat) : triG 1 n+arithG 1 n=Int.ofNat n*Int.ofNat (n+1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [triG, arithG, gz_one, Int.one_pow, Int.mul_one]
    grind

theorem endpoint_convolution (q : Int) (n : Nat) :
    q^n*triG q n+arithG q n=gz q n*gz q (n+1) := by
  by_cases hq : q=1
  · subst q; simp only [Int.one_pow, Int.one_mul, gz_one]; exact tri_arith_one n
  · have h1 := triG_tel q n
    have h2 := arithG_tel q n
    have h3 := gz_tel q (n+1)
    rw [Int.pow_succ] at h3
    have h4 : (1-q)*(q^n*triG q n+arithG q n)=(1-q)*(gz q n*gz q (n+1)) := by
      calc
        _ = q^n*((1-q)*triG q n)+(1-q)*arithG q n := by grind
        _ = _ := by rw [h1,h2]; grind
    have h5 : 1-q≠0 := by omega
    exact Int.eq_of_mul_eq_mul_left h5 h4

#print axioms endpoint_convolution
#print axioms geom_add
#print axioms first_scalar0
#print axioms first_scalar1
end EndpointGap55
