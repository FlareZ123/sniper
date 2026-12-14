import Std

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace BipartiteFIDOM80

def Independent {V : Type} (adj : V → V → Prop) (s : V → Prop) : Prop :=
  ∀ u v, s u → s v → ¬ adj u v

def Dominating {V : Type} (adj : V → V → Prop) (s : V → Prop) : Prop :=
  ∀ v, s v ∨ ∃ u, s u ∧ adj u v

def Passive {V : Type} (adj : V → V → Prop) (side : V → Bool)
    (seed : V → Prop) (v : V) : Prop :=
  side v = false ∧ ∀ u, seed u → ¬ adj u v

def Active {V : Type} (adj : V → V → Prop) (side : V → Bool)
    (seed : V → Prop) (v : V) : Prop :=
  side v = true ∧ ∀ u, Passive adj side seed u → ¬ adj u v

def Closure {V : Type} (adj : V → V → Prop) (side : V → Bool)
    (seed : V → Prop) (v : V) : Prop :=
  Passive adj side seed v ∨ Active adj side seed v

theorem closure_contains_seed {V : Type} (adj : V → V → Prop)
    (side : V → Bool) (seed : V → Prop)
    (sym : ∀ u v, adj u v → adj v u)
    (hs : ∀ v, seed v → side v = true) :
    ∀ v, seed v → Active adj side seed v := by
  intro v hv
  exact ⟨hs v hv, fun u hu huv => hu.2 v hv (sym u v huv)⟩

theorem closure_independent_dominating {V : Type} (adj : V → V → Prop)
    (side : V → Bool) (seed : V → Prop)
    (sym : ∀ u v, adj u v → adj v u)
    (bip : ∀ u v, adj u v → side u ≠ side v)
    (hs : ∀ v, seed v → side v = true) :
    Independent adj (Closure adj side seed) ∧ Dominating adj (Closure adj side seed) := by
  classical
  constructor
  · intro u v hu hv huv
    rcases hu with hu | hu <;> rcases hv with hv | hv
    · exact bip u v huv (hu.1.trans hv.1.symm)
    · exact hv.2 u hu huv
    · exact hu.2 v hv (sym u v huv)
    · exact bip u v huv (hu.1.trans hv.1.symm)
  · intro v
    by_cases h : side v = true
    · by_cases ha : ∃ u, Passive adj side seed u ∧ adj u v
      · obtain ⟨u, hu, huv⟩ := ha
        exact Or.inr ⟨u, Or.inl hu, huv⟩
      · exact Or.inl (Or.inr ⟨h, fun u hu huv => ha ⟨u, hu, huv⟩⟩)
    · have h' : side v = false := by cases hv : side v <;> simp_all
      by_cases hp : ∃ u, seed u ∧ adj u v
      · obtain ⟨u, hu, huv⟩ := hp
        exact Or.inr ⟨u, Or.inr (closure_contains_seed adj side seed sym hs u hu), huv⟩
      · exact Or.inl (Or.inl ⟨h', fun u hu huv => hp ⟨u, hu, huv⟩⟩)

def TwinFree {V : Type} (adj : V → V → Prop) : Prop :=
  ∀ u v, (∀ w, adj u w ↔ adj v w) → u = v

def AtMostThree {V : Type} (adj : V → V → Prop) : Prop :=
  ∀ u a b c, a ≠ b → a ≠ c → b ≠ c → adj u a → adj u b → adj u c →
    ∀ z, adj u z → z = a ∨ z = b ∨ z = c

theorem distinct_pairs {V : Type} (adj : V → V → Prop) (v w x : V)
    (a b c d : V) (ht : TwinFree adj) (hwx : w ≠ x)
    (hw : ∀ u, adj w u ↔ u = v ∨ u = a ∨ u = b)
    (hx : ∀ u, adj x u ↔ u = v ∨ u = c ∨ u = d) :
    ¬ ((a = c ∧ b = d) ∨ (a = d ∧ b = c)) := by
  intro h
  apply hwx
  apply ht
  intro u
  rw [hw, hx]
  rcases h with ⟨ha,hb⟩ | ⟨ha,hb⟩
  · simp [ha,hb]
  · simp [ha,hb, or_comm]

theorem no_common_other_neighbor {V : Type} (adj : V → V → Prop)
    (v u a b c : V) (sym : ∀ x y, adj x y → adj y x)
    (ht : TwinFree adj) (h3 : AtMostThree adj)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (hv : ∀ x, adj v x ↔ x = a ∨ x = b ∨ x = c)
    (hua : adj a u) (hub : adj b u) (huc : adj c u) : u = v := by
  apply ht
  intro z
  rw [hv]
  constructor
  · exact h3 u a b c hab hac hbc (sym a u hua) (sym b u hub) (sym c u huc) z
  · intro h
    rcases h with ha | hb | hc
    · rw [ha]; exact sym a u hua
    · rw [hb]; exact sym b u hub
    · rw [hc]; exact sym c u huc

-- Six labels suffice for the three unordered pairs. Independent p=1/4
-- sampling is represented by 4^6 equally likely outcomes, in compressed
-- form: each Boolean subset has multiplicity 3^(number of false bits).
abbrev Pair : Type := Fin 6 × Fin 6

def pairs : List Pair := (List.ofFn (fun i : Fin 6 => i)).flatMap fun i =>
  ((List.ofFn (fun j : Fin 6 => j)).filter (fun j => i.val < j.val)).map fun j => (i,j)

def subsets : List (List Bool) :=
  (List.range 6).foldl (fun acc _ => acc.flatMap (fun a => [false::a,true::a])) [[]]

def hit (x : List Bool) (e : Pair) : Bool := x[e.1.val]! || x[e.2.val]!

def coverMass (e f g : Pair) : Nat :=
  (subsets.map fun x => if hit x e && hit x f && hit x g then 3^(x.count false) else 0).sum

-- Four canonical shapes (3-edge simple graph of maximum degree two).
def triangle : Nat := coverMass (0,1) (1,2) (0,2)
def pathFour : Nat := coverMass (0,1) (1,2) (2,3)
def twoPlusOne : Nat := coverMass (0,1) (1,2) (3,4)
def threeDisjoint : Nat := coverMass (0,1) (2,3) (4,5)

theorem total_seed_mass : (subsets.map fun x => 3^(x.count false)).sum = 4096 := by decide
theorem triangle_mass : triangle = 640 := by decide
theorem path_four_mass : pathFour = 640 := by decide
theorem two_plus_one_mass : twoPlusOne = 532 := by decide
theorem three_disjoint_mass : threeDisjoint = 343 := by decide

-- Inclusion-exclusion mass for m overlapping pairs. Since every pair has
-- two distinct labels, no duplicate pair, and no label in all three pairs,
-- the three pairwise intersections have total size m and the full union has
-- 6-m labels. The probability of no seed on k labels is 3^k/4^k.
def emptyMass (k : Nat) : Nat := 3^k * 4^(6-k)
def ieMass (m : Nat) : Int := (4096 : Int) - 3 * Int.ofNat (emptyMass 2) +
  Int.ofNat (m * emptyMass 3 + (3-m) * emptyMass 4) -
  Int.ofNat (emptyMass (6-m))

theorem inclusion_exclusion_table : ∀ m : Fin 4,
    0 ≤ ieMass m.val ∧ ieMass m.val ≤ 640 := by decide

theorem inclusion_exclusion_values :
    ieMass 0 = 343 ∧ ieMass 1 = 532 ∧ ieMass 2 = 640 ∧ ieMass 3 = 640 := by decide

theorem marginal_bound (D a b : Nat)
    (ha : 128 * a ≤ 47 * D) (hb : 64 * b ≤ 27 * D) :
    128 * (a + b) ≤ 101 * D := by omega

theorem exceeds_target : 256 * 2 > 101 * 5 := by decide

#print axioms closure_contains_seed
#print axioms closure_independent_dominating
#print axioms distinct_pairs
#print axioms no_common_other_neighbor
#print axioms total_seed_mass
#print axioms triangle_mass
#print axioms path_four_mass
#print axioms two_plus_one_mass
#print axioms three_disjoint_mass
#print axioms inclusion_exclusion_table
#print axioms inclusion_exclusion_values
#print axioms marginal_bound
#print axioms exceeds_target

end BipartiteFIDOM80
