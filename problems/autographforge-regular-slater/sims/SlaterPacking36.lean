import Std

namespace SlaterPacking36

/-- A padded walk of length r: every step either stays or follows an edge. -/
def Within {V : Type} (A : V → V → Prop) : Nat → V → V → Prop
  | 0, x, y => x = y
  | r+1, x, y => ∃ z, (x=z ∨ A x z) ∧ Within A r z y

theorem self {V : Type} (A : V → V → Prop) (r : Nat) (x : V) : Within A r x x := by
  induction r with
  | zero => rfl
  | succ r ih => exact ⟨x,Or.inl rfl,ih⟩

theorem mono {V : Type} {A : V → V → Prop} {r t : Nat} {x y : V}
    (h : Within A r x y) (hrt : r ≤ t) : Within A t x y := by
  induction t with
  | zero =>
    have he : r=0 := by omega
    subst r
    exact h
  | succ t ih =>
    by_cases he : r=t+1
    · subst r; exact h
    · exact ⟨x,Or.inl rfl,ih (by omega)⟩

theorem concat {V : Type} {A : V → V → Prop} {r t : Nat} {x y z : V}
    (h : Within A r x y) (g : Within A t y z) : Within A (r+t) x z := by
  induction r generalizing x with
  | zero => change x=y at h; subst x; simpa using g
  | succ r ih =>
    obtain ⟨w,hw,hwy⟩ := h
    rw [show r+1+t=(r+t)+1 by omega]
    exact ⟨w,hw,ih hwy⟩

theorem one_iff {V : Type} {A : V → V → Prop} {x y : V} :
    Within A 1 x y ↔ x=y ∨ A x y := by
  constructor
  · rintro ⟨z,h,hzy⟩
    change z=y at hzy
    subst z
    exact h
  · intro h; exact ⟨y,h,rfl⟩

theorem one_rev {V : Type} {A : V → V → Prop}
    (sym : ∀ x y, A x y → A y x) {x y : V} (h : Within A 1 x y) :
    Within A 1 y x := by
  apply one_iff.mpr
  rcases one_iff.mp h with e | e
  · exact Or.inl e.symm
  · exact Or.inr (sym _ _ e)

def Burns {V : Type} (A : V → V → Prop) (k : Nat) : Prop :=
  ∃ f : Fin k → V, ∀ v, ∃ i : Fin k, Within A i.val (f i) v

/-- Assign the list's positions to distinct radii beginning with R. -/
theorem assign {V : Type} (A : V → V → Prop) (base : V)
    (P : List V) (R k : Nat) (hk : P.length+R ≤ k)
    (hc : ∀ v, ∃ p ∈ P, Within A R p v) : Burns A k := by
  let f : Fin k → V := fun i => P.getD (i.val-R) base
  refine ⟨f,?_⟩
  intro v
  obtain ⟨p,hp,hpv⟩ := hc v
  obtain ⟨j,hj,hjp⟩ := List.mem_iff_getElem.mp hp
  let i : Fin k := ⟨R+j,by omega⟩
  have he : f i=p := by
    change P.getD (R+j-R) base=p
    have h : R+j-R=j := by omega
    rw [h,← List.getElem_eq_getD (h:=hj) base]
    exact hjp
  exact ⟨i,he.symm ▸ mono hpv (by dsimp [i]; omega)⟩

def closed {V : Type} [DecidableEq V] (A : V → V → Prop)
    [DecidableRel A] (U : List V) (v : V) : List V :=
  U.filter (fun w => decide (v=w ∨ A v w))

theorem mem_closed {V : Type} [DecidableEq V] {A : V → V → Prop}
    [DecidableRel A] {U : List V} (full : ∀ v, v ∈ U) {v w : V} :
    w ∈ closed A U v ↔ Within A 1 v w := by
  rw [one_iff]
  simp [closed,full w]

/-- Build a list of exactly m disjoint closed neighborhoods from failure of
    any s+1-round burning. No maximal-packing theorem is assumed. -/
theorem extract {V : Type} [DecidableEq V] (A : V → V → Prop)
    [DecidableRel A] (sym : ∀ v w, A v w → A w v)
    (U : List V) (full : ∀ v, v ∈ U) (unique : U.Nodup) (base : V)
    (s : Nat) (fail : ¬ Burns A (s+1)) :
    ∀ m ≤ s, ∃ P : List V, P.length=m ∧ (P.flatMap (closed A U)).Nodup := by
  classical
  intro m
  induction m with
  | zero => intro _; exact ⟨[],rfl,List.nodup_nil⟩
  | succ m ih =>
    intro hm
    obtain ⟨P,hP,hnd⟩ := ih (by omega)
    have hmiss : ∃ v, ∀ p ∈ P, ¬Within A 2 p v := by
      apply Classical.byContradiction
      intro hn
      apply fail
      apply assign A base P 2 (s+1) (by omega)
      intro v
      apply Classical.byContradiction
      intro hno
      apply hn
      refine ⟨v,?_⟩
      intro p hp hr
      exact hno ⟨p,hp,hr⟩
    obtain ⟨v,hv⟩ := hmiss
    refine ⟨v::P,by simp [hP],?_⟩
    rw [List.flatMap_cons,List.nodup_append]
    refine ⟨List.Pairwise.filter _ unique,hnd,?_⟩
    intro a ha b hb eq
    subst b
    obtain ⟨p,hp,hpa⟩ := List.mem_flatMap.mp hb
    have hpw := (mem_closed full).mp hpa
    have hvw := (mem_closed full).mp ha
    exact hv p hp (concat hpw (one_rev sym hvw))

/-- Nonuniform generalization: only disjoint s-star families must have total
    closed volume at least n. The hypothesis is vacuous if no such family exists. -/
theorem volume_threshold {V : Type} [DecidableEq V] (A : V → V → Prop)
    [DecidableRel A] (sym : ∀ v w, A v w → A w v)
    (U : List V) (full : ∀ v, v ∈ U) (unique : U.Nodup) (base : V)
    (s : Nat)
    (mass : ∀ P : List V, P.length=s → (P.flatMap (closed A U)).Nodup →
      U.length ≤ (P.flatMap (closed A U)).length) : Burns A (s+1) := by
  classical
  apply Classical.byContradiction
  intro hf
  obtain ⟨P,hP,hnd⟩ := extract A sym U full unique base s hf s (by omega)
  have hl := mass P hP hnd
  have covers : ∀ v, v ∈ P.flatMap (closed A U) := by
    intro v
    apply Classical.byContradiction
    intro h
    have hsub : v::P.flatMap (closed A U) ⊆ U := fun _ _ => full _
    have hnodup := List.nodup_cons.mpr ⟨h,hnd⟩
    have hlen := hnodup.length_le_of_subset hsub
    simp only [List.length_cons] at hlen
    omega
  apply hf
  apply assign A base P 1 (s+1) (by omega)
  intro v
  obtain ⟨p,hp,hpv⟩ := List.mem_flatMap.mp (covers v)
  exact ⟨p,hp,(mem_closed full).mp hpv⟩

theorem sum_lower {V : Type} (N : V → List V) (q : Nat)
    (h : ∀ v, q ≤ (N v).length) (P : List V) : q*P.length ≤ (P.flatMap N).length := by
  induction P with
  | nil => simp
  | cons p P ih =>
    simp only [List.length_cons,List.flatMap_cons,List.length_append,Nat.mul_succ]
    have hp := h p
    omega

/-- Minimum degree version, n≤s(δ+1). -/
theorem minimum_degree {V : Type} [DecidableEq V] (A : V → V → Prop)
    [DecidableRel A] (sym : ∀ v w, A v w → A w v)
    (U : List V) (full : ∀ v, v ∈ U) (unique : U.Nodup) (base : V)
    (q s : Nat) (deg : ∀ v, q ≤ (closed A U v).length)
    (n_le : U.length ≤ q*s) : Burns A (s+1) := by
  apply volume_threshold A sym U full unique base s
  intro P hp _
  have h := sum_lower (closed A U) q deg P
  rw [hp] at h
  exact Nat.le_trans n_le h

/-- Explicit source-equivalent Slater witness. On a regular graph the sum of
    s largest degrees plus s equals s times its closed degree. -/
def SlaterWitness {V : Type} [DecidableEq V] (A : V → V → Prop)
    [DecidableRel A] (U : List V) (s : Nat) : Prop :=
  ∃ P : List V, P.Nodup ∧ P.length=s ∧
    U.length ≤ (P.map (fun v => (closed A U v).length)).sum

theorem uniform_sum {V : Type} (f : V → Nat) (q : Nat)
    (h : ∀ v, f v=q) (P : List V) : (P.map f).sum=q*P.length := by
  induction P with
  | nil => simp
  | cons p P ih => simp [h p,ih,Nat.mul_succ,Nat.add_comm]

theorem touch250 {V : Type} [DecidableEq V] (A : V → V → Prop)
    [DecidableRel A] (sym : ∀ v w, A v w → A w v)
    (_irref : ∀ v, ¬ A v v)
    (U : List V) (full : ∀ v, v ∈ U) (unique : U.Nodup) (base : V)
    (q s : Nat) (regular : ∀ v, (closed A U v).length=q)
    (slater : SlaterWitness A U s) : Burns A (s+1) := by
  obtain ⟨P,_,hP,hs⟩ := slater
  rw [uniform_sum _ q regular P,hP] at hs
  exact minimum_degree A sym U full unique base q s (fun v => by rw [regular v]; exact Nat.le_refl q) hs

/-- The simple-graph degree is the open-neighborhood cardinality. -/
def degree {V : Type} (A : V → V → Prop) [DecidableRel A]
    (U : List V) (v : V) : Nat := (U.filter (fun w => decide (A v w))).length

theorem closed_degree {V : Type} [DecidableEq V] (A : V → V → Prop)
    [DecidableRel A] (U : List V) (full : ∀ v, v ∈ U) (unique : U.Nodup)
    (irref : ∀ v, ¬ A v v) (v : V) : (closed A U v).length = degree A U v+1 := by
  let N := U.filter (fun w => decide (A v w))
  have hd : (closed A U v).Nodup := List.Pairwise.filter _ unique
  have hn : N.Nodup := List.Pairwise.filter _ unique
  have hv : v ∉ N := by simp [N,irref v]
  have he : (closed A U v).Perm (v::N) := by
    apply (List.perm_ext_iff_of_nodup hd (List.nodup_cons.mpr ⟨hv,hn⟩)).mpr
    intro w
    simp only [closed,N,List.mem_filter,decide_eq_true_eq,List.mem_cons,full w,true_and]
    constructor
    · rintro (h|h)
      · exact Or.inl h.symm
      · exact Or.inr h
    · rintro (h|h)
      · exact Or.inl h.symm
      · exact Or.inr h
  exact he.length_eq

/-- Source degree-sum definition: the largest sum is attained on a set of j
    distinct vertices, equivalently there exists such a sufficient set. -/
def DegreeSumWitness {V : Type} (A : V → V → Prop) [DecidableRel A]
    (U : List V) (s : Nat) : Prop :=
  ∃ P : List V, P.Nodup ∧ P.length=s ∧ U.length ≤ s+(P.map (degree A U)).sum

def SlaterExact {V : Type} (A : V → V → Prop) [DecidableRel A]
    (U : List V) (s : Nat) : Prop :=
  DegreeSumWitness A U s ∧ ∀ j<s, ¬DegreeSumWitness A U j

/-- Literal original conclusion for finite simple undirected regular graphs.
    No connectedness assumed. Minimality is present, though not needed. -/
theorem original {V : Type} [DecidableEq V] (A : V → V → Prop)
    [DecidableRel A] (sym : ∀ v w, A v w → A w v)
    (irref : ∀ v, ¬ A v v) (U : List V) (full : ∀ v, v ∈ U)
    (unique : U.Nodup) (base : V) (_nontrivial : 2 ≤ U.length)
    (d s : Nat) (reg : ∀ v, degree A U v=d)
    (slater : SlaterExact A U s) : Burns A (s+1) := by
  obtain ⟨P,_,hP,hs⟩ := slater.1
  rw [uniform_sum _ d reg P,hP] at hs
  have h : U.length ≤ (d+1)*s := by
    rw [Nat.add_mul,Nat.one_mul,Nat.add_comm]
    exact hs
  apply minimum_degree A sym U full unique base (d+1) s _ h
  intro v
  rw [closed_degree A U full unique irref v,reg v]
  exact Nat.le_refl _

#print axioms closed_degree
#print axioms original
#print axioms mono
#print axioms concat
#print axioms assign
#print axioms extract
#print axioms volume_threshold
#print axioms minimum_degree
#print axioms touch250
end SlaterPacking36
