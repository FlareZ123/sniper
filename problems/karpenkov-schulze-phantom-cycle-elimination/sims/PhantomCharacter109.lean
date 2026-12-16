import Std

/- Independent finite-witness certificate for Karpenkov--Schulze §7.
   No axioms beyond those reported by #print axioms, no native_decide.
   The paper proof supplies the arbitrary-phantom subtorus reduction. -/
namespace PhantomCharacter109

abbrev Point := Int × Int

def bracket (a b c : Point) : Int :=
  (b.1-a.1)*(c.2-a.2)-(b.2-a.2)*(c.1-a.1)

def base : Array Point := #[(0,0),(11,0),(0,13),(-28,27),(6,-25),(36,-42),
  (42,33),(-64,-33),(-28,-35),(-8,-64),(38,-48),(4,19),
  (-24,-68),(45,34),(-18,-77),(-15,-27),(-53,-36),(15,79)]

def placement (k : Fin 5) : Array Point :=
  match k.val with
  | 0 => base
  | 1 => base.set! 6 (37,28)
  | 2 => base.set! 9 (-8,-69)
  | 3 => base.set! 12 (-25,-73)
  | _ => base.set! 15 (-17,-32)

def pt (P : Array Point) (j : Nat) : Point := P[j]!

def openTriples (P : Array Point) : Bool :=
  P.size == 18 && (List.range 18).all (fun i => (List.range 18).all (fun j =>
    (List.range 18).all (fun k =>
      if i < j && j < k then bracket (pt P i) (pt P j) (pt P k) != 0 else true)))

def modPt (P : Array Point) (i : Fin 4) (j : Nat) : Point := pt P (6+3*i.val+j)

def ceva (P : Array Point) (i : Fin 4) : Rat :=
  let a := modPt P i 0
  let b := modPt P i 1
  let c := modPt P i 2
  let num := bracket a b (pt P 1) * bracket b c (pt P 2) * bracket c a (pt P 0)
  let den := bracket a b (pt P 0) * bracket b c (pt P 1) * bracket c a (pt P 2)
  (num : Rat) / (den : Rat)

def center (i : Fin 4) : Point :=
  match i.val with
  | 0 => (-14,-11)
  | 1 => (2,16)
  | 2 => (-6,-17)
  | _ => (-5,-9)

def concurrent (P : Array Point) (i : Fin 4) : Bool :=
  (List.range 3).all (fun j =>
    bracket (pt P j) (modPt P i j) (center i) == 0 && modPt P i j != center i)

def ratio (i : Fin 4) : Rat :=
  match i.val with
  | 0 => 70518 / 64523
  | 1 => 11470 / 10521
  | 2 => 29563 / 29220
  | _ => 168285 / 161516

def variantIndex (i : Fin 4) : Fin 5 := ⟨i.val+1, by omega⟩

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem all_bracket_open : ∀ k : Fin 5, openTriples (placement k) = true := by decide

theorem unaffected_concurrence : ∀ k : Fin 5, ∀ i : Fin 4,
  k ≠ variantIndex i → concurrent (placement k) i = true := by decide

theorem every_witness_has_concurrence : ∀ k : Fin 5, ∃ i : Fin 4,
  concurrent (placement k) i = true := by decide

theorem base_ceva : ∀ i : Fin 4, ceva (placement 0) i = 1 := by decide +kernel

theorem variant_ceva : ∀ i j : Fin 4,
  ceva (placement (variantIndex i)) j = if i = j then ratio i else 1 := by decide +kernel

theorem ratio_gt_one : ∀ i : Fin 4, 1 < ratio i := by decide +kernel

/- Arbitrary integer exponent relations after clearing negative powers.
   The exponent sign is not bounded: p and n are arbitrary Nat vectors.
   The sign/constant s is arbitrary rational, not merely ±1. -/
def monomial (x : Fin 4 → Rat) (e : Fin 4 → Nat) : Rat :=
  x 0 ^ e 0 * x 1 ^ e 1 * x 2 ^ e 2 * x 3 ^ e 3

theorem one_pow (n : Nat) : (1 : Rat)^n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [Rat.pow_succ, ih]

theorem rat_lt_trans {a b c : Rat} (hab : a < b) (hbc : b < c) : a < c := by
  apply Rat.not_le.mp
  intro hca
  exact (Rat.not_le.mpr hab) (Rat.le_trans (Rat.le_of_lt hbc) hca)

theorem rat_pow_strict (q : Rat) (hq : 1 < q) (a b : Nat) (hab : a < b) :
  q^a < q^b := by
  have hp : 0 < q := rat_lt_trans (by decide : (0 : Rat) < 1) hq
  have step (k : Nat) : q^k < q^(k+1) := by
    have h := Rat.mul_lt_mul_of_pos_left hq (Rat.pow_pos (n := k) hp)
    simpa [Rat.pow_succ, Rat.mul_one] using h
  induction b with
  | zero => omega
  | succ b ih =>
    by_cases h : a = b
    · subst a; exact step b
    · exact rat_lt_trans (ih (by omega)) (step b)

theorem rat_pow_injective (q : Rat) (hq : 1 < q) (a b : Nat) (h : q^a = q^b) : a = b := by
  by_cases hn : a = b
  · exact hn
  · rcases Nat.lt_or_gt_of_ne hn with hab | hba
    · have hc := rat_pow_strict q hq a b hab
      rw [h] at hc
      exact False.elim (Rat.lt_irrefl hc)
    · have hc := rat_pow_strict q hq b a hba
      rw [h] at hc
      exact False.elim (Rat.lt_irrefl hc)

theorem monomial_base (e : Fin 4 → Nat) :
  monomial (ceva (placement 0)) e = 1 := by
  simp [monomial, base_ceva, one_pow]

theorem monomial_variant (i : Fin 4) (e : Fin 4 → Nat) :
  monomial (ceva (placement (variantIndex i))) e = (ratio i) ^ e i := by
  have h : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by
    have hh := i.isLt
    omega
  rcases h with h | h | h | h <;> subst i <;>
    simp [monomial, variant_ceva, one_pow]

theorem all_character_relations_trivial (s : Rat) (p n : Fin 4 → Nat)
    (h : ∀ k : Fin 5, s * monomial (ceva (placement k)) p = monomial (ceva (placement k)) n) :
    s = 1 ∧ p = n := by
  have hs : s = 1 := by simpa [monomial_base] using h 0
  refine ⟨hs, ?_⟩
  funext i
  apply rat_pow_injective (ratio i) (ratio_gt_one i)
  simpa [hs, monomial_variant] using h (variantIndex i)

#print axioms all_bracket_open
#print axioms unaffected_concurrence
#print axioms every_witness_has_concurrence
#print axioms base_ceva
#print axioms variant_ceva
#print axioms ratio_gt_one
#print axioms rat_pow_injective
#print axioms all_character_relations_trivial
end PhantomCharacter109
