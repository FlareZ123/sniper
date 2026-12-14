import Lean

set_option warningAsError true
set_option maxHeartbeats 0

namespace HankelRealRoots132
open Lean.Grind

/-- The pivot sign exponent, zero-based. -/
def pivotParity (L k : Nat) : Nat := min L k % 2

def oppositeCount (L : Nat) : Nat → Nat
  | 0 => 0
  | m+1 => oppositeCount L m + if pivotParity L m ≠ L % 2 then 1 else 0

def altCount (L : Nat) : Nat → Nat
  | 0 => 0
  | m+1 => altCount L m + if m % 2 ≠ L % 2 then 1 else 0

theorem pivot_exponent (L k : Nat) : (k + (k-L)) % 2 = pivotParity L k := by
  unfold pivotParity
  by_cases h : k ≤ L
  · rw [Nat.min_eq_right h]
    omega
  · rw [Nat.min_eq_left (by omega)]
    omega

theorem alt_count_even (L m : Nat) : altCount L (2*m) = m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    have he : 2*(m+1) = 2*m+1+1 := by omega
    rw [he]
    simp only [altCount,ih]
    have h0 : (2*m)%2=0 := by omega
    have h1 : (2*m+1)%2=1 := by omega
    rw [h0,h1]
    have hL : L%2=0 ∨ L%2=1 := by omega
    rcases hL with h|h <;> simp [h]

theorem alt_count_full (L m : Nat) :
    altCount L m = m/2 + if m%2=1 ∧ L%2=1 then 1 else 0 := by
  have he : m%2=0 ∨ m%2=1 := by omega
  rcases he with h|h
  · have hm : m=2*(m/2) := by omega
    calc
      altCount L m = altCount L (2*(m/2)) := congrArg (altCount L) hm
      _ = m/2 := alt_count_even L (m/2)
      _ = _ := by simp [h]
  · have hm : m=2*(m/2)+1 := by omega
    calc
      altCount L m = altCount L (2*(m/2)+1) := congrArg (altCount L) hm
      _ = m/2 + if m%2=1 ∧ L%2=1 then 1 else 0 := by
        simp only [altCount,alt_count_even]
        have h0 : (2*(m/2))%2=0 := by omega
        rw [h0]
        have hL : L%2=0 ∨ L%2=1 := by omega
        rcases hL with hL|hL <;> simp [h,hL]

theorem prefix_counts (L m : Nat) (h : m≤L+1) : oppositeCount L m = altCount L m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    have hm : m ≤ L := by omega
    simp only [oppositeCount,altCount,pivotParity,Nat.min_eq_right hm,ih (by omega)]

theorem infinity_count (L m : Nat) (h : L+1≤m) : oppositeCount L m = (L+1)/2 := by
  induction m with
  | zero => omega
  | succ m ih =>
    by_cases hm : m≤L
    · have eq : m+1=L+1 := by omega
      rw [eq,prefix_counts L (L+1) (by omega),alt_count_full]
      have hn : ¬((L+1)%2=1 ∧ L%2=1) := by omega
      simp [hn]
    · have hL : L≤m := by omega
      simp [oppositeCount,pivotParity,Nat.min_eq_left hL,ih (by omega)]

theorem endpoint_extra (L K : Nat) (h : L+1≤K) :
    altCount L (L+2) = (L+1)/2+1 ∧
      (∀ k, k<L+2 → pivotParity K k = k%2) := by
  constructor
  · rw [alt_count_full]
    have hp : L%2=0 ∨ L%2=1 := by omega
    rcases hp with hp|hp
    · have h0 : (L+2)%2=0 := by omega
      simp [h0]
      omega
    · have h1 : (L+2)%2=1 := by omega
      simp [h1,hp]
      omega
  · intro k hk
    simp [pivotParity,Nat.min_eq_right (by omega : k≤K)]

/-- Denominator-cleared Möbius change of variable used in the signed moment integral. -/
theorem mobius_differences {R : Type} [CommRing R] (t v x : R)
    (h : (1+t*v)*x=t*(1+v)) :
    (1+t*v)*(x-t)=t*(1-t)*v ∧ (1+t*v)*(1-x)=1-t := by
  constructor <;> grind

theorem mobius_jacobian_numerator {R : Type} [CommRing R] (t u v x y : R)
    (hx : (1+t*u)*x=t*(1+u)) (hy : (1+t*v)*y=t*(1+v)) :
    (1+t*u)*(1+t*v)*(y-x)=t*(1-t)*(v-u) := by
  have h1 : (1+t*u)*((1+t*v)*y)=(1+t*u)*(t*(1+v)) := congrArg (fun z => (1+t*u)*z) hy
  have h2 : (1+t*v)*((1+t*u)*x)=(1+t*v)*(t*(1+u)) := congrArg (fun z => (1+t*v)*z) hx
  grind

/-- Strict monotonicity of positive integer powers, with no imported analysis. -/
theorem pow_strict (a b : Rat) (h0 : 0<a) (hab : a<b) (N : Nat) (hN : 0<N) : a^N < b^N := by
  have hb : 0<b := by grind
  induction N with
  | zero => omega
  | succ N ih =>
    by_cases hz : N=0
    · subst N
      simpa using hab
    · rw [Rat.pow_succ,Rat.pow_succ]
      have hn := ih (by omega)
      have h1 := Rat.mul_lt_mul_of_pos_right hn h0
      have h2 := Rat.mul_lt_mul_of_pos_left hab (Rat.pow_pos (n:=N) hb)
      grind

theorem reciprocal_power_strict (a b : Rat) (ha : 0<a) (hab : a<b) (N : Nat) (hN : 0<N) :
    1/b^N < 1/a^N := by
  have hb : 0<b := by grind
  have hpa := Rat.pow_pos (n:=N) ha
  have hpb := Rat.pow_pos (n:=N) hb
  have hpp := pow_strict a b ha hab N hN
  apply (Rat.div_lt_iff hpb).2
  have hdiv : 1 < b^N / a^N := (Rat.lt_div_iff hpa).2 (by simpa using hpp)
  have he : 1/a^N*b^N=b^N/a^N := by
    simp [Rat.div_def]
    grind
  rw [he]
  exact hdiv

/-- The signed-density factor decreases pointwise as t increases. -/
theorem signed_weight_decreases (t u v c : Rat) (N : Nat)
    (htu : t<u) (hcv : 0<c*v) (ht : 0<1+t*v) (hu : 0<1+u*v)
    (hN : 0<N) :
    c*(1/(1+u*v)^N) < c*(1/(1+t*v)^N) := by
  by_cases hv : 0<v
  · have hc : 0<c := (Rat.mul_lt_mul_right hv).1 (by simpa using hcv)
    have hden : 1+t*v<1+u*v := by
      have h := Rat.mul_lt_mul_of_pos_right htu hv
      grind
    exact Rat.mul_lt_mul_of_pos_left (reciprocal_power_strict _ _ ht hden N hN) hc
  · have hv' : v<0 := by grind
    have hnv : 0< -v := by grind
    have hp : 0*(-v) < (-c)*(-v) := by grind
    have hc0 : 0< -c := (Rat.mul_lt_mul_right hnv).1 hp
    have hc : c<0 := by grind
    have hden : 1+u*v<1+t*v := by
      have h := Rat.mul_lt_mul_of_pos_right htu (show 0< -v by grind)
      grind
    have h := reciprocal_power_strict _ _ hu hden N hN
    have h' := Rat.mul_lt_mul_of_pos_left h (show 0< -c by grind)
    grind

/-- The leading-coefficient functional is injective on the kernel once the
    signed moment test excludes nonzero kernel vectors of degree below m-1. -/
theorem kernel_pair_dependent {R V : Type} [CommRing R]
    (add : V→V→V) (scale : R→V→V) (zero : V) (lead : V→R) (ker : V→Prop)
    (la : ∀ a b, lead (add a b)=lead a+lead b)
    (ls : ∀ c a, lead (scale c a)=c*lead a)
    (ka : ∀ a b, ker a → ker b → ker (add a b))
    (ks : ∀ c a, ker a → ker (scale c a))
    (inject : ∀ a, ker a → lead a=0 → a=zero)
    (x y : V) (hx : ker x) (hy : ker y) :
    add (scale (lead y) x) (scale (-lead x) y)=zero := by
  apply inject
  · exact ka _ _ (ks _ _ hx) (ks _ _ hy)
  · rw [la,ls,ls]
    grind

#print axioms pivot_exponent
#print axioms alt_count_even
#print axioms alt_count_full
#print axioms prefix_counts
#print axioms infinity_count
#print axioms endpoint_extra
#print axioms mobius_differences
#print axioms mobius_jacobian_numerator
#print axioms pow_strict
#print axioms reciprocal_power_strict
#print axioms signed_weight_decreases
#print axioms kernel_pair_dependent

end HankelRealRoots132
