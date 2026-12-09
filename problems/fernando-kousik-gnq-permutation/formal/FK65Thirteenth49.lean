import Std
open Lean.Grind
namespace FK65Thirteenth49
set_option maxHeartbeats 0

-- A signed little-endian bit word: no nonnegativity assumption on digits.
def weighted : List Int → Int
  | [] => 0
  | d :: ds => d + 2 * weighted ds

def CarryPath : List Int → Int → Int → Prop
  | [], c, f => c = f
  | d :: ds, c, f => ∃ a : Int, d+c = 2*a ∧ CarryPath ds a f

-- The exact integral carry criterion, valid also for negative exponents.
theorem carryPath_iff (ds : List Int) (c f : Int) :
    CarryPath ds c f ↔ weighted ds + c = (2:Int)^ds.length * f := by
  induction ds generalizing c with
  | nil => simp [CarryPath, weighted]
  | cons d ds ih =>
    simp only [CarryPath, weighted, List.length_cons, Int.pow_succ]
    constructor
    · rintro ⟨a, ha, hp⟩
      have h := (ih a).mp hp
      rw [show (2:Int)^ds.length * 2 * f = 2 * ((2:Int)^ds.length * f) by grind]
      omega
    · intro h
      rw [show (2:Int)^ds.length * 2 * f = 2 * ((2:Int)^ds.length * f) by grind] at h
      let a := (2:Int)^ds.length * f - weighted ds
      refine ⟨a, ?_, (ih a).mpr ?_⟩ <;> dsimp [a] <;> omega

theorem cyclicCarry_iff (ds : List Int) (c : Int) :
    CarryPath ds c c ↔ weighted ds = ((2:Int)^ds.length - 1)*c := by
  rw [carryPath_iff]
  rw [Int.sub_mul, Int.one_mul]
  omega

theorem cyclicCarry_exists (ds : List Int) :
    (∃ c : Int, CarryPath ds c c) ↔ ((2:Int)^ds.length - 1) ∣ weighted ds := by
  simp only [cyclicCarry_iff, Dvd.dvd]

theorem cyclicCarry_unique (ds : List Int) (hn : ds.length > 0) (c f : Int)
    (hc : CarryPath ds c c) (hf : CarryPath ds f f) : c = f := by
  have h := (cyclicCarry_iff ds c).mp hc
  have h' := (cyclicCarry_iff ds f).mp hf
  have hpow : (2:Int)^ds.length > 1 := by
    obtain ⟨n, he⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : ds.length ≠ 0)
    rw [he, Int.pow_succ]
    have hp : (2:Int)^n > 0 := Int.pow_pos (by decide : (0:Int) < 2)
    omega
  have hne : (2:Int)^ds.length - 1 ≠ 0 := by omega
  exact Int.eq_of_mul_eq_mul_left hne (h.symm.trans h')

-- Integral contraction into a coordinate interval after five bulk bits.
theorem contract5 (lo hi c0 c1 c2 c3 c4 c5 m1 m2 m3 m4 m5 : Int)
    (hlo : -4 ≤ lo) (hhi : hi ≤ 7) (hc0l : -4 ≤ c0) (hc0h : c0 ≤ 7)
    (h1 : lo ≤ m1 ∧ m1 ≤ hi ∧ 2*c1=c0+m1)
    (h2 : lo ≤ m2 ∧ m2 ≤ hi ∧ 2*c2=c1+m2)
    (h3 : lo ≤ m3 ∧ m3 ≤ hi ∧ 2*c3=c2+m3)
    (h4 : lo ≤ m4 ∧ m4 ≤ hi ∧ 2*c4=c3+m4)
    (h5 : lo ≤ m5 ∧ m5 ≤ hi ∧ 2*c5=c4+m5) : lo ≤ c5 ∧ c5 ≤ hi := by omega

-- Linear recurrence over GF(2), expressed by Boolean XOR.
def rhs (taps : List Nat) (f : Nat → Bool) (n : Nat) : Bool :=
  match taps with
  | [] => false
  | i :: is => Bool.xor (f (n+i)) (rhs is f n)

def Recur (d : Nat) (taps : List Nat) (f : Nat → Bool) : Prop :=
  ∀ n, f (n+d) = rhs taps f n

theorem rhs_congr (taps : List Nat) (f g : Nat → Bool) (n : Nat)
    (h : ∀ i ∈ taps, f (n+i) = g (n+i)) : rhs taps f n = rhs taps g n := by
  induction taps with
  | nil => rfl
  | cons i is ih =>
    simp only [rhs]
    rw [h i (by simp), ih (fun j hj => h j (by simp [hj]))]

theorem recurrence_unique (d : Nat) (taps : List Nat) (f g : Nat → Bool)
    (ht : ∀ i ∈ taps, i < d) (hf : Recur d taps f) (hg : Recur d taps g)
    (hb : ∀ n < d, f n = g n) : ∀ n, f n = g n := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hn : n < d
    · exact hb n hn
    · have hnd : n-d+d=n := Nat.sub_add_cancel (by omega)
      rw [← hnd, hf, hg]
      apply rhs_congr
      intro i hi
      have hlt := ht i hi
      apply ih
      omega

-- Hexadecimal P1 = 0x5d39dde4fd500c1fd00, with the leading X^74 removed.
def taps74 : List Nat := [8, 10, 11, 12, 13, 14, 15, 16, 22, 23, 32, 34, 36, 38, 39, 40, 41, 42, 43, 46, 49, 50, 51, 52, 54, 55, 56, 58, 59, 60, 63, 64, 65, 68, 70, 71, 72]

-- Exact polynomial encoding, not just a recurrence with an arbitrary tap list.
theorem taps_encoding : taps74.foldl (fun a i => a + 2^i) (2^74) = 0x5d39dde4fd500c1fd00 := by decide

theorem taps_bound : ∀ i ∈ taps74, i < 74 := by decide

theorem constant_recurrence : Recur 74 taps74 (fun _ => true) := by
  intro n
  change true = rhs taps74 (fun _ => true) n
  simp [rhs, taps74, Bool.xor]

theorem extend74 (f : Nat → Bool) (hr : Recur 74 taps74 f)
    (hb : ∀ n < 74, f n = true) : ∀ n, f n = true :=
  recurrence_unique 74 taps74 f (fun _ => true) taps_bound hr constant_recurrence hb

-- All required multiples of 13 are covered by the isolated boundary and tail.
theorem cover13 (k : Nat) (hk : k ≥ 2) (hm : k % 13 = 0) :
    k = 13 ∨ k ≥ 26 := by omega

-- Explicit dependency/coverage statement for the complete original classification.
-- Each hXX is the exact previously established degree case; this does not assert
-- that the analytic field and geometric arguments were kernel checked here.
theorem assemble (perm : Nat → Nat → Prop)
    (h4 : ∀ e > 3, perm 2 e ↔ e = 5)
    (h8 : ∀ e > 3, ¬ perm 3 e)
    (hlarge : ∀ k ≥ 4, ∀ e, (e ≥ 14 ∨ e = 12) → ¬ perm k e)
    (hquartic : ∀ k ≥ 4, ∀ e, (e = 4 ∨ e = 8) → ¬ perm k e)
    (hsmall : ∀ k ≥ 4, ∀ e, (e = 5 ∨ e = 6 ∨ e = 7 ∨ e = 9 ∨ e = 10 ∨ e = 11) → ¬ perm k e)
    (h13res : ∀ k ≥ 4, perm k 13 → k % 13 = 0)
    (h13base : ¬ perm 13 13)
    (h13tail : ∀ k ≥ 26, ¬ perm k 13)
    (k e : Nat) (hk : k ≥ 2) (he : e > 3) :
    perm k e ↔ k = 2 ∧ e = 5 := by
  by_cases hk2 : k = 2
  · subst k; simpa using h4 e he
  by_cases hk3 : k = 3
  · subst k; exact ⟨fun h => False.elim (h8 e he h), by omega⟩
  have hk4 : k ≥ 4 := by omega
  constructor
  · intro hp
    by_cases hL : e ≥ 14 ∨ e = 12
    · exact False.elim (hlarge k hk4 e hL hp)
    by_cases hQ : e = 4 ∨ e = 8
    · exact False.elim (hquartic k hk4 e hQ hp)
    by_cases hS : e = 5 ∨ e = 6 ∨ e = 7 ∨ e = 9 ∨ e = 10 ∨ e = 11
    · exact False.elim (hsmall k hk4 e hS hp)
    have he13 : e = 13 := by omega
    subst e
    rcases cover13 k hk (h13res k hk4 hp) with h | h
    · subst k; exact False.elim (h13base hp)
    · exact False.elim (h13tail k h hp)
  · omega

#print axioms carryPath_iff
#print axioms cyclicCarry_iff
#print axioms cyclicCarry_exists
#print axioms cyclicCarry_unique
#print axioms contract5
#print axioms recurrence_unique
#print axioms taps_encoding
#print axioms taps_bound
#print axioms constant_recurrence
#print axioms extend74
#print axioms cover13
#print axioms assemble
end FK65Thirteenth49
