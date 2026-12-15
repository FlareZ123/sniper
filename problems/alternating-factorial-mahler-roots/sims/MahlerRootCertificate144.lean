import Std

namespace MahlerRoots144

-- A congruence with unit slope 1 at each p-adic scale, on nonnegative integers.
def StepCong (p : Nat) (f : Nat → Int) : Prop :=
  ∀ n t j : Nat, (p : Int)^(j+1) ∣ f (n+t*p^j)-f n-(t : Int)*(p : Int)^j

theorem powDvd {p : Int} {i j : Nat} (h : i ≤ j) : p^i ∣ p^j := by
  exact ⟨p^(j-i), by rw [← Int.pow_add, Nat.add_sub_of_le h]⟩

theorem stepLipschitz (p : Nat) (f : Nat → Int) (h : StepCong p f)
    (n t j : Nat) : (p : Int)^j ∣ f (n+t*p^j)-f n := by
  have H := Int.dvd_trans (powDvd (p := (p : Int)) (show j ≤ j+1 by omega)) (h n t j)
  have H' : (p : Int)^j ∣ (t : Int)*(p : Int)^j := Int.dvd_mul_left _ _
  have H'' := Int.dvd_add H H'
  rwa [Int.sub_add_cancel] at H''

-- If x and y are canonical digits and congruent modulo p, they coincide.
theorem digitUnique (p x y : Nat) (hx : x < p) (hy : y < p)
    (h : (p : Int) ∣ (x : Int)-(y : Int)) : x=y := by
  have H := Int.emod_eq_zero_of_dvd h
  have E := (Int.emod_eq_emod_iff_emod_sub_eq_zero).mpr H
  rw [Int.emod_eq_of_lt (by omega) (by omega : (x : Int) < (p : Int)),
      Int.emod_eq_of_lt (by omega) (by omega : (y : Int) < (p : Int))] at E
  omega

def rootAt (p : Nat) (f : Nat → Int) (a : Int) (L n : Nat) : Prop :=
  n < p^L ∧ (p : Int)^L ∣ f n-a

-- One lifting digit exists and is unique. The proof does not assume any
-- topological surjectivity: it explicitly constructs the digit.
theorem uniqueDigitLift (p : Nat) (f : Nat → Int) (a : Int)
    (hp : 0 < p) (h : StepCong p f) (L n : Nat)
    (hn : rootAt p f a L n) :
    ∃ t : Nat, t < p ∧ (p : Int)^(L+1) ∣ f (n+t*p^L)-a ∧
      ∀ u : Nat, u < p → (p : Int)^(L+1) ∣ f (n+u*p^L)-a → u=t := by
  let P := (p : Int)^L
  have hP : P ≠ 0 := Int.pow_ne_zero (by omega)
  obtain ⟨c,hc⟩ := hn.2
  let z := (-c) % (p : Int)
  have hz0 : 0 ≤ z := Int.emod_nonneg _ (by omega)
  have hzp : z < (p : Int) := Int.emod_lt_of_pos _ (by omega)
  let t := z.toNat
  have ht : t<p := (Int.toNat_lt hz0).mpr hzp
  have htcast : (t : Int)=z := Int.toNat_of_nonneg hz0
  have hcz : (p : Int) ∣ c+(t : Int) := by
    rw [htcast]
    apply Int.dvd_iff_emod_eq_zero.mpr
    rw [Int.add_comm, show z = (-c) % (p : Int) from rfl, Int.emod_add_emod]
    rw [show -c+c=0 by omega, Int.zero_emod]
  have hlin : (p : Int)^(L+1) ∣ f n-a+(t : Int)*P := by
    rw [hc, Int.pow_succ, show P*c+(t : Int)*P=P*(c+(t : Int)) by grind]
    exact (Int.mul_dvd_mul_iff_left hP).mpr hcz
  have hstep := h n t L
  have hsum := Int.dvd_add hstep hlin
  have hroot : (p : Int)^(L+1) ∣ f (n+t*p^L)-a := by
    rw [show f (n+t*p^L)-f n-(t : Int)*(p : Int)^L+(f n-a+(t : Int)*P) = f (n+t*p^L)-a by dsimp [P]; omega] at hsum
    exact hsum
  refine ⟨t,ht,hroot,?_⟩
  intro u hu huRoot
  have huStep := h n u L
  have huLin := Int.dvd_sub huRoot huStep
  have huLin' : (p : Int)^(L+1) ∣ f n-a+(u : Int)*P := by
    rw [show f (n+u*p^L)-a-(f (n+u*p^L)-f n-(u : Int)*(p : Int)^L) = f n-a+(u : Int)*P by dsimp [P]; omega] at huLin
    exact huLin
  have hdiff := Int.dvd_sub huLin' hlin
  have heq : f n-a+(u : Int)*P-(f n-a+(t : Int)*P) = P*((u : Int)-(t : Int)) := by grind
  rw [heq, Int.pow_succ] at hdiff
  exact digitUnique p u t hu ht ((Int.mul_dvd_mul_iff_left hP).mp hdiff)

theorem uniqueRootAt (p : Nat) (f : Nat → Int) (a : Int)
    (hp : 0 < p) (h : StepCong p f) (L : Nat) :
    ∃ n : Nat, rootAt p f a L n ∧ ∀ u : Nat, rootAt p f a L u → u=n := by
  induction L with
  | zero =>
    refine ⟨0, ?_, ?_⟩
    · simp [rootAt]
    · intro u hu
      have H := hu.1
      simp at H
      omega
  | succ L ih =>
    obtain ⟨n, hn, huniq⟩ := ih
    obtain ⟨t, ht, htroot, htuniq⟩ := uniqueDigitLift p f a hp h L n hn
    have Hpos : 0 < p^L := Nat.pow_pos hp
    have Hbound : n+t*p^L < p^(L+1) := by
      rw [Nat.pow_succ]
      have Hn := hn.1
      calc
        n+t*p^L < p^L+t*p^L := Nat.add_lt_add_right Hn _
        _ = (t+1)*p^L := by grind
        _ ≤ p*p^L := Nat.mul_le_mul_right _ (by omega)
        _ = p^L*p := Nat.mul_comm _ _
    refine ⟨n+t*p^L,⟨Hbound,htroot⟩,?_⟩
    intro u hu
    let b := u % p^L
    let d := u / p^L
    have huEq : u=b+d*p^L := by
      simp only [b,d]
      rw [Nat.mul_comm d]
      exact (Nat.mod_add_div u (p^L)).symm
    have hd : d < p := by
      apply (Nat.div_lt_iff_lt_mul Hpos).mpr
      simpa [Nat.pow_succ, Nat.mul_comm p] using hu.1
    have hb : b < p^L := Nat.mod_lt _ Hpos
    have hdu := stepLipschitz p f h b d L
    rw [← huEq] at hdu
    have hsmall := Int.dvd_trans (powDvd (p := (p : Int)) (show L ≤ L+1 by omega)) hu.2
    have hbr := Int.dvd_sub hsmall hdu
    have hbroot : rootAt p f a L b := by
      refine ⟨hb,?_⟩
      rw [show f u-a-(f u-f b)=f b-a by omega] at hbr
      exact hbr
    have he := huniq b hbroot
    have hdr : (p : Int)^(L+1) ∣ f (n+d*p^L)-a := by
      rw [← he, ← huEq]
      exact hu.2
    have hdt := htuniq d hd hdr
    rw [huEq, he, hdt]

-- Compatibility of roots at successive levels, obtained from the same
-- congruence rather than an extra inverse-limit hypothesis.
theorem rootsCompatible (p : Nat) (f : Nat → Int) (a : Int)
    (hp : 0 < p) (h : StepCong p f) (L n u : Nat)
    (hn : rootAt p f a L n) (hu : rootAt p f a (L+1) u) :
    u % p^L = n := by
  obtain ⟨b,hb,huniq⟩ := uniqueRootAt p f a hp h L
  have hbn := huniq n hn
  let c := u % p^L
  let d := u / p^L
  have he : u=c+d*p^L := by
    simp only [c,d]
    rw [Nat.mul_comm d]
    exact (Nat.mod_add_div u (p^L)).symm
  have H := stepLipschitz p f h c d L
  rw [← he] at H
  have H' := Int.dvd_sub (Int.dvd_trans (powDvd (p := (p : Int)) (show L ≤ L+1 by omega)) hu.2) H
  have hc : rootAt p f a L c := by
    refine ⟨Nat.mod_lt _ (Nat.pow_pos hp),?_⟩
    rw [show f u-a-(f u-f c)=f c-a by omega] at H'
    exact H'
  exact (huniq c hc).trans hbn.symm

#print axioms stepLipschitz
#print axioms uniqueDigitLift
#print axioms uniqueRootAt
#print axioms rootsCompatible

end MahlerRoots144

namespace MahlerBinary144

def Cong (m a b : Int) : Prop := m ∣ a-b

theorem congRefl (m a : Int) : Cong m a a := by
  simp [Cong]

theorem congSymm {m a b : Int} (h : Cong m a b) : Cong m b a := by
  obtain ⟨c,hc⟩ := h
  exact ⟨-c,by grind⟩

theorem congTrans {m a b c : Int} (h : Cong m a b) (h' : Cong m b c) : Cong m a c := by
  obtain ⟨x,hx⟩ := h
  obtain ⟨y,hy⟩ := h'
  exact ⟨x+y,by grind⟩

theorem congAdd {m a b c d : Int} (h : Cong m a b) (h' : Cong m c d) : Cong m (a+c) (b+d) := by
  obtain ⟨x,hx⟩ := h
  obtain ⟨y,hy⟩ := h'
  exact ⟨x+y,by grind⟩

theorem congMul {m a b c d : Int} (h : Cong m a b) (h' : Cong m c d) : Cong m (a*c) (b*d) := by
  obtain ⟨x,hx⟩ := h
  obtain ⟨y,hy⟩ := h'
  exact ⟨x*c+b*y,by grind⟩

theorem congSub {m a b c d : Int} (h : Cong m a b) (h' : Cong m c d) : Cong m (a-c) (b-d) := by
  obtain ⟨x,hx⟩ := h
  obtain ⟨y,hy⟩ := h'
  exact ⟨x-y,by grind⟩

theorem powDvd {p : Int} {i j : Nat} (h : i ≤ j) : p^i ∣ p^j := by
  exact ⟨p^(j-i), by rw [← Int.pow_add, Nat.add_sub_of_le h]⟩

theorem congLower {p a b : Int} {i j : Nat} (hij : i ≤ j) (h : Cong (p^j) a b) : Cong (p^i) a b :=
  Int.dvd_trans (powDvd hij) h

def prodN : Nat → (Nat → Int) → Int
  | 0, _ => 1
  | n+1, f => prodN n f * f n

theorem prodN_cong {m : Int} (n : Nat) (f g : Nat → Int)
    (h : ∀ i, i<n → Cong m (f i) (g i)) : Cong m (prodN n f) (prodN n g) := by
  induction n with
  | zero => exact congRefl _ _
  | succ n ih => exact congMul (ih (fun i hi => h i (by omega))) (h n (by omega))

theorem prodN_eq (n : Nat) (f g : Nat → Int) (h : ∀ i, i<n → f i=g i) : prodN n f=prodN n g := by
  induction n with
  | zero => rfl
  | succ n ih => rw [prodN,prodN,ih (fun i hi => h i (by omega)),h n (by omega)]

theorem prodN_append (a b : Nat) (f : Nat → Int) :
    prodN (a+b) f = prodN a f * prodN b (fun i => f (a+i)) := by
  induction b with
  | zero => simp [prodN]
  | succ b ih => rw [Nat.add_succ, prodN, ih, prodN, Int.mul_assoc]

theorem prodN_blocks (a b : Nat) (f : Nat → Int) :
    prodN (a*b) f = prodN a (fun i => prodN b (fun j => f (i*b+j))) := by
  induction a with
  | zero => simp [prodN]
  | succ a ih => rw [Nat.succ_mul, prodN_append, ih, prodN]

def Q (j k : Nat) : Int := prodN (2^j) (fun i => 2*((k+i : Nat) : Int)+1)

theorem Qsplit (j k : Nat) : Q (j+1) k = Q j k * Q j (k+2^j) := by
  unfold Q
  rw [Nat.pow_succ, Nat.mul_two, prodN_append]
  congr 1
  apply prodN_eq
  intro i hi
  congr 2
  omega

-- Pairing consecutive odd factors makes the half-period shift vanish to
-- one extra binary digit. This avoids any assumption about a cyclic unit group.
theorem Qshift (j k : Nat) (hj : 1 ≤ j) : Cong ((2 : Int)^(j+2)) (Q j (k+2^j)) (Q j k) := by
  cases j with
  | zero => omega
  | succ d =>
    unfold Q
    rw [Nat.pow_succ, prodN_blocks, prodN_blocks]
    apply prodN_cong
    intro i hi
    simp only [prodN, Int.one_mul, Nat.add_zero, Int.natCast_add, Int.natCast_mul, Int.natCast_pow]
    let x := (k : Int)+2*(i : Int)
    have heq :
        (2*((k : Int)+(2 : Int)^d*2+(i : Int)*2)+1)*
          (2*((k : Int)+(2 : Int)^d*2+((i : Int)*2+1))+1) -
          (2*((k : Int)+(i : Int)*2)+1)*(2*((k : Int)+((i : Int)*2+1))+1) =
        ((2 : Int)^(d+1+2))*(2*x+2+(2 : Int)^(d+1)) := by
      dsimp [x]
      simp only [Int.pow_succ]
      grind
    exact ⟨2*x+2+(2 : Int)^(d+1),by simpa [Int.pow_succ] using heq⟩

-- Q_1(k) = (2k+1)(2k+3) = -1 mod 4.
theorem Qone (k : Nat) : Cong 4 (Q 1 k) (-1) := by
  unfold Q Cong
  change (4 : Int) ∣ (1*(2*(k : Int)+1)*(2*((k+1 : Nat):Int)+1))-(-1)
  exact ⟨(k : Int)^2+2*(k : Int)+1,by simp [Int.pow_succ]; grind⟩

theorem squareLift (j : Nat) (a e : Int) (he : e=1 ∨ e= -1)
    (h : Cong ((2 : Int)^(j+1)) a e) : Cong ((2 : Int)^(j+2)) (a*a) 1 := by
  obtain ⟨c,hc⟩ := h
  have ha : a=e+(2 : Int)^(j+1)*c := by omega
  refine ⟨e*c+(2 : Int)^j*c*c,?_⟩
  rw [ha]
  rcases he with he | he <;> rw [he] <;> simp only [Int.pow_succ] <;> grind

theorem Qunit (j k : Nat) (hj : 2 ≤ j) : Cong ((2 : Int)^(j+1)) (Q j k) 1 := by
  induction j with
  | zero => omega
  | succ j ih =>
    have hj' : 1 ≤ j := by omega
    have H := congMul (congRefl ((2 : Int)^(j+2)) (Q j k)) (Qshift j k hj')
    rw [← Qsplit] at H
    apply congTrans H
    by_cases h : j=1
    · subst j
      exact squareLift 1 (Q 1 k) (-1) (Or.inr rfl) (Qone k)
    · exact squareLift j (Q j k) 1 (Or.inl rfl) (ih (by omega))

def odd (k : Nat) : Int := 2*(k : Int)+1

theorem Q_eq (j k : Nat) : Q j k = prodN (2^j) (fun i => odd (k+i)) := rfl

theorem Qratio (j k : Nat) : odd k * Q j (k+1) = odd (k+2^j) * Q j k := by
  have H := prodN_append 1 (2^j) (fun i => odd (k+i))
  rw [Nat.add_comm 1 (2^j), prodN, show prodN 1 (fun i => odd (k+i)) = odd k by simp [prodN]] at H
  rw [Q_eq,Q_eq,Int.mul_comm (odd (k+2^j))]
  rw [H]
  apply congrArg (odd k * ·)
  apply prodN_eq
  intro i hi
  rw [Nat.add_assoc]

def T (k : Nat) : Int := (-1 : Int)^(k/2)*prodN k odd

theorem signEven (n : Nat) : (-1 : Int)^(2*n)=1 := by
  rw [Int.pow_mul]
  change (1 : Int)^n=1
  induction n with
  | zero => rfl
  | succ n ih => rw [Int.pow_succ, ih, Int.mul_one]

theorem Tshift (j k : Nat) (hj : 2 ≤ j) : T (k+2^j) = T k * Q j k := by
  unfold T
  rw [prodN_append, Q_eq]
  have he : (k+2^j)/2 = k/2+2^(j-1) := by
    have H : 2^j=2*2^(j-1) := by
      rw [← Nat.pow_succ', show (j-1).succ=j by omega]
    rw [H,Nat.add_mul_div_left _ _ (by decide : 0<2)]
  rw [he, Int.pow_add]
  have H : (-1 : Int)^(2^(j-1))=1 := by
    have H' : 2^(j-1)=2*2^(j-2) := by
      rw [← Nat.pow_succ', show (j-2).succ=j-1 by omega]
    rw [H',signEven]
  rw [H,Int.mul_one,Int.mul_assoc]

theorem TshiftTwo (k : Nat) : T (k+2)= -T k * Q 1 k := by
  unfold T
  rw [prodN_append, Q_eq]
  have H : (k+2)/2=k/2+1 := by omega
  rw [H,Int.pow_succ]
  change (-1 : Int)^(k/2)*(-1)* (prodN k odd * prodN 2 (fun i => odd (k+i))) =
    -((-1 : Int)^(k/2)*prodN k odd)*prodN 2 (fun i => odd (k+i))
  grind

theorem Tperiod (j k : Nat) (hj : 1 ≤ j) : Cong ((2 : Int)^(j+1)) (T (k+2^j)) (T k) := by
  by_cases h : j=1
  · subst j
    rw [show (2 : Nat)^1=2 by decide,TshiftTwo]
    have H := congMul (congRefl 4 (-T k)) (Qone k)
    simpa using H
  · rw [Tshift j k (by omega)]
    have H := congMul (congRefl ((2 : Int)^(j+1)) (T k)) (Qunit j k (by omega))
    simpa using H

theorem oddCancelPow (a b : Int) (m : Nat) (ha : a%2=1) (h : (2 : Int)^m ∣ a*b) :
    (2 : Int)^m ∣ b := by
  induction m generalizing b with
  | zero => simp
  | succ m ih =>
    have H := Int.dvd_trans (powDvd (p := (2 : Int)) (show 1≤m+1 by omega)) h
    have H' : (a*b)%2=0 := by
      apply Int.emod_eq_zero_of_dvd
      simpa [Int.pow_succ] using H
    rw [Int.mul_emod,ha,Int.one_mul,Int.emod_emod] at H'
    obtain ⟨c,hc⟩ := Int.dvd_of_emod_eq_zero H'
    rw [hc,Int.pow_succ,Int.mul_comm ((2 : Int)^m) 2,
      show a*(2*c)=2*(a*c) by grind] at h
    have Hc := ih c ((Int.mul_dvd_mul_iff_left (by decide : (2 : Int)≠0)).mp h)
    rw [hc,Int.pow_succ,Int.mul_comm ((2 : Int)^m) 2]
    exact (Int.mul_dvd_mul_iff_left (by decide : (2 : Int)≠0)).mpr Hc

theorem oddCancelCong (a x y : Int) (m : Nat) (ha : a%2=1)
    (h : Cong ((2 : Int)^m) (a*x) (a*y)) : Cong ((2 : Int)^m) x y := by
  unfold Cong at h ⊢
  rw [← Int.mul_sub] at h
  exact oddCancelPow a (x-y) m ha h

theorem odd_mod2 (k : Nat) : odd k % 2 = 1 := by
  unfold odd
  omega

def inv (k : Nat) : Int := odd k ^ 3

theorem oddInverse (k : Nat) : Cong 16 (odd k * inv k) 1 := by
  have hdiv : (2 : Int) ∣ (k : Int)*((k : Int)+1) := by
    by_cases h : (k : Int)%2=0
    · exact Int.dvd_mul_of_dvd_left (Int.dvd_of_emod_eq_zero h)
    · have h' : ((k : Int)+1)%2=0 := by omega
      exact Int.dvd_mul_of_dvd_right (Int.dvd_of_emod_eq_zero h')
  obtain ⟨c,hc⟩ := hdiv
  have H : odd k ^ 2 = 1+8*c := by
    unfold odd
    simp only [Int.pow_succ]
    grind
  refine ⟨c+4*c*c,?_⟩
  unfold inv
  have H' : odd k * odd k^3=(odd k^2)*(odd k^2) := by
    simp only [Int.pow_succ]
    grind
  rw [H',H]
  grind

def sumN : Nat → (Nat → Int) → Int
  | 0, _ => 0
  | n+1, f => sumN n f + f n

def H (k : Nat) : Int := sumN k inv

theorem Qapprox (j k : Nat) (hj : 3≤j) :
    Cong ((2 : Int)^(j+5)) (Q j k)
      (1+(2 : Int)^(j+1)*((Q j 0-1)/(2 : Int)^(j+1)+H k)) := by
  let D := (2 : Int)^(j+1)
  let M := (2 : Int)^(j+5)
  let c := (Q j 0-1)/D
  have hM : M=16*D := by
    dsimp [M,D]
    rw [show j+5=j+1+4 by omega,Int.pow_add]
    grind
  have hD : M ∣ D*D := by
    dsimp [M,D]
    rw [← Int.pow_add]
    exact powDvd (by omega)
  induction k with
  | zero =>
    have hc := Int.ediv_mul_cancel (Qunit j 0 (by omega))
    have he : Q j 0=1+D*c := by
      dsimp [D,c]
      unfold Cong at *
      grind
    change Cong M (Q j 0) (1+D*(c+H 0))
    rw [show H 0=0 by rfl,Int.add_zero,← he]
    exact congRefl _ _
  | succ k ih =>
    change Cong M (Q j k) (1+D*(c+H k)) at ih
    change Cong M (Q j (k+1)) (1+D*(c+H (k+1)))
    have hq : odd (k+2^j)=odd k+D := by
      unfold odd D
      rw [Int.natCast_add,Int.natCast_pow,Int.pow_succ]
      grind
    have h1 := congMul (congRefl M (odd k+D)) ih
    rw [← hq,← Qratio] at h1
    have hw : H (k+1)=H k+inv k := rfl
    obtain ⟨e,he⟩ := hD
    obtain ⟨u,hu⟩ := oddInverse k
    have h2 : Cong M ((odd k+D)*(1+D*(c+H k)))
        (odd k*(1+D*(c+H (k+1)))) := by
      rw [hw]
      exact ⟨e*(c+H k)-u,by grind⟩
    rw [← hq] at h2
    exact oddCancelCong _ _ _ (j+5) (odd_mod2 k) (congTrans h1 h2)

theorem TdiffApprox (j k : Nat) (hj : 3≤j) :
    Cong ((2 : Int)^(j+5)) (T (k+2^j)-T k)
      ((2 : Int)^(j+1)*T k*((Q j 0-1)/(2 : Int)^(j+1)+H k)) := by
  rw [Tshift j k (by omega)]
  have h := congMul (congRefl ((2 : Int)^(j+5)) (T k)) (Qapprox j k hj)
  have h' := congSub h (congRefl ((2 : Int)^(j+5)) (T k))
  have he : T k*(1+(2 : Int)^(j+1)*((Q j 0-1)/(2 : Int)^(j+1)+H k))-T k =
      (2 : Int)^(j+1)*T k*((Q j 0-1)/(2 : Int)^(j+1)+H k) := by grind
  rwa [he] at h'

#print axioms Qshift
#print axioms Qunit
#print axioms Tperiod
#print axioms oddCancelPow
#print axioms oddInverse
#print axioms Qapprox
#print axioms TdiffApprox


theorem sumN_eq (n : Nat) (f g : Nat → Int) (h : ∀ i, i<n → f i=g i) : sumN n f=sumN n g := by
  induction n with
  | zero => rfl
  | succ n ih => rw [sumN,sumN,ih (fun i hi => h i (by omega)),h n (by omega)]

theorem sumN_cong {m : Int} (n : Nat) (f g : Nat → Int)
    (h : ∀ i, i<n → Cong m (f i) (g i)) : Cong m (sumN n f) (sumN n g) := by
  induction n with
  | zero => exact congRefl _ _
  | succ n ih => exact congAdd (ih (fun i hi => h i (by omega))) (h n (by omega))

theorem sumN_append (a b : Nat) (f : Nat → Int) :
    sumN (a+b) f = sumN a f + sumN b (fun i => f (a+i)) := by
  induction b with
  | zero => simp [sumN]
  | succ b ih => rw [Nat.add_succ,sumN,ih,sumN,Int.add_assoc]

theorem sumN_blocks (a b : Nat) (f : Nat → Int) :
    sumN (a*b) f = sumN a (fun i => sumN b (fun j => f (i*b+j))) := by
  induction a with
  | zero => simp [sumN]
  | succ a ih => rw [Nat.succ_mul,sumN_append,ih,sumN]

theorem sumN_add (n : Nat) (f g : Nat → Int) :
    sumN n (fun i => f i+g i)=sumN n f+sumN n g := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumN,ih]; omega

theorem sumN_sub (n : Nat) (f g : Nat → Int) :
    sumN n (fun i => f i-g i)=sumN n f-sumN n g := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumN,ih]; omega

theorem sumN_mul (n : Nat) (a : Int) (f : Nat → Int) :
    sumN n (fun i => a*f i)=a*sumN n f := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp only [sumN,ih,Int.mul_add]

theorem sumN_const (n : Nat) (a : Int) : sumN n (fun _ => a)=(n : Int)*a := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp only [sumN,ih,Int.natCast_succ]; grind

def S (n : Nat) : Int := sumN n (fun i => T (i+1))
def B (j n : Nat) : Int := S (n+2^j)-S n

theorem Bwindow (j n : Nat) : B j n = sumN (2^j) (fun i => T (n+i+1)) := by
  unfold B S
  rw [sumN_append]
  omega

theorem Bdiff (j n l : Nat) : B j (n+l)-B j n =
    sumN l (fun i => T (n+i+1+2^j)-T (n+i+1)) := by
  unfold B S
  rw [show n+l+2^j=n+2^j+l by omega,sumN_append (n+2^j) l,sumN_append n l,sumN_sub]
  have he : sumN l (fun i => T (n+2^j+i+1))=sumN l (fun i => T (n+i+1+2^j)) := by
    apply sumN_eq
    intro i hi
    congr 1
    omega
  rw [he]
  omega

theorem invShift (k d : Nat) : Cong ((2 : Int)^(d+1)) (inv (k+2^d)) (inv k) := by
  have h : Cong ((2 : Int)^(d+1)) (odd (k+2^d)) (odd k) := by
    refine ⟨1,?_⟩
    simp only [odd,Int.natCast_add,Int.natCast_pow,Int.pow_succ,Int.mul_one]
    grind
  unfold inv
  simp only [Int.pow_succ,Int.pow_zero,Int.one_mul]
  exact congMul (congMul h h) h

theorem HperiodOfBase (d k : Nat) (hb : Cong ((2 : Int)^(d+1)) (H (2^d)) 0) :
    Cong ((2 : Int)^(d+1)) (H (k+2^d)) (H k) := by
  have h : Cong ((2 : Int)^(d+1)) (sumN k (fun i => inv (2^d+i))) (H k) := by
    apply sumN_cong
    intro i hi
    rw [Nat.add_comm (2^d) i]
    exact invShift i d
  unfold H at hb h ⊢
  rw [Nat.add_comm k (2^d),sumN_append]
  have h' := congAdd hb h
  simpa only [Int.zero_add] using h'

theorem HperiodFour (k : Nat) : Cong 8 (H (k+4)) (H k) := by
  exact HperiodOfBase 2 k (by unfold Cong; decide)

theorem HperiodEight (k : Nat) : Cong 16 (H (k+8)) (H k) := by
  exact HperiodOfBase 3 k (by unfold Cong; decide)

def W (c : Int) (k : Nat) : Int := T k*(c+H k)

theorem WperiodFour (c : Int) (k : Nat) : Cong 8 (W c (k+4)) (W c k) := by
  exact congMul (Tperiod 2 k (by decide)) (congAdd (congRefl 8 c) (HperiodFour k))

theorem WperiodEight (c : Int) (k : Nat) : Cong 16 (W c (k+8)) (W c k) := by
  exact congMul (Tperiod 3 k (by decide)) (congAdd (congRefl 16 c) (HperiodEight k))

theorem windowStep (f : Nat → Int) (l n : Nat) :
    sumN l (fun i => f (n+1+i))+f n=sumN l (fun i => f (n+i))+f (n+l) := by
  have h := sumN_append 1 l (fun i => f (n+i))
  rw [Nat.add_comm 1 l,sumN] at h
  have he : sumN l (fun i => f (n+(1+i))) = sumN l (fun i => f (n+1+i)) := by
    apply sumN_eq
    intro i hi
    congr 1
    omega
  rw [he] at h
  have h1 : sumN 1 (fun i => f (n+i))=f n := by simp [sumN]
  rw [h1] at h
  omega

theorem periodSum (m : Int) (f : Nat → Int) (l : Nat)
    (hper : ∀ n, Cong m (f (n+l)) (f n)) (n : Nat) :
    Cong m (sumN l (fun i => f (n+i))) (sumN l f) := by
  induction n with
  | zero => simpa only [Nat.zero_add] using congRefl m (sumN l f)
  | succ n ih =>
    have he := windowStep f l n
    have H := congAdd ih (hper n)
    rw [← he] at H
    have H' := congSub H (congRefl m (f n))
    simpa only [Int.add_sub_cancel] using H'

theorem WsumExpand (l : Nat) (c : Int) :
    sumN l (W c) = c*sumN l T + sumN l (fun i => T i*H i) := by
  have he : sumN l (W c)=sumN l (fun i => c*T i+T i*H i) := by
    apply sumN_eq
    intro i hi
    unfold W
    grind
  rw [he,sumN_add,sumN_mul]

theorem WsumFour (c : Int) : (2 : Int) ∣ sumN 4 (W c) := by
  rw [WsumExpand]
  exact Int.dvd_add (Int.dvd_mul_of_dvd_right (by decide : (2 : Int) ∣ sumN 4 T))
    (by decide : (2 : Int) ∣ sumN 4 (fun i => T i*H i))

theorem WsumEight (c : Int) : (4 : Int) ∣ sumN 8 (W c) := by
  rw [WsumExpand]
  exact Int.dvd_add (Int.dvd_mul_of_dvd_right (by decide : (4 : Int) ∣ sumN 8 T))
    (by decide : (4 : Int) ∣ sumN 8 (fun i => T i*H i))

-- Whole blocks at any offset have a common residue. This isolates the
-- finite arithmetic from the unbounded block sizes.
theorem periodicBlocks (m : Int) (f : Nat → Int) (l a n : Nat)
    (hper : ∀ k, Cong m (f (k+l)) (f k)) :
    Cong m (sumN (a*l) (fun i => f (n+i))) ((a : Int)*sumN l f) := by
  rw [sumN_blocks,← sumN_const a (sumN l f)]
  apply sumN_cong
  intro i hi
  have he : sumN l (fun j => f (n+(i*l+j)))=sumN l (fun j => f ((n+i*l)+j)) := by
    apply sumN_eq
    intro j hj
    congr 1
    omega
  rw [he]
  exact periodSum m f l hper (n+i*l)

theorem WsumSixteen (c : Int) (n : Nat) : (8 : Int) ∣ sumN 16 (fun i => W c (n+i)) := by
  have h := periodicBlocks 8 (W c) 4 4 n (WperiodFour c)
  obtain ⟨d,hd⟩ := WsumFour c
  have h' : (8 : Int) ∣ (4 : Int)*sumN 4 (W c) := ⟨d,by rw [hd]; grind⟩
  have H' := Int.dvd_add h h'
  change (8 : Int) ∣ sumN 16 (fun i => W c (n+i))-4*sumN 4 (W c)+4*sumN 4 (W c) at H'
  simpa only [Int.sub_add_cancel] using H'

theorem WsumPow (c : Int) (j n : Nat) (hj : 5≤j) :
    (16 : Int) ∣ sumN (2^j) (fun i => W c (n+i)) := by
  have h := periodicBlocks 16 (W c) 8 (2^(j-3)) n (WperiodEight c)
  have he : 2^(j-3)*8=(2 : Nat)^j := by
    change 2^(j-3)*2^3=(2 : Nat)^j
    rw [← Nat.pow_add,show j-3+3=j by omega]
  rw [he] at h
  obtain ⟨d,hd⟩ := WsumEight c
  have h' : (16 : Int) ∣ ((2^(j-3) : Nat) : Int)*sumN 8 (W c) := by
    rw [hd,Int.natCast_pow,show j-3=j-5+2 by omega,Int.pow_add]
    exact ⟨(2 : Int)^(j-5)*d,by simp only [Int.pow_succ,Int.pow_zero,Int.one_mul]; grind⟩
  have H' := Int.dvd_add h h'
  unfold Cong at H'
  simpa only [Int.sub_add_cancel] using H'


theorem BdiffApprox (j n l : Nat) (hj : 3≤j) :
    Cong ((2 : Int)^(j+5)) (B j (n+l)-B j n)
      ((2 : Int)^(j+1)*sumN l (fun i => W ((Q j 0-1)/(2 : Int)^(j+1)) (n+i+1))) := by
  rw [Bdiff,← sumN_mul]
  apply sumN_cong
  intro i hi
  have h := TdiffApprox j (n+i+1) hj
  unfold W
  have he : (2 : Int)^(j+1)*T (n+i+1)*((Q j 0-1)/(2 : Int)^(j+1)+H (n+i+1)) =
      (2 : Int)^(j+1)*(T (n+i+1)*((Q j 0-1)/(2 : Int)^(j+1)+H (n+i+1))) := by grind
  rwa [he] at h

theorem BshiftSixteen (j n : Nat) (hj : 5≤j) : Cong ((2 : Int)^(j+4)) (B j (n+16)) (B j n) := by
  let c := (Q j 0-1)/(2 : Int)^(j+1)
  have h := congLower (show j+4≤j+5 by omega) (BdiffApprox j n 16 (by omega))
  have he : sumN 16 (fun i => W c (n+i+1))=sumN 16 (fun i => W c (n+1+i)) := by
    apply sumN_eq
    intro i hi
    congr 1
    omega
  obtain ⟨d,hd⟩ := WsumSixteen c (n+1)
  have h' : (2 : Int)^(j+4) ∣ (2 : Int)^(j+1)*sumN 16 (fun i => W c (n+i+1)) := by
    rw [he,hd,show j+4=j+1+3 by omega,Int.pow_add]
    exact ⟨d,by simp only [Int.pow_succ,Int.pow_zero,Int.one_mul]; grind⟩
  have H := Int.dvd_add h h'
  unfold Cong at H ⊢
  simpa only [c,Int.sub_add_cancel] using H

theorem Bdouble (j : Nat) (hj : 5≤j) : Cong ((2 : Int)^(j+5)) (B j (2^j)) (B j 0) := by
  let c := (Q j 0-1)/(2 : Int)^(j+1)
  have h := BdiffApprox j 0 (2^j) (by omega)
  have he : sumN (2^j) (fun i => W c (0+i+1))=sumN (2^j) (fun i => W c (1+i)) := by
    apply sumN_eq
    intro i hi
    congr 1
    omega
  obtain ⟨d,hd⟩ := WsumPow c j 1 hj
  have h' : (2 : Int)^(j+5) ∣ (2 : Int)^(j+1)*sumN (2^j) (fun i => W c (0+i+1)) := by
    rw [he,hd,show j+5=j+1+4 by omega,Int.pow_add]
    exact ⟨d,by simp only [Int.pow_succ,Int.pow_zero,Int.one_mul]; grind⟩
  have H := Int.dvd_add h h'
  unfold Cong at H ⊢
  simpa only [c,Int.sub_add_cancel,Nat.zero_add] using H

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem Bbase : Cong ((2 : Int)^(5+4)) (B 5 0) ((2 : Int)^(5+3)) := by
  unfold Cong
  decide

theorem Bsplit (j n : Nat) : B (j+1) n=B j n+B j (n+2^j) := by
  unfold B
  rw [Nat.pow_succ,Nat.mul_two,← Nat.add_assoc]
  omega

theorem Bzero (j : Nat) (hj : 5≤j) : Cong ((2 : Int)^(j+4)) (B j 0) ((2 : Int)^(j+3)) := by
  induction j with
  | zero => omega
  | succ j ih =>
    by_cases h : j=4
    · subst j
      exact Bbase
    · have h5 : 5≤j := by omega
      rw [Bsplit,Nat.zero_add]
      have H := congAdd (congRefl ((2 : Int)^(j+5)) (B j 0)) (Bdouble j h5)
      have H' : Cong ((2 : Int)^(j+5)) (B j 0+B j 0) ((2 : Int)^(j+1+3)) := by
        obtain ⟨c,hc⟩ := ih h5
        have he : (2 : Int)^(j+1+3) = 2*(2 : Int)^(j+3) := by
          rw [show j+1+3=j+3+1 by omega,Int.pow_succ,Int.mul_comm]
        exact ⟨c,by rw [he,show j+5=j+4+1 by omega,Int.pow_succ]; grind⟩
      exact congTrans H H'

theorem Bmultiple (j n : Nat) (hj : 5≤j) :
    Cong ((2 : Int)^(j+4)) (B j (16*n)) ((2 : Int)^(j+3)) := by
  induction n with
  | zero => exact Bzero j hj
  | succ n ih =>
    rw [Nat.mul_succ]
    exact congTrans (BshiftSixteen j (16*n) hj) ih

theorem Bperiod (j n : Nat) (hj : 1≤j) : Cong ((2 : Int)^(j+1)) (B j n) (B j 0) := by
  rw [Bwindow,Bwindow]
  have h : ∀ k, Cong ((2 : Int)^(j+1)) (T (k+2^j+1)) (T (k+1)) := by
    intro k
    rw [show k+2^j+1=k+1+2^j by omega]
    exact Tperiod j (k+1) hj
  have H := periodSum ((2 : Int)^(j+1)) (fun k => T (k+1)) (2^j) h n
  simpa only [Nat.zero_add] using H

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem Ssixteen : (256 : Int) ∣ S 16 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem rootResidues : ∀ r : Fin 32, (64 : Int) ∣ S r.val ↔ r.val=0 ∨ r.val=16 := by decide

theorem Speriod32 (n : Nat) : Cong 64 (S (n+32)) (S n) := by
  have h := Bperiod 5 n (by decide)
  have H : Cong 64 (B 5 0) 0 := by
    unfold Cong
    decide
  have H' := congTrans h H
  unfold Cong at H' ⊢
  unfold B at H'
  simpa using H'

theorem Speriod32Times (n t : Nat) : Cong 64 (S (n+32*t)) (S n) := by
  induction t with
  | zero => simpa only [Nat.mul_zero,Nat.add_zero] using congRefl 64 (S n)
  | succ t ih =>
    rw [Nat.mul_succ,← Nat.add_assoc]
    exact congTrans (Speriod32 (n+32*t)) ih

theorem Smod32 (n : Nat) : Cong 64 (S n) (S (n%32)) := by
  have H := Speriod32Times (n%32) (n/32)
  rwa [Nat.mod_add_div] at H

theorem binaryRootResidues (n : Nat) : (64 : Int) ∣ S n ↔ n%32=0 ∨ n%32=16 := by
  let r : Fin 32 := ⟨n%32,Nat.mod_lt _ (by decide)⟩
  have h := Smod32 n
  have hr := rootResidues r
  change (64 : Int) ∣ S (n%32) ↔ n%32=0 ∨ n%32=16 at hr
  constructor
  · intro hn
    apply hr.mp
    have H := Int.dvd_sub hn h
    unfold Cong at h
    rwa [show S n-(S n-S (n%32))=S (n%32) by omega] at H
  · intro hn
    have H := Int.dvd_add h (hr.mpr hn)
    simpa only [Int.sub_add_cancel] using H

#print axioms BshiftSixteen
#print axioms Bdouble
#print axioms Bzero
#print axioms Bmultiple
#print axioms binaryRootResidues


-- Iterate the actual binary block congruence with no finite bound on j or t.
theorem BstepTimes (j n t : Nat) (hj : 5≤j) :
    Cong ((2 : Int)^(j+4)) (S (16*n+t*2^j)-S (16*n)) ((t : Int)*(2 : Int)^(j+3)) := by
  induction t with
  | zero => simp [Cong]
  | succ t ih =>
    have he : 16*n+t*2^j=16*(n+t*2^(j-4)) := by
      have hp : (2 : Nat)^j=16*2^(j-4) := by
        change 2^j=2^4*2^(j-4)
        rw [← Nat.pow_add,show 4+(j-4)=j by omega]
      rw [hp]
      grind
    have hb := Bmultiple j (n+t*2^(j-4)) hj
    rw [← he] at hb
    have h := congAdd ih hb
    unfold B at h
    unfold Cong at h ⊢
    have hs : 16*n+(t+1)*2^j=16*n+t*2^j+2^j := by grind
    rw [hs,Int.natCast_succ]
    have hh : S (16*n+t*2^j)-S (16*n)+(S (16*n+t*2^j+2^j)-S (16*n+t*2^j)) -
      ((t : Int)*2^(j+3)+2^(j+3)) = S (16*n+t*2^j+2^j)-S (16*n)-((t : Int)+1)*2^(j+3) := by grind
    rwa [hh] at h

theorem Sscaled (r n : Nat) (hr : r=0 ∨ r=16) : (256 : Int) ∣ S (r+32*n) := by
  have hbase : (256 : Int) ∣ S r := by
    rcases hr with h | h
    · rw [h]; decide
    · rw [h]; exact Ssixteen
  have h := BstepTimes 5 (r/16) n (by decide)
  have he : 16*(r/16)=r := by rcases hr with h | h <;> rw [h] <;> decide
  rw [he] at h
  change (512 : Int) ∣ S (r+n*32)-S r-(n : Int)*256 at h
  have h' := Int.dvd_trans (by decide : (256 : Int) ∣ 512) h
  have h'' := Int.dvd_add h' (Int.dvd_mul_left (n : Int) 256)
  have h''' := Int.dvd_add h'' hbase
  rw [show S (r+n*32)-S r-(n : Int)*256+(n : Int)*256+S r=S (r+32*n) by rw [Nat.mul_comm n 32]; omega] at h'''
  exact h'''

def scaledS (r n : Nat) : Int := S (r+32*n)/256

theorem scaledSEq (r n : Nat) (hr : r=0 ∨ r=16) :
    S (r+32*n)=256*scaledS r n := by
  have h := Int.ediv_mul_cancel (Sscaled r n hr)
  unfold scaledS
  grind

theorem scaledStep (r : Nat) (hr : r=0 ∨ r=16) (n t j : Nat) :
    (2 : Int)^(j+1) ∣ scaledS r (n+t*2^j)-scaledS r n-(t : Int)*(2 : Int)^j := by
  have hn : 16*(r/16+2*n)=r+32*n := by
    rcases hr with h | h <;> rw [h] <;> omega
  have H := BstepTimes (j+5) (r/16+2*n) t (by omega)
  rw [hn] at H
  have he : r+32*n+t*2^(j+5)=r+32*(n+t*2^j) := by
    rw [Nat.pow_add]
    change r+32*n+t*(2^j*32)=r+32*(n+t*2^j)
    grind
  rw [he,scaledSEq r (n+t*2^j) hr,scaledSEq r n hr] at H
  unfold Cong at H
  have hp1 : (2 : Int)^(j+5+4)=256*(2 : Int)^(j+1) := by
    rw [show j+5+4=8+(j+1) by omega,Int.pow_add]
    rfl
  have hp2 : (2 : Int)^(j+5+3)=256*(2 : Int)^j := by
    rw [show j+5+3=8+j by omega,Int.pow_add]
    rfl
  rw [hp1,hp2] at H
  rw [show 256*scaledS r (n+t*2^j)-256*scaledS r n-(t : Int)*(256*(2 : Int)^j)=
    256*(scaledS r (n+t*2^j)-scaledS r n-(t : Int)*(2 : Int)^j) by grind] at H
  exact (Int.mul_dvd_mul_iff_left (by decide : (256 : Int)≠0)).mp H

#print axioms BstepTimes
#print axioms Sscaled
#print axioms scaledStep

end MahlerBinary144

namespace MahlerRootCertificate144
open MahlerBinary144 MahlerRoots144

theorem binaryBranchUnique (r : Nat) (hr : r=0 ∨ r=16) (L : Nat) :
    ∃ n : Nat, n<2^L ∧ (2 : Int)^(L+8) ∣ S (r+32*n) ∧
       ∀ u : Nat, u<2^L → (2 : Int)^(L+8) ∣ S (r+32*u) → u=n := by
  have h := uniqueRootAt 2 (scaledS r) 0 (by decide) (scaledStep r hr) L
  obtain ⟨n,hn,hu⟩ := h
  have eq (u : Nat) : (2 : Int)^(L+8) ∣ S (r+32*u) ↔ (2 : Int)^L ∣ scaledS r u := by
    rw [show L+8=8+L by omega,Int.pow_add,scaledSEq r u hr]
    change (256 : Int)*(2 : Int)^L ∣ 256*scaledS r u ↔ (2 : Int)^L ∣ scaledS r u
    exact Int.mul_dvd_mul_iff_left (by decide)
  refine ⟨n,hn.1,(eq n).mpr (by simpa using hn.2),?_⟩
  intro u hul huD
  exact hu u ⟨hul,by simpa using (eq u).mp huD⟩

theorem binaryExactlyTwoResidues (L : Nat) :
    ∃ a b : Nat, a<32*2^L ∧ b<32*2^L ∧ a%32=0 ∧ b%32=16 ∧
      ∀ n : Nat, n<32*2^L → ((2 : Int)^(L+8) ∣ S n ↔ n=a ∨ n=b) := by
  obtain ⟨a,ha,haD,haU⟩ := binaryBranchUnique 0 (Or.inl rfl) L
  obtain ⟨b,hb,hbD,hbU⟩ := binaryBranchUnique 16 (Or.inr rfl) L
  have hA : 32*a<32*2^L := Nat.mul_lt_mul_of_pos_left ha (by decide)
  have hB : 16+32*b<32*2^L := by
    have H := Nat.mul_le_mul_left 32 (show b+1≤2^L by omega)
    rw [Nat.mul_succ] at H
    omega
  refine ⟨32*a,16+32*b,hA,hB,by omega,by omega,?_⟩
  intro n hn
  constructor
  · intro h
    have h64 : (64 : Int) ∣ S n := Int.dvd_trans
      (MahlerBinary144.powDvd (p := (2 : Int)) (show 6≤L+8 by omega)) h
    have hr := (binaryRootResidues n).mp h64
    have hu : n/32<2^L := by
      apply (Nat.div_lt_iff_lt_mul (by decide : 0<32)).mpr
      simpa only [Nat.mul_comm] using hn
    have he := Nat.mod_add_div n 32
    rcases hr with hr | hr
    · rw [hr] at he
      have H : (2 : Int)^(L+8) ∣ S (0+32*(n/32)) := by rwa [he]
      have H' := haU (n/32) hu H
      rw [H'] at he
      exact Or.inl (by omega)
    · rw [hr] at he
      have H : (2 : Int)^(L+8) ∣ S (16+32*(n/32)) := by rwa [he]
      have H' := hbU (n/32) hu H
      rw [H'] at he
      exact Or.inr he.symm
  · intro h
    rcases h with h | h
    · rw [h]; simpa only [Nat.zero_add] using haD
    · rw [h]; exact hbD

#print axioms binaryBranchUnique
#print axioms binaryExactlyTwoResidues

end MahlerRootCertificate144

namespace MahlerOdd144
open MahlerBinary144 MahlerRoots144

-- The hypotheses are the primitive-product periodicity and first block
-- residue, proved for odd-prime factorial T in the mathematical review.
-- The following checks the entire unbounded lifting induction from them.
def PS (T : Nat → Int) (n : Nat) : Int := sumN n (fun i => T (i+1))
def PB (p : Nat) (T : Nat → Int) (j n : Nat) : Int := PS T (n+p^j)-PS T n

def UnitPeriod (p : Nat) (T : Nat → Int) : Prop :=
    ∀ j k : Nat, 1≤j → Cong ((p : Int)^(j+1)) (T (k+p^j)) (T k)

theorem PBwindow (p : Nat) (T : Nat → Int) (j n : Nat) :
    PB p T j n=sumN (p^j) (fun i => T (n+i+1)) := by
  unfold PB PS
  rw [sumN_append]
  omega

theorem PBperiod (p : Nat) (T : Nat → Int) (hper : UnitPeriod p T) (j n : Nat) (hj : 1≤j) :
    Cong ((p : Int)^(j+1)) (PB p T j n) (PB p T j 0) := by
  rw [PBwindow,PBwindow]
  have h : ∀ k, Cong ((p : Int)^(j+1)) (T (k+p^j+1)) (T (k+1)) := by
    intro k
    rw [show k+p^j+1=k+1+p^j by omega]
    exact hper j (k+1) hj
  simpa only [Nat.zero_add] using periodSum ((p : Int)^(j+1)) (fun k => T (k+1)) (p^j) h n

theorem PBlead (p : Nat) (T : Nat → Int) (hper : UnitPeriod p T)
    (hbase : Cong (p : Int) (PB p T 1 0) 1) (j : Nat) (hj : 1≤j) :
    Cong ((p : Int)^j) (PB p T j 0) ((p : Int)^(j-1)) := by
  induction j with
  | zero => omega
  | succ j ih =>
    by_cases h : j=0
    · subst j
      simpa [Int.pow_succ] using hbase
    · have hJ : 1≤j := by omega
      have H : Cong ((p : Int)^(j+1)) (PB p T (j+1) 0) ((p : Int)*PB p T j 0) := by
        rw [PBwindow,PBwindow,Nat.pow_succ,Nat.mul_comm (p^j) p]
        have hp : ∀ k, Cong ((p : Int)^(j+1)) (T (k+p^j+1)) (T (k+1)) := by
          intro k
          rw [show k+p^j+1=k+1+p^j by omega]
          exact hper j (k+1) hJ
        simpa only [Nat.zero_add] using periodicBlocks ((p : Int)^(j+1)) (fun k => T (k+1)) (p^j) p 0 hp
      apply congTrans H
      obtain ⟨c,hc⟩ := ih hJ
      have he : (p : Int)^j=(p : Int)*(p : Int)^(j-1) := by
        rw [← Int.pow_succ',show j-1+1=j by omega]
      refine ⟨c,?_⟩
      rw [show j+1-1=j by omega,Int.pow_succ]
      grind

theorem PBstep (p : Nat) (T : Nat → Int) (hper : UnitPeriod p T)
    (hbase : Cong (p : Int) (PB p T 1 0) 1) (r : Nat) :
    StepCong p (fun n => PS T (r+p*n)) := by
  intro n t j
  change (p : Int)^(j+1) ∣ PS T (r+p*(n+t*p^j))-PS T (r+p*n)-(t : Int)*(p : Int)^j
  have he : r+p*(n+t*p^j)=r+p*n+t*p^(j+1) := by rw [Nat.pow_succ]; grind
  rw [he]
  have hwin : PS T (r+p*n+t*p^(j+1))-PS T (r+p*n)=sumN (t*p^(j+1)) (fun i => T (r+p*n+i+1)) := by
    unfold PS
    rw [sumN_append]
    omega
  rw [hwin]
  have hp : ∀ k, Cong ((p : Int)^(j+2)) (T (k+p^(j+1)+1)) (T (k+1)) := by
    intro k
    rw [show k+p^(j+1)+1=k+1+p^(j+1) by omega]
    exact hper (j+1) (k+1) (by omega)
  have H := periodicBlocks ((p : Int)^(j+2)) (fun k => T (k+1)) (p^(j+1)) t (r+p*n) hp
  have H' := congLower (show j+1≤j+2 by omega) H
  have hb := PBlead p T hper hbase (j+1) (by omega)
  rw [PBwindow,show j+1-1=j by omega] at hb
  have hh := congMul (congRefl ((p : Int)^(j+1)) (t : Int)) hb
  exact congTrans H' (by simpa only [Nat.zero_add] using hh)

theorem oddBranchUnique (p : Nat) (T : Nat → Int) (hp : 0<p) (hper : UnitPeriod p T)
    (hbase : Cong (p : Int) (PB p T 1 0) 1) (r L : Nat) :
    ∃ n : Nat, n<p^L ∧ (p : Int)^L ∣ PS T (r+p*n) ∧
       ∀ u : Nat, u<p^L → (p : Int)^L ∣ PS T (r+p*u) → u=n := by
  obtain ⟨n,hn,hu⟩ := uniqueRootAt p (fun n => PS T (r+p*n)) 0 hp (PBstep p T hper hbase r) L
  exact ⟨n,hn.1,by simpa using hn.2,fun u hlt hd => hu u ⟨hlt,by simpa using hd⟩⟩

#print axioms PBlead
#print axioms PBstep
#print axioms oddBranchUnique

end MahlerOdd144
