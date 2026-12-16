import Std

set_option warningAsError true

namespace AntichainCurvature99

variable {α : Type} (R : α → α → Prop)

def Upper (U : α → Prop) : Prop := ∀ a b, U a → R a b → U b

def Up (J : α → Prop) (b : α) : Prop := ∃ a, J a ∧ R a b

def Minimal (U : α → Prop) (a : α) : Prop := U a ∧ ∀ b, U b → R b a → b = a

theorem up_contains (refl : ∀ a, R a a) (J : α → Prop) :
    ∀ a, J a → Up R J a := by
  intro a ha
  exact ⟨a, ha, refl a⟩

theorem up_upper (trans : ∀ a b c, R a b → R b c → R a c) (J : α → Prop) :
    Upper R (Up R J) := by
  intro a b ha hab
  rcases ha with ⟨c, hc, hca⟩
  exact ⟨c, hc, trans c a b hca hab⟩

theorem up_subset {J U : α → Prop} (hu : Upper R U) (hj : ∀ a, J a → U a) :
    ∀ a, Up R J a → U a := by
  intro a ha
  rcases ha with ⟨b, hb, hba⟩
  exact hu b a (hj b hb) hba

theorem up_compatible (C : α → α → Prop) (J : α → Prop)
    (hered : ∀ a b c d, R a c → R b d → C a b → C c d)
    (hc : ∀ a b, J a → J b → C a b) :
    ∀ a b, Up R J a → Up R J b → C a b := by
  intro a b ha hb
  rcases ha with ⟨x, hx, hxa⟩
  rcases hb with ⟨y, hy, hyb⟩
  exact hered x y a b hxa hyb (hc x y hx hy)

theorem exists_minimal_below (rank : α → Nat)
    (refl : ∀ a, R a a)
    (trans : ∀ a b c, R a b → R b c → R a c)
    (strict : ∀ a b, R a b → a ≠ b → rank a < rank b)
    (U : α → Prop) (a : α) (ha : U a) :
    ∃ b, Minimal R U b ∧ R b a := by
  classical
  have claim : ∀ n : Nat, ∀ x : α, rank x = n → U x → ∃ b, Minimal R U b ∧ R b x := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro x hx hux
      by_cases hm : ∀ b, U b → R b x → b = x
      · exact ⟨x, ⟨hux, hm⟩, refl x⟩
      · have hm1 := Classical.not_forall.mp hm
        obtain ⟨y, hy⟩ := hm1
        obtain ⟨huy, hy⟩ := Classical.not_imp.mp hy
        obtain ⟨hyx, hne⟩ := Classical.not_imp.mp hy
        have hr : rank y < n := by rw [← hx]; exact strict y x hyx hne
        obtain ⟨b, hb, hby⟩ := ih (rank y) hr y rfl huy
        exact ⟨b, hb, trans b y x hby hyx⟩
  exact claim (rank a) a rfl ha

theorem up_eq_iff (rank : α → Nat)
    (refl : ∀ a, R a a)
    (trans : ∀ a b c, R a b → R b c → R a c)
    (strict : ∀ a b, R a b → a ≠ b → rank a < rank b)
    (J U : α → Prop) (hu : Upper R U) :
    (∀ a, Up R J a ↔ U a) ↔
      (∀ a, J a → U a) ∧ (∀ a, Minimal R U a → J a) := by
  constructor
  · intro h
    have hj : ∀ a, J a → U a := by
      intro a ha
      exact (h a).mp (up_contains R refl J a ha)
    refine ⟨hj, ?_⟩
    intro a ha
    obtain ⟨b, hb, hba⟩ := (h a).mpr ha.1
    have he := ha.2 b (hj b hb) hba
    rw [← he]
    exact hb
  · intro ⟨hj, hm⟩ a
    constructor
    · exact up_subset R hu hj a
    · intro ha
      obtain ⟨b, hb, hba⟩ := exists_minimal_below R rank refl trans strict U a ha
      exact ⟨b, hm b hb, hba⟩

-- If the heavy/light conflict predicate is divisibility, an occupied light
-- subset permits exactly the heavy classes outside its upward closure.
theorem heavy_allowed (J : α → Prop) (b : α) :
    (∀ a, J a → ¬ R a b) ↔ ¬ Up R J b := by
  constructor
  · intro h h'
    obtain ⟨a, ha, hab⟩ := h'
    exact h a ha hab
  · intro h a ha hab
    exact h ⟨a, ha, hab⟩

-- Normalized deletion identity, after clearing k(k+1).
theorem two_forbidden_deletion (k p0 p1 p2 : Nat) :
    k*(k+1)*p0 + (k*(k+1)*p0 + 2*k*p1 + 2*p2) =
      2*(k*(k+1)*p0 + k*p1) + 2*p2 := by
  grind

-- The exact ratio test for the mode of P2/(k+1).
theorem hypergeom_mode_identity (D z k : Int) :
    (D-z-k+1)*(k+1) + (z-1)*(k+1) =
      k*(D-k-1) + D := by
  grind

theorem hypergeom_mode_decreases (D z k : Int)
    (h : D < (z-1)*(k+1)) :
    (D-z-k+1)*(k+1) < k*(D-k-1) := by
  have he := hypergeom_mode_identity D z k
  omega

-- The square-root-free AM-GM thresholds for the low and high ranges.
theorem low_margin (k : Int) (hk : k ≥ 6) :
    (21*k+10)^2 < 441*k*(k+1) := by
  have h : 21*k > 100 := by omega
  grind

theorem high_margin (k : Int) (hk : k ≥ 2) :
    (4*k+3)^2 < 16*k*(k+2) := by
  have h : 8*k > 9 := by omega
  grind

-- Upward fixed-point rounding: the returned scaled integer is an upper bound.
def ceilDiv (a b : Nat) : Nat := (a+b-1)/b

theorem ceilDiv_upper (a b : Nat) (hb : b > 0) :
    a ≤ b * ceilDiv a b := by
  unfold ceilDiv
  have h := Nat.div_add_mod (a+b-1) b
  have hm := Nat.mod_lt (a+b-1) hb
  omega

theorem mul_upper (S A B a b : Nat) (hS : S > 0)
    (hA : a ≤ A) (hB : b ≤ B) :
    a*b ≤ S * ceilDiv (A*B) S := by
  exact Nat.le_trans (Nat.mul_le_mul hA hB) (ceilDiv_upper (A*B) S hS)

-- All cutoff constants are integer inequalities, not floating-point estimates.
theorem five_prime_high_cutoff : 4*235 < 3*458 := by decide

theorem five_prime_low_cutoff : 21*235 ≤ 20*247 := by decide

theorem five_prime_minimum : (2*3*5*7*11 : Nat) - 1*2*4*6*10 - 1 = 1829 := by decide

theorem five_prime_prime_bound (p : Nat) (hp : p ≥ 3) :
    40*p ≤ (p+1)*(p+2)*(p+3) := by
  have h1 : p+1 ≥ 4 := by omega
  have h2 : (p+2)*(p+3) ≥ 10*p := by
    obtain ⟨q, hq⟩ : ∃ q : Nat, p = q+3 := ⟨p-3, by omega⟩
    rw [hq]
    simp [Nat.add_mul, Nat.mul_add, Nat.mul_comm]
    omega
  exact Nat.le_trans (by omega : 40*p ≤ 4*((p+2)*(p+3)))
    (by simpa [Nat.mul_assoc] using Nat.mul_le_mul_right ((p+2)*(p+3)) h1)

-- Literal five-bit compatibility and complete complement-pair enumeration.
def orientations : Nat → Nat → List Nat → List (List Nat)
  | 0, _, L => [L]
  | k+1, i, L =>
    let choices := [i, 31-i]
    choices.flatMap fun v =>
      if L.all (fun u => (u ||| v) != 31) then orientations k (i+1) (v::L) else []

def fiveFamilies : List (List Nat) := orientations 15 1 []
def star : List Nat := (List.range 15).map (·+1)
def minimumUpsetSize (C : List Nat) : Nat :=
  let U := star.filter (fun v => !C.contains v)
  (U.filter (fun v => U.all (fun u => u == v || (u &&& v) != u))).length

def positiveCount (m : Nat) : Nat := if m=0 then 1 else 2^(m-1)
def negativeCount (m : Nat) : Nat := if m=0 then 0 else 2^(m-1)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem five_families_exact : fiveFamilies.length = 81 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem five_positive_rows_exact : (fiveFamilies.map (positiveCount ∘ minimumUpsetSize)).sum = 236 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem five_negative_rows_exact : (fiveFamilies.map (negativeCount ∘ minimumUpsetSize)).sum = 235 := by decide

end AntichainCurvature99

#print axioms AntichainCurvature99.up_contains
#print axioms AntichainCurvature99.up_upper
#print axioms AntichainCurvature99.up_subset
#print axioms AntichainCurvature99.up_compatible
#print axioms AntichainCurvature99.exists_minimal_below
#print axioms AntichainCurvature99.up_eq_iff
#print axioms AntichainCurvature99.heavy_allowed
#print axioms AntichainCurvature99.two_forbidden_deletion
#print axioms AntichainCurvature99.hypergeom_mode_identity
#print axioms AntichainCurvature99.hypergeom_mode_decreases
#print axioms AntichainCurvature99.low_margin
#print axioms AntichainCurvature99.high_margin
#print axioms AntichainCurvature99.ceilDiv_upper
#print axioms AntichainCurvature99.mul_upper
#print axioms AntichainCurvature99.five_prime_high_cutoff
#print axioms AntichainCurvature99.five_prime_low_cutoff
#print axioms AntichainCurvature99.five_prime_minimum
#print axioms AntichainCurvature99.five_prime_prime_bound

#print axioms AntichainCurvature99.five_families_exact
#print axioms AntichainCurvature99.five_positive_rows_exact
#print axioms AntichainCurvature99.five_negative_rows_exact
