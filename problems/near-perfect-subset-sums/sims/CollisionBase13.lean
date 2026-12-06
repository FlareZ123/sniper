import Std

namespace CollisionAgent13

/-- Sum over the first n indices. -/
def sumN : Nat → (Nat → Int) → Int
  | 0, _ => 0
  | n+1, f => sumN n f + f n

theorem sumN_ext (n : Nat) (f g : Nat → Int) (h : ∀ i < n, f i = g i) :
    sumN n f = sumN n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumN]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem sumN_zero (n : Nat) : sumN n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumN, ih]

theorem sumN_add (n : Nat) (f g : Nat → Int) :
    sumN n (fun i => f i + g i) = sumN n f + sumN n g := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp only [sumN, ih]; omega

theorem sumN_scale (n : Nat) (c : Int) (f : Nat → Int) :
    sumN n (fun i => c * f i) = c * sumN n f := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp [sumN, ih, Int.mul_add]

theorem sumN_commute (m n : Nat) (f : Nat → Nat → Int) :
    sumN m (fun i => sumN n (fun j => f i j)) =
    sumN n (fun j => sumN m (fun i => f i j)) := by
  induction m with
  | zero => simp [sumN, sumN_zero]
  | succ m ih => simp only [sumN, sumN_add, ih]

theorem sumN_dvd (q : Int) (n : Nat) (f : Nat → Int)
    (h : ∀ i < n, q ∣ f i) : q ∣ sumN n f := by
  induction n with
  | zero => exact ⟨0, by simp [sumN]⟩
  | succ n ih =>
    exact Int.dvd_add (ih (fun i hi => h i (by omega))) (h n (by omega))

theorem dvd_scale (q a c : Int) (h : q ∣ a) : q ∣ c*a := by
  rcases h with ⟨k, hk⟩
  refine ⟨c*k, ?_⟩
  rw [hk]
  ac_rfl

theorem dvd_cancel_bezout (q d a : Int) (h : q ∣ d*a)
    (hb : ∃ k l : Int, k*d+l*q=1) : q ∣ a := by
  rcases hb with ⟨k,l,hkl⟩
  have h1 := dvd_scale q (d*a) k h
  have h2 : q ∣ l*(q*a) := ⟨l*a, by ac_rfl⟩
  have hh := Int.dvd_add h1 h2
  have he : k*(d*a)+l*(q*a) = a := by
    rw [← Int.mul_assoc, ← Int.mul_assoc, ← Int.add_mul, hkl, Int.one_mul]
  rw [he] at hh
  exact hh

/-- An integral row-combination witness, with a denominator invertible modulo q,
    transports all incidence constraints to the certified vector. -/
theorem row_transfer (p rows : Nat) (d q : Int) (B : Nat → Nat → Int)
    (a v c : Nat → Int)
    (hrow : ∀ u < rows, q ∣ sumN p (fun x => B u x * a x))
    (hcert : ∀ x < p, sumN rows (fun u => c u * B u x) = d * v x)
    (hbez : ∃ k l : Int, k*d+l*q=1) : q ∣ sumN p (fun x => v x * a x) := by
  have h1 : q ∣ sumN rows (fun u => sumN p (fun x => (c u * B u x) * a x)) := by
    apply sumN_dvd
    intro u hu
    have he : sumN p (fun x => (c u * B u x) * a x) =
        c u * sumN p (fun x => B u x * a x) := by
      rw [← sumN_scale]
      apply sumN_ext
      intro i hi
      rw [Int.mul_assoc]
    rw [he]
    exact dvd_scale q _ _ (hrow u hu)
  rw [sumN_commute] at h1
  have he : sumN p (fun x => sumN rows (fun u => (c u * B u x) * a x)) =
      d * sumN p (fun x => v x * a x) := by
    rw [← sumN_scale]
    apply sumN_ext
    intro x hx
    calc
      sumN rows (fun u => (c u * B u x) * a x) =
          a x * sumN rows (fun u => c u * B u x) := by
        rw [← sumN_scale]
        apply sumN_ext
        intro u hu
        rw [Int.mul_comm (a x)]
      _ = d * (v x * a x) := by rw [hcert x hx]; ac_rfl
  rw [he] at h1
  exact dvd_cancel_bezout q d _ h1 hbez

/-- Cardinality of a mask selecting distinct indexed elements among 0,...,n-1. -/
def count : Nat → (Nat → Bool) → Nat
  | 0, _ => 0
  | n+1, U => count n U + if U n then 1 else 0

theorem count_le (n : Nat) (U : Nat → Bool) : count n U ≤ n := by
  induction n with
  | zero => exact Nat.le_refl 0
  | succ n ih => cases h : U n <;> simp [count, h] <;> omega

theorem count_ext (n : Nat) (U V : Nat → Bool)
    (h : ∀ i < n, U i = V i) : count n U = count n V := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [count]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem count_compl (n : Nat) (U : Nat → Bool) :
    count n (fun i => !U i) + count n U = n := by
  induction n with
  | zero => rfl
  | succ n ih => cases h : U n <;> simp [count, h] <;> omega

def disjoint (n : Nat) (U V : Nat → Bool) : Prop :=
    ∀ i < n, U i = true → V i = false

theorem disjoint_symm (n : Nat) (U V : Nat → Bool) (h : disjoint n U V) :
    disjoint n V U := by
  intro i hi hv
  cases hu : U i
  · rfl
  · have hh := h i hi hu
    rw [hv] at hh
    contradiction

theorem count_union (n : Nat) (U V : Nat → Bool) (h : disjoint n U V) :
    count n (fun i => U i || V i) = count n U + count n V := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have hp := ih (fun i hi => h i (by omega))
    cases hu : U n <;> cases hv : V n <;> simp [count,hu,hv] <;> try omega
    have hh := h n (by omega) hu
    rw [hv] at hh
    contradiction

/-- Any available set of indexed elements admits a submask of any smaller cardinality. -/
theorem choose_mask (n k : Nat) (A : Nat → Bool) (hk : k ≤ count n A) :
    ∃ W : Nat → Bool, count n W = k ∧ ∀ i < n, W i = true → A i = true := by
  induction n generalizing k with
  | zero =>
    have hz : k = 0 := by simpa [count] using hk
    exact ⟨fun _ => false, by simp [count,hz], by omega⟩
  | succ n ih =>
    by_cases hsmall : k ≤ count n A
    · obtain ⟨W,hw,ha⟩ := ih k hsmall
      let V : Nat → Bool := fun i => if i < n then W i else false
      have he : count n V = count n W := by
        apply count_ext
        intro i hi
        simp [V,hi]
      refine ⟨V, ?_, ?_⟩
      · change count n V + (if V n then 1 else 0) = k
        have hvn : V n = false := by simp [V]
        rw [he, hw, hvn]
        simp
      · intro i hi hv
        by_cases hit : i < n
        · apply ha i hit
          simpa [V,hit] using hv
        · simp [V,hit] at hv
    · have hAn : A n = true := by
        cases h : A n
        · simp [count,h] at hk; omega
        · rfl
      have hk1 : k = count n A + 1 := by
        simp [count,hAn] at hk
        omega
      obtain ⟨W,hw,ha⟩ := ih (count n A) (by omega)
      let V : Nat → Bool := fun i => if i < n then W i else true
      have he : count n V = count n W := by
        apply count_ext
        intro i hi
        simp [V,hi]
      refine ⟨V, ?_, ?_⟩
      · change count n V + (if V n then 1 else 0) = k
        have hvn : V n = true := by simp [V]
        rw [he, hw, hvn, hk1]
        simp
      · intro i hi hv
        by_cases hit : i < n
        · apply ha i hit
          simpa [V,hit] using hv
        · have hi0 : i=n := by omega
          simpa [hi0] using hAn

/-- Integer coordinate sum over a mask. -/
def selected (n : Nat) (U : Nat → Bool) (a : Nat → Int) : Int :=
    sumN n (fun i => if U i then a i else 0)

theorem selected_union (n : Nat) (U V : Nat → Bool) (a : Nat → Int)
    (h : disjoint n U V) :
    selected n (fun i => U i || V i) a = selected n U a + selected n V a := by
  unfold selected
  rw [← sumN_add]
  apply sumN_ext
  intro i hi
  cases hu : U i <;> cases hv : V i <;> simp [hu,hv]
  have hh := h i hi hu
  rw [hv] at hh
  contradiction

theorem count_int (n : Nat) (U : Nat → Bool) :
    (count n U : Int) = selected n U (fun _ => 1) := by
  induction n with
  | zero => rfl
  | succ n ih => cases h : U n <;> simp [count, selected, sumN, h] at * <;> omega

/-- Exact r-subset injectivity in a product of cyclic groups, expressed by
    equality of masks on the index range. No surjectivity is assumed or needed. -/
def ExactInjective (m r : Nat) (q : Nat → Int) (a : Nat → Nat → Int) : Prop :=
  ∀ U V : Nat → Bool, count m U = r → count m V = r →
    (∀ k : Nat, q k ∣ selected m U (a k) - selected m V (a k)) →
    ∀ i < m, U i = V i

/-- In a central exact basis, a collision of two disjoint, equal-size masks
    of size ≤ r extends to an actual collision of r-subsets. -/
theorem pad_collision (r s : Nat) (q : Nat → Int) (a : Nat → Nat → Int)
    (U V : Nat → Bool) (hs : s ≤ r)
    (hu : count (2*r) U = s) (hv : count (2*r) V = s)
    (hd : disjoint (2*r) U V)
    (hne : ∃ i < 2*r, U i ≠ V i)
    (hcol : ∀ k, q k ∣ selected (2*r) U (a k) - selected (2*r) V (a k)) :
    ¬ ExactInjective (2*r) r q a := by
  let A : Nat → Bool := fun i => !(U i || V i)
  have hac : count (2*r) A = 2*r-2*s := by
    have hc := count_compl (2*r) (fun i => U i || V i)
    rw [count_union _ _ _ hd, hu,hv] at hc
    change count (2*r) A + (s+s) = 2*r at hc
    omega
  obtain ⟨W,hw,ha⟩ := choose_mask (2*r) (r-s) A (by omega)
  have hud : disjoint (2*r) U W := by
    intro i hi hui
    cases hwi : W i
    · rfl
    · have hh := ha i hi hwi
      simp [A,hui] at hh
  have hvd : disjoint (2*r) V W := by
    intro i hi hvi
    cases hwi : W i
    · rfl
    · have hh := ha i hi hwi
      simp [A,hvi] at hh
  intro hinj
  have hcu := count_union (2*r) U W hud
  have hcv := count_union (2*r) V W hvd
  rw [hu,hw] at hcu
  rw [hv,hw] at hcv
  have hcu' : count (2*r) (fun i => U i || W i) = r := by omega
  have hcv' : count (2*r) (fun i => V i || W i) = r := by omega
  have hc : ∀ k, q k ∣ selected (2*r) (fun i => U i || W i) (a k) -
      selected (2*r) (fun i => V i || W i) (a k) := by
    intro k
    rw [selected_union _ _ _ _ hud,selected_union _ _ _ _ hvd]
    have he : selected (2*r) U (a k) + selected (2*r) W (a k) -
        (selected (2*r) V (a k) + selected (2*r) W (a k)) =
        selected (2*r) U (a k) - selected (2*r) V (a k) := by omega
    rw [he]
    exact hcol k
  have hsame := hinj _ _ hcu' hcv' hc
  obtain ⟨i,hi,hneq⟩ := hne
  have hsw := hsame i hi
  cases hui : U i <;> cases hvi : V i
  · exact hneq (by rw [hui,hvi])
  · have hwi := hvd i hi hvi
    simp [hui,hvi,hwi] at hsw
  · have hwi := hud i hi hui
    simp [hui,hvi,hwi] at hsw
  · exact hneq (by rw [hui,hvi])

theorem sumN_sub (n : Nat) (f g : Nat → Int) :
    sumN n (fun i => f i - g i) = sumN n f - sumN n g := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp only [sumN,ih]; omega

theorem sumN_extend (p m : Nat) (f : Nat → Int) (hp : p ≤ m)
    (hz : ∀ i, p ≤ i → i < m → f i = 0) : sumN m f = sumN p f := by
  induction m with
  | zero =>
    have he : p=0 := by omega
    subst p
    rfl
  | succ m ih =>
    by_cases h : p=m+1
    · subst p; rfl
    · have hpm : p ≤ m := by omega
      simp only [sumN]
      rw [ih hpm (fun i hi hi' => hz i hi (by omega)), hz m hpm (by omega)]
      simp

def posMask (p : Nat) (v : Nat → Int) (i : Nat) : Bool := i < p && v i == 1
def negMask (p : Nat) (v : Nat → Int) (i : Nat) : Bool := i < p && v i == -1

theorem ternary_difference (p m : Nat) (v a : Nat → Int) (hp : p ≤ m)
    (hv : ∀ x < p, v x = -1 ∨ v x = 0 ∨ v x = 1) :
    selected m (posMask p v) a - selected m (negMask p v) a =
      sumN p (fun x => v x * a x) := by
  unfold selected
  rw [← sumN_sub]
  rw [sumN_extend p m _ hp]
  · apply sumN_ext
    intro i hi
    rcases hv i hi with h|h|h <;> simp [posMask,negMask,hi,h]
  · intro i hi him
    have hh : ¬ i < p := by omega
    simp [posMask,negMask,hh]

/-- A nonzero ternary zero-cardinality certificate on the first p elements
    gives a genuine central collision as soon as every coordinate dot product
    vanishes. The remaining elements may be arbitrary and can serve as padding. -/
theorem ternary_collision (p r : Nat) (q : Nat → Int) (a : Nat → Nat → Int)
    (v : Nat → Int) (hp : p ≤ 2*r)
    (hv : ∀ x < p, v x = -1 ∨ v x = 0 ∨ v x = 1)
    (hnz : ∃ x < p, v x ≠ 0)
    (hsum : sumN p v = 0)
    (hcoord : ∀ k, q k ∣ sumN p (fun x => v x*a k x)) :
    ¬ ExactInjective (2*r) r q a := by
  let U := posMask p v
  let V := negMask p v
  have hd : disjoint (2*r) U V := by
    intro i hi hu
    simp [U,posMask] at hu
    simp [V,negMask,hu.2]
  have he := ternary_difference p (2*r) v (fun _ => 1) hp hv
  change selected (2*r) U (fun _ => 1) - selected (2*r) V (fun _ => 1) = _ at he
  rw [← count_int,← count_int] at he
  have hh : sumN p (fun x => v x * 1) = 0 := by simpa using hsum
  rw [hh] at he
  have hcard : count (2*r) V = count (2*r) U := by omega
  have hcount := count_union (2*r) U V hd
  have hbound := count_le (2*r) (fun i => U i || V i)
  have hr : count (2*r) U ≤ r := by omega
  have hne : ∃ i < 2*r, U i ≠ V i := by
    obtain ⟨i,hi,hn⟩ := hnz
    refine ⟨i,by omega,?_⟩
    rcases hv i hi with h|h|h <;> simp [U,V,posMask,negMask,hi,h] at *
  apply pad_collision r (count (2*r) U) q a U V hr rfl hcard hd hne
  intro k
  rw [ternary_difference p (2*r) v (a k) hp hv]
  exact hcoord k

/-- End-to-end certificate transfer for a prime coordinate followed by arbitrary
    cyclic complement coordinates. A basis is indexed so the first p elements
    have one of every prime label; all extra elements follow those p. -/
theorem prime_row_collision (p r rows : Nat) (d : Int) (q : Nat → Int)
    (a : Nat → Nat → Int) (B : Nat → Nat → Int) (v c : Nat → Int)
    (hp : p ≤ 2*r) (hq : q 0 = (p : Int))
    (hlabel : ∀ x < p, a 0 x = (x : Int))
    (hv : ∀ x < p, v x = -1 ∨ v x = 0 ∨ v x = 1)
    (hnz : ∃ x < p, v x ≠ 0) (hsum : sumN p v = 0)
    (hprime : (p : Int) ∣ sumN p (fun x => v x * (x : Int)))
    (hrow : ∀ k : Nat, k ≠ 0 → ∀ u < rows, q k ∣ sumN p (fun x => B u x * a k x))
    (hcert : ∀ x < p, sumN rows (fun u => c u * B u x) = d*v x)
    (hbez : ∀ k : Nat, k ≠ 0 → ∃ t l : Int, t*d+l*q k=1) :
    ¬ ExactInjective (2*r) r q a := by
  apply ternary_collision p r q a v hp hv hnz hsum
  intro k
  by_cases hk : k=0
  · subst k
    rw [hq]
    have he : sumN p (fun x => v x*a 0 x) = sumN p (fun x => v x*(x : Int)) := by
      apply sumN_ext
      intro x hx
      rw [hlabel x hx]
    rw [he]
    exact hprime
  · exact row_transfer p rows d (q k) B (a k) v c (hrow k hk) hcert (hbez k hk)

/-- Integer combination of finitely many rows, with multiplicity allowed. -/
def combination (c : List (Nat × Int)) (B : Nat → Nat → Int) (x : Nat) : Int :=
    (c.map (fun t => t.2 * B t.1 x)).sum

theorem combination_dvd (p : Nat) (q : Int) (B : Nat → Nat → Int)
    (a : Nat → Int) (c : List (Nat × Int))
    (hrow : ∀ u, q ∣ sumN p (fun x => B u x * a x)) :
    q ∣ sumN p (fun x => combination c B x * a x) := by
  induction c with
  | nil => simp [combination,sumN_zero]
  | cons t c ih =>
    have he : sumN p (fun x => combination (t::c) B x*a x) =
        t.2 * sumN p (fun x => B t.1 x*a x) + sumN p (fun x => combination c B x*a x) := by
      rw [← sumN_scale,← sumN_add]
      apply sumN_ext
      intro x hx
      simp [combination,Int.add_mul,Int.mul_assoc]
    rw [he]
    exact Int.dvd_add (dvd_scale q _ _ (hrow t.1)) ih

theorem sparse_transfer (p : Nat) (d q : Int) (B : Nat → Nat → Int)
    (a v : Nat → Int) (c : List (Nat × Int))
    (hrow : ∀ u, q ∣ sumN p (fun x => B u x * a x))
    (hcert : ∀ x < p, combination c B x = d*v x)
    (hbez : ∃ t l : Int, t*d+l*q=1) : q ∣ sumN p (fun x => v x*a x) := by
  have hd := combination_dvd p q B a c hrow
  have he : sumN p (fun x => combination c B x*a x) = d*sumN p (fun x => v x*a x) := by
    rw [← sumN_scale]
    apply sumN_ext
    intro x hx
    rw [hcert x hx, Int.mul_assoc]
  rw [he] at hd
  exact dvd_cancel_bezout q d _ hd hbez

/-- Signed central incidence row for an indexed multiset of three extra labels.
    Twice each centered argument is used, avoiding division in the field. -/
def row (p e f g : Nat) (u x : Nat) : Int :=
    let t : Int := (e:Int)+f+g
    let ind (z : Int) : Int := if (2*(u:Int)-z) % (p:Int) = 0 then 1 else 0
    let y : Int := x
    let a := 3*y-t
    let b := y+2*(e:Int)-t
    let c := y+2*(f:Int)-t
    let d := y+2*(g:Int)-t
    ind a-ind b-ind c-ind d+ind (-b)+ind (-c)+ind (-d)-ind (-a)

structure Cert where
  p : Nat
  e : Nat
  f : Nat
  g : Nat
  d : Int
  c : List (Nat × Int)
  deriving Repr

def Cert.vector (C : Cert) (x : Nat) : Int :=
    combination C.c (row C.p C.e C.f C.g) x / C.d

def Cert.valid (C : Cert) : Bool :=
  let xs := List.range C.p
  let v := C.vector
  (C.d == 1 || C.d == (C.p:Int)) &&
  xs.all (fun x => (v x == -1 || v x == 0 || v x == 1) &&
    combination C.c (row C.p C.e C.f C.g) x == C.d * v x &&
    (!(x == C.e || x == C.f || x == C.g) || v x == 0)) &&
  xs.any (fun x => v x != 0) && sumN C.p v == 0 &&
  sumN C.p (fun x => v x*(x:Int)) % (C.p:Int) == 0

/-- Every checked sparse certificate yields a genuine exact-sum contradiction,
    conditional on the explicit first-incidence constraints and denominator
    coprimality. It does not assert those analytic constraints without proof. -/
theorem Cert.sound (C : Cert) (h : C.valid = true) (r : Nat)
    (q : Nat → Int) (a : Nat → Nat → Int)
    (hp : C.p ≤ 2*r) (hq : q 0 = (C.p:Int))
    (hlabel : ∀ x < C.p, a 0 x = (x:Int))
    (hrow : ∀ k : Nat, k ≠ 0 → ∀ u, q k ∣ sumN C.p (fun x => row C.p C.e C.f C.g u x * a k x))
    (hbez : ∀ k : Nat, k ≠ 0 → ∃ t l : Int, t*C.d+l*q k=1) :
    ¬ ExactInjective (2*r) r q a := by
  simp only [Cert.valid,Bool.and_eq_true,beq_iff_eq] at h
  obtain ⟨⟨⟨⟨hd,hall⟩,hany⟩,hsum⟩,hprime⟩ := h
  have hvals : ∀ x < C.p, C.vector x = -1 ∨ C.vector x = 0 ∨ C.vector x = 1 := by
    intro x hx
    have hh := List.all_eq_true.mp hall x (List.mem_range.mpr hx)
    simp only [Bool.and_eq_true,Bool.or_eq_true,beq_iff_eq] at hh
    rcases hh.1.1 with h|h
    · rcases h with h|h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr h)
  have hcert : ∀ x < C.p, combination C.c (row C.p C.e C.f C.g) x = C.d*C.vector x := by
    intro x hx
    have hh := List.all_eq_true.mp hall x (List.mem_range.mpr hx)
    simp only [Bool.and_eq_true,beq_iff_eq] at hh
    exact hh.1.2
  have hnz : ∃ x < C.p, C.vector x ≠ 0 := by
    obtain ⟨x,hx,hv⟩ := List.any_eq_true.mp hany
    exact ⟨x,List.mem_range.mp hx,by simpa using hv⟩
  apply ternary_collision C.p r q a C.vector hp hvals hnz hsum
  intro k
  by_cases hk : k=0
  · subst k
    rw [hq]
    have he : sumN C.p (fun x => C.vector x*a 0 x) = sumN C.p (fun x => C.vector x*(x:Int)) := by
      apply sumN_ext
      intro x hx
      rw [hlabel x hx]
    rw [he]
    exact Int.dvd_of_emod_eq_zero hprime
  · exact sparse_transfer C.p C.d (q k) (row C.p C.e C.f C.g) (a k) C.vector C.c
      (hrow k hk) hcert (hbez k hk)

/-- (x,u,v,t) witnesses that z ↦ u*z+v carries {0,1,x} onto {0,1,t}. -/
def mapValid (p : Nat) (cs : List Cert) (w : Nat × Nat × Nat × Nat) : Bool :=
    let (x,u,v,t) := w
    let ys := [v%p,(u+v)%p,(u*x+v)%p]
    (2 ≤ x && x < p && 0 < u && u < p && 2 ≤ t && t < p) &&
      ys.contains 0 && ys.contains 1 && ys.contains t &&
      cs.any (fun C => C.p == p && C.e == 0 && C.f == 1 && C.g == t)

def mapCover (p : Nat) (cs : List Cert) (ws : List (Nat × Nat × Nat × Nat)) : Bool :=
    (ws.map (fun w => w.1) == (List.range p).drop 2) && ws.all (mapValid p cs)

/-- Every distinct normalized third label is represented by a checked affine map
    to a certified representative. The finite map data are checked, not assumed. -/
theorem cover_sound (p : Nat) (cs : List Cert) (ws : List (Nat × Nat × Nat × Nat))
    (hc : cs.all Cert.valid = true) (hm : mapCover p cs ws = true)
    (x : Nat) (hx : 2 ≤ x) (hxp : x < p) :
    ∃ (C : Cert) (u v t : Nat), C ∈ cs ∧ C.valid = true ∧
      C.p = p ∧ C.e = 0 ∧ C.f = 1 ∧ C.g = t ∧
      0 < u ∧ u < p ∧ 2 ≤ t ∧ t < p ∧
      0 ∈ [v%p,(u+v)%p,(u*x+v)%p] ∧
      1 ∈ [v%p,(u+v)%p,(u*x+v)%p] ∧
      t ∈ [v%p,(u+v)%p,(u*x+v)%p] := by
  simp only [mapCover,Bool.and_eq_true,beq_iff_eq] at hm
  have hmem : x ∈ (List.range p).drop 2 := by
    -- the dropped prefix consists of 0 and 1
    have h := List.mem_range.mpr hxp
    rw [← List.take_append_drop 2 (List.range p)] at h
    rcases List.mem_append.mp h with h | h
    · have hp : 2 ≤ p := by omega
      have hh : (List.range p).take 2 = [0,1] := by
        rw [List.take_range, Nat.min_eq_left hp]
        decide
      rw [hh] at h
      simp at h
      omega
    · exact h
  rw [← hm.1] at hmem
  obtain ⟨w,hw,hwx⟩ := List.mem_map.mp hmem
  rcases w with ⟨xx,u,v,t⟩
  simp at hwx
  subst xx
  have hh := List.all_eq_true.mp hm.2 (x,u,v,t) hw
  simp only [mapValid,Bool.and_eq_true,decide_eq_true_eq,List.contains_eq_mem] at hh
  obtain ⟨⟨⟨⟨⟨h0,h1⟩,h2⟩,h3⟩,h4⟩,h5⟩ := hh
  obtain ⟨C,hC,hCv⟩ := List.any_eq_true.mp h5
  simp only [Bool.and_eq_true,beq_iff_eq] at hCv
  exact ⟨C,u,v,t,hC,List.all_eq_true.mp hc C hC,hCv.1.1.1,hCv.1.1.2,hCv.1.2,hCv.2,
    h0.1.1.2,h0.1.2,h0.2,h1,h2,h3,h4⟩

#print axioms cover_sound
end CollisionAgent13
