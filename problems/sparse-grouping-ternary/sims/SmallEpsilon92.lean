import Std

/-! Arbitrary-radix two-valued digit construction. This file checks the
literal product, all offsets and widths, and the rational moment bound.
The real logarithmic extraction is in the companion manuscript. -/
namespace SmallEpsilon92

/-- Half-open interval sum, as in TernaryObstruction. -/
def mass (f : Nat → Nat) (h : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => mass f h k + f (h+k)

@[simp] theorem mass_zero (f : Nat → Nat) (h : Nat) : mass f h 0 = 0 := rfl
@[simp] theorem mass_succ (f : Nat → Nat) (h k : Nat) :
    mass f h (k+1) = mass f h k + f (h+k) := rfl

theorem mass_add (f : Nat → Nat) (h k l : Nat) :
    mass f h (k+l) = mass f h k + mass f (h+k) l := by
  induction l with
  | zero => simp
  | succ l ih =>
    rw [show k+(l+1) = (k+l)+1 by omega, mass_succ, ih, mass_succ]
    rw [Nat.add_assoc, Nat.add_assoc h k l]

theorem mass_mono (f g : Nat → Nat) (h k : Nat)
    (H : ∀ i, h ≤ i → i < h+k → f i ≤ g i) : mass f h k ≤ mass g h k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [mass_succ, mass_succ]
    apply Nat.add_le_add
    · apply ih
      intro i h1 h2
      exact H i h1 (by omega)
    · exact H (h+k) (by omega) (by omega)

theorem mass_congr (f g : Nat → Nat) (h k : Nat)
    (H : ∀ i, h ≤ i → i < h+k → f i = g i) : mass f h k = mass g h k := by
  apply Nat.le_antisymm
  · exact mass_mono f g h k (fun i h1 h2 => Nat.le_of_eq (H i h1 h2))
  · exact mass_mono g f h k (fun i h1 h2 => Nat.le_of_eq (H i h1 h2).symm)

theorem mass_const (c h k : Nat) : mass (fun _ => c) h k = k*c := by
  induction k with
  | zero => simp
  | succ k ih => simp [ih, Nat.add_mul]

theorem mass_mul (c : Nat) (f : Nat → Nat) (h k : Nat) :
    mass (fun i => c*f i) h k = c*mass f h k := by
  induction k with
  | zero => simp
  | succ k ih => simp [ih, Nat.mul_add]

theorem mass_subset (f : Nat → Nat) (x l y k : Nat)
    (H1 : x ≤ y) (H2 : y+k ≤ x+l) : mass f y k ≤ mass f x l := by
  have e : y = x + (y-x) := by omega
  have el : l = (y-x)+k+(x+l-(y+k)) := by omega
  have E : mass f x l = mass f x (y-x) + mass f y k + mass f (y+k) (x+l-(y+k)) := by
    calc
      mass f x l = mass f x ((y-x)+k+(x+l-(y+k))) := congrArg (mass f x) el
      _ = _ := by rw [mass_add, mass_add, ← Nat.add_assoc, ← e]
  omega

theorem mass_grid (f : Nat → Nat) (L u r : Nat) :
    mass f (u*L) (r*L) = mass (fun v => mass f (v*L) L) u r := by
  induction r with
  | zero => simp
  | succ r ih => simp [Nat.add_mul, mass_add, ih]

theorem mass_pos (f : Nat → Nat) (h k : Nat) (hk : 0<k) (H : ∀ i, 0<f i) :
    0<mass f h k := by
  cases k with
  | zero => omega
  | succ k => simp only [mass_succ]; have := H (h+k); omega

/-- Digit 1..t is heavy; digits 0 and B-1 are both light if t+1<B. -/
def digit (B t q i : Nat) : Nat := if 0 < i%B ∧ i%B ≤ t then q else 1

def prod (B t q : Nat) : Nat → Nat → Nat
  | 0, _ => 1
  | d+1, i => digit B t q i * prod B t q d (i/B)

theorem digit_bounds (B t q i : Nat) (hq : 1≤q) :
    1≤digit B t q i ∧ digit B t q i≤q := by
  unfold digit; split <;> omega

theorem digit_zero (B t q : Nat) : digit B t q 0=1 := by simp [digit]

theorem digit_square (B t T i : Nat) : digit B t (T^2) i=(digit B t T i)^2 := by
  unfold digit; split <;> simp

theorem prod_square (B t T d i : Nat) : prod B t (T^2) d i=(prod B t T d i)^2 := by
  induction d generalizing i with
  | zero => simp [prod]
  | succ d ih => simp [prod, digit_square, ih, Nat.mul_pow]

theorem prod_bounds (B t q d i : Nat) (hq : 1≤q) :
    1≤prod B t q d i ∧ prod B t q d i≤q^d := by
  induction d generalizing i with
  | zero => simp [prod]
  | succ d ih =>
    have h := ih (i/B)
    have hd := digit_bounds B t q i hq
    simp only [prod, Nat.pow_succ']
    exact ⟨by simpa using Nat.mul_le_mul hd.1 h.1, Nat.mul_le_mul hd.2 h.2⟩

theorem prod_zero (B t q d : Nat) : prod B t q d 0=1 := by
  induction d with
  | zero => rfl
  | succ d ih => simp [prod,digit_zero,ih]

/-- A whole lower-digit block factors into its low part and its quotient. -/
theorem prod_split (B t q r s i : Nat) :
    prod B t q (r+s) i=prod B t q r i * prod B t q s (i/B^r) := by
  induction r generalizing i with
  | zero => simp [prod]
  | succ r ih =>
    rw [show r+1+s=(r+s)+1 by omega, prod, prod, ih]
    rw [Nat.div_div_eq_div_mul, Nat.pow_succ']
    rw [Nat.mul_assoc]

/-- Adding a leading zero to an index smaller than its radix scale. -/
theorem prod_pad (B t q d s i : Nat) (hi : i<B^d) :
    prod B t q (d+s) i=prod B t q d i := by
  rw [prod_split, Nat.div_eq_of_lt hi, prod_zero, Nat.mul_one]

/-- The lower-digit product is periodic with period B^d. -/
theorem prod_periodic (B t q d i u : Nat) (hB : 0<B) :
    prod B t q d (i+u*B^d)=prod B t q d i := by
  induction d generalizing i u with
  | zero => rfl
  | succ d ih =>
    have he : u*B^(d+1)=B*(u*B^d) := by rw [Nat.pow_succ]; grind
    have hm : (i+u*B^(d+1))%B=i%B := by
      rw [he,Nat.add_mod,Nat.mul_mod_right,Nat.add_zero,Nat.mod_mod]
    have hd : (i+u*B^(d+1))/B=i/B+u*B^d := by
      rw [he,Nat.add_mul_div_left _ _ hB]
    have hw : digit B t q (i+u*B^(d+1))=digit B t q i := by simp [digit,hm]
    simp only [prod,hw,hd,ih]

/-- Adjacent indices differ by a factor at most q: all carried digits
have the same endpoint weight 1. This includes wraparound. -/
theorem adjacent (B t q d i : Nat) (hB : 1<B) (ht : t+1<B) (hq : 1≤q) :
    prod B t q d (i+1)≤q*prod B t q d i ∧
    prod B t q d i≤q*prod B t q d (i+1) := by
  have hBp : 0<B := by omega
  induction d generalizing i with
  | zero => simp [prod,hq]
  | succ d ih =>
    have H : (i/B)*B+i%B=i := by simpa [Nat.mul_comm] using Nat.div_add_mod i B
    have hr := Nat.mod_lt i hBp
    by_cases hc : i%B+1=B
    · have hsum : i+1=(i/B+1)*B := by rw [Nat.add_mul, Nat.one_mul]; omega
      have hdiv : (i+1)/B=i/B+1 := by rw [hsum,Nat.mul_div_cancel _ hBp]
      have hmod : (i+1)%B=0 := by rw [hsum,Nat.mul_mod_left]
      have hd0 : digit B t q i=1 := by unfold digit; split <;> omega
      have hd1 : digit B t q (i+1)=1 := by simp [digit,hmod]
      simpa only [prod, hd0,hd1,Nat.one_mul,hdiv] using ih (i/B)
    · have hnr : i%B+1<B := by omega
      have hdiv : (i+1)/B=i/B := by
        apply Nat.div_eq_of_lt_le
        · omega
        · rw [Nat.add_mul,Nat.one_mul]; omega
      have hi := digit_bounds B t q i hq
      have hj := digit_bounds B t q (i+1) hq
      have h01 : digit B t q (i+1)≤q*digit B t q i := by
        have := Nat.mul_le_mul_left q hi.1; simp only [Nat.mul_one] at this; omega
      have h10 : digit B t q i≤q*digit B t q (i+1) := by
        have := Nat.mul_le_mul_left q hj.1; simp only [Nat.mul_one] at this; omega
      simp only [prod,hdiv]
      constructor
      · simpa only [Nat.mul_assoc] using Nat.mul_le_mul_right (prod B t q d (i/B)) h01
      · simpa only [Nat.mul_assoc] using Nat.mul_le_mul_right (prod B t q d (i/B)) h10

/-- The factor 3 is independent of radix and number of high digits. -/
theorem near_pair (B t q d i j : Nat) (hB : 1<B) (ht : t+1<B) (hq : 1≤q)
    (hij : i≤j) (hnear : j-i<B^2) :
    prod B t q d i≤q^3*prod B t q d j ∧
    prod B t q d j≤q^3*prod B t q d i := by
  have hBp : 0<B := by omega
  cases d with
  | zero =>
    have hp := Nat.one_le_pow 3 q (by omega)
    simp [prod,hp]
  | succ d =>
    cases d with
    | zero =>
      have hi := prod_bounds B t q 1 i hq
      have hj := prod_bounds B t q 1 j hq
      have hpow : q^1≤q^3 := Nat.pow_le_pow_right (by omega) (by decide)
      constructor
      · exact Nat.le_trans hi.2 (Nat.le_trans hpow (by simpa using Nat.mul_le_mul_left (q^3) hj.1))
      · exact Nat.le_trans hj.2 (Nat.le_trans hpow (by simpa using Nat.mul_le_mul_left (q^3) hi.1))
    | succ d =>
      have hL : 0<B^2 := Nat.pow_pos hBp
      have hi := Nat.div_add_mod i (B^2)
      have hm := Nat.mod_lt i hL
      have hj : j<i+B^2 := by omega
      have hquot : j/B^2≤i/B^2+1 := by
        have hu : j<(i/B^2+2)*B^2 := by rw [Nat.add_mul,Nat.mul_comm (i/B^2) (B^2),Nat.mul_comm 2 (B^2)]; omega
        have := (Nat.div_lt_iff_lt_mul hL).2 hu
        omega
      have hle : i/B^2≤j/B^2 := Nat.div_le_div_right hij
      have H : prod B t q d (i/B^2)≤q*prod B t q d (j/B^2) ∧
          prod B t q d (j/B^2)≤q*prod B t q d (i/B^2) := by
        have hc : j/B^2=i/B^2 ∨ j/B^2=i/B^2+1 := by omega
        rcases hc with h | h
        · rw [h]; have h' := Nat.mul_le_mul_right (prod B t q d (i/B^2)) hq
          simp only [Nat.one_mul] at h'; exact ⟨h',h'⟩
        · rw [h]; have h' := adjacent B t q d (i/B^2) hB ht hq
          exact ⟨h'.2,h'.1⟩
      have hlowi := prod_bounds B t q 2 i hq
      have hlowj := prod_bounds B t q 2 j hq
      have hsplit : d+1+1=2+d := by omega
      rw [hsplit,prod_split,prod_split]
      constructor
      · calc
          _ ≤ q^2*(q*prod B t q d (j/B^2)) := Nat.mul_le_mul hlowi.2 H.1
          _ = q^3*prod B t q d (j/B^2) := by rw [← Nat.mul_assoc,← Nat.pow_succ]
          _ ≤ q^3*(prod B t q 2 j*prod B t q d (j/B^2)) := by
            apply Nat.mul_le_mul_left
            simpa using Nat.mul_le_mul_right (prod B t q d (j/B^2)) hlowj.1
      · calc
          _ ≤ q^2*(q*prod B t q d (i/B^2)) := Nat.mul_le_mul hlowj.2 H.2
          _ = q^3*prod B t q d (i/B^2) := by rw [← Nat.mul_assoc,← Nat.pow_succ]
          _ ≤ q^3*(prod B t q 2 i*prod B t q d (i/B^2)) := by
            apply Nat.mul_le_mul_left
            simpa using Nat.mul_le_mul_right (prod B t q d (i/B^2)) hlowi.1

theorem mass_shift (f : Nat → Nat) (u h k : Nat) :
    mass f (u+h) k=mass (fun i => f (u+i)) h k := by
  induction k with
  | zero => rfl
  | succ k ih => simp [ih,Nat.add_assoc]

/-- Factorization of every aligned cell, even at fictitious cells outside the
finite sequence (the periodic extension is used only for upper envelopes). -/
theorem aligned (B t q r s u : Nat) (hB : 0<B) :
    mass (prod B t q (r+s)) (u*B^r) (B^r) =
      prod B t q s u * mass (prod B t q r) 0 (B^r) := by
  have hP : 0<B^r := Nat.pow_pos hB
  calc
    _ = mass (fun j => prod B t q (r+s) (u*B^r+j)) 0 (B^r) := by
      simpa only [Nat.add_zero] using mass_shift (prod B t q (r+s)) (u*B^r) 0 (B^r)
    _ = mass (fun j => prod B t q s u * prod B t q r j) 0 (B^r) := by
      apply mass_congr
      intro j _ hj
      simp only [Nat.zero_add] at hj
      have hd : (u*B^r+j)/B^r=u := by
        rw [Nat.mul_comm u (B^r),Nat.mul_add_div hP,Nat.div_eq_of_lt hj,Nat.add_zero]
      rw [prod_split,hd,Nat.add_comm,prod_periodic _ _ _ _ _ _ hB,Nat.mul_comm]
    _ = _ := mass_mul _ _ _ _

def Z (B t q : Nat) : Nat := B-t+t*q

theorem digit_total (B t q : Nat) (_hB : 0<B) (ht : t+1≤B) :
    mass (digit B t q) 0 B=Z B t q := by
  have he : B=1+t+(B-(1+t)) := by omega
  have h0 : mass (digit B t q) 0 1=1 := by simp [digit,mass_succ]
  have h1 : mass (digit B t q) 1 t=t*q := by
    rw [← mass_const q 1 t]
    apply mass_congr
    intro i hi hj
    have hb : i<B := by omega
    simp [digit,Nat.mod_eq_of_lt hb,show 0<i by omega,show i≤t by omega]
  have h2 : mass (digit B t q) (1+t) (B-(1+t))=B-(1+t) := by
    have h := mass_const 1 (1+t) (B-(1+t))
    rw [Nat.mul_one] at h
    calc
      _ = mass (fun _ => 1) (1+t) (B-(1+t)) := by
        apply mass_congr
        intro i hi hj
        have hb : i<B := by omega
        simp [digit,Nat.mod_eq_of_lt hb,show ¬i≤t by omega]
      _ = _ := h
  have H := calc
    mass (digit B t q) 0 B = mass (digit B t q) 0 (1+t+(B-(1+t))) := congrArg (mass (digit B t q) 0) he
    _ = _ := by rw [mass_add,mass_add,Nat.zero_add,Nat.zero_add,h0,h1,h2]
  unfold Z
  omega

theorem total (B t q d : Nat) (hB : 0<B) (ht : t+1≤B) :
    mass (prod B t q d) 0 (B^d)=(Z B t q)^d := by
  induction d with
  | zero => simp [prod]
  | succ d ih =>
    rw [Nat.pow_succ,Nat.mul_comm (B^d) B]
    have H := mass_grid (prod B t q (d+1)) (B^d) 0 B
    rw [Nat.zero_mul] at H
    rw [H]
    calc
      _ = mass (fun v => (Z B t q)^d * digit B t q v) 0 B := by
        apply mass_congr
        intro i _ _
        rw [aligned B t q d 1 i hB,ih]
        simp [prod,Nat.mul_comm]
      _ = (Z B t q)^d * mass (digit B t q) 0 B := mass_mul _ _ _ _
      _ = _ := by rw [digit_total _ _ _ hB ht,Nat.pow_succ]

/-- Grid cell masses inherit the low-digit comparison. -/
theorem cell_compare (B t q r s u v : Nat) (hB : 1<B) (ht : t+1<B) (hq : 1≤q)
    (hnear : u≤v ∧ v-u<B^2 ∨ v≤u ∧ u-v<B^2) :
    mass (prod B t q (r+s)) (u*B^r) (B^r) ≤
      q^3*mass (prod B t q (r+s)) (v*B^r) (B^r) := by
  have hBp : 0<B := by omega
  rw [aligned _ _ _ _ _ _ hBp,aligned _ _ _ _ _ _ hBp]
  rw [← Nat.mul_assoc]
  apply Nat.mul_le_mul_right
  rcases hnear with h | h
  · exact (near_pair B t q s u v hB ht hq h.1 h.2).1
  · exact (near_pair B t q s v u hB ht hq h.1 h.2).2

/-- The child mass is at least 1/(Bq) of its parent. -/
theorem parent_child (B t q r s v : Nat) (hB : 1<B) (ht : t+1<B) (hq : 1≤q) :
    mass (prod B t q (r+1+s)) ((v/B)*B^(r+1)) (B^(r+1)) ≤
      B*q*mass (prod B t q (r+1+s)) (v*B^r) (B^r) := by
  have hBp : 0<B := by omega
  rw [aligned _ _ _ _ _ _ hBp,total _ _ _ _ hBp (by omega)]
  rw [show r+1+s=r+(1+s) by omega,aligned _ _ _ _ _ _ hBp,total _ _ _ _ hBp (by omega)]
  rw [Nat.pow_succ]
  have hZ : Z B t q≤B*q := by
    unfold Z
    have e : B=B-t+t := by omega
    have H : B-t≤(B-t)*q := by simpa using Nat.mul_le_mul_left (B-t) hq
    calc
      _ ≤ (B-t)*q+t*q := Nat.add_le_add_right H _
      _ = _ := by rw [← Nat.add_mul,← e]
  have hd := (digit_bounds B t q v hq).1
  have h1 : prod B t q s (v/B)*Z B t q ≤ B*q*(digit B t q v*prod B t q s (v/B)) := by
    calc
      _ ≤ prod B t q s (v/B)*(B*q) := Nat.mul_le_mul_left _ hZ
      _ = (B*q)*prod B t q s (v/B) := Nat.mul_comm _ _
      _ ≤ _ := Nat.mul_le_mul_left _ (by simpa using Nat.mul_le_mul_right (prod B t q s (v/B)) hd)
  -- Multiply both sides by the common low-digit mass.
  calc
    _ = (prod B t q s (v/B)*Z B t q)*(Z B t q)^r := by grind
    _ ≤ (B*q*(digit B t q v*prod B t q s (v/B)))*(Z B t q)^r := Nat.mul_le_mul_right _ h1
    _ = _ := by rw [show 1+s=s+1 by omega,prod,Nat.mul_assoc]

/-- Double-count the pairwise comparison of two collections of cells. -/
theorem mass_pair (f g : Nat → Nat) (u U v V C : Nat)
    (H : ∀ i, u≤i → i<u+U → ∀ j, v≤j → j<v+V → f i≤C*g j) :
    V*mass f u U≤U*C*mass g v V := by
  have Hp : ∀ i, u≤i → i<u+U → V*f i≤C*mass g v V := by
    intro i hi hj
    have Hs := mass_mono (fun _ => f i) (fun j => C*g j) v V (H i hi hj)
    rw [mass_const,mass_mul] at Hs
    exact Hs
  have Hs := mass_mono (fun i => V*f i) (fun _ => C*mass g v V) u U Hp
  rw [mass_mul,mass_const,← Nat.mul_assoc] at Hs
  exact Hs

/-- Aligned full interior and enlarged exterior envelopes, borrowed from the
ternary construction's interval arithmetic. -/
theorem grid_envelopes (f : Nat → Nat) (L x k N : Nat) (hL : 0<L) (hN : 1≤N)
    (hk1 : N*L≤k) (hk2 : k<(N+1)*L) :
    mass f ((x/L+1)*L) ((N-1)*L) ≤ mass f x k ∧
    mass f x k ≤ mass f ((x/L)*L) ((N+2)*L) := by
  have hdiv : (x/L)*L+x%L=x := by simpa [Nat.mul_comm] using Nat.div_add_mod x L
  have hmod := Nat.mod_lt x hL
  have hNL : L≤N*L := by simpa using Nat.mul_le_mul_right L hN
  constructor
  · apply mass_subset
    · rw [Nat.add_mul,Nat.one_mul]; omega
    · rw [Nat.add_mul,Nat.one_mul,Nat.mul_sub_right_distrib,Nat.one_mul]; omega
  · apply mass_subset
    · omega
    · rw [Nat.add_mul] at hk2
      rw [Nat.add_mul]
      simp only [Nat.one_mul] at hk2
      omega

theorem grid_index_bounds (h L k N m j u : Nat) (hL : 0<L)
    (hk : k<(N+1)*L) (hj : j<m)
    (hu1 : (h+j*k)/L≤u) (hu2 : u<(h+j*k)/L+N+2) :
    h/L≤u ∧ u≤h/L+m*(N+1) := by
  have hq : h/L≤(h+j*k)/L := by
    apply (Nat.le_div_iff_mul_le hL).2
    exact Nat.le_trans (Nat.div_mul_le_self h L) (Nat.le_add_right _ _)
  have hdiv : (h/L)*L+h%L=h := by simpa [Nat.mul_comm] using Nat.div_add_mod h L
  have hmod := Nat.mod_lt h hL
  have hmul := Nat.mul_le_mul_left j (Nat.le_of_lt hk)
  have qbound : (h+j*k)/L < h/L+j*(N+1)+1 := by
    apply (Nat.div_lt_iff_lt_mul hL).2
    rw [Nat.add_mul,Nat.one_mul,Nat.add_mul]
    rw [← Nat.mul_assoc] at hmul
    omega
  have hjm : (j+1)*(N+1)≤m*(N+1) := Nat.mul_le_mul_right _ (by omega)
  rw [Nat.add_mul,Nat.one_mul] at hjm
  exact ⟨by omega,by omega⟩

/-- Every selected interior subcell starts inside the actual block. -/
theorem interior_position (x k l M v : Nat) (hl : 0<l) (hM : 1≤M)
    (hk : M*l≤k) (hv1 : x/l+1≤v) (hv2 : v<x/l+1+(M-1)) :
    x≤v*l ∧ v*l<x+k := by
  have hdiv : (x/l)*l+x%l=x := by simpa [Nat.mul_comm] using Nat.div_add_mod x l
  have hmod := Nat.mod_lt x hl
  have hmul := Nat.mul_le_mul_right l hv1
  rw [Nat.add_mul,Nat.one_mul] at hmul
  have hv : v<x/l+M := by omega
  have hmul2 := Nat.mul_lt_mul_of_pos_right hv hl
  rw [Nat.add_mul] at hmul2
  omega

/-- Coarse index of any actual point in the full grouping. -/
theorem group_point (h k m L B x : Nat) (hL : 0<L) (hk : k<B*L)
    (hx1 : h≤x) (hx2 : x<h+m*k) : h/L≤x/L ∧ x/L≤h/L+m*B := by
  have hlo : h/L≤x/L := Nat.div_le_div_right hx1
  have hdiv : (h/L)*L+h%L=h := by simpa [Nat.mul_comm] using Nat.div_add_mod h L
  have hmod := Nat.mod_lt h hL
  have hmk := Nat.mul_le_mul_left m (Nat.le_of_lt hk)
  rw [← Nat.mul_assoc] at hmk
  have hhi : x/L<h/L+m*B+1 := by
    apply (Nat.div_lt_iff_lt_mul hL).2
    rw [Nat.add_mul,Nat.add_mul,Nat.one_mul]
    omega
  exact ⟨hlo,by omega⟩

/-- The arithmetic of the two-scale comparison: the outer coarse cover
has <=3N cells, while the inner fine cover has >=BN/2 cells. -/
theorem compare_counts (B N M q a b : Nat) (hB : 4≤B) (hN : 1≤N)
    (hM : B*N≤M) (H : (M-1)*a≤(N+2)*(B*q^4)*b) : a≤6*q^4*b := by
  have hBN : 4≤B*N := by simpa using Nat.mul_le_mul hB hN
  have h2 : B*N≤2*(M-1) := by omega
  have h3 : N+2≤3*N := by omega
  have hp : 0<B*N := by omega
  have hh : (B*N)*a≤(B*N)*(6*q^4*b) := calc
    _ ≤ (2*(M-1))*a := Nat.mul_le_mul_right _ h2
    _ = 2*((M-1)*a) := by rw [Nat.mul_assoc]
    _ ≤ 2*((N+2)*(B*q^4)*b) := Nat.mul_le_mul_left _ H
    _ ≤ 2*((3*N)*(B*q^4)*b) :=
      Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ h3))
    _ = _ := by grind
  exact Nat.le_of_mul_le_mul_left hh hp

/-- The full arbitrary-offset block comparison at a selected nontrivial scale. -/
theorem scaled_compare (B t q r s h k m i j : Nat) (hB : 4≤B)
    (ht : t+1<B) (hq : 1≤q) (hm : m+2≤B) (hi : i<m) (hj : j<m)
    (hk1 : B^(r+1)≤k) (hk2 : k<B*B^(r+1)) :
    mass (prod B t q (r+1+s)) (h+i*k) k≤
      6*q^4*mass (prod B t q (r+1+s)) (h+j*k) k := by
  let l := B^r
  let L := B^(r+1)
  let N := k/L
  let M := k/l
  let f := prod B t q (r+1+s)
  let W := fun u => mass f (u*L) L
  let V := fun v => mass f (v*l) l
  let x := h+i*k
  let y := h+j*k
  have hBp : 0<B := by omega
  have hl : 0<l := Nat.pow_pos hBp
  have hL : 0<L := Nat.pow_pos hBp
  have hLl : L=B*l := Nat.pow_succ'
  have hN : 1≤N := Nat.div_pos hk1 hL
  have hM : 1≤M := by
    have hle : l≤L := by rw [hLl]; simpa using Nat.mul_le_mul_right l (show 1≤B by omega)
    exact Nat.div_pos (Nat.le_trans hle hk1) hl
  have hkN : N*L≤k := Nat.div_mul_le_self _ _
  have hkN' : k<(N+1)*L := (Nat.div_lt_iff_lt_mul hL).1 (by omega)
  have hkM : M*l≤k := Nat.div_mul_le_self _ _
  have hkM' : k<(M+1)*l := (Nat.div_lt_iff_lt_mul hl).1 (by omega)
  have hNB : N+1≤B := by
    have hh := (Nat.div_lt_iff_lt_mul hL).2 hk2
    omega
  have hBNM : B*N≤M := by
    apply (Nat.le_div_iff_mul_le hl).2
    rw [Nat.mul_comm B N,Nat.mul_assoc,← hLl]
    exact hkN
  have hmB : m*B<B^2 := by
    rw [Nat.pow_succ,Nat.pow_one]
    exact Nat.mul_lt_mul_of_pos_right (by omega) hBp
  have Hx := grid_envelopes f L x k N hL hN hkN hkN'
  have Hy := grid_envelopes f l y k M hl hM hkM hkM'
  have Hp : ∀ u, x/L≤u → u<x/L+(N+2) →
      ∀ v, y/l+1≤v → v<y/l+1+(M-1) → W u≤B*q^4*V v := by
    intro u hu1 hu2 v hv1 hv2
    have U := grid_index_bounds h L k N m i u hL hkN' hi hu1 (by omega)
    have hbnd : m*(N+1)≤m*B := Nat.mul_le_mul_left m hNB
    have Vp := interior_position y k l M v hl hM hkM hv1 hv2
    change h+j*k≤v*l ∧ v*l<h+j*k+k at Vp
    have hpos1 : h≤v*l := by omega
    have hpos2 : v*l<h+m*k := by
      have hmj : (j+1)*k≤m*k := Nat.mul_le_mul_right _ (by omega)
      rw [Nat.add_mul,Nat.one_mul] at hmj
      omega
    have Vg := group_point h k m L B (v*l) hL hk2 hpos1 hpos2
    have he : v*l/L=v/B := by rw [hLl,Nat.mul_div_mul_right _ _ hl]
    rw [he] at Vg
    have hnear : u≤v/B ∧ v/B-u<B^2 ∨ v/B≤u ∧ u-v/B<B^2 := by omega
    have Hc := cell_compare B t q (r+1) s u (v/B) (by omega) ht hq hnear
    have Hpc := parent_child B t q r s v (by omega) ht hq
    change W u≤q^3*W (v/B) at Hc
    change W (v/B)≤B*q*V v at Hpc
    calc
      W u≤q^3*W (v/B) := Hc
      _≤q^3*(B*q*V v) := Nat.mul_le_mul_left _ Hpc
      _=B*q^4*V v := by grind
  have Hcross := mass_pair W V (x/L) (N+2) (y/l+1) (M-1) (B*q^4) Hp
  have Hxo : mass f x k≤mass W (x/L) (N+2) := by
    rw [← mass_grid f L (x/L) (N+2)]
    exact Hx.2
  have Hyi : mass V (y/l+1) (M-1)≤mass f y k := by
    rw [← mass_grid f l (y/l+1) (M-1)]
    exact Hy.1
  have H : (M-1)*mass f x k≤(N+2)*(B*q^4)*mass f y k :=
    Nat.le_trans (Nat.mul_le_mul_left _ Hxo) (Nat.le_trans Hcross (Nat.mul_le_mul_left _ Hyi))
  exact compare_counts B N M q (mass f x k) (mass f y k) hB hN hBNM H

/-- The unit-scale case needs no enlarged grid. -/
theorem small_compare (B t q d h k m i j : Nat) (hB : 4≤B)
    (ht : t+1<B) (hq : 1≤q) (hm : m+2≤B) (hi : i<m) (hj : j<m)
    (hk : 0<k) (hkB : k<B) :
    mass (prod B t q d) (h+i*k) k≤6*q^4*mass (prod B t q d) (h+j*k) k := by
  have hmB : m*B<B^2 := by
    rw [Nat.pow_succ,Nat.pow_one]
    exact Nat.mul_lt_mul_of_pos_right (by omega) (by omega)
  have hmk : m*k≤m*B := Nat.mul_le_mul_left m (by omega)
  have hi' : (i+1)*k≤m*k := Nat.mul_le_mul_right _ (by omega)
  have hj' : (j+1)*k≤m*k := Nat.mul_le_mul_right _ (by omega)
  rw [Nat.add_mul,Nat.one_mul] at hi' hj'
  have H := mass_pair (prod B t q d) (prod B t q d) (h+i*k) k (h+j*k) k (q^3)
    (by
      intro u hu1 hu2 v hv1 hv2
      by_cases huv : u≤v
      · exact (near_pair B t q d u v (by omega) ht hq huv (by omega)).1
      · exact (near_pair B t q d v u (by omega) ht hq (by omega) (by omega)).2)
  rw [Nat.mul_assoc] at H
  have H' := Nat.le_of_mul_le_mul_left H hk
  have hq' : q^3≤q^4 := by
    calc
      q^3=q^3*1 := by rw [Nat.mul_one]
      _≤q^3*q := Nat.mul_le_mul_left _ hq
      _=q^4 := rfl
  have hq'' : q^3≤6*q^4 := by omega
  exact Nat.le_trans H' (Nat.mul_le_mul_right _ hq'')

/-- Existence of the largest admissible radix scale. -/
theorem choose_scale (B d k : Nat) (_hB : 1<B) (hk : 0<k) (hmax : k<B^(d+1)) :
    ∃ r s, r+s=d ∧ B^r≤k ∧ k<B*B^r := by
  induction d with
  | zero =>
    refine ⟨0,0,by simp,by simpa using (show 1≤k by omega),?_⟩
    simpa using hmax
  | succ d ih =>
    by_cases h : B^(d+1)≤k
    · refine ⟨d+1,0,by omega,h,?_⟩
      simpa only [Nat.pow_succ'] using hmax
    · obtain ⟨r,s,he,hlo,hhi⟩ := ih (by omega)
      exact ⟨r,s+1,by omega,hlo,hhi⟩

/-- Complete block-ratio theorem: all offsets and all valid widths. -/
theorem uniform_compare (B t q d h k m i j : Nat) (hB : 4≤B)
    (ht : t+1<B) (hq : 1≤q) (hm : m+2≤B) (hi : i<m) (hj : j<m)
    (hk : 0<k) (hfit : h+m*k≤B^d) :
    mass (prod B t q d) (h+i*k) k≤6*q^4*mass (prod B t q d) (h+j*k) k := by
  have hm' : 1≤m := by omega
  have hmk : k≤m*k := by simpa using Nat.mul_le_mul_right k hm'
  have hb : 0<B^d := Nat.pow_pos (by omega)
  have hb' : B^d<B^(d+1) := by
    rw [Nat.pow_succ]
    simpa using Nat.mul_lt_mul_of_pos_left (show 1<B by omega) hb
  obtain ⟨r,s,he,hlo,hhi⟩ := choose_scale B d k (by omega) hk (by omega)
  subst d
  cases r with
  | zero =>
    simp only [Nat.zero_add] at *
    exact small_compare B t q s h k m i j hB ht hq hm hi hj hk (by simpa using hhi)
  | succ r => exact scaled_compare B t q r s h k m i j hB ht hq hm hi hj hlo hhi

/-- Rare heavy digits: a moment-ratio bound using integer arithmetic only. -/
theorem rare_moment (B t T : Nat) (ht : t≤B) (_hT : 1≤T)
    (hlo : B≤2*t*T) (hhi : t*T≤B) : T*(Z B t T)^2≤8*B*Z B t (T^2) := by
  have hZ : Z B t T≤2*B := by unfold Z; omega
  have hZ' : t*T^2≤Z B t (T^2) := by unfold Z; omega
  have hp := (Nat.pow_le_pow_iff_left (n:=2) (by decide)).2 hZ
  calc
    T*(Z B t T)^2≤T*(2*B)^2 := Nat.mul_le_mul_left _ hp
    _=4*B*(B*T) := by grind
    _≤4*B*((2*t*T)*T) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ hlo)
    _=8*B*(t*T^2) := by grind
    _≤8*B*Z B t (T^2) := Nat.mul_le_mul_left _ hZ'

/-- Inclusive rational sparsity, as in the original problem. -/
def heavyCount (f : Nat → Nat) (n p q : Nat) : Nat :=
  mass (fun i => if p*mass f 0 n≤q*n*f i then 1 else 0) 0 n

def Sparse (f : Nat → Nat) (n p q : Nat) : Prop := q*heavyCount f n p q≤p*n

/-- A squared-root product moment certificate implies rational sparsity. -/
theorem sparse_of_gap (B t T D p q : Nat) (hB : 0<B) (ht : t+1≤B)
    (hT : 1≤T) (hq : 0<q)
    (Hgap : q^3*((Z B t T)^D)^2≤p^3*B^D*(Z B t (T^2))^D) :
    Sparse (prod B t (T^2) D) (B^D) p q := by
  let n := B^D
  let f := prod B t (T^2) D
  let r := prod B t T D
  let S := mass f 0 n
  let U := mass r 0 n
  have hS : S=(Z B t (T^2))^D := total B t (T^2) D hB ht
  have hU : U=(Z B t T)^D := total B t T D hB ht
  have Hgap' : q^3*U^2≤p^3*n*S := by rw [hU,hS]; exact Hgap
  let g := fun i => if p*S≤q*n*f i then 1 else 0
  have H : ∀ i, 0≤i → i<0+n → (q*U)*g i≤p*n*r i := by
    intro i _ _
    by_cases hi : p*S≤q*n*f i
    · simp only [g,hi,ite_true,Nat.mul_one]
      have Hroot : f i=(r i)^2 := prod_square B t T D i
      have Hmul := Nat.mul_le_mul_left (p^2*n) hi
      have Hsq : q*(q*U)^2≤q*(p*n*r i)^2 := calc
        q*(q*U)^2=q^3*U^2 := by grind
        _≤p^3*n*S := Hgap'
        _=(p^2*n)*(p*S) := by grind
        _≤(p^2*n)*(q*n*f i) := Hmul
        _=q*(p*n*r i)^2 := by rw [Hroot]; grind
      exact (Nat.pow_le_pow_iff_left (n:=2) (by decide)).1 (Nat.le_of_mul_le_mul_left Hsq hq)
    · simp [g,hi]
  have Hsum := mass_mono (fun i => (q*U)*g i) (fun i => p*n*r i) 0 n H
  rw [mass_mul,mass_mul] at Hsum
  change (q*U)*mass g 0 n≤p*n*U at Hsum
  have H' : U*(q*mass g 0 n)≤U*(p*n) := by
    simpa only [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using Hsum
  have hUp : 0<U := mass_pos r 0 n (Nat.pow_pos hB) (fun i => (prod_bounds B t T D i hT).1)
  exact Nat.le_of_mul_le_mul_left H' hUp

/-- A strict ratio bound makes every grouped entry heavy. -/
theorem no_sparse_of_ratio (f : Nat → Nat) (m p q C : Nat)
    (hm : 0<m) (hpq : p<q) (hstrict : p*C<q)
    (hc : ∀ i j, i<m → j<m → f i≤C*f j) : ¬Sparse f m p q := by
  have H : ∀ j, j<m → p*mass f 0 m≤q*m*f j := by
    intro j hj
    have Hs := mass_mono f (fun _ => C*f j) 0 m (fun i _ hi => hc i j (by omega) hj)
    rw [mass_const] at Hs
    calc
      p*mass f 0 m≤p*(m*(C*f j)) := Nat.mul_le_mul_left _ Hs
      _=(p*C)*(m*f j) := by grind
      _≤q*(m*f j) := Nat.mul_le_mul_right _ (Nat.le_of_lt hstrict)
      _=q*m*f j := by rw [Nat.mul_assoc]
  have Hcount : heavyCount f m p q=m := by
    unfold heavyCount
    calc
      mass (fun i => if p*mass f 0 m≤q*m*f i then 1 else 0) 0 m=mass (fun _ => 1) 0 m :=
        mass_congr _ _ _ _ (by intro i _ hi; simp [H i (by omega)])
      _=m := by rw [mass_const,Nat.mul_one]
  intro Hs
  unfold Sparse at Hs
  rw [Hcount] at Hs
  exact Nat.not_le_of_gt (Nat.mul_lt_mul_of_pos_right hpq hm) Hs

/-- Full rational construction certificate for arbitrary admissible parameters.
The moment inequality is checked independently of the block-ratio proof. -/
theorem rational_rare_counterexample (B t T D m p q u v : Nat)
    (hB : 4≤B) (_hm : 2≤m) (hmB : m+2≤B) (ht : t+1<B) (hT : 1≤T)
    (hD : 1≤D) (hpq : p<q) (hstrict : p*(6*(T^2)^4)<q) (hv : 0<v)
    (Hgap : v^3*((Z B t T)^D)^2≤u^3*B^D*(Z B t (T^2))^D) :
    m≤B^D ∧ (∀ i, 0<prod B t (T^2) D i) ∧ Sparse (prod B t (T^2) D) (B^D) u v ∧
      ∀ h k j, 0<k → 0<j → j≤m → h+j*k≤B^D →
        ¬Sparse (fun i => mass (prod B t (T^2) D) (h+i*k) k) j p q := by
  have hT2 : 1≤T^2 := Nat.pow_pos (by omega)
  have hBD : B≤B^D := by
    simpa using (Nat.pow_le_pow_right (show 0<B by omega) hD)
  refine ⟨by omega,fun i => (prod_bounds B t (T^2) D i hT2).1,
    sparse_of_gap B t T D u v (by omega) (by omega) hT hv Hgap,?_⟩
  intro h k j hk hj hjm hfit
  exact no_sparse_of_ratio _ j p q (6*(T^2)^4) hj hpq hstrict
    (fun i l hi hl => uniform_compare B t (T^2) D h k j i l hB ht hT2 (by omega) hi hl hk hfit)

#print axioms uniform_compare
#print axioms rare_moment
#print axioms sparse_of_gap
#print axioms rational_rare_counterexample
end SmallEpsilon92
