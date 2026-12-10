import Std

namespace RowSplit6

-- Graph cost, with actual edge identities and either orientation.
def disagree {L : Type} [DecidableEq L] (a b : L) : Nat :=
  if a = b then 0 else 1

structure EdgeLabel (V : Type) where
  left : V
  right : V

def edgeCost {V L : Type} [DecidableEq L] (x : V → L) (e : EdgeLabel V) : Nat :=
  disagree (x e.left) (x e.right)

inductive Walk {V E : Type} (edges : E → EdgeLabel V) : V → V → List E → Prop
  | nil (u : V) : Walk edges u u []
  | forward {u v w : V} {e : E} {es : List E}
      (hu : (edges e).left = u) (hv : (edges e).right = v)
      (h : Walk edges v w es) : Walk edges u w (e :: es)
  | backward {u v w : V} {e : E} {es : List E}
      (hu : (edges e).right = u) (hv : (edges e).left = v)
      (h : Walk edges v w es) : Walk edges u w (e :: es)

def cost {E : Type} (c : E → Nat) (es : List E) : Nat := (es.map c).sum

theorem disagree_symm {L : Type} [DecidableEq L] (a b : L) :
    disagree a b = disagree b a := by
  by_cases h : a = b
  · subst b; simp [disagree]
  · simp [disagree, h, Ne.symm h]

theorem walk_crosses {V E L : Type} [DecidableEq L] (edges : E → EdgeLabel V)
    (x : V → L) {u v : V} {es : List E}
    (w : Walk edges u v es) (hne : x u ≠ x v) :
    1 ≤ cost (fun e => edgeCost x (edges e)) es := by
  induction w with
  | nil u => exact False.elim (hne rfl)
  | @forward u v w e es hu hv h ih =>
    simp only [cost, List.map_cons, List.sum_cons, edgeCost, hu, hv]
    by_cases he : x u = x v
    · have hne' : x v ≠ x w := by simpa [he] using hne
      have hh := ih hne'
      simp only [cost, edgeCost] at hh
      omega
    · simp [disagree, he]
  | @backward u v w e es hu hv h ih =>
    simp only [cost, List.map_cons, List.sum_cons, edgeCost, hu, hv]
    rw [disagree_symm (x v) (x u)]
    by_cases he : x u = x v
    · have hne' : x v ≠ x w := by simpa [he] using hne
      have hh := ih hne'
      simp only [cost, edgeCost] at hh
      omega
    · simp [disagree, he]

theorem cost_append {E : Type} (c : E → Nat) (as bs : List E) :
    cost c (as ++ bs) = cost c as + cost c bs := by
  simp [cost, List.sum_append]

theorem cost_perm {E : Type} (c : E → Nat) {as bs : List E}
    (p : as.Perm bs) : cost c as = cost c bs := by
  induction p with
  | nil => rfl
  | cons x p ih => simp only [cost, List.map_cons, List.sum_cons] at *; omega
  | swap x y l => simp only [cost, List.map_cons, List.sum_cons]; omega
  | trans p q hp hq => exact hp.trans hq

theorem paths_cost {E : Type} (c : E → Nat) (paths : List (List E))
    (h : ∀ p ∈ paths, 1 ≤ cost c p) :
    paths.length ≤ cost c paths.flatten := by
  induction paths with
  | nil => simp [cost]
  | cons p ps ih =>
    have hp := h p (by simp)
    have hps := ih (fun q hq => h q (by simp [hq]))
    simp only [List.length_cons, List.flatten_cons, cost_append]
    omega

-- The permutation premise is an explicit no-double-counting witness:
-- all edge IDs consist of the disjoint path IDs and unused IDs.
theorem disjoint_walk_charge {V E L : Type} [DecidableEq L]
    (edges : E → EdgeLabel V) (x : V → L) (paths : List (List E)) (all unused : List E)
    (cover : all.Perm (paths.flatten ++ unused))
    (witness : ∀ p ∈ paths, ∃ u v, Walk edges u v p ∧ x u ≠ x v) :
    paths.length ≤ cost (fun e => edgeCost x (edges e)) all := by
  let c := fun e => edgeCost x (edges e)
  have h : ∀ p ∈ paths, 1 ≤ cost c p := by
    intro p hp
    obtain ⟨u,v,w,hne⟩ := witness p hp
    exact walk_crosses edges x w hne
  have h₁ := paths_cost c paths h
  have h₂ := cost_perm c cover
  rw [cost_append] at h₂
  change paths.length ≤ cost c all
  omega

-- The two layers are needed for arbitrary fields, not just binary.
theorem sum_ge_member (ns : List Nat) (m : Nat) (hm : m ∈ ns) : m ≤ ns.sum := by
  induction ns with
  | nil => simp at hm
  | cons n ns ih =>
    simp only [List.mem_cons] at hm
    rw [List.sum_cons]
    rcases hm with he | he
    · omega
    · have := ih he; omega

theorem small_classes (ns : List Nat) (d : Nat)
    (h : ∀ n ∈ ns, 2*n ≤ d) :
    (ns.map (fun n => min n (d-n))).sum = ns.sum := by
  induction ns with
  | nil => rfl
  | cons n ns ih =>
    have hn := h n (by simp)
    have he : min n (d-n) = n := Nat.min_eq_left (by omega)
    have hh := ih (fun a ha => h a (by simp [ha]))
    simp only [List.map_cons, List.sum_cons, he, hh]

theorem plurality_bound (ns : List Nat) (m : Nat)
    (hm : m ∈ ns) (hmax : ∀ n ∈ ns, n ≤ m) :
    ns.sum-m ≤ (ns.map (fun n => min n (ns.sum-n))).sum := by
  let d := ns.sum
  change d-m ≤ (ns.map (fun n => min n (d-n))).sum
  by_cases h : 2*m ≤ d
  · have hs := small_classes ns d (fun n hn => by have := hmax n hn; omega)
    rw [hs]
    change d-m ≤ d
    omega
  · have he : min m (d-m) = d-m := Nat.min_eq_right (by omega)
    have hmem : min m (d-m) ∈ ns.map (fun n => min n (d-n)) :=
      List.mem_map.mpr ⟨m, hm, rfl⟩
    rw [← he]
    exact sum_ge_member _ _ hmem

theorem two_layer_charge (d m layer1 layer2 lower : Nat)
    (hp : d-m ≤ lower) (h1 : lower ≤ 2*layer1) (h2 : lower ≤ 2*layer2) :
    d-m ≤ layer1+layer2 := by omega

-- Exact rank arithmetic for series subdivisions.  A and B are core
-- elements fully assigned to the respective sides; S are split pairs.
theorem allocate_split (a b s : Nat) (hm : 4 ≤ a+b+s)
    (hx : 2 ≤ a+s) (hy : 2 ≤ b+s) :
    ∃ q : Nat, q ≤ s ∧ 2 ≤ a+q ∧ 2 ≤ b+(s-q) := by
  by_cases ha : 2 ≤ a
  · exact ⟨0, by omega, by omega, by omega⟩
  · exact ⟨2-a, by omega, by omega, by omega⟩

theorem split_rank_bound (a b s r ra rb : Nat)
    (hm : 4 ≤ a+b+s) (hx : 2 ≤ a+s) (hy : 2 ≤ b+s)
    (core : ∀ q : Nat, q ≤ s → 2 ≤ a+q → 2 ≤ b+(s-q) →
      r+2 ≤ ra+q+rb+(s-q)) : r+2 ≤ ra+rb+s := by
  obtain ⟨q,hq,hqa,hqb⟩ := allocate_split a b s hm hx hy
  have h := core q hq hqa hqb
  omega

theorem low_split_separation (a b s r ra rb : Nat)
    (hm : 4 ≤ a+b+s)
    (core : ∀ q : Nat, q ≤ s → 2 ≤ a+q → 2 ≤ b+(s-q) →
      r+2 ≤ ra+q+rb+(s-q))
    (low : ra+rb+s ≤ r+1) : a+s ≤ 1 ∨ b+s ≤ 1 := by
  by_cases ha : a+s ≤ 1
  · exact Or.inl ha
  · by_cases hb : b+s ≤ 1
    · exact Or.inr hb
    · have hc := split_rank_bound a b s r ra rb hm (by omega) (by omega) core
      omega

-- Deletion of two elements in a simple 3-connected core retains full
-- rank: the pair has rank two and the partition's connectivity is >=2.
theorem delete_pair_rank (r complementRank : Nat)
    (upper : complementRank ≤ r) (separation : r+2 ≤ 2+complementRank) :
    complementRank = r := by omega

-- Global rank-sum inequality: lM is the original partition connectivity,
-- lEq is the sum of local equality-block connectivities, and extra is
-- the additional independent kernel relations modulo equality columns.
-- The paper proves the four lower bounds on extra by literal port coordinates.
theorem global_connectivity (ox oy r k rx ry lM lEq extra : Nat)
    (hm : 4 ≤ ox+oy) (order : ox ≤ oy)
    (rankSum : r+k+lM+lEq+extra ≤ rx+ry)
    (coreLarge : 2 ≤ ox → 2 ≤ oy → 2 ≤ lM)
    (coreSingle : ox = 1 → 1 ≤ lM)
    (oneWhole : ox = 1 → lEq = 0 → 1 ≤ extra)
    (zeroWhole : ox = 0 → lEq = 0 → 2 ≤ extra)
    (zeroSplit : ox = 0 → lEq = 1 → 1 ≤ extra) :
    r+k+2 ≤ rx+ry := by
  by_cases h0 : ox = 0
  · by_cases he0 : lEq = 0
    · have := zeroWhole h0 he0; omega
    · by_cases he1 : lEq = 1
      · have := zeroSplit h0 he1; omega
      · omega
  · by_cases h1 : ox = 1
    · have hc := coreSingle h1
      by_cases he : lEq = 0
      · have := oneWhole h1 he; omega
      · omega
    · have := coreLarge (by omega) (by omega)
      omega

-- Rounding preserves the minimum cost of a distinguished nonzero
-- coefficient.  The marked threshold is then attained by adjoining a
-- minimum marked word to the actual ordinary-row basis (weights <=3).
theorem rounding_cost (eqCost clauseCost rounded changed : Nat)
    (paths : changed ≤ eqCost) (damage : rounded ≤ clauseCost+changed) :
    rounded ≤ eqCost+clauseCost := by omega

theorem marked_threshold {C : Type} (marked : C → Prop) (weight : C → Nat)
    (basis : List C → Prop) (d t : Nat)
    (basisMarked : ∀ B, basis B → ∃ c ∈ B, marked c)
    (minMarked : ∀ c, marked c → d ≤ weight c)
    (attain : ∃ B, basis B ∧ ∀ c ∈ B, weight c ≤ d) :
    (∃ B, basis B ∧ ∀ c ∈ B, weight c ≤ t) ↔ d ≤ t := by
  constructor
  · intro h
    obtain ⟨B,hB,hshort⟩ := h
    obtain ⟨c,hc,hm⟩ := basisMarked B hB
    exact Nat.le_trans (minMarked c hm) (hshort c hc)
  · intro h
    obtain ⟨B,hB,hshort⟩ := attain
    exact ⟨B,hB,fun c hc => Nat.le_trans (hshort c hc) h⟩

-- Fixed-factor NCP separation at exact Lambda=9+3d.  Integer rho is
-- enough for any prescribed real constant factor by taking a ceiling.
theorem exact_gap_transfer (k d rho : Nat) (hk : 1 ≤ k)
    (hgap : (4*rho+1)*k < d) : rho*(9+3*k) < 9+3*d := by
  have h1 : rho ≤ rho*k := by simpa using Nat.mul_le_mul_left rho hk
  rw [Nat.add_mul, Nat.one_mul, Nat.mul_assoc] at hgap
  rw [Nat.mul_add, show rho*9 = 9*rho by omega, show rho* (3*k) = 3*(rho*k) by ac_rfl]
  omega

-- The improved reduction uses one marker column and no padding pairs.
-- The wheel triples the minimum marked cost, then cubic row splitting
-- preserves it. A two-sided approximation with integer factor rho is
-- separated by applying this lemma with rho squared.
theorem sharp_gap_transfer (k d rho : Nat) (hk : 1 ≤ k)
    (hgap : (2*rho+1)*k < d) : rho*(3+3*k) < 3+3*d := by
  have h1 : rho ≤ rho*k := by simpa using Nat.mul_le_mul_left rho hk
  rw [Nat.add_mul, Nat.one_mul, Nat.mul_assoc] at hgap
  rw [Nat.mul_add, show rho*3 = 3*rho by omega, show rho*(3*k) = 3*(rho*k) by ac_rfl]
  omega

#print axioms disagree_symm
#print axioms walk_crosses
#print axioms cost_perm
#print axioms paths_cost
#print axioms disjoint_walk_charge
#print axioms plurality_bound
#print axioms two_layer_charge
#print axioms allocate_split
#print axioms split_rank_bound
#print axioms low_split_separation
#print axioms delete_pair_rank
#print axioms global_connectivity
#print axioms rounding_cost
#print axioms marked_threshold
#print axioms exact_gap_transfer
#print axioms sharp_gap_transfer

end RowSplit6
