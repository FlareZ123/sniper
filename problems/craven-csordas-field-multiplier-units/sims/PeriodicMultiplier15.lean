import Std
namespace PeriodicMultiplier15
open Lean.Grind
universe u
variable {K : Type u} [Field K]
local instance : NatCast K := Semiring.natCast

-- A finite weighted power sum.  The first coordinate is the point;
-- the second is its weight. No analytic or characteristic assumptions.
def moment : List (K × K) -> Nat -> K
  | [], _ => 0
  | (a,w)::xs, n => w * a^n + moment xs n

def eliminate (a : K) (xs : List (K × K)) : List (K × K) :=
  xs.map (fun x => (x.1, x.2 * (x.1-a)))

theorem moment_eliminate (a : K) (xs : List (K × K)) (n : Nat) :
    moment (eliminate a xs) n = moment xs (n+1) - a * moment xs n := by
  induction xs with
  | nil => simp [moment, eliminate, Semiring.mul_zero, Ring.sub_eq_add_neg, AddCommGroup.neg_zero, Semiring.add_zero]
  | cons x xs ih =>
    rcases x with ⟨b,w⟩
    simp only [eliminate, List.map_cons, moment, Semiring.pow_succ] at *
    change moment ((b, w*(b-a))::eliminate a xs) n = _
    simp only [moment]
    rw [show moment (eliminate a xs) n = _ from ih]
    grind

-- The hypotheses are exactly the finite Vandermonde criterion used in the paper.
def distinctPoints (xs : List (K × K)) : Prop := (xs.map Prod.fst).Nodup

def nonzeroWeights (xs : List (K × K)) : Prop := ∀ x ∈ xs, x.2 ≠ 0

theorem eliminate_distinct (a : K) (xs : List (K × K))
    (h : distinctPoints xs) : distinctPoints (eliminate a xs) := by
  simpa [distinctPoints, eliminate, List.map_map, Function.comp_def] using h

theorem eliminate_nonzero (a : K) (xs : List (K × K))
    (h : nonzeroWeights xs) (ha : a ∉ xs.map Prod.fst) :
    nonzeroWeights (eliminate a xs) := by
  intro x hx
  simp only [eliminate, List.mem_map] at hx
  obtain ⟨y,hy,hxy⟩ := hx
  subst x
  have hw := h y hy
  have hd : y.1 ≠ a := by
    intro eq
    apply ha
    exact List.mem_map.mpr ⟨y,hy,eq⟩
  intro he
  rcases Field.of_mul_eq_zero he with h0 | h0
  · exact hw h0
  · apply hd
    grind

-- A proof by repeated elimination (not an assumed Vandermonde determinant).
theorem vanishing_moments_impossible_aux (N : Nat) :
    ∀ (xs : List (K × K)), xs.length ≤ N → xs ≠ [] → distinctPoints xs → nonzeroWeights xs →
    (∀ n < xs.length, moment xs n = 0) → False := by
  induction N with
  | zero =>
    intro xs hb hne hd hw hz
    exact hne (List.eq_nil_of_length_eq_zero (by omega))
  | succ N ih =>
    intro xs hb hne hd hw hz
    cases xs with
    | nil => exact hne rfl
    | cons x xs =>
      rcases x with ⟨a,w⟩
      have hw0 : w ≠ 0 := hw (a,w) (by simp)
      have hd' : distinctPoints xs := by
        simp only [distinctPoints, List.map_cons, List.nodup_cons] at hd
        exact hd.2
      have ha : a ∉ xs.map Prod.fst := by
        simp only [distinctPoints, List.map_cons, List.nodup_cons] at hd
        exact hd.1
      have hw' : nonzeroWeights xs := by
        intro y hy
        exact hw y (by simp [hy])
      by_cases h : xs = []
      · subst xs
        have h0 := hz 0 (by simp)
        simp only [moment, Semiring.pow_zero, Semiring.mul_one, Semiring.add_zero] at h0
        exact hw0 h0
      · have hn : (eliminate a xs).length = xs.length := by simp [eliminate]
        have hne' : eliminate a xs ≠ [] := by
          intro hh
          have hlen : xs.length = 0 := by simpa [hh] using hn.symm
          exact h (List.eq_nil_of_length_eq_zero hlen)
        have hz' : ∀ n < (eliminate a xs).length, moment (eliminate a xs) n = 0 := by
          intro n hn'
          rw [hn] at hn'
          rw [moment_eliminate]
          have h0 := hz n (by simp; omega)
          have h1 := hz (n+1) (by simp; omega)
          simp only [moment, Semiring.pow_succ] at h0 h1
          grind
        apply ih (eliminate a xs) _ hne' (eliminate_distinct a xs hd') (eliminate_nonzero a xs hw' ha) hz'
        simp only [List.length_cons] at hb
        omega

theorem vanishing_moments_impossible (xs : List (K × K))
    (hne : xs ≠ []) (hd : distinctPoints xs) (hw : nonzeroWeights xs)
    (hz : ∀ n < xs.length, moment xs n = 0) : False :=
  vanishing_moments_impossible_aux xs.length xs (by omega) hne hd hw hz

-- If the zeroth moment vanishes, a positive moment below the length is nonzero.
theorem positive_moment (xs : List (K × K))
    (hne : xs ≠ []) (hd : distinctPoints xs) (hw : nonzeroWeights xs)
    (hz : moment xs 0 = 0) : ∃ n, 0 < n ∧ n < xs.length ∧ moment xs n ≠ 0 := by
  classical
  apply Classical.byContradiction
  intro hn
  apply vanishing_moments_impossible xs hne hd hw
  intro n hn'
  by_cases h0 : n = 0
  · simpa [h0] using hz
  · apply Classical.byContradiction
    intro hnz
    exact hn ⟨n, by omega, hn', hnz⟩

-- Nilpotent perturbation inverse, on literal coordinate vectors.  The
-- cyclic span argument applies this to N = C - cI, where C is cyclic
-- convolution and (shift-I)^p = 0 in characteristic p.
section Nilpotent
variable {ι : Type}
abbrev Vec (ι : Type) (K : Type u) := ι → K

def vzero : Vec ι K := fun _ => 0
def vadd (v w : Vec ι K) : Vec ι K := fun i => v i + w i
def vscale (a : K) (v : Vec ι K) : Vec ι K := fun i => a * v i

def iter (N : Vec ι K → Vec ι K) (v : Vec ι K) : Nat → Vec ι K
  | 0 => v
  | n+1 => N (iter N v n)

def series (N : Vec ι K → Vec ι K) (v : Vec ι K) : Nat → Vec ι K
  | 0 => vzero
  | n+1 => vadd v (N (series N v n))

theorem series_telescopes (N : Vec ι K → Vec ι K)
    (hadd : ∀ v w, N (vadd v w) = vadd (N v) (N w))
    (hzero : N vzero = vzero) (v : Vec ι K) (n : Nat) :
    vadd (series N v n) (vscale (-1) (N (series N v n))) =
      vadd v (vscale (-1) (iter N v n)) := by
  induction n with
  | zero =>
    simp only [series, iter, hzero]
    funext i
    unfold vadd vscale vzero
    grind
  | succ n ih =>
    simp only [series, iter]
    have he : N (vscale (-1) (N (series N v n))) = vscale (-1) (N (N (series N v n))) := by
      -- Additivity and the zero equation imply preservation of negatives.
      have hn : vadd (N (series N v n)) (vscale (-1) (N (series N v n))) = vzero := by
        funext i; unfold vadd vscale vzero; grind
      have hh := congrArg N hn
      rw [hadd, hzero] at hh
      funext i
      have hi := congrFun hh i
      unfold vadd vscale vzero at *
      grind
    have hh := congrArg N ih
    rw [hadd, hadd, he] at hh
    have he2 : N (vscale (-1) (iter N v n)) = vscale (-1) (N (iter N v n)) := by
      have hn : vadd (iter N v n) (vscale (-1) (iter N v n)) = vzero := by
        funext i; unfold vadd vscale vzero; grind
      have h := congrArg N hn
      rw [hadd, hzero] at h
      funext i
      have hi := congrFun h i
      unfold vadd vscale vzero at *
      grind
    rw [he2] at hh
    rw [hadd]
    funext i
    have hi := congrFun hh i
    unfold vadd vscale at *
    grind

theorem nilpotent_perturbation_surjective (N : Vec ι K → Vec ι K)
    (hadd : ∀ v w, N (vadd v w) = vadd (N v) (N w))
    (hzero : N vzero = vzero) (k : Nat)
    (hnil : ∀ v, iter N v k = vzero) (v : Vec ι K) :
    ∃ w, vadd w (vscale (-1) (N w)) = v := by
  refine ⟨series N v k, ?_⟩
  rw [series_telescopes N hadd hzero, hnil]
  funext i
  unfold vadd vscale vzero
  grind
end Nilpotent

-- The elementary adjacent-layer product identity used in the triangular
-- commutator calculation. Here v is an arbitrary scalar multiplier.
theorem first_layer (d e b r : K) :
    d * (r*b) * e⁻¹ - r*b = r * (d*e⁻¹-1) * b := by
  grind

theorem root_shear_parameter (a b : K) (hb : b ≠ 0) :
    ∃ t, a + t*b = 0 := by
  refine ⟨(-a)*b⁻¹, ?_⟩
  have he := Field.mul_inv_cancel hb
  grind

#print axioms moment_eliminate
#print axioms vanishing_moments_impossible
#print axioms positive_moment
#print axioms series_telescopes
#print axioms nilpotent_perturbation_surjective
#print axioms first_layer
#print axioms root_shear_parameter

end PeriodicMultiplier15
