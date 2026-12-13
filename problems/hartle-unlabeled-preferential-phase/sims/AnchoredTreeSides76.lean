import Std
namespace AnchoredTreeSides76
variable {V : Type}

inductive Walk (E : V → V → Prop) : V → V → Prop where
| nil (x : V) : Walk E x x
| cons {x y z : V} : E x y → Walk E y z → Walk E x z

theorem mapWalk {E F : V → V → Prop} (f : V → V)
    (hf : ∀ a b, E a b → F (f a) (f b)) {x y : V} (h : Walk E x y) : Walk F (f x) (f y) := by
  induction h with
  | nil x => exact Walk.nil _
  | cons hxy _ ih => exact Walk.cons (hf _ _ hxy) ih

def Cut (E : V → V → Prop) (u v : V) (x y : V) : Prop := E x y ∧ ¬((x=u ∧ y=v) ∨ (x=v ∧ y=u))

theorem cut_preserved {E : V → V → Prop} (f : V → V) (inj : ∀ x y, f x=f y → x=y)
    (hf : ∀ a b, E a b → E (f a) (f b)) (u v : V) (hu : f u=u) (hv : f v=v)
    {x y : V} (h : Cut E u v x y) : Cut E u v (f x) (f y) := by
  refine ⟨hf _ _ h.1,?_⟩
  intro hh
  apply h.2
  rcases hh with hh|hh
  · left
    exact ⟨inj x u (hh.1.trans hu.symm),inj y v (hh.2.trans hv.symm)⟩
  · right
    exact ⟨inj x v (hh.1.trans hv.symm),inj y u (hh.2.trans hu.symm)⟩

/-- The component rooted at an anchor after deleting an invariant edge is
    mapped into itself. Applied to the inverse map, this gives equality. -/
theorem side_invariant {E : V → V → Prop} (f : V → V) (inj : ∀ x y, f x=f y → x=y)
    (hf : ∀ a b, E a b → E (f a) (f b)) (u v r : V) (hu : f u=u) (hv : f v=v) (hr : f r=r)
    {x : V} (h : Walk (Cut E u v) r x) : Walk (Cut E u v) r (f x) := by
  have h' := mapWalk f (fun a b h => cut_preserved f inj hf u v hu hv h) h
  simpa [hr] using h'

inductive Path (E : V → V → Prop) : V → List V → V → Prop where
| nil (x : V) : Path E x [] x
| cons {x y z : V} {xs : List V} : E x y → Path E y xs z → Path E x (y::xs) z

def Simple : List V → Prop
| [] => True
| x::xs => x∉xs ∧ Simple xs

theorem mapSimple (f : V → V) (inj : ∀ x y, f x=f y → x=y) (xs : List V) (h : Simple xs) : Simple (xs.map f) := by
  induction xs with
  | nil => trivial
  | cons x xs ih =>
    refine ⟨?_,ih h.2⟩
    intro hm
    obtain ⟨z,hz,hfx⟩ := List.mem_map.mp hm
    have he := inj z x hfx
    subst z
    exact h.1 hz

theorem mapPath {E : V → V → Prop} (f : V → V) (hf : ∀ a b, E a b → E (f a) (f b))
    {x y : V} {xs : List V} (h : Path E x xs y) : Path E (f x) (xs.map f) (f y) := by
  induction h with
  | nil x => exact Path.nil _
  | cons hxy _ ih => exact Path.cons (hf _ _ hxy) ih

/-- In a tree, simple paths between specified endpoints are unique. This
    theorem states that exact path-uniqueness hypothesis explicitly, and
    proves every vertex on that path is fixed by an anchor-fixing map. -/
theorem path_pointwise_fixed {E : V → V → Prop} (f : V → V) (inj : ∀ x y, f x=f y → x=y)
    (hf : ∀ a b, E a b → E (f a) (f b)) (r s : V) (hr : f r=r) (hs : f s=s)
    (xs : List V) (hp : Path E r xs s) (hsm : Simple (r::xs))
    (uniq : ∀ ys, Path E r ys s → Simple (r::ys) → ys=xs) : ∀ x, x∈r::xs → f x=x := by
  have hp' : Path E r (xs.map f) s := by simpa [hr,hs] using mapPath f hf hp
  have hs' : Simple (r::xs.map f) := by simpa [hr] using mapSimple f inj (r::xs) hsm
  have he := uniq (xs.map f) hp' hs'
  intro x hx
  rcases List.mem_cons.mp hx with hx|hx
  · subst x; exact hr
  · have hmap : List.map f xs = List.map (fun x => x) xs := by simpa using he
    exact (List.map_inj_left.mp hmap) x hx

/-- The two anchored heights contribute additively to a diameter lower
    bound when their farthest vertices are on opposite sides of the path. -/
theorem diameter_lower (h1 h2 sep diam : Nat) (hd : h1+sep+h2≤diam) : h1+h2≤diam := by omega

theorem height_from_diameter (diam h : Nat) (hd : diam≤2*h) (a b : Nat) (hl : a+b≤diam) : a+b≤2*h := by omega

#print axioms mapWalk
#print axioms cut_preserved
#print axioms side_invariant
#print axioms mapSimple
#print axioms mapPath
#print axioms path_pointwise_fixed
#print axioms diameter_lower
#print axioms height_from_diameter
end AnchoredTreeSides76
