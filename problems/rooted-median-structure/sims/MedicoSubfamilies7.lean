import Std

namespace MedicoSubfamilies7

universe u v w
variable {I : Type u} {P : I -> Type v}

abbrev Vec (P : I -> Type v) := (i : I) -> P i

def reset (keep : I -> Bool) (a x : Vec P) : Vec P :=
  fun i => if keep i then x i else a i

def agrees (keep : I -> Bool) (a x : Vec P) : Prop :=
  forall i, keep i = false -> x i = a i

theorem reset_agrees (keep : I -> Bool) (a x : Vec P) :
    agrees keep a (reset keep a x) := by
  intro i hi
  simp [reset, hi]

theorem reset_fixed_iff (keep : I -> Bool) (a x : Vec P) :
    reset keep a x = x <-> agrees keep a x := by
  constructor
  · intro h i hi
    have h' := congrFun h i
    simpa [reset, hi] using h'.symm
  · intro h
    funext i
    cases hi : keep i with
    | false => simp [reset, hi, h i hi]
    | true => simp [reset, hi]

theorem reset_idempotent (keep : I -> Bool) (a x : Vec P) :
    reset keep a (reset keep a x) = reset keep a x :=
  (reset_fixed_iff keep a (reset keep a x)).2 (reset_agrees keep a x)

def compatible (k l : I -> Bool) (a b : Vec P) : Prop :=
  forall i, k i = false -> l i = false -> a i = b i

theorem reset_commute_iff (k l : I -> Bool) (a b x : Vec P) :
    reset k a (reset l b x) = reset l b (reset k a x) <-> compatible k l a b := by
  constructor
  · intro h i hk hl
    have hh := congrFun h i
    simpa [reset, hk, hl] using hh
  · intro h
    funext i
    cases hk : k i <;> cases hl : l i <;> simp [reset, hk, hl, h i]

theorem reset_common (k l : I -> Bool) (a b x : Vec P)
    (hc : compatible k l a b) :
    agrees k a (reset k a (reset l b x)) /\
    agrees l b (reset k a (reset l b x)) := by
  constructor
  · exact reset_agrees k a _
  · rw [(reset_commute_iff k l a b x).2 hc]
    exact reset_agrees l b _

-- Common variable coordinates survive composition; the last fixed value wins.
theorem reset_compose (k l : I -> Bool) (a b x : Vec P) :
    reset k a (reset l b x) =
      reset (fun i => k i && l i) (reset k a b) x := by
  funext i
  cases hk : k i <;> cases hl : l i <;> simp [reset, hk, hl]

-- If a point already satisfies the constraints of the second reset,
-- reset it through the first and back. This gives the nearest-subhull image.
theorem reset_image_roundtrip (k l : I -> Bool) (a b z : Vec P)
    (hz : agrees l b z)
    (h : forall i, l i = true -> k i = false -> z i = a i) :
    reset l b (reset k a z) = z := by
  funext i
  cases hl : l i with
  | false => simp [reset, hl, hz i hl]
  | true =>
    cases hk : k i with
    | false => simp [reset, hl, hk, h i hl hk]
    | true => simp [reset, hl, hk]

-- A finite family of pairwise compatible resets admits a common point.
-- The induction only uses pairwise consistency, not a finite ambient type.
structure Face (P : I -> Type v) where
  keep : I -> Bool
  value : Vec P

def Face.satisfies (f : Face P) (x : Vec P) : Prop := agrees f.keep f.value x

def Face.comp (f g : Face P) : Prop := compatible f.keep g.keep f.value g.value

def applyFaces : List (Face P) -> Vec P -> Vec P
  | [], x => x
  | f :: fs, x => reset f.keep f.value (applyFaces fs x)

theorem applyFaces_all (fs : List (Face P)) (x : Vec P)
    (hp : List.Pairwise Face.comp fs) :
    forall f, f ∈ fs -> f.satisfies (applyFaces fs x) := by
  induction fs generalizing x with
  | nil => simp
  | cons f fs ih =>
    rw [List.pairwise_cons] at hp
    intro g hg
    simp only [List.mem_cons] at hg
    rcases hg with h | h
    · subst g
      exact reset_agrees f.keep f.value _
    · have htail := ih x hp.2 g h
      intro i hi
      have hh := htail i hi
      have hfg := hp.1 g h
      cases hf : f.keep i with
      | false =>
        simp [applyFaces, reset, hf, hfg i hf hi]
      | true =>
        simp [applyFaces, reset, hf, hh]

-- Finite coordinate reset using only endpoint-rooted meet/join.
variable (bottom : Vec P)
variable (meet join : (i : I) -> P i -> P i -> P i)

def step (meet join : (i : I) -> P i -> P i -> P i)
    (mask : I -> Bool) (x z : Vec P) : Vec P :=
  fun i => if mask i then join i (x i) (z i) else meet i (x i) (z i)

def partialVec (bottom : Vec P) (mask : I -> Bool) (x : Vec P) : Vec P :=
  reset mask bottom x

theorem step_partial
    (mb : forall i (x : P i), meet i x (bottom i) = bottom i)
    (jb : forall i (x : P i), join i x (bottom i) = x)
    (mi : forall i (x : P i), meet i x x = x)
    (ji : forall i (x : P i), join i x x = x)
    (r m : I -> Bool) (x : Vec P) :
    step meet join r x (partialVec bottom m x) =
      partialVec bottom (fun i => r i || m i) x := by
  funext i
  cases hr : r i <;> cases hm : m i <;>
    simp [step, partialVec, reset, hr, hm, mb, jb, mi, ji]

def unionMasks : List (I -> Bool) -> I -> Bool
  | [], _ => false
  | r :: rs, i => r i || unionMasks rs i

def fill (bottom : Vec P) (meet join : (i : I) -> P i -> P i -> P i)
    (x : Vec P) : List (I -> Bool) -> Vec P
  | [] => bottom
  | r :: rs => step meet join r x (fill bottom meet join x rs)

theorem fill_exact
    (mb : forall i (x : P i), meet i x (bottom i) = bottom i)
    (jb : forall i (x : P i), join i x (bottom i) = x)
    (mi : forall i (x : P i), meet i x x = x)
    (ji : forall i (x : P i), join i x x = x)
    (x : Vec P) (rs : List (I -> Bool)) :
    fill bottom meet join x rs = partialVec bottom (unionMasks rs) x := by
  induction rs with
  | nil =>
    funext i
    simp [fill, partialVec, reset, unionMasks]
  | cons r rs ih =>
    rw [fill, ih, step_partial bottom meet join mb jb mi ji]
    rfl

-- Projection commutes with every endpoint-rooted meet/join, including after
-- changing the projected root on fixed coordinates.
theorem reset_rooted_step
    (mi : forall i (x : P i), meet i x x = x)
    (ji : forall i (x : P i), join i x x = x)
    (keep r r' : I -> Bool) (a x y : Vec P)
    (hr : forall i, keep i = true -> r i = r' i) :
    reset keep a (step meet join r x y) =
      step meet join r' (reset keep a x) (reset keep a y) := by
  funext i
  cases hk : keep i with
  | false => cases hh : r' i <;> simp [reset, step, hk, hh, mi, ji]
  | true => simp [reset, step, hk, hr i hk]

-- Additive coordinate distance; list need not be nodup for these identities.
def cd (d : (i : I) -> P i -> P i -> Nat) (is : List I) (x y : Vec P) : Nat :=
  (is.map (fun i => d i (x i) (y i))).sum

theorem cd_gate (d : (i : I) -> P i -> P i -> Nat)
    (dz : forall i (x : P i), d i x x = 0)
    (is : List I) (keep : I -> Bool) (a x y : Vec P)
    (hy : agrees keep a y) :
    cd d is x y = cd d is x (reset keep a x) + cd d is (reset keep a x) y := by
  induction is with
  | nil => simp [cd]
  | cons i is ih =>
    have he : d i (x i) (y i) =
        d i (x i) (reset keep a x i) + d i (reset keep a x i) (y i) := by
      cases hk : keep i with
      | false => simp [reset, hk, hy i hk, dz]
      | true => simp [reset, hk, dz]
    simp only [cd, List.map_cons, List.sum_cons] at ih |-
    omega

theorem cd_reset_block (d : (i : I) -> P i -> P i -> Nat)
    (dz : forall i (x : P i), d i x x = 0)
    (is : List I) (keep : I -> Bool) (a x y : Vec P) :
    cd d is (reset keep a x) (reset keep a y) =
      (is.map (fun i => if keep i then d i (x i) (y i) else 0)).sum := by
  induction is with
  | nil => simp [cd]
  | cons i is ih =>
    have he : d i (reset keep a x i) (reset keep a y i) =
        (if keep i then d i (x i) (y i) else 0) := by
      cases hk : keep i <;> simp [reset, hk, dz]
    simp only [cd, List.map_cons, List.sum_cons] at ih |-
    omega

-- For x in the first face, project to the second and then back. The two
-- endpoints differ only in conflicting fixed coordinates, at exact cost.
theorem cd_mutual_gate (d : (i : I) -> P i -> P i -> Nat)
    (dz : forall i (x : P i), d i x x = 0)
    (is : List I) (k l : I -> Bool) (a b x : Vec P) :
    cd d is (reset k a (reset l b x)) (reset l b (reset k a (reset l b x))) =
      (is.map (fun i => if k i = false && l i = false then d i (a i) (b i) else 0)).sum := by
  induction is with
  | nil => simp [cd]
  | cons i is ih =>
    have he : d i (reset k a (reset l b x) i)
        (reset l b (reset k a (reset l b x)) i) =
        (if k i = false && l i = false then d i (a i) (b i) else 0) := by
      cases hk : k i <;> cases hl : l i <;> simp [reset, hk, hl, dz]
    simp only [cd, List.map_cons, List.sum_cons] at ih |-
    omega

-- Add a residual coordinate. The graph-theoretic theorem establishes
-- the actual vertex realizing the reset; this lemma certifies its gate identity.
theorem sum_metric_gate {Q : Type w} (e : Q -> Q -> Nat) (q0 q : Q)
    (ez : e q0 q0 = 0)
    (d : (i : I) -> P i -> P i -> Nat)
    (dz : forall i (x : P i), d i x x = 0)
    (is : List I) (keep : I -> Bool) (a x y : Vec P) (hy : agrees keep a y) :
    cd d is x y + e q q0 =
    (cd d is x (reset keep a x) + e q q0) +
    (cd d is (reset keep a x) y + e q0 q0) := by
  have h := cd_gate d dz is keep a x y hy
  omega

-- Boolean compression for a median-closed family of roots.
abbrev Bits (I : Type u) := I -> Bool

def majority (x y z : Bool) : Bool := (x && y) || (x && z) || (y && z)

def med (p q t : Bits I) : Bits I := fun i => majority (p i) (q i) (t i)

def between (p q t : Bits I) : Prop := forall i, t i = p i \/ t i = q i

def medianClosed (T : Bits I -> Prop) : Prop :=
  forall p q t, T p -> T q -> T t -> T (med p q t)

def Cover (T : Bits I -> Prop) (p q : Bits I) : Prop :=
  T p /\ T q /\ p ≠ q /\ forall t, T t -> between p q t -> t = p \/ t = q

theorem med_between (p q t : Bits I) : between p q (med p q t) := by
  intro i
  cases hp : p i <;> cases hq : q i <;> cases ht : t i <;> simp [med, majority, hp, hq, ht]

theorem med_on_difference (p q t : Bits I) (i : I) (h : p i ≠ q i) :
    med p q t i = t i := by
  cases hp : p i <;> cases hq : q i <;> cases ht : t i <;>
    simp_all [med, majority]

-- All changing coordinates of a cover have identical oriented cuts on T.
theorem cover_same_cut (T : Bits I -> Prop) (hT : medianClosed T)
    (p q : Bits I) (hc : Cover T p q) (i j : I)
    (hi : p i ≠ q i) (hj : p j ≠ q j) :
    forall t, T t -> (t i = p i <-> t j = p j) := by
  intro t ht
  have hm := hT p q t hc.1 hc.2.1 ht
  have hb := hc.2.2.2 (med p q t) hm (med_between p q t)
  have ei := med_on_difference p q t i hi
  have ej := med_on_difference p q t j hj
  rcases hb with hp | hq
  · have hpi := congrFun hp i
    have hpj := congrFun hp j
    rw [ei] at hpi
    rw [ej] at hpj
    simp [hpi, hpj]
  · have hqi := congrFun hq i
    have hqj := congrFun hq j
    rw [ei] at hqi
    rw [ej] at hqj
    simp [hqi, hqj, Ne.symm hi, Ne.symm hj]

-- Conversely the entire oriented cut class changes across a separating edge.
theorem same_cut_changes (T : Bits I -> Prop) (p q : Bits I)
    (hq : T q) (i j : I) (hi : p i ≠ q i)
    (hc : forall t, T t -> (t i = p i <-> t j = p j)) : p j ≠ q j := by
  intro h
  have hqi := (hc q hq).2 h.symm
  exact hi hqi.symm

-- Literal P3 has three medico vertices; the endpoint pair is median-closed
-- but not convex. K_{2,3} has exactly its two degree-three vertices medico.
def inInterval {n : Nat} (d : Fin n -> Fin n -> Nat) (a b x : Fin n) : Bool :=
  d a x + d x b == d a b

def isMedico {n : Nat} (d : Fin n -> Fin n -> Nat) (r : Fin n) : Bool :=
  (List.finRange n).all fun x => (List.finRange n).all fun y =>
    ((List.finRange n).filter fun z =>
      inInterval d r x z && inInterval d r y z && inInterval d x y z).length == 1

def p3dist (a b : Fin 3) : Nat := (a.val - b.val) + (b.val - a.val)

def k23dist (a b : Fin 5) : Nat :=
  if a = b then 0 else if (a.val < 2) = (b.val < 2) then 2 else 1

theorem p3_all_medicos : (List.finRange 3).filter (isMedico p3dist) = [0,1,2] := by decide

theorem p3_endpoint_interval : (List.finRange 3).filter (inInterval p3dist 0 2) = [0,1,2] := by decide

theorem k23_exact_medicos : (List.finRange 5).filter (isMedico k23dist) = [0,1] := by decide

theorem k23_root_distance : k23dist 0 1 = 2 := by decide

#print axioms reset_commute_iff
#print axioms applyFaces_all
#print axioms fill_exact
#print axioms reset_rooted_step
#print axioms cd_gate
#print axioms cd_reset_block
#print axioms cd_mutual_gate
#print axioms sum_metric_gate
#print axioms cover_same_cut
#print axioms same_cut_changes
#print axioms p3_all_medicos
#print axioms p3_endpoint_interval
#print axioms k23_exact_medicos
#print axioms k23_root_distance

end MedicoSubfamilies7
