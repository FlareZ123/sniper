import Std

namespace CenterSchur18

-- q-period coverage, and a center distance of odd q-multiple,
-- force 2q-period coverage on the integer lattice.
def Covers (P : Int → Prop) (q : Int) : Prop :=
  ∀ r : Int, 0 ≤ r → r < q → ∃ x : Int, P x ∧ ∃ k : Int, x = r + q*k

theorem lift_cover (P : Int → Prop) (q u : Int) (_hq : 0 < q)
    (hu : ∃ h : Int, u = q*(2*h+1)) (hcov : Covers P q)
    (hcenter : ∀ x : Int, P x → P (x+u) ∨ P (x-u)) : Covers P (2*q) := by
  intro r hr hr2
  let r0 := if r < q then r else r-q
  let b : Int := if r < q then 0 else 1
  have hr0 : 0 ≤ r0 ∧ r0 < q := by
    dsimp [r0]
    split <;> omega
  have hrform : r = r0 + q*b := by
    dsimp [r0,b]
    split <;> simp_all <;> omega
  obtain ⟨x,hx,k,hxk⟩ := hcov r0 hr0.1 hr0.2
  obtain ⟨h,hh⟩ := hu
  by_cases hk : (k-b) % 2 = 0
  · have he : k = b + 2*((k-b)/2) := by omega
    refine ⟨x,hx,(k-b)/2,?_⟩
    rw [hxk,hrform,he]
    grind
  · have he : k = b + 2*((k-b)/2) + 1 := by omega
    rcases hcenter x hx with hplus | hminus
    · refine ⟨x+u,hplus,(k-b)/2+h+1,?_⟩
      rw [hxk,hh,hrform,he]
      grind
    · refine ⟨x-u,hminus,(k-b)/2-h,?_⟩
      rw [hxk,hh,hrform,he]
      grind

-- Two distinct binary prefixes remain distinct after applying the
-- same bit flip (works for any coordinate of the prefix).
def flipAt (p : Nat → Bool) (i : Nat) : Nat → Bool :=
  fun j => if j=i then !p j else p j

theorem flipAt_involutive (p : Nat → Bool) (i : Nat) :
    flipAt (flipAt p i) i = p := by
  funext j
  by_cases h : j=i <;> simp [flipAt,h]

theorem flipAt_preserves_distinct (p q : Nat → Bool) (i : Nat)
    (h : p ≠ q) : flipAt p i ≠ flipAt q i := by
  intro e
  apply h
  have hh := congrArg (fun r => flipAt r i) e
  simpa [flipAt_involutive] using hh

theorem majority_two (a b c : Bool) : a=b ∨ a=c ∨ b=c := by
  cases a <;> cases b <;> cases c <;> decide

-- A transferred majority remains the majority in another triple.
theorem majority_transfer (n m : Nat) (hn : 2 ≤ n) (hm : n+m=3) : m<n := by omega

theorem no_two_groups (M : Nat → Prop)
    (sf : ∀ a b, M a → M b → ¬ M (a+b))
    (a b : Nat) (ha : M a) (hb : M b) (hs : M (a+b)) : False :=
  sf a b ha hb hs

#print axioms lift_cover
#print axioms flipAt_involutive
#print axioms flipAt_preserves_distinct
#print axioms majority_two
#print axioms majority_transfer
#print axioms no_two_groups
end CenterSchur18
