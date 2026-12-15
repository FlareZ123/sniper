import Std

/- Integer recurrence certificate for the no-consecutive-zero lemma.
The only prime hypothesis is Euclid's prime divisor property. -/
namespace CoefficientGap146

def PrimeMod (p : Int) : Prop := 2 < p ∧ ∀ a b : Int, p ∣ a*b → p ∣ a ∨ p ∣ b

theorem not_dvd_small (p a : Int) (_hp : 0 < p) (ha : a ≠ 0)
    (hl : -p < a) (hu : a < p) : ¬ p ∣ a := by
  intro h
  by_cases hpos : 0 < a
  · have := Int.le_of_dvd hpos h
    omega
  · have hn : p ∣ -a := Int.dvd_neg.mpr h
    have := Int.le_of_dvd (show 0 < -a by omega) hn
    omega

def prev (c : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => c n

def residual (t s : Int) (c : Nat → Int) (k : Nat) : Int :=
  ((k : Int)+1)*c (k+1) - (t-s)*c k - ((k : Int)-1-(t+s))*prev c k

def recMod (p t s : Int) (c : Nat → Int) : Prop := ∀ k, p ∣ residual t s c k

theorem step_back (p t s : Int) (c : Nat → Int) (hp : PrimeMod p)
    (hr : recMod p t s c) (k : Nat) (ha : p ∣ c (k+1)) (hb : p ∣ c (k+2))
    (hf : ¬ p ∣ (k : Int)-(t+s)) : p ∣ c k := by
  have h1 := Int.dvd_mul_of_dvd_right (b := ((k : Int)+2)) hb
  have h2 := Int.dvd_mul_of_dvd_right (b := t-s) ha
  have h3 := Int.dvd_sub (Int.dvd_sub h1 h2) (hr (k+1))
  have he : ((k : Int)+2)*c (k+2) - (t-s)*c (k+1) - residual t s c (k+1) = ((k : Int)-(t+s))*c k := by
    simp [residual,prev,Int.natCast_add]; grind
  rw [he] at h3
  exact (hp.2 _ _ h3).resolve_left hf

theorem step_forward (p t s : Int) (c : Nat → Int) (hp : PrimeMod p)
    (hr : recMod p t s c) (k : Nat) (ha : p ∣ c k) (hb : p ∣ c (k+1))
    (hf : ¬ p ∣ (k : Int)+2) : p ∣ c (k+2) := by
  have h1 := Int.dvd_mul_of_dvd_right (b := t-s) hb
  have h2 := Int.dvd_mul_of_dvd_right (b := ((k : Int)-(t+s))) ha
  have h3 := Int.dvd_add (Int.dvd_add (hr (k+1)) h1) h2
  have he : residual t s c (k+1) + (t-s)*c (k+1) + ((k : Int)-(t+s))*c k = ((k : Int)+2)*c (k+2) := by
    simp [residual,prev,Int.natCast_add]; grind
  rw [he] at h3
  exact (hp.2 _ _ h3).resolve_left hf

def psum (c : Nat → Int) : Nat → Int
  | 0 => c 0
  | n+1 => psum c n + c (n+1)

theorem prefix_residual (t s : Int) (c : Nat → Int) (n : Nat) :
    psum (residual t s c) n = 2*s*psum c n + ((n : Int)-(t+s))*c n + ((n : Int)+1)*c (n+1) := by
  induction n with
  | zero => simp [psum,residual,prev]; grind
  | succ n ih =>
    simp [psum,ih,residual,prev,Int.natCast_add]; grind

theorem prefix_dvd (p : Int) (c : Nat → Int) (h : ∀ k, p ∣ c k) (n : Nat) : p ∣ psum c n := by
  induction n with
  | zero => exact h 0
  | succ n ih => exact Int.dvd_add ih (h (n+1))

def quotient (c : Nat → Int) (k : Nat) := -psum c k

theorem quotient_relation (c : Nat → Int) (k : Nat) :
    prev (quotient c) k - quotient c k = c k := by
  cases k with
  | zero => simp [prev,quotient,psum]
  | succ n => simp [prev,quotient,psum]; omega

theorem residual_quotient (t s : Int) (c : Nat → Int) (k : Nat) :
    residual t s c k = prev (residual t (s-1) (quotient c)) k - residual t (s-1) (quotient c) k := by
  cases k with
  | zero => simp [residual,prev,quotient,psum]; grind
  | succ n =>
    cases n with
    | zero => simp [residual,prev,quotient,psum]; grind
    | succ n => simp [residual,prev,quotient,psum,Int.natCast_add]; grind

theorem quotient_rec (p t s : Int) (c : Nat → Int) (hr : recMod p t s c) :
    recMod p t (s-1) (quotient c) := by
  intro k
  induction k with
  | zero =>
    have h := hr 0
    rw [residual_quotient] at h
    simpa [prev,Int.dvd_neg] using h
  | succ n ih =>
    have h := hr (n+1)
    rw [residual_quotient] at h
    have h' := Int.dvd_sub ih h
    simp only [prev] at h'
    have he : residual t (s-1) (quotient c) n - (residual t (s-1) (quotient c) n - residual t (s-1) (quotient c) (n+1)) = residual t (s-1) (quotient c) (n+1) := by omega
    rwa [he] at h'

def support (p : Int) (c : Nat → Int) (a : Nat) : Prop := ∀ k, a < k → p ∣ c k

theorem support_prefix (p t s : Int) (c : Nat → Int) (hp : PrimeMod p)
    (hs : 0 < s) (hsp : s < p) (hr : recMod p t s c) (a : Nat) (hc : support p c a) : p ∣ psum c a := by
  have h0 := prefix_dvd p (residual t s c) hr (a+1)
  rw [prefix_residual] at h0
  have h1 := Int.dvd_mul_of_dvd_right (b := ((a+1 : Nat) : Int)-(t+s)) (hc (a+1) (by omega))
  have h2 := Int.dvd_mul_of_dvd_right (b := ((a+1 : Nat) : Int)+1) (hc (a+1+1) (by omega))
  have h3 := Int.dvd_sub (Int.dvd_sub h0 h2) h1
  have he : 2*s*psum c (a+1) + (((a+1 : Nat) : Int)-(t+s))*c (a+1) + (((a+1 : Nat) : Int)+1)*c (a+1+1) - (((a+1 : Nat) : Int)+1)*c (a+1+1) - (((a+1 : Nat) : Int)-(t+s))*c (a+1) = 2*s*psum c (a+1) := by omega
  rw [he] at h3
  have hn2 := not_dvd_small p 2 (by have := hp.1; omega) (by decide) (by have := hp.1; omega) hp.1
  have hns := not_dvd_small p s (by have := hp.1; omega) (by omega) (by omega) hsp
  have hn : ¬ p ∣ 2*s := by
    intro h
    exact (hp.2 2 s h).elim hn2 hns
  have hh := (hp.2 _ _ h3).resolve_left hn
  have hj := Int.dvd_sub hh (hc (a+1) (by omega))
  simpa [psum] using hj

theorem prefix_above (p : Int) (c : Nat → Int) (a : Nat) (hc : support p c a)
    (ha : p ∣ psum c a) (k : Nat) (hk : a ≤ k) : p ∣ psum c k := by
  induction k with
  | zero =>
    have e : a=0 := by omega
    simpa [e] using ha
  | succ n ih =>
    by_cases h : a = n+1
    · simpa [h] using ha
    · exact Int.dvd_add (ih (by omega)) (hc (n+1) (by omega))

-- A nonzero coefficient solution cannot be supported in degree below s.
theorem low_degree_impossible (p : Int) (a : Nat) (hp : PrimeMod p) :
    ∀ (t s : Int) (c : Nat → Int), (a : Int) < s → s < p → recMod p t s c → support p c a → ∀ k, p ∣ c k := by
  induction a with
  | zero =>
    intro t s c hs hsp hr hc k
    have h0 := support_prefix p t s c hp (by omega) hsp hr 0 hc
    cases k with
    | zero => exact h0
    | succ n => exact hc (n+1) (by omega)
  | succ a ih =>
    intro t s c hs hsp hr hc k
    have h0 := support_prefix p t s c hp (by omega) hsp hr (a+1) hc
    have hq : support p (quotient c) a := by
      intro n hn
      exact Int.dvd_neg.mpr (prefix_above p c (a+1) hc h0 n (by omega))
    have hqall := ih t (s-1) (quotient c) (by omega) (by omega) (quotient_rec p t s c hr) hq
    have hprev : p ∣ prev (quotient c) k := by cases k <;> simp [prev,hqall]
    rw [← quotient_relation c k]
    exact Int.dvd_sub hprev (hqall k)


theorem backward_pair (p t s : Int) (c : Nat → Int) (hp : PrimeMod p)
    (hr : recMod p t s c) (k l : Nat) (hl : l ≤ k)
    (hf : ∀ j : Nat, l ≤ j → j < k → ¬ p ∣ (j : Int)-(t+s))
    (ha : p ∣ c k) (hb : p ∣ c (k+1)) : p ∣ c l ∧ p ∣ c (l+1) := by
  induction k with
  | zero =>
    have he : l=0 := by omega
    simpa [he] using And.intro ha hb
  | succ k ih =>
    by_cases h : l=k+1
    · simpa [h] using And.intro ha hb
    · have hkl : l ≤ k := by omega
      have hc := step_back p t s c hp hr k ha hb (hf k hkl (by omega))
      exact ih hkl (fun j hjl hjk => hf j hjl (by omega)) hc ha

theorem forward_pair (p t s : Int) (c : Nat → Int) (hp : PrimeMod p)
    (hr : recMod p t s c) (k l : Nat) (hl : k ≤ l)
    (hf : ∀ j : Nat, k ≤ j → j < l → ¬ p ∣ (j : Int)+2)
    (ha : p ∣ c k) (hb : p ∣ c (k+1)) : p ∣ c l ∧ p ∣ c (l+1) := by
  induction l with
  | zero =>
    have he : k=0 := by omega
    simpa [he] using And.intro ha hb
  | succ l ih =>
    by_cases h : k=l+1
    · simpa [h] using And.intro ha hb
    · have hkl : k ≤ l := by omega
      obtain ⟨h0,h1⟩ := ih hkl (fun j hjk hjl => hf j hjk (by omega))
      exact ⟨h1, step_forward p t s c hp hr l h0 h1 (hf l hkl (by omega))⟩

theorem truncate_rec (p t s : Int) (c : Nat → Int) (hr : recMod p t s c)
    (a : Nat) (hd : t+s = p + (a : Int)) (ha : p ∣ c (a+1)) :
    recMod p t s (fun k => if k ≤ a then c k else 0) := by
  intro k
  by_cases hk : k < a
  · have h0 : k ≤ a := by omega
    have h1 : k+1 ≤ a := by omega
    cases k with
    | zero => simpa [residual,prev,h0,h1] using hr 0
    | succ k =>
      have h2 : k ≤ a := by omega
      simpa [residual,prev,h0,h1,h2] using hr (k+1)
  · by_cases he : k=a
    · subst k
      have h0 : ¬ a+1 ≤ a := by omega
      have h1 := Int.dvd_mul_of_dvd_right (b := ((a : Int)+1)) ha
      have h2 := Int.dvd_sub (hr a) h1
      cases a with
      | zero =>
        simp [residual,prev,h0] at h2 ⊢
        have hE : c 1 - (t-s)*c 0 - c 1 = -((t-s)*c 0) := by omega
        rw [hE,Int.dvd_neg] at h2
        exact h2
      | succ a =>
        have h3 : a ≤ a+1 := by omega
        simp [residual,prev,h0,h3] at h2 ⊢
        have hE : ((a : Int)+1+1)*c (a+1+1) - (t-s)*c (a+1) - ((a : Int)-(t+s))*c a - ((a : Int)+1+1)*c (a+1+1) = -((t-s)*c (a+1)) - ((a : Int)-(t+s))*c a := by omega
        rw [hE] at h2
        exact h2
    · by_cases he2 : k=a+1
      · subst k
        have h0 : ¬ a+1 ≤ a := by omega
        have h1 : ¬ a+1+1 ≤ a := by omega
        simp [residual,prev,h0,h1,hd,Int.natCast_add]
        have h : p ∣ p*c a := Int.dvd_mul_right p (c a)
        have e : (a : Int) - (p+(a : Int)) = -p := by omega
        rw [e,Int.neg_mul,Int.dvd_neg]
        exact h
      · cases k with
        | zero => omega
        | succ k =>
          have h0 : ¬ k ≤ a := by omega
          have h1 : ¬ k+1 ≤ a := by omega
          have h2 : ¬ k+1+1 ≤ a := by omega
          simp [residual,prev,h0,h1,h2]

-- Full no-gap result for any coefficient sequence satisfying the differential
-- recurrence and the nonzero endpoint coefficients.
theorem no_consecutive_zero (p t s : Int) (c : Nat → Int) (d k : Nat)
    (hp : PrimeMod p) (_ht0 : 0 ≤ t) (htp : t < p) (_hs0 : 0 ≤ s) (hsp : s < p)
    (hd : (d : Int) = t+s) (hr : recMod p t s c) (hk : k<d)
    (hfirst : ¬ p ∣ c 0) (hlast : ¬ p ∣ c d) : ¬ (p ∣ c k ∧ p ∣ c (k+1)) := by
  rintro ⟨ha,hb⟩
  have hp0 : 0 < p := by have := hp.1; omega
  by_cases hdp : (d : Int) < p
  · have hh := backward_pair p t s c hp hr k 0 (by omega)
      (fun j _ hj => not_dvd_small p ((j : Int)-(t+s)) hp0 (by omega) (by omega) (by omega)) ha hb
    exact hfirst hh.1
  · have had : 0 ≤ (d : Int)-p := by omega
    let a := ((d : Int)-p).toNat
    have he : (a : Int) = (d : Int)-p := Int.toNat_of_nonneg had
    have hda : t+s = p+(a : Int) := by omega
    by_cases hlow : k ≤ a
    · have hf : ∀ j : Nat, 0 ≤ j → j < k → ¬ p ∣ (j : Int)-(t+s) := by
        intro j _ hj hdiv
        have hshift := Int.dvd_add hdiv (Int.dvd_refl p)
        have hnd := not_dvd_small p ((j : Int)-(a : Int)) hp0 (by omega) (by omega) (by omega)
        apply hnd
        have hE : (j : Int)-(t+s)+p = (j : Int)-(a : Int) := by omega
        rwa [hE] at hshift
      exact hfirst (backward_pair p t s c hp hr k 0 (by omega) hf ha hb).1
    · by_cases hhigh : p-1 ≤ (k : Int)
      · have hkd : k ≤ d-1 := by omega
        have hf : ∀ j : Nat, k ≤ j → j < d-1 → ¬ p ∣ (j : Int)+2 := by
          intro j hjk hjd hdiv
          have hshift := Int.dvd_sub hdiv (Int.dvd_refl p)
          exact not_dvd_small p ((j : Int)+2-p) hp0 (by omega) (by omega) (by omega) hshift
        have hpair := forward_pair p t s c hp hr k (d-1) hkd hf ha hb
        have hh : d-1+1=d := by omega
        exact hlast (hh ▸ hpair.2)
      · have hka : a+1 ≤ k := by omega
        have hf : ∀ j : Nat, a+1 ≤ j → j < k → ¬ p ∣ (j : Int)-(t+s) := by
          intro j hja hjk
          exact not_dvd_small p ((j : Int)-(t+s)) hp0 (by omega) (by omega) (by omega)
        have hc := (backward_pair p t s c hp hr k (a+1) hka hf ha hb).1
        let u : Nat → Int := fun n => if n ≤ a then c n else 0
        have hru : recMod p t s u := truncate_rec p t s c hr a hda hc
        have hsu : support p u a := by intro n hn; simp [u,show ¬ n ≤ a by omega]
        have hall := low_degree_impossible p a hp t s u (by omega) hsp hru hsu
        exact hfirst (by simpa [u] using hall 0)

-- Coefficients computed by multiplying the linear factors, not by using an
-- assumed recurrence or by a finite numerical check.
def mulLin (b : Int) (c : Nat → Int) (k : Nat) := c k + b*prev c k

theorem residual_mul_plus (t s : Int) (c : Nat → Int) (k : Nat) :
    residual (t+1) s (mulLin 1 c) k = residual t s c k + prev (residual t s c) k := by
  cases k with
  | zero => simp [residual,prev,mulLin]; grind
  | succ k =>
    cases k with
    | zero => simp [residual,prev,mulLin]; grind
    | succ k => simp [residual,prev,mulLin,Int.natCast_add]; grind

theorem residual_mul_minus (t s : Int) (c : Nat → Int) (k : Nat) :
    residual t (s+1) (mulLin (-1) c) k = residual t s c k - prev (residual t s c) k := by
  cases k with
  | zero => simp [residual,prev,mulLin]; grind
  | succ k =>
    cases k with
    | zero => simp [residual,prev,mulLin]; grind
    | succ k => simp [residual,prev,mulLin,Int.natCast_add]; grind

def plusCoeff : Nat → Nat → Int
  | 0 => fun k => if k=0 then 1 else 0
  | t+1 => mulLin 1 (plusCoeff t)

def coeff (t : Nat) : Nat → Nat → Int
  | 0 => plusCoeff t
  | s+1 => mulLin (-1) (coeff t s)

theorem plusCoeff_residual (t k : Nat) : residual (t : Int) 0 (plusCoeff t) k = 0 := by
  induction t generalizing k with
  | zero =>
    cases k with
    | zero => simp [plusCoeff,residual,prev]
    | succ k => cases k <;> simp [plusCoeff,residual,prev]
  | succ t ih =>
    simp [plusCoeff,Int.natCast_add,residual_mul_plus,ih]
    cases k <;> simp [prev,ih]

theorem coeff_residual (t s k : Nat) : residual (t : Int) (s : Int) (coeff t s) k = 0 := by
  induction s generalizing k with
  | zero => exact plusCoeff_residual t k
  | succ s ih =>
    simp [coeff,Int.natCast_add,residual_mul_minus,ih]
    cases k <;> simp [prev,ih]

theorem plusCoeff_const (t : Nat) : plusCoeff t 0 = 1 := by
  induction t with
  | zero => rfl
  | succ t ih => simp [plusCoeff,mulLin,prev,ih]

theorem coeff_const (t s : Nat) : coeff t s 0 = 1 := by
  induction s with
  | zero => exact plusCoeff_const t
  | succ s ih => simp [coeff,mulLin,prev,ih]

theorem plusCoeff_support (t k : Nat) (h : t < k) : plusCoeff t k = 0 := by
  induction t generalizing k with
  | zero => simp [plusCoeff,show k ≠ 0 by omega]
  | succ t ih =>
    cases k with
    | zero => omega
    | succ k => simp [plusCoeff,mulLin,prev,ih k (by omega),ih (k+1) (by omega)]

theorem coeff_support (t s k : Nat) (h : t+s < k) : coeff t s k = 0 := by
  induction s generalizing k with
  | zero => exact plusCoeff_support t k (by omega)
  | succ s ih =>
    cases k with
    | zero => omega
    | succ k => simp [coeff,mulLin,prev,ih k (by omega),ih (k+1) (by omega)]

theorem plusCoeff_top (t : Nat) : plusCoeff t t = 1 := by
  induction t with
  | zero => rfl
  | succ t ih => simp [plusCoeff,mulLin,prev,plusCoeff_support t (t+1) (by omega),ih]

theorem coeff_top_unit (t s : Nat) : coeff t s (t+s) = 1 ∨ coeff t s (t+s) = -1 := by
  induction s with
  | zero => exact Or.inl (plusCoeff_top t)
  | succ s ih =>
    have he : t+(s+1)=t+s+1 := by omega
    rw [he]
    simp [coeff,mulLin,prev,coeff_support t s (t+s+1) (by omega)]
    rcases ih with h | h <;> simp [h]

-- Fully quantified coefficient assertion for (1+z)^t (1-z)^s.
theorem polynomial_no_consecutive_zero (p : Int) (t s k : Nat) (hp : PrimeMod p)
    (htp : (t : Int) < p) (hsp : (s : Int) < p) (hk : k < t+s) :
    ¬ (p ∣ coeff t s k ∧ p ∣ coeff t s (k+1)) := by
  apply no_consecutive_zero p (t : Int) (s : Int) (coeff t s) (t+s) k hp
  · omega
  · exact htp
  · omega
  · exact hsp
  · simp
  · intro j; rw [coeff_residual]; exact Int.dvd_zero p
  · exact hk
  · rw [coeff_const]; exact not_dvd_small p 1 (by have := hp.1; omega) (by decide) (by have := hp.1; omega) (by have := hp.1; omega)
  · rcases coeff_top_unit t s with h | h <;> rw [h] <;> apply not_dvd_small <;> have := hp.1 <;> omega


#print axioms coeff_residual
#print axioms polynomial_no_consecutive_zero
#print axioms step_back
#print axioms step_forward
#print axioms prefix_residual
#print axioms residual_quotient
#print axioms low_degree_impossible
#print axioms truncate_rec
#print axioms no_consecutive_zero
end CoefficientGap146
