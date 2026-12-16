import Std

/-! Agent47: exact core for the fixed {1,3} modulo 8 constructions.
    Graph incidence/Euler tour and spanning-tree bridges are in the manuscript. -/
namespace PaletteCommonEight47

-- A Boolean is the sign of a spin; true means +1.
def spin (b : Bool) : Int := if b then 1 else -1

def parity : List Bool -> Bool
  | [] => false
  | b :: bs => b ^^ parity bs

def walk (b : Bool) : List Bool -> List Bool
  | [] => [b]
  | r :: rs => b :: walk (b ^^ r) rs

def transition : List Bool -> List Bool -> Prop
  | [_], [] => True
  | b :: c :: rest, r :: rs => c = (b ^^ r) ∧ transition (c :: rest) rs
  | _, _ => False

theorem walk_valid (b : Bool) (rs : List Bool) :
    transition (walk b rs) rs := by
  induction rs generalizing b with
  | nil => simp [walk, transition]
  | cons r rs ih =>
    cases rs with
    | nil => simp [walk, transition]
    | cons s ss =>
      simpa [walk, transition] using ih (b ^^ r)

def endpoint (b : Bool) : List Bool -> Bool
  | [] => b
  | r :: rs => endpoint (b ^^ r) rs

theorem endpoint_eq (b : Bool) (rs : List Bool) :
    endpoint b rs = (b ^^ parity rs) := by
  induction rs generalizing b with
  | nil => cases b <;> rfl
  | cons r rs ih =>
    simp only [endpoint, parity, ih]
    cases b <;> cases r <;> cases parity rs <;> rfl

theorem closed_walk_iff (b : Bool) (rs : List Bool) :
    endpoint b rs = b ↔ parity rs = false := by
  rw [endpoint_eq]
  cases b <;> cases parity rs <;> decide

theorem endpoint_last (b : Bool) (rs : List Bool) :
    (walk b rs).getLast? = some (endpoint b rs) := by
  induction rs generalizing b with
  | nil => rfl
  | cons r rs ih =>
    cases rs with
    | nil => rfl
    | cons s ss => simpa [walk, endpoint] using ih (b ^^ r)

-- If the two signed incidences are opposite, their contributions cancel.
theorem opposite_pair (b c : Bool) (h : c = !b) : spin b + spin c = 0 := by
  subst c
  cases b <;> decide

theorem equal_pair (b c : Bool) (h : c = b) : spin b + spin c = 2 ∨ spin b + spin c = -2 := by
  subst c
  cases b <;> decide

def pairSum : List (Bool × Bool) → Int
  | [] => 0
  | p :: ps => spin p.1 + spin p.2 + pairSum ps

def equalCount : List (Bool × Bool) → Nat
  | [] => 0
  | p :: ps => (if p.1 == p.2 then 1 else 0) + equalCount ps

theorem all_opposite_sum (ps : List (Bool × Bool)) (h : equalCount ps = 0) :
    pairSum ps = 0 := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    cases a <;> cases b <;> simp [equalCount, pairSum, spin] at h ⊢ <;>
      first | omega | exact ih h

theorem one_equal_sum (ps : List (Bool × Bool)) (h : equalCount ps = 1) :
    pairSum ps = 2 ∨ pairSum ps = -2 := by
  induction ps with
  | nil => simp [equalCount] at h
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    cases a <;> cases b <;> simp [equalCount, pairSum, spin] at h ⊢
    all_goals
      first
      | have hz : equalCount ps = 0 := by omega
        have hs := all_opposite_sum ps hz
        omega
      | exact ih h

-- Weight 1 or 3 is 2 plus a signed unit. Same-parity endpoints have even
-- degree difference; one equal pair gives a difference of ±2 modulo 4.
theorem normal_pair_valid (d : Int) (ps : List (Bool × Bool))
    (hd : d % 2 = 0) (h : equalCount ps = 1) :
    (2*d + pairSum ps) % 8 ≠ 0 := by
  rcases one_equal_sum ps h with hs | hs <;> omega

theorem exceptional_pair_valid (d : Int) (ps : List (Bool × Bool))
    (hd : d % 4 = 2) (h : equalCount ps = 0) :
    (2*d + pairSum ps) % 8 = 4 := by
  rw [all_opposite_sum ps h]
  omega

-- For p,q outer incidences of one matched edge the degree difference is p-q.
-- The Euler circuit consistency parity is M-R = sum q; one exceptional pair
-- exactly absorbs the odd value of M-sum q.
theorem euler_parity_budget (M Q R : Nat) (h : R % 2 = (M + Q) % 2) :
    (M + R) % 2 = Q % 2 := by omega

theorem special_parity_budget (M Q n : Nat) (hn : n % 2 = 0) (hp : n > 0)
    (h : (M + Q) % 2 = 1) : (M + (n-1)) % 2 = Q % 2 := by omega

-- Boundary group of k incident edges with prescribed bit sum mod 2. A group
-- is flexible exactly when it permits counts differing by two.
theorem boundary_flex (k b : Nat) (hb : b < 2) (hk : k ≥ 3) :
    ∃ t₀ t₁ : Nat, t₀ ≤ k ∧ t₁ ≤ k ∧ t₀ % 2 = b ∧ t₁ % 2 = b ∧ t₁ = t₀ + 2 := by
  exact ⟨b, b+2, by omega, by omega, by omega, by omega, rfl⟩

theorem boundary_flex_iff (k b : Nat) (hb : b < 2) (hbk : b ≤ k) :
    (∃ t₀ t₁ : Nat, t₀ ≤ k ∧ t₁ ≤ k ∧ t₀ % 2 = b ∧ t₁ % 2 = b ∧ t₁ = t₀ + 2) ↔ b+2 ≤ k := by
  constructor
  · rintro ⟨a,c,ha,hc,hab,hcb,he⟩
    omega
  · intro h
    exact ⟨b,b+2,hbk,h,by omega,by omega,rfl⟩

theorem shift_four_separates (x : Int) (h : x % 4 = 0) :
    x % 8 ≠ 0 ∨ (x+4) % 8 ≠ 0 := by omega

-- Local degree arithmetic: a row of at least three remaining edges realizes
-- any red-count residue mod four (and hence any compatible weight mod eight).
theorem row_residue (d x t : Nat) (hd : d ≥ 4) (hx : x ≤ 1) :
    ∃ r : Nat, r ≤ d-1 ∧ (x+r) % 4 = t % 4 := by
  refine ⟨(t % 4 + 4 - x) % 4, ?_, ?_⟩ <;> omega

theorem even_defect_center (d : Nat) (hd : d ≥ 4) (he : d % 2 = 0) :
    ∃ r : Nat, r ≤ d ∧ (d+2*r) % 8 = 0 := by
  refine ⟨(4-(d/2)%4)%4, ?_, ?_⟩ <;> omega

theorem degree_two_odd_count (r : Nat) (h : r ≤ 2) (hp : r % 2 = 1) :
    (2+2*r) % 8 = 4 := by omega

-- A degree-three neighbor can vary its high bit precisely when the fixed
-- center-edge bit equals its prescribed parity.
theorem degree_three_flexible (b : Nat) (hb : b < 2) :
    (b+0) % 2 = b ∧ (b+2) % 2 = b ∧
    (3+2*(b+2)) % 8 = (3+2*b+4) % 8 := by omega

theorem degree_three_rigid (b x r : Nat) (hb : b < 2) (hx : x < 2)
    (hr : r ≤ 2) (hne : x ≠ b) (hp : (x+r)%2 = b) : r = 1 := by omega

-- With all neighbors cubic, choosing one or three exceptional center edges
-- changes the center's weight by 4, so one choice separates every rigid row.
theorem cubic_rigid_uniform (d b : Nat) (hd : d ≥ 3) (hb : b < 2) :
    let r₁ := if b=0 then 1 else d-1
    let r₃ := if b=0 then 3 else d-3
    let w := 3+2*(2-b)
    r₁ ≤ d ∧ r₃ ≤ d ∧ r₁%2 = r₃%2 ∧
    ((d+2*r₁)%8 ≠ w%8 ∨ (d+2*r₃)%8 ≠ w%8) := by
  dsimp
  by_cases h : b=0 <;> simp [h] <;> omega

#print axioms closed_walk_iff
#print axioms walk_valid
#print axioms endpoint_last
#print axioms one_equal_sum
#print axioms normal_pair_valid
#print axioms exceptional_pair_valid
#print axioms euler_parity_budget
#print axioms special_parity_budget
#print axioms boundary_flex_iff
#print axioms shift_four_separates
#print axioms row_residue
#print axioms even_defect_center
#print axioms degree_two_odd_count
#print axioms degree_three_flexible
#print axioms degree_three_rigid
#print axioms cubic_rigid_uniform
end PaletteCommonEight47
