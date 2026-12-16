import Std

namespace ForestRamifiedChains57

/-- The first index at or after `lo` at which the integer arithmetic
progression `offset + i` is divisible by the positive modulus `R`. -/
def hit (R : Nat) (offset : Int) (lo : Nat) : Nat :=
  lo + ((-offset - (lo : Int)) % (R : Int)).toNat

theorem hit_spec (R : Nat) (offset : Int) (lo : Nat) (hR : 0 < R) :
    lo ≤ hit R offset lo ∧ hit R offset lo < lo + R ∧
      (offset + (hit R offset lo : Int)) % (R : Int) = 0 := by
  let z : Int := -offset - (lo : Int)
  have hp : 0 < (R : Int) := by omega
  have hz0 := Int.emod_nonneg z (by omega : (R : Int) ≠ 0)
  have hzr := Int.emod_lt_of_pos z hp
  have hcast := Int.toNat_of_nonneg hz0
  change lo ≤ lo + (z % (R : Int)).toNat ∧
    lo + (z % (R : Int)).toNat < lo + R ∧
      (offset + ((lo + (z % (R : Int)).toNat : Nat) : Int)) % (R : Int) = 0
  refine ⟨by omega, by omega, ?_⟩
  have heq : offset + ((lo + (z % (R : Int)).toNat : Nat) : Int) =
      (offset + (lo : Int)) + z % (R : Int) := by omega
  rw [heq, Int.add_emod_emod]
  have : offset + (lo : Int) + z = 0 := by dsimp [z]; omega
  rw [this]
  simp

structure Interval where
  lo : Nat
  hi : Nat
  deriving DecidableEq

/-- A positive interval of length at least R has a counted entering cut. -/
theorem interval_hit (R : Nat) (offset : Int) (a : Interval)
    (hR : 0 < R) (hlen : a.lo + R ≤ a.hi) :
    a.lo ≤ hit R offset a.lo ∧ hit R offset a.lo < a.hi ∧
      (offset + (hit R offset a.lo : Int)) % (R : Int) = 0 := by
  obtain ⟨h1, h2, h3⟩ := hit_spec R offset a.lo hR
  exact ⟨h1, by omega, h3⟩

/-- Sorted, pairwise disjoint positive intervals choose distinct cuts. -/
theorem hits_nodup (R : Nat) (offset : Int) (hR : 0 < R)
    (xs : List Interval) (hdisj : xs.Pairwise (fun a b => a.hi ≤ b.lo))
    (hsize : ∀ a ∈ xs, a.lo + R ≤ a.hi) :
    (xs.map (fun a => hit R offset a.lo)).Nodup := by
  induction xs with
  | nil => simp
  | cons a rest ih =>
    rw [List.map_cons, List.nodup_cons]
    obtain ⟨ha, hrest⟩ := List.pairwise_cons.mp hdisj
    constructor
    · intro hm
      obtain ⟨b, hb, heq⟩ := List.mem_map.mp hm
      obtain ⟨_, h1, _⟩ := interval_hit R offset a hR (hsize a (by simp))
      obtain ⟨h2, _, _⟩ := hit_spec R offset b.lo hR
      have hs := ha b hb
      omega
    · apply ih hrest
      intro b hb
      exact hsize b (by simp [hb])

/-- A list of disjoint good intervals cannot outnumber the counted cuts.
This is the finite combinatorial core of the unit-transit chain discount;
negative integer cut exponents are allowed. -/
theorem unit_interval_count (R N : Nat) (offset : Int) (hR : 0 < R)
    (xs : List Interval) (hdisj : xs.Pairwise (fun a b => a.hi ≤ b.lo))
    (hsize : ∀ a ∈ xs, a.lo + R ≤ a.hi)
    (hbound : ∀ a ∈ xs, a.hi ≤ N) :
    xs.length ≤ ((List.range N).filter
      (fun (i : Nat) => decide ((offset + (i : Int)) % (R : Int) = 0))).length := by
  have hn := hits_nodup R offset hR xs hdisj hsize
  have hs : (xs.map (fun a => hit R offset a.lo)) ⊆
      ((List.range N).filter (fun (i : Nat) => decide ((offset + (i : Int)) % (R : Int) = 0))) := by
    intro j hj
    obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hj
    obtain ⟨_, h1, h2⟩ := interval_hit R offset a hR (hsize a ha)
    have hb := hbound a ha
    simp [List.mem_filter, List.mem_range, h2, show hit R offset a.lo < N by omega]
  have hc := List.Nodup.length_le_of_subset hn hs
  simpa using hc

/-- The primitive witness is odd and strictly beyond 2B+1. -/
theorem primitive_threshold (B order ell : Nat) (horder : 2*B < order)
    (hprime : order < ell) (hodd : ell % 2 = 1) : 2*B+3 ≤ ell := by omega

/-- The ramified valuation cap is incompatible with a sufficiently
small marked-plus-terminal budget.  V is a positive integral valuation. -/
theorem effective_budget_contradiction (B order ell J Ltr V : Nat)
    (horder : 2*B < order) (hprime : order < ell) (hodd : ell % 2 = 1)
    (hV : 1 ≤ V) (hcap : (ell - 1)*V + 1 ≤ J + Ltr)
    (hsmall : J + Ltr ≤ 2*B+2) : False := by
  have h := primitive_threshold B order ell horder hprime hodd
  have hm := Nat.mul_le_mul_left (ell-1) hV
  omega

/-- In a thin star, the number of internal vertices is at most the
number of leaves plus one. For three or more leaves this meets the
improved isolated-leaf bound at every rank. -/
theorem thin_star_budget (I L r : Nat) (hL : 3 ≤ L) (hr : 1 ≤ r)
    (hthin : I ≤ L+1) : I ≤ 2*r*(L-1) := by
  rw [Nat.mul_assoc]
  have hm := Nat.mul_le_mul_right (L-1) hr
  omega

/-- The handshaking bound J <= L-2 for junctions, together with at
most one terminal surcharge per leaf, meets the improved threshold. -/
theorem junction_budget (J Ltr L r : Nat) (hL : 3 ≤ L) (hr : 1 ≤ r)
    (hj : J ≤ L-2) (ht : Ltr ≤ L) : J+Ltr ≤ 2*r*(L-1) := by
  rw [Nat.mul_assoc]
  have hm := Nat.mul_le_mul_right (L-1) hr
  omega

#print axioms hit_spec
#print axioms interval_hit
#print axioms hits_nodup
#print axioms unit_interval_count
#print axioms primitive_threshold
#print axioms effective_budget_contradiction
#print axioms thin_star_budget
#print axioms junction_budget
end ForestRamifiedChains57
