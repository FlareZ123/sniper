import Std

/-! Independent arithmetic bridge for sharp near-minimum book obstructions.
The ordinary projection recurrence and the finite-set/entropy arguments
are proved in the accompanying manuscript, not assumed as Lean axioms. -/
namespace BookNearMin104
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option exponentiation.threshold 10000

theorem two_pow_ge (n : Nat) : n+1 <= 2^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.pow_succ]
    omega

/-- The gap at a positive balanced closed volume strictly below the k-cube. -/
theorem balanced_closed_gap (k b : Nat) (_hk : 3 <= k)
    (hb : 1 <= b) (hb' : b < k) :
    k-1 <= (k-b)*b^(k-1) := by
  by_cases h : b=1
  · subst b; simp
  · have hb2 : 2 <= b := by omega
    have H := Nat.le_trans (two_pow_ge (k-1)) (Nat.pow_le_pow_left hb2 (k-1))
    have hp : 0 < k-b := by omega
    have HM := Nat.le_mul_of_pos_left (b^(k-1)) hp
    omega

/-- Mixed closed volume v=b(b+1)w, with j long sides and k-j short sides.
The displayed coefficient times w is exactly the projection gap. -/
theorem mixed_closed_gap (k b j w : Nat) (hk : 3 <= k)
    (hb : 1 <= b) (hb' : b < k) (_hj : 1 <= j) (hj' : j < k)
    (hw : b^(k-2) <= w) :
    k-1 <= (b*(k-b-1)+(k-j))*w := by
  by_cases h : b=1
  · subst b
    have hp : 0 < w := by
      simp at hw
      omega
    have hcoef : k-1 <= 1*(k-1-1)+(k-j) := by omega
    exact Nat.le_trans hcoef (Nat.le_mul_of_pos_right _ hp)
  · have hb2 : 2 <= b := by omega
    have H := Nat.le_trans (two_pow_ge (k-2)) (Nat.pow_le_pow_left hb2 (k-2))
    have hp : 0 < b*(k-b-1)+(k-j) := by omega
    have HM := Nat.le_mul_of_pos_left w hp
    omega

/-- Literal algebra relating the two forms of a mixed closed projection sum. -/
theorem mixed_closed_identity (k b j w : Nat) (hb : b < k) (hj : j <= k) :
    ((k-j)*(b+1)+j*b)*w = b*(b+1)*w+(b*(k-b-1)+(k-j))*w := by
  have h1 : (k-j)+j=k := by omega
  have h2 : (k-b-1)+(b+1)=k := by omega
  have H1 := congrArg (fun x : Nat => x*b) h1
  have H2 := congrArg (fun x : Nat => b*x) h2
  simp only [Nat.add_mul, Nat.mul_add] at H1 H2
  have he : (k-j)*(b+1)+j*b = b*(b+1)+(b*(k-b-1)+(k-j)) := by
    rw [Nat.mul_add, Nat.mul_one]
    rw [Nat.mul_comm k b] at H1
    -- H2 is already the exact product identity; keep b*(b+1) intact.
    have HH : b*(k-b-1)+b*(b+1)=b*k := by
      simpa only [Nat.mul_add] using congrArg (fun x : Nat => b*x) h2
    omega
  rw [he, Nat.add_mul]

/-- At the last cube block, iterate the exact recurrence to the least
r with h <= k^r. The closed-density inequality implies k*gap >= (k-r)*h.
This lemma proves the required integral gap for every h >= k-1. -/
theorem last_block_gap (k r h gap : Nat) (hk : 3 <= k)
    (hr : 1 <= r) (hr' : r < k) (hh : k-1 <= h)
    (hmin : r=1 \/ k^(r-1) < h) (hd : (k-r)*h <= k*gap) :
    k-1 <= gap := by
  by_cases hn : k-1 <= gap
  · exact hn
  · exfalso
    have hg : gap <= k-2 := by omega
    have hu := Nat.mul_le_mul_left k hg
    by_cases h1 : r=1
    · subst r
      have hm := Nat.mul_le_mul_left (k-1) hh
      have H : k*(k-2) < (k-1)*(k-1) := by
        have hA : (k-1)*(k-1) = (k-1)*(k-2)+(k-1) := by
          have h := congrArg (fun x : Nat => (k-1)*x) (show k-1=(k-2)+1 by omega)
          simpa only [Nat.mul_add,Nat.mul_one] using h
        have hB : k*(k-2) = (k-1)*(k-2)+(k-2) := by
          have h := congrArg (fun x : Nat => x*(k-2)) (show k=(k-1)+1 by omega)
          simpa only [Nat.add_mul,Nat.one_mul] using h
        omega
      omega
    · have hp : k^(r-1) < h := hmin.resolve_left h1
      by_cases h2 : r=2
      · subst r
        have hh' : k < h := by simpa using hp
        have hm := Nat.mul_lt_mul_of_pos_left hh' (by omega : 0 < k-2)
        rw [Nat.mul_comm (k-2) k] at hm
        omega
      · have hpow := Nat.pow_le_pow_right (by omega : 0 < k) (by omega : 2 <= r-1)
        have hh' : k*k < h := by simpa [Nat.pow_succ] using Nat.lt_of_le_of_lt hpow hp
        have hm := Nat.le_mul_of_pos_left h (by omega : 0 < k-r)
        have H := Nat.mul_le_mul_left k (by omega : k-2 <= k)
        omega

/-- Scalar contradiction for two extra labels on distinct axes, valid
at nonzero excess as well. E bounds the missing core cells. -/
theorem two_extra_axes (C L E t a b i p : Nat)
    (hmargin : 3*(E+t) < L) (ha : L <= a) (hb : L <= b)
    (hunion : a+b <= L+t+E+i)
    (hproj : C+2*i <= p+E) (hbudget : p+1=C+L+t) : False := by omega

theorem two_extra_labels (L E t a b : Nat)
    (hmargin : E+t < L) (ha : L <= a) (hb : L <= b)
    (hunion : a+b <= L+t+E) : False := by omega

/-- Entropy bound on vanished fibers and universal 2/3 chord bound,
expressed in integral cross-multiplied form. -/
theorem near_hole_bound (k t h lost g : Nat) (_hk : 37 <= k)
    (hbudget : h <= g+lost) (hchord : 3*g <= 2*(t+h))
    (hlost : k*lost <= 3*h) : (k-9)*h <= 2*k*t := by
  have h1 := Nat.mul_le_mul_left (3*k) hbudget
  have h2 := Nat.mul_le_mul_left k hchord
  have h3 := Nat.mul_le_mul_left 3 hlost
  simp only [Nat.mul_add, Nat.mul_assoc] at h1 h2 h3
  rw [Nat.mul_sub_right_distrib]
  have he2 : k*(3*g) = 3*(k*g) := by ac_rfl
  have he4 : k*(2*t) = 2*(k*t) := by ac_rfl
  have he5 : k*(2*h) = 2*(k*h) := by ac_rfl
  have he6 : 2*k*t = 2*(k*t) := by ac_rfl
  rw [he2,he4,he5] at h2
  rw [he6]
  omega

/-- The gap margin in the two-extra-axes argument follows from k>=37,
K=k^5 D, 3L>K and t<=D. No real powers enter this implication. -/
theorem extra_margin (k D K L t E : Nat) (hk : 37<=k) (hD : 0<D)
    (hK : K=k^5*D) (hL : K<3*L) (ht : t<=D)
    (hE : E=(1+16*k^3)*D) : 3*(E+t)<L := by
  have hk3 : 1 <= k^3 := Nat.pow_pos (by omega)
  have h1 : 162 < k*k := by
    have H := Nat.mul_le_mul (show 37<=k from hk) hk
    omega
  have h2 := Nat.mul_lt_mul_of_pos_right h1 hk3
  have h3 : 9*(2+16*k^3) < k^5 := by
    have H : k^5 = (k*k)*k^3 := by
      rw [show 5=2+3 by decide,Nat.pow_add,Nat.pow_succ,Nat.pow_one]
    rw [H]
    omega
  have h4 := Nat.mul_lt_mul_of_pos_right h3 hD
  have h5 : E+t <= (2+16*k^3)*D := by
    have H : (2+16*k^3)*D=(1+16*k^3)*D+D := by
      calc
        (2+16*k^3)*D = ((1+16*k^3)+1)*D := congrArg (fun x : Nat => x*D) (by omega)
        _ = (1+16*k^3)*D+D := by rw [Nat.add_mul,Nat.one_mul]
    omega
  have h6 := Nat.mul_le_mul_left 9 h5
  have H : 9*((2+16*k^3)*D) < K := by
    rw [hK,<-Nat.mul_assoc]
    exact h4
  omega

/-- At excess at most five, the general hole bound gives h<=13. -/
theorem hole_cap_five (k t h : Nat) (hk : 37<=k) (ht : t<=5)
    (hh : (k-9)*h<=2*k*t) : h<=13 := by
  by_cases H : h<=13
  · exact H
  · exfalso
    have h1 := Nat.mul_le_mul_left (k-9) (show 14<=h by omega)
    have h2 := Nat.mul_le_mul_left (2*k) ht
    have h3 : (k-9)*14 = 14*k-126 := by omega
    have h4 : 2*k*5=10*k := by omega
    omega

/-- The small-budget regime guarantees fewer than k-1 holes. -/
theorem small_budget_holes (k t h : Nat) (hk : 37<=k)
    (hh : (k-9)*h<=2*k*t) (ht : 2*k*t<=(k-9)*(k-2)) : h<=k-2 := by
  exact Nat.le_of_mul_le_mul_left (Nat.le_trans hh ht) (by omega)

/-- Exact ordinary f_2 values through the closed 4x4 box, from the
closed-block recurrence. Only this domain is used. -/
def f2Small (n : Nat) : Nat :=
  if n=0 then 0 else if n<=1 then 2 else if n<=2 then 3 else
  if n<=4 then 4 else if n<=6 then 5 else if n<=9 then 6 else
  if n<=12 then 7 else 8

/-- Three-dimensional closed bases 27,36,48,64 and their projection sums
27,33,40,48. The range is T_3=33 through 64 inclusive. -/
def f3Tail (n : Nat) : Nat :=
  if n<=36 then 27+f2Small (n-27) else
  if n<=48 then 33+f2Small (n-36) else 40+f2Small (n-48)

def g3 (delta : Nat) : Nat := 33+delta-f3Tail (33+delta)

theorem g3_values : (List.range 32).map g3 =
  [1,1,2,3,2,2,2,3,3,4,4,5,6,6,7,8,7,7,7,8,8,9,9,10,11,11,12,13,13,14,15,16] := by decide

def firstBound (t h : Nat) : Prop :=
  h+1 <= g3 (t+h) -> h <= (if t=0 then 0 else 2)

instance (t h : Nat) : Decidable (firstBound t h) := by
  unfold firstBound; infer_instance

def smallExcessCertificate : Bool :=
  (List.range 6).all fun t => (List.range 14).all fun h => decide (firstBound t h)

theorem small_excess_certificate : smallExcessCertificate = true := by decide

theorem small_excess (t h : Nat) (ht : t<=5) (hh : h<=13)
    (hg : h+1<=g3 (t+h)) : h <= (if t=0 then 0 else 2) := by
  have H := List.all_eq_true.mp small_excess_certificate t (List.mem_range.mpr (by omega))
  have H' := List.all_eq_true.mp H h (List.mem_range.mpr (by omega))
  exact (of_decide_eq_true H') hg

/-- The exact first higher-deficiency value for two holes is three extra
face cells; the smaller sizes have deficit at most two. -/
theorem two_holes_first : g3 3 = 3 /\ g3 0 <= 2 /\ g3 1 <= 2 /\ g3 2 <= 2 := by decide

/-- Ordinary f_3 through 69 via the exact closed-box recurrence. -/
def f3Small (n : Nat) : Nat :=
  if n=0 then 0 else if n<=1 then 3 else if n<=2 then 5 else
  if n<=4 then 5+f2Small (n-2) else
  if n<=8 then 8+f2Small (n-4) else
  if n<=12 then 12+f2Small (n-8) else
  if n<=18 then 16+f2Small (n-12) else
  if n<=27 then 21+f2Small (n-18) else
  if n<=36 then 27+f2Small (n-27) else
  if n<=48 then 33+f2Small (n-36) else
  if n<=64 then 40+f2Small (n-48) else 48+f2Small (n-64)

/-- The first two four-dimensional closed blocks, bases 256 and 320,
projection sums 256 and 304. This computes g_4(T_4+delta) for delta<=100. -/
def g4 (delta : Nat) : Nat :=
  let n := 289+delta
  n - (if n<=320 then 256+f3Small (n-256) else 304+f3Small (n-320))

theorem g4_matches_g3 : (List.range 32).all (fun d => decide (g4 d=g3 d)) = true := by decide

/-- The entropy inequality is k^(k*lost)<=h^h; the least number of lost
slots required by the projection budget is h+1-g4(t+h). Exclude bad
hole counts exactly by comparing these integer powers. -/
def badExcluded (k cap t h : Nat) : Prop :=
  t+h<=cap -> (if t=0 then 0 else 2)<h ->
    h^h < k^(k*(h+1-g4 (t+h)))

instance (k cap t h : Nat) : Decidable (badExcluded k cap t h) := by
  unfold badExcluded; infer_instance

def entropyCertificate (k cap : Nat) : Bool :=
  (List.range 6).all fun t => (List.range (cap+1)).all fun h =>
    decide (badExcluded k cap t h)

theorem finite_entropy_six : entropyCertificate 6 100 = true := by decide
theorem finite_entropy_five : entropyCertificate 5 32 = true := by decide

theorem entropy_for (k cap t h : Nat) (hc : entropyCertificate k cap = true)
    (ht : t<=5) (hh : t+h<=cap) : badExcluded k cap t h := by
  have H := List.all_eq_true.mp hc t (List.mem_range.mpr (by omega))
  have H' := List.all_eq_true.mp H h (List.mem_range.mpr (by omega))
  exact of_decide_eq_true H'

/-- One certificate at k=6 applies to every larger k, by monotonicity of
k^(k*a). The other certificate covers k=5 with a tighter slice bound. -/
theorem exact_five_excess (k t h lost : Nat) (hk : 5<=k) (ht : t<=5)
    (hcap : t+h <= (if k=5 then 32 else 100))
    (hbudget : h+1 <= g4 (t+h)+lost)
    (hentropy : k^(k*lost)<=h^h) : h <= (if t=0 then 0 else 2) := by
  by_cases H : h <= (if t=0 then 0 else 2)
  · exact H
  · exfalso
    let a := h+1-g4 (t+h)
    have ha : a<=lost := by dsimp [a]; omega
    have hl := Nat.pow_le_pow_right (by omega : 0<k) (Nat.mul_le_mul_left k ha)
    by_cases h5 : k=5
    · subst k
      have hc : t+h<=32 := by simpa using hcap
      have ex := entropy_for 5 32 t h finite_entropy_five ht hc hc (by omega)
      change h^h < 5^(5*a) at ex
      omega
    · have h6 : 6<=k := by omega
      have hc : t+h<=100 := by simpa [h5] using hcap
      have ex := entropy_for 6 100 t h finite_entropy_six ht hc hc (by omega)
      change h^h < 6^(6*a) at ex
      have hb := Nat.pow_le_pow_left h6 (6*a)
      have he := Nat.pow_le_pow_right (by omega : 0<k) (Nat.mul_le_mul_right a h6)
      omega

#print axioms balanced_closed_gap
#print axioms mixed_closed_gap
#print axioms mixed_closed_identity
#print axioms last_block_gap
#print axioms two_extra_axes
#print axioms two_extra_labels
#print axioms near_hole_bound
#print axioms extra_margin
#print axioms hole_cap_five
#print axioms small_budget_holes
#print axioms g3_values
#print axioms small_excess_certificate
#print axioms small_excess
#print axioms two_holes_first
#print axioms g4_matches_g3
#print axioms finite_entropy_six
#print axioms finite_entropy_five
#print axioms exact_five_excess
end BookNearMin104
