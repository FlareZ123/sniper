import Std
namespace UnitWitness112

-- Each selected region owns a unit witness, and pairwise disjointness makes
-- the witnesses distinct. The parking argument establishes these hypotheses.
theorem witness_bound (regions : List (List Nat)) (units : List Nat)
    (w : List Nat → Nat)
    (hw : ∀ r ∈ regions, w r ∈ r ∧ w r ∈ units)
    (hd : regions.Pairwise (fun a b => ∀ x ∈ a, x ∉ b)) :
    regions.length ≤ units.length := by
  have hmap : (regions.map w).Nodup := by
    rw [List.Nodup, List.pairwise_map]
    apply List.Pairwise.imp_of_mem _ hd
    intro a b ha hb hdis heq
    have hwa := (hw a ha).1
    have hwb := (hw b hb).1
    exact hdis (w a) hwa (heq ▸ hwb)
  have hsub : regions.map w ⊆ units := by
    intro x hx
    obtain ⟨r, hr, rfl⟩ := List.mem_map.mp hx
    exact (hw r hr).2
  simpa using hmap.length_le_of_subset hsub

-- At the last remaining double in an isolated region, all preceding counts
-- are <=1, hence the carry is zero, and an eligible opening is a unit.
def carry : List Nat → Nat → Nat
  | [], q => q
  | x :: xs, q => carry xs (q + x - 1)

theorem flat_prefix_zero (xs : List Nat) (h : ∀ x ∈ xs, x ≤ 1) :
    carry xs 0 = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx : x ≤ 1 := h x (by simp)
    have hz : 0 + x - 1 = 0 := by omega
    simp only [carry, hz]
    exact ih (fun y hy => h y (by simp [hy]))

theorem unit_opening (q : Nat) (hq : q = 0) :
    q + 2 - 1 = 1 ∧ (q + 2 - 1) + 0 - 1 = 0 := by omega

theorem extra_cap (ordinary special o B v : Nat)
    (ho : ordinary ≤ o) (hs : special ≤ B + v) :
    ordinary + special ≤ o + B + v := by omega

-- The carry-three residual for one inherited singleton, B=1.
theorem outside_three (t e : Int) (he : e ≥ 1) (hne : e ≠ 3) :
    t ≤ (2*t+1-e+1)/2 ∨ t+3-e ≤ (2*t+1-e+1)/2 := by omega

theorem idle_singleton (t e : Int) (he : e ≥ 1) :
    t ≤ (2*t+1-e+1)/2 ∨ t+2-e ≤ (2*t+1-e+1)/2 := by omega

theorem carry_three_indices (t u v K L z o m : Int)
    (hv : u+v=1) (hL : L=1+u+K) (hm : m=L-2)
    (hz : z=t-1) (ho : o=t+v-K) :
    K=m+v ∧ o=t-m ∧ (2*t+1-3+1)/2=t-1 := by omega

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def layout (t m : Nat) : Nat := fac (m+2) / 2 * fac (t-m)
def cap (t m v : Nat) : Nat := min (t/2+1+v) (t-m+1+v)
def oddBound (t m v : Nat) : Nat :=
  let M := min (t-1) (m+2)
  let a := cap t m v
  2*(2-v)*M*(M+2)*fac (t-m)*fac a ^ ((m+v)/a)*fac ((m+v)%a)

def checkSmall : Bool :=
  (List.range 9).all fun i =>
    let t := i+13
    (List.range (t-1)).all fun j =>
      let m := j+2
      (List.range 2).all fun v =>
        min (layout t m) (oddBound t m v) ≤ fac (t-1)

-- All 13<=t<=21, 2<=m<=t, both singleton parities.
theorem small_scalar : checkSmall = true := by decide

theorem large_base_even : 4*21*23*fac 13*fac 10 ≤ fac 21 := by decide
theorem large_base_odd : 4*22*24*fac 13*fac 11 ≤ fac 22 := by decide

#print axioms witness_bound
#print axioms flat_prefix_zero
#print axioms unit_opening
#print axioms extra_cap
#print axioms outside_three
#print axioms idle_singleton
#print axioms carry_three_indices
#print axioms small_scalar
#print axioms large_base_even
#print axioms large_base_odd
end UnitWitness112
