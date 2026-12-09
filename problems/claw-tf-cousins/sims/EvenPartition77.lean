import Std

namespace EvenPartition77

/-! Concrete graph certificate for the even-rim partition theorem.
    The abstract graph is finite, undirected, with no loops. An isomorphism
    means a bijection of vertices preserving the adjacency Boolean in both
    directions. Closed-walk counts are proved invariant for this definition. -/

abbrev Graph (n : Nat) := Fin n -> Fin n -> Bool

def Simple (G : Graph n) : Prop :=
  (forall v, G v v = false) /\ (forall v w, G v w = G w v)

def Iso (G : Graph n) (H : Graph m) : Prop :=
  Exists fun f : Fin n -> Fin m =>
    (forall x y, f x = f y -> x = y) /\
    (forall z, Exists fun x => f x = z) /\
    (forall x y, G x y = H (f x) (f y))

theorem perm_sum_nat {l r : List Nat} (h : l.Perm r) : l.sum = r.sum := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [ih]
  | swap _ _ _ => simp [Nat.add_left_comm]
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem nodup_map_inj {a : List A} {f : A -> B}
    (ha : a.Nodup) (hf : forall x y, f x = f y -> x = y) :
    (a.map f).Nodup := by
  induction a with
  | nil => simp
  | cons x xs ih =>
    rw [List.nodup_cons] at ha
    rw [List.map_cons, List.nodup_cons]
    refine And.intro ?_ (ih ha.2)
    intro h
    obtain ⟨y, hy, he⟩ := List.mem_map.mp h
    have e := hf y x he
    exact ha.1 (e ▸ hy)

theorem map_finRange_perm (f : Fin n -> Fin m)
    (hi : forall x y, f x = f y -> x = y)
    (hs : forall z, Exists fun x => f x = z) :
    ((List.finRange n).map f).Perm (List.finRange m) := by
  apply (List.perm_ext_iff_of_nodup (nodup_map_inj (List.nodup_finRange n) hi)
    (List.nodup_finRange m)).mpr
  intro z
  constructor
  · intro _; exact List.mem_finRange z
  · intro _; obtain ⟨x, e⟩ := hs z
    exact List.mem_map.mpr ⟨x, List.mem_finRange x, e⟩

def neighbors (G : Graph n) (v : Fin n) : List (Fin n) :=
  (List.finRange n).filter (G v)

theorem mem_neighbors (G : Graph n) (v w : Fin n) :
    w ∈ neighbors G v <-> G v w = true := by
  simp [neighbors, List.mem_finRange]

theorem neighbor_perm (G : Graph n) (H : Graph m) (f : Fin n -> Fin m)
    (hi : forall x y, f x = f y -> x = y)
    (hs : forall z, Exists fun x => f x = z)
    (ha : forall x y, G x y = H (f x) (f y)) (v : Fin n) :
    ((neighbors G v).map f).Perm (neighbors H (f v)) := by
  have ng : (neighbors G v).Nodup := by
    unfold neighbors; exact (List.nodup_finRange n).filter _
  have nh : (neighbors H (f v)).Nodup := by
    unfold neighbors; exact (List.nodup_finRange m).filter _
  apply (List.perm_ext_iff_of_nodup (nodup_map_inj ng hi) nh).mpr
  intro z
  constructor
  · intro hz
    obtain ⟨w, hw, e⟩ := List.mem_map.mp hz
    apply (mem_neighbors H _ _).mpr
    rw [← e, ← ha v w]
    exact (mem_neighbors G _ _).mp hw
  · intro hz
    obtain ⟨w, e⟩ := hs z
    refine List.mem_map.mpr ⟨w, ?_, e⟩
    apply (mem_neighbors G _ _).mpr
    rw [ha v w, e]
    exact (mem_neighbors H _ _).mp hz

def neighborVec (G : Graph n) : Vector (List (Fin n)) n :=
  Vector.ofFn (neighbors G)

def walks (N : Vector (List (Fin n)) n) : Nat -> Fin n -> Vector Nat n
  | 0, t => Vector.ofFn (fun v => if v = t then 1 else 0)
  | k+1, t =>
    let prev := walks N k t
    Vector.ofFn (fun v => ((N.get v).map prev.get).sum)

theorem vec_get_ofFn (f : Fin n -> A) (v : Fin n) :
    (Vector.ofFn f).get v = f v := by
  simp [Vector.get]
  congr 1

theorem walk_invariant (G : Graph n) (H : Graph m) (f : Fin n -> Fin m)
    (hi : forall x y, f x = f y -> x = y)
    (hs : forall z, Exists fun x => f x = z)
    (ha : forall x y, G x y = H (f x) (f y))
    (k : Nat) (t v : Fin n) :
    (walks (neighborVec G) k t).get v = (walks (neighborVec H) k (f t)).get (f v) := by
  induction k generalizing v with
  | zero =>
    simp only [walks, vec_get_ofFn]
    by_cases h : v = t
    · subst v; simp
    · have h' : f v ≠ f t := fun e => h (hi _ _ e)
      simp [h, h']
  | succ k ih =>
    simp only [walks, vec_get_ofFn, neighborVec]
    have hp := neighbor_perm G H f hi hs ha v
    have hp' := hp.map ((walks (Vector.ofFn (neighbors H)) k (f t)).get)
    have hsum := perm_sum_nat hp'
    rw [List.map_map] at hsum
    have he : ((neighbors G v).map (walks (Vector.ofFn (neighbors G)) k t).get) =
        ((neighbors G v).map ((walks (Vector.ofFn (neighbors H)) k (f t)).get ∘ f)) := by
      apply List.map_congr_left
      intro w _; exact ih w
    rw [he]; exact hsum

def traceWalk (G : Graph n) (k : Nat) : Nat :=
  let N := neighborVec G
  ((List.finRange n).map (fun v => (walks N k v).get v)).sum

theorem traceWalk_iso (G : Graph n) (H : Graph m) (h : Iso G H) (k : Nat) :
    traceWalk G k = traceWalk H k := by
  obtain ⟨f, hi, hs, ha⟩ := h
  unfold traceWalk
  dsimp only
  have hp := (map_finRange_perm f hi hs).map
    (fun v => (walks (neighborVec H) k v).get v)
  have hp' := perm_sum_nat hp
  rw [List.map_map] at hp'
  have he : ((List.finRange n).map (fun v => (walks (neighborVec G) k v).get v)) =
      ((List.finRange n).map ((fun v => (walks (neighborVec H) k v).get v) ∘ f)) := by
    apply List.map_congr_left
    intro v _; exact walk_invariant G H f hi hs ha k v v
  rw [he]; exact hp'

/-! The d=2 sharp family: vertices 0..23 are rims, 24..35 leaves, 36..42
    centers. Center 38 is the pure-odd two-element block. The blocks are
    {0}, {6}, {3,9}, {2,1}, {4,5}, {8,7}, {10,11} (indices of leaves).
    This is exactly E(3a) singleton, O(1+3a) common block, the two periodic
    mixed pair types from the general theorem. -/

def owner (a : Nat) : Nat :=
  if a % 6 = 0 then a / 6
  else if a % 6 = 3 then 2
  else if a % 6 = 1 || a % 6 = 2 then 3 + 2 * (a / 6)
  else 4 + 2 * (a / 6)

def representative (b : Nat) : Nat :=
  if b < 2 then 6*b else if b = 2 then 3
  else 6*((b-3)/2) + (if b%2 = 1 then 2 else 4)

def rimAct (x m : Nat) : Nat :=
  (if x < 24 then m + x else 24 - m%24 + x%24) % 24

def inverse (x : Nat) : Nat := if x < 24 then (24-x)%24 else x

def switchRim (x s v : Nat) : Nat :=
  rimAct (if (v+s)%2 = 0 then x else inverse x) v

def switchVertex (x s : Nat) (v : Fin 43) : Fin 43 :=
  Fin.ofNat 43 (
    if v.val < 24 then switchRim x s v.val
    else if v.val < 36 then 24 + switchRim x (1-s) (v.val-24)%12
    else 36 + owner (switchRim x s (representative (v.val-36))%12))

def edgeOrdered (u v : Nat) : Bool :=
  (u < 24 && v < 24 && ((u+1)%24 = v || (v+1)%24 = u)) ||
  (u < 24 && 24 <= v && v < 36 && u%12 = v-24) ||
  (24 <= u && u < 36 && 36 <= v && v < 43 && owner (u-24) = v-36)

def base : Graph 43 := fun u v => edgeOrdered u.val v.val || edgeOrdered v.val u.val

def quotient (x : Nat) : Graph 43 := fun u v => base u (switchVertex x 0 v)

def four : List Nat := [0,6,24,30]

def finAll (p : Fin n -> Bool) : Bool := (List.finRange n).all p

theorem finAll_sound (p : Fin n -> Bool) (h : finAll p = true) (v : Fin n) : p v = true :=
  (List.all_eq_true.mp h) v (List.mem_finRange v)

def simpleCheck (G : Graph n) : Bool := finAll (fun u => !G u u && finAll (fun v => G u v == G v u))

theorem simpleCheck_sound (G : Graph n) (h : simpleCheck G = true) : Simple G := by
  constructor
  · intro u; have q := finAll_sound _ h u; simpa only [Bool.not_eq_true'] using (Bool.and_eq_true_iff.mp q).1
  · intro u v
    have q := finAll_sound _ h u
    have r := finAll_sound _ (Bool.and_eq_true_iff.mp q).2 v
    exact beq_iff_eq.mp r

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem four_simple_check : four.all (fun x => simpleCheck (quotient x)) = true := by decide

theorem four_simple (x : Nat) (hx : x ∈ four) : Simple (quotient x) :=
  simpleCheck_sound _ (List.all_eq_true.mp four_simple_check x hx)

-- A cover is represented on V x {0,1}; the map is identity on sheet 0,
-- switchVertex x 1 on sheet 1. This is equivalent to the usual CDC.
def cover (G : Graph n) (s t : Bool) (u v : Fin n) : Bool :=
  if s = t then false else G u v

def coverMap (x : Nat) (s : Bool) (v : Fin 43) : Fin 43 :=
  if s then switchVertex x 1 v else v

def coverInv (x : Nat) (s : Bool) (v : Fin 43) : Fin 43 :=
  if s then switchVertex x 0 v else v

def coverCheck (x : Nat) : Bool := finAll (fun u =>
  (switchVertex x 0 (switchVertex x 1 u) == u) &&
  (switchVertex x 1 (switchVertex x 0 u) == u) &&
  finAll (fun v => (base u v == quotient x u (switchVertex x 1 v)) &&
                   (base u v == quotient x (switchVertex x 1 u) v)))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem four_cover_check : four.all coverCheck = true := by decide

theorem four_cover_inverse (x : Nat) (hx : x ∈ four) (s : Bool) (u : Fin 43) :
    coverInv x s (coverMap x s u) = u /\ coverMap x s (coverInv x s u) = u := by
  have h := finAll_sound _ (List.all_eq_true.mp four_cover_check x hx) u
  simp only [Bool.and_eq_true, beq_iff_eq] at h
  cases s <;> simp [coverInv, coverMap, h]

theorem four_cover_edges (x : Nat) (hx : x ∈ four) (s t : Bool) (u v : Fin 43) :
    cover base s t u v = cover (quotient x) s t (coverMap x s u) (coverMap x t v) := by
  have h := finAll_sound _ (List.all_eq_true.mp four_cover_check x hx) u
  have h' := finAll_sound _ (Bool.and_eq_true_iff.mp h).2 v
  simp only [Bool.and_eq_true, beq_iff_eq] at h'
  cases s <;> cases t
  · simp [cover]
  · simpa [cover, coverMap] using h'.1
  · simpa [cover, coverMap] using h'.2
  · simp [cover]

-- Finite certificate for the even-offset projection subgroup on Z/12.
-- Owner equality is the full partition condition, not just block-size matching.
def reducedAct (x a : Nat) : Nat := rimAct x a % 12

def mixedAct (x y a : Nat) : Nat := reducedAct (if a % 2 = 0 then x else y) a

def partitionCheck (x y : Nat) : Bool :=
  (List.range 12).all (fun a => (List.range 12).all (fun b =>
    (owner a == owner b) == (owner (mixedAct x y a) == owner (mixedAct x y b))))

def parityCandidates : List Nat := (List.range 48).filter (fun x => x % 2 == 0)

def allowedPairs : List (Nat × Nat) := parityCandidates.flatMap (fun x =>
  (parityCandidates.filter (fun y => partitionCheck x y && partitionCheck y x)).map (fun y => (x,y)))

def expectedPairs : List (Nat × Nat) := parityCandidates.flatMap (fun x =>
  (parityCandidates.filter (fun y => x % 6 == 0 && x / 24 == y / 24 && x % 12 == y % 12)).map (fun y => (x,y)))

-- The exact permitted pairs are precisely equal reductions of rotations by
-- multiples of 6 and reflections with such offsets, as the proof predicts.
def allowedFor (x : Nat) : List Nat :=
  parityCandidates.filter (fun y => partitionCheck x y && partitionCheck y x)
def expectedFor (x : Nat) : List Nat :=
  parityCandidates.filter (fun y => x % 6 == 0 && x / 24 == y / 24 && x % 12 == y % 12)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_pair_0 : allowedFor 0 = expectedFor 0 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_pair_2 : allowedFor 2 = expectedFor 2 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_pair_4 : allowedFor 4 = expectedFor 4 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_pair_6 : allowedFor 6 = expectedFor 6 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_pair_8 : allowedFor 8 = expectedFor 8 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_pair_10 : allowedFor 10 = expectedFor 10 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_pair_12 : allowedFor 12 = expectedFor 12 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_pair_14 : allowedFor 14 = expectedFor 14 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_pair_16 : allowedFor 16 = expectedFor 16 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_pair_18 : allowedFor 18 = expectedFor 18 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_pair_20 : allowedFor 20 = expectedFor 20 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_pair_22 : allowedFor 22 = expectedFor 22 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_pair_24 : allowedFor 24 = expectedFor 24 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_pair_26 : allowedFor 26 = expectedFor 26 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_pair_28 : allowedFor 28 = expectedFor 28 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_pair_30 : allowedFor 30 = expectedFor 30 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_pair_32 : allowedFor 32 = expectedFor 32 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_pair_34 : allowedFor 34 = expectedFor 34 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_pair_36 : allowedFor 36 = expectedFor 36 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_pair_38 : allowedFor 38 = expectedFor 38 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_pair_40 : allowedFor 40 = expectedFor 40 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_pair_42 : allowedFor 42 = expectedFor 42 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_pair_44 : allowedFor 44 = expectedFor 44 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_pair_46 : allowedFor 46 = expectedFor 46 := by decide

#print axioms traceWalk_iso
#print axioms four_simple
#print axioms four_cover_inverse
#print axioms four_cover_edges
#print axioms exact_pair_0
#print axioms exact_pair_2
#print axioms exact_pair_4
#print axioms exact_pair_6
#print axioms exact_pair_8
#print axioms exact_pair_10
#print axioms exact_pair_12
#print axioms exact_pair_14
#print axioms exact_pair_16
#print axioms exact_pair_18
#print axioms exact_pair_20
#print axioms exact_pair_22
#print axioms exact_pair_24
#print axioms exact_pair_26
#print axioms exact_pair_28
#print axioms exact_pair_30
#print axioms exact_pair_32
#print axioms exact_pair_34
#print axioms exact_pair_36
#print axioms exact_pair_38
#print axioms exact_pair_40
#print axioms exact_pair_42
#print axioms exact_pair_44
#print axioms exact_pair_46

end EvenPartition77
