import Std

namespace AffineMasks77

/-- A binary linear evaluation map: addition on the first input is XOR. -/
structure EvalSpace (V : Type) where
  add : V → V → V
  dot : V → V → Bool
  add_dot : ∀ a b v, dot (add a b) v = (dot a v ^^ dot b v)

def sgn (b : Bool) : Int := if b then -1 else 1

def annihilates {V : Type} (S : EvalSpace V) (L : List V) (v : V) : Bool :=
  L.all (fun g => !S.dot g v)

def mask {V : Type} (S : EvalSpace V) (x : V) (L : List V) (v : V) : Int :=
  if annihilates S L v then sgn (S.dot x v) else 0

def Family {V : Type} (S : EvalSpace V) (f : V → Int) : Prop :=
  ∃ x L, f = mask S x L

def UniqueDiag {V : Type} (S : EvalSpace V) (f : V → Int) : Prop :=
  ∀ y z : V → Int, Family S y → Family S z →
    (∀ v, y v + z v = 2 * f v) → y = z

theorem mask_ternary {V : Type} (S : EvalSpace V) (x : V) (L : List V) (v : V) :
    -1 ≤ mask S x L v ∧ mask S x L v ≤ 1 := by
  unfold mask sgn
  split <;> (try split) <;> omega

theorem annihilates_iff {V : Type} (S : EvalSpace V) (L : List V) (v : V) :
    annihilates S L v = true ↔ ∀ g ∈ L, S.dot g v = false := by
  simp [annihilates, List.all_eq_true]

def elim {V : Type} (S : EvalSpace V) (w g h : V) : V :=
  if S.dot h w then S.add h g else h

def reduced {V : Type} (S : EvalSpace V) (L : List V) (w g : V) : List V :=
  L.map (elim S w g)

theorem elim_dot {V : Type} (S : EvalSpace V) (w g h v : V) :
    S.dot (elim S w g h) v =
      (S.dot h v ^^ (S.dot h w && S.dot g v)) := by
  unfold elim
  cases S.dot h w <;> simp [S.add_dot]

theorem reduced_annihilates_w {V : Type} (S : EvalSpace V) (L : List V) (w g : V)
    (hg : S.dot g w = true) : annihilates S (reduced S L w g) w = true := by
  apply (annihilates_iff S _ _).mpr
  intro a ha
  obtain ⟨h, _, rfl⟩ := List.mem_map.mp ha
  rw [elim_dot, hg]
  cases S.dot h w <;> decide

theorem annihilation_split {V : Type} (S : EvalSpace V) (L : List V) (w g v : V)
    (hg : g ∈ L) :
    annihilates S L v = (annihilates S (reduced S L w g) v && !S.dot g v) := by
  apply Bool.eq_iff_iff.mpr
  rw [Bool.and_eq_true]
  simp only [Bool.not_eq_true' ]
  rw [annihilates_iff, annihilates_iff]
  constructor
  · intro h
    refine ⟨?_, h g hg⟩
    intro a ha
    obtain ⟨b, hb, rfl⟩ := List.mem_map.mp ha
    rw [elim_dot, h b hb, h g hg]
    cases S.dot b w <;> decide
  · rintro ⟨hr, hd⟩ b hb
    have h := hr (elim S w g b) (List.mem_map.mpr ⟨b, hb, rfl⟩)
    rw [elim_dot, hd] at h
    simpa using h

theorem split_midpoint {V : Type} (S : EvalSpace V) (L : List V) (x w g : V)
    (hg : g ∈ L) (hw : S.dot g w = true) :
    let L' := reduced S L w g
    (∀ v, mask S x L' v + mask S (S.add x g) L' v = 2 * mask S x L v) ∧
      mask S x L' ≠ mask S (S.add x g) L' := by
  dsimp
  constructor
  · intro v
    unfold mask
    rw [annihilation_split S L w g v hg, S.add_dot]
    cases ha : annihilates S (reduced S L w g) v <;>
      cases hd : S.dot g v <;> cases hx : S.dot x v <;> decide
  · intro h
    have he := congrFun h w
    simp [mask, reduced_annihilates_w S L w g hw, S.add_dot, hw, sgn] at he
    cases hx : S.dot x w <;> simp [hx] at he

theorem unique_diag_character {V : Type} (S : EvalSpace V) (x : V) (L : List V) :
    UniqueDiag S (mask S x L) ↔ ∀ v, annihilates S L v = true := by
  constructor
  · intro hu w
    cases ha : annihilates S L w
    · exfalso
      have hg : ∃ g ∈ L, S.dot g w = true := by
        apply Classical.byContradiction
        intro hh
        have ht : annihilates S L w = true := (annihilates_iff S L w).mpr (by
          intro g hg
          cases hd : S.dot g w
          · rfl
          · exact False.elim (hh ⟨g, hg, hd⟩))
        simp [ha] at ht
      obtain ⟨g, hg, hw⟩ := hg
      obtain ⟨hm, hne⟩ := split_midpoint S L x w g hg hw
      exact hne (hu _ _ ⟨x, _, rfl⟩ ⟨S.add x g, _, rfl⟩ hm)
    · rfl
  · intro ha y z hy hz hsum
    obtain ⟨a, A, rfl⟩ := hy
    obtain ⟨b, B, rfl⟩ := hz
    funext v
    have hy := mask_ternary S a A v
    have hz := mask_ternary S b B v
    have h := hsum v
    have hxval : mask S x L v = sgn (S.dot x v) := by
      unfold mask
      rw [ha v]
      rfl
    rw [hxval] at h
    cases hx : S.dot x v <;> simp [hx, sgn] at h <;> omega

theorem unique_diag_iff_empty_mask {V : Type} (S : EvalSpace V) (f : V → Int)
    (hf : Family S f) : UniqueDiag S f ↔ ∃ x, f = mask S x [] := by
  obtain ⟨x, L, rfl⟩ := hf
  constructor
  · intro hu
    refine ⟨x, ?_⟩
    funext v
    unfold mask
    rw [(unique_diag_character S x L).mp hu v]
    rfl
  · rintro ⟨a, h⟩
    rw [h]
    apply (unique_diag_character S a []).mpr
    intro v
    rfl


abbrev Vec (n : Nat) := Fin n → Bool

def vxor {n : Nat} (a b : Vec n) : Vec n := fun i => a i ^^ b i

def vdot : (n : Nat) → Vec n → Vec n → Bool
  | 0, _, _ => false
  | n+1, a, b => (a 0 && b 0) ^^ vdot n (fun i => a i.succ) (fun i => b i.succ)

def zero (n : Nat) : Vec n := fun _ => false

def unit {n : Nat} (i : Fin n) : Vec n := fun j => decide (i = j)

theorem vdot_zero (n : Nat) (v : Vec n) : vdot n (zero n) v = false := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change ((false && v 0) ^^ vdot n (zero n) (fun i => v i.succ)) = false
    simpa using ih (fun i => v i.succ)

theorem vdot_add (n : Nat) (a b v : Vec n) :
    vdot n (vxor a b) v = (vdot n a v ^^ vdot n b v) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [vdot]
    change (((a 0 ^^ b 0) && v 0) ^^ vdot n (vxor (fun i => a i.succ) (fun i => b i.succ)) (fun i => v i.succ)) = _
    rw [ih]
    cases a 0 <;> cases b 0 <;> cases v 0 <;>
      cases vdot n (fun i => a i.succ) (fun i => v i.succ) <;>
      cases vdot n (fun i => b i.succ) (fun i => v i.succ) <;> decide

theorem vdot_unit_left (n : Nat) (i : Fin n) (v : Vec n) : vdot n (unit i) v = v i := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    refine Fin.cases ?_ (fun j => ?_) i
    · have htail : (fun k : Fin n => unit (0 : Fin (n+1)) k.succ) = zero n := by
        funext k
        simp [unit, zero, Ne.symm (Fin.succ_ne_zero k)]
      simp only [vdot, htail, vdot_zero]
      simp [unit]
    · have htail : (fun k : Fin n => unit j.succ k.succ) = unit j := by
        funext k
        simp [unit]
      simp only [vdot, htail, ih]
      simp [unit, Fin.succ_ne_zero]

theorem vdot_symm (n : Nat) (a b : Vec n) : vdot n a b = vdot n b a := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [vdot]
    rw [Bool.and_comm (a 0) (b 0), ih]

def binary (n : Nat) : EvalSpace (Vec n) where
  add := vxor
  dot := vdot n
  add_dot := vdot_add n

theorem char_inj (n : Nat) : Function.Injective (fun x : Vec n => mask (binary n) x []) := by
  intro a b h
  funext i
  have he := congrFun h (unit i)
  change sgn (vdot n a (unit i)) = sgn (vdot n b (unit i)) at he
  rw [vdot_symm n a, vdot_symm n b, vdot_unit_left, vdot_unit_left] at he
  cases ha : a i <;> cases hb : b i <;> simp [ha, hb, sgn] at he ⊢

def product (r s : Nat) : EvalSpace (Vec r × Vec s) where
  add a b := (vxor a.1 b.1, vxor a.2 b.2)
  dot a b := vdot r a.1 b.1 ^^ vdot s a.2 b.2
  add_dot := by
    intro a b v
    simp only [vdot_add]
    cases vdot r a.1 v.1 <;> cases vdot r b.1 v.1 <;>
      cases vdot s a.2 v.2 <;> cases vdot s b.2 v.2 <;> decide

def rows (r s : Nat) (F : Fin r → Vec s) : List (Vec r × Vec s) :=
  List.ofFn (fun i : Fin r => (unit i, F i))

def graphMask (r s : Nat) (F : Fin r → Vec s) : (Vec r × Vec s) → Int :=
  mask (product r s) (zero r, zero s) (rows r s F)

theorem graph_annihilation (r s : Nat) (F : Fin r → Vec s) (v : Vec r × Vec s) :
    annihilates (product r s) (rows r s F) v = true ↔ ∀ i, v.1 i = vdot s (F i) v.2 := by
  rw [annihilates_iff]
  constructor
  · intro h i
    have he := h (unit i, F i) (List.mem_ofFn.mpr ⟨i, rfl⟩)
    change (vdot r (unit i) v.1 ^^ vdot s (F i) v.2) = false at he
    rw [vdot_unit_left] at he
    have aux : ∀ a b : Bool, (a ^^ b) = false → a = b := by decide
    exact aux _ _ he
  · intro h g hg
    obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hg
    change (vdot r (unit i) v.1 ^^ vdot s (F i) v.2) = false
    rw [vdot_unit_left, h i]
    exact Bool.xor_self _

theorem graphMask_inj (r s : Nat) : Function.Injective (graphMask r s) := by
  intro F G he
  funext i j
  let v : Vec r × Vec s := (fun k => vdot s (F k) (unit j), unit j)
  have hf : annihilates (product r s) (rows r s F) v = true :=
    (graph_annihilation r s F v).mpr (fun _ => rfl)
  have eq := congrFun he v
  have hzero : (product r s).dot (zero r, zero s) v = false := by
    change (vdot r (zero r) v.1 ^^ vdot s (zero s) v.2) = false
    rw [vdot_zero, vdot_zero]
    rfl
  unfold graphMask mask at eq
  rw [hf, hzero] at eq
  have hg : annihilates (product r s) (rows r s G) v = true := by
    cases hh : annihilates (product r s) (rows r s G) v <;> simp [hh, sgn] at eq ⊢
  have h := (graph_annihilation r s G v).mp hg i
  change vdot s (F i) (unit j) = vdot s (G i) (unit j) at h
  rw [vdot_symm s (F i), vdot_symm s (G i), vdot_unit_left, vdot_unit_left] at h
  exact h


-- Finite enumeration without Mathlib.
theorem nodup_map_inj {α β : Type} (f : α → β) (hf : Function.Injective f)
    {xs : List α} (hx : xs.Nodup) : (xs.map f).Nodup :=
  List.Pairwise.map f (fun _ _ hab he => hab (hf he)) hx

theorem nodup_flatMap {α β : Type} (xs : List α) (f : α → List β)
    (hx : xs.Nodup) (hlocal : ∀ a ∈ xs, (f a).Nodup)
    (hdisj : ∀ a ∈ xs, ∀ b ∈ xs, a ≠ b → ∀ u ∈ f a, ∀ v ∈ f b, u ≠ v) :
    (xs.flatMap f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.nodup_cons] at hx
    rw [List.flatMap_cons, List.nodup_append]
    refine ⟨hlocal a (by simp), ih hx.2 ?_ ?_, ?_⟩
    · intro b hb
      exact hlocal b (by simp [hb])
    · intro b hb c hc hbc
      exact hdisj b (by simp [hb]) c (by simp [hc]) hbc
    · intro u hu v hv
      obtain ⟨b, hb, hvb⟩ := List.mem_flatMap.mp hv
      exact hdisj a (by simp) b (by simp [hb]) (fun he => hx.1 (he ▸ hb)) u hu v hvb

theorem length_flatMap_const {α β : Type} (xs : List α) (f : α → List β) (n : Nat)
    (h : ∀ a ∈ xs, (f a).length = n) : (xs.flatMap f).length = xs.length * n := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.flatMap_cons, List.length_append, List.length_cons]
    rw [h a (by simp), ih (fun b hb => h b (by simp [hb])), Nat.add_mul]
    simp [Nat.add_comm]

def consFn {α : Type} {n : Nat} (a : α) (f : Fin n → α) : Fin (n+1) → α := Fin.cases a f

theorem consFn_inj_tail {α : Type} {n : Nat} (a : α) :
    Function.Injective (consFn (n := n) a) := by
  intro f g h
  funext i
  exact congrFun h i.succ

theorem consFn_eq_head {α : Type} {n : Nat} (a b : α) (f g : Fin n → α)
    (h : consFn a f = consFn b g) : a = b := congrFun h 0

def enumFn {α : Type} : (n : Nat) → List α → List (Fin n → α)
  | 0, _ => [Fin.elim0]
  | n+1, xs => xs.flatMap (fun a => (enumFn n xs).map (consFn a))

theorem enumFn_length {α : Type} (n : Nat) (xs : List α) :
    (enumFn n xs).length = xs.length ^ n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    unfold enumFn
    rw [length_flatMap_const xs _ (xs.length^n) (fun a _ => by simp [ih])]
    rw [Nat.pow_succ, Nat.mul_comm]

theorem enumFn_mem {α : Type} (n : Nat) (xs : List α) (f : Fin n → α) :
    f ∈ enumFn n xs ↔ ∀ i, f i ∈ xs := by
  induction n with
  | zero =>
    constructor
    · intro _ i
      exact Fin.elim0 i
    · intro _
      have hf : f = Fin.elim0 := by
        funext i
        exact Fin.elim0 i
      simp [enumFn, hf]
  | succ n ih =>
    unfold enumFn
    constructor
    · intro hf i
      obtain ⟨a, ha, hf⟩ := List.mem_flatMap.mp hf
      obtain ⟨g, hg, rfl⟩ := List.mem_map.mp hf
      refine Fin.cases ?_ (fun j => ?_) i
      · exact ha
      · exact (ih g).mp hg j
    · intro h
      apply List.mem_flatMap.mpr
      refine ⟨f 0, h 0, List.mem_map.mpr ⟨fun j => f j.succ, ?_, ?_⟩⟩
      · exact (ih _).mpr (fun j => h j.succ)
      · funext i
        refine Fin.cases ?_ (fun _ => ?_) i <;> rfl

theorem enumFn_nodup {α : Type} (n : Nat) (xs : List α) (hx : xs.Nodup) :
    (enumFn n xs).Nodup := by
  induction n with
  | zero => simp [enumFn]
  | succ n ih =>
    unfold enumFn
    apply nodup_flatMap xs _ hx
    · intro a _
      exact nodup_map_inj _ (consFn_inj_tail a) ih
    · intro a _ b _ hab u hu v hv h
      obtain ⟨f, _, rfl⟩ := List.mem_map.mp hu
      obtain ⟨g, _, rfl⟩ := List.mem_map.mp hv
      exact hab (consFn_eq_head a b f g h)

def enumVec (n : Nat) : List (Vec n) := enumFn n [false,true]

theorem enumVec_length (n : Nat) : (enumVec n).length = 2^n := enumFn_length n _

theorem enumVec_mem (n : Nat) (v : Vec n) : v ∈ enumVec n := by
  apply (enumFn_mem n _ _).mpr
  intro i
  cases v i <;> simp

theorem enumVec_nodup (n : Nat) : (enumVec n).Nodup := enumFn_nodup n _ (by decide)

def pairList {α β : Type} (xs : List α) (ys : List β) : List (α × β) :=
  xs.flatMap fun a => ys.map fun b => (a,b)

theorem pairList_mem {α β : Type} (xs : List α) (ys : List β) (a : α) (b : β) :
    (a,b) ∈ pairList xs ys ↔ a ∈ xs ∧ b ∈ ys := by
  simp [pairList, List.mem_flatMap, List.mem_map]

theorem pairList_length {α β : Type} (xs : List α) (ys : List β) :
    (pairList xs ys).length = xs.length * ys.length :=
  length_flatMap_const xs _ ys.length (fun _ _ => List.length_map _)

theorem pairList_nodup {α β : Type} (xs : List α) (ys : List β)
    (hx : xs.Nodup) (hy : ys.Nodup) : (pairList xs ys).Nodup := by
  unfold pairList
  apply nodup_flatMap xs _ hx
  · intro a _
    exact nodup_map_inj _ (by intro a b h; exact congrArg Prod.snd h) hy
  · intro a _ b _ hab u hu v hv h
    obtain ⟨c, _, rfl⟩ := List.mem_map.mp hu
    obtain ⟨d, _, rfl⟩ := List.mem_map.mp hv
    exact hab (congrArg Prod.fst h)

def enumPair (r s : Nat) : List (Vec r × Vec s) := pairList (enumVec r) (enumVec s)

theorem enumPair_length (r s : Nat) : (enumPair r s).length = 2^(r+s) := by
  rw [enumPair, pairList_length, enumVec_length, enumVec_length, Nat.pow_add]

theorem enumPair_mem (r s : Nat) (v : Vec r × Vec s) : v ∈ enumPair r s :=
  (pairList_mem _ _ _ _).mpr ⟨enumVec_mem r _, enumVec_mem s _⟩

theorem enumPair_nodup (r s : Nat) : (enumPair r s).Nodup :=
  pairList_nodup _ _ (enumVec_nodup r) (enumVec_nodup s)

def enumMatrix (r s : Nat) : List (Fin r → Vec s) := enumFn r (enumVec s)

theorem enumMatrix_length (r s : Nat) : (enumMatrix r s).length = 2^(r*s) := by
  rw [enumMatrix, enumFn_length, enumVec_length, ← Nat.pow_mul, Nat.mul_comm]

theorem enumMatrix_nodup (r s : Nat) : (enumMatrix r s).Nodup :=
  enumFn_nodup r _ (enumVec_nodup s)


def subsets {α : Type} : List α → List (List α)
  | [] => [[]]
  | a::xs => subsets xs ++ (subsets xs).map (fun l => a::l)

theorem filter_mem_subsets {α : Type} (p : α → Bool) (xs : List α) :
    xs.filter p ∈ subsets xs := by
  induction xs with
  | nil => simp [subsets]
  | cons a xs ih =>
    rw [subsets, List.mem_append]
    cases h : p a
    · left
      simpa [List.filter_cons, h] using ih
    · right
      exact List.mem_map.mpr ⟨xs.filter p, ih, by simp [h]⟩

def distinct {α : Type} [DecidableEq α] (xs : List α) : List α :=
  xs.foldr (fun a l => if a ∈ l then l else a :: l) []

theorem distinct_cons {α : Type} [DecidableEq α] (a : α) (xs : List α) :
    distinct (a::xs) = if a ∈ distinct xs then distinct xs else a::distinct xs := rfl

theorem distinct_mem {α : Type} [DecidableEq α] (xs : List α) (a : α) : a ∈ distinct xs ↔ a ∈ xs := by
  induction xs generalizing a with
  | nil => rfl
  | cons b xs ih =>
    rw [distinct_cons]
    by_cases h : b ∈ distinct xs
    · rw [ite_eq_left h, ih, List.mem_cons]
      constructor
      · exact Or.inr
      · rintro (he | hm)
        · rw [he]
          exact (ih b).mp h
        · exact hm
    · rw [ite_eq_right h, List.mem_cons, List.mem_cons, ih]

theorem distinct_nodup {α : Type} [DecidableEq α] (xs : List α) : (distinct xs).Nodup := by
  induction xs with
  | nil => exact List.nodup_nil
  | cons a xs ih =>
    rw [distinct_cons]
    split
    · exact ih
    · exact List.nodup_cons.mpr ⟨by assumption,ih⟩

noncomputable def allMasks {V : Type} (S : EvalSpace V) (vs : List V) : List (V → Int) := by
  classical
  exact distinct (vs.flatMap fun x => (subsets vs).map (mask S x))

theorem allMasks_mem {V : Type} (S : EvalSpace V) (vs : List V) (hvs : ∀ v, v ∈ vs)
    (f : V → Int) : f ∈ allMasks S vs ↔ Family S f := by
  classical
  unfold allMasks
  rw [distinct_mem, List.mem_flatMap]
  constructor
  · rintro ⟨x, _, h⟩
    obtain ⟨L, _, rfl⟩ := List.mem_map.mp h
    exact ⟨x,L,rfl⟩
  · rintro ⟨x,L,rfl⟩
    let L' := vs.filter (fun v => decide (v ∈ L))
    refine ⟨x,hvs x,List.mem_map.mpr ⟨L',filter_mem_subsets _ _,?_⟩⟩
    funext v
    have hl : ∀ g, g ∈ L' ↔ g ∈ L := by
      intro g
      simp [L', hvs g]
    have he : annihilates S L' v = annihilates S L v := by
      apply Bool.eq_iff_iff.mpr
      simp only [annihilates_iff, hl]
    simp only [mask, he]

theorem allMasks_nodup {V : Type} (S : EvalSpace V) (vs : List V) :
    (allMasks S vs).Nodup := by
  classical
  exact distinct_nodup _

theorem product_char_inj (r s : Nat) :
    Function.Injective (fun x : Vec r × Vec s => mask (product r s) x []) := by
  intro a b h
  apply Prod.ext
  · funext i
    have he := congrFun h (unit i,zero s)
    change sgn (vdot r a.1 (unit i) ^^ vdot s a.2 (zero s)) =
      sgn (vdot r b.1 (unit i) ^^ vdot s b.2 (zero s)) at he
    rw [vdot_symm r a.1,vdot_symm r b.1,vdot_unit_left,vdot_unit_left,
      vdot_symm s a.2,vdot_symm s b.2,vdot_zero,vdot_zero] at he
    cases ha : a.1 i <;> cases hb : b.1 i <;> simp [ha,hb,sgn] at he ⊢
  · funext j
    have he := congrFun h (zero r,unit j)
    change sgn (vdot r a.1 (zero r) ^^ vdot s a.2 (unit j)) =
      sgn (vdot r b.1 (zero r) ^^ vdot s b.2 (unit j)) at he
    rw [vdot_symm s a.2,vdot_symm s b.2,vdot_unit_left,vdot_unit_left,
      vdot_symm r a.1,vdot_symm r b.1,vdot_zero,vdot_zero] at he
    cases ha : a.2 j <;> cases hb : b.2 j <;> simp [ha,hb,sgn] at he ⊢

noncomputable def block (r s : Nat) : List ((Vec r × Vec s) → Int) :=
  allMasks (product r s) (enumPair r s)

def characters (r s : Nat) : List ((Vec r × Vec s) → Int) :=
  (enumPair r s).map (fun x => mask (product r s) x [])

theorem characters_nodup (r s : Nat) : (characters r s).Nodup :=
  nodup_map_inj _ (product_char_inj r s) (enumPair_nodup r s)

theorem characters_length (r s : Nat) : (characters r s).length = 2^(r+s) := by
  rw [characters,List.length_map,enumPair_length]

theorem block_nodup (r s : Nat) : (block r s).Nodup := allMasks_nodup _ _

theorem block_mem (r s : Nat) (f : (Vec r × Vec s) → Int) :
    f ∈ block r s ↔ Family (product r s) f :=
  allMasks_mem _ _ (enumPair_mem r s) _

theorem block_ternary (r s : Nat) (f : (Vec r × Vec s) → Int) (hf : f ∈ block r s) (v : Vec r × Vec s) :
    -1 ≤ f v ∧ f v ≤ 1 := by
  obtain ⟨x,L,rfl⟩ := (block_mem r s f).mp hf
  exact mask_ternary _ _ _ _

theorem block_size (r s : Nat) : 2^(r*s) ≤ (block r s).length := by
  let ms := (enumMatrix r s).map (graphMask r s)
  have hn : ms.Nodup := nodup_map_inj _ (graphMask_inj r s) (enumMatrix_nodup r s)
  have hsub : ms ⊆ block r s := by
    intro f hf
    obtain ⟨F,_,rfl⟩ := List.mem_map.mp hf
    exact (block_mem r s _).mpr ⟨(zero r,zero s),rows r s F,rfl⟩
  have h := List.Nodup.length_le_of_subset hn hsub
  simpa [ms,enumMatrix_length] using h

theorem characters_iff (r s : Nat) (f : (Vec r × Vec s) → Int) :
    f ∈ characters r s ↔ f ∈ block r s ∧ UniqueDiag (product r s) f := by
  constructor
  · intro hf
    obtain ⟨x,_,rfl⟩ := List.mem_map.mp hf
    have hm : Family (product r s) (mask (product r s) x []) := ⟨x,[],rfl⟩
    exact ⟨(block_mem r s _).mpr hm,(unique_diag_iff_empty_mask _ _ hm).mpr ⟨x,rfl⟩⟩
  · rintro ⟨hf,hu⟩
    obtain ⟨x,rfl⟩ := (unique_diag_iff_empty_mask _ _ ((block_mem r s _).mp hf)).mp hu
    exact List.mem_map.mpr ⟨x,enumPair_mem r s x,rfl⟩


-- Ordered representatives of unordered-unique sums.
def UniquePair {V : Type} (A : List (V → Int)) (x y : V → Int) : Prop :=
  x ∈ A ∧ y ∈ A ∧ ∀ a b, a ∈ A → b ∈ A →
    (∀ v, a v + b v = x v + y v) →
    (a = x ∧ b = y) ∨ (a = y ∧ b = x)

def UniqueTuplePair {α : Type} (A : List α) (R : α → α → α → α → Prop)
    {t : Nat} (x y : Fin t → α) : Prop :=
  x ∈ enumFn t A ∧ y ∈ enumFn t A ∧
  ∀ a b, a ∈ enumFn t A → b ∈ enumFn t A → (∀ i, R (a i) (b i) (x i) (y i)) →
    (a = x ∧ b = y) ∨ (a = y ∧ b = x)

def update {α : Type} {t : Nat} (f : Fin t → α) (i : Fin t) (a : α) : Fin t → α :=
  fun j => if j = i then a else f j

theorem update_at {α : Type} {t : Nat} (f : Fin t → α) (i : Fin t) (a : α) :
    update f i a i = a := by simp [update]

theorem update_other {α : Type} {t : Nat} (f : Fin t → α) (i j : Fin t) (a : α)
    (h : j ≠ i) : update f i a j = f j := by simp [update,h]

theorem update_mem {α : Type} {t : Nat} (A : List α) (f : Fin t → α) (i : Fin t) (a : α)
    (hf : f ∈ enumFn t A) (ha : a ∈ A) : update f i a ∈ enumFn t A := by
  apply (enumFn_mem t A _).mpr
  intro j
  by_cases h : j = i
  · subst j
    simpa [update] using ha
  · rw [update_other _ _ _ _ h]
    exact (enumFn_mem t A _).mp hf j

theorem unique_tuple_coordinate {α : Type} {t : Nat} (A : List α)
    (R : α → α → α → α → Prop) (hr : ∀ a b, R a b a b)
    (x y : Fin t → α) (h : UniqueTuplePair A R x y) (i : Fin t)
    (a b : α) (ha : a ∈ A) (hb : b ∈ A) (hab : R a b (x i) (y i)) :
    (a = x i ∧ b = y i) ∨ (a = y i ∧ b = x i) := by
  have hpoint : ∀ j, R (update x i a j) (update y i b j) (x j) (y j) := by
    intro j
    by_cases hj : j = i
    · subst j
      simpa [update_at] using hab
    · rw [update_other _ _ _ _ hj, update_other _ _ _ _ hj]
      exact hr _ _
  rcases h.2.2 _ _ (update_mem A x i a h.1 ha) (update_mem A y i b h.2.1 hb) hpoint with he | he
  · left
    exact ⟨by simpa [update_at] using congrFun he.1 i,by simpa [update_at] using congrFun he.2 i⟩
  · right
    exact ⟨by simpa [update_at] using congrFun he.1 i,by simpa [update_at] using congrFun he.2 i⟩

theorem unique_tuple_one_difference {α : Type} {t : Nat} (A : List α)
    (R : α → α → α → α → Prop) (hr : ∀ a b, R a b a b)
    (hs : ∀ a b, R b a a b) (x y : Fin t → α) (h : UniqueTuplePair A R x y)
    (i j : Fin t) (hi : x i ≠ y i) (hj : x j ≠ y j) : i = j := by
  apply Classical.byContradiction
  intro hij
  have hpoint : ∀ k, R (update x i (y i) k) (update y i (x i) k) (x k) (y k) := by
    intro k
    by_cases hk : k = i
    · subst k
      simpa [update_at] using hs (x i) (y i)
    · rw [update_other _ _ _ _ hk,update_other _ _ _ _ hk]
      exact hr _ _
  have h1 := update_mem A x i (y i) h.1 ((enumFn_mem t A y).mp h.2.1 i)
  have h2 := update_mem A y i (x i) h.2.1 ((enumFn_mem t A x).mp h.1 i)
  rcases h.2.2 _ _ h1 h2 hpoint with he | he
  · exact hi (by simpa [update_at] using (congrFun he.1 i).symm)
  · exact hj (by simpa [update_other _ _ _ _ (Ne.symm hij)] using congrFun he.1 j)

def EqSum {V : Type} (a b x y : V → Int) : Prop := ∀ v, a v+b v=x v+y v

theorem eqSum_refl {V : Type} (a b : V → Int) : EqSum a b a b := fun _ => rfl

theorem eqSum_swap {V : Type} (a b : V → Int) : EqSum b a a b := fun _ => Int.add_comm _ _

theorem unique_block_diagonal {r s : Nat} (x : (Vec r × Vec s) → Int)
    (h : UniquePair (block r s) x x) : x ∈ characters r s := by
  apply (characters_iff r s x).mpr
  refine ⟨h.1,?_⟩
  intro a b ha hb he
  have hsum : ∀ v, a v + b v = x v + x v := by
    intro v
    have e := he v
    omega
  rcases h.2.2 a b ((block_mem r s a).mpr ha) ((block_mem r s b).mpr hb) hsum with h1 | h1
  · exact h1.1.trans h1.2.symm
  · exact h1.1.trans h1.2.symm

noncomputable def candidates {α : Type} (t : Nat) (B C : List α) :
    List ((Fin t → α) × (Fin t → α)) :=
  ((enumFn t C).map fun f => (f,f)) ++
  (List.finRange t).flatMap fun i => (enumFn t C).flatMap fun f =>
    (pairList B B).map fun ab => (update f i ab.1, update f i ab.2)

theorem candidates_length {α : Type} (t : Nat) (B C : List α) :
    (candidates t B C).length = C.length^t + t * (C.length^t * (B.length*B.length)) := by
  unfold candidates
  rw [List.length_append,List.length_map,enumFn_length]
  rw [length_flatMap_const _ _ (C.length^t * (B.length*B.length))]
  · simp
  · intro i _
    rw [length_flatMap_const _ _ (B.length*B.length)]
    · rw [enumFn_length]
    · intro f _
      rw [List.length_map,pairList_length]

theorem candidates_cover {α : Type} (t : Nat) (B C : List α)
    (R : α → α → α → α → Prop) (hr : ∀ a b, R a b a b) (hs : ∀ a b, R b a a b)
    (hC : ∃ c, c ∈ C)
    (hdiag : ∀ x, x ∈ B → (∀ a b, a ∈ B → b ∈ B → R a b x x →
      (a=x ∧ b=x) ∨ (a=x ∧ b=x)) → x ∈ C)
    (x y : Fin t → α) (h : UniqueTuplePair B R x y) : (x,y) ∈ candidates t B C := by
  classical
  have diag_at : ∀ i, x i = y i → x i ∈ C := by
    intro i hi
    apply hdiag _ ((enumFn_mem t B x).mp h.1 i)
    intro a b ha hb he
    rw [hi] at he ⊢
    have hp := unique_tuple_coordinate B R hr x y h i a b ha hb (by rw [hi]; exact he)
    simpa [hi] using hp
  unfold candidates
  rw [List.mem_append]
  by_cases he : x = y
  · left
    subst y
    apply List.mem_map.mpr
    exact ⟨x,(enumFn_mem t C x).mpr (fun i => diag_at i rfl),rfl⟩
  · right
    have hex : ∃ i, x i ≠ y i := by
      apply Classical.byContradiction
      intro hn
      apply he
      funext i
      apply Classical.byContradiction
      intro hne
      exact hn ⟨i,hne⟩
    obtain ⟨i,hi⟩ := hex
    obtain ⟨c,hc⟩ := hC
    let f := update x i c
    have hf : f ∈ enumFn t C := by
      apply (enumFn_mem t C f).mpr
      intro j
      by_cases hj : j = i
      · subst j
        simpa [f,update_at] using hc
      · have heq : x j = y j := by
          apply Classical.byContradiction
          intro hne
          exact hj (unique_tuple_one_difference B R hr hs x y h j i hne hi)
        simpa [f,update_other _ _ _ _ hj] using diag_at j heq
    apply List.mem_flatMap.mpr
    refine ⟨i,List.mem_finRange i,List.mem_flatMap.mpr ⟨f,hf,?_⟩⟩
    apply List.mem_map.mpr
    refine ⟨(x i,y i),(pairList_mem _ _ _ _).mpr ⟨(enumFn_mem t B x).mp h.1 i,(enumFn_mem t B y).mp h.2.1 i⟩,?_⟩
    apply Prod.ext
    · funext j
      by_cases hj : j = i
      · subst j
        simp [update_at]
      · simp [f,update_other _ _ _ _ hj]
    · funext j
      by_cases hj : j = i
      · subst j
        simp [update_at]
      · have heq : x j = y j := by
          apply Classical.byContradiction
          intro hne
          exact hj (unique_tuple_one_difference B R hr hs x y h j i hne hi)
        simpa [f,update_other _ _ _ _ hj] using heq

noncomputable def uniqueOrderedTuples {α : Type} (t : Nat) (B : List α)
    (R : α → α → α → α → Prop) : List ((Fin t → α) × (Fin t → α)) := by
  classical
  exact (pairList (enumFn t B) (enumFn t B)).filter (fun xy => decide (UniqueTuplePair B R xy.1 xy.2))

theorem uniqueOrderedTuples_mem {α : Type} (t : Nat) (B : List α)
    (R : α → α → α → α → Prop) (x y : Fin t → α) :
    (x,y) ∈ uniqueOrderedTuples t B R ↔ UniqueTuplePair B R x y := by
  classical
  unfold uniqueOrderedTuples
  rw [List.mem_filter,pairList_mem]
  simp only [decide_eq_true_eq]
  constructor
  · exact fun h => h.2
  · intro h
    exact ⟨⟨h.1,h.2.1⟩,h⟩

theorem uniqueOrderedTuples_bound {α : Type} (t : Nat) (B C : List α)
    (R : α → α → α → α → Prop) (hr : ∀ a b, R a b a b) (hs : ∀ a b, R b a a b)
    (hB : B.Nodup) (hC : ∃ c, c ∈ C)
    (hdiag : ∀ x, x ∈ B → (∀ a b, a ∈ B → b ∈ B → R a b x x →
      (a=x ∧ b=x) ∨ (a=x ∧ b=x)) → x ∈ C) :
    (uniqueOrderedTuples t B R).length ≤ (1+t*B.length^2)*C.length^t := by
  classical
  have hn : (uniqueOrderedTuples t B R).Nodup := by
    unfold uniqueOrderedTuples
    exact List.Pairwise.filter _ (pairList_nodup _ _ (enumFn_nodup _ _ hB) (enumFn_nodup _ _ hB))
  have hsub : uniqueOrderedTuples t B R ⊆ candidates t B C := by
    intro xy hxy
    exact candidates_cover t B C R hr hs hC hdiag xy.1 xy.2 ((uniqueOrderedTuples_mem t B R _ _).mp hxy)
  have h := List.Nodup.length_le_of_subset hn hsub
  rw [candidates_length] at h
  have he : C.length^t + t*(C.length^t*(B.length*B.length)) = (1+t*B.length^2)*C.length^t := by
    simp only [Nat.pow_succ,Nat.pow_zero,Nat.one_mul,Nat.add_mul]
    ac_rfl
  rwa [he] at h

theorem affine_product_bound (r s t : Nat) :
    (uniqueOrderedTuples t (block r s) EqSum).length ≤
      (1+t*(block r s).length^2)*2^((r+s)*t) := by
  have hc : ∃ c, c ∈ characters r s := by
    refine ⟨mask (product r s) (zero r,zero s) [],?_⟩
    exact List.mem_map.mpr ⟨(zero r,zero s),enumPair_mem _ _ _,rfl⟩
  have h := uniqueOrderedTuples_bound t (block r s) (characters r s) EqSum
    eqSum_refl eqSum_swap (block_nodup r s) hc
    (fun x hx hu => unique_block_diagonal x ⟨hx,hx,hu⟩)
  rwa [characters_length, ← Nat.pow_mul] at h

theorem affine_product_size (r s t : Nat) :
    2^((r*s)*t) ≤ (enumFn t (block r s)).length := by
  rw [enumFn_length,Nat.pow_mul]
  exact Nat.pow_le_pow_left (block_size r s) _


-- Translate and reindex the finite product into a genuine ternary grid.
def coordinates (r s t : Nat) : List (Fin t × (Vec r × Vec s)) :=
  pairList (List.finRange t) (enumPair r s)

theorem coordinates_mem (r s t : Nat) (i : Fin t) (v : Vec r × Vec s) :
    (i,v) ∈ coordinates r s t :=
  (pairList_mem _ _ _ _).mpr ⟨List.mem_finRange i,enumPair_mem r s v⟩

def flatten (r s t : Nat) (f : Fin t → (Vec r × Vec s) → Int) :
    Fin (coordinates r s t).length → Int :=
  fun j => let v := (coordinates r s t).get j; f v.1 v.2 + 1

theorem flatten_inj (r s t : Nat) : Function.Injective (flatten r s t) := by
  intro a b h
  funext i v
  obtain ⟨j,hj⟩ := List.mem_iff_get.mp (coordinates_mem r s t i v)
  have he := congrFun h j
  simp only [flatten,hj] at he
  omega

theorem flatten_sum_iff (r s t : Nat) (a b x y : Fin t → (Vec r × Vec s) → Int) :
    EqSum (flatten r s t a) (flatten r s t b) (flatten r s t x) (flatten r s t y) ↔
      ∀ i, EqSum (a i) (b i) (x i) (y i) := by
  constructor
  · intro h i v
    obtain ⟨j,hj⟩ := List.mem_iff_get.mp (coordinates_mem r s t i v)
    have he := h j
    simp only [flatten,hj] at he
    omega
  · intro h j
    have he := h ((coordinates r s t).get j).1 ((coordinates r s t).get j).2
    simp only [flatten]
    omega

noncomputable def grid (r s t : Nat) : List (Fin (coordinates r s t).length → Int) :=
  (enumFn t (block r s)).map (flatten r s t)

theorem grid_nodup (r s t : Nat) : (grid r s t).Nodup :=
  nodup_map_inj _ (flatten_inj r s t) (enumFn_nodup t _ (block_nodup r s))

theorem grid_size (r s t : Nat) : 2^((r*s)*t) ≤ (grid r s t).length := by
  rw [grid,List.length_map]
  exact affine_product_size r s t

theorem grid_ternary (r s t : Nat) (f : Fin (coordinates r s t).length → Int)
    (hf : f ∈ grid r s t) (j : Fin (coordinates r s t).length) : 0 ≤ f j ∧ f j ≤ 2 := by
  obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hf
  have h := block_ternary r s (x ((coordinates r s t).get j).1)
    ((enumFn_mem t _ x).mp hx _) ((coordinates r s t).get j).2
  simp only [flatten]
  omega

noncomputable def uniqueOrdered {V : Type} (A : List (V → Int)) : List ((V → Int) × (V → Int)) := by
  classical
  exact (pairList A A).filter (fun xy => decide (UniquePair A xy.1 xy.2))

theorem uniqueOrdered_mem {V : Type} (A : List (V → Int)) (x y : V → Int) :
    (x,y) ∈ uniqueOrdered A ↔ UniquePair A x y := by
  classical
  unfold uniqueOrdered
  rw [List.mem_filter,pairList_mem]
  simp only [decide_eq_true_eq]
  constructor
  · exact fun h => h.2
  · exact fun h => ⟨⟨h.1,h.2.1⟩,h⟩

theorem uniqueOrdered_nodup {V : Type} (A : List (V → Int)) (h : A.Nodup) :
    (uniqueOrdered A).Nodup := by
  classical
  unfold uniqueOrdered
  exact List.Pairwise.filter _ (pairList_nodup A A h h)

theorem grid_unique_bound (r s t : Nat) : (uniqueOrdered (grid r s t)).length ≤
    (1+t*(block r s).length^2)*2^((r+s)*t) := by
  let P := (uniqueOrderedTuples t (block r s) EqSum).map
    (fun xy => (flatten r s t xy.1,flatten r s t xy.2))
  have hs : uniqueOrdered (grid r s t) ⊆ P := by
    rintro ⟨a,b⟩ h
    have hu := (uniqueOrdered_mem _ a b).mp h
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hu.1
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hu.2.1
    apply List.mem_map.mpr
    refine ⟨(x,y),(uniqueOrderedTuples_mem t (block r s) EqSum x y).mpr ⟨hx,hy,?_⟩,rfl⟩
    intro u v hu' hv' he
    rcases hu.2.2 _ _ (List.mem_map.mpr ⟨u,hu',rfl⟩) (List.mem_map.mpr ⟨v,hv',rfl⟩)
      ((flatten_sum_iff r s t u v x y).mpr he) with h1 | h1
    · exact Or.inl ⟨flatten_inj r s t h1.1,flatten_inj r s t h1.2⟩
    · exact Or.inr ⟨flatten_inj r s t h1.1,flatten_inj r s t h1.2⟩
  have h := List.Nodup.length_le_of_subset (uniqueOrdered_nodup _ (grid_nodup r s t)) hs
  simp only [P,List.length_map] at h
  exact Nat.le_trans h (affine_product_bound r s t)

-- Count actual unordered-unique sums (not just ordered representations).
def sumVec {V : Type} (xy : (V → Int) × (V → Int)) : V → Int := fun v => xy.1 v+xy.2 v

noncomputable def uniqueSums {V : Type} (A : List (V → Int)) : List (V → Int) := by
  classical
  exact distinct ((uniqueOrdered A).map sumVec)

theorem uniqueSums_nodup {V : Type} (A : List (V → Int)) : (uniqueSums A).Nodup := by
  classical
  exact distinct_nodup _

theorem uniqueSums_mem {V : Type} (A : List (V → Int)) (z : V → Int) :
    z ∈ uniqueSums A ↔ ∃ x y, UniquePair A x y ∧ ∀ v, z v=x v+y v := by
  classical
  unfold uniqueSums
  rw [distinct_mem,List.mem_map]
  constructor
  · rintro ⟨⟨x,y⟩,h,rfl⟩
    exact ⟨x,y,(uniqueOrdered_mem A x y).mp h,fun _ => rfl⟩
  · rintro ⟨x,y,h,hz⟩
    exact ⟨(x,y),(uniqueOrdered_mem A x y).mpr h,by funext v; exact (hz v).symm⟩

theorem uniqueSums_le_ordered {V : Type} (A : List (V → Int)) :
    (uniqueSums A).length ≤ (uniqueOrdered A).length := by
  classical
  have h := List.Nodup.length_le_of_subset (uniqueSums_nodup A)
    (show uniqueSums A ⊆ (uniqueOrdered A).map sumVec from fun z hz => (distinct_mem _ _).mp hz)
  simpa only [List.length_map] using h

-- A polynomial prefactor can be absorbed into the exponential product bound.
theorem prefactor_le_pow (c u : Nat) (hc : c ≤ u+1) :
    1+2*(u+1)*c ≤ 2^(2*(u+1)) := by
  have hu : u+1 ≤ 2^u := Nat.succ_le_of_lt (Nat.lt_pow_self (n := u) (a := 2) (by decide))
  have hp : (u+1)*(u+1) ≤ 2^u * 2^u := Nat.mul_le_mul hu hu
  have hpos : 1 ≤ (u+1)*(u+1) := Nat.mul_pos (by omega) (by omega)
  have hm := Nat.mul_le_mul_left (2*(u+1)) hc
  calc
    1+2*(u+1)*c ≤ 1+2*(u+1)*(u+1) := Nat.add_le_add_left hm 1
    _ ≤ 4*((u+1)*(u+1)) := by rw [Nat.mul_assoc]; omega
    _ ≤ 4*(2^u*2^u) := Nat.mul_le_mul_left 4 hp
    _ = 2^(2*(u+1)) := by
      rw [Nat.mul_add,Nat.mul_one,Nat.pow_add,Nat.mul_comm 2 u,Nat.pow_mul]
      simp only [Nat.pow_succ,Nat.pow_zero,Nat.one_mul]
      change 4*(2^u*2^u)=2^u*2^u*4
      ac_rfl

theorem exponent_gap (q : Nat) : 1+q*(1+2*(2*q+2)) < (2*q+2)*(2*q+2) := by
  let r := 2*q+2
  change 1+q*(1+2*r) < r*r
  have hq : 1+q ≤ r := by omega
  calc
    1+q*(1+2*r) = (1+q)+r*(2*q) := by
      simp only [Nat.mul_add,Nat.mul_one,Nat.add_assoc]
      ac_rfl
    _ ≤ r+r*(2*q) := Nat.add_le_add_right hq _
    _ = r*(2*q+1) := by rw [Nat.mul_add,Nat.mul_one,Nat.add_comm]
    _ < r*r := Nat.mul_lt_mul_of_pos_left (by omega) (by omega)

/-- Exact, integer-arithmetic no-positive-power statement for every rational
    exponent p/q: arbitrarily large finite ternary subsets beat every fixed
    constant M in the inequality |A|^p <= M * U(A)^q. -/
theorem no_positive_rational_power (p q M N : Nat) (hp : 0 < p) (_hq : 0 < q) :
    ∃ (n : Nat) (A : List (Fin n → Int)), A.Nodup ∧ N ≤ A.length ∧
      (∀ a ∈ A, ∀ i, 0 ≤ a i ∧ a i ≤ 2) ∧
      M*(uniqueSums A).length^q < A.length^p := by
  let r := 2*q+2
  let m := (block r r).length
  let u := m*m+M+N+1
  let t := 2*(u+1)
  let A := grid r r t
  have ht : 0 < t := by omega
  have hr : 0 < r := by omega
  have hg : 1+q*(1+2*r) < r*r := exponent_gap q
  have hsize : 2^((r*r)*t) ≤ A.length := grid_size r r t
  have htN : N ≤ t := by omega
  have htM : M ≤ t := by omega
  have htc : m*m ≤ u+1 := by omega
  have ht' : t ≤ (r*r)*t := Nat.le_mul_of_pos_left t (Nat.mul_pos hr hr)
  have hU : (uniqueSums A).length ≤ 2^((1+2*r)*t) := by
    have h := Nat.le_trans (uniqueSums_le_ordered A) (grid_unique_bound r r t)
    change (uniqueSums A).length ≤ (1+t*m^2)*2^((r+r)*t) at h
    have hf : 1+t*m^2 ≤ 2^t := by
      simpa only [t,Nat.pow_succ,Nat.pow_zero,Nat.one_mul,Nat.mul_assoc] using prefactor_le_pow (m*m) u htc
    calc
      (uniqueSums A).length ≤ (1+t*m^2)*2^((r+r)*t) := h
      _ ≤ 2^t*2^((r+r)*t) := Nat.mul_le_mul_right _ hf
      _ = 2^((1+2*r)*t) := by
        rw [← Nat.pow_add]
        apply congrArg (fun z : Nat => 2^z)
        simp only [Nat.add_mul,Nat.one_mul,Nat.two_mul]
  have hM : M ≤ 2^t := Nat.le_trans htM (Nat.le_of_lt (Nat.lt_pow_self (n := t) (a := 2) (by decide)))
  have hN : N ≤ A.length := Nat.le_trans htN (Nat.le_trans (Nat.le_of_lt (Nat.lt_pow_self (n := t) (a := 2) (by decide)))
    (Nat.le_trans (Nat.pow_le_pow_right (by decide : 0 < 2) ht') hsize))
  refine ⟨(coordinates r r t).length,A,grid_nodup r r t,hN,grid_ternary r r t,?_⟩
  calc
    M*(uniqueSums A).length^q ≤ 2^t*(2^((1+2*r)*t))^q := Nat.mul_le_mul hM (Nat.pow_le_pow_left hU q)
    _ = 2^((1+q*(1+2*r))*t) := by
      rw [← Nat.pow_mul,← Nat.pow_add]
      apply congrArg (fun z : Nat => 2^z)
      calc
        t+((1+2*r)*t)*q = t+(q*(1+2*r))*t := by ac_rfl
        _ = (1+q*(1+2*r))*t := by rw [Nat.add_mul,Nat.one_mul]
    _ < 2^((r*r)*t) := Nat.pow_lt_pow_right (by decide) (Nat.mul_lt_mul_of_pos_right hg ht)
    _ ≤ A.length := hsize
    _ ≤ A.length^p := Nat.le_pow hp

end AffineMasks77

#print axioms AffineMasks77.uniqueSums_mem
#print axioms AffineMasks77.block_size
#print axioms AffineMasks77.characters_iff
#print axioms AffineMasks77.grid_unique_bound
#print axioms AffineMasks77.no_positive_rational_power
