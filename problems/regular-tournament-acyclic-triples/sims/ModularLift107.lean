import Std

/-! Abstract finite-product lifting lemma. The occupancy component P, its
edge relation E, reversible local rank adjustments and directed same-rank
moves are explicit hypotheses. This checks the coordinate-path simulation
used by the modular SCC theorem. Tournament interpretation is in the proof. -/
namespace ModularLift107

inductive Reach {X : Type} (edge : X → X → Prop) : X → X → Prop where
  | refl (x : X) : Reach edge x x
  | tail {x y z : X} : Reach edge x y → edge y z → Reach edge x z

theorem Reach.trans {X : Type} {E : X → X → Prop} {x y z : X}
    (a : Reach E x y) (b : Reach E y z) : Reach E x z := by
  induction b with
  | refl => exact a
  | tail _ h ih => exact Reach.tail ih h

variable {n : Nat} {A : Type}
abbrev Pat (n : Nat) := Fin n → Nat
abbrev Cfg (n : Nat) (A : Type) := Fin n → A

structure Model (n : Nat) (A : Type) where
  rank : Fin n → A → Nat
  P : Pat n → Prop
  E : Pat n → Pat n → Prop
  adj : Fin n → A → A → Prop
  slide : Fin n → A → A → Prop

namespace Model
variable (M : Model n A)

def ranks (x : Cfg n A) : Pat n := fun i => M.rank i (x i)
def Allowed (i : Fin n) (s : A) : Prop := ∃ p, M.P p ∧ p i = M.rank i s
def PE (p q : Pat n) : Prop := M.P p ∧ M.P q ∧ M.E p q
def GE (x y : Cfg n A) : Prop :=
  M.P (M.ranks x) ∧ M.P (M.ranks y) ∧
  ((M.E (M.ranks x) (M.ranks y) ∧ ∀ i, x i = y i ∨ M.adj i (x i) (y i)) ∨
    ∃ i, M.rank i (x i) = M.rank i (y i) ∧ M.slide i (x i) (y i) ∧
      ∀ j, j ≠ i → x j = y j)
def LE (i : Fin n) (s t : A) : Prop :=
  M.Allowed i s ∧ M.Allowed i t ∧
    (M.adj i s t ∨ (M.rank i s = M.rank i t ∧ M.slide i s t))
def Chain (i : Fin n) (f : Nat → A) : Prop :=
  (∀ p, M.P p → M.rank i (f (p i)) = p i) ∧
  ∀ p q, M.PE p q → f (p i) = f (q i) ∨ M.adj i (f (p i)) (f (q i))

def configAt (c : Fin n → Nat → A) (p : Pat n) : Cfg n A := fun i => c i (p i)

theorem ranks_at {c : Fin n → Nat → A} (hc : ∀ i, M.Chain i (c i))
    {p : Pat n} (hp : M.P p) : M.ranks (configAt c p) = p := by
  funext i
  exact (hc i).1 p hp

theorem transport {c : Fin n → Nat → A} (hc : ∀ i, M.Chain i (c i))
    {p q : Pat n} (h : Reach M.PE p q) : Reach M.GE (configAt c p) (configAt c q) := by
  induction h with
  | refl => exact Reach.refl _
  | @tail y z _ hE ih =>
    apply Reach.tail ih
    have hy := M.ranks_at hc hE.1
    have hz := M.ranks_at hc hE.2.1
    refine ⟨hy.symm ▸ hE.1, hz.symm ▸ hE.2.1, Or.inl ?_⟩
    constructor
    · rw [hy, hz]; exact hE.2.2
    · intro i; exact (hc i).2 y z hE

-- Use fixed reference chains for all nonactive coordinates. The active
-- coordinate can be arbitrary, so we can traverse its directed band graph.
def splice (i : Fin n) (s : A) (c : Fin n → Nat → A) (p : Pat n) : Cfg n A :=
  fun j => if j = i then s else c j (p j)

theorem ranks_splice {i : Fin n} {s : A} {c : Fin n → Nat → A} {p : Pat n}
    (hc : ∀ j, M.Chain j (c j)) (hp : M.P p) (hs : p i = M.rank i s) :
    M.ranks (splice i s c p) = p := by
  funext j
  by_cases h : j = i
  · subst j; simpa [ranks, splice] using hs.symm
  · simpa [ranks, splice, h] using (hc j).1 p hp

def override (c : Fin n → Nat → A) (i : Fin n) (f : Nat → A) : Fin n → Nat → A :=
  fun j => if j = i then f else c j

theorem chain_override {c : Fin n → Nat → A} {i : Fin n} {f : Nat → A}
    (hc : ∀ j, M.Chain j (c j)) (hf : M.Chain i f) :
    ∀ j, M.Chain j (override c i f j) := by
  intro j
  by_cases h : j = i
  · subst j; simpa [override] using hf
  · simpa [override, h] using hc j

theorem at_override {c : Fin n → Nat → A} {i : Fin n} {f : Nat → A} {s : A} {p : Pat n}
    (hs : f (p i) = s) : configAt (override c i f) p = splice i s c p := by
  funext j
  by_cases h : j = i
  · subst j; simpa [configAt, override, splice] using hs
  · simp [configAt, override, splice, h]

variable (strong : ∀ p q, M.P p → M.P q → Reach M.PE p q)
variable (single : ∀ i s, M.Allowed i s → ∃ f, M.Chain i f ∧ f (M.rank i s) = s)
variable (pair : ∀ i s t, M.Allowed i s → M.Allowed i t → M.adj i s t →
  ∃ f, M.Chain i f ∧ f (M.rank i s) = s ∧ f (M.rank i t) = t)

include strong single in
theorem splice_rebase {c : Fin n → Nat → A} (hc : ∀ j, M.Chain j (c j))
    {i : Fin n} {s : A} {p q : Pat n}
    (hp : M.P p) (hq : M.P q) (hs : p i = M.rank i s) (ht : q i = M.rank i s) :
    Reach M.GE (splice i s c p) (splice i s c q) := by
  obtain ⟨f, hf, he⟩ := single i s ⟨p,hp,hs⟩
  have t := M.transport (M.chain_override hc hf) (strong p q hp hq)
  rw [at_override (hs.symm ▸ he), at_override (ht.symm ▸ he)] at t
  exact t

include strong single pair in
theorem splice_step {c : Fin n → Nat → A} (hc : ∀ j, M.Chain j (c j))
    {i : Fin n} {s t : A} {p q : Pat n}
    (hp : M.P p) (hq : M.P q) (hs : p i = M.rank i s) (ht : q i = M.rank i t)
    (h : M.LE i s t) : Reach M.GE (splice i s c p) (splice i t c q) := by
  rcases h with ⟨ha,hb,hadj|⟨he,hslide⟩⟩
  · obtain ⟨f,hf,hsf,htf⟩ := pair i s t ha hb hadj
    have w := M.transport (M.chain_override hc hf) (strong p q hp hq)
    rw [at_override (hs.symm ▸ hsf), at_override (ht.symm ▸ htf)] at w
    exact w
  · have hs' : q i = M.rank i s := ht.trans he.symm
    apply Reach.tail (M.splice_rebase strong single hc hp hq hs hs')
    refine ⟨?_,?_,Or.inr ⟨i,?_,?_,?_⟩⟩
    · rw [M.ranks_splice hc hq hs']; exact hq
    · rw [M.ranks_splice hc hq ht]; exact hq
    · simpa [splice] using he
    · simpa [splice] using hslide
    · intro j hj; simp [splice,hj]

include strong single pair in
theorem splice_path {c : Fin n → Nat → A} (hc : ∀ j, M.Chain j (c j))
    {i : Fin n} {s t : A} (h : Reach (M.LE i) s t) :
    ∀ p q : Pat n, M.P p → M.P q → p i = M.rank i s → q i = M.rank i t →
      Reach M.GE (splice i s c p) (splice i t c q) := by
  induction h with
  | refl =>
    intro p q hp hq hs ht
    exact M.splice_rebase strong single hc hp hq hs ht
  | @tail y z _ hE ih =>
    intro p q hp hq hs ht
    obtain ⟨r,hr,hy⟩ := hE.1
    exact Reach.trans (ih p r hp hr hs hy) (M.splice_step strong single pair hc hr hq hy ht hE)

-- A local directed band path can be simulated while returning to the same
-- occupancy pattern and restoring every other coordinate exactly.
include strong single pair in
theorem change_one {x y : Cfg n A} {i : Fin n} (hx : M.P (M.ranks x))
    (hy : M.ranks y = M.ranks x) (hother : ∀ j, j ≠ i → x j = y j)
    (h : Reach (M.LE i) (x i) (y i)) : Reach M.GE x y := by
  classical
  let p := M.ranks x
  have allowed : ∀ j, M.Allowed j (x j) := fun j => ⟨p,hx,rfl⟩
  let c : Fin n → Nat → A := fun j => Classical.choose (single j (x j) (allowed j))
  have hc : ∀ j, M.Chain j (c j) := fun j => (Classical.choose_spec (single j (x j) (allowed j))).1
  have hcx : ∀ j, c j (p j) = x j := fun j => (Classical.choose_spec (single j (x j) (allowed j))).2
  have hpx : p i = M.rank i (x i) := rfl
  have hpy : p i = M.rank i (y i) := (congrFun hy i).symm
  have w := M.splice_path strong single pair hc h p p hx hx hpx hpy
  have hx' : splice i (x i) c p = x := by
    funext j; by_cases hji : j=i
    · subst j; simp [splice]
    · simpa [splice,hji] using hcx j
  have hy' : splice i (y i) c p = y := by
    funext j; by_cases hji : j=i
    · subst j; simp [splice]
    · simpa [splice,hji] using (hcx j).trans (hother j hji)
  rwa [hx',hy'] at w

-- Necessity: every global edge projects to a local band edge or equality.
theorem project_step {x y : Cfg n A} (h : M.GE x y) (i : Fin n) :
    Reach (M.LE i) (x i) (y i) := by
  have hx : M.Allowed i (x i) := ⟨M.ranks x,h.1,rfl⟩
  have hy : M.Allowed i (y i) := ⟨M.ranks y,h.2.1,rfl⟩
  rcases h.2.2 with ⟨_,he⟩|⟨j,hr,hs,ho⟩
  · rcases he i with he|ha
    · rw [he]; exact Reach.refl _
    · exact Reach.tail (Reach.refl _) ⟨hx,hy,Or.inl ha⟩
  · by_cases hi : i=j
    · subst j; exact Reach.tail (Reach.refl _) ⟨hx,hy,Or.inr ⟨hr,hs⟩⟩
    · rw [ho i hi]; exact Reach.refl _

theorem project_path {x y : Cfg n A} (h : Reach M.GE x y) (i : Fin n) :
    Reach (M.LE i) (x i) (y i) := by
  induction h with
  | refl => exact Reach.refl _
  | tail _ he ih => exact Reach.trans ih (M.project_step he i)

-- Change coordinates one by one, keeping a fixed home occupancy pattern.
include strong single pair in
theorem same_pattern {x y : Cfg n A} (hx : M.P (M.ranks x))
    (hy : M.ranks y = M.ranks x) (h : ∀ i, Reach (M.LE i) (x i) (y i)) :
    Reach M.GE x y := by
  let z (l : Nat) : Cfg n A := fun j => if j.val < l then y j else x j
  have hz : ∀ l, M.ranks (z l) = M.ranks x := by
    intro l; funext j
    by_cases hj : j.val<l
    · simpa [ranks,z,hj] using congrFun hy j
    · simp [ranks,z,hj]
  have h0 : z 0 = x := by funext j; simp [z]
  have hn : z n = y := by funext j; simp [z,j.isLt]
  have go : ∀ l, l ≤ n → Reach M.GE (z 0) (z l) := by
    intro l hl; induction l with
    | zero => exact Reach.refl _
    | succ l ih =>
      let i : Fin n := ⟨l,by omega⟩
      have hp : M.P (M.ranks (z l)) := by rw [hz]; exact hx
      have he : M.ranks (z (l+1)) = M.ranks (z l) := (hz (l+1)).trans (hz l).symm
      have ho : ∀ j, j ≠ i → z l j = z (l+1) j := by
        intro j hj
        have hn : j.val ≠ l := by
          intro hh; apply hj; exact Fin.ext hh
        by_cases ht : j.val<l
        · have ht' : j.val<l+1 := by omega
          simp [z,ht,ht']
        · have ht' : ¬ j.val<l+1 := by omega
          simp [z,ht,ht']
      have hp' : Reach (M.LE i) (z l i) (z (l+1) i) := by
        simpa [z,i] using h i
      exact Reach.trans (ih (by omega)) (M.change_one strong single pair hp he ho hp')
  have w := go n (by omega)
  rwa [h0,hn] at w

-- Full factorization of directed reachability over a strongly connected
-- occupancy component: the iff is mathematical, not a finite test.
include strong single pair in
theorem reach_iff_local {x y : Cfg n A} (hx : M.P (M.ranks x))
    (hy : M.P (M.ranks y)) :
    Reach M.GE x y ↔ ∀ i, Reach (M.LE i) (x i) (y i) := by
  constructor
  · intro h i; exact M.project_path h i
  · intro h
    classical
    have allowed : ∀ i, M.Allowed i (y i) := fun i => ⟨M.ranks y,hy,rfl⟩
    let c : Fin n → Nat → A := fun i => Classical.choose (single i (y i) (allowed i))
    have hc : ∀ i, M.Chain i (c i) := fun i => (Classical.choose_spec (single i (y i) (allowed i))).1
    have hcy : configAt c (M.ranks y) = y := by
      funext i; exact (Classical.choose_spec (single i (y i) (allowed i))).2
    let z := configAt c (M.ranks x)
    have hz : M.ranks z = M.ranks x := M.ranks_at hc hx
    have hyz : Reach M.GE y z := by
      have w := M.transport hc (strong (M.ranks y) (M.ranks x) hy hx)
      rw [hcy] at w; exact w
    have hzy : Reach M.GE z y := by
      have w := M.transport hc (strong (M.ranks x) (M.ranks y) hx hy)
      rw [hcy] at w; exact w
    have hxz : Reach M.GE x z := M.same_pattern strong single pair hx hz
      (fun i => Reach.trans (h i) (M.project_path hyz i))
    exact Reach.trans hxz hzy

end Model
#print axioms Model.transport
#print axioms Model.splice_path
#print axioms Model.change_one
#print axioms Model.reach_iff_local
end ModularLift107
