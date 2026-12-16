import Std

namespace CenterFamily9

-- A finite binary tree represents a dyadic convex combination of endpoints.
-- Any finite dyadic convex combination can conversely be represented by a
-- complete binary tree of a suitable depth.
inductive Tree (T : Type) where
  | leaf : T → Bool → Tree T
  | node : Tree T → Tree T → Tree T

-- All leaves carry the same tag, or the same tag AND endpoint sign.
def Pure {T : Type} : Tree T → T → Prop
  | .leaf i _, j => i = j
  | .node a b, j => Pure a j ∧ Pure b j

def Mono {T : Type} : Tree T → T → Bool → Prop
  | .leaf i s, j, t => i = j ∧ s = t
  | .node a b, j, t => Mono a j t ∧ Mono b j t

def Mixed {T : Type} (t : Tree T) : Prop := ¬ ∃ i, Pure t i

def eval {T X : Type} (ep : T → Bool → X) (mid : X → X → X) : Tree T → X
  | .leaf i b => ep i b
  | .node a b => mid (eval ep mid a) (eval ep mid b)

theorem pure_unique {T : Type} {t : Tree T} {i j : T}
    (hi : Pure t i) (hj : Pure t j) : i=j := by
  induction t with
  | leaf k b => exact hi.symm.trans hj
  | node a b ih _ => exact ih hi.1 hj.1

theorem mono_pure {T : Type} {t : Tree T} {i : T} {b : Bool}
    (h : Mono t i b) : Pure t i := by
  induction t with
  | leaf k s => exact h.1
  | node a c ih ih' => exact ⟨ih h.1, ih' h.2⟩

theorem mono_eval {T X : Type} (ep : T → Bool → X) (mid : X → X → X)
    (idem : ∀ x, mid x x=x) {t : Tree T} {i : T} {b : Bool}
    (h : Mono t i b) : eval ep mid t=ep i b := by
  induction t with
  | leaf k s =>
    change k=i ∧ s=b at h
    rw [h.1,h.2]
    rfl
  | node a c ih ih' =>
    change mid (eval ep mid a) (eval ep mid c)=ep i b
    rw [ih h.1,ih' h.2,idem]

-- Invalid pure trees, mixed trees, and same-endpoint trees are precisely
-- the allowed hole representations. Valid pure mixed-sign trees are not.
def Allowed {T : Type} (V : T → Prop) (t : Tree T) : Prop :=
  Mixed t ∨ (∃ i, Pure t i ∧ ¬ V i) ∨ ∃ i b, Mono t i b

theorem allowed_pure_valid_mono {T : Type} {V : T → Prop} {t : Tree T} {i : T}
    (h : Allowed V t) (hp : Pure t i) (hv : V i) : ∃ b, Mono t i b := by
  rcases h with hm | ⟨j,hj,hv'⟩ | ⟨j,b,hj⟩
  · exact False.elim (hm ⟨i,hp⟩)
  · have he := pure_unique hj hp
    subst j
    exact False.elim (hv' hv)
  · have he := pure_unique (mono_pure hj) hp
    subst j
    exact ⟨b,hj⟩

-- The combinatorial content of every failure of midpoint closure.
theorem bad_node {T : Type} {V : T → Prop} {a b : Tree T}
    (ha : Allowed V a) (hb : Allowed V b) (hn : ¬ Allowed V (.node a b)) :
    ∃ i s, V i ∧ Mono a i s ∧ Mono b i (!s) := by
  classical
  have hnotmixed : ¬ Mixed (.node a b) := fun hm => hn (Or.inl hm)
  unfold Mixed at hnotmixed
  have hp : ∃ i, Pure (.node a b) i := Classical.byContradiction hnotmixed
  obtain ⟨i,hpi⟩ := hp
  have hv : V i := Classical.byContradiction (fun h => hn (Or.inr (Or.inl ⟨i,hpi,h⟩)))
  obtain ⟨s,hs⟩ := allowed_pure_valid_mono ha hpi.1 hv
  obtain ⟨t,ht⟩ := allowed_pure_valid_mono hb hpi.2 hv
  have hst : s≠t := by
    intro h
    subst t
    exact hn (Or.inr (Or.inr ⟨i,s,hs,ht⟩))
  have he : t=(!s) := by cases s <;> cases t <;> simp_all
  subst t
  exact ⟨i,s,hv,hs,ht⟩

-- Arbitrary parameter family, tag space and geometric point type. The
-- supplied analytic separation lemma is precisely the hypothesis sep.
-- This formulation retains actual evaluations (not formal coordinates),
-- and allows arbitrary coincidences between mixed representations.
def Hole {T X : Type} (V : T → Prop) (ep : T → Bool → X)
    (mid : X → X → X) (x : X) : Prop :=
  ∃ t, Allowed V t ∧ eval ep mid t=x

theorem leaf_hole {T X : Type} (V : T → Prop) (ep : T → Bool → X)
    (mid : X → X → X) (i : T) (s : Bool) : Hole V ep mid (ep i s) :=
  ⟨.leaf i s, Or.inr (Or.inr ⟨i,s,rfl,rfl⟩),rfl⟩

theorem anchor_not_hole {T X : Type} {V : T → Prop}
    (ep : T → Bool → X) (mid : X → X → X) (idem : ∀ x, mid x x=x)
    (p : T → X) (sep : ∀ i t, eval ep mid t=p i → Pure t i)
    (distinct : ∀ i s, V i → ep i s ≠ p i) {i : T} (hv : V i) :
    ¬ Hole V ep mid (p i) := by
  rintro ⟨t,ht,he⟩
  obtain ⟨s,hs⟩ := allowed_pure_valid_mono ht (sep i t he) hv
  exact distinct i s hv ((mono_eval ep mid idem hs).symm.trans he)

-- A literal geometric offset model. For the real-line application,
-- off(x,r,false)=x-r, off(x,r,true)=x+r, mid=(u+v)/2 and
-- halfDist=|u-v|/2. Pos is positive real distance. The same proof applies
-- to other geometries satisfying these laws.
def Witness {T X D : Type} (V : T → Prop) (p : T → X) (d : T → D)
    (off : X → D → Bool → X) (mid : X → X → X) (x : X) (r : D) : Prop :=
  let ep := fun i s => off (p i) (d i) s
  ¬ Hole V ep mid x ∧ Hole V ep mid (off x r false) ∧ Hole V ep mid (off x r true)

theorem exact_family_witness {P T X D : Type}
    (V : P → T → Prop) (p : T → X) (d : T → D) (Pos : D → Prop)
    (off : X → D → Bool → X) (mid : X → X → X) (halfDist : X → X → D)
    (idem : ∀ x, mid x x=x)
    (mid_opposite : ∀ x r s, mid (off x r s) (off x r (!s))=x)
    (dist_opposite : ∀ x r s, Pos r → halfDist (off x r s) (off x r (!s))=r)
    (valid_pos : ∀ q i, V q i → Pos (d i))
    (offset_ne : ∀ x r s, Pos r → off x r s ≠ x)
    (sep : ∀ i t, eval (fun j s => off (p j) (d j) s) mid t=p i → Pure t i)
    (q : P) (x : X) (r : D) (hr : Pos r) :
    Witness (V q) p d off mid x r ↔ ∃ i, V q i ∧ p i=x ∧ d i=r := by
  let ep := fun i s => off (p i) (d i) s
  constructor
  · rintro ⟨hx,⟨a,ha,hea⟩,⟨b,hb,heb⟩⟩
    have he : eval ep mid (.node a b) = x := by
      change mid (eval ep mid a) (eval ep mid b) = x
      rw [hea,heb]
      exact mid_opposite x r false
    have hn : ¬ Allowed (V q) (.node a b) := fun h => hx ⟨.node a b,h,he⟩
    obtain ⟨i,s,hi,hsa,hsb⟩ := bad_node ha hb hn
    have ha' := mono_eval ep mid idem hsa
    have hb' := mono_eval ep mid idem hsb
    have hxp : p i=x := by
      calc
        p i = mid (ep i s) (ep i (!s)) := (mid_opposite _ _ _).symm
        _ = eval ep mid (.node a b) := by change _ = mid (eval ep mid a) (eval ep mid b); rw [ha',hb']
        _ = x := he
    have hdr : d i=r := by
      calc
        d i = halfDist (ep i s) (ep i (!s)) := (dist_opposite _ _ _ (valid_pos q i hi)).symm
        _ = halfDist (off x r false) (off x r true) := by rw [←ha',←hb',hea,heb]
        _ = r := dist_opposite x r false hr
    exact ⟨i,hi,hxp,hdr⟩
  · rintro ⟨i,hi,rfl,rfl⟩
    exact ⟨anchor_not_hole ep mid idem p sep (fun j s hj => offset_ne _ _ _ (valid_pos q j hj)) hi,
      leaf_hole (V q) ep mid i false, leaf_hole (V q) ep mid i true⟩

-- The general sequence proof of closed projection over a compact factor.
-- No choice of a particular topology is hidden: the hypotheses specify
-- subsequence stability and sequential compactness, as in metric spaces.
def SeqClosed {X T : Type} (convX : (Nat → X) → X → Prop)
    (convT : (Nat → T) → T → Prop) (C : X → T → Prop) : Prop :=
  ∀ (xs : Nat → X) (ts : Nat → T) x t,
    (∀ n, C (xs n) (ts n)) → convX xs x → convT ts t → C x t

theorem closed_projection {X T : Type}
    (convX : (Nat → X) → X → Prop) (convT : (Nat → T) → T → Prop)
    (stableX : ∀ xs x, convX xs x → ∀ f : Nat → Nat,
      (∀ a b, a < b → f a < f b) → convX (fun n => xs (f n)) x)
    (compactT : ∀ ts : Nat → T, ∃ (t : T) (f : Nat → Nat),
      (∀ a b : Nat, a < b → f a < f b) ∧ convT (fun n => ts (f n)) t)
    (C : X → T → Prop) (hC : SeqClosed convX convT C)
    (xs : Nat → X) (x : X) (hx : convX xs x)
    (h : ∀ n, ∃ t, C (xs n) t) : ∃ t, C x t := by
  classical
  let ts : Nat → T := fun n => Classical.choose (h n)
  have ht : ∀ n, C (xs n) (ts n) := fun n => Classical.choose_spec (h n)
  obtain ⟨t,f,hf,hconv⟩ := compactT ts
  exact ⟨t,hC (fun n => xs (f n)) (fun n => ts (f n)) x t (fun n => ht (f n))
    (stableX xs x hx f hf) hconv⟩

#print axioms pure_unique
#print axioms mono_eval
#print axioms bad_node
#print axioms anchor_not_hole
#print axioms exact_family_witness
#print axioms closed_projection

end CenterFamily9
