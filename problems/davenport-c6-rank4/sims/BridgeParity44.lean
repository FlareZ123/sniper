import Lean
open Lean.Grind

set_option maxHeartbeats 2000000

namespace BridgeParity44

/-- Integer parity of a sum weighted by odd cardinalities. -/
theorem weighted_odd_parity (L : List (Int × Int))
    (h : forall x, x ∈ L -> Exists fun t : Int => x.2=2*t+1) :
    Exists fun z : Int => (L.map (fun x => x.1*x.2)).sum =
      (L.map Prod.fst).sum+2*z := by
  induction L with
  | nil => exact Exists.intro 0 (by decide)
  | cons a L ih =>
    have ha := h a (by simp)
    have hL : forall x, x ∈ L -> Exists fun t : Int => x.2=2*t+1 := by
      intro x hx
      exact h x (by simp [hx])
    obtain ⟨t,ht⟩ := ha
    obtain ⟨z,hz⟩ := ih hL
    refine Exists.intro (a.1*t+z) ?_
    simp [ht,hz]
    grind

/-- Complementary weights cancel for middle-sized bridge sets. -/
theorem middle_complement (w : Int) : (6-3)*w+(6-3)*(-w)=0 := by grind

/-- Family of nonzero cube masks encoded as bits; disjoint union-free. -/
def member (family u : Nat) : Bool := Nat.testBit family (u-1)
def familySize (k family : Nat) : Nat :=
  ((List.range (2^k)).drop 1).countP (member family)
def unionFree (k family : Nat) : Bool :=
  let U := (List.range (2^k)).drop 1
  U.all (fun a => U.all (fun b =>
    !(member family a && member family b && Nat.land a b == 0 &&
      member family (Nat.lor a b))))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cube_three_bound :
    (List.range 128).all (fun f => !unionFree 3 f || familySize 3 f <= 4) = true := by decide

/-- A multiple of a positive modulus strictly inside its modulus interval is zero. -/
theorem small_mod_zero (p m : Int) (_hp : 0 < p)
    (hl : -p < m) (hu : m < p) (h : m % p = 0) : m=0 := by
  by_cases hm : 0 <= m
  . have he := Int.emod_eq_of_lt hm hu
    omega
  . have h0 : 0 <= m+p := by omega
    have h1 : m+p < p := by omega
    have he := Int.emod_eq_of_lt h0 h1
    have h2 : (m+p)%p=0 := by
      rw [Int.add_emod,h]
      simp
    omega

/-- The only possible signed total in the bounded interval is -1 or p-1. -/
theorem signed_total_cases (p w : Int) (hp : 0 < p)
    (hl : -p < w) (hu : w < p) (h : (w+1)%p=0) :
    w = -1 \/ w = p-1 := by
  by_cases he : w+1=p
  . exact Or.inr (by omega)
  . have h0 : -p < w+1 := by omega
    have h1 : w+1 < p := by omega
    have hz := small_mod_zero p (w+1) hp h0 h1 h
    exact Or.inl (by omega)

/-- Small numerical contradiction used when exact moment sums lift. -/
theorem odd_sum_not_minus_one (z : Int) (h : 2*z = -1) : False := by omega

#print axioms weighted_odd_parity
#print axioms middle_complement
#print axioms cube_three_bound
#print axioms small_mod_zero
#print axioms signed_total_cases
#print axioms odd_sum_not_minus_one
end BridgeParity44
