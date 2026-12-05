import Std

/-! Independent algebraic core of the truncated wedge proof.
    Finite coefficient lists, arbitrary field; no Mathlib or external axioms. -/
namespace WedgeSeparationAgent20
open Lean.Grind

variable {K : Type} [Field K]

theorem zero_add_local (x : K) : 0 + x = x := by rw [Semiring.add_comm,Semiring.add_zero]

abbrev Series (K : Type) := Nat → K

def below (p : Series K) (a : Nat) : Prop := ∀ n, n < a → p n = 0

def sadd (p q : Series K) : Series K := fun n => p n + q n

def sscale (c : K) (p : Series K) : Series K := fun n => c * p n

def constant (c : K) : Series K := fun n => if n = 0 then c else 0

def lin (c : K) (p : Series K) : Series K :=
  fun n => c * p n + match n with | 0 => 0 | n+1 => p n

def horner (p : List K) (c : K) : Series K :=
  match p with
  | [] => fun _ => 0
  | a :: ps => sadd (constant a) (lin c (horner ps c))

def padd : List K → List K → List K
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::padd p q

def pscale (c : K) (p : List K) : List K := p.map (fun x => c*x)

def pmulLin (c : K) (p : List K) : List K := padd (pscale c p) (0::p)

def pmulFactors : List K → List K → List K
  | [], p => p
  | b::bs, p => pmulLin b (pmulFactors bs p)

def smulFactors : List K → Series K → Series K
  | [], p => p
  | b::bs, p => lin b (smulFactors bs p)

-- Translation is compatible with literal coefficient-list arithmetic.
theorem lin_add (b : K) (p q : Series K) :
    lin b (sadd p q) = sadd (lin b p) (lin b q) := by
  funext n
  cases n <;> simp [lin,sadd,Semiring.left_distrib] <;> grind

theorem lin_scale (b c : K) (p : Series K) :
    lin b (sscale c p) = sscale c (lin b p) := by
  funext n
  cases n <;> simp [lin,sscale] <;> grind

theorem horner_add (p q : List K) (c : K) :
    horner (padd p q) c = sadd (horner p c) (horner q c) := by
  induction p generalizing q with
  | nil => funext n; simp [padd,horner,sadd,zero_add_local]
  | cons a ps ih =>
    cases q with
    | nil => funext n; simp [padd,horner,sadd,Semiring.add_zero]
    | cons b qs =>
      simp only [padd,horner,ih,lin_add]
      funext n
      cases n <;> simp [sadd,constant] <;> grind

theorem horner_scale (p : List K) (b c : K) :
    horner (pscale b p) c = sscale b (horner p c) := by
  induction p with
  | nil => funext n; simp [pscale,horner,sscale,Semiring.mul_zero]
  | cons a ps ih =>
    simp only [pscale,List.map_cons,horner,show horner (List.map (fun x => b*x) ps) c = sscale b (horner ps c) from ih,lin_scale]
    funext n
    cases n <;> simp [sadd,sscale,constant] <;> grind

theorem horner_mulLin (p : List K) (b c : K) :
    horner (pmulLin b p) c = lin (b+c) (horner p c) := by
  rw [pmulLin,horner_add,horner_scale]
  funext n
  cases n <;> simp [horner,sadd,sscale,constant,lin] <;> grind

theorem horner_mulFactors (bs p : List K) (c : K) :
    horner (pmulFactors bs p) c = smulFactors (bs.map (fun b => b+c)) (horner p c) := by
  induction bs with
  | nil => rfl
  | cons b bs ih => simp [pmulFactors,smulFactors,horner_mulLin,ih]

-- Degree and translation faithfulness, proved on finite lists.
theorem horner_above (p : List K) (c : K) (n : Nat) (h : p.length ≤ n) :
    horner p c n = 0 := by
  induction p generalizing n with
  | nil => rfl
  | cons a ps ih =>
    cases n with
    | zero => simp at h
    | succ n =>
      have hn : ps.length ≤ n := by simp at h; omega
      simp [horner,sadd,constant,lin,ih n hn,ih (n+1) (by omega),Semiring.mul_zero,Semiring.add_zero]

theorem lin_tail_zero (p : Series K) (c : K) (B : Nat)
    (hb : ∀ n, B ≤ n → p n = 0)
    (hz : ∀ n, lin c p (n+1) = 0) : ∀ n, p n = 0 := by
  induction B with
  | zero => exact fun n => hb n (by omega)
  | succ B ih =>
    apply ih
    intro n hn
    by_cases h : B < n
    · exact hb n (by omega)
    · have he : n = B := by omega
      subst n
      have ht := hz B
      simp [lin,hb (B+1) (by omega),Semiring.mul_zero,zero_add_local] at ht
      exact ht

theorem horner_zero_all (p : List K) (c : K) (hz : ∀ n, horner p c n = 0) :
    ∀ x ∈ p, x = 0 := by
  induction p with
  | nil => simp
  | cons a ps ih =>
    have ht : ∀ n, horner ps c n = 0 := by
      apply lin_tail_zero (horner ps c) c ps.length
      · intro n hn; exact horner_above ps c n hn
      · intro n; have hh := hz (n+1); simpa [horner,sadd,constant,zero_add_local] using hh
    have ha := hz 0
    simp [horner,sadd,constant,lin,ht 0,Semiring.mul_zero,Semiring.add_zero] at ha
    intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · exact ha
    · exact ih ht x hx

theorem all_horner_zero (p : List K) (c : K) (hp : ∀ x ∈ p, x = 0) :
    ∀ n, horner p c n = 0 := by
  induction p with
  | nil => intro n; rfl
  | cons a ps ih =>
    have ha := hp a (by simp)
    have hs : ∀ n, horner ps c n = 0 := ih (fun x hx => hp x (by simp [hx]))
    intro n
    cases n <;> simp [horner,sadd,constant,lin,ha,hs,Semiring.mul_zero,Semiring.add_zero]

theorem translation_zero (p : List K) (c d : K)
    (h : ∀ n, horner p c n = 0) : ∀ n, horner p d n = 0 :=
  all_horner_zero p d (horner_zero_all p c h)

-- Multiplication by a unit preserves the entire truncated zero prefix.
theorem lin_below (b : K) (p : Series K) (a : Nat) (h : below p a) :
    below (lin b p) a := by
  intro n hn
  cases n with
  | zero => simp [lin,h 0 hn,Semiring.mul_zero,Semiring.add_zero]
  | succ n => simp [lin,h n (by omega),h (n+1) hn,Semiring.mul_zero,Semiring.add_zero]

theorem lin_zero_boost (p : Series K) (a : Nat) (h : below p a) :
    below (lin 0 p) (a+1) := by
  intro n hn
  cases n with
  | zero => simp [lin,Semiring.zero_mul,Semiring.add_zero]
  | succ n => simp [lin,Semiring.zero_mul,zero_add_local,h n (by omega)]

theorem lin_unit_reflect (b : K) (hb : b ≠ 0) (p : Series K) (a : Nat)
    (h : below (lin b p) a) : below p a := by
  induction a with
  | zero => intro n hn; omega
  | succ a ih =>
    have hh : below p a := ih (fun n hn => h n (by omega))
    intro n hn
    by_cases hna : n < a
    · exact hh n hna
    · have he : n = a := by omega
      subst n
      have hz := h a (by omega)
      cases a with
      | zero => simp [lin,Semiring.add_zero] at hz; exact (Field.of_mul_eq_zero hz).resolve_left hb
      | succ m =>
        simp [lin,hh m (by omega),Semiring.add_zero] at hz
        exact (Field.of_mul_eq_zero hz).resolve_left hb

theorem factors_unit_reflect (bs : List K) (p : Series K) (a : Nat)
    (hb : ∀ b ∈ bs, b ≠ 0) (h : below (smulFactors bs p) a) : below p a := by
  induction bs with
  | nil => exact h
  | cons b bs ih =>
    apply ih (fun x hx => hb x (by simp [hx]))
    exact lin_unit_reflect b (hb b (by simp)) _ a h

variable [DecidableEq K]
def zeroCount : List K → Nat
  | [] => 0
  | b::bs => (if b = 0 then 1 else 0) + zeroCount bs

theorem factors_zero_prefix (bs : List K) (p : Series K) :
    below (smulFactors bs p) (zeroCount bs) := by
  induction bs with
  | nil => intro n hn; simp [zeroCount] at hn
  | cons b bs ih =>
    by_cases hb : b = 0
    · subst b
      simpa [zeroCount,smulFactors,Nat.add_comm] using lin_zero_boost (smulFactors bs p) (zeroCount bs) ih
    · simpa [zeroCount,smulFactors,hb] using lin_below b (smulFactors bs p) (zeroCount bs) ih

abbrev Term (K : Type) := List K × List K

def termPoly (t : Term K) : List K := pmulFactors t.1 t.2

def sumTerms : List (Term K) → List K
  | [] => []
  | t::ts => padd (termPoly t) (sumTerms ts)

theorem sum_other_below (ts : List (Term K)) (c : K) (a : Nat)
    (h : ∀ t ∈ ts, a ≤ zeroCount (t.1.map (fun b => b+c))) :
    below (horner (sumTerms ts) c) a := by
  induction ts with
  | nil => intro n hn; rfl
  | cons t ts ih =>
    have ht := factors_zero_prefix (t.1.map (fun b => b+c)) (horner t.2 c)
    have hts := ih (fun u hu => h u (by simp [hu]))
    intro n hn
    simp [sumTerms,termPoly,horner_add,horner_mulFactors,sadd,ht n (Nat.lt_of_lt_of_le hn (h t (by simp))),hts n hn,Semiring.add_zero]

/-- The actual arbitrary-field separation lemma for a distinguished numerator
of degree < a. A literal polynomial relation is translated to its root. Other
terms contain at least a factors vanishing there; its own factors are units.
No polynomial-domain, degree, or valuation axiom is assumed. -/
theorem separate (p bs : List K) (ts : List (Term K)) (c : K) (a : Nat)
    (hp : p.length ≤ a)
    (hb : ∀ b ∈ bs, b+c ≠ 0)
    (ht : ∀ t ∈ ts, a ≤ zeroCount (t.1.map (fun b => b+c)))
    (hrel : ∀ n, horner (padd (pmulFactors bs p) (sumTerms ts)) 0 n = 0) :
    ∀ x ∈ p, x = 0 := by
  have hz := translation_zero _ 0 c hrel
  have hs := sum_other_below ts c a ht
  have hu : below (smulFactors (bs.map (fun b => b+c)) (horner p c)) a := by
    intro n hn
    have hh := hz n
    rw [horner_add,horner_mulFactors] at hh
    simpa [sadd,hs n hn,Semiring.add_zero] using hh
  have hunit : ∀ b ∈ bs.map (fun b => b+c), b ≠ 0 := by
    intro b hmem
    rcases List.mem_map.mp hmem with ⟨x,hx,rfl⟩
    exact hb x hx
  have hl := factors_unit_reflect _ _ a hunit hu
  apply horner_zero_all p c
  intro n
  by_cases hn : n < a
  · exact hl n hn
  · exact horner_above p c n (by omega)

/-- The coefficient of a nonzero exponent weight can be included in pscale. -/
theorem separate_weighted (p bs : List K) (ts : List (Term K)) (c w : K) (a : Nat)
    (hw : w ≠ 0) (hp : p.length ≤ a)
    (hb : ∀ b ∈ bs, b+c ≠ 0)
    (ht : ∀ t ∈ ts, a ≤ zeroCount (t.1.map (fun b => b+c)))
    (hrel : ∀ n, horner (padd (pmulFactors bs (pscale w p)) (sumTerms ts)) 0 n = 0) :
    ∀ x ∈ p, x = 0 := by
  have hh := separate (pscale w p) bs ts c a (by simpa [pscale] using hp) hb ht hrel
  intro x hx
  have hzero : w*x = 0 := hh (w*x) (List.mem_map.mpr ⟨x,hx,rfl⟩)
  exact (Field.of_mul_eq_zero hzero).resolve_left hw

#print axioms separate
#print axioms separate_weighted
end WedgeSeparationAgent20
