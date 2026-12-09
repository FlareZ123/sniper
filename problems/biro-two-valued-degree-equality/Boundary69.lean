import Std
open Lean.Grind

namespace Agent69.Boundary

section
variable {K : Type} [Field K]
local instance : NatCast K := Semiring.natCast

def weighted (xs : List (K × K)) (f : K → K) : K :=
  (xs.map (fun e => e.2 * f e.1)).sum

def moment (xs : List (K × K)) (j : Nat) : K := weighted xs (fun x => x^j)

def rootProduct (roots : List K) (x : K) : K :=
  (roots.map (fun a => x-a)).prod

theorem weighted_add (xs : List (K × K)) (f g : K → K) :
    weighted xs (fun x => f x + g x) = weighted xs f + weighted xs g := by
  induction xs with
  | nil => simp [weighted]; grind
  | cons e xs ih => simp [weighted] at ih ⊢; grind

theorem weighted_sub (xs : List (K × K)) (f g : K → K) :
    weighted xs (fun x => f x - g x) = weighted xs f - weighted xs g := by
  induction xs with
  | nil => simp [weighted]; grind
  | cons e xs ih => simp [weighted] at ih ⊢; grind

theorem weighted_scale (xs : List (K × K)) (a : K) (f : K → K) :
    weighted xs (fun x => a * f x) = a * weighted xs f := by
  induction xs with
  | nil => simp [weighted]; grind
  | cons e xs ih => simp [weighted] at ih ⊢; grind

theorem weighted_congr (xs : List (K × K)) (f g : K → K)
    (h : ∀ e ∈ xs, f e.1 = g e.1) : weighted xs f = weighted xs g := by
  induction xs with
  | nil => rfl
  | cons e xs ih =>
    have he := h e (by simp)
    have hh := ih (fun a ha => h a (by simp [ha]))
    simp [weighted] at hh ⊢
    rw [he, hh]

theorem weighted_zero (xs : List (K × K)) : weighted xs (fun _ => 0) = 0 := by
  induction xs with
  | nil => rfl
  | cons e xs ih =>
    change e.2 * 0 + weighted xs (fun _ => 0) = 0
    rw [ih]; grind

theorem pow_ne_zero (x : K) (hx : x ≠ 0) (j : Nat) : x^j ≠ 0 := by
  induction j with
  | zero => simp [Semiring.pow_zero]; grind
  | succ j ih =>
    rw [Semiring.pow_succ]
    intro hz
    rcases Field.of_mul_eq_zero hz with h | h
    · exact ih h
    · exact hx h

theorem rootProduct_zero (roots : List K) (x : K) (h : x ∈ roots) :
    rootProduct roots x = 0 := by
  induction roots with
  | nil => simp at h
  | cons a roots ih =>
    simp [List.mem_cons] at h
    rcases h with ha | ht
    · simp [rootProduct, ha]; grind
    · have hzero := ih ht
      simp [rootProduct] at hzero ⊢
      rw [hzero]; grind

theorem rootProduct_ne_zero (roots : List K) (x : K) (h : x ∉ roots) :
    rootProduct roots x ≠ 0 := by
  induction roots with
  | nil => simp [rootProduct]; grind
  | cons a roots ih =>
    simp [List.mem_cons] at h
    have ht := ih h.2
    simp [rootProduct] at ht ⊢
    intro he
    rcases Field.of_mul_eq_zero he with he | he
    · apply h.1; grind
    · exact ht he

theorem weighted_vanish (xs : List (K × K)) (roots : List K) (j : Nat)
    (h : ∀ i : Nat, j ≤ i → i ≤ j + roots.length → moment xs i = 0) :
    weighted xs (fun x => x^j * rootProduct roots x) = 0 := by
  induction roots generalizing j with
  | nil => simpa [rootProduct, moment, Semiring.mul_one] using h j (by omega) (by simp)
  | cons a roots ih =>
    have h0 := ih j (fun i h1 h2 => h i h1 (by simp; omega))
    have h1 := ih (j+1) (fun i h1 h2 => h i (by omega) (by simp; omega))
    have he : weighted xs (fun x => x^j * rootProduct (a::roots) x) =
        weighted xs (fun x => x^(j+1) * rootProduct roots x - a * (x^j * rootProduct roots x)) := by
      apply weighted_congr
      intro e _
      simp [rootProduct, Semiring.pow_succ]
      grind
    rw [he, weighted_sub, weighted_scale, h0, h1]
    grind

-- Literal Vandermonde uniqueness at the distinguished support point.
-- No polynomial API or matrix invertibility is assumed.
theorem momentDistinguished (x w : K) (xs : List (K × K))
    (hx : x ≠ 0) (hn : ∀ e ∈ xs, e.1 ≠ x) (j : Nat)
    (h : ∀ i : Nat, j ≤ i → i ≤ j + xs.length → moment ((x,w)::xs) i = 0) : w = 0 := by
  let roots := xs.map Prod.fst
  have hroot : x ∉ roots := by
    intro hm
    have hm' : x ∈ xs.map Prod.fst := hm
    obtain ⟨e, he, hex⟩ := List.mem_map.mp hm'
    exact hn e he hex
  have hzero := weighted_vanish ((x,w)::xs) roots j (by simpa [roots] using h)
  have htail : weighted xs (fun z => z^j * rootProduct roots z) = 0 := by
    have hh : weighted xs (fun z => z^j * rootProduct roots z) = weighted xs (fun _ => 0) := by
      apply weighted_congr
      intro e he
      have hm : e.1 ∈ roots := List.mem_map.mpr ⟨e, he, rfl⟩
      rw [rootProduct_zero roots e.1 hm]
      grind
    rw [hh, weighted_zero]
  simp [weighted] at htail hzero
  rw [htail] at hzero
  have hp := rootProduct_ne_zero roots x hroot
  have hxj := pow_ne_zero x hx j
  have hm : w * (x^j * rootProduct roots x) = 0 := by grind
  rcases Field.of_mul_eq_zero hm with h | h
  · exact h
  · rcases Field.of_mul_eq_zero h with h | h
    · exact False.elim (hxj h)
    · exact False.elim (hp h)

-- A finite geometric sum isolates the zero-frequency weight from a block
-- of vanishing nonzero moments. All computations below are over the field.
def geom (x : K) : Nat → K
  | 0 => 0
  | n+1 => geom x n + x^n

def block (xs : List (K × K)) (j : Nat) : Nat → K
  | 0 => 0
  | n+1 => block xs j n + moment xs (j+n)

theorem geom_one (h : Nat) : geom (1 : K) h = (h : K) := by
  induction h with
  | zero => simp [geom, Semiring.natCast_zero]
  | succ h ih =>
    rw [geom, ih, Semiring.natCast_succ]
    rw [Semiring.one_pow]


theorem geom_block (xs : List (K × K)) (j h : Nat) :
    weighted xs (fun x => geom x h * x^j) = block xs j h := by
  induction h with
  | zero =>
    have he : weighted xs (fun x => geom x 0 * x^j) = weighted xs (fun _ => 0) := by
      apply weighted_congr
      intro e _; simp [geom]; grind
    rw [he, weighted_zero]; rfl
  | succ h ih =>
    have he : weighted xs (fun x => geom x (h+1) * x^j) =
        weighted xs (fun x => geom x h * x^j + x^(j+h)) := by
      apply weighted_congr
      intro e _; simp [geom, Semiring.pow_add]; grind
    rw [he, weighted_add, ih]
    rfl

theorem block_single (xs : List (K × K)) (j h c : Nat) (M : K)
    (hm : ∀ i, j ≤ i → i < j+h → moment xs i = if i=c then M else 0) :
    block xs j h = if j ≤ c ∧ c < j+h then M else 0 := by
  induction h with
  | zero => simp [block]; omega
  | succ h ih =>
    rw [block, ih (fun i h1 h2 => hm i h1 (by omega)), hm (j+h) (by omega) (by omega)]
    split <;> split <;> split <;> (try omega) <;> grind

def reweight (xs : List (K × K)) (h : Nat) : List (K × K) :=
  xs.map (fun e => (e.1, e.2 * geom e.1 h))

theorem reweightMoment (xs : List (K × K)) (h j : Nat) :
    moment (reweight xs h) j = weighted xs (fun x => geom x h * x^j) := by
  induction xs with
  | nil => rfl
  | cons e xs ih =>
    change (e.2*geom e.1 h)*e.1^j + moment (reweight xs h) j =
      e.2*(geom e.1 h*e.1^j) + weighted xs (fun x => geom x h*x^j)
    rw [ih]; grind

-- The exact critical-support lemma used in Biró's equality case.
-- The distinguished node is 1. The input moment window is symmetric about c,
-- implemented with ordinary nonnegative exponents (e.g. c=group order).
theorem geometricIsolation (xs : List (K × K)) (w M : K) (h c : Nat)
    (hlen : xs.length + 1 ≤ h) (hc : h-1 ≤ c)
    (hn : ∀ e ∈ xs, e.1 ≠ (1:K))
    (hm : ∀ i, c-(h-1) ≤ i → i ≤ c+(h-1) →
      moment ((1,w)::xs) i = if i=c then M else 0) :
    w * (h : K) = M := by
  let ys := reweight xs h
  have hylen : ys.length = xs.length := by simp [ys,reweight]
  have hyn : ∀ e ∈ ys, e.1 ≠ (1:K) := by
    intro e he
    obtain ⟨a,ha,hae⟩ := List.mem_map.mp he
    rw [← hae]
    exact hn a ha
  let w' := w * geom (1:K) h - M
  have hz : ∀ i, c-(h-1) ≤ i → i ≤ c-(h-1)+ys.length →
      moment ((1,w')::ys) i = 0 := by
    intro i hi hlo
    have hb := block_single ((1,w)::xs) i h c M (fun j hj1 hj2 => hm j (by omega) (by omega))
    have hinside : i ≤ c ∧ c < i+h := by omega
    rw [ite_eq_left hinside] at hb
    have hm' := geom_block ((1,w)::xs) i h
    rw [hb] at hm'
    have hp : (1 : K)^i = 1 := Semiring.one_pow i
    change w' * (1:K)^i + moment ys i = 0
    change w*(geom (1:K) h*(1:K)^i) + weighted xs (fun x => geom x h*x^i) = M at hm'
    rw [← reweightMoment xs h i] at hm'
    rw [hp] at hm' ⊢
    dsimp [w',ys]
    grind
  have hone : (1 : K) ≠ 0 := by grind
  have hw := momentDistinguished (1:K) w' ys hone hyn (c-(h-1)) hz
  dsimp [w'] at hw
  rw [geom_one] at hw
  grind

-- Integer mass identity for autocorrelation deficits in a quotient of order 4h.
theorem deficitMass (h s b csum : Int)
    (hb : b = 2*h-s) (hc : csum = b*(b-1)) :
    (4*h-1)*(b-h)-csum = h-s*s := by grind

-- If the deficit mass is below h-1, positive moments already suffice.
-- If it equals h-1, geometricIsolation forces h^2=1, impossible for 1<h<p-1.
theorem criticalScalar (h : K) (hm : h*h = 1) (h1 : h ≠ 1) (hm1 : h ≠ -1) : False := by
  have hz : (h-1)*(h+1)=0 := by grind
  rcases Field.of_mul_eq_zero hz with he | he
  · apply h1; grind
  · apply hm1; grind


-- All exclusion cases of the equality argument at once. The geometric
-- input is precisely the signed deficit moment window and its support bound.
theorem deficitWindowImpossible (xs : List (K × K)) (h s c : Nat)
    (hh : 2 ≤ h) (hc : h-1 ≤ c)
    (hlen : xs.length+s*s ≤ h)
    (hn : ∀ e ∈ xs, e.1 ≠ (1:K))
    (h0 : (h:K) ≠ 0) (h1 : (h:K) ≠ 1) (hm1 : (h:K) ≠ -1)
    (hm : ∀ i, c-(h-1) ≤ i → i ≤ c+(h-1) →
      moment ((1,-(h:K))::xs) i = if i=c then -((s:K)*(s:K)) else 0) : False := by
  have hone : (1:K) ≠ 0 := by grind
  have hneg : -(h:K) ≠ 0 := by grind
  by_cases hs0 : s=0
  · subst s
    have hz : ∀ i, c-1 ≤ i → i ≤ c-1+xs.length →
        moment ((1,-(h:K))::xs) i = 0 := by
      intro i hi hj
      rw [hm i (by omega) (by omega), Semiring.natCast_zero]
      split <;> grind
    exact hneg (momentDistinguished (1:K) (-(h:K)) xs hone hn (c-1) hz)
  · by_cases hs1 : s=1
    · subst s
      have hm' : ∀ i, c-(h-1) ≤ i → i ≤ c+(h-1) →
          moment ((1,-(h:K))::xs) i = if i=c then -(1:K) else 0 := by
        intro i hi hj
        rw [hm i hi hj]
        have hcast : ((1:Nat):K) = 1 := by
          rw [show (1:Nat) = 0+1 by rfl, Semiring.natCast_succ, Semiring.natCast_zero]
          grind
        rw [hcast]; grind
      have hw := geometricIsolation xs (-(h:K)) (-(1:K)) h c (by omega) hc hn hm'
      have heq : (h:K)*(h:K)=1 := by grind
      exact criticalScalar (h:K) heq h1 hm1
    · have hsmall : 4 ≤ s*s := by
        have hs2 : 2 ≤ s := by omega
        exact Nat.mul_le_mul hs2 hs2
      have hz : ∀ i, c+1 ≤ i → i ≤ c+1+xs.length →
          moment ((1,-(h:K))::xs) i = 0 := by
        intro i hi hj
        rw [hm i (by omega) (by omega)]
        split <;> (try omega) <;> rfl
      exact hneg (momentDistinguished (1:K) (-(h:K)) xs hone hn (c+1) hz)

-- Positive integer deficits contribute at least one unit per support entry.
theorem positiveMass (d : List Nat) (hp : ∀ x ∈ d, 1 ≤ x) : d.length ≤ d.sum := by
  induction d with
  | nil => simp
  | cons a d ih =>
    have ha := hp a (by simp)
    have hd := ih (fun x hx => hp x (by simp [hx]))
    simp [List.sum_cons]
    omega

#print axioms deficitWindowImpossible
#print axioms positiveMass

#print axioms momentDistinguished
#print axioms geometricIsolation
#print axioms deficitMass
#print axioms criticalScalar

end
end Agent69.Boundary
