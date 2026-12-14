import Std

namespace CountablePacking75

-- All intermediate iterates must lie in the domain of the induced embedding;
-- the terminal iterate need not.  This handles a replacement region G.
def iter {X : Type} (f : X → X) : Nat → X → X
  | 0, x => x
  | n+1, x => f (iter f n x)

theorem iter_add {X : Type} (f : X → X) (m n : Nat) (x : X) :
    iter f (m+n) x = iter f n (iter f m x) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change f (iter f (m+n) x) = f (iter f n (iter f m x))
    rw [ih]

-- Preservation of any binary relation on the domain (equality, adjacency,
-- or the disjoint-anticomplete relation) survives a finite route.
theorem route_preservation {X : Type} (f : X → X) (D : X → Prop)
    (R : X → X → Prop)
    (pres : ∀ x y, D x → D y → R x y → R (f x) (f y))
    (n : Nat) (x y : X)
    (hx : ∀ t, t < n → D (iter f t x))
    (hy : ∀ t, t < n → D (iter f t y))
    (h : R x y) : R (iter f n x) (iter f n y) := by
  induction n with
  | zero => exact h
  | succ n ih =>
    exact pres _ _ (hx n (by omega)) (hy n (by omega))
      (ih (fun t ht => hx t (by omega)) (fun t ht => hy t (by omega)))

-- For routes of different lengths, compare their starts after removing
-- the longer route's excess prefix, then use the common suffix length.
-- This is pairwise, so no finite topological ordering of all routes is needed.
theorem route_suffix {X : Type} (f : X → X) (D : X → Prop)
    (R : X → X → Prop)
    (pres : ∀ x y, D x → D y → R x y → R (f x) (f y))
    (m n : Nat) (x y : X)
    (hx : ∀ t, t < m → D (iter f t x))
    (hy : ∀ t, t < n → D (iter f t y))
    (left : n ≤ m → R (iter f (m-n) x) y)
    (right : m ≤ n → R x (iter f (n-m) y)) :
    R (iter f m x) (iter f n y) := by
  by_cases h : n ≤ m
  · have eq : m-n+n = m := by omega
    have H := route_preservation f D R pres n (iter f (m-n) x) y
      (fun t ht => by rw [← iter_add]; exact hx _ (by omega)) hy (left h)
    rw [← iter_add, eq] at H
    exact H
  · have h' : m ≤ n := by omega
    have eq : n-m+m = n := by omega
    have H := route_preservation f D R pres m x (iter f (n-m) y) hx
      (fun t ht => by rw [← iter_add]; exact hy _ (by omega)) (right h')
    rw [← iter_add, eq] at H
    exact H

-- A countable greedy assignment into an infinite reservoir.  'Unbounded'
-- in a fixed injective enumeration is enough; arbitrary overlap of the
-- candidate sets does not matter.  We choose increasing target indices.
noncomputable def pick (P : Nat → Nat → Prop)
    (h : ∀ n b, ∃ t, b ≤ t ∧ P n t) : Nat → Nat
  | 0 => Classical.choose (h 0 0)
  | n+1 => Classical.choose (h (n+1) (pick P h n + 1))

theorem pick_mem (P : Nat → Nat → Prop)
    (h : ∀ n b, ∃ t, b ≤ t ∧ P n t) (n : Nat) : P n (pick P h n) := by
  cases n with
  | zero => exact (Classical.choose_spec (h 0 0)).2
  | succ n => exact (Classical.choose_spec (h (n+1) (pick P h n + 1))).2

theorem pick_step (P : Nat → Nat → Prop)
    (h : ∀ n b, ∃ t, b ≤ t ∧ P n t) (n : Nat) :
    pick P h n < pick P h (n+1) := by
  have H := (Classical.choose_spec (h (n+1) (pick P h n + 1))).1
  change pick P h n + 1 ≤ pick P h (n+1) at H
  omega

theorem pick_strict (P : Nat → Nat → Prop)
    (h : ∀ n b, ∃ t, b ≤ t ∧ P n t) (m n : Nat) (hmn : m < n) :
    pick P h m < pick P h n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases hm : m = n
    · subst m; exact pick_step P h n
    · exact Nat.lt_trans (ih (by omega)) (pick_step P h n)

theorem countable_greedy (P : Nat → Nat → Prop)
    (h : ∀ n b, ∃ t, b ≤ t ∧ P n t) :
    ∃ a : Nat → Nat, Function.Injective a ∧ ∀ n, P n (a n) := by
  refine ⟨pick P h, ?_, pick_mem P h⟩
  intro m n he
  by_cases hn : m = n
  · exact hn
  · by_cases hmn : m < n
    · have H := pick_strict P h m n hmn
      omega
    · have H := pick_strict P h n m (by omega)
      omega

-- The one-way ray has no induced ray embedding except a tail translation.
-- Only injectivity and preservation of consecutive adjacency are needed.
theorem ray_forward {f : Nat → Nat} (inj : Function.Injective f)
    (adj : ∀ n, f (n+1) = f n + 1 ∨ f n = f (n+1) + 1) :
    ∀ n, f (n+1) = f n + 1 := by
  intro n
  rcases adj n with h | h
  · exact h
  · have down : ∀ k, f (n+k) = f (n+k+1) + 1 := by
      intro k
      induction k with
      | zero => simpa using h
      | succ k ih =>
        rcases adj (n+k+1) with hp | hm
        · have e : f (n+k) = f (n+k+1+1) := by omega
          have bad := inj e
          omega
        · exact hm
    have dec : ∀ k, f (n+k) + k = f n := by
      intro k
      induction k with
      | zero => simp
      | succ k ih =>
        have hd := down k
        rw [show n+(k+1) = n+k+1 by omega]
        omega
    have bad := dec (f n+1)
    omega

theorem ray_tail {f : Nat → Nat} (inj : Function.Injective f)
    (adj : ∀ n, f (n+1) = f n + 1 ∨ f n = f (n+1) + 1) :
    ∀ n, f n = f 0 + n := by
  intro n
  induction n with
  | zero => simp
  | succ n ih => rw [ray_forward inj adj n, ih]; omega

theorem ray_tail_covers {f : Nat → Nat} (inj : Function.Injective f)
    (adj : ∀ n, f (n+1) = f n + 1 ∨ f n = f (n+1) + 1)
    {v : Nat} (hv : f 0 ≤ v) : ∃ n, f n = v := by
  refine ⟨v-f 0, ?_⟩
  rw [ray_tail inj adj]
  omega

-- Eventual meeting is an equivalence relation for deterministic trajectories.
def Meet {X : Type} (f : X → X) (x y : X) : Prop :=
  ∃ m n, iter f m x = iter f n y

theorem meet_trans {X : Type} (f : X → X) {x y z : X}
    (hxy : Meet f x y) (hyz : Meet f y z) : Meet f x z := by
  obtain ⟨a,b,hab⟩ := hxy
  obtain ⟨c,d,hcd⟩ := hyz
  by_cases h : b ≤ c
  · refine ⟨a+(c-b),d,?_⟩
    rw [iter_add, hab, ← iter_add, show b+(c-b) = c by omega]
    exact hcd
  · refine ⟨a,d+(b-c),?_⟩
    rw [iter_add, ← hcd, ← iter_add, show c+(b-c) = b by omega]
    exact hab

theorem meet_equivalence {X : Type} (f : X → X) : Equivalence (Meet f) where
  refl := fun _x => ⟨0,0,rfl⟩
  symm := fun ⟨m,n,h⟩ => ⟨n,m,h.symm⟩
  trans := meet_trans f

-- Arbitrary (not necessarily finite or countable) mutually separated
-- induced embeddings assemble into an induced embedding of a disjoint sum.
abbrev Graph (V : Type) := V → V → Prop

structure Emb {V W : Type} (G : Graph V) (J : Graph W) where
  fn : V → W
  inj : Function.Injective fn
  adj : ∀ x y, J (fn x) (fn y) ↔ G x y

def disjointSum {I : Type} {V : I → Type} (G : ∀ i, Graph (V i)) :
    Graph (Sigma V) := fun x y =>
  ∃ h : x.1 = y.1, G x.1 x.2 (cast (congrArg V h.symm) y.2)

def pack_family {I : Type} {V : I → Type} {W : Type}
    {G : ∀ i, Graph (V i)} {J : Graph W}
    (e : ∀ i, Emb (G i) J)
    (sep : ∀ i j, i ≠ j → ∀ (x : V i) (y : V j),
      (e i).fn x ≠ (e j).fn y ∧ ¬ J ((e i).fn x) ((e j).fn y)) :
    Emb (disjointSum G) J where
  fn := fun x => (e x.1).fn x.2
  inj := by
    rintro ⟨i,x⟩ ⟨j,y⟩ h
    by_cases hij : i = j
    · subst j
      exact congrArg (Sigma.mk i) ((e i).inj h)
    · exact False.elim ((sep i j hij x y).1 h)
  adj := by
    rintro ⟨i,x⟩ ⟨j,y⟩
    by_cases hij : i = j
    · subst j
      simpa [disjointSum] using (e i).adj x y
    · have hnot := (sep i j hij x y).2
      simp [disjointSum, hij, hnot]

#print axioms iter_add
#print axioms route_preservation
#print axioms route_suffix
#print axioms countable_greedy
#print axioms ray_forward
#print axioms ray_tail
#print axioms ray_tail_covers
#print axioms meet_trans
#print axioms meet_equivalence
#print axioms pack_family

end CountablePacking75
