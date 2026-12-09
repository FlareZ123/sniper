import Std

namespace VRealize

abbrev Vec := Nat → Nat

def total : Nat → Vec → Nat
  | 0, _ => 0
  | n+1, f => total n f + f n

def Fits (n : Nat) (f g : Vec) : Prop := ∀ i, i < n → f i ≤ g i

def unit (j : Nat) : Vec := fun i => if i = j then 1 else 0

def vadd (f g : Vec) : Vec := fun i => f i + g i

def vmul (f g : Vec) : Vec := fun i => f i * g i

def scale (m : Nat) (f : Vec) : Vec := fun i => m * f i

def zero : Vec := fun _ => 0

def prodVec : List Vec → Vec
  | [] => zero
  | f :: L => vadd f (prodVec L)

theorem total_congr {n : Nat} {f g : Vec}
    (h : ∀ i, i < n → f i = g i) : total n f = total n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [total]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem total_mono {n : Nat} {f g : Vec} (h : Fits n f g) : total n f ≤ total n g := by
  induction n with
  | zero => simp [total]
  | succ n ih =>
    simp only [total]
    exact Nat.add_le_add (ih (fun i hi => h i (by omega))) (h n (by omega))

@[simp] theorem total_zero (n : Nat) : total n zero = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [total, zero, ih]

theorem total_add (n : Nat) (f g : Vec) : total n (vadd f g) = total n f + total n g := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [total, vadd, ih]; omega

theorem total_scale (n m : Nat) (f : Vec) : total n (scale m f) = m * total n f := by
  induction n with
  | zero => simp [total]
  | succ n ih => simp [total, scale, ih, Nat.mul_add]

theorem total_unit (n j : Nat) : total n (unit j) = if j < n then 1 else 0 := by
  induction n with
  | zero => simp [total]
  | succ n ih =>
    simp only [total, ih, unit]
    split <;> split <;> split <;> omega

theorem total_prod (n : Nat) (L : List Vec) : total n (prodVec L) = (L.map (total n)).sum := by
  induction L with
  | nil => simp [prodVec]
  | cons f L ih => simp [prodVec, total_add, ih]

theorem total_at_least {n i : Nat} {f : Vec} (hi : i < n) : f i ≤ total n f := by
  induction n with
  | zero => omega
  | succ n ih =>
    simp only [total]
    by_cases h : i = n
    · simp [h]
    · have h' := ih (by omega); omega

theorem total_fill (n : Nat) (f : Vec) (m : Nat) (hm : m ≤ total n f) :
    ∃ q : Vec, Fits n q f ∧ total n q = m := by
  induction n generalizing m with
  | zero =>
    refine ⟨zero, ?_, ?_⟩
    · intro i hi; omega
    · simp [total] at hm ⊢; omega
  | succ n ih =>
    let t := min m (total n f)
    obtain ⟨q, hq, ht⟩ := ih t (Nat.min_le_right ..)
    let v : Vec := fun i => if i = n then m-t else q i
    refine ⟨v, ?_, ?_⟩
    · intro i hi
      by_cases he : i = n
      · subst i; simp [v]; simp only [total] at hm; dsimp [t]; omega
      · simp [v, he]; exact hq i (by omega)
    · have hv : total n v = total n q := total_congr (fun i hi => by simp [v, show i ≠ n by omega])
      simp only [total, hv, ht, v, if_pos rfl]
      have htm : t ≤ m := Nat.min_le_left ..
      omega

theorem total_weight_lower {n a : Nat} {e q : Vec}
    (he : ∀ i, i < n → a ≤ e i) : a * total n q ≤ total n (vmul e q) := by
  rw [← total_scale]
  apply total_mono
  intro i hi
  exact Nat.mul_le_mul_right (q i) (he i hi)

theorem total_weight_upper {n c : Nat} {e q : Vec}
    (he : ∀ i, i < n → e i ≤ c) : total n (vmul e q) ≤ c * total n q := by
  rw [← total_scale]
  apply total_mono
  intro i hi
  exact Nat.mul_le_mul_right (q i) (he i hi)

theorem quotient_bound (e t q u : Nat) (hu : u < e) (hf : e*q ≤ e*t+u) : q ≤ t := by
  by_cases hn : q ≤ t
  · exact hn
  · have h : t+1 ≤ q := by omega
    have hh := Nat.mul_le_mul_left e h
    rw [Nat.mul_add, Nat.mul_one] at hh
    omega

theorem quotient_pos (e q u : Nat) (he : 0 < e) (hf : e*q ≤ u) (hu : u < e) : q = 0 := by
  have h := quotient_bound e 0 q u hu (by simpa using hf)
  omega

-- A normalized monomial-power certificate: q counts pure-power factors;
-- L consists of the low witness multiples and all monomials of degree H.
def Extra (n : Nat) (u : Vec) (H : Nat) (g : Vec) : Prop :=
  (∃ i, i < n ∧ g = vadd u (unit i)) ∨ total n g = H

def Mem (n : Nat) (e u : Vec) (H k : Nat) (f : Vec) : Prop :=
  ∃ q : Vec, ∃ L : List Vec,
    total n q + L.length = k ∧
    (∀ g ∈ L, Extra n u H g) ∧
    Fits n (vadd (vmul e q) (prodVec L)) f

def Socle (n : Nat) (e u : Vec) (H k : Nat) (f : Vec) : Prop :=
  ¬ Mem n e u H k f ∧ ∀ i, i < n → Mem n e u H k (vadd f (unit i))

theorem prod_contains {n : Nat} {L : List Vec} {g : Vec} (hg : g ∈ L) :
    Fits n g (prodVec L) := by
  induction L with
  | nil => simp at hg
  | cons x L ih =>
    simp only [List.mem_cons] at hg
    intro i hi
    simp only [prodVec, vadd]
    rcases hg with rfl | hg
    · omega
    · have h := ih hg i hi; omega

theorem extra_degree {n : Nat} {u g : Vec} {H a r : Nat}
    (hu : total n u + 1 = a+r) (hH : a+r ≤ H) (hg : Extra n u H g) :
    a+r ≤ total n g := by
  rcases hg with ⟨i, hi, rfl⟩ | h
  · rw [total_add, total_unit, if_pos hi, hu]; exact Nat.le_refl _
  · omega

theorem list_degree_lower {n a r : Nat} {L : List Vec}
    (h : ∀ g ∈ L, a+r ≤ total n g) :
    (a+r)*L.length ≤ total n (prodVec L) := by
  induction L with
  | nil => simp [prodVec]
  | cons g L ih =>
    have hg := h g (by simp)
    have hh := ih (fun x hx => h x (by simp [hx]))
    simp only [List.length_cons, prodVec, total_add, Nat.mul_add, Nat.mul_one]
    omega

theorem all_extra_min {n a r H k : Nat} {e u f q : Vec} {L : List Vec}
    (he : ∀ i, i < n → a ≤ e i)
    (hu : total n u + 1 = a+r) (hH : a+r ≤ H)
    (hlen : total n q + L.length = k)
    (hL : ∀ g ∈ L, Extra n u H g)
    (hf : Fits n (vadd (vmul e q) (prodVec L)) f)
    (hpos : 0 < L.length) : a*k+r ≤ total n f := by
  have h1 := total_weight_lower (q := q) he
  have h2 := list_degree_lower (a := a) (r := r) (fun g hg => extra_degree hu hH (hL g hg))
  have h3 := total_mono hf
  rw [total_add] at h3
  have h4 : r ≤ r*L.length := by
    simpa using Nat.mul_le_mul_left r (show 1 ≤ L.length by omega)
  rw [Nat.add_mul] at h2
  rw [← hlen, Nat.mul_add]
  omega

-- Pure monomials admit exactly the coordinate floor number of factors.
def quotVec (e f : Vec) : Vec := fun i => f i / e i

def remVec (e f : Vec) : Vec := fun i => f i % e i

theorem quot_fits (n : Nat) (e f : Vec) : Fits n (vmul e (quotVec e f)) f := by
  intro i hi
  have h := Nat.mod_add_div (f i) (e i)
  simp only [vmul, quotVec]; omega

theorem degree_decompose (n : Nat) (e f : Vec) :
    total n f = total n (vmul e (quotVec e f)) + total n (remVec e f) := by
  rw [← total_add]
  apply total_congr
  intro i hi
  have h := Nat.mod_add_div (f i) (e i)
  simp only [vadd, vmul, quotVec, remVec]; omega

theorem pure_mem {n k H : Nat} {e u f : Vec}
    (h : k ≤ total n (quotVec e f)) : Mem n e u H k f := by
  obtain ⟨q, hq, ht⟩ := total_fill n (quotVec e f) k h
  refine ⟨q, [], by simp [ht], by simp, ?_⟩
  intro i hi
  have h1 := Nat.mul_le_mul_left (e i) (hq i hi)
  have h2 := quot_fits n e f i hi
  simp [vadd, vmul, prodVec, zero] at h2 ⊢
  exact Nat.le_trans h1 h2

theorem pure_only_bound {n : Nat} {e f q : Vec}
    (he : ∀ i, i < n → 0 < e i) (hf : Fits n (vmul e q) f) :
    total n q ≤ total n (quotVec e f) := by
  apply total_mono
  intro i hi
  have h := hf i hi
  simp only [vmul] at h
  exact (Nat.le_div_iff_mul_le (he i hi)).2 (by simpa [Nat.mul_comm] using h)

theorem floor_single_step (x e : Nat) (he : 0 < e) :
    (x+1)/e = x/e + (if x%e+1 = e then 1 else 0) := by
  have h := Nat.mod_add_div x e
  have hcomm : (x / e) * e = e * (x / e) := Nat.mul_comm ..
  have hr := Nat.mod_lt x he
  by_cases hEq : x%e+1 = e
  · rw [if_pos hEq]
    apply Nat.div_eq_of_lt_le <;> simp [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul] <;> omega
  · rw [if_neg hEq, Nat.add_zero]
    apply Nat.div_eq_of_lt_le <;> simp [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul] <;> omega

theorem total_quot_step {n i : Nat} {e f : Vec} (hi : i < n)
    (he : 0 < e i) :
    total n (quotVec e (vadd f (unit i))) = total n (quotVec e f) +
      (if f i % e i + 1 = e i then 1 else 0) := by
  have hunit : total n (unit i) = 1 := by rw [total_unit, if_pos hi]
  calc
    _ = total n (vadd (quotVec e f) (scale (if f i % e i + 1 = e i then 1 else 0) (unit i))) := by
      apply total_congr
      intro j hj
      by_cases hji : j = i
      · subst j
        simp [quotVec, vadd, unit, scale, floor_single_step (f i) (e i) he]
      · simp [quotVec, vadd, unit, scale, hji]
    _ = _ := by rw [total_add, total_scale, hunit, Nat.mul_one]

-- A pure-power capacity C is the sum of the maximal remainders.
def capVec (e : Vec) : Vec := fun i => e i - 1

theorem cap_bound {n : Nat} {e f : Vec} (he : ∀ i, i < n → 0 < e i) :
    Fits n (remVec e f) (capVec e) := by
  intro i hi
  have h := Nat.mod_lt (f i) (he i hi)
  simp [remVec, capVec]; omega

theorem pure_cert {n k : Nat} {e f q : Vec} (he : ∀ i, i < n → 0 < e i)
    (hlen : total n q + ([] : List Vec).length = k)
    (hf : Fits n (vadd (vmul e q) (prodVec [])) f) : k ≤ total n (quotVec e f) := by
  have h : Fits n (vmul e q) f := by
    intro i hi
    simpa [prodVec, vadd, zero] using hf i hi
  have h' := pure_only_bound he h
  simp at hlen; omega

-- All degrees at least c(k+1)+d are in the power. The capacity bound
-- rules out being short of two or more pure factors.
theorem regularity_upper {n a c d k : Nat} {e u f : Vec}
    (ha : 0 < a) (hc : 0 < c)
    (he : ∀ i, i < n → a ≤ e i ∧ e i ≤ c)
    (hcap : total n (capVec e) < d + 2*c)
    (hdeg : c*(k+1)+d ≤ total n f) :
    Mem n e u (c+d) (k+1) f := by
  let Q := total n (quotVec e f)
  have hepos : ∀ i, i < n → 0 < e i := fun i hi => by have h := (he i hi).1; omega
  have hdecomp := degree_decompose n e f
  have hweight := total_weight_upper (q := quotVec e f) (fun i hi => (he i hi).2)
  have hrem := total_mono (cap_bound (f := f) hepos)
  change total n (vmul e (quotVec e f)) ≤ c*Q at hweight
  by_cases hfull : k+1 ≤ Q
  · exact pure_mem hfull
  · have hkQ : Q = k := by
      by_cases hq : Q < k
      · have hh : c*(Q+1) ≤ c*k := Nat.mul_le_mul_left c (by omega)
        rw [Nat.mul_add, Nat.mul_one] at hh
        rw [Nat.mul_add, Nat.mul_one] at hdeg
        omega
      · omega
    have hsum : c+d ≤ total n (remVec e f) := by
      rw [hkQ] at hweight
      rw [Nat.mul_add, Nat.mul_one] at hdeg
      omega
    obtain ⟨g, hg, hgt⟩ := total_fill n (remVec e f) (c+d) hsum
    refine ⟨quotVec e f, [g], by change Q + 1 = k + 1; omega, ?_, ?_⟩
    · intro x hx
      simp at hx
      subst x
      exact Or.inr hgt
    · intro i hi
      have hh := hg i hi
      have h := Nat.mod_add_div (f i) (e i)
      simp [vadd, vmul, quotVec, prodVec, zero, remVec] at hh ⊢
      omega

-- No socle below the claimed degree. If all multipliers are too small
-- for extra factors, they must increase the floor count, forcing every
-- coordinate to be at its maximal remainder.
theorem socle_lower {n a r H k : Nat} {e u f : Vec}
    (ha : 0 < a) (hn : 0 < n)
    (he : ∀ i, i < n → a ≤ e i)
    (hu : total n u + 1 = a+r) (hH : a+r ≤ H)
    (hcap : a+r ≤ total n (capVec e)+1)
    (hs : Socle n e u H (k+1) f) : a*(k+1)+r ≤ total n f + 1 := by
  by_cases h : a*(k+1)+r ≤ total n f + 1
  · exact h
  · have hepos : ∀ i, i < n → 0 < e i := fun i hi => by have hh := he i hi; omega
    have hq : total n (quotVec e f) < k+1 := by
      by_cases hh : k+1 ≤ total n (quotVec e f)
      · exact False.elim (hs.1 (pure_mem hh))
      · omega
    have hstep : ∀ i, i<n → k+1 ≤ total n (quotVec e (vadd f (unit i))) := by
      intro i hi
      obtain ⟨q,L,hlen,hL,hfit⟩ := hs.2 i hi
      have hd : total n (vadd f (unit i)) = total n f+1 := by
        rw [total_add, total_unit, if_pos hi]
      cases L with
      | nil => exact pure_cert hepos hlen hfit
      | cons g L =>
        have hmin := all_extra_min he hu hH hlen hL hfit (by simp)
        omega
    have hrem : ∀ i, i<n → f i % e i + 1 = e i := by
      intro i hi
      have hh := hstep i hi
      rw [total_quot_step hi (hepos i hi)] at hh
      split at hh <;> omega
    have hqk : total n (quotVec e f) = k := by
      have hh := hstep 0 hn
      rw [total_quot_step hn (hepos 0 hn), if_pos (hrem 0 hn)] at hh
      omega
    have hcapEq : total n (remVec e f) = total n (capVec e) := by
      apply total_congr
      intro i hi
      have hh := hrem i hi
      simp [remVec, capVec]; omega
    have hw := total_weight_lower (q := quotVec e f) he
    rw [hqk] at hw
    have hdeg := degree_decompose n e f
    rw [hcapEq] at hdeg
    rw [Nat.mul_add, Nat.mul_one] at h
    omega

-- The floor count of a one-direction lift of a residue vector.
def liftVec (e u : Vec) (j k : Nat) : Vec := vadd (vmul e (scale k (unit j))) u

theorem lift_quot {n j k : Nat} {e u : Vec}
    (hj : j<n) (hu : ∀ i, i<n → u i < e i) :
    total n (quotVec e (liftVec e u j k)) = k := by
  calc
    _ = total n (scale k (unit j)) := by
      apply total_congr
      intro i hi
      have h := hu i hi
      simp only [quotVec, liftVec, vadd, vmul]
      apply Nat.div_eq_of_lt_le
      · rw [Nat.mul_comm (scale k (unit j) i)]; omega
      · have hh : e i * (scale k (unit j) i + 1) = e i * scale k (unit j) i + e i := by
          rw [Nat.mul_add, Nat.mul_one]
        rw [Nat.mul_comm (scale k (unit j) i + 1)]
        omega
    _ = _ := by rw [total_scale, total_unit, if_pos hj, Nat.mul_one]

theorem lift_degree {n j k : Nat} {e u : Vec} (hj : j<n) :
    total n (liftVec e u j k) = e j*k + total n u := by
  rw [liftVec, total_add]
  have hh : total n (vmul e (scale k (unit j))) = total n (scale (e j*k) (unit j)) := by
    apply total_congr
    intro i hi
    by_cases h : i=j
    · subst i; simp [vmul, scale, unit]
    · simp [vmul, scale, unit, h]
  rw [hh, total_scale, total_unit, if_pos hj, Nat.mul_one]

theorem low_witness {n a r H j k : Nat} {e u : Vec}
    (ha : 0 < a) (hj : j<n) (hej : e j=a)
    (he : ∀ i, i<n → a ≤ e i)
    (hu : ∀ i, i<n → u i < e i)
    (hdeg : total n u + 1 = a+r) (hH : a+r ≤ H) :
    Socle n e u H (k+1) (liftVec e u j k) ∧
      total n (liftVec e u j k) + 1 = a*(k+1)+r := by
  have hdegree := lift_degree (e := e) (u := u) (k := k) hj
  rw [hej] at hdegree
  have htarget : total n (liftVec e u j k) + 1 = a*(k+1)+r := by
    rw [Nat.mul_add, Nat.mul_one]; omega
  refine ⟨⟨?_, ?_⟩, htarget⟩
  · intro hm
    obtain ⟨q,L,hlen,hL,hf⟩ := hm
    cases L with
    | nil =>
      have hp := pure_cert (fun i hi => by have hh := he i hi; omega) hlen hf
      rw [lift_quot hj hu] at hp; omega
    | cons g L =>
      have hm := all_extra_min he hdeg hH hlen hL hf (by simp)
      omega
  · intro i hi
    refine ⟨scale k (unit j), [vadd u (unit i)], ?_, ?_, ?_⟩
    · simp [total_scale, total_unit, hi, hj]
    · intro g hg
      simp at hg
      subst g
      exact Or.inl ⟨i, hi, rfl⟩
    · intro l hl
      simp [liftVec, vadd, prodVec, zero, Nat.add_assoc]

-- A top monomial has no pure factors away from its distinguished
-- c-direction, and the low extras are excluded by one guarded coordinate.
theorem top_witness {n c d y z k : Nat} {e u t : Vec}
    (hz : z<n) (hy : y<n) (hyz : y≠z) (hez : e z=c)
    (ht : ∀ i, i<n → t i < e i)
    (hguard : t y < u y)
    (hdeg : total n t + 1 = c+d) :
    ¬ Mem n e u (c+d) (k+1) (liftVec e t z k) ∧
      total n (liftVec e t z k) + 1 = c*(k+1)+d := by
  have hd := lift_degree (e := e) (u := t) (k := k) hz
  rw [hez] at hd
  have htarget : total n (liftVec e t z k) + 1 = c*(k+1)+d := by
    rw [Nat.mul_add, Nat.mul_one]; omega
  refine ⟨?_, htarget⟩
  intro hm
  obtain ⟨q,L,hlen,hL,hf⟩ := hm
  have hqzero : ∀ i, i<n → i≠z → q i = 0 := by
    intro i hi hne
    have hh := hf i hi
    have ht' := ht i hi
    simp [liftVec, vadd, vmul, scale, unit, hne] at hh
    exact quotient_pos (e i) (q i) (t i) (by omega) (by omega) ht'
  have hhigh : ∀ g ∈ L, total n g = c+d := by
    intro g hg
    rcases hL g hg with ⟨i, hi, rfl⟩ | h
    · have hcontain := prod_contains (n := n) hg y hy
      have hh := hf y hy
      simp [liftVec, vadd, vmul, scale, unit, hyz] at hh
      simp [vadd] at hcontain
      omega
    · exact h
  have hqweight : total n (vmul e q) = c*total n q := by
    rw [← total_scale]
    apply total_congr
    intro i hi
    by_cases h : i=z
    · subst i; simp [vmul, scale, hez]
    · simp [vmul, scale, hqzero i hi h]
  have hs := total_mono hf
  rw [total_add, hqweight] at hs
  cases L with
  | nil =>
    simp at hlen
    have hle : total n q ≤ total n (quotVec e (liftVec e t z k)) :=
      pure_only_bound (fun i hi => by have hh := ht i hi; omega) (by
        intro i hi; simpa [vadd, prodVec, zero] using hf i hi)
    rw [lift_quot hz ht] at hle; omega
  | cons g L =>
    have hp := list_degree_lower (a := c) (r := d) (fun x hx => by rw [hhigh x hx]; exact Nat.le_refl _)
    have hdl : d ≤ d*(g::L).length := by
      simpa using Nat.mul_le_mul_left d (show 1 ≤ (g::L).length by simp)
    rw [Nat.add_mul] at hp
    rw [← hlen, Nat.mul_add] at htarget
    omega

-- The exact universal exponent-vector realization theorem. In the intended
-- ring, the least socle degree is v and the top standard degree plus one
-- is reg of the ideal (Artinian quotient). The bridge is stated in the paper.
theorem exact_realization {n a c d r y z j : Nat} {e u t : Vec}
    (ha : 0<a) (hc : 0<c)
    (hj : j<n) (hy : y<n) (hz : z<n) (hyz : y≠z)
    (hej : e j=a) (hez : e z=c)
    (he : ∀ i, i<n → a≤e i ∧ e i≤c)
    (hu : ∀ i, i<n → u i<e i) (ht : ∀ i, i<n → t i<e i)
    (hguard : t y<u y)
    (hlo : total n u+1=a+r) (hhi : total n t+1=c+d)
    (hH : a+r≤c+d)
    (hcaplo : a+r≤total n (capVec e)+1)
    (hcaphi : total n (capVec e)<d+2*c) :
    ∀ k : Nat,
      (∀ f, Socle n e u (c+d) (k+1) f → a*(k+1)+r≤total n f+1) ∧
      (∃ f, Socle n e u (c+d) (k+1) f ∧ total n f+1=a*(k+1)+r) ∧
      (∀ f, c*(k+1)+d≤total n f → Mem n e u (c+d) (k+1) f) ∧
      (∃ f, ¬ Mem n e u (c+d) (k+1) f ∧ total n f+1=c*(k+1)+d) := by
  intro k
  exact ⟨fun f hs => socle_lower ha (by omega) (fun i hi => (he i hi).1) hlo hH hcaplo hs,
    ⟨liftVec e u j k, low_witness ha hj hej (fun i hi => (he i hi).1) hu hlo hH⟩,
    fun f hf => regularity_upper ha hc he hcaphi hf,
    ⟨liftVec e t z k, top_witness hz hy hyz hez ht hguard hhi⟩⟩

-- Fill two residue vectors with different values at a guard coordinate.
theorem guarded_fill {n y A B : Nat} {e : Vec}
    (hy : y<n) (he : ∀ i, i<n → 0<e i) (hey : 2≤e y)
    (hAlo : e y-1≤A) (hAhi : A≤total n (capVec e))
    (hB : B+1≤total n (capVec e)) :
    ∃ u t : Vec, (∀ i, i<n → u i<e i) ∧ (∀ i, i<n → t i<e i) ∧
      t y<u y ∧ total n u=A ∧ total n t=B := by
  let rest : Vec := fun i => if i=y then 0 else capVec e i
  have hsplit : total n (capVec e) = (e y-1)+total n rest := by
    calc
      _ = total n (vadd (scale (e y-1) (unit y)) rest) := by
        apply total_congr
        intro i hi
        by_cases h : i=y
        · subst i; simp [vadd, scale, unit, rest, capVec]
        · simp [vadd, scale, unit, rest, h]
      _ = _ := by rw [total_add, total_scale, total_unit, if_pos hy, Nat.mul_one]
  obtain ⟨v,hv,hvdeg⟩ := total_fill n rest (A-(e y-1)) (by omega)
  let u := vadd (scale (e y-1) (unit y)) v
  have huv : u y=e y-1 := by
    have hh := hv y hy
    simp [rest] at hh
    simp [u, vadd, scale, unit, hh]
  have hudeg : total n u=A := by
    simp only [u, total_add, total_scale, total_unit, if_pos hy, Nat.mul_one, hvdeg]
    omega
  let capT : Vec := fun i => if i=y then e y-2 else capVec e i
  have hT : total n (capVec e)=total n capT+1 := by
    calc
      _ = total n (vadd capT (unit y)) := by
        apply total_congr
        intro i hi
        by_cases h : i=y
        · subst i; simp [vadd, capT, capVec, unit]; omega
        · simp [vadd, capT, unit, h]
      _ = _ := by rw [total_add, total_unit, if_pos hy]
  obtain ⟨t,ht,htdeg⟩ := total_fill n capT B (by omega)
  refine ⟨u,t,?_,?_,?_,hudeg,htdeg⟩
  · intro i hi
    by_cases h : i=y
    · subst i; omega
    · have hh := hv i hi
      have hp := he i hi
      simp [rest, capVec, h] at hh
      simp [u, vadd, scale, unit, h]; omega
  · intro i hi
    have hh := ht i hi
    have hp := he i hi
    by_cases h : i=y
    · subst i; simp [capT] at hh; omega
    · simp [capT, capVec, h] at hh; omega
  · have hh := ht y hy
    simp [capT] at hh; omega

def one : Vec := fun _ => 1
@[simp] theorem total_one (n : Nat) : total n one=n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [total, one, ih]

theorem residue_capacity_a {a c d : Nat} (ha : 2≤a) (hac : a≤c) :
    ∃ n y z j : Nat, ∃ e : Vec,
      j<n ∧ y<n ∧ z<n ∧ y≠z ∧ e j=a ∧ e z=c ∧ e y=a ∧
      (∀ i, i<n → a≤e i ∧ e i≤c) ∧
      c+d≤total n (capVec e) ∧ total n (capVec e)<d+2*c := by
  let h := a-1
  let q := d/h
  let n := q+2
  let e : Vec := fun i => if i=1 then c else a
  have hh : 0<h := by dsimp [h]; omega
  have hd := Nat.mod_add_div d h
  have hr := Nat.mod_lt d hh
  change d % h + h*q=d at hd
  have hc : total n (capVec e) = (a-1)*n+(c-a) := by
    calc
      _ = total n (vadd (scale (a-1) one) (scale (c-a) (unit 1))) := by
        apply total_congr
        intro i hi
        by_cases h1 : i=1
        · subst i; simp [capVec,e,vadd,scale,one,unit]; omega
        · simp [capVec,e,vadd,scale,one,unit,h1]
      _ = _ := by rw [total_add,total_scale,total_one,total_scale,total_unit,if_pos (show 1<n from Nat.succ_lt_succ (Nat.zero_lt_succ q)),Nat.mul_one]
  have hcap : total n (capVec e)=h*q+c+a-2 := by
    rw [hc]
    change h*(q+2)+(c-a)=h*q+c+a-2
    rw [Nat.mul_add]
    dsimp [h] at *
    omega
  refine ⟨n,0,1,0,e,?_,?_,?_,by decide,by simp [e],by simp [e],by simp [e],?_,?_,?_⟩
  · exact Nat.zero_lt_succ (q+1)
  · exact Nat.zero_lt_succ (q+1)
  · exact Nat.succ_lt_succ (Nat.zero_lt_succ q)
  · intro i hi; by_cases h1 : i=1 <;> simp [e,h1,hac]
  · omega
  · omega

theorem residue_capacity_one {c d : Nat} (hc : 2≤c) :
    ∃ n y z j : Nat, ∃ e : Vec,
      j<n ∧ y<n ∧ z<n ∧ y≠z ∧ e j=1 ∧ e z=c ∧ e y=2 ∧
      (∀ i, i<n → 1≤e i ∧ e i≤c) ∧
      c+d≤total n (capVec e) ∧ total n (capVec e)<d+2*c := by
  let n := d+3
  let e : Vec := fun i => if i=0 then 1 else if i=2 then c else 2
  have hn0 : 0<n := by dsimp [n]; omega
  have hn2 : 2<n := by dsimp [n]; omega
  let v : Vec := fun i => if i=0 then 0 else 1
  have hv : total n v+1=n := by
    have hh : total n (vadd v (unit 0))=total n one := by
      apply total_congr
      intro i hi
      by_cases h : i=0
      · subst i; simp [vadd,v,unit,one]
      · simp [vadd,v,unit,one,h]
    rw [total_add,total_unit,if_pos hn0,total_one] at hh
    exact hh
  have hcap : total n (capVec e)=total n v+(c-2) := by
    calc
      _ = total n (vadd v (scale (c-2) (unit 2))) := by
        apply total_congr
        intro i hi
        by_cases h0 : i=0
        · subst i; simp [capVec,e,vadd,v,scale,unit]
        · by_cases h2 : i=2
          · subst i; simp [capVec,e,vadd,v,scale,unit]; omega
          · simp [capVec,e,vadd,v,scale,unit,h0,h2]
      _ = _ := by rw [total_add,total_scale,total_unit,if_pos hn2,Nat.mul_one]
  refine ⟨n,1,2,0,e,hn0,by omega,hn2,by decide,by simp [e],by simp [e],by simp [e],?_,?_,?_⟩
  · intro i hi
    by_cases h0 : i=0
    · simp [e,h0]; omega
    · by_cases h2 : i=2 <;> simp [e,h0,h2] <;> omega
  · have hN : n=d+3 := rfl; omega
  · have hN : n=d+3 := rfl; omega

-- All parameters in the advertised constructive range have an actual
-- finite exponent model; no assumed existence of residues is hidden.
theorem exists_exact_model (a c d r : Nat)
    (ha : 1≤a) (hc : 2≤c) (hac : a≤c) (hr : a+r≤c+d)
    (hone : a=1 → 1≤r) :
    ∃ n : Nat, ∃ e u : Vec,
      (∀ i, i<n → 1≤e i) ∧
      (∀ k : Nat,
        (∀ f, Socle n e u (c+d) (k+1) f → a*(k+1)+r≤total n f+1) ∧
        (∃ f, Socle n e u (c+d) (k+1) f ∧ total n f+1=a*(k+1)+r) ∧
        (∀ f, c*(k+1)+d≤total n f → Mem n e u (c+d) (k+1) f) ∧
        (∃ f, ¬ Mem n e u (c+d) (k+1) f ∧ total n f+1=c*(k+1)+d)) := by
  have hparams : ∃ n y z j : Nat, ∃ e : Vec,
      j<n ∧ y<n ∧ z<n ∧ y≠z ∧ e j=a ∧ e z=c ∧ 2≤e y ∧ e y≤a+r ∧
      (∀ i, i<n → a≤e i ∧ e i≤c) ∧
      c+d≤total n (capVec e) ∧ total n (capVec e)<d+2*c := by
    by_cases h : a=1
    · obtain ⟨n,y,z,j,e,hj,hy,hz,hyz,hej,hez,hey,he,hl,hh⟩ := residue_capacity_one (d:=d) hc
      subst a
      exact ⟨n,y,z,j,e,hj,hy,hz,hyz,hej,hez,by omega,by have hr' := hone rfl; omega,he,hl,hh⟩
    · obtain ⟨n,y,z,j,e,hj,hy,hz,hyz,hej,hez,hey,he,hl,hh⟩ := residue_capacity_a (d:=d) (show 2≤a by omega) hac
      exact ⟨n,y,z,j,e,hj,hy,hz,hyz,hej,hez,by omega,by omega,he,hl,hh⟩
  obtain ⟨n,y,z,j,e,hj,hy,hz,hyz,hej,hez,hey,heyhi,he,hl,hh⟩ := hparams
  obtain ⟨u,t,hu,ht,hguard,hudeg,htdeg⟩ := guarded_fill (e:=e) (A:=a+r-1) (B:=c+d-1) hy
    (fun i hi => by have h := (he i hi).1; omega) hey (by omega) (by omega) (by omega)
  exact ⟨n,e,u,fun i hi => by have h := (he i hi).1; omega,
    exact_realization (show 0<a by omega) (show 0<c by omega) hj hy hz hyz hej hez he hu ht hguard
      (by omega) (by omega) hr (by omega) hh⟩

#print axioms total_fill
#print axioms all_extra_min
#print axioms regularity_upper
#print axioms socle_lower
#print axioms low_witness
#print axioms top_witness
#print axioms exact_realization
#print axioms guarded_fill
#print axioms residue_capacity_a
#print axioms residue_capacity_one
#print axioms exists_exact_model

end VRealize
