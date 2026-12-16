import Std

/-!
# Binary linear sections and transverse graph subspaces

This standalone file uses only Lean's bundled `Std` library.  It formalizes
the structural step behind the free lift factor in the nilpotent invariant
subspace recurrence: after a linear splitting, sections of a surjection with
kernel F₂^k and quotient F₂^c are precisely graphs of linear maps F₂^c → F₂^k.

The quotient construction and existence of a splitting are not assumptions
hidden in a theorem here.  The ambient space in this file is explicitly the
split product F₂^k × F₂^c, and the conclusion is a complete graph bijection in
that model.  The subsequent application to a quotient must supply its linear
identification with this product.
-/

namespace SectionGraphs117

abbrev Vec (n : Nat) := Fin n → Bool

def vzero (n : Nat) : Vec n := fun _ => false

def vadd {n : Nat} (x y : Vec n) : Vec n :=
  fun i => Bool.xor (x i) (y i)

theorem vadd_zero {n : Nat} (x : Vec n) : vadd x (vzero n) = x := by
  funext i
  cases h : x i <;> simp [vadd, vzero, h]

theorem zero_vadd {n : Nat} (x : Vec n) : vadd (vzero n) x = x := by
  funext i
  cases h : x i <;> simp [vadd, vzero, h]

theorem vadd_self {n : Nat} (x : Vec n) : vadd x x = vzero n := by
  funext i
  cases h : x i <;> simp [vadd, vzero, h]

theorem vadd_comm {n : Nat} (x y : Vec n) : vadd x y = vadd y x := by
  funext i
  cases hx : x i <;> cases hy : y i <;> simp [vadd, hx, hy]

theorem vadd_assoc {n : Nat} (x y z : Vec n) :
    vadd (vadd x y) z = vadd x (vadd y z) := by
  funext i
  cases hx : x i <;> cases hy : y i <;> cases hz : z i <;> simp [vadd, hx, hy, hz]

theorem vadd_eq_zero_iff {n : Nat} (x y : Vec n) :
    vadd x y = vzero n ↔ x = y := by
  constructor
  · intro h
    funext i
    have hi := congrFun h i
    cases hx : x i <;> cases hy : y i <;> simp [vadd, vzero, hx, hy] at hi ⊢
  · intro h
    subst y
    exact vadd_self x

/-- A genuine F₂-linear map: zero and binary addition are preserved. -/
structure Linear (c k : Nat) where
  toFun : Vec c → Vec k
  map_zero : toFun (vzero c) = vzero k
  map_add : ∀ x y, toFun (vadd x y) = vadd (toFun x) (toFun y)

instance {c k : Nat} : CoeFun (Linear c k) (fun _ => Vec c → Vec k) :=
  ⟨Linear.toFun⟩

theorem Linear.ext {c k : Nat} {f g : Linear c k}
    (h : ∀ x, f x = g x) : f = g := by
  cases f with
  | mk f fz fa =>
    cases g with
    | mk g gz ga =>
      have hfg : f = g := funext h
      cases hfg
      rfl

def pzero (k c : Nat) : Vec k × Vec c := (vzero k, vzero c)

def padd {k c : Nat} (p q : Vec k × Vec c) : Vec k × Vec c :=
  (vadd p.1 q.1, vadd p.2 q.2)

/--
A linear subspace of the split product whose vertical projection is onto
and whose intersection with the horizontal kernel is trivial.

Closure under zero and addition is the full subspace condition over F₂.
-/
structure Transverse (k c : Nat) where
  Mem : Vec k × Vec c → Prop
  zero_mem : Mem (pzero k c)
  add_mem : ∀ {p q}, Mem p → Mem q → Mem (padd p q)
  onto : ∀ h : Vec c, ∃ v : Vec k, Mem (v, h)
  kernel_trivial : ∀ v : Vec k, Mem (v, vzero c) → v = vzero k

theorem Transverse.ext {k c : Nat} {U W : Transverse k c}
    (h : ∀ p, U.Mem p ↔ W.Mem p) : U = W := by
  cases U with
  | mk um uz ua uo uk =>
    cases W with
    | mk wm wz wa wo wk =>
      have hm : um = wm := funext (fun p => propext (h p))
      cases hm
      rfl

/-- Every linear map supplies a transverse graph subspace. -/
def graph {c k : Nat} (f : Linear c k) : Transverse k c where
  Mem p := p.1 = f p.2
  zero_mem := f.map_zero.symm
  add_mem := by
    intro p q hp hq
    change vadd p.1 q.1 = f (vadd p.2 q.2)
    rw [hp, hq, f.map_add]
  onto h := ⟨f h, rfl⟩
  kernel_trivial := by
    intro v hv
    exact hv.trans f.map_zero

/-- Trivial horizontal intersection makes the vertical coordinate unique. -/
theorem unique_horizontal {k c : Nat} (U : Transverse k c)
    {h : Vec c} {v w : Vec k}
    (hv : U.Mem (v, h)) (hw : U.Mem (w, h)) : v = w := by
  have hs := U.add_mem hv hw
  change U.Mem (vadd v w, vadd h h) at hs
  rw [vadd_self] at hs
  exact (vadd_eq_zero_iff v w).mp (U.kernel_trivial (vadd v w) hs)

noncomputable def selected {k c : Nat} (U : Transverse k c) (h : Vec c) : Vec k :=
  Classical.choose (U.onto h)

theorem selected_mem {k c : Nat} (U : Transverse k c) (h : Vec c) :
    U.Mem (selected U h, h) := Classical.choose_spec (U.onto h)

theorem selected_zero {k c : Nat} (U : Transverse k c) :
    selected U (vzero c) = vzero k :=
  U.kernel_trivial _ (selected_mem U _)

theorem selected_add {k c : Nat} (U : Transverse k c) (h t : Vec c) :
    selected U (vadd h t) = vadd (selected U h) (selected U t) := by
  apply unique_horizontal U (selected_mem U (vadd h t))
  exact U.add_mem (selected_mem U h) (selected_mem U t)

/-- The unique section of a transverse subspace is automatically linear. -/
noncomputable def linearOfTransverse {k c : Nat} (U : Transverse k c) : Linear c k where
  toFun := selected U
  map_zero := selected_zero U
  map_add := selected_add U

theorem mem_iff_graph {k c : Nat} (U : Transverse k c) (v : Vec k) (h : Vec c) :
    U.Mem (v, h) ↔ v = linearOfTransverse U h := by
  constructor
  · intro hv
    exact unique_horizontal U hv (selected_mem U h)
  · intro hv
    rw [hv]
    exact selected_mem U h

theorem graph_linearOfTransverse {k c : Nat} (U : Transverse k c) :
    graph (linearOfTransverse U) = U := by
  apply Transverse.ext
  intro p
  exact (mem_iff_graph U p.1 p.2).symm

theorem linearOfTransverse_graph {c k : Nat} (f : Linear c k) :
    linearOfTransverse (graph f) = f := by
  apply Linear.ext
  intro h
  exact selected_mem (graph f) h

theorem graph_injective {c k : Nat} {f g : Linear c k}
    (h : graph f = graph g) : f = g := by
  have hm := congrArg (fun U : Transverse k c => linearOfTransverse U) h
  simpa only [linearOfTransverse_graph] using hm

theorem graph_surjective {k c : Nat} (U : Transverse k c) :
    ∃ f : Linear c k, graph f = U :=
  ⟨linearOfTransverse U, graph_linearOfTransverse U⟩

/-- The graph section has the entire quotient as its exact projection image. -/
theorem graph_projection_image {c k : Nat} (f : Linear c k) (h : Vec c) :
    ∃ v : Vec k, (graph f).Mem (v, h) := ⟨f h, rfl⟩

/-- Its exact intersection with the kernel is the zero vector. -/
theorem graph_kernel_intersection {c k : Nat} (f : Linear c k) (v : Vec k) :
    (graph f).Mem (v, vzero c) ↔ v = vzero k := by
  change v = f (vzero c) ↔ v = vzero k
  rw [f.map_zero]

/--
A linear section of the split quotient is a linear map q ↦ (s₁(q), s₂(q))
with s₂(q)=q.  Its free data are exactly the linear horizontal map s₁.
-/
structure SplitSection (c k : Nat) where
  toFun : Vec c → Vec k × Vec c
  map_zero : toFun (vzero c) = pzero k c
  map_add : ∀ x y, toFun (vadd x y) = padd (toFun x) (toFun y)
  right_inverse : ∀ x, (toFun x).2 = x

def sectionOfLinear {c k : Nat} (f : Linear c k) : SplitSection c k where
  toFun x := (f x, x)
  map_zero := by
    change (f (vzero c), vzero c) = (vzero k, vzero c)
    rw [f.map_zero]
  map_add := by
    intro x y
    change (f (vadd x y), vadd x y) = (vadd (f x) (f y), vadd x y)
    rw [f.map_add]
  right_inverse _ := rfl

def linearOfSection {c k : Nat} (s : SplitSection c k) : Linear c k where
  toFun x := (s.toFun x).1
  map_zero := congrArg Prod.fst s.map_zero
  map_add x y := congrArg Prod.fst (s.map_add x y)

theorem sectionOfLinear_linearOfSection {c k : Nat} (s : SplitSection c k) :
    ∀ x, (sectionOfLinear (linearOfSection s)).toFun x = s.toFun x := by
  intro x
  apply Prod.ext
  · rfl
  · exact (s.right_inverse x).symm

theorem linearOfSection_sectionOfLinear {c k : Nat} (f : Linear c k) :
    linearOfSection (sectionOfLinear f) = f := by
  apply Linear.ext
  intro x
  rfl

theorem section_image_iff_graph {c k : Nat} (s : SplitSection c k)
    (v : Vec k) (h : Vec c) :
    (∃ x : Vec c, s.toFun x = (v, h)) ↔ (graph (linearOfSection s)).Mem (v, h) := by
  constructor
  · rintro ⟨x, hx⟩
    have hh : x = h := (s.right_inverse x).symm.trans (congrArg Prod.snd hx)
    subst x
    exact (congrArg Prod.fst hx).symm
  · intro hv
    refine ⟨h, ?_⟩
    apply Prod.ext
    · exact hv.symm
    · exact s.right_inverse h

/-- An exact invariance criterion for graphs under a block upper-triangular map. -/
def blockMap {k c : Nat} (a : Linear k k) (b : Linear c k) (d : Linear c c)
    (p : Vec k × Vec c) : Vec k × Vec c :=
  (vadd (a p.1) (b p.2), d p.2)

theorem graph_invariant_iff {k c : Nat} (a : Linear k k) (b : Linear c k)
    (d : Linear c c) (f : Linear c k) :
    (∀ p, (graph f).Mem p → (graph f).Mem (blockMap a b d p)) ↔
    (∀ h, vadd (a (f h)) (b h) = f (d h)) := by
  constructor
  · intro hinv h
    exact hinv (f h, h) rfl
  · intro heq p hp
    change vadd (a p.1) (b p.2) = f (d p.2)
    change p.1 = f p.2 at hp
    rw [hp]
    exact heq p.2

#print axioms graph_linearOfTransverse
#print axioms linearOfTransverse_graph
#print axioms graph_injective
#print axioms graph_surjective
#print axioms graph_kernel_intersection
#print axioms sectionOfLinear_linearOfSection
#print axioms linearOfSection_sectionOfLinear
#print axioms section_image_iff_graph
#print axioms graph_invariant_iff

end SectionGraphs117


/-!
An exhaustive, nonduplicating enumeration of the transverse binary subspaces
from `SectionGraphs117`.  Its length is exactly `2 ^ (c * k)` for every pair
of dimensions.  This is a general proof of the free-section factor, not a
finite check at selected dimensions.
-/

namespace SectionGraphs117

def consVec {n : Nat} (b : Bool) (x : Vec n) : Vec (n + 1) := Fin.cases b x

def tailVec {n : Nat} (x : Vec (n + 1)) : Vec n := fun i => x i.succ

def embedVec {n : Nat} (x : Vec n) : Vec (n + 1) := consVec false x

def headVec (n : Nat) : Vec (n + 1) := consVec true (vzero n)

theorem cons_head {n : Nat} (b : Bool) (x : Vec n) : consVec b x 0 = b := rfl

theorem tail_cons {n : Nat} (b : Bool) (x : Vec n) : tailVec (consVec b x) = x := rfl

theorem cons_head_tail {n : Nat} (x : Vec (n + 1)) :
    consVec (x 0) (tailVec x) = x := by
  funext i
  exact Fin.cases rfl (fun _ => rfl) i

theorem cons_injective {n : Nat} {b d : Bool} {x y : Vec n}
    (h : consVec b x = consVec d y) : b = d ∧ x = y :=
  ⟨congrFun h 0, congrArg tailVec h⟩

theorem embed_zero {n : Nat} : embedVec (vzero n) = vzero (n + 1) := by
  funext i
  exact Fin.cases rfl (fun _ => rfl) i

theorem embed_add {n : Nat} (x y : Vec n) :
    embedVec (vadd x y) = vadd (embedVec x) (embedVec y) := by
  funext i
  exact Fin.cases rfl (fun _ => rfl) i

theorem tail_add {n : Nat} (x y : Vec (n + 1)) :
    tailVec (vadd x y) = vadd (tailVec x) (tailVec y) := rfl

def restrictLinear {n k : Nat} (f : Linear (n + 1) k) : Linear n k where
  toFun x := f (embedVec x)
  map_zero := by rw [embed_zero, f.map_zero]
  map_add x y := by rw [embed_add, f.map_add]

/-- Choose the image of the new basis vector freely, then extend linearly. -/
def extendLinear {n k : Nat} (v : Vec k) (f : Linear n k) : Linear (n + 1) k where
  toFun x := vadd (if x 0 then v else vzero k) (f (tailVec x))
  map_zero := by
    change vadd (vzero k) (f (vzero n)) = vzero k
    rw [f.map_zero, zero_vadd]
  map_add := by
    intro x y
    change vadd (if Bool.xor (x 0) (y 0) then v else vzero k)
        (f (vadd (tailVec x) (tailVec y))) =
      vadd (vadd (if x 0 then v else vzero k) (f (tailVec x)))
        (vadd (if y 0 then v else vzero k) (f (tailVec y)))
    rw [f.map_add]
    funext i
    cases hx : x 0 <;> cases hy : y 0 <;> cases hv : v i <;>
      cases hfx : f (tailVec x) i <;> cases hfy : f (tailVec y) i <;>
      simp [vadd, vzero, hv, hfx, hfy]

theorem extend_head {n k : Nat} (v : Vec k) (f : Linear n k) :
    extendLinear v f (headVec n) = v := by
  change vadd v (f (vzero n)) = v
  rw [f.map_zero, vadd_zero]

theorem restrict_extend {n k : Nat} (v : Vec k) (f : Linear n k) :
    restrictLinear (extendLinear v f) = f := by
  apply Linear.ext
  intro x
  change vadd (vzero k) (f x) = f x
  exact zero_vadd (f x)

theorem extend_restrict {n k : Nat} (f : Linear (n + 1) k) :
    extendLinear (f (headVec n)) (restrictLinear f) = f := by
  apply Linear.ext
  intro x
  change vadd (if x 0 then f (headVec n) else vzero k) (f (embedVec (tailVec x))) = f x
  cases hx : x 0
  · have he : x = embedVec (tailVec x) := by
      funext i
      exact Fin.cases hx (fun _ => rfl) i
    change vadd (vzero k) (f (embedVec (tailVec x))) = f x
    rw [zero_vadd]
    exact congrArg f he.symm
  · have he : x = vadd (headVec n) (embedVec (tailVec x)) := by
      funext i
      exact Fin.cases hx (fun j => by simp [vadd, headVec, embedVec, consVec, tailVec, vzero]) i
    have hf := congrArg (fun z => f z) he
    rw [f.map_add] at hf
    exact hf.symm

theorem extend_injective {n k : Nat} {v w : Vec k} {f g : Linear n k}
    (h : extendLinear v f = extendLinear w g) : v = w ∧ f = g := by
  constructor
  · have hh := congrArg (fun q : Linear (n + 1) k => q (headVec n)) h
    simpa only [extend_head] using hh
  · have ht := congrArg (fun q : Linear (n + 1) k => restrictLinear q) h
    simpa only [restrict_extend] using ht

def zeroLinear (n k : Nat) : Linear n k where
  toFun _ := vzero k
  map_zero := rfl
  map_add _ _ := (vadd_self (vzero k)).symm

theorem linear_zero_domain {k : Nat} (f : Linear 0 k) : f = zeroLinear 0 k := by
  apply Linear.ext
  intro x
  have hx : x = vzero 0 := by
    funext i
    exact Fin.elim0 i
  change f x = vzero k
  rw [hx, f.map_zero]

def allVec : (n : Nat) → List (Vec n)
  | 0 => [vzero 0]
  | n + 1 => (allVec n).map (consVec false) ++ (allVec n).map (consVec true)

theorem allVec_complete (n : Nat) (x : Vec n) : x ∈ allVec n := by
  induction n with
  | zero =>
    have hx : x = vzero 0 := by
      funext i
      exact Fin.elim0 i
    simp [allVec, hx]
  | succ n ih =>
    have hm := ih (tailVec x)
    have he := cons_head_tail x
    cases hx : x 0
    · apply List.mem_append_left
      apply List.mem_map.mpr
      exact ⟨tailVec x, hm, by simpa only [hx] using he⟩
    · apply List.mem_append_right
      apply List.mem_map.mpr
      exact ⟨tailVec x, hm, by simpa only [hx] using he⟩

theorem nodup_map_injective {α β : Type} (f : α → β) {xs : List α}
    (hx : xs.Nodup) (hf : Function.Injective f) : (xs.map f).Nodup := by
  exact List.Pairwise.map f (fun a b hab he => hab (hf he)) hx

theorem allVec_nodup (n : Nat) : (allVec n).Nodup := by
  induction n with
  | zero => simp [allVec]
  | succ n ih =>
    apply List.nodup_append.mpr
    refine ⟨nodup_map_injective (consVec false) ih ?_,
      nodup_map_injective (consVec true) ih ?_, ?_⟩
    · intro x y h
      exact (cons_injective h).2
    · intro x y h
      exact (cons_injective h).2
    · intro x hx y hy he
      obtain ⟨v, _, rfl⟩ := List.mem_map.mp hx
      obtain ⟨w, _, rfl⟩ := List.mem_map.mp hy
      have hb := (cons_injective he).1
      contradiction

theorem allVec_length (n : Nat) : (allVec n).length = 2 ^ n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [allVec, List.length_append, List.length_map, ih, Nat.pow_succ]
    omega

/-- Cartesian lists, with explicit disjointness and no decidable-equality requirement. -/
def cartesian {α β : Type} (xs : List α) (ys : List β) : List (α × β) :=
  xs.flatMap (fun x => ys.map (fun y => (x, y)))

theorem mem_cartesian {α β : Type} {xs : List α} {ys : List β} {x : α} {y : β} :
    (x, y) ∈ cartesian xs ys ↔ x ∈ xs ∧ y ∈ ys := by
  simp [cartesian, List.mem_flatMap, List.mem_map]

theorem cartesian_length {α β : Type} (xs : List α) (ys : List β) :
    (cartesian xs ys).length = xs.length * ys.length := by
  induction xs with
  | nil => simp [cartesian]
  | cons x xs ih =>
    change ((ys.map (fun y => (x, y))) ++ cartesian xs ys).length =
      (xs.length + 1) * ys.length
    rw [List.length_append, List.length_map, ih, Nat.add_mul, Nat.one_mul]
    omega

theorem cartesian_nodup {α β : Type} {xs : List α} {ys : List β}
    (hx : xs.Nodup) (hy : ys.Nodup) : (cartesian xs ys).Nodup := by
  induction xs with
  | nil => simp [cartesian]
  | cons x xs ih =>
    obtain ⟨hnot, htail⟩ := List.nodup_cons.mp hx
    change ((ys.map (fun y => (x, y))) ++ cartesian xs ys).Nodup
    apply List.nodup_append.mpr
    refine ⟨nodup_map_injective (fun y => (x, y)) hy ?_, ih htail, ?_⟩
    · intro a b h
      exact congrArg Prod.snd h
    · intro p hp q hq he
      obtain ⟨y, _, rfl⟩ := List.mem_map.mp hp
      subst q
      exact hnot (mem_cartesian.mp hq).1

def allLinear : (c k : Nat) → List (Linear c k)
  | 0, k => [zeroLinear 0 k]
  | c + 1, k => (cartesian (allVec k) (allLinear c k)).map
      (fun p => extendLinear p.1 p.2)

theorem allLinear_complete (c k : Nat) (f : Linear c k) : f ∈ allLinear c k := by
  induction c with
  | zero => simp [allLinear, linear_zero_domain f]
  | succ c ih =>
    apply List.mem_map.mpr
    refine ⟨(f (headVec c), restrictLinear f), ?_, extend_restrict f⟩
    exact mem_cartesian.mpr ⟨allVec_complete k _, ih (restrictLinear f)⟩

theorem allLinear_nodup (c k : Nat) : (allLinear c k).Nodup := by
  induction c with
  | zero => simp [allLinear]
  | succ c ih =>
    apply nodup_map_injective _ (cartesian_nodup (allVec_nodup k) ih)
    intro p q hpq
    have hh := extend_injective hpq
    exact Prod.ext hh.1 hh.2

theorem allLinear_length (c k : Nat) : (allLinear c k).length = 2 ^ (c * k) := by
  induction c with
  | zero => simp [allLinear]
  | succ c ih =>
    simp only [allLinear, List.length_map, cartesian_length, allVec_length, ih,
      Nat.succ_mul, Nat.pow_add]
    exact Nat.mul_comm _ _

def allTransverse (k c : Nat) : List (Transverse k c) :=
  (allLinear c k).map graph

theorem allTransverse_complete (k c : Nat) (U : Transverse k c) :
    U ∈ allTransverse k c := by
  apply List.mem_map.mpr
  exact ⟨linearOfTransverse U, allLinear_complete c k _, graph_linearOfTransverse U⟩

theorem allTransverse_nodup (k c : Nat) : (allTransverse k c).Nodup :=
  nodup_map_injective graph (allLinear_nodup c k) (fun _ _ h => graph_injective h)

theorem allTransverse_length (k c : Nat) : (allTransverse k c).length = 2 ^ (c * k) := by
  exact (List.length_map graph).trans (allLinear_length c k)

/--
Exact section count for every pair of dimensions, expressed without Mathlib
cardinal infrastructure: an exhaustive duplicate-free list has that length.
-/
theorem binary_section_count (k c : Nat) :
    ∃ L : List (Transverse k c), L.Nodup ∧ (∀ U, U ∈ L) ∧ L.length = 2 ^ (c * k) :=
  ⟨allTransverse k c, allTransverse_nodup k c, allTransverse_complete k c,
    allTransverse_length k c⟩

#print axioms extend_restrict
#print axioms extend_injective
#print axioms allVec_nodup
#print axioms allVec_complete
#print axioms allLinear_complete
#print axioms allLinear_nodup
#print axioms allLinear_length
#print axioms binary_section_count

end SectionGraphs117
