
import Std

namespace SelectorDirector

/-- Finite ternary-tree basis labels. -/
inductive Label where
  | root
  | op (src dst tag : Label)
deriving DecidableEq, Repr

def height : Label → Nat
  | .root => 0
  | .op s t u => 1 + max (height s) (max (height t) (height u))

def pad : Nat → Label
  | 0 => .root
  | n+1 => .op .root .root (pad n)

@[simp] theorem height_pad (n : Nat) : height (pad n) = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [pad, height, ih]; omega

/-- One basis product; none denotes zero. The higher label is a selector. -/
def act (lo hi : Label) : Option Label :=
  match hi with
  | .root => none
  | .op s t _ => if lo = s then some t else none

def basisProd (a b : Label) : Option Label :=
  if height a < height b then act a b
  else if height b < height a then act b a
  else none

theorem basisProd_comm (a b : Label) : basisProd a b = basisProd b a := by
  unfold basisProd
  by_cases h : height a < height b
  · have hn : ¬ height b < height a := by omega
    simp [h, hn]
  · by_cases h' : height b < height a
    · simp [h, h']
    · simp [h, h']

theorem act_lt {a b c : Label} (h : act a b = some c) : height c < height b := by
  cases b with
  | root => simp [act] at h
  | op s t u =>
    by_cases h' : a = s
    · simp [act, h'] at h
      subst c
      simp only [height]
      omega
    · simp [act, h'] at h

theorem product_lowers {a b c : Label} (h : basisProd a b = some c) :
    height c < max (height a) (height b) := by
  unfold basisProd at h
  by_cases h' : height a < height b
  · simp [h'] at h
    have hh := act_lt h
    omega
  · by_cases h'' : height b < height a
    · simp [h',h''] at h
      have hh := act_lt h
      omega
    · simp [h',h''] at h

def rawProd (xs ys : List Label) : List Label :=
  xs.flatMap fun a => ys.filterMap (basisProd a)

/-- Raw formal sums; coefficient cancellation can only remove labels. -/
def Below (n : Nat) (xs : List Label) : Prop :=
  ∀ a ∈ xs, height a < n

theorem rawProd_lowers {n : Nat} {xs ys : List Label}
    (hx : Below (n+1) xs) (hy : Below (n+1) ys) :
    Below n (rawProd xs ys) := by
  intro c hc
  simp only [rawProd, List.mem_flatMap, List.mem_filterMap] at hc
  obtain ⟨a, ha, b, hb, hp⟩ := hc
  have ha' := hx a ha
  have hb' := hy b hb
  have hp' := product_lowers hp
  omega

/-- Selector whose height is strictly greater than all labels of height < n. -/
def fresh (n : Nat) (a b : Label) : Label := .op a b (pad n)

theorem fresh_high (n : Nat) (a b : Label) : n < height (fresh n a b) := by
  simp only [fresh, height, height_pad]
  omega

theorem fresh_product {n : Nat} {x a b : Label} (hx : height x < n) :
    basisProd x (fresh n a b) = if x = a then some b else none := by
  have h : height x < height (fresh n a b) := by
    have hh := fresh_high n a b
    omega
  unfold basisProd
  rw [if_pos h]
  simp [act, fresh]

theorem fresh_product_absent {n : Nat} {xs : List Label} {a b : Label}
    (hx : Below n xs) (ha : a ∉ xs) : rawProd xs [fresh n a b] = [] := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hxa : x ≠ a := by
      intro he
      apply ha
      simp [he]
    have hxt : height x < n := hx x (by simp)
    have hxs : Below n xs := by intro z hz; exact hx z (by simp [hz])
    have has : a ∉ xs := by intro h; exact ha (by simp [h])
    have hprod := fresh_product (a:=a) (b:=b) hxt
    change List.filterMap (basisProd x) [fresh n a b] ++ rawProd xs [fresh n a b] = []
    rw [ih hxs has]
    simp [hprod, hxa]

theorem fresh_product_single {n : Nat} {xs : List Label} {a b : Label}
    (hx : Below n xs) (hn : xs.Nodup) (ha : a ∈ xs) :
    rawProd xs [fresh n a b] = [b] := by
  induction xs with
  | nil => simp at ha
  | cons x xs ih =>
    have hxt : height x < n := hx x (by simp)
    have hxs : Below n xs := by intro z hz; exact hx z (by simp [hz])
    have hh := List.nodup_cons.mp hn
    by_cases hxa : x = a
    · subst x
      have hprod := fresh_product (a:=a) (b:=b) hxt
      have hrest := fresh_product_absent (b:=b) hxs hh.1
      change List.filterMap (basisProd a) [fresh n a b] ++ rawProd xs [fresh n a b] = [b]
      rw [hrest]
      simp [hprod]
    · have hprod := fresh_product (a:=a) (b:=b) hxt
      have has : a ∈ xs := by
        simpa [Ne.symm hxa] using ha
      have hrest := ih hxs hh.2 has
      change List.filterMap (basisProd x) [fresh n a b] ++ rawProd xs [fresh n a b] = [b]
      rw [hrest]
      simp [hprod,hxa]

/-- Every label of bounded height occurs in a finite list. -/
def stage : Nat → List Label
  | 0 => []
  | n+1 =>
      .root :: (stage n).flatMap (fun a =>
        (stage n).flatMap (fun b =>
          (stage n).map (fun c => Label.op a b c)))

theorem mem_stage_iff (n : Nat) (a : Label) : a ∈ stage n ↔ height a < n := by
  induction n generalizing a with
  | zero => simp [stage]
  | succ n ih =>
    cases a with
    | root => simp [stage, height]
    | op s t u =>
      simp only [stage, List.mem_cons, Label.op.injEq, reduceCtorEq, false_or,
        List.mem_flatMap, List.mem_map, height]
      constructor
      · rintro ⟨a, ha, b, hb, c, hc, h⟩
        rcases h with ⟨rfl,rfl,rfl⟩
        have h1 := (ih _).mp ha
        have h2 := (ih _).mp hb
        have h3 := (ih _).mp hc
        omega
      · intro h
        have hs : height s < n := by omega
        have ht : height t < n := by omega
        have hu : height u < n := by omega
        exact ⟨s, (ih s).mpr hs, t, (ih t).mpr ht, u, (ih u).mpr hu, rfl,rfl,rfl⟩

theorem infinitely_many_labels : Function.Injective pad := by
  intro a b h
  have h' := congrArg height h
  simpa using h'

/-- Derived levels of any product-closed finite-support family decrease. -/
def Derived (S : List Label → Prop) : Nat → List Label → Prop
  | 0 => S
  | n+1 => fun v => ∀ a ∈ v, ∃ xs ys, Derived S n xs ∧ Derived S n ys ∧
      a ∈ rawProd xs ys

theorem derived_bound {S : List Label → Prop} {N : Nat}
    (hS : ∀ v, S v → Below N v) (k : Nat) :
    ∀ v, Derived S k v → Below (N-k) v := by
  induction k with
  | zero => simpa [Derived] using hS
  | succ k ih =>
    intro v hv
    intro a ha
    rcases hv a ha with ⟨xs,ys,hx,hy,hm⟩
    have hx' := ih xs hx
    have hy' := ih ys hy
    simp only [rawProd, List.mem_flatMap, List.mem_filterMap] at hm
    obtain ⟨b,hb,c,hc,hp⟩ := hm
    have hb' := hx' b hb
    have hc' := hy' c hc
    have hp' := product_lowers hp
    omega

theorem derived_vanish {S : List Label → Prop} {N : Nat}
    (hS : ∀ v, S v → Below N v) (v : List Label) (hv : Derived S N v) :
    v = [] := by
  have h := derived_bound hS N v hv
  cases v with
  | nil => rfl
  | cons a xs =>
    have h' := h a (by simp)
    omega

#print axioms height_pad
#print axioms basisProd_comm
#print axioms product_lowers
#print axioms rawProd_lowers
#print axioms fresh_product_single
#print axioms mem_stage_iff
#print axioms infinitely_many_labels
#print axioms derived_vanish

end SelectorDirector
