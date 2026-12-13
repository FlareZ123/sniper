import Std

set_option warningAsError true
set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

namespace Monodromy62

-- All ordered compositions of n, using only two extensions.
def comps : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (comps n).map (fun l => 1::l) ++
      (comps n).filterMap (fun l => match l with
        | [] => none
        | a::as => some ((a+1)::as))

theorem comps_complete (n : Nat) (l : List Nat)
    (hs : l.sum = n) (hp : ∀ a ∈ l, 0 < a) : l ∈ comps n := by
  induction n generalizing l with
  | zero =>
    cases l with
    | nil => simp [comps]
    | cons a as =>
      have ha := hp a (by simp)
      simp only [List.sum_cons] at hs
      omega
  | succ n ih =>
    cases l with
    | nil => simp at hs
    | cons a as =>
      have ha := hp a (by simp)
      have htail : ∀ b ∈ as, 0 < b := fun b hb => hp b (List.mem_cons_of_mem _ hb)
      simp only [List.sum_cons] at hs
      by_cases h : a = 1
      · subst a
        apply List.mem_append.mpr
        left
        exact List.mem_map.mpr ⟨as, ih as (by omega) htail, rfl⟩
      · apply List.mem_append.mpr
        right
        apply List.mem_filterMap.mpr
        refine ⟨(a-1)::as, ih _ ?_ ?_, ?_⟩
        · simp only [List.sum_cons]; omega
        · intro b hb
          rcases List.mem_cons.mp hb with rfl | hb
          · omega
          · exact htail b hb
        · simp only [Option.some.injEq, List.cons.injEq, and_true]
          omega

-- The exact multiplicity gcd, including zero counts for unused sizes.
def hist (l : List Nat) : List Nat :=
  (List.range 10).map (fun i => l.count (i+1))
def sorted : List Nat → Bool
  | [] => true
  | [_] => true
  | a::b::as => (a ≤ b) && sorted (b::as)
def norm (l : List Nat) : Bool :=
  (l.foldl Nat.gcd 0 == 1) && ((hist l).foldl Nat.gcd 0 == 1) &&
  (2 ≤ ((hist l).filter (fun a => 0 < a)).length)

-- Simultaneous formal polynomial and derivative evaluation.
def value (l : List Nat) (x : Nat) : Nat :=
  match l with
  | [] => 1
  | e::es => (1+x^e) * value es x

def deriv (l : List Nat) (x : Nat) : Nat :=
  match l with
  | [] => 0
  | e::es => (1+x^e)*deriv es x + (e*x^(e-1))*value es x

def ev (l : List Nat) (p x : Nat) : Nat × Nat :=
  match l with
  | [] => (1 % p, 0)
  | e::es =>
    let (v,d) := ev es p x
    let f := (1+x^e) % p
    let fd := (e*x^(e-1)) % p
    (f*v%p, (f*d+fd*v)%p)

theorem ev_exact (l : List Nat) (p x : Nat) :
    ev l p x = (value l x % p, deriv l x % p) := by
  induction l with
  | nil => simp [ev, value, deriv]
  | cons a as ih =>
    simp only [ev, ih, value, deriv]
    congr 1
    · exact (Nat.mul_mod _ _ _).symm
    · rw [Nat.add_mod ((1+x^a)*deriv as x) ((a*x^(a-1))*value as x) p,
          Nat.mul_mod ((1+x^a)) (deriv as x) p,
          Nat.mul_mod (a*x^(a-1)) (value as x) p]
      rw [← Nat.add_mod]

-- Trial-divisor primality: no nontrivial divisor below p.
def primeCheck (p : Nat) : Bool :=
  (1 < p) && (List.range p).all (fun k => k<2 || p%k != 0)

theorem primeCheck_sound {p : Nat} (h : primeCheck p = true) :
    1 < p ∧ ∀ k : Nat, k ∣ p → k=1 ∨ k=p := by
  simp only [primeCheck, Bool.and_eq_true, decide_eq_true_eq] at h
  refine ⟨h.1, ?_⟩
  intro k hk
  have hle := Nat.le_of_dvd (by omega : 0 < p) hk
  by_cases he : k=p
  · exact Or.inr he
  · left
    have hr := List.all_eq_true.mp h.2 k (List.mem_range.mpr (by omega))
    have hz := Nat.mod_eq_zero_of_dvd hk
    simp [hz] at hr
    obtain ⟨q,hq⟩ := hk
    by_cases h0 : k=0
    · subst k
      simp at hq
      omega
    · omega

-- (exponent list, prime, three critical arguments).
structure Witness where
  exps : List Nat
  p : Nat
  a : Nat
  b : Nat
  c : Nat
  deriving DecidableEq

def certs : List Witness := [
  ⟨[1, 1, 1, 1, 1, 1, 1, 2], 11, 5, 7, 10⟩,
  ⟨[1, 1, 1, 1, 1, 1, 3], 23, 3, 13, 22⟩,
  ⟨[1, 1, 1, 1, 1, 2, 2], 11, 4, 9, 10⟩,
  ⟨[1, 1, 1, 1, 1, 4], 19, 4, 14, 18⟩,
  ⟨[1, 1, 1, 1, 2, 3], 31, 5, 16, 30⟩,
  ⟨[1, 1, 1, 1, 5], 31, 2, 18, 30⟩,
  ⟨[1, 1, 1, 2, 4], 19, 5, 6, 18⟩,
  ⟨[1, 1, 1, 3, 3], 23, 14, 17, 22⟩,
  ⟨[1, 1, 1, 6], 37, 28, 32, 34⟩,
  ⟨[1, 1, 2, 2, 3], 19, 9, 14, 18⟩,
  ⟨[1, 1, 2, 5], 13, 3, 6, 12⟩,
  ⟨[1, 1, 3, 4], 29, 5, 14, 23⟩,
  ⟨[1, 1, 7], 41, 23, 30, 40⟩,
  ⟨[1, 2, 2, 2, 2], 29, 17, 15, 26⟩,
  ⟨[1, 2, 2, 4], 233, 43, 61, 89⟩,
  ⟨[1, 2, 3, 3], 17, 8, 10, 16⟩,
  ⟨[1, 2, 6], 17, 13, 5, 14⟩,
  ⟨[1, 3, 5], 23, 11, 15, 22⟩,
  ⟨[1, 4, 4], 11, 2, 3, 7⟩,
  ⟨[1, 8], 41, 19, 23, 24⟩,
  ⟨[2, 2, 2, 3], 29, 0, 17, 18⟩,
  ⟨[2, 2, 5], 17, 0, 4, 11⟩,
  ⟨[2, 3, 4], 37, 0, 3, 5⟩,
  ⟨[2, 7], 19, 0, 5, 13⟩,
  ⟨[4, 5], 31, 0, 10, 16⟩,
  ⟨[1, 1, 1, 1, 1, 1, 1, 1, 2], 11, 4, 9, 10⟩,
  ⟨[1, 1, 1, 1, 1, 1, 1, 3], 13, 6, 9, 12⟩,
  ⟨[1, 1, 1, 1, 1, 1, 4], 11, 2, 3, 7⟩,
  ⟨[1, 1, 1, 1, 1, 2, 3], 19, 2, 14, 18⟩,
  ⟨[1, 1, 1, 1, 1, 5], 47, 34, 45, 46⟩,
  ⟨[1, 1, 1, 1, 2, 2, 2], 19, 10, 16, 18⟩,
  ⟨[1, 1, 1, 1, 2, 4], 13, 3, 6, 12⟩,
  ⟨[1, 1, 1, 1, 6], 47, 10, 20, 46⟩,
  ⟨[1, 1, 1, 2, 2, 3], 17, 3, 13, 15⟩,
  ⟨[1, 1, 1, 2, 5], 17, 2, 3, 11⟩,
  ⟨[1, 1, 1, 3, 4], 19, 9, 11, 18⟩,
  ⟨[1, 1, 1, 7], 29, 17, 24, 28⟩,
  ⟨[1, 1, 2, 2, 4], 31, 7, 16, 30⟩,
  ⟨[1, 1, 2, 3, 3], 43, 7, 16, 21⟩,
  ⟨[1, 1, 2, 6], 11, 4, 9, 10⟩,
  ⟨[1, 1, 3, 5], 19, 10, 15, 18⟩,
  ⟨[1, 1, 8], 11, 2, 4, 5⟩,
  ⟨[1, 2, 2, 2, 3], 23, 14, 16, 22⟩,
  ⟨[1, 2, 2, 5], 53, 23, 27, 29⟩,
  ⟨[1, 2, 3, 4], 19, 3, 17, 18⟩,
  ⟨[1, 2, 7], 13, 3, 6, 12⟩,
  ⟨[1, 3, 3, 3], 11, 3, 7, 10⟩,
  ⟨[1, 3, 6], 19, 9, 16, 18⟩,
  ⟨[1, 4, 5], 61, 6, 30, 60⟩,
  ⟨[1, 9], 89, 76, 79, 88⟩,
  ⟨[2, 3, 5], 13, 0, 3, 12⟩,
  ⟨[3, 3, 4], 17, 0, 13, 16⟩,
  ⟨[3, 7], 11, 0, 3, 10⟩
]

def check (w : Witness) : Bool :=
  let va := ev w.exps w.p w.a
  let vb := ev w.exps w.p w.b
  let vc := ev w.exps w.p w.c
  primeCheck w.p && (w.exps.sum < w.p) &&
  (va.2 == 0) && (vb.2 == 0) && (vc.2 == 0) &&
  (va.1 != vb.1) && (va.1 != vc.1) && (vb.1 != vc.1)

def hasCert (l : List Nat) : Bool :=
  certs.any (fun w => (w.exps == l) && check w)

def relevant (l : List Nat) : Bool := sorted l && norm l

def covered (l : List Nat) : Bool := !relevant l || hasCert l

theorem cert_count : certs.length = 53 := by decide

theorem exact_coverage : ((comps 9) ++ (comps 10)).all covered = true := by decide

theorem all_small_exceptions (l : List Nat) (hs : l.sum = 9 ∨ l.sum = 10)
    (hp : ∀ a ∈ l, 0 < a) (hn : relevant l = true) :
    ∃ w ∈ certs, w.exps = l ∧ check w = true := by
  have hm : l ∈ comps 9 ++ comps 10 := List.mem_append.mpr (hs.elim
    (fun h => Or.inl (comps_complete 9 l h hp))
    (fun h => Or.inr (comps_complete 10 l h hp)))
  have hc := List.all_eq_true.mp exact_coverage l hm
  simp [covered, hn] at hc
  obtain ⟨w, hw, h⟩ := List.any_eq_true.mp hc
  simp only [Bool.and_eq_true, beq_iff_eq] at h
  exact ⟨w,hw,h⟩

-- Translate a machine certificate into three exact, distinct residues.
theorem check_sound (w : Witness) (hc : check w = true) :
    w.exps.sum < w.p ∧ (1 < w.p ∧ ∀ k : Nat, k ∣ w.p → k=1 ∨ k=w.p) ∧
    deriv w.exps w.a % w.p = 0 ∧ deriv w.exps w.b % w.p = 0 ∧ deriv w.exps w.c % w.p = 0 ∧
    value w.exps w.a % w.p ≠ value w.exps w.b % w.p ∧
    value w.exps w.a % w.p ≠ value w.exps w.c % w.p ∧
    value w.exps w.b % w.p ≠ value w.exps w.c % w.p := by
  simp only [check, ev_exact, Bool.and_eq_true, beq_iff_eq, bne_iff_ne, decide_eq_true_eq] at hc
  exact ⟨hc.1.1.1.1.1.1.2, primeCheck_sound hc.1.1.1.1.1.1.1,
    hc.1.1.1.1.1.2, hc.1.1.1.1.2, hc.1.1.1.2, hc.1.1.2, hc.1.2, hc.2⟩

-- Orbit-count arithmetic for the repeated-power case.
theorem power_orbit_gt_two (D m : Nat) (hD : 7 ≤ D) (hm : 2 ≤ m) :
    2*m*D < D^m := by
  obtain ⟨k,rfl⟩ : ∃ k, m = k+2 := ⟨m-2, by omega⟩
  clear hm
  induction k with
  | zero =>
    change 2*2*D < D^2
    rw [Nat.pow_succ, Nat.pow_one]
    exact Nat.mul_lt_mul_of_pos_right (by omega : 2*2 < D) (by omega)
  | succ k ih =>
    rw [show k+1+2 = (k+2)+1 by omega, Nat.pow_succ]
    have hh := Nat.mul_lt_mul_of_pos_right ih (by omega : 0 < D)
    have hsmall : k+2+1 ≤ (k+2)*D := by
      calc
        k+2+1 ≤ (k+2)*2 := by omega
        _ ≤ (k+2)*D := Nat.mul_le_mul_left _ (by omega)
    calc
      2*((k+2)+1)*D ≤ 2*((k+2)*D)*D := Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ hsmall)
      _ = (2*(k+2)*D)*D := by ac_rfl
      _ < D^(k+2)*D := hh

-- No additional three- or four-type pattern in primitive degree at most six.
def lowShape (l : List Nat) : Bool :=
  ( ((hist l).filter (fun a => 0 < a)).length ≤ 2) || (l == [1,2,3])

theorem exact_low_shapes : ((List.range 7).flatMap comps).all
    (fun l => !relevant l || lowShape l) = true := by decide

theorem low_shapes (l : List Nat) (hs : l.sum ≤ 6)
    (hp : ∀ a ∈ l, 0 < a) (hn : relevant l = true) :
    ((hist l).filter (fun a => 0 < a)).length ≤ 2 ∨ l = [1,2,3] := by
  have hm : l ∈ (List.range 7).flatMap comps := List.mem_flatMap.mpr
    ⟨l.sum, List.mem_range.mpr (by omega), comps_complete l.sum l rfl hp⟩
  have hc := List.all_eq_true.mp exact_low_shapes l hm
  simpa [hn, lowShape, Bool.or_eq_true] using hc

-- The endpoint inequalities for the elementary inverse-disk fallback.
-- C=8, B=2^m. beta=9/10, s=4, m=7.
theorem inverse_endpoint_s4 : 28*129*10^4 < 3*(10^4-9^4)*8^4 := by decide
-- beta=9/10, s=3, m=3.
theorem inverse_endpoint_s3 : 28*9*10^3 < 3*(10^3-9^3)*8^3 := by decide
-- beta=93/100, K>=32, s=3, m=4.
theorem beta_93 : 93^32 + 93^3*100^29 < 100^32 := by decide
theorem inverse_93 : 28*17*7^3*100^3 < 3*(100^3-93^3)*80^3 := by decide
-- beta=94/100, K>=38, s=3, m=5.
theorem beta_94 : 94^38 + 94^3*100^35 < 100^38 := by decide
theorem inverse_94 : 28*33*3^3*100^3 < 3*(100^3-94^3)*40^3 := by decide

theorem nonpoint_orbit_lower (D : Nat) (hD : 7 ≤ D) :
    4*D < (D-1)*D := Nat.mul_lt_mul_of_pos_right (by omega) (by omega)


#print axioms comps_complete
#print axioms ev_exact
#print axioms primeCheck_sound
#print axioms cert_count
#print axioms exact_coverage
#print axioms all_small_exceptions
#print axioms check_sound
#print axioms power_orbit_gt_two
#print axioms exact_low_shapes
#print axioms low_shapes
#print axioms inverse_endpoint_s4
#print axioms inverse_endpoint_s3
#print axioms beta_93
#print axioms inverse_93
#print axioms beta_94
#print axioms inverse_94
#print axioms nonpoint_orbit_lower

end Monodromy62
