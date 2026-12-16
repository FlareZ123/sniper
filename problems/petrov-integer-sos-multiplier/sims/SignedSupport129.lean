import Std

/-!
# Signed support normalization for the Petrov minimum-multiplier companion

This file works with arbitrary finite lists of actual integer (A,V,Z) rows.
It constructs an explicit coordinatewise sign change and proves that, after
a permutation, the rows are exactly
  (t,1,1), (-t,1,0), (-1-t,0,1), (a_4,0,0), ... .
The assumptions are the literal five inner products supplied by the separate
coefficient-rigidity proof. No classification of supports is assumed.
The final theorem also proves the residual norm equation and the exact length.
-/

namespace SignedSupport129

set_option maxRecDepth 10000
set_option maxHeartbeats 0

structure Row where
  a : Int
  v : Int
  z : Int
  deriving DecidableEq, Repr

def total (f : Row → Int) : List Row → Int
  | [] => 0
  | r :: rs => f r + total f rs

def vnorm (rs : List Row) : Int := total (fun r => r.v * r.v) rs
def znorm (rs : List Row) : Int := total (fun r => r.z * r.z) rs
def vdotz (rs : List Row) : Int := total (fun r => r.v * r.z) rs
def adotv (rs : List Row) : Int := total (fun r => r.a * r.v) rs
def adotz (rs : List Row) : Int := total (fun r => r.a * r.z) rs
def anorm (rs : List Row) : Int := total (fun r => r.a * r.a) rs
def dnorm (rs : List Row) : Int := total (fun r => (r.z-r.v) * (r.z-r.v)) rs

/-- Choose one of the two allowed signs for each original coordinate. -/
def orient (r : Row) : Row :=
  if r.v < 0 ∨ (r.v = 0 ∧ r.z < 0) then ⟨-r.a, -r.v, -r.z⟩ else r

theorem square_nonnegative (x : Int) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Int.mul_nonneg hx hx
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

theorem sum_squares_nonnegative (f : Row → Int) (rs : List Row) :
    0 ≤ total (fun r => f r * f r) rs := by
  induction rs with
  | nil => simp [total]
  | cons r rs ih =>
    have hr := square_nonnegative (f r)
    change 0 ≤ f r*f r + total (fun s => f s*f s) rs
    omega

theorem member_square_le (f : Row → Int) (rs : List Row) :
    ∀ r, r ∈ rs → f r*f r ≤ total (fun s => f s*f s) rs := by
  induction rs with
  | nil => intro r hr; simp at hr
  | cons p ps ih =>
    intro r hr
    have hp := square_nonnegative (f p)
    have ht := sum_squares_nonnegative f ps
    rcases List.mem_cons.mp hr with heq | hmem
    · subst r
      change f p*f p ≤ f p*f p + total (fun s => f s*f s) ps
      omega
    · have hb := ih r hmem
      change f r*f r ≤ f p*f p + total (fun s => f s*f s) ps
      omega

theorem integer_square_at_most_two (x : Int) (h : x*x ≤ 2) :
    x = -1 ∨ x = 0 ∨ x = 1 := by
  by_cases hp : 2 ≤ x
  · have hb := Int.mul_self_le_mul_self (a := 2) (b := x) (by decide) hp
    omega
  · by_cases hn : x ≤ -2
    · have hnx : 2 ≤ -x := by omega
      have hb := Int.mul_self_le_mul_self (a := 2) (b := -x) (by decide) hnx
      have he : (-x)*(-x) = x*x := by grind
      rw [he] at hb
      omega
    · omega

theorem difference_norm_identity (rs : List Row) :
    dnorm rs = vnorm rs + znorm rs - 2*vdotz rs := by
  induction rs with
  | nil => simp [dnorm, vnorm, znorm, vdotz, total]
  | cons r rs ih =>
    simp only [dnorm, vnorm, znorm, vdotz, total] at *
    grind

theorem orientation_products (r : Row) :
    (orient r).v*(orient r).v = r.v*r.v ∧
    (orient r).z*(orient r).z = r.z*r.z ∧
    (orient r).v*(orient r).z = r.v*r.z ∧
    (orient r).a*(orient r).v = r.a*r.v ∧
    (orient r).a*(orient r).z = r.a*r.z ∧
    (orient r).a*(orient r).a = r.a*r.a := by
  by_cases h : r.v < 0 ∨ (r.v = 0 ∧ r.z < 0)
  · simp [orient, h] <;> grind
  · simp [orient, h]

/-- All six inner products, including the A norm, survive the actual sign map. -/
theorem orientation_moments (rs : List Row) :
    vnorm (rs.map orient) = vnorm rs ∧
    znorm (rs.map orient) = znorm rs ∧
    vdotz (rs.map orient) = vdotz rs ∧
    adotv (rs.map orient) = adotv rs ∧
    adotz (rs.map orient) = adotz rs ∧
    anorm (rs.map orient) = anorm rs := by
  induction rs with
  | nil => simp [vnorm, znorm, vdotz, adotv, adotz, anorm, total]
  | cons r rs ih =>
    have hp := orientation_products r
    simp only [List.map_cons, vnorm, znorm, vdotz, adotv, adotz, anorm, total] at *
    omega

def Binary (rs : List Row) : Prop :=
  ∀ r, r ∈ rs → (r.v = 0 ∨ r.v = 1) ∧ (r.z = 0 ∨ r.z = 1)

theorem orientation_row_binary (r : Row)
    (hv : r.v*r.v ≤ 2) (hz : r.z*r.z ≤ 2)
    (hd : (r.z-r.v)*(r.z-r.v) ≤ 2) :
    ((orient r).v = 0 ∨ (orient r).v = 1) ∧
    ((orient r).z = 0 ∨ (orient r).z = 1) := by
  rcases r with ⟨a,v,z⟩
  have hvs := integer_square_at_most_two v hv
  have hzs := integer_square_at_most_two z hz
  rcases hvs with hvv | hvv | hvv <;>
    rcases hzs with hzz | hzz | hzz <;>
    simp_all [orient]

/-- Norm-two hypotheses alone force every oriented support row to be binary. -/
theorem orientation_binary (rs : List Row)
    (hv : vnorm rs = 2) (hz : znorm rs = 2) (hd : vdotz rs = 1) :
    Binary (rs.map orient) := by
  have hdiff : dnorm rs = 2 := by
    have hi := difference_norm_identity rs
    omega
  intro r hr
  rcases List.mem_map.mp hr with ⟨p, hp, rfl⟩
  have hvb := member_square_le (fun q => q.v) rs p hp
  have hzb := member_square_le (fun q => q.z) rs p hp
  have hdb := member_square_le (fun q => q.z-q.v) rs p hp
  change p.v*p.v ≤ vnorm rs at hvb
  change p.z*p.z ≤ znorm rs at hzb
  change (p.z-p.v)*(p.z-p.v) ≤ dnorm rs at hdb
  rw [hv] at hvb
  rw [hz] at hzb
  rw [hdiff] at hdb
  exact orientation_row_binary p hvb hzb hdb

def inBucket (v z : Int) (r : Row) : Bool := decide (r.v=v ∧ r.z=z)
def bucket (v z : Int) (rs : List Row) : List Row := rs.filter (inBucket v z)

theorem binary_counts (rs : List Row) : Binary rs →
    vnorm rs = ((bucket 1 1 rs).length : Int) + ((bucket 1 0 rs).length : Int) ∧
    znorm rs = ((bucket 1 1 rs).length : Int) + ((bucket 0 1 rs).length : Int) ∧
    vdotz rs = ((bucket 1 1 rs).length : Int) := by
  induction rs with
  | nil => intro _; simp [vnorm, znorm, vdotz, total, bucket]
  | cons r rs ih =>
    intro hb
    have hr := hb r (by simp)
    have ht : Binary rs := fun p hp => hb p (List.mem_cons_of_mem r hp)
    have hi := ih ht
    rcases hr with ⟨hvr, hzr⟩
    rcases hvr with hvr | hvr <;> rcases hzr with hzr | hzr <;>
      simp [vnorm, znorm, vdotz, total, bucket, inBucket, hvr, hzr] at * <;>
      omega

theorem front_to_middle (r : Row) (xs ys : List Row) :
    (r :: (xs ++ ys)).Perm (xs ++ r :: ys) := List.perm_middle.symm

/-- Actual permutation into the four support buckets, preserving all A entries. -/
theorem binary_partition (rs : List Row) : Binary rs →
    rs.Perm (bucket 1 1 rs ++
      (bucket 1 0 rs ++ (bucket 0 1 rs ++ bucket 0 0 rs))) := by
  induction rs with
  | nil => intro _; simp [bucket]
  | cons r rs ih =>
    intro hb
    have hr := hb r (by simp)
    have ht : Binary rs := fun p hp => hb p (List.mem_cons_of_mem r hp)
    have hi := ih ht
    rcases hr with ⟨hvr, hzr⟩
    rcases hvr with hvr | hvr <;> rcases hzr with hzr | hzr
    · apply (hi.cons r).trans
      simpa [bucket, inBucket, hvr, hzr, List.append_assoc] using
        front_to_middle r (bucket 1 1 rs ++ (bucket 1 0 rs ++ bucket 0 1 rs))
          (bucket 0 0 rs)
    · apply (hi.cons r).trans
      simpa [bucket, inBucket, hvr, hzr, List.append_assoc] using
        front_to_middle r (bucket 1 1 rs ++ bucket 1 0 rs)
          (bucket 0 1 rs ++ bucket 0 0 rs)
    · apply (hi.cons r).trans
      simpa [bucket, inBucket, hvr, hzr, List.append_assoc] using
        front_to_middle r (bucket 1 1 rs)
          (bucket 1 0 rs ++ (bucket 0 1 rs ++ bucket 0 0 rs))
    · simpa [bucket, inBucket, hvr, hzr] using hi.cons r

theorem bucket_member_values (v z : Int) (rs : List Row) (r : Row)
    (h : r ∈ bucket v z rs) : r.v=v ∧ r.z=z := by
  have hh := (List.mem_filter.mp h).2
  simpa [inBucket] using hh

theorem row_from_values (r : Row) (v z : Int) (hv : r.v=v) (hz : r.z=z) :
    r = ⟨r.a,v,z⟩ := by
  cases r
  simp_all

def zeroRows (xs : List Int) : List Row := xs.map (fun a => ⟨a,0,0⟩)

theorem zero_coordinates_list (rs : List Row) :
    (∀ r, r ∈ rs → r.v=0 ∧ r.z=0) → rs = zeroRows (rs.map Row.a) := by
  induction rs with
  | nil => intro _; rfl
  | cons r rs ih =>
    intro h
    have hr := h r (by simp)
    have ht : ∀ p, p ∈ rs → p.v=0 ∧ p.z=0 :=
      fun p hp => h p (List.mem_cons_of_mem r hp)
    change r :: rs = Row.mk r.a 0 0 :: zeroRows (rs.map Row.a)
    calc
      r :: rs = Row.mk r.a 0 0 :: rs :=
        congrArg (fun p : Row => p :: rs) (row_from_values r 0 0 hr.1 hr.2)
      _ = Row.mk r.a 0 0 :: zeroRows (rs.map Row.a) :=
        congrArg (fun xs : List Row => Row.mk r.a 0 0 :: xs) (ih ht)

theorem total_perm (f : Row → Int) {xs ys : List Row} (h : xs.Perm ys) :
    total f xs = total f ys := by
  induction h with
  | nil => rfl
  | cons r h ih => simp [total, ih]
  | swap r s rs => simp [total]; omega
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem zero_rows_dots (xs : List Int) :
    adotv (zeroRows xs) = 0 ∧ adotz (zeroRows xs) = 0 := by
  induction xs with
  | nil => simp [zeroRows, adotv, adotz, total]
  | cons x xs ih =>
    simp only [zeroRows, List.map_cons, adotv, adotz, total] at *
    omega

/-- Full signed support normalization for an arbitrary finite coordinate list. -/
theorem signed_support_normal_form (rs : List Row)
    (hv : vnorm rs = 2) (hz : znorm rs = 2) (hd : vdotz rs = 1)
    (hav : adotv rs = 0) (haz : adotz rs = -1) :
    ∃ (t : Int) (tail : List Int),
      (rs.map orient).Perm
        (Row.mk t 1 1 :: Row.mk (-t) 1 0 ::
          Row.mk (-1-t) 0 1 :: zeroRows tail) := by
  let ns := rs.map orient
  have hbinary : Binary ns := orientation_binary rs hv hz hd
  rcases orientation_moments rs with ⟨hpv, hpz, hpd, hpav, hpaz, hpa⟩
  have hvn : vnorm ns = 2 := hpv.trans hv
  have hzn : znorm ns = 2 := hpz.trans hz
  have hdn : vdotz ns = 1 := hpd.trans hd
  have havn : adotv ns = 0 := hpav.trans hav
  have hasn : adotz ns = -1 := hpaz.trans haz
  have hc := binary_counts ns hbinary
  have h11 : (bucket 1 1 ns).length = 1 := by omega
  have h10 : (bucket 1 0 ns).length = 1 := by omega
  have h01 : (bucket 0 1 ns).length = 1 := by omega
  rcases List.length_eq_one_iff.mp h11 with ⟨p, hp⟩
  rcases List.length_eq_one_iff.mp h10 with ⟨q, hq⟩
  rcases List.length_eq_one_iff.mp h01 with ⟨r, hr⟩
  have hpm : p ∈ bucket 1 1 ns := by rw [hp]; simp
  have hqm : q ∈ bucket 1 0 ns := by rw [hq]; simp
  have hrm : r ∈ bucket 0 1 ns := by rw [hr]; simp
  have hpv := bucket_member_values 1 1 ns p hpm
  have hqv := bucket_member_values 1 0 ns q hqm
  have hrv := bucket_member_values 0 1 ns r hrm
  have hpRow := row_from_values p 1 1 hpv.1 hpv.2
  have hqRow := row_from_values q 1 0 hqv.1 hqv.2
  have hrRow := row_from_values r 0 1 hrv.1 hrv.2
  let tail := (bucket 0 0 ns).map Row.a
  have htail : bucket 0 0 ns = zeroRows tail :=
    zero_coordinates_list (bucket 0 0 ns)
      (fun p hp => bucket_member_values 0 0 ns p hp)
  have hperm := binary_partition ns hbinary
  rw [hp, hq, hr, htail] at hperm
  simp only [List.singleton_append] at hperm
  rw [hpRow, hqRow, hrRow] at hperm
  have havsum := total_perm (fun p => p.a*p.v) hperm
  have hazsum := total_perm (fun p => p.a*p.z) hperm
  have htzero := zero_rows_dots tail
  change adotv ns = p.a*1 + (q.a*1 + (r.a*0 + adotv (zeroRows tail))) at havsum
  change adotz ns = p.a*1 + (q.a*0 + (r.a*1 + adotz (zeroRows tail))) at hazsum
  have hqa : q.a = -p.a := by omega
  have hra : r.a = -1-p.a := by omega
  refine ⟨p.a, tail, ?_⟩
  simpa [hqa, hra, ns] using hperm

def squareSum : List Int → Int
  | [] => 0
  | a :: xs => a*a + squareSum xs

theorem zero_rows_norm (xs : List Int) :
    anorm (zeroRows xs) = squareSum xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [zeroRows, List.map_cons, anorm, total, squareSum] at *
    omega

/-- The complete normal form, residual equation and number of coordinates. -/
theorem signed_support_normal_form_with_norm (m : Int) (rs : List Row)
    (hv : vnorm rs = 2) (hz : znorm rs = 2) (hd : vdotz rs = 1)
    (hav : adotv rs = 0) (haz : adotz rs = -1)
    (ha : anorm rs = 4*m-2) :
    ∃ (t : Int) (tail : List Int),
      (rs.map orient).Perm
        (Row.mk t 1 1 :: Row.mk (-t) 1 0 ::
          Row.mk (-1-t) 0 1 :: zeroRows tail) ∧
      squareSum tail = 4*m-3-3*t*t-2*t ∧
      rs.length = tail.length + 3 := by
  rcases signed_support_normal_form rs hv hz hd hav haz with ⟨t, tail, hp⟩
  have hnorm := total_perm (fun p => p.a*p.a) hp
  change anorm (rs.map orient) =
    t*t + ((-t)*(-t) + ((-1-t)*(-1-t) + anorm (zeroRows tail))) at hnorm
  have hpres := (orientation_moments rs).2.2.2.2.2
  rw [hpres, ha, zero_rows_norm] at hnorm
  have hres : squareSum tail = 4*m-3-3*t*t-2*t := by grind
  have hlength := hp.length_eq
  simp [zeroRows] at hlength
  refine ⟨t, tail, hp, hres, ?_⟩
  omega

end SignedSupport129

#print axioms SignedSupport129.integer_square_at_most_two
#print axioms SignedSupport129.difference_norm_identity
#print axioms SignedSupport129.orientation_moments
#print axioms SignedSupport129.orientation_binary
#print axioms SignedSupport129.signed_support_normal_form
#print axioms SignedSupport129.signed_support_normal_form_with_norm
