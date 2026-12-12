import Std

namespace GKPSpectral104
open Lean.Grind Std
attribute [local instance] Lean.Grind.Semiring.natCast

section Ring
variable {A : Type} [CommRing A]

abbrev Seq (A : Type) := Nat → A

def diff : Nat → Seq A → Seq A
  | 0, f => f
  | k+1, f => fun n => diff k f (n+1) - diff k f n

def spec (beta : A) (n : Nat) : A := beta+2*(n : A)
def mulSpec (beta : A) (f : Seq A) : Seq A := fun n => spec beta n*f n

theorem diff_const_zero (c : A) (k n : Nat) : diff (k+1) (fun _ => c) n = 0 := by
  induction k generalizing n with
  | zero => simp [diff]; grind
  | succ k ih =>
    change diff (k+1) (fun _ => c) (n+1) - diff (k+1) (fun _ => c) n = 0
    rw [ih (n+1), ih n]
    grind

theorem diff_add (k n : Nat) (f g : Seq A) :
    diff k (fun i => f i+g i) n = diff k f n+diff k g n := by
  induction k generalizing n with
  | zero => rfl
  | succ k ih => simp only [diff, ih]; grind

theorem diff_smul (k n : Nat) (c : A) (f : Seq A) :
    diff k (fun i => c*f i) n = c*diff k f n := by
  induction k generalizing n with
  | zero => rfl
  | succ k ih => simp only [diff, ih]; grind

-- Discrete Leibniz rule with the top spectral index, for all indices.
theorem diff_mul_spec (beta : A) (f : Seq A) (k n : Nat) :
    diff (k+1) (mulSpec beta f) n =
      spec beta (n+k+1)*diff (k+1) f n + 2*((k+1 : Nat) : A)*diff k f n := by
  induction k generalizing n with
  | zero =>
    simp only [diff, mulSpec, spec, Nat.add_zero]
    grind
  | succ k ih =>
    rw [show diff (k+1+1) (mulSpec beta f) n =
          diff (k+1) (mulSpec beta f) (n+1) - diff (k+1) (mulSpec beta f) n by rfl]
    rw [ih (n+1), ih n]
    simp only [diff, spec]
    grind

-- These are factorial-weighted coefficients, so no division is required.
def rising (alpha : A) : Nat → A
  | 0 => 1
  | k+1 => (alpha+(k : A))*rising alpha k

def transform (alpha : A) (f : Seq A) : Seq A := fun k => rising alpha k*diff k f 0

def jetT (alpha beta : A) (a : Seq A) : Seq A
  | 0 => beta*a 0
  | k+1 => spec beta (k+1)*a (k+1) + 2*((k+1 : Nat) : A)*(alpha+(k : A))*a k

def oneJet : Seq A := fun k => if k=0 then 1 else 0

theorem transform_one (alpha : A) : transform alpha (fun _ => 1) = oneJet := by
  funext k
  cases k with
  | zero => simp [transform, rising, diff, oneJet]; grind
  | succ k => simp [transform, diff_const_zero, oneJet]; grind

theorem transform_add (alpha : A) (f g : Seq A) :
    transform alpha (fun n => f n+g n) = fun k => transform alpha f k+transform alpha g k := by
  funext k
  simp only [transform, diff_add]
  grind

theorem transform_smul (alpha c : A) (f : Seq A) :
    transform alpha (fun n => c*f n) = fun k => c*transform alpha f k := by
  funext k
  simp only [transform, diff_smul]
  grind

theorem jet_intertwine (alpha beta : A) (f : Seq A) :
    jetT alpha beta (transform alpha f) = transform alpha (mulSpec beta f) := by
  funext k
  cases k with
  | zero => simp [jetT, transform, rising, diff, mulSpec, spec]; grind
  | succ k =>
    simp only [jetT, transform, diff_mul_spec, rising, Nat.zero_add]
    grind

-- Coefficient lists are ascending: c0 + c1*t + ... .
def polyEval : List A → A → A
  | [], _ => 0
  | c::cs, x => c+x*polyEval cs x

def polyJet (alpha beta : A) : List A → Seq A
  | [] => fun _ => 0
  | c::cs => fun k => c*oneJet k+jetT alpha beta (polyJet alpha beta cs) k

theorem transform_zero (alpha : A) : transform alpha (fun _ => 0) = fun _ => 0 := by
  funext k
  cases k with
  | zero => simp [transform, rising, diff]; grind
  | succ k => simp [transform, diff_const_zero]; grind

theorem poly_spectral (alpha beta : A) (cs : List A) :
    polyJet alpha beta cs = transform alpha (fun n => polyEval cs (spec beta n)) := by
  induction cs with
  | nil => exact (transform_zero alpha).symm
  | cons c cs ih =>
    change (fun k => c*oneJet k+jetT alpha beta (polyJet alpha beta cs) k) =
      transform alpha (fun n => c+spec beta n*polyEval cs (spec beta n))
    rw [ih, jet_intertwine, transform_add]
    have hc : transform alpha (fun _ => c) = fun k => c*oneJet k := by
      have he : (fun _ : Nat => c) = (fun _ : Nat => c*(1:A)) := by funext n; grind
      rw [he, transform_smul, transform_one]
    rw [hc]
    rfl

def iterateT (alpha beta : A) : Nat → Seq A → Seq A
  | 0, f => f
  | m+1, f => jetT alpha beta (iterateT alpha beta m f)

def powerA (x : A) : Nat → A
  | 0 => 1
  | m+1 => x*powerA x m

-- Universal source-level spectral identity, valid in every commutative ring.
-- At k-th derivative, alpha=-u and beta=-u-v, T=-Lambda in source (6.2).
theorem all_index_spectral (alpha beta : A) (cs : List A) (m : Nat) :
    iterateT alpha beta m (polyJet alpha beta cs) =
      transform alpha (fun n => powerA (spec beta n) m*polyEval cs (spec beta n)) := by
  induction m with
  | zero =>
    simp only [iterateT, powerA]
    rw [poly_spectral]
    congr 1
    funext n
    grind
  | succ m ih =>
    simp only [iterateT, ih, jet_intertwine, powerA]
    congr 1
    funext n
    unfold mulSpec
    grind

-- A finite-difference jet cannot see samples past its top index. If the
-- preceding samples vanish, only its final sample survives.
theorem diff_first (f : Seq A) (k n : Nat)
    (h : ∀ i, i < k → f (n+i)=0) : diff k f n = f (n+k) := by
  induction k generalizing n with
  | zero => rfl
  | succ k ih =>
    change diff k f (n+1)-diff k f n = f (n+(k+1))
    have h1 : ∀ i, i < k → f (n+1+i)=0 := by
      intro i hi
      have hh := h (i+1) (by omega)
      rwa [show n+(i+1)=n+1+i by omega] at hh
    have h2 : ∀ i, i < k → f (n+i)=0 := by
      intro i hi
      exact h i (by omega)
    rw [ih (n+1) h1, ih n h2, h k (by omega)]
    have he : n+1+k=n+(k+1) := by omega
    rw [he]
    grind

-- Direct signed-source operator, rather than a sign-normalized W.
def jetL (alpha beta : A) (a : Seq A) : Seq A := fun k => -jetT alpha beta a k

def mulNegSpec (beta : A) (f : Seq A) : Seq A := fun n => -spec beta n*f n

theorem signed_intertwine (alpha beta : A) (f : Seq A) :
    jetL alpha beta (transform alpha f) = transform alpha (mulNegSpec beta f) := by
  have h : mulNegSpec beta f = fun n => (-1:A)*mulSpec beta f n := by
    funext n
    unfold mulNegSpec mulSpec
    grind
  rw [h, transform_smul]
  funext k
  unfold jetL
  rw [jet_intertwine]
  grind

def polyJetL (alpha beta : A) : List A → Seq A
  | [] => fun _ => 0
  | c::cs => fun k => c*oneJet k+jetL alpha beta (polyJetL alpha beta cs) k

theorem signed_poly_spectral (alpha beta : A) (cs : List A) :
    polyJetL alpha beta cs = transform alpha (fun n => polyEval cs (-spec beta n)) := by
  induction cs with
  | nil => exact (transform_zero alpha).symm
  | cons c cs ih =>
    change (fun k => c*oneJet k+jetL alpha beta (polyJetL alpha beta cs) k) =
      transform alpha (fun n => c+(-spec beta n)*polyEval cs (-spec beta n))
    rw [ih, signed_intertwine, transform_add]
    have hc : transform alpha (fun _ => c) = fun k => c*oneJet k := by
      have he : (fun _ : Nat => c) = (fun _ : Nat => c*(1:A)) := by funext n; grind
      rw [he, transform_smul, transform_one]
    rw [hc]
    rfl

def iterateL (alpha beta : A) : Nat → Seq A → Seq A
  | 0, f => f
  | m+1, f => jetL alpha beta (iterateL alpha beta m f)

-- Exact right-end signed jet identity for P itself, all m and all k.
theorem all_index_signed_spectral (alpha beta : A) (cs : List A) (m : Nat) :
    iterateL alpha beta m (polyJetL alpha beta cs) =
      transform alpha (fun n => powerA (-spec beta n) m*polyEval cs (-spec beta n)) := by
  induction m with
  | zero =>
    simp only [iterateL, powerA]
    rw [signed_poly_spectral]
    congr 1
    funext n
    grind
  | succ m ih =>
    simp only [iterateL, ih, signed_intertwine, powerA]
    congr 1
    funext n
    unfold mulNegSpec
    grind

-- Chain-rule coefficient algebra for the literal source s_(n+1)(z)=
-- (1-z^2)s'_n(z)+(v+uz)s_n(z); at z=1+2x or z=-1-2y.
theorem source_right_diagonal (u v k : A) : v+u-2*k = -(-u-v+2*k) := by grind
theorem source_right_subdiagonal (u k : A) : 2*k*(u-(k-1)) = -2*k*((-u)+(k-1)) := by grind
theorem source_left_diagonal (u v k : A) : v-u+2*k = (-u+v)+2*k := by grind
theorem source_left_subdiagonal (u k : A) : -2*k*(u-(k-1)) = 2*k*((-u)+(k-1)) := by grind

-- Source-normalized coefficients in the actual endpoint coordinates.
theorem source_right_all (u v : A) (cs : List A) (m : Nat) :
    iterateL (-u) (-u-v) m (polyJetL (-u) (-u-v) cs) =
      transform (-u) (fun j => powerA (u+v-2*(j:A)) m*polyEval cs (u+v-2*(j:A))) := by
  rw [all_index_signed_spectral]
  congr 1
  funext j
  have h : -spec (-u-v) j = u+v-2*(j:A) := by unfold spec; grind
  rw [h]

theorem source_left_all (u v : A) (cs : List A) (m : Nat) :
    iterateT (-u) (-u+v) m (polyJet (-u) (-u+v) cs) =
      transform (-u) (fun j => powerA (v-u+2*(j:A)) m*polyEval cs (v-u+2*(j:A))) := by
  rw [all_index_spectral]
  congr 1
  funext j
  have h : spec (-u+v) j = v-u+2*(j:A) := by unfold spec; grind
  rw [h]

end Ring

section Ordered
variable {A : Type} [CommRing A] [LE A] [LT A] [LawfulOrderLT A]
  [IsLinearOrder A] [OrderedRing A]

theorem rising_pos (alpha : A) (ha : 0 < alpha) (k : Nat) : 0 < rising alpha k := by
  induction k with
  | zero => change 0 < (1:A); grind
  | succ k ih =>
    change 0 < (alpha+(k:A))*rising alpha k
    have hk : 0 ≤ (k:A) := OrderedRing.natCast_nonneg
    exact OrderedRing.mul_pos (by grind) ih

theorem transform_endpoint_order (alpha : A) (ha : 0 < alpha) (f : Seq A) (r : Nat)
    (hzero : ∀ j, j < r → f j=0) (hnz : f r ≠ 0) :
    (∀ k, k < r → transform alpha f k=0) ∧ transform alpha f r ≠ 0 := by
  have h : ∀ k, k ≤ r → diff k f 0 = f k := by
    intro k hk
    have h1 : ∀ i, i < k → f (0+i)=0 := by
      intro i hi
      simp only [Nat.zero_add]
      exact hzero i (by omega)
    simpa only [Nat.zero_add] using diff_first f k 0 h1
  constructor
  · intro k hk
    unfold transform
    rw [h k (by omega), hzero k hk]
    grind
  · unfold transform
    rw [h r (by omega)]
    have hp := rising_pos alpha ha r
    intro he
    by_cases hpos : 0 < f r
    · have hh := OrderedRing.mul_pos hp hpos
      grind
    · have hneg : 0 < -f r := by grind
      have hh := OrderedRing.mul_pos hp hneg
      grind

-- Strict central three-sample dominance, and discriminant for the
-- near-resonance quadratic; no square-root or division assumptions.
theorem central_spectral_dominance (d : A) : (d-2)*(d+2) < d^2 := by grind

omit [LE A] [LT A] [LawfulOrderLT A] [IsLinearOrder A] [OrderedRing A] in
theorem unfold_discriminant (ca cj cb tau : A) :
    (cj*tau)^2-4*(4*ca)*(4*cb) = cj^2*tau^2-64*ca*cb := by grind

end Ordered

#print axioms diff_mul_spec
#print axioms transform_one
#print axioms jet_intertwine
#print axioms poly_spectral
#print axioms all_index_spectral
#print axioms diff_first
#print axioms signed_intertwine
#print axioms all_index_signed_spectral
#print axioms source_right_diagonal
#print axioms source_right_subdiagonal
#print axioms source_left_diagonal
#print axioms source_left_subdiagonal
#print axioms source_right_all
#print axioms source_left_all
#print axioms transform_endpoint_order
#print axioms central_spectral_dominance
#print axioms unfold_discriminant
end GKPSpectral104
