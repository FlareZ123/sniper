import Std

/-! A direct finite bicomplex elimination lemma.  No Mathlib is assumed.
Each horizontal degree has its own abelian group. Both cycles and
boundary witnesses are supported in the finite horizontal range. Vertical grading is modulo two
(the Tate complex is periodic); h_j maps degree j+1 to degree j.
This is the horizontal-first annihilation argument, with no spectral
sequence convergence axiom. The tensor-orbit and Frobenius identification
remain separate algebraic arguments. -/
namespace FrobeniusFiltration62

class Ab (A : Type u) extends Zero A, Add A, Neg A where
  assoc : forall a b c : A, (a + b) + c = a + (b + c)
  comm : forall a b : A, a + b = b + a
  zeroAdd : forall a : A, 0 + a = a
  negAdd : forall a : A, -a + a = 0

variable {A : Type u} [Ab A]

 theorem add_zero (a : A) : a + 0 = a := by rw [Ab.comm, Ab.zeroAdd]
 theorem add_neg (a : A) : a + -a = 0 := by rw [Ab.comm, Ab.negAdd]
 theorem neg_zero : -(0 : A) = 0 := by
  have h := Ab.negAdd (0 : A)
  rwa [add_zero] at h
 theorem neg_neg (a : A) : -(-a) = a := by
  calc
    -(-a) = -(-a) + 0 := (add_zero _).symm
    _ = -(-a) + (-a + a) := by rw [Ab.negAdd]
    _ = (-(-a) + -a) + a := (Ab.assoc _ _ _).symm
    _ = a := by rw [Ab.negAdd, Ab.zeroAdd]
 theorem rearrange (a b c d : A) : (a + b) + (c + d) = (a + c) + (b + d) := by
  rw [Ab.assoc, ← Ab.assoc b c d, Ab.comm b c, Ab.assoc c b d, ← Ab.assoc]
 theorem undo (a b : A) : b + (a + -b) = a := by
  rw [Ab.comm a (-b), ← Ab.assoc, add_neg, Ab.zeroAdd]

structure Hom (A C : Type u) [Ab A] [Ab C] where
  f : A -> C
  zero : f 0 = 0
  add : forall x y, f (x+y) = f x + f y

variable {C : Type u} [Ab C]
instance : CoeFun (Hom A C) (fun _ => A -> C) := ⟨Hom.f⟩

 theorem Hom.map_neg (f : Hom A C) (a : A) : f (-a) = -(f a) := by
  have h : f (-a) + f a = 0 := by rw [← f.add, Ab.negAdd, f.zero]
  calc
    f (-a) = f (-a) + 0 := (add_zero _).symm
    _ = f (-a) + (f a + -(f a)) := by rw [add_neg]
    _ = (f (-a) + f a) + -(f a) := (Ab.assoc _ _ _).symm
    _ = -(f a) := by rw [h, Ab.zeroAdd]

section Graded
variable {G : Nat -> Type u} [forall j, Ab (G j)]

 def Cochain (G : Nat -> Type u) := (j : Nat) -> G j
 def Scalar (G : Nat -> Type u) [forall j, Ab (G j)] := (j : Nat) -> Hom (G j) (G j)
 def plus (c d : Cochain G) : Cochain G := fun j => c j + d j
 def minus (c d : Cochain G) : Cochain G := fun j => c j + -(d j)
 def action (a : Scalar G) (c : Cochain G) : Cochain G := fun j => a j (c j)
 def low (s : Nat) (c : Cochain G) : Prop := forall j, j < s -> c j = 0
 def bounded (L : Nat) (c : Cochain G) : Prop := forall j, L < j -> c j = 0
 def spike (j : Nat) (x : G j) : Cochain G := fun k => if h : k = j then h.symm ▸ x else 0

structure Bi (G : Nat -> Type u) [forall j, Ab (G j)] where
  h : (j : Nat) -> Hom (G (j+1)) (G j)
  v : Bool -> (j : Nat) -> Hom (G j) (G j)
  hh : forall j x, h j (h (j+1) x) = 0
  vv : forall b j x, v (!b) j (v b j x) = 0
  anti : forall b j x, v (!b) j (h j x) + h j (v b (j+1) x) = 0

namespace Bi
variable (B : Bi G)

 def diff (b : Bool) (c : Cochain G) : Cochain G :=
  fun j => B.v b j (c j) + B.h j (c (j+1))
 def cycle (b : Bool) (c : Cochain G) : Prop := forall j, B.diff b c j = 0
 def boundary (L : Nat) (b : Bool) (c : Cochain G) : Prop :=
  exists w : Cochain G, bounded L w /\ B.diff (!b) w = c
 def hcycle : (j : Nat) -> G j -> Prop
  | 0, _ => True
  | k+1, x => B.h k x = 0
 def commutes (a : Scalar G) : Prop :=
  (forall j x, B.h j (a (j+1) x) = a j (B.h j x)) /\
  (forall b j x, B.v b j (a j x) = a j (B.v b j x))
 def lowers (K : Nat) (a : Scalar G) : Prop :=
  B.commutes a /\ forall j, j <= K -> forall x, B.hcycle j x -> exists y, B.h j y = a j x
 def tailExact (K : Nat) : Prop :=
  forall j, K < j -> forall x, B.hcycle j x -> exists y, B.h j y = x
 def topZero (L : Nat) : Prop := forall x, B.h L x = 0

 theorem diff_plus (b : Bool) (c d : Cochain G) :
  B.diff b (plus c d) = plus (B.diff b c) (B.diff b d) := by
  funext j
  simp only [diff, plus, Hom.add]
  exact rearrange _ _ _ _
 theorem diff_minus (b : Bool) (c d : Cochain G) :
  B.diff b (minus c d) = minus (B.diff b c) (B.diff b d) := by
  funext j
  simp only [diff, minus, Hom.add, Hom.map_neg]
  -- negate a sum by uniqueness of the additive inverse
  have h : -(B.v b j (d j) + B.h j (d (j+1))) =
      -(B.v b j (d j)) + -(B.h j (d (j+1))) := by
    let x := B.v b j (d j)
    let y := B.h j (d (j+1))
    change -(x+y) = -x + -y
    have hz : (-x + -y) + (x+y) = 0 := by
      rw [rearrange, Ab.negAdd, Ab.negAdd, Ab.zeroAdd]
    calc
      -(x+y) = 0 + -(x+y) := (Ab.zeroAdd _).symm
      _ = ((-x + -y) + (x+y)) + -(x+y) := by rw [hz]
      _ = (-x + -y) + ((x+y) + -(x+y)) := Ab.assoc _ _ _
      _ = -x + -y := by rw [add_neg, add_zero]
  rw [h]
  exact rearrange _ _ _ _

 theorem diff_sq (b : Bool) (c : Cochain G) : B.cycle (!b) (B.diff b c) := by
  intro j
  simp only [diff, Hom.add, B.vv, B.hh, Ab.zeroAdd, add_zero]
  exact B.anti b j (c (j+1))
 theorem diff_action (a : Scalar G) (ha : B.commutes a) (b : Bool) (c : Cochain G) :
  B.diff b (action a c) = action a (B.diff b c) := by
  funext j
  simp only [diff, action, ha.1, ha.2, Hom.add]
 theorem action_cycle (a : Scalar G) (ha : B.commutes a) {b c} (hc : B.cycle b c) :
  B.cycle b (action a c) := by
  intro j
  rw [B.diff_action a ha, action, hc j, Hom.zero]
 theorem action_low (a : Scalar G) {s c} (hc : low s c) : low s (action a c) := by
  intro j hj
  rw [action, hc j hj, Hom.zero]
 theorem action_bounded (a : Scalar G) {L c} (hc : bounded L c) : bounded L (action a c) := by
  intro j hj
  rw [action, hc j hj, Hom.zero]
 theorem lowest_hcycle {b c s} (hc : B.cycle b c) (hl : low s c) : B.hcycle s (c s) := by
  cases s with
  | zero => trivial
  | succ k =>
    have he := hc k
    have hz : c k = 0 := hl k (by omega)
    simpa only [hcycle, diff, hz, Hom.zero, Ab.zeroAdd] using he

 theorem remove_lowest {b c s L} (hc : B.cycle b c) (hl : low s c)
    (hb : bounded L c) (hs : s < L) (y : G (s+1)) (hy : B.h s y = c s) :
    exists w c', bounded L w /\ B.cycle b c' /\ low (s+1) c' /\ bounded L c' /\
      c' = minus c (B.diff (!b) w) := by
  let w := spike (s+1) y
  let c' := minus c (B.diff (!b) w)
  refine ⟨w, c', ?_, ?_, ?_, ?_, rfl⟩
  · intro j hj
    exact dite_eq_right (by omega)
  · intro j
    have hz := B.diff_sq (!b) w j
    have hbb : (!(!b)) = b := by cases b <;> rfl
    rw [hbb] at hz
    change B.diff b (minus c (B.diff (!b) w)) j = 0
    rw [B.diff_minus, minus, hc j, hz, neg_zero, add_zero]
  · intro j hj
    by_cases hjs : j = s
    · subst j
      have h1 : w s = 0 := by exact dite_eq_right (by omega)
      have h2 : w (s+1) = y := by simp [w, spike]
      simp only [c', minus, diff, h1, h2, Hom.zero, Ab.zeroAdd, hy, add_neg]
    · have hlt : j < s := by omega
      have h1 : j ≠ s+1 := by omega
      have h2 : j+1 ≠ s+1 := by omega
      have hw1 : w j = 0 := dite_eq_right h1
      have hw2 : w (j+1) = 0 := dite_eq_right h2
      simp only [c', minus, diff, hw1, hw2, Hom.zero, Ab.zeroAdd, neg_zero, hl j hlt]
  · intro j hj
    have h1 : j ≠ s+1 := by omega
    have h2 : j+1 ≠ s+1 := by omega
    have hw1 : w j = 0 := dite_eq_right h1
    have hw2 : w (j+1) = 0 := dite_eq_right h2
    simp only [c', minus, diff, hw1, hw2, Hom.zero, Ab.zeroAdd, neg_zero, hb j hj]

 theorem combine_boundary {L b c w c'}
    (hw : bounded L w) (he : c' = minus c (B.diff (!b) w))
    (hb : B.boundary L b c') : B.boundary L b c := by
  obtain ⟨z, hzB, hz⟩ := hb
  refine ⟨plus w z, ?_, ?_⟩
  · intro j hj
    simp only [plus, hw j hj, hzB j hj, Ab.zeroAdd]
  · rw [B.diff_plus, hz, he]
    funext j
    exact undo _ _

 theorem zero_if_above {s L : Nat} {c : Cochain G} (hl : low s c)
    (hb : bounded L c) (hs : L < s) : forall j, c j = 0 := by
  intro j
  by_cases h : j < s
  · exact hl j h
  · exact hb j (by omega)
 theorem zero_boundary (L : Nat) (b : Bool) {c : Cochain G} (hz : forall j, c j = 0) : B.boundary L b c := by
  refine ⟨fun _ => 0, fun _ _ => rfl, ?_⟩
  funext j
  simp only [diff, Hom.zero, Ab.zeroAdd, hz]

 theorem exact_tail (K L s : Nat) (ht : B.tailExact K) (hz : B.topZero L)
    (hs : K < s) {b c} (hc : B.cycle b c) (hl : low s c) (hb : bounded L c) :
    B.boundary L b c := by
  by_cases hsl : s < L
  · obtain ⟨y, hy⟩ := ht s hs (c s) (B.lowest_hcycle hc hl)
    obtain ⟨w, c', hw, hc', hl', hb', he⟩ := B.remove_lowest hc hl hb hsl y hy
    exact B.combine_boundary hw he (exact_tail K L (s+1) ht hz (by omega) hc' hl' hb')
  · apply B.zero_boundary L b
    by_cases h : L < s
    · exact zero_if_above hl hb h
    · have he : s = L := by omega
      subst s
      obtain ⟨y, hy⟩ := ht L hs (c L) (B.lowest_hcycle hc hl)
      have hcL : c L = 0 := by rw [← hy, hz]
      intro j
      by_cases hj : j = L
      · rwa [hj]
      · by_cases hjl : j < L
        · exact hl j hjl
        · exact hb j (by omega)
termination_by L + 1 - s

 def applyList (xs : List (Scalar G)) (c : Cochain G) : Cochain G :=
  match xs with
  | [] => c
  | a::as => applyList as (action a c)

 theorem list_bounded (xs : List (Scalar G)) {L c} (hc : bounded L c) : bounded L (applyList xs c) := by
  induction xs generalizing c with
  | nil => exact hc
  | cons a xs ih => exact ih (action_bounded a hc)

 theorem list_minus (xs : List (Scalar G)) (c d : Cochain G) :
  applyList xs (minus c d) = minus (applyList xs c) (applyList xs d) := by
  induction xs generalizing c d with
  | nil => rfl
  | cons a xs ih =>
    simp only [applyList]
    have he : action a (minus c d) = minus (action a c) (action a d) := by
      funext j
      simp only [action, minus, Hom.add, Hom.map_neg]
    rw [he, ih]
 theorem list_diff (xs : List (Scalar G)) (ha : forall a, a ∈ xs -> B.commutes a)
    (b : Bool) (c : Cochain G) : applyList xs (B.diff b c) = B.diff b (applyList xs c) := by
  induction xs generalizing c with
  | nil => rfl
  | cons a xs ih =>
    simp only [applyList]
    rw [← B.diff_action a (ha a (by simp)), ih (fun a h => ha a (by simp [h]))]

 theorem filtered_annihilation (K L s : Nat) (hKL : K <= L)
    (ht : B.tailExact K) (hz : B.topZero L) (xs : List (Scalar G))
    (hlen : xs.length = K+1-s) (ha : forall a, a ∈ xs -> B.lowers K a)
    {b c} (hc : B.cycle b c) (hl : low s c) (hb : bounded L c) :
    B.boundary L b (applyList xs c) := by
  induction xs generalizing s c with
  | nil =>
    simp only [applyList]
    apply B.exact_tail K L s ht hz (by simp at hlen; omega) hc hl hb
  | cons a xs ih =>
    have hs : s <= K := by simp at hlen; omega
    have ha0 := ha a (by simp)
    have htail : forall a, a ∈ xs -> B.lowers K a := fun a hm => ha a (by simp [hm])
    have hcA := B.action_cycle a ha0.1 hc
    have hlA := action_low a hl
    have hbA := action_bounded a hb
    obtain ⟨y, hy⟩ := ha0.2 s hs (c s) (B.lowest_hcycle hc hl)
    by_cases hsL : s < L
    · obtain ⟨w, c', hw, hc', hl', hb', he⟩ := B.remove_lowest hcA hlA hbA hsL y hy
      have hh : xs.length = K+1-(s+1) := by simp at hlen; omega
      have hbc := ih (s+1) hh htail hc' hl' hb'
      have he' : applyList xs c' = minus (applyList xs (action a c))
          (B.diff (!b) (applyList xs w)) := by
        rw [he, list_minus, B.list_diff xs (fun a hm => (htail a hm).1)]
      exact B.combine_boundary (list_bounded xs hw) he' hbc
    · have heq : s = L := by omega
      have hx : a s (c s) = 0 := by
        subst s
        rw [← hy, hz]
      have hzero : forall j, action a c j = 0 := by
        intro j
        by_cases hj : j = s
        · rwa [hj]
        · by_cases hjl : j < s
          · exact hlA j hjl
          · exact hbA j (by omega)
      have apply_zero : forall (ls : List (Scalar G)) (z : Cochain G),
          (forall j, z j = 0) -> forall j, applyList ls z j = 0 := by
        intro ls
        induction ls with
        | nil => exact fun _ h => h
        | cons a ls ih =>
          intro z hh
          apply ih (action a z)
          intro j
          rw [action, hh, Hom.zero]
      exact B.zero_boundary L b (apply_zero xs (action a c) hzero)

 theorem annihilate_from_zero (K L : Nat) (hKL : K <= L)
    (ht : B.tailExact K) (hz : B.topZero L) (xs : List (Scalar G))
    (hlen : xs.length = K+1) (ha : forall a, a ∈ xs -> B.lowers K a)
    {b c} (hc : B.cycle b c) (hb : bounded L c) : B.boundary L b (applyList xs c) :=
  B.filtered_annihilation K L 0 hKL ht hz xs (by simpa using hlen) ha hc
    (fun _ hj => False.elim (Nat.not_lt_zero _ hj)) hb

/-- The factor used at step j need only annihilate horizontal homology at j,
not at the other steps. This is the ordered annihilator-profile version. -/
 def stageFactors (s : Nat) : List (Scalar G) -> Prop
  | [] => True
  | a::as => B.commutes a /\
    (forall x, B.hcycle s x -> exists y, B.h s y = a s x) /\ stageFactors (s+1) as
 theorem stages_commute (s : Nat) (xs : List (Scalar G)) (hs : B.stageFactors s xs) :
    forall a, a ∈ xs -> B.commutes a := by
  induction xs generalizing s with
  | nil => simp
  | cons a xs ih =>
    intro b hb
    simp only [List.mem_cons] at hb
    rcases hb with rfl | hb
    · exact hs.1
    · exact ih (s+1) hs.2.2 b hb
 theorem list_zero (xs : List (Scalar G)) (c : Cochain G) (hz : forall j, c j = 0) :
    forall j, applyList xs c j = 0 := by
  induction xs generalizing c with
  | nil => exact hz
  | cons a xs ih =>
    apply ih (action a c)
    intro j
    rw [action, hz, Hom.zero]
 theorem profile_annihilation (K L s : Nat) (hKL : K <= L)
    (ht : B.tailExact K) (hz : B.topZero L) (xs : List (Scalar G))
    (hlen : xs.length = K+1-s) (ha : B.stageFactors s xs)
    {b c} (hc : B.cycle b c) (hl : low s c) (hb : bounded L c) :
    B.boundary L b (applyList xs c) := by
  induction xs generalizing s c with
  | nil =>
    simp only [applyList]
    exact B.exact_tail K L s ht hz (by simp at hlen; omega) hc hl hb
  | cons a xs ih =>
    have hs : s <= K := by simp at hlen; omega
    obtain ⟨hac,hal,hat⟩ := ha
    have hcA := B.action_cycle a hac hc
    have hlA := action_low a hl
    have hbA := action_bounded a hb
    obtain ⟨y,hy⟩ := hal (c s) (B.lowest_hcycle hc hl)
    by_cases hsL : s < L
    · obtain ⟨w,c',hw,hc',hl',hb',he⟩ := B.remove_lowest hcA hlA hbA hsL y hy
      have hh : xs.length = K+1-(s+1) := by simp at hlen; omega
      have hbc := ih (s+1) hh hat hc' hl' hb'
      have he' : applyList xs c' = minus (applyList xs (action a c))
          (B.diff (!b) (applyList xs w)) := by
        rw [he,list_minus,B.list_diff xs (B.stages_commute (s+1) xs hat)]
      exact B.combine_boundary (list_bounded xs hw) he' hbc
    · have heq : s = L := by omega
      have hx : a s (c s) = 0 := by subst s; rw [← hy,hz]
      have hzero : forall j, action a c j = 0 := by
        intro j
        by_cases hj : j=s
        · rwa [hj]
        · by_cases hjl : j < s
          · exact hlA j hjl
          · exact hbA j (by omega)
      exact B.zero_boundary L b (list_zero xs (action a c) hzero)

#print axioms profile_annihilation
#print axioms diff_sq
#print axioms remove_lowest
#print axioms exact_tail
#print axioms filtered_annihilation
#print axioms annihilate_from_zero

end Bi
end Graded
end FrobeniusFiltration62
