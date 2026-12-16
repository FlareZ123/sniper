import Std
namespace RankOneReview46

-- A fully unbounded arithmetic lemma: an integer exponential orbit of
-- polynomial growth cannot have any nontrivial positive rational multiplier.
theorem succ_le_two_pow (n : Nat) : n+1 <= 2^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.pow_succ]
    omega

theorem exp_beats_poly (K d : Nat) : exists n : Nat, K*(n+1)^d < 2^n := by
  let m := K*(d+1)^d+1
  let n := (d+1)*m
  refine ⟨n, ?_⟩
  have hnm : n+1 <= (d+1)*(m+1) := by
    calc
      n+1 <= n+(d+1) := Nat.add_le_add_left (Nat.succ_le_succ (Nat.zero_le d)) n
      _ = (d+1)*(m+1) := by change (d+1)*m+(d+1) = _; exact (Nat.mul_succ (d+1) m).symm
  have hm : m+1 <= 2^m := succ_le_two_pow m
  have hbound : K*(n+1)^d <= K*(d+1)^d * 2^(m*d) := by
    calc
      K*(n+1)^d <= K*((d+1)*(m+1))^d := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hnm d)
      _ = K*(d+1)^d*(m+1)^d := by rw [Nat.mul_pow, Nat.mul_assoc]
      _ <= K*(d+1)^d*(2^m)^d := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hm d)
      _ = K*(d+1)^d*2^(m*d) := by rw [Nat.pow_mul]
  have hstrict : K*(d+1)^d < 2^m := by
    dsimp [m] at hm ⊢
    omega
  have hpower : 2^n = 2^m*2^(m*d) := by
    change 2^((d+1)*m) = _
    rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm d m, Nat.pow_add, Nat.mul_comm (2^(m*d))]
  rw [hpower]
  exact Nat.lt_of_le_of_lt hbound (Nat.mul_lt_mul_of_pos_right hstrict (Nat.pow_pos (by decide)))

-- All natural powers of a reduced rational ratio have integral values after
-- multiplication by one fixed positive anchor. This alone forces q=1.
theorem integral_orbit_den_one (A p q : Nat) (hA : 0 < A) (hq : 0 < q)
    (hc : Nat.gcd p q = 1)
    (hi : forall n : Nat, exists t : Nat, A*p^n = t*q^n) : q = 1 := by
  by_cases hn : q = 1
  · exact hn
  exfalso
  have hq2 : 2 <= q := by omega
  let n := A+1
  obtain ⟨t, ht⟩ := hi n
  have hdiv : q^n ∣ A*p^n := ⟨t, by rw [ht, Nat.mul_comm]⟩
  have hcop : Nat.gcd (q^n) (p^n) = 1 := by
    apply Nat.pow_gcd_pow_of_gcd_eq_one
    simpa [Nat.gcd_comm] using hc
  have hdivA : q^n ∣ A := by
    have h := (Nat.dvd_mul_gcd_iff_dvd_mul (k:=q^n) (n:=A) (m:=p^n)).mpr hdiv
    simpa [hcop] using h
  have hle : q^n <= A := Nat.le_of_dvd hA hdivA
  have hbig : A+2 <= q^n := by
    calc
      A+2 = n+1 := rfl
      _ <= 2^n := succ_le_two_pow n
      _ <= q^n := Nat.pow_le_pow_left hq2 n
  omega

theorem integral_poly_orbit_neutral (A p q K d : Nat) (hA : 0 < A)
    (hp : 0 < p) (hq : 0 < q) (hc : Nat.gcd p q = 1)
    (h : forall n : Nat, exists t : Nat, A*p^n = t*q^n /\ t <= K*(n+1)^d) :
    p = 1 /\ q = 1 := by
  have hq1 : q=1 := integral_orbit_den_one A p q hA hq hc (fun n => by
    obtain ⟨t, ht, _⟩ := h n
    exact ⟨t, ht⟩)
  subst q
  refine ⟨?_, rfl⟩
  by_cases hn : p = 1
  · exact hn
  exfalso
  have hp2 : 2 <= p := by omega
  obtain ⟨n, hn⟩ := exp_beats_poly K d
  obtain ⟨t, ht, hbound⟩ := h n
  simp at ht
  have hlow : 2^n <= A*p^n := by
    calc
      2^n <= p^n := Nat.pow_le_pow_left hp2 n
      _ = 1*p^n := by simp
      _ <= A*p^n := Nat.mul_le_mul_right _ (by omega)
  omega

-- Literal Rat bridge, not merely a natural arithmetic surrogate.
theorem rational_cycle_neutral (A K d : Nat) (b : Rat) (hA : 0 < A) (hb : 0 < b)
    (h : forall n : Nat, exists t : Nat, (A : Rat)*b^n = (t : Rat) /\ t <= K*(n+1)^d) : b=1 := by
  have hnum : 0 < b.num := by
    have hb' := (Rat.lt_iff 0 b).mp hb
    simpa using hb'
  have hp : 0 < b.num.natAbs := by omega
  have hq : 0 < b.den := Nat.pos_of_ne_zero b.den_nz
  have hcast : (b.num.natAbs : Int) = b.num := Int.natAbs_of_nonneg (by omega)
  have hh : forall n : Nat, exists t : Nat, A*b.num.natAbs^n=t*b.den^n /\ t<=K*(n+1)^d := by
    intro n
    obtain ⟨t, ht, hbound⟩ := h n
    refine ⟨t, ?_, hbound⟩
    rw [← Rat.num_divInt_den (b^n), ← Rat.num_divInt_den (A : Rat), ← Rat.num_divInt_den (t : Rat)] at ht
    simp only [Rat.num_natCast, Rat.den_natCast, Rat.num_pow, Rat.den_pow, Rat.divInt_mul_divInt, Int.natCast_one, Int.one_mul] at ht
    have hden : (↑(b.den^n) : Int) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt (Nat.pow_pos (n:=n) hq))
    have hm := (Rat.divInt_eq_divInt_iff hden (by decide : (1:Int)≠0)).mp ht
    rw [Int.mul_one, ← hcast] at hm
    exact_mod_cast hm
  obtain ⟨h1,h2⟩ := integral_poly_orbit_neutral A b.num.natAbs b.den K d hA hp hq b.reduced hh
  apply (Rat.eq_iff_mul_eq_mul).mpr
  have hn1 : b.num = 1 := by rw [← hcast, h1]; rfl
  simp [h2, hn1]

-- A finite-coordinate row action. The index list can be any enumeration
-- (in the matrix application it is an exhaustive, duplicate-free list).
def sumRat (xs : List Rat) : Rat := xs.foldr (fun a b => a+b) 0

def dot {ι : Type} (ix : List ι) (x y : ι → Rat) : Rat :=
  sumRat (ix.map fun i => x i * y i)

def rowAct {ι : Type} (ix : List ι) (x : ι → Rat) (M : ι → ι → Rat) : ι → Rat :=
  fun j => sumRat (ix.map fun i => x i * M i j)

def outer {ι : Type} (r l : ι → Rat) : ι → ι → Rat := fun i j => r i*l j

def scale {ι : Type} (a : Rat) (x : ι → Rat) : ι → Rat := fun i => a*x i

theorem sumRat_mul_right (xs : List Rat) (a : Rat) :
    sumRat (xs.map fun x => x*a) = sumRat xs*a := by
  induction xs with
  | nil => simp [sumRat]
  | cons x xs ih =>
    simp only [sumRat, List.map_cons, List.foldr_cons] at ih ⊢
    rw [ih, Rat.add_mul]

theorem sumRat_mul_left (xs : List Rat) (a : Rat) :
    sumRat (xs.map fun x => a*x) = a*sumRat xs := by
  induction xs with
  | nil => simp [sumRat]
  | cons x xs ih =>
    simp only [sumRat, List.map_cons, List.foldr_cons] at ih ⊢
    rw [ih, Rat.mul_add]

theorem row_outer {ι : Type} (ix : List ι) (x r l : ι → Rat) :
    rowAct ix x (outer r l) = scale (dot ix x r) l := by
  funext j
  simp only [rowAct, outer, scale, dot]
  rw [← sumRat_mul_right, List.map_map]
  congr 1
  apply List.map_congr_left
  intro i _
  simp [Rat.mul_assoc]

theorem dot_scale {ι : Type} (ix : List ι) (x y : ι → Rat) (a : Rat) :
    dot ix (scale a x) y = a*dot ix x y := by
  simp only [dot, scale]
  rw [← sumRat_mul_left, List.map_map]
  congr 1
  apply List.map_congr_left
  intro i _
  simp [Rat.mul_assoc]

theorem scale_scale {ι : Type} (a b : Rat) (x : ι → Rat) :
    scale a (scale b x) = scale (a*b) x := by
  funext i
  simp [scale, Rat.mul_assoc]

-- A repeated bridge product acts as its scalar on the surviving row.
def actWord {ι : Type} (ix : List ι) (x : ι → Rat) (ms : List (ι → ι → Rat)) : ι → Rat :=
  ms.foldl (rowAct ix) x

def bridges {ι : Type} (ix : List ι) (l : ι → Rat) : List ((ι → Rat) × (ι → Rat)) → Rat × (ι → Rat)
  | [] => (1,l)
  | (r,t)::xs => let z := bridges ix t xs; (dot ix l r * z.1,z.2)

theorem scale_act {ι : Type} (ix : List ι) (a : Rat) (x : ι → Rat) (M : ι → ι → Rat) :
    rowAct ix (scale a x) M = scale a (rowAct ix x M) := by
  funext j
  exact dot_scale ix x (fun i => M i j) a

theorem scale_word {ι : Type} (ix : List ι) (a : Rat) (x : ι → Rat) (ms : List (ι → ι → Rat)) :
    actWord ix (scale a x) ms = scale a (actWord ix x ms) := by
  induction ms generalizing x with
  | nil => rfl
  | cons M ms ih =>
    simp only [actWord, List.foldl_cons] at ih ⊢
    rw [scale_act, ih]

theorem rank_one_word {ι : Type} (ix : List ι) (l : ι → Rat) (xs : List ((ι → Rat) × (ι → Rat))) :
    actWord ix l (xs.map fun p => outer p.1 p.2) =
    scale (bridges ix l xs).1 (bridges ix l xs).2 := by
  induction xs generalizing l with
  | nil =>
    funext j
    simp [actWord, bridges, scale]
  | cons p xs ih =>
    change actWord ix (rowAct ix l (outer p.1 p.2)) (xs.map fun p => outer p.1 p.2) = _
    rw [row_outer, scale_word, ih, scale_scale]
    rfl

-- Exact neutral cycle deletion on an arbitrary row (including zero).
theorem neutral_word_delete {ι : Type} (ix : List ι) (l : ι → Rat)
    (xs : List ((ι → Rat) × (ι → Rat))) (a : Rat)
    (hprod : (bridges ix l xs).1 = 1) (hend : (bridges ix l xs).2 = l) :
    actWord ix (scale a l) (xs.map fun p => outer p.1 p.2) = scale a l := by
  rw [scale_word, rank_one_word, hprod, hend]
  congr
  funext j
  simp [scale]


theorem actWord_append {ι : Type} (ix : List ι) (x : ι → Rat) (u v : List (ι → ι → Rat)) :
    actWord ix x (u++v) = actWord ix (actWord ix x u) v := by
  simp [actWord, List.foldl_append]

theorem scale_one {ι : Type} (x : ι → Rat) : scale 1 x = x := by
  funext j
  simp [scale]

theorem pump_cycle {ι : Type} (ix : List ι) (l : ι → Rat) (ms : List (ι → ι → Rat))
    (b : Rat) (hb : actWord ix l ms = scale b l) (n : Nat) :
    actWord ix l (List.flatten (List.replicate n ms)) = scale (b^n) l := by
  induction n with
  | zero => simp [actWord, scale_one]
  | succ n ih =>
    rw [List.replicate_succ, List.flatten_cons, actWord_append, hb, scale_word, ih, scale_scale, Rat.pow_succ, Rat.mul_comm b]

-- Full contextual cycle implication: all actual pumped matrix products
-- have nonnegative integral, polynomially bounded anchored values.
-- The return direction is a premise, independently obtained from rank_one_word.
theorem anchored_cycle_delete {ι : Type} (ix : List ι) (l y : ι → Rat)
    (ms : List (ι → ι → Rat)) (b : Rat) (A K d : Nat)
    (hA : 0 < A) (hb : 0 < b) (hanchor : dot ix l y = (A : Rat))
    (hreturn : actWord ix l ms = scale b l)
    (hpump : forall n : Nat, exists t : Nat,
      dot ix (actWord ix l (List.flatten (List.replicate n ms))) y = (t : Rat) /\ t <= K*(n+1)^d) :
    b = 1 /\ forall a : Rat, actWord ix (scale a l) ms = scale a l := by
  have hscalar : forall n : Nat, exists t : Nat, (A : Rat)*b^n = (t : Rat) /\ t <= K*(n+1)^d := by
    intro n
    obtain ⟨t, ht, hbound⟩ := hpump n
    refine ⟨t, ?_, hbound⟩
    rw [pump_cycle ix l ms b hreturn n, dot_scale, hanchor, Rat.mul_comm] at ht
    exact ht
  have hneutral := rational_cycle_neutral A K d b hA hb hscalar
  refine ⟨hneutral, ?_⟩
  intro a
  rw [scale_word, hreturn, hneutral, scale_one]

end RankOneReview46
#print axioms RankOneReview46.succ_le_two_pow
#print axioms RankOneReview46.exp_beats_poly
#print axioms RankOneReview46.integral_orbit_den_one
#print axioms RankOneReview46.integral_poly_orbit_neutral

#print axioms RankOneReview46.rational_cycle_neutral

#print axioms RankOneReview46.row_outer
#print axioms RankOneReview46.dot_scale
#print axioms RankOneReview46.rank_one_word
#print axioms RankOneReview46.neutral_word_delete

#print axioms RankOneReview46.pump_cycle
#print axioms RankOneReview46.anchored_cycle_delete
