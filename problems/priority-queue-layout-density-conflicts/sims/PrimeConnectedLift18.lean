import Std

namespace PrimeConnectedLift18

universe u v
variable {V : Type u}

def IsModule (E : V → V → Prop) (M : V → Prop) : Prop :=
  ∀ x, ¬ M x → ∀ y z, M y → M z → (E x y ↔ E x z)

def Prime (E : V → V → Prop) : Prop :=
  ∀ M, IsModule E M → ∀ x y, M x → M y → x ≠ y → ∀ z, M z

def Connected (E : V → V → Prop) : Prop :=
  ∀ S : V → Prop, (∃ x, S x) →
    (∀ x y, S x → E y x → S y) → ∀ x, S x

-- In a connected bipartite graph, the only proper nonsingleton modules
-- consist of twins in one side. This abstraction allows arbitrary vertex types.
theorem bipartite_prime_diff (E : V → V → Prop) (C : V → Prop)
    (con : Connected E)
    (bip : ∀ x y, E x y → (C x ↔ ¬ C y))
    (distinguish : ∀ x y, x ≠ y → (C x ↔ C y) →
       ∃ z, (C z ↔ ¬ C x) ∧ ¬ (E z x ↔ E z y)) : Prime E := by
  classical
  intro M hm a b ma mb ab
  by_cases both : (∃ x, M x ∧ C x) ∧ (∃ y, M y ∧ ¬ C y)
  · obtain ⟨⟨c,mc,cc⟩,⟨d,md,nd⟩⟩ := both
    apply con M ⟨a,ma⟩
    intro x y mx eyx
    apply Classical.byContradiction
    intro ny
    by_cases cy : C y
    · exact ((bip y c ((hm y ny x c mx mc).mp eyx)).mp cy) cc
    · exact cy ((bip y d ((hm y ny x d mx md).mp eyx)).mpr nd)
  · have same : C a ↔ C b := by
      constructor
      · intro ca
        apply Classical.byContradiction
        intro nb
        exact both ⟨⟨a,ma,ca⟩,⟨b,mb,nb⟩⟩
      · intro cb
        apply Classical.byContradiction
        intro na
        exact both ⟨⟨b,mb,cb⟩,⟨a,ma,na⟩⟩
    obtain ⟨z,cz,diff⟩ := distinguish a b ab same
    have nz : ¬ M z := by
      intro mz
      by_cases ca : C a
      · exact both ⟨⟨a,ma,ca⟩,⟨z,mz,fun c => cz.mp c ca⟩⟩
      · exact both ⟨⟨z,mz,cz.mpr ca⟩,⟨a,ma,ca⟩⟩
    exact False.elim (diff (hm z nz a b ma mb))

inductive Extra where
  | u | v | z
  deriving DecidableEq

def specialAdj (E : V → V → Prop) (C Z : V → Prop) : Sum V Extra → Sum V Extra → Prop
  | .inl a, .inl b => E a b
  | .inl a, .inr .u => C a
  | .inl a, .inr .v => C a
  | .inl a, .inr .z => Z a
  | .inr .u, .inl b => C b
  | .inr .v, .inl b => C b
  | .inr .z, .inl b => Z b
  | .inr .u, .inr .v => True
  | .inr .v, .inr .u => True
  | .inr .u, .inr .z => True
  | .inr .z, .inr .u => True
  | _, _ => False

-- Adjacent universal core markers u,v force core equality; z is a witness
-- that distinguishes u,v without introducing a proper module.
theorem special_prime (E : V → V → Prop) (C Z : V → Prop)
    (basePrime : Prime E) (zCore : ∀ x, Z x → C x)
    (zYes : ∃ x, Z x) (zNo : ∃ x, C x ∧ ¬ Z x)
    (hasPrivate : ∃ x, ¬ C x)
    (coreNeighbor : ∀ x, C x → ∃ y, ¬ C y ∧ E y x)
    (privateMiss : ∀ x, ¬ C x → ∃ y, C y ∧ ¬ E y x) :
    Prime (specialAdj E C Z) := by
  classical
  intro M hm a b ma mb ab
  let B : V → Prop := fun x => M (.inl x)
  have bm : IsModule E B := by
    intro x nx y z my mz
    exact hm (.inl x) nx (.inl y) (.inl z) my mz
  by_cases btwo : ∃ x y, B x ∧ B y ∧ x ≠ y
  · obtain ⟨x,y,bx,by',xy⟩ := btwo
    have allB := basePrime B bm x y bx by' xy
    obtain ⟨p,np⟩ := hasPrivate
    obtain ⟨c,zc⟩ := zYes
    have cc := zCore c zc
    have uv : ∀ t : Extra, M (.inr t) := by
      intro t
      apply Classical.byContradiction
      intro nt
      have eq := hm (.inr t) nt (.inl c) (.inl p) (allB c) (allB p)
      cases t with
      | u => exact np (eq.mp cc)
      | v => exact np (eq.mp cc)
      | z => exact np (zCore p (eq.mp zc))
    intro s
    cases s with
    | inl x => exact allB x
    | inr t => exact uv t
  · -- At most one old vertex can belong to the module.
    have outsideOld : ∀ x y, B x → x ≠ y → ¬ B y := by
      intro x y bx xy by'
      exact btwo ⟨x,y,bx,by',xy⟩
    have noMixed : ∀ x t, B x → M (.inr t) → False := by
      intro x t bx mt
      by_cases cx : C x
      · obtain ⟨p,np,ep⟩ := coreNeighbor x cx
        have xp : x ≠ p := by
          intro h; subst p; exact np cx
        have notp := outsideOld x p bx xp
        have eq := hm (.inl p) notp (.inl x) (.inr t) bx mt
        cases t with
        | u => exact np (eq.mp ep)
        | v => exact np (eq.mp ep)
        | z => exact np (zCore p (eq.mp ep))
      · have noUV : ∀ t : Extra, (t = .u ∨ t = .v) → ¬ M (.inr t) := by
          intro t ht mt
          obtain ⟨c,cc,ec⟩ := privateMiss x cx
          have xc : x ≠ c := by
            intro h; subst c; exact cx cc
          have notc := outsideOld x c bx xc
          have eq := hm (.inl c) notc (.inl x) (.inr t) bx mt
          rcases ht with h|h <;> subst t <;> exact ec (eq.mpr cc)
        cases t with
        | u => exact noUV .u (Or.inl rfl) mt
        | v => exact noUV .v (Or.inr rfl) mt
        | z =>
          have nu := noUV .u (Or.inl rfl)
          have eq := hm (.inr .u) nu (.inl x) (.inr .z) bx mt
          exact cx (eq.mpr (by trivial))
    cases a with
    | inl x =>
      cases b with
      | inl y =>
        exact False.elim (btwo ⟨x,y,ma,mb,fun h => ab (congrArg Sum.inl h)⟩)
      | inr t => exact False.elim (noMixed x t ma mb)
    | inr t =>
      cases b with
      | inl x => exact False.elim (noMixed x t mb ma)
      | inr s =>
        have oldOutside : ∀ x, ¬ M (.inl x) := fun x mx => noMixed x t mx ma
        obtain ⟨c,cc,nz⟩ := zNo
        have distinguishZ : ∀ t : Extra, (t = .u ∨ t = .v) → M (.inr t) → ¬ M (.inr .z) := by
          intro t ht mt mz
          have eq := hm (.inl c) (oldOutside c) (.inr t) (.inr .z) mt mz
          rcases ht with h|h <;> subst t <;> exact nz (eq.mp cc)
        have noUV : M (.inr .u) → M (.inr .v) → False := by
          intro mu mv
          have nzz := distinguishZ .u (Or.inl rfl) mu
          have eq := hm (.inr .z) nzz (.inr .u) (.inr .v) mu mv
          exact eq.mp (by trivial)
        cases t <;> cases s
        · exact False.elim (ab rfl)
        · exact False.elim (noUV ma mb)
        · exact False.elim (distinguishZ .u (Or.inl rfl) ma mb)
        · exact False.elim (noUV mb ma)
        · exact False.elim (ab rfl)
        · exact False.elim (distinguishZ .v (Or.inr rfl) ma mb)
        · exact False.elim (distinguishZ .u (Or.inl rfl) mb ma)
        · exact False.elim (distinguishZ .v (Or.inr rfl) mb ma)
        · exact False.elim (ab rfl)

variable {I : Type v}

def blockAdj (H : I → I → Prop) (E : V → V → Prop) (C : V → Prop)
    (a b : I × V) : Prop :=
  (a.1 = b.1 ∧ E a.2 b.2) ∨ (a.1 ≠ b.1 ∧ H a.1 b.1 ∧ C a.2 ∧ C b.2)

-- Cross-block edges are complete between core sets only; private vertices
-- distinguish local core vertices from all vertices in the other blocks.
theorem block_prime (H : I → I → Prop) (E : V → V → Prop) (C : V → Prop)
    (con : Connected H) (localPrime : Prime E)
    (c0 c1 p : V) (cc0 : C c0) (cc1 : C c1) (cdiff : c0 ≠ c1) (np : ¬ C p)
    (coreNeighbor : ∀ x, C x → ∃ y, ¬ C y ∧ E y x)
    (neighbor : ∀ x, ∃ y, y ≠ x ∧ E y x) : Prime (blockAdj H E C) := by
  classical
  intro M hm a b ma mb ab
  have restriction (i : I) : IsModule E (fun x => M (i,x)) := by
    intro x nx y z my mz
    have eq := hm (i,x) nx (i,y) (i,z) my mz
    simpa [blockAdj] using eq
  have fullIfTwo (i : I) (x y : V) (mx : M (i,x)) (my : M (i,y)) (xy : x ≠ y) :
      ∀ z, M (i,z) := localPrime (fun x => M (i,x)) (restriction i) x y mx my xy
  by_cases existsFull : ∃ i : I, ∀ x : V, M (i,x)
  · have allFull : ∀ i : I, ∀ x : V, M (i,x) := by
      apply con (fun i => ∀ x, M (i,x)) existsFull
      intro i j fi eji
      by_cases ij : j = i
      · subst j; exact fi
      have allCore : ∀ x, C x → M (j,x) := by
        intro x cx
        apply Classical.byContradiction
        intro nx
        have eq := hm (j,x) nx (i,c0) (i,p) (fi c0) (fi p)
        have edge0 : blockAdj H E C (j,x) (i,c0) := Or.inr ⟨ij,eji,cx,cc0⟩
        rcases eq.mp edge0 with h|h
        · exact ij h.1
        · exact np h.2.2.2
      exact fullIfTwo j c0 c1 (allCore c0 cc0) (allCore c1 cc1) cdiff
    intro x
    exact allFull x.1 x.2
  · have localSingleton (i : I) (x y : V) (mx : M (i,x)) (xy : x ≠ y) : ¬ M (i,y) := by
      intro my
      exact existsFull ⟨i,fullIfTwo i x y mx my xy⟩
    rcases a with ⟨i,x⟩
    rcases b with ⟨j,y⟩
    have ij : i ≠ j := by
      intro h; subst j
      exact localSingleton i x y ma (fun h => ab (by rw [h])) mb
    have cannotCore (i j : I) (x y : V) (ij : i ≠ j) (mx : M (i,x)) (my : M (j,y)) : ¬ C x := by
      intro cx
      obtain ⟨p,np,ep⟩ := coreNeighbor x cx
      have xp : x ≠ p := by
        intro h; subst p; exact np cx
      have out := localSingleton i x p mx xp
      have ep' : blockAdj H E C (i,p) (i,x) := Or.inl ⟨rfl,ep⟩
      rcases (hm (i,p) out (i,x) (j,y) mx my).mp ep' with h|h
      · exact ij h.1
      · exact np h.2.2.1
    have ny := cannotCore j i y x (Ne.symm ij) mb ma
    obtain ⟨p,px,ep⟩ := neighbor x
    have out := localSingleton i x p ma (Ne.symm px)
    have ep' : blockAdj H E C (i,p) (i,x) := Or.inl ⟨rfl,ep⟩
    rcases (hm (i,p) out (i,x) (j,y) ma mb).mp ep' with h|h
    · exact False.elim (ij h.1)
    · exact False.elim (ny h.2.2.2)

-- The three-color equality interface, independent of geometry.
theorem core_equality (u v x y : Fin 3) (uv : u ≠ v)
    (xu : x ≠ u) (xv : x ≠ v) (yu : y ≠ u) (yv : y ≠ v) : x = y := by
  omega

theorem z_forced (u v x z : Fin 3) (uv : u ≠ v)
    (xu : x ≠ u) (xv : x ≠ v) (zu : z ≠ u) (zx : z ≠ x) : z = v := by
  omega

-- Arithmetic core of the two interval families, including all row/column
-- distinguishing witnesses. Indices are 1-based throughout.
theorem prefix_distinct (k a b : Nat) (_ak : k ≤ a) (ab : a < b) (b2 : b < 2*k) :
    1 ≤ b ∧ b ≤ 2*k ∧ ¬ b ≤ a ∧ b ≤ b := by omega

theorem suffix_distinct (k a b : Nat) (a2 : 2 ≤ a) (ab : a < b) (bk : b ≤ k+1) :
    1 ≤ a ∧ a ≤ 2*k ∧ a ≤ a ∧ ¬ b ≤ a := by omega

theorem column_distinct (k a b : Nat) (_hk : 2 ≤ k) (a1 : 1 ≤ a) (ab : a < b) (b2 : b ≤ 2*k) :
    (∃ j, k ≤ j ∧ j < 2*k ∧ a ≤ j ∧ ¬ b ≤ j) ∨
    (∃ j, 2 ≤ j ∧ j ≤ k+1 ∧ ¬ j ≤ a ∧ j ≤ b) := by
  by_cases ha : k ≤ a
  · exact Or.inl ⟨a,ha,by omega,by omega,by omega⟩
  · exact Or.inr ⟨a+1,by omega,by omega,by omega,by omega⟩

#print axioms bipartite_prime_diff
#print axioms special_prime
#print axioms block_prime
#print axioms core_equality
#print axioms z_forced
#print axioms prefix_distinct
#print axioms suffix_distinct
#print axioms column_distinct

end PrimeConnectedLift18
