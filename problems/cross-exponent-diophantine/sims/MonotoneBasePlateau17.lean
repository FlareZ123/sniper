import Std

namespace MonotoneBasePlateau17

theorem power_gap (A B n : Nat) (h : B < A) :
    B ^ (n + 1) + A ^ n <= A ^ (n + 1) := by
  rw [Nat.pow_succ B, Nat.pow_succ A]
  calc
    B ^ n * B + A ^ n <= A ^ n * B + A ^ n :=
      Nat.add_le_add_right (Nat.mul_le_mul_right B (Nat.pow_le_pow_left (Nat.le_of_lt h) n)) _
    _ = A ^ n * (B + 1) := by rw [Nat.mul_add, Nat.mul_one]
    _ <= A ^ n * A := Nat.mul_le_mul_left _ (by omega)

theorem power_gap_pos (A B n : Nat) (hn : 0 < n) (h : B < A) :
    B ^ n + A ^ (n - 1) <= A ^ n := by
  have hh : n - 1 + 1 = n := by omega
  simpa only [hh] using power_gap A B (n - 1) h

theorem power_gap_strict (A B n : Nat) (hA : 1 < A) (hn : 1 < n) (h : B < A) :
    B ^ n + A ^ (n - 1) < A ^ n := by
  have hB : B <= A - 1 := by omega
  have hn1 : 0 < n - 1 := by omega
  have hnEq : n - 1 + 1 = n := by omega
  have hpow : B ^ n <= (A - 1) ^ n := Nat.pow_le_pow_left hB n
  have hbase : (A - 1) ^ (n - 1) < A ^ (n - 1) :=
    Nat.pow_lt_pow_left (by omega) (Nat.ne_of_gt hn1)
  have hmul : (A - 1) ^ (n - 1) * (A - 1) < A ^ (n - 1) * (A - 1) :=
    Nat.mul_lt_mul_of_pos_right hbase (by omega)
  have hstep : (A - 1) ^ n < A ^ (n - 1) * (A - 1) := by
    calc
      (A - 1) ^ n = (A - 1) ^ (n - 1 + 1) := by rw [hnEq]
      _ = (A - 1) ^ (n - 1) * (A - 1) := Nat.pow_succ _ _
      _ < A ^ (n - 1) * (A - 1) := hmul
  have hsum : (A - 1) ^ n + A ^ (n - 1) < A ^ (n - 1) * A := by
    calc
      (A - 1) ^ n + A ^ (n - 1) < A ^ (n - 1) * (A - 1) + A ^ (n - 1) :=
        Nat.add_lt_add_right hstep _
      _ = A ^ (n - 1) * ((A - 1) + 1) := by rw [Nat.mul_add, Nat.mul_one]
      _ = A ^ (n - 1) * A := by congr 1 <;> omega
  have hpowSucc : A ^ n = A ^ (n - 1) * A := by
    calc
      A ^ n = A ^ (n - 1 + 1) := by rw [hnEq]
      _ = A ^ (n - 1) * A := Nat.pow_succ _ _
  calc
    B ^ n + A ^ (n - 1) <= (A - 1) ^ n + A ^ (n - 1) := Nat.add_le_add_right hpow _
    _ < A ^ (n - 1) * A := hsum
    _ = A ^ n := hpowSucc.symm

theorem root_base_gt_one (B C u v : Nat) (hB : 0 < B) (hC : 0 < C)
    (h : B ^ v < C ^ u) : 1 < C := by
  by_cases hC1 : C = 1
  · rw [hC1, Nat.one_pow] at h
    have hp : 0 < B ^ v := Nat.pow_pos hB
    omega
  · omega

theorem monotone_base_plateau
    (f g : Nat -> Nat)
    (fmono : forall i j, i <= j -> f i <= f j)
    (fpos : forall i, 0 < i -> 0 < f i)
    (gmono : forall i j, i <= j -> g i <= g j)
    (gpos : forall i, 0 < i -> 0 < g i)
    (a b c : Nat) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (eq : g a ^ (f a * f b) + g b ^ (f b * f c) = g c ^ (f a * f c)) :
    a < c ∧ b < c ∧ f a = f b ∧ f b = f c := by
  let A := g a
  let B := g b
  let C := g c
  let u := f a
  let v := f b
  let w := f c
  change A ^ (u*v) + B ^ (v*w) = C ^ (u*w) at eq
  have hA : 0 < A := gpos a ha
  have hB : 0 < B := gpos b hb
  have hC : 0 < C := gpos c hc
  have hu : 0 < u := fpos a ha
  have hv : 0 < v := fpos b hb
  have hw : 0 < w := fpos c hc
  have hleft : A ^ (u*v) < C ^ (u*w) := by
    have h : 0 < B ^ (v*w) := Nat.pow_pos hB
    omega
  have hright : B ^ (v*w) < C ^ (u*w) := by
    have h : 0 < A ^ (u*v) := Nat.pow_pos hA
    omega
  have lroot : A ^ v < C ^ w := by
    apply (Nat.pow_lt_pow_iff_left (n := u) (by omega)).mp
    simpa only [← Nat.pow_mul, Nat.mul_comm v u, Nat.mul_comm w u] using hleft
  have rroot : B ^ v < C ^ u := by
    apply (Nat.pow_lt_pow_iff_left (n := w) (by omega)).mp
    simpa only [← Nat.pow_mul] using hright
  have bc : b < c := by
    by_cases h : b < c
    · exact h
    · have hcb : c <= b := by omega
      by_cases hca : c <= a
      · have hcv : w <= v := fmono c b hcb
        have hCA : C <= A := gmono c a hca
        have h1 := Nat.pow_le_pow_left hCA w
        have h2 := Nat.pow_le_pow_right hA hcv
        omega
      · have hab : a <= b := by omega
        have huv : u <= v := fmono a b hab
        have hCB : C <= B := gmono c b hcb
        have h1 := Nat.pow_le_pow_left hCB u
        have h2 := Nat.pow_le_pow_right hB huv
        omega
  have gap1 : A ^ (u*v) + C ^ (w*(u-1)) <= C ^ (u*w) := by
    have h := power_gap_pos (C ^ w) (A ^ v) u hu lroot
    simpa only [← Nat.pow_mul, Nat.mul_comm v u, Nat.mul_comm w u] using h
  have uv : u <= v := by
    by_cases h : u <= v
    · exact h
    · have hu2 : 1 < u := by omega
      have hC2 : 1 < C := root_base_gt_one B C u v hB hC rroot
      have hX : 1 < C ^ w := by
        have h := Nat.pow_le_pow_right hC (by omega : 1 <= w)
        have hle : C <= C ^ w := by simpa using h
        exact Nat.lt_of_lt_of_le hC2 hle
      have hgap := power_gap_strict (C ^ w) (A ^ v) u hX hu2 lroot
      have hgap' : A ^ (u*v) + C ^ (w*(u-1)) < C ^ (u*w) := by
        simpa only [← Nat.pow_mul, Nat.mul_comm v u, Nat.mul_comm w u] using hgap
      have hbig : C ^ (w*(u-1)) < B ^ (v*w) := by omega
      have hBC : B <= C := gmono b c (Nat.le_of_lt bc)
      have h1 := Nat.pow_le_pow_left hBC (v*w)
      have hex : v*w <= w*(u-1) := by
        rw [Nat.mul_comm w (u-1)]
        exact Nat.mul_le_mul_right w (by omega)
      have h2 := Nat.pow_le_pow_right hC hex
      omega
  have ac : a < c := by
    by_cases h : a < c
    · exact h
    · have hca : c <= a := by omega
      have hwu : w <= u := fmono c a hca
      have hwv : w <= v := by omega
      have hCA : C <= A := gmono c a hca
      have h1 := Nat.pow_le_pow_left hCA w
      have h2 := Nat.pow_le_pow_right hA hwv
      omega
  have gap2 : B ^ (v*w) + C ^ (u*(w-1)) <= C ^ (u*w) := by
    simpa only [← Nat.pow_mul] using power_gap_pos (C ^ u) (B ^ v) w hw rroot
  have wv : w <= v := by
    by_cases h : w <= v
    · exact h
    · have hw2 : 1 < w := by omega
      have hC2 : 1 < C := root_base_gt_one B C u v hB hC rroot
      have hX : 1 < C ^ u := by
        have h := Nat.pow_le_pow_right hC (by omega : 1 <= u)
        have hle : C <= C ^ u := by simpa using h
        exact Nat.lt_of_lt_of_le hC2 hle
      have hgap := power_gap_strict (C ^ u) (B ^ v) w hX hw2 rroot
      have hgap' : B ^ (v*w) + C ^ (u*(w-1)) < C ^ (u*w) := by
        simpa only [← Nat.pow_mul] using hgap
      have hbig : C ^ (u*(w-1)) < A ^ (u*v) := by omega
      have hAC : A <= C := gmono a c (Nat.le_of_lt ac)
      have h1 := Nat.pow_le_pow_left hAC (u*v)
      have hex : u*v <= u*(w-1) := Nat.mul_le_mul_left u (by omega)
      have h2 := Nat.pow_le_pow_right hC hex
      omega
  have vw : v <= w := fmono b c (Nat.le_of_lt bc)
  have veq : v = w := by omega
  have ueq : u = v := by
    by_cases h : u = v
    · exact h
    · have huv : u < v := by omega
      have ab : a < b := by
        by_cases hab : a < b
        · exact hab
        · have hvu : v <= u := fmono b a (by omega)
          omega
      have hAB : A <= B := gmono a b (Nat.le_of_lt ab)
      have h1 : A ^ w <= B ^ w := Nat.pow_le_pow_left hAB w
      have h2 : B ^ w < C ^ u := by simpa only [← veq] using rroot
      have h3 : C ^ u <= C ^ (w-1) := Nat.pow_le_pow_right hC (by omega)
      have h4 : A ^ w < C ^ (w-1) := by omega
      have h5 : (A ^ w) ^ u < (C ^ (w-1)) ^ u := Nat.pow_lt_pow_left h4 (by omega)
      have h6 : A ^ (u*v) < C ^ (u*(w-1)) := by
        simpa only [← Nat.pow_mul, ← veq, Nat.mul_comm v u, Nat.mul_comm (v-1) u] using h5
      omega
  exact ⟨ac, bc, ueq, veq⟩

theorem full_classification
    (f g : Nat -> Nat)
    (fmono : forall i j, i <= j -> f i <= f j)
    (fpos : forall i, 0 < i -> 0 < f i)
    (gmono : forall i j, i <= j -> g i <= g j)
    (gpos : forall i, 0 < i -> 0 < g i)
    (hFLT : forall n x y z, 3 <= n -> 0 < x -> 0 < y -> 0 < z -> x ^ n + y ^ n ≠ z ^ n)
    (a b c : Nat) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    (g a ^ (f a * f b) + g b ^ (f b * f c) = g c ^ (f a * f c)) ↔
      (f c = 1 ∧ g a + g b = g c) := by
  constructor
  · intro heq
    obtain ⟨hac, hbc, habEq, hbcEq⟩ :=
      monotone_base_plateau f g fmono fpos gmono gpos a b c ha hb hc heq
    have hae : f a = f c := by omega
    let d := f c
    have hd : 0 < d := fpos c hc
    have heq' : g a ^ (d*d) + g b ^ (d*d) = g c ^ (d*d) := by
      simpa [d, hae, habEq, hbcEq] using heq
    by_cases hd1 : d = 1
    · constructor
      · exact hd1
      · simpa [hd1] using heq'
    · have hd2 : 2 <= d := by omega
      have hmul : d*2 <= d*d := Nat.mul_le_mul_left d hd2
      have h3 : 3 <= d*2 := by omega
      have hn : 3 <= d*d := Nat.le_trans h3 hmul
      have hbad := hFLT (d*d) (g a) (g b) (g c) hn (gpos a ha) (gpos b hb) (gpos c hc)
      exact False.elim (hbad heq')
  · rintro ⟨hfc, hadd⟩
    have hac : a < c := by
      by_cases h : a < c
      · exact h
      · have hca : c <= a := by omega
        have hCA : g c <= g a := gmono c a hca
        have hgb : 0 < g b := gpos b hb
        have hbad : False := by omega
        exact hbad.elim
    have hbc : b < c := by
      by_cases h : b < c
      · exact h
      · have hcb : c <= b := by omega
        have hCB : g c <= g b := gmono c b hcb
        have hga : 0 < g a := gpos a ha
        have hbad : False := by omega
        exact hbad.elim
    have hfa : f a = 1 := by
      have hle := fmono a c (Nat.le_of_lt hac)
      have hp := fpos a ha
      omega
    have hfb : f b = 1 := by
      have hle := fmono b c (Nat.le_of_lt hbc)
      have hp := fpos b hb
      omega
    simpa [hfa, hfb, hfc] using hadd

#print axioms power_gap_strict
#print axioms monotone_base_plateau
#print axioms full_classification

end MonotoneBasePlateau17
