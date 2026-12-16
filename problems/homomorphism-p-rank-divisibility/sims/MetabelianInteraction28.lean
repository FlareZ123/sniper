import Std

/-! Arithmetic and counting lemmas for the cyclic-source spectrum proof.
The group-theoretic extension, module and formal-power-series arguments
are analytic in the manuscript. These lemmas use only Lean's standard library. -/
namespace MetabelianInteraction28
set_option maxRecDepth 4096

def geom (q : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => 1 + q * geom q n

-- The number of projective lines becomes dimension modulo M when q=1 mod M.
theorem geom_congruence (m t d : Nat) :
    ∃ k : Nat, geom (1+m*t) d = d + m*k := by
  induction d with
  | zero => exact ⟨0, by simp [geom]⟩
  | succ d ih =>
    obtain ⟨k, hk⟩ := ih
    refine ⟨k+t*d+m*t*k, ?_⟩
    rw [geom, hk]
    grind

def Odd (n : Nat) : Prop := ∃ k : Nat, n = 2*k+1

-- The two-colour component flip choices form a Boolean cube.
def boolWords : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (boolWords n).map (false :: ·) ++ (boolWords n).map (true :: ·)

theorem boolWords_length (n : Nat) : (boolWords n).length = 2^n := by
  induction n with
  | zero => simp [boolWords]
  | succ n ih => simp [boolWords, ih, Nat.pow_succ]; omega

-- Once a single component's colour is anchored, the unordered colourings
-- have odd cardinality precisely when there are no other components.
theorem component_flip_parity (c : Nat) :
    Odd ((boolWords c).length) ↔ c = 0 := by
  rw [boolWords_length]
  cases c with
  | zero => exact ⟨fun _ => rfl, fun _ => ⟨0, by decide⟩⟩
  | succ c =>
    rw [Nat.pow_succ]
    constructor
    · rintro ⟨k, hk⟩
      omega
    · intro h; omega

-- A factor of even order in a nontrivial irreducible degree kills its parity.
theorem odd_factor (d f : Nat) (hd : d ∣ f) (hf : Odd f) : Odd d := by
  obtain ⟨k, hk⟩ := hd
  obtain ⟨a, ha⟩ := hf
  by_cases h : d % 2 = 0
  · have hm : (d*k)%2 = 0 := by rw [Nat.mul_mod, h]; simp
    omega
  · exact ⟨d/2, by omega⟩

-- If the number of forbidden lines is odd, even ambient line count leaves
-- an odd number of admissible lines; odd fibres and an odd kernel cancel.
theorem cover_line_parity (ambient forbidden kernel fibre : Nat)
    (hle : forbidden ≤ ambient)
    (ha : ambient % 2 = 0) (hb : forbidden % 2 = 1)
    (hk : kernel % 2 = 1) (hf : fibre % 2 = 1) :
    (kernel + (ambient-forbidden)*fibre) % 2 = 0 := by
  have hsub : (ambient-forbidden)%2=1 := by omega
  rw [Nat.add_mod, Nat.mul_mod, hk, hsub, hf]

-- Exact principal-unit growth: squaring raises the power of two by one.
theorem square_unit (s u : Nat) (hs : 2 ≤ s) (hu : Odd u) :
    ∃ v : Nat, Odd v ∧ (1+2^s*u)^2 = 1+2^(s+1)*v := by
  obtain ⟨t, ht⟩ := hu
  have he : s = (s-2)+2 := by omega
  have hp : 2^s = 4*2^(s-2) := by
    calc
      2^s = 2^((s-2)+2) := by rw [← he]
      _ = 4*2^(s-2) := by rw [Nat.pow_add]; grind
  let w := 2^(s-2)
  have hpow : 2^s = 4*w := hp
  let v := u*(1+2*w*u)
  refine ⟨v, ?_, ?_⟩
  · refine ⟨t+w*u*u, ?_⟩
    unfold v
    calc
      u * (1+2*w*u) = u+2*(w*u*u) := by grind
      _ = 2*(t+w*u*u)+1 := by rw [ht]; grind
  · rw [Nat.pow_succ, hpow]
    unfold v
    grind

-- Iterating the preceding lemma gives a generator of every finite quotient
-- of the principal-unit group beginning at the exact valuation s≥2.
theorem iterated_square_unit (s u j : Nat) (hs : 2 ≤ s) (hu : Odd u) :
    ∃ v : Nat, Odd v ∧ (1+2^s*u)^(2^j)=1+2^(s+j)*v := by
  induction j with
  | zero => exact ⟨u, hu, by simp⟩
  | succ j ih =>
    obtain ⟨v, hv, hvEq⟩ := ih
    obtain ⟨w, hw, hwEq⟩ := square_unit (s+j) v (by omega) hv
    refine ⟨w, hw, ?_⟩
    rw [Nat.pow_succ 2 j, Nat.pow_mul, hvEq, hwEq]
    congr 2

-- For the explicit C3/C5 example, the induced obstruction kernel has
-- 135 coordinates, 35 admissible lines, and 90 free-orbit degrees.
def n3 : Nat := geom 3 135 + 35*3^90
def n5 : Nat := 81*3^108
def n15 : Nat := n5*geom 3 27

theorem explicit_n3 : n3 % 8 = 0 := by decide
theorem explicit_n5 : n5 % 4 = 1 := by decide
theorem explicit_n15 : n15 % 2 = 1 := by decide

theorem explicit_hom3 : (1+2*n3)%16 = 1 := by decide
theorem explicit_hom5 : ((1+4*n5)*5^3)%16 = 1 := by decide
theorem explicit_hom15 : ((1+2*n3+4*n5+8*n15)*5^3)%16 = 9 := by decide

#print axioms geom_congruence
#print axioms boolWords_length
#print axioms component_flip_parity
#print axioms odd_factor
#print axioms cover_line_parity
#print axioms square_unit
#print axioms iterated_square_unit
#print axioms explicit_n3
#print axioms explicit_n5
#print axioms explicit_n15
#print axioms explicit_hom3
#print axioms explicit_hom5
#print axioms explicit_hom15
end MetabelianInteraction28
