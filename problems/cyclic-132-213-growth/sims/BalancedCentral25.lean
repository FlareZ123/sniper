import Std

/-! Independent review: central reduction for reverse-layered permutations.
    Positions are zero based. Zero-length layers are harmless, which permits
    uniform formulas even when a layer vanishes. No mathlib is required. -/
namespace BalancedCentral25


def layerMap : List Nat -> Nat -> Nat
  | [], _ => 0
  | a :: p, i => if i < a then p.sum + i else layerMap p (i-a)

theorem layerMap_lt (p : List Nat) (i : Nat) (hi : i < p.sum) :
    layerMap p i < p.sum := by
  induction p generalizing i with
  | nil => simp at hi
  | cons a p ih =>
    simp only [List.sum_cons] at hi ⊢
    simp only [layerMap]
    split <;> rename_i h
    · omega
    · have h' : i-a < p.sum := by omega
      have := ih (i-a) h'
      omega

theorem append_left (p q : List Nat) (i : Nat) (hi : i < p.sum) :
    layerMap (p++q) i = layerMap p i + q.sum := by
  induction p generalizing i with
  | nil => simp at hi
  | cons a p ih =>
    simp only [List.cons_append, layerMap, List.sum_append, List.sum_cons] at hi ⊢
    split <;> rename_i h
    · omega
    · apply ih
      omega

theorem append_right (p q : List Nat) (i : Nat) (hi : p.sum <= i) :
    layerMap (p++q) i = layerMap q (i-p.sum) := by
  induction p generalizing i with
  | nil => simp
  | cons a p ih =>
    simp only [List.sum_cons] at hi ⊢
    simp only [List.cons_append, layerMap]
    rw [ite_eq_right (by omega)]
    rw [ih (i-a) (by omega)]
    congr 1
    omega

theorem zero_layer (p q : List Nat) (i : Nat) :
    layerMap (p++0::q) i = layerMap (p++q) i := by
  by_cases h : i < p.sum
  · rw [append_left p (0::q) i h, append_left p q i h]
    simp
  · have h' : p.sum <= i := by omega
    rw [append_right p (0::q) i h', append_right p q i h']
    simp [layerMap]

-- The map of a positive composition is a permutation of its positions:
-- the two image intervals in the recursive definition are disjoint.
theorem layerMap_injective (p : List Nat) (i j : Nat)
    (hi : i < p.sum) (hj : j < p.sum)
    (h : layerMap p i = layerMap p j) : i = j := by
  induction p generalizing i j with
  | nil => simp at hi
  | cons a p ih =>
    simp only [List.sum_cons] at hi hj
    simp only [layerMap] at h
    split at h <;> split at h <;> rename_i h1 h2
    · omega
    · have := layerMap_lt p (j-a) (by omega)
      omega
    · have := layerMap_lt p (i-a) (by omega)
      omega
    · have := ih (i-a) (j-a) (by omega) (by omega) h
      omega

theorem layerMap_surjective (p : List Nat) (j : Nat) (hj : j < p.sum) :
    exists i, i < p.sum ∧ layerMap p i = j := by
  induction p with
  | nil => simp at hj
  | cons a p ih =>
    simp only [List.sum_cons] at hj ⊢
    by_cases h : j < p.sum
    · obtain ⟨i,hi,he⟩ := ih h
      refine ⟨a+i, by omega, ?_⟩
      simp only [layerMap, ite_eq_right (by omega : ¬ a+i < a)]
      rwa [show a+i-a=i by omega]
    · refine ⟨j-p.sum, by omega, ?_⟩
      simp only [layerMap, ite_eq_left (by omega : j-p.sum < a)]
      omega

-- Undirected connectivity on the permutation graph. For a finite
-- permutation this is equivalent to membership in one cycle.
inductive Reach (f : Nat -> Nat) (n : Nat) : Nat -> Nat -> Prop
  | refl (i : Nat) (hi : i < n) : Reach f n i i
  | edge (i : Nat) (hi : i < n) (hj : f i < n) : Reach f n i (f i)
  | symm {i j : Nat} : Reach f n i j -> Reach f n j i
  | trans {i j k : Nat} : Reach f n i j -> Reach f n j k -> Reach f n i k

def Cyclic (p : List Nat) : Prop :=
  forall i j, i < p.sum -> j < p.sum -> Reach (layerMap p) p.sum i j

theorem reach_bounds {f : Nat -> Nat} {n i j : Nat} (h : Reach f n i j) :
    i < n ∧ j < n := by
  induction h with
  | refl _ hi => exact ⟨hi,hi⟩
  | edge _ hi hj => exact ⟨hi,hj⟩
  | symm _ ih => exact ⟨ih.2,ih.1⟩
  | trans _ _ ih1 ih2 => exact ⟨ih1.1,ih2.2⟩

theorem reach_map {f g : Nat -> Nat} {n m : Nat} (hmap : Nat -> Nat)
    (hb : forall i, i < n -> hmap i < m)
    (he : forall i, i < n -> f i < n -> Reach g m (hmap i) (hmap (f i)))
    {i j : Nat} (h : Reach f n i j) : Reach g m (hmap i) (hmap j) := by
  induction h with
  | refl i hi => exact Reach.refl _ (hb i hi)
  | edge i hi hj => exact he i hi hj
  | symm _ ih => exact Reach.symm ih
  | trans _ _ ih1 ih2 => exact Reach.trans ih1 ih2

-- Delete [cut,cut+d). Every deleted point maps to a survivor.
def liftPos (cut d i : Nat) : Nat := if i < cut then i else i+d

def projPos (cut d i : Nat) : Nat :=
  if i < cut+d then i else i-d

-- projPos maps a deleted point to the label of its immediate successor
-- (which is i+d). It is therefore i, not i-d, on the deleted interval.
theorem proj_lift (cut d i : Nat) : projPos cut d (liftPos cut d i) = i := by
  simp only [projPos, liftPos]
  split <;> rename_i h
  · rw [ite_eq_left (by omega)]
  · rw [ite_eq_right (by omega)]
    omega

theorem lift_lt {cut d m i : Nat} (hi : i < m) : liftPos cut d i < m+d := by
  simp only [liftPos]
  split <;> omega

theorem proj_lt {cut d m i : Nat} (hc : cut+d <= m) (hi : i < m+d) :
    projPos cut d i < m := by
  simp only [projPos]
  split <;> omega

theorem lift_proj_survivor {cut d i : Nat} (h : i < cut ∨ cut+d <= i) :
    liftPos cut d (projPos cut d i) = i := by
  rcases h with h|h
  · simp [projPos,liftPos, ite_eq_left (by omega : i < cut+d), ite_eq_left h]
  · simp [projPos,liftPos,ite_eq_right (by omega : ¬i < cut+d), ite_eq_right (by omega : ¬i-d < cut)]
    omega

theorem lift_proj_deleted {cut d i : Nat} (h1 : cut <= i) (h2 : i < cut+d) :
    liftPos cut d (projPos cut d i) = i+d := by
  simp [projPos, liftPos, ite_eq_left h2, ite_eq_right (by omega : ¬i < cut)]

-- The local permutation maps in three position regions.
theorem map_left (p q : List Nat) (a i : Nat) (h : i < p.sum) :
    layerMap (p++a::q) i = layerMap p i + a + q.sum := by
  rw [append_left p (a::q) i h]
  simp [Nat.add_assoc]

theorem map_mid (p q : List Nat) (a i : Nat) (h1 : p.sum <= i)
    (h2 : i < p.sum+a) :
    layerMap (p++a::q) i = q.sum + (i-p.sum) := by
  rw [append_right p (a::q) i h1]
  simp only [layerMap]
  rw [ite_eq_left (by omega)]

theorem map_right (p q : List Nat) (a i : Nat) (h : p.sum+a <= i) :
    layerMap (p++a::q) i = layerMap q (i-(p.sum+a)) := by
  rw [append_right p (a::q) i (by omega)]
  simp only [layerMap]
  rw [ite_eq_right (by omega)]
  congr 1
  omega

-- The key commuting identity: after deletion and contraction, the
-- projected old successor of every surviving vertex is the new successor.
theorem central_commute (p q : List Nat) (b d i : Nat)
    (hr : q.sum = p.sum+d) (hi : i < (p++b::q).sum) :
    projPos (p.sum+b) d
        (layerMap (p++(b+d)::q) (liftPos (p.sum+b) d i)) =
      layerMap (p++b::q) i := by
  by_cases hl : i < p.sum
  · rw [show liftPos (p.sum+b) d i = i by simp [liftPos,ite_eq_left (by omega : i < p.sum+b)]]
    rw [map_left p q (b+d) i hl, map_left p q b i hl]
    simp only [projPos]
    rw [ite_eq_right (by omega)]
    omega
  · have h1 : p.sum <= i := by omega
    by_cases hm : i < p.sum+b
    · rw [show liftPos (p.sum+b) d i = i by simp [liftPos,hm]]
      rw [map_mid p q (b+d) i h1 (by omega), map_mid p q b i h1 hm]
      simp only [projPos]
      rw [ite_eq_left (by omega)]
    · rw [show liftPos (p.sum+b) d i = i+d by simp [liftPos,hm]]
      rw [map_right p q (b+d) (i+d) (by omega), map_right p q b i (by omega)]
      have he : i+d-(p.sum+(b+d)) = i-(p.sum+b) := by omega
      rw [he]
      have hb : i-(p.sum+b) < q.sum := by
        simp only [List.sum_append,List.sum_cons] at hi
        omega
      have hv := layerMap_lt q (i-(p.sum+b)) hb
      simp only [projPos]
      rw [ite_eq_left (by omega)]

theorem central_deleted (p q : List Nat) (b d i : Nat)
    (hr : q.sum = p.sum+d) (h1 : p.sum+b <= i) (h2 : i < p.sum+b+d) :
    layerMap (p++(b+d)::q) i = i+d := by
  rw [map_mid p q (b+d) i (by omega) (by omega)]
  omega

-- On the deleted region the projected old edge is a loop.
theorem central_project_edge (p q : List Nat) (b d i : Nat)
    (hr : q.sum = p.sum+d) (hi : i < (p++(b+d)::q).sum) :
    let c := p.sum+b
    let old := layerMap (p++(b+d)::q)
    let new := layerMap (p++b::q)
    projPos c d (old i) = projPos c d i ∨
    projPos c d (old i) = new (projPos c d i) := by
  dsimp
  by_cases hs : i < p.sum+b ∨ p.sum+b+d <= i
  · right
    have hb : projPos (p.sum+b) d i < (p++b::q).sum := by
      apply proj_lt
      · simp only [List.sum_append,List.sum_cons]; omega
      · simp only [List.sum_append,List.sum_cons] at hi ⊢; omega
    have h := central_commute p q b d (projPos (p.sum+b) d i) hr hb
    rwa [lift_proj_survivor hs] at h
  · left
    have h1 : p.sum+b <= i := by omega
    have h2 : i < p.sum+b+d := by omega
    rw [central_deleted p q b d i hr h1 h2]
    simp only [projPos]
    rw [ite_eq_left h2, ite_eq_right (by omega)]
    omega

-- The full universal graph-surgery result: no assumption that the
-- input is cyclic, only the stated relation of side sizes.
theorem central_subtraction (p q : List Nat) (b d : Nat)
    (hr : q.sum = p.sum+d) : Cyclic (p++(b+d)::q) ↔ Cyclic (p++b::q) := by
  let oldp := p++(b+d)::q
  let newp := p++b::q
  let c := p.sum+b
  let n := newp.sum
  let f := layerMap oldp
  let g := layerMap newp
  let e := liftPos c d
  let r := projPos c d
  have hsize : oldp.sum = n+d := by simp [oldp,newp,n,List.sum_append]; omega
  have hc : c+d <= n := by simp [c,n,newp,List.sum_append]; omega
  have he : forall i, i < n -> e i < oldp.sum := by
    intro i hi; rw [hsize]; exact lift_lt hi
  have hb : forall i, i < oldp.sum -> r i < n := by
    intro i hi; rw [hsize] at hi; exact proj_lt hc hi
  have hproj : forall i, i < n -> r (e i) = i := by
    intro i _; exact proj_lift c d i
  have hjoin : forall i, i < oldp.sum -> Reach f oldp.sum i (e (r i)) := by
    intro i hi
    by_cases h : i < c ∨ c+d <= i
    · change Reach f oldp.sum i (liftPos c d (projPos c d i))
      rw [lift_proj_survivor h]
      exact Reach.refl _ hi
    · change Reach f oldp.sum i (liftPos c d (projPos c d i))
      have h1 : c <= i := by omega
      have h2 : i < c+d := by omega
      rw [lift_proj_deleted h1 h2]
      have hh : f i = i+d := central_deleted p q b d i hr h1 h2
      rw [← hh]
      exact Reach.edge _ hi (layerMap_lt oldp i hi)
  constructor
  · intro h i j hi hj
    have hstep : forall k, k < oldp.sum -> f k < oldp.sum ->
          Reach g n (r k) (r (f k)) := by
      intro k hk hk'
      rcases central_project_edge p q b d k hr hk with hh|hh
      · change r (f k) = r k at hh
        rw [hh]
        exact Reach.refl _ (hb k hk)
      · change r (f k) = g (r k) at hh
        rw [hh]
        exact Reach.edge _ (hb k hk) (layerMap_lt newp _ (hb k hk))
    have hp := reach_map r hb hstep (h (e i) (e j) (he i hi) (he j hj))
    rwa [hproj i hi,hproj j hj] at hp
  · intro h i j hi hj
    have hstep : forall k, k < n -> g k < n ->
          Reach f oldp.sum (e k) (e (g k)) := by
      intro k hk _
      have hcomm : r (f (e k)) = g k := central_commute p q b d k hr hk
      rw [← hcomm]
      exact Reach.trans (Reach.edge _ (he k hk) (layerMap_lt oldp _ (he k hk)))
        (hjoin _ (layerMap_lt oldp _ (he k hk)))
    exact Reach.trans (hjoin i hi) (Reach.trans
      (reach_map e he hstep (h (r i) (r j) (hb i hi) (hb j hj)))
      (Reach.symm (hjoin j hj)))

-- Repeated Euclidean subtraction. This is the actual unbounded modular
-- reduction, not a bounded instance check.
theorem central_multiples (p q : List Nat) (r d k : Nat)
    (hr : q.sum = p.sum+d) : Cyclic (p++(r+k*d)::q) ↔ Cyclic (p++r::q) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.succ_mul, ← Nat.add_assoc]
    exact (central_subtraction p q (r+k*d) d hr).trans ih

theorem central_mod (p q : List Nat) (a d : Nat)
    (hr : q.sum = p.sum+d) : Cyclic (p++a::q) ↔ Cyclic (p++(a%d)::q) := by
  have h := central_multiples p q (a%d) d (a/d) hr
  rw [Nat.mul_comm (a/d) d, Nat.mod_add_div] at h
  exact h

-- Insert the compensator between the (possibly zero) remainder and the
-- right list. This yields exactly the smaller balanced target.
theorem central_equalize (p q : List Nat) (a d : Nat)
    (hd : 0 < d) (hr : q.sum = p.sum+d) :
    Cyclic (p++a::q) ↔ Cyclic (p++(a%d)::(d-a%d)::q) := by
  have hm := Nat.mod_lt a hd
  let r := a%d
  have hs : q.sum = (p++[r]).sum+(d-r) := by
    simp [List.sum_append]; omega
  have h := central_subtraction (p++[r]) q 0 (d-r) hs
  simp only [Nat.zero_add,List.append_assoc,List.singleton_append] at h
  have h0 : Cyclic (p++r::0::q) ↔ Cyclic (p++r::q) := by
    have e : layerMap (p++r::0::q) = layerMap (p++r::q) := by
      funext i
      simpa only [List.append_assoc,List.singleton_append] using zero_layer (p++[r]) q i
    have s : (p++r::0::q).sum = (p++r::q).sum := by simp [List.sum_append]
    unfold Cyclic
    rw [e,s]
  exact (central_mod p q a d hr).trans (h.trans h0).symm

theorem equalize_size (p q : List Nat) (a d : Nat)
    (hd : 0 < d) (hr : q.sum = p.sum+d) (ha : d < a) :
    (p++(a%d)::(d-a%d)::q).sum = 2*q.sum ∧
    (p++(a%d)::(d-a%d)::q).sum < (p++a::q).sum ∧
    (p++[a%d,d-a%d]).sum = q.sum := by
  have hm := Nat.mod_lt a hd
  simp only [List.sum_append,List.sum_cons,List.sum_nil]
  omega

-- Reversal is the inverse permutation, not a second unrelated map.
theorem reverse_inverse (p : List Nat) (i : Nat) (hi : i < p.sum) :
    layerMap p.reverse (layerMap p i) = i := by
  induction p generalizing i with
  | nil => simp at hi
  | cons a p ih =>
    simp only [List.sum_cons] at hi
    rw [List.reverse_cons]
    simp only [layerMap]
    by_cases h : i < a
    · rw [ite_eq_left h]
      have hr : p.reverse.sum = p.sum := List.sum_reverse p
      rw [append_right p.reverse [a] _ (by omega)]
      simp only [hr,layerMap,List.sum_nil]
      rw [ite_eq_left (by omega)]
      omega
    · rw [ite_eq_right h]
      have hu : i-a < p.sum := by omega
      have hb := layerMap_lt p (i-a) hu
      have hr : p.reverse.sum = p.sum := List.sum_reverse p
      rw [append_left p.reverse [a] _ (by omega)]
      rw [ih (i-a) hu]
      simp
      omega

theorem cyclic_reverse (p : List Nat) : Cyclic p.reverse ↔ Cyclic p := by
  have hforward : forall q : List Nat, Cyclic q -> Cyclic q.reverse := by
    intro q h i j hi hj
    have hs : q.reverse.sum = q.sum := List.sum_reverse q
    rw [hs] at hi hj
    have hstep : forall k, k < q.sum -> layerMap q k < q.sum ->
          Reach (layerMap q.reverse) q.reverse.sum k (layerMap q k) := by
      intro k hk hk'
      apply Reach.symm
      have hh := Reach.edge (f := layerMap q.reverse) (n := q.reverse.sum)
        (layerMap q k) (by omega) (layerMap_lt q.reverse _ (by omega))
      rwa [reverse_inverse q k hk] at hh
    exact reach_map id (by intro k hk; simp; omega) (by
      intro k hk hk'; exact hstep k hk hk') (h i j hi hj)
  constructor
  · intro h
    simpa using hforward p.reverse h
  · exact hforward p

-- A positive central block with equal side sums contains a fixed vertex.
-- In a composition of size greater than one it rules out cyclicity.
theorem fixed_reach {f : Nat -> Nat} {n x i j : Nat}
    (hinj : forall u v, u < n -> v < n -> f u = f v -> u=v)
    (hfix : f x = x) (hx : x < n) (h : Reach f n i j) : i=x ↔ j=x := by
  induction h with
  | refl _ _ => rfl
  | edge k hk hk' =>
    constructor
    · intro he; simpa [he] using hfix
    · intro he; exact hinj k x hk hx (he.trans hfix.symm)
  | symm _ ih => exact ih.symm
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem equal_sides_not_cyclic (p q : List Nat) (a : Nat)
    (ha : 0 < a) (hs : p.sum=q.sum) (hn : 1 < (p++a::q).sum) :
    ¬ Cyclic (p++a::q) := by
  intro h
  let n := (p++a::q).sum
  let x := p.sum
  let f := layerMap (p++a::q)
  have hx : x < n := by simp [n,x,List.sum_append]; omega
  have hf : f x = x := by
    exact (map_mid p q a x (by omega) (by omega)).trans (by simp [x,hs])
  let y := if x=0 then 1 else 0
  have hy : y < n := by dsimp [y,n]; split <;> omega
  have hne : y ≠ x := by dsimp [y]; split <;> omega
  exact hne ((fixed_reach (layerMap_injective (p++a::q)) hf hx (h x y hx hy)).mp rfl)

-- A source-balanced positive composition is a list concatenation with
-- equal side sums; zero-length formal padding is removed below.
def Balanced (p : List Nat) : Prop := exists l r : List Nat, p=l++r ∧ l.sum=r.sum ∧ 0<l.sum

theorem cyclic_zero_layer (p q : List Nat) : Cyclic (p++0::q) ↔ Cyclic (p++q) := by
  have h : layerMap (p++0::q) = layerMap (p++q) := funext (zero_layer p q)
  have hs : (p++0::q).sum = (p++q).sum := by simp [List.sum_append]
  unfold Cyclic
  rw [h,hs]

def smaller (p q : List Nat) (a d : Nat) : List Nat :=
  if a%d=0 then p++d::q else p++(a%d)::(d-a%d)::q

theorem smaller_exact (p q : List Nat) (a d : Nat) (hd : 0<d)
    (hr : q.sum = p.sum+d) (ha : d<a) :
    (Cyclic (p++a::q) ↔ Cyclic (smaller p q a d)) ∧
    Balanced (smaller p q a d) ∧
    (smaller p q a d).sum = 2*q.sum ∧
    (smaller p q a d).sum < (p++a::q).sum := by
  have he := central_equalize p q a d hd hr
  have hz := equalize_size p q a d hd hr ha
  have hq : 0<q.sum := by omega
  unfold smaller
  split <;> rename_i hh
  · rw [hh,Nat.sub_zero] at he hz
    have hcyc := he.trans (cyclic_zero_layer p (d::q))
    have heq : (p++[d]).sum = q.sum := by simp [List.sum_append]; omega
    refine ⟨hcyc,⟨p++[d],q,by simp,heq,by omega⟩,?_⟩
    simp only [List.sum_append,List.sum_cons,List.sum_nil] at hz ⊢
    omega
  · refine ⟨he,⟨p++[a%d,d-a%d],q,by simp,hz.2.2,by omega⟩,hz.1,hz.2.1⟩

#print axioms layerMap_lt
#print axioms layerMap_injective
#print axioms layerMap_surjective
#print axioms central_subtraction
#print axioms central_mod
#print axioms central_equalize
#print axioms equalize_size
#print axioms reverse_inverse
#print axioms cyclic_reverse
#print axioms equal_sides_not_cyclic
#print axioms smaller_exact
end BalancedCentral25
