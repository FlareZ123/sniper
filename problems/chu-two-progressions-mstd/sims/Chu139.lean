import Std
namespace Chu139

def Cross (a b n m c x : Int) : Prop :=
  Exists fun i : Int => Exists fun j : Int =>
    0 <= i /\ i <= n /\ 0 <= j /\ j <= m /\ x = c - a*i + b*j

theorem cross_range (a b n m c x : Int) (ha : 0 <= a) (hb : 0 <= b)
    (hx : Cross a b n m c x) : c-a*n <= x /\ x <= c+b*m := by
  obtain ⟨i,j,hi,hin,hj,hjm,he⟩ := hx
  have h1 := Int.mul_nonneg ha hi
  have h2 := Int.mul_nonneg hb hj
  have h3 := Int.mul_le_mul_of_nonneg_left hin ha
  have h4 := Int.mul_le_mul_of_nonneg_left hjm hb
  omega

theorem top_tail (a b n m c x : Int) (ha : 0 <= a) (hb : 0 <= b)
    (h : x > a*n-c) : Not (Cross a b n m c (-x)) := by
  intro hx
  have := cross_range a b n m c (-x) ha hb hx
  omega

theorem corner_low (a b n m p q i j k : Int)
    (ha : 0 < a) (hb : 0 < b) (hi : 0 <= i) (hj : 0 <= j)
    (hp : p < b) (hq : q < a) (hk : Not (k = 0))
    (he : 2*i-p=b*k) (hf : 2*j-q= -(a*k)) : False := by
  by_cases h : 0 < k
  · have h1 : 1 <= k := by omega
    have h2 := Int.mul_le_mul_of_nonneg_left h1 (Int.le_of_lt ha)
    simp at h2
    omega
  · have h1 : k <= -1 := by omega
    have h2 := Int.mul_le_mul_of_nonneg_left h1 (Int.le_of_lt hb)
    simp at h2
    omega

theorem corner_high (a b n m p q i j k : Int)
    (ha : 0 < a) (hb : 0 < b) (hi : i <= n) (hj : j <= m)
    (hp : 2*n-b < p) (hq : 2*m-a < q) (hk : Not (k = 0))
    (he : 2*i-p=b*k) (hf : 2*j-q= -(a*k)) : False := by
  by_cases h : 0 < k
  · have h1 : 1 <= k := by omega
    have h2 := Int.mul_le_mul_of_nonneg_left h1 (Int.le_of_lt hb)
    simp at h2
    omega
  · have h1 : k <= -1 := by omega
    have h2 := Int.mul_le_mul_of_nonneg_left h1 (Int.le_of_lt ha)
    simp at h2
    omega

theorem residue_drop (a b x y x0 y0 k l : Int)
    (ha : 0 < a) (hb : 0 < b)
    (hx : -b < x /\ x < b) (hx0 : -b < x0 /\ x0 < b)
    (hy : -a < y /\ y < a) (hy0 : -a < y0 /\ y0 < a)
    (hk : x-x0=b*k) (hl : y-y0=a*l) : -2 <= k+l := by
  have h1 : -1 <= k := by
    by_cases h : -1 <= k
    · exact h
    · have h' : k <= -2 := by omega
      have hm := Int.mul_le_mul_of_nonneg_left h' (Int.le_of_lt hb)
      omega
  have h2 : -1 <= l := by
    by_cases h : -1 <= l
    · exact h
    · have h' : l <= -2 := by omega
      have hm := Int.mul_le_mul_of_nonneg_left h' (Int.le_of_lt ha)
      omega
  omega

theorem loss_positive (w B H E len : Int)
    (hw : 1 <= w) (hB : 2 <= B /\ B <= w+1) (hH : 1 <= H)
    (hE : B+H-2 <= E) (hlen : 2*w-1 <= len) :
    B <= 2 * min E len /\ B-2 <= 2 * min E len-B := by omega

theorem offset_negative (t v delta L I J R S d : Int)
    (hL : 0 < L) (hI : 0 <= I /\ I < L) (hJ : 0 <= J /\ J < L)
    (hR : 0 <= R /\ R < L) (hS : 0 <= S /\ S < L)
    (ht : t < 0) (hv : v=0 \/ v=1) (hd : 0 <= delta)
    (hv0 : v=0 -> J <= S) (hv1 : v=1 -> S < J)
    (hm : t-v+delta < 0) (hp : 0 < d)
    (he : d = (2*t+delta)*L+2*I-R+S-2*J) :
    t = -1 /\ t-v+delta = -1 /\ I > R /\ I > 0 /\ Not (S = J) := by
  have h0 : -2 <= 2*t+delta := by
    by_cases h : -2 <= 2*t+delta
    · exact h
    · have h' : 2*t+delta <= -3 := by omega
      have hh := Int.mul_le_mul_of_nonneg_right h' (Int.le_of_lt hL)
      omega
  have h1 : v=1 -> -1 <= 2*t+delta := by
    intro h
    have hsj := hv1 h
    by_cases hh : -1 <= 2*t+delta
    · exact hh
    · have hh' : 2*t+delta <= -2 := by omega
      have hhh := Int.mul_le_mul_of_nonneg_right hh' (Int.le_of_lt hL)
      omega
  have hc : t = -1 /\ ((v=0 /\ delta=0) \/ (v=1 /\ delta=1)) := by omega
  rcases hc with ⟨ht1,hh|hh⟩
  · obtain ⟨hvz,hdz⟩ := hh
    rw [ht1,hdz] at he
    simp at he
    have := hv0 hvz
    omega
  · obtain ⟨hvo,hdo⟩ := hh
    rw [ht1,hdo] at he
    simp at he
    have := hv1 hvo
    omega

theorem zero_offset_corner (L I J R S d : Int)
    (hL : 0 < L) (hI : 0 <= I /\ I < L) (hJ : 0 <= J /\ J < L)
    (hR : 0 <= R /\ R < L) (hS : 0 <= S /\ S < L)
    (hu : R < I) (hv : S < J) (hd : 0 < d) (he : d=2*I-R+S-2*J) :
    (2*I >= L /\ 2*J >= L) \/
    (2*(I-R) <= L /\ 2*(J-S) <= L) \/
    (2*J < L /\ 2*(I-R) > L /\ 2*I-R >= L+1 /\ 2*J-S <= L-1) := by omega

theorem coprime_kernel (a b u v : Int) (hb : Not (b=0)) (hg : Int.gcd a b=1)
    (he : a*u+b*v=0) : Exists fun k : Int => u=b*k /\ v= -(a*k) := by
  have hdiv : Dvd.dvd b (a*u) := by
    refine ⟨-v, ?_⟩
    rw [Int.mul_neg]
    omega
  have h := (Int.dvd_gcd_mul_iff_dvd_mul (k:=b) (n:=a) (m:=u)).2 hdiv
  rw [Int.gcd_comm b a, hg] at h
  simp at h
  obtain ⟨k,hk⟩ := h
  have hcancel : b*v = b*(-(a*k)) := by
    rw [hk, <- Int.mul_assoc, Int.mul_comm a b, Int.mul_assoc] at he
    rw [Int.mul_neg]
    omega
  exact ⟨k,hk,Int.eq_of_mul_eq_mul_left hb hcancel⟩

theorem mixed_equation (a b c p q i j : Int)
    (h1 : a*p=2*c+b*q) (h2 : a*p=a*i+c+b*j) :
    a*(2*i-p)+b*(2*j-q)=0 := by
  grind

theorem actual_low_corner (a b n m c p q : Int)
    (ha : 0 < a) (hb : 0 < b) (hg : Int.gcd a b=1)
    (hp : p < b) (hq : q < a) (hodd : p % 2=1 \/ q % 2=1)
    (he : a*p=2*c+b*q) :
    Not (Exists fun i : Int => Exists fun j : Int =>
      0 <= i /\ i <= n /\ 0 <= j /\ j <= m /\ a*p=a*i+c+b*j) := by
  intro h
  obtain ⟨i,j,hi,hin,hj,hjm,hij⟩ := h
  obtain ⟨k,hk,hl⟩ := coprime_kernel a b (2*i-p) (2*j-q) (by omega) hg (mixed_equation a b c p q i j he hij)
  have hn : Not (k=0) := by
    intro hz
    rw [hz] at hk hl
    simp at hk hl
    omega
  exact corner_low a b n m p q i j k ha hb hi hj hp hq hn hk hl

theorem actual_high_corner (a b n m c p q : Int)
    (ha : 0 < a) (hb : 0 < b) (hg : Int.gcd a b=1)
    (hp : 2*n-b < p) (hq : 2*m-a < q) (hodd : p % 2=1 \/ q % 2=1)
    (he : a*p=2*c+b*q) :
    Not (Exists fun i : Int => Exists fun j : Int =>
      0 <= i /\ i <= n /\ 0 <= j /\ j <= m /\ a*p=a*i+c+b*j) := by
  intro h
  obtain ⟨i,j,hi,hin,hj,hjm,hij⟩ := h
  obtain ⟨k,hk,hl⟩ := coprime_kernel a b (2*i-p) (2*j-q) (by omega) hg (mixed_equation a b c p q i j he hij)
  have hn : Not (k=0) := by
    intro hz
    rw [hz] at hk hl
    simp at hk hl
    omega
  exact corner_high a b n m p q i j k ha hb hin hjm hp hq hn hk hl

-- Scaled coordinates: I=a*i0, J=b*j0, R=a*r, S=b*s, L=a*b.
-- K is the b-scaled distance below the upper endpoint (0<=K<L).
theorem axis_b_tail (L I J R S K t delta : Int)
    (hL : 0 < L) (hI : 0 <= I /\ I < L) (hJ : 0 <= J /\ J < L)
    (hR : 0 <= R /\ R < L) (hS : 0 <= S /\ S < L)
    (hK : 0 <= K /\ K < L) (ht : 2 <= t) (hd : 0 <= delta) :
    0 < (2*t+delta)*L+I-R+S-2*J-K /\ 0 < t*L-J-K := by
  have h1 : 4 <= 2*t+delta := by omega
  have h2 := Int.mul_le_mul_of_nonneg_right h1 (Int.le_of_lt hL)
  have h3 := Int.mul_le_mul_of_nonneg_right ht (Int.le_of_lt hL)
  omega

-- K now is a*i and Jbar=b*((m-j0) mod a).
theorem axis_a_tail (L I J R S K Jbar t delta v : Int)
    (hL : 0 < L) (hI : 0 <= I /\ I < L) (hJ : 0 <= J /\ J < L)
    (hR : 0 <= R /\ R < L) (hS : 0 <= S /\ S < L)
    (hK : 0 <= K /\ K < L) (hbar : Jbar=S-J+v*L)
    (ht : 2 <= t) (hd : 0 <= delta) (hv : v=0 \/ v=1) :
    0 < (2*t+delta)*L+2*I-R+S-2*J-Jbar-K := by
  have h1 : 4 <= 2*t+delta := by omega
  have h2 := Int.mul_le_mul_of_nonneg_right h1 (Int.le_of_lt hL)
  rcases hv with h|h <;> rw [h] at hbar <;> simp at hbar <;> omega

#print axioms axis_b_tail
#print axioms axis_a_tail
#print axioms coprime_kernel
#print axioms mixed_equation
#print axioms actual_low_corner
#print axioms actual_high_corner
#print axioms cross_range
#print axioms top_tail
#print axioms corner_low
#print axioms corner_high
#print axioms residue_drop
#print axioms loss_positive
#print axioms offset_negative
#print axioms zero_offset_corner
end Chu139
