import Std

namespace Paving60

/-- The arithmetic obstruction: a disjoint packing with the lower count forced
by the graph lifting argument is impossible for a cocircuit of dimension >=3.
The ambient dimension is a+b, with a=n-m-r+2 and b=m+r-2. -/
theorem packingImpossible (q r m a : Nat)
    (hq : 2 ≤ q) (hr : 2 ≤ r) (hm : 3 ≤ m) (ha : 2 ≤ a)
    (hpack : (q ^ (r * (m-1))-1) * (q^a-1) ≤ q ^ (a + (m+r-2))) : False := by
  have he : m+r-2+1 ≤ r*(m-1) := by
    have hrm : (m-2) ≤ (r-1)*(m-2) := by
      calc
        m-2 = 1*(m-2) := by simp
        _ ≤ (r-1)*(m-2) := Nat.mul_le_mul_right _ (by omega)
    have heq : r*(m-1) = (r-1)*(m-2)+m+r-2 := by
      have h1 : r = (r-1)+1 := by omega
      have h2 : m-1 = (m-2)+1 := by omega
      calc
        r*(m-1) = ((r-1)+1)*((m-2)+1) := by rw [← h1, ← h2]
        _ = (r-1)*(m-2)+m+r-2 := by
          rw [Nat.add_mul, Nat.mul_add]; omega
    omega
  let b := m+r-2
  have hb : 1 ≤ b := by dsimp [b]; omega
  have hqa : 4 ≤ q^a := by
    have h1 : 2^2 ≤ q^2 := Nat.pow_le_pow_left hq 2
    have h2 : q^2 ≤ q^a := Nat.pow_le_pow_right (by omega) ha
    omega
  have hqb : 2 ≤ q^b := by
    calc
      2 ≤ q := hq
      _ = q^1 := by simp
      _ ≤ q^b := Nat.pow_le_pow_right (by omega) hb
  have hp : q^(b+1) ≤ q^(r*(m-1)) := Nat.pow_le_pow_right (by omega) he
  have hp2 := Nat.mul_le_mul_right (q^a-1) (Nat.sub_le_sub_right hp 1)
  have hp3 : 2*q^b ≤ q^(b+1) := by
    rw [Nat.pow_add, Nat.pow_one, Nat.mul_comm (q^b) q]
    exact Nat.mul_le_mul_right _ hq
  have hp4 := Nat.mul_le_mul_right (q^a-1) (Nat.sub_le_sub_right hp3 1)
  have hprod : q^a * q^b < (2*q^b-1)*(q^a-1) := by
    have hsmall : 2*(q^a-2) ≤ q^b*(q^a-2) := Nat.mul_le_mul_right _ hqb
    have h1 : (2*q^b-1)*(q^a-1) = 2*q^b*(q^a-1)-(q^a-1) := by
      rw [Nat.mul_sub_right_distrib, Nat.one_mul]
    have h2 : 2*q^b*(q^a-1) = q^a*q^b + q^b*(q^a-2) := by
      have hh : 2*(q^a-1) = q^a+(q^a-2) := by omega
      calc
        2*q^b*(q^a-1) = q^b*(2*(q^a-1)) := by ac_rfl
        _ = q^b*(q^a+(q^a-2)) := by rw [hh]
        _ = q^a*q^b + q^b*(q^a-2) := by rw [Nat.mul_add, Nat.mul_comm (q^b) (q^a)]
    rw [h1,h2]
    omega
  change (q ^ (r * (m-1))-1) * (q^a-1) ≤ q^(a+b) at hpack
  rw [Nat.pow_add q a] at hpack
  omega

/-- The nonzero-vector packing bound, not assumed as a cardinal inequality.
Each block is an actual finite enumeration with no repeated points, and
pairwise disjointness is explicit. -/
theorem flattenNodup {α : Type} (blocks : List (List α))
    (inside : ∀ b ∈ blocks, b.Nodup)
    (apart : blocks.Pairwise (fun b c => ∀ x ∈ b, ∀ y ∈ c, x ≠ y)) :
    blocks.flatten.Nodup := by
  induction blocks with
  | nil => simp
  | cons b bs ih =>
    rw [List.pairwise_cons] at apart
    rw [List.flatten_cons, List.nodup_append]
    refine ⟨inside b (by simp), ih (fun c hc => inside c (by simp [hc])) apart.2, ?_⟩
    intro x hx y hy
    obtain ⟨c, hc, hyc⟩ := List.mem_flatten.mp hy
    exact apart.1 c hc x hx y hyc

theorem flattenLower {α : Type} (blocks : List (List α)) (k : Nat)
    (sizes : ∀ b ∈ blocks, k ≤ b.length) :
    blocks.length * k ≤ blocks.flatten.length := by
  induction blocks with
  | nil => simp
  | cons b bs ih =>
    have hb := sizes b (by simp)
    have hs := ih (fun c hc => sizes c (by simp [hc]))
    rw [List.length_cons, Nat.add_mul, List.flatten_cons, List.length_append]
    omega

theorem finitePacking {α : Type} (ambientPts : List α) (blocks : List (List α))
    (count minimum : Nat) (many : count ≤ blocks.length)
    (sizes : ∀ b ∈ blocks, minimum ≤ b.length)
    (inside : ∀ b ∈ blocks, b.Nodup)
    (apart : blocks.Pairwise (fun b c => ∀ x ∈ b, ∀ y ∈ c, x ≠ y))
    (contained : ∀ b ∈ blocks, b ⊆ ambientPts) :
    count * minimum ≤ ambientPts.length := by
  have hn := flattenNodup blocks inside apart
  have hsub : blocks.flatten ⊆ ambientPts := by
    intro x hx
    obtain ⟨b, hb, hxb⟩ := List.mem_flatten.mp hx
    exact contained b hb hxb
  exact Nat.le_trans (Nat.mul_le_mul_right _ many)
    (Nat.le_trans (flattenLower blocks minimum sizes) (hn.length_le_of_subset hsub))

/-- Paving's elementary graph-lift reduction. Here `int` is the dimension
of intersection and `sub` means inclusion. The premises are local
subspace laws, not the desired transitivity conclusion. -/
theorem circuitInOneSlice {S : Type} (r : Nat)
    (dim : S → Nat) (int : S → S → Nat) (sub : S → S → Prop)
    (circuit : S → Prop) (D X : S)
    (slice : dim X = r+1) (one : int X D = 1)
    (cover : ∃ C, circuit C ∧ sub C X)
    (paving : ∀ C, circuit C → r ≤ dim C)
    (monoDim : ∀ A B, sub A B → dim A ≤ dim B)
    (monoInt : ∀ A B, sub A B → int A D ≤ int B D)
    (equalDim : ∀ A B, sub A B → dim A = dim B → A = B)
    (noOne : ∀ C, circuit C → int C D ≠ 1) :
    ∃ C, circuit C ∧ sub C X ∧ dim C = r ∧ int C D = 0 := by
  obtain ⟨C, hc, hcx⟩ := cover
  have hmin := paving C hc
  have hmax := monoDim C X hcx
  have hint := monoInt C X hcx
  have hn := noOne C hc
  have hd : dim C = r := by
    by_cases he : dim C = r
    · exact he
    · exfalso
      have heq : dim C = dim X := by omega
      have hsame := equalDim C X hcx heq
      subst C
      exact hn one
  exact ⟨C, hc, hcx, hd, by omega⟩

/-- If a second cocircuit intersects D, the explicit geometric bridge gives
one (r+1)-slice all of whose transverse r-subspaces meet the second
cocircuit in a line. The proof uses the graph-lift theorem above. -/
theorem isolation {S : Type} (r : Nat)
    (dim : S → Nat) (int : S → S → Nat) (sub : S → S → Prop)
    (circuit cocircuit : S → Prop) (D : S)
    (hD : cocircuit D)
    (cover : ∀ X, dim X = r+1 → ∃ C, circuit C ∧ sub C X)
    (paving : ∀ C, circuit C → r ≤ dim C)
    (monoDim : ∀ A B, sub A B → dim A ≤ dim B)
    (monoInt : ∀ A B, sub A B → int A D ≤ int B D)
    (equalDim : ∀ A B, sub A B → dim A = dim B → A = B)
    (noOne : ∀ C E, circuit C → cocircuit E → int C E ≠ 1)
    (graphBridge : ∀ E, cocircuit E → E ≠ D → 0 < int D E →
      ∃ X, dim X = r+1 ∧ int X D = 1 ∧
        ∀ C, sub C X → dim C = r → int C D = 0 → int C E = 1) :
    ∀ E, cocircuit E → E ≠ D → int D E = 0 := by
  intro E hE hne
  by_cases h : int D E = 0
  · exact h
  · exfalso
    obtain ⟨X, hx, hi, hbridge⟩ := graphBridge E hE hne (by omega)
    obtain ⟨C, hc, hcx, hd, hd0⟩ := circuitInOneSlice r dim int sub circuit D X
      hx hi (cover X hx) paving monoDim monoInt equalDim (fun C hc => noOne C D hc hD)
    exact noOne C E hc hE (hbridge C hcx hd hd0)

/-- Combine actual list packing with the exponential bound. -/
theorem dimensionAtMostTwo {α : Type} (q r m a : Nat)
    (hq : 2 ≤ q) (hr : 2 ≤ r) (ha : 2 ≤ a)
    (ambientPts : List α) (blocks : List (List α))
    (ambient : ambientPts.length ≤ q^(a+(m+r-2)))
    (many : q^(r*(m-1))-1 ≤ blocks.length)
    (sizes : ∀ b ∈ blocks, q^a-1 ≤ b.length)
    (inside : ∀ b ∈ blocks, b.Nodup)
    (apart : blocks.Pairwise (fun b c => ∀ x ∈ b, ∀ y ∈ c, x ≠ y))
    (contained : ∀ b ∈ blocks, b ⊆ ambientPts) : m ≤ 2 := by
  by_cases h : m ≤ 2
  · exact h
  · exfalso
    exact packingImpossible q r m a hq hr (by omega) ha
      (Nat.le_trans (finitePacking ambientPts blocks _ _ many sizes inside apart contained) ambient)

/-- The elementary dimension bookkeeping after small-cocircuit isolation.
A second large flat disjoint from a dimension-two cocircuit has dual
dimension at least n-r; all large flats now have dual dimension <=2. -/
theorem corankTwo (n r h' : Nat) (hr : 2 ≤ r)
    (hl : r ≤ h') (hcross : n-2+h' ≤ n+(r-2))
    (hn : r+2 ≤ n) (hsmall : n-h' ≤ 2) : n-r = 2 := by omega

end Paving60
#print axioms Paving60.packingImpossible
#print axioms Paving60.flattenNodup
#print axioms Paving60.flattenLower
#print axioms Paving60.finitePacking
#print axioms Paving60.circuitInOneSlice
#print axioms Paving60.isolation
#print axioms Paving60.dimensionAtMostTwo
#print axioms Paving60.corankTwo
