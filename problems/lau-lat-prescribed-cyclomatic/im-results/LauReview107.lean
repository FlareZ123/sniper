import Std

namespace LauReview107

structure Graph (V E : Type) where
  src : E → V
  dst : E → V
  loopless : ∀ e, src e ≠ dst e
  simple : ∀ e f, ((src e = src f ∧ dst e = dst f) ∨ (src e = dst f ∧ dst e = src f)) → e = f

def Graph.Adj {V E} (g : Graph V E) (x y : V) : Prop :=
  ∃ e, (g.src e = x ∧ g.dst e = y) ∨ (g.src e = y ∧ g.dst e = x)

inductive Reach {V : Type} (adj : V → V → Prop) : V → V → Prop
  | refl (x) : Reach adj x x
  | step {x y z} : Reach adj x y → adj y z → Reach adj x z

theorem Reach.trans {V} {a : V → V → Prop} {x y z : V}
    (h : Reach a x y) (j : Reach a y z) : Reach a x z := by
  induction j with
  | refl => exact h
  | step _ e ih => exact Reach.step ih e

theorem Graph.symm {V E} (g : Graph V E) {x y : V} (h : g.Adj x y) : g.Adj y x := by
  rcases h with ⟨e, h⟩
  exact ⟨e, h.symm⟩

def leafExt {V E L : Type} (g : Graph V E) (parent : L → V) : Graph (V ⊕ L) (E ⊕ L) where
  src := fun e => match e with
    | .inl a => .inl (g.src a)
    | .inr l => .inl (parent l)
  dst := fun e => match e with
    | .inl a => .inl (g.dst a)
    | .inr l => .inr l
  loopless := by
    intro e
    cases e with
    | inl a => simpa using g.loopless a
    | inr l => simp
  simple := by
    intro e f h
    cases e <;> cases f <;> simp_all
    exact g.simple _ _ h

def retract {V L : Type} (parent : L → V) : V ⊕ L → V
  | .inl v => v
  | .inr l => parent l

theorem old_adj_iff {V E L : Type} (g : Graph V E) (p : L → V) (x y : V) :
    (leafExt g p).Adj (.inl x) (.inl y) ↔ g.Adj x y := by
  constructor
  · rintro ⟨e, he⟩
    cases e with
    | inl e => exact ⟨e, by simpa [leafExt] using he⟩
    | inr l => simp [leafExt] at he
  · rintro ⟨e, he⟩
    exact ⟨.inl e, by simpa [leafExt] using he⟩

theorem leaf_adj_iff {V E L : Type} (g : Graph V E) (p : L → V) (l : L) (x : V ⊕ L) :
    (leafExt g p).Adj (.inr l) x ↔ x = .inl (p l) := by
  constructor
  · rintro ⟨e, he⟩
    cases e with
    | inl e => simp [leafExt] at he
    | inr l' =>
      simp [leafExt, eq_comm] at he
      rcases he with ⟨hx, rfl⟩
      exact hx
  · intro h
    subst x
    exact ⟨.inr l, Or.inr ⟨rfl, rfl⟩⟩

theorem retract_adj {V E L : Type} (g : Graph V E) (p : L → V) {x y : V ⊕ L}
    (h : (leafExt g p).Adj x y) : g.Adj (retract p x) (retract p y) ∨ retract p x = retract p y := by
  rcases h with ⟨e, h | h⟩ <;> rcases h with ⟨rfl, rfl⟩ <;> cases e
  · exact Or.inl ⟨_, Or.inl ⟨rfl,rfl⟩⟩
  · exact Or.inr rfl
  · exact Or.inl ⟨_, Or.inr ⟨rfl,rfl⟩⟩
  · exact Or.inr rfl

theorem retract_reach {V E L : Type} (g : Graph V E) (p : L → V) {x y : V ⊕ L}
    (h : Reach (leafExt g p).Adj x y) : Reach g.Adj (retract p x) (retract p y) := by
  induction h with
  | refl => exact Reach.refl _
  | step _ h ih =>
    rcases retract_adj g p h with h | h
    · exact Reach.step ih h
    · simpa only [←h] using ih

theorem lift_reach {V E L : Type} (g : Graph V E) (p : L → V) {x y : V}
    (h : Reach g.Adj x y) : Reach (leafExt g p).Adj (.inl x) (.inl y) := by
  induction h with
  | refl => exact Reach.refl _
  | step _ h ih => exact Reach.step ih ((old_adj_iff g p _ _).mpr h)

theorem to_parent {V E L : Type} (g : Graph V E) (p : L → V) (x : V ⊕ L) :
    Reach (leafExt g p).Adj x (.inl (retract p x)) := by
  cases x with
  | inl x => exact Reach.refl _
  | inr l => exact Reach.step (Reach.refl _) ((leaf_adj_iff g p l _).mpr rfl)

theorem from_parent {V E L : Type} (g : Graph V E) (p : L → V) (x : V ⊕ L) :
    Reach (leafExt g p).Adj (.inl (retract p x)) x := by
  cases x with
  | inl x => exact Reach.refl _
  | inr l => exact Reach.step (Reach.refl _) ((leafExt g p).symm ((leaf_adj_iff g p l _).mpr rfl))

theorem component_exact {V E L : Type} (g : Graph V E) (p : L → V) (x y : V ⊕ L) :
    Reach (leafExt g p).Adj x y ↔ Reach g.Adj (retract p x) (retract p y) := by
  exact ⟨retract_reach g p, fun h => Reach.trans (to_parent g p x) (Reach.trans (lift_reach g p h) (from_parent g p y))⟩

-- If the original graph has a surjective component identifier, the extension has exactly the same component identifier.
theorem component_classifier {V E L C : Type} (g : Graph V E) (p : L → V)
    (comp : V → C) (hexact : ∀ x y, Reach g.Adj x y ↔ comp x = comp y)
    (hsurj : ∀ c, ∃ v, comp v = c) :
    (∀ x y, Reach (leafExt g p).Adj x y ↔ comp (retract p x) = comp (retract p y)) ∧
    (∀ c, ∃ x : V ⊕ L, comp (retract p x) = c) := by
  exact ⟨fun x y => (component_exact g p x y).trans (hexact _ _), fun c => by
    obtain ⟨v, h⟩ := hsurj c
    exact ⟨.inl v,h⟩⟩

theorem cycle_rank_preserved (v e c m : Nat) : (e + m) + c - (v + m) = e + c - v := by omega

-- Literal paired-hub core in A7 (arbitrary component count and ranks).
abbrev CoreHub (c s : Nat) := (Fin c × Bool) ⊕ Fin s
abbrev CorePer (c s : Nat) (mu : Fin c → Nat) := (Σ i : Fin c, Fin (mu i + 1)) ⊕ Fin s
abbrev CoreV (c s : Nat) (mu : Fin c → Nat) := CoreHub c s ⊕ CorePer c s mu
abbrev CoreE (c s : Nat) (mu : Fin c → Nat) := CorePer c s mu × Bool

def firstComp {c : Nat} (hc : 0 < c) : Fin c := ⟨0,hc⟩

def hubEnd {c s : Nat} {mu : Fin c → Nat} (hc : 0 < c) (p : CorePer c s mu)
    (b : Bool) : CoreHub c s :=
  match p with
  | .inl j => .inl (j.1,b)
  | .inr j => if b then .inr j else .inl (firstComp hc,false)

theorem hubEnd_inj {c s : Nat} {mu : Fin c → Nat} (hc : 0 < c) (p : CorePer c s mu)
    {b d : Bool} (h : hubEnd hc p b = hubEnd hc p d) : b = d := by
  cases p <;> cases b <;> cases d <;> simp_all [hubEnd]

def pairedCore {c s : Nat} (mu : Fin c → Nat) (hc : 0 < c) : Graph (CoreV c s mu) (CoreE c s mu) where
  src := fun e => .inl (hubEnd hc e.1 e.2)
  dst := fun e => .inr e.1
  loopless := by intro e; simp
  simple := by
    rintro ⟨p,b⟩ ⟨q,d⟩ h
    simp at h
    rcases h with ⟨hb,rfl⟩
    exact congrArg (fun x => (p,x)) (hubEnd_inj hc p hb)

def coreComp {c s : Nat} {mu : Fin c → Nat} (hc : 0 < c) : CoreV c s mu → Fin c
  | .inl (.inl (i,_)) => i
  | .inl (.inr _) => firstComp hc
  | .inr (.inl j) => j.1
  | .inr (.inr _) => firstComp hc

def coreRep {c s : Nat} {mu : Fin c → Nat} (i : Fin c) : CoreV c s mu := .inl (.inl (i,false))

theorem core_adj_comp {c s : Nat} {mu : Fin c → Nat} (hc : 0 < c) {x y : CoreV c s mu}
    (h : (pairedCore mu hc).Adj x y) : coreComp hc x = coreComp hc y := by
  rcases h with ⟨⟨p,b⟩, h | h⟩ <;> rcases h with ⟨rfl,rfl⟩ <;>
    cases p <;> cases b <;> rfl

theorem core_link {c s : Nat} {mu : Fin c → Nat} (hc : 0 < c) (p : CorePer c s mu) (b : Bool) :
    (pairedCore mu hc).Adj (.inl (hubEnd hc p b)) (.inr p) := ⟨(p,b),Or.inl ⟨rfl,rfl⟩⟩

theorem core_to_rep {c s : Nat} {mu : Fin c → Nat} (hc : 0 < c) (x : CoreV c s mu) :
    Reach (pairedCore mu hc).Adj x (coreRep (coreComp hc x)) := by
  cases x with
  | inl h =>
    cases h with
    | inl pair =>
      rcases pair with ⟨i,b⟩
      cases b with
      | false => exact Reach.refl _
      | true =>
        let p : CorePer c s mu := .inl ⟨i,⟨0,Nat.succ_pos _⟩⟩
        exact Reach.step (Reach.step (Reach.refl _) (core_link hc p true))
          ((pairedCore mu hc).symm (core_link hc p false))
    | inr j =>
      let p : CorePer c s mu := .inr j
      exact Reach.step (Reach.step (Reach.refl _) (core_link hc p true))
        ((pairedCore mu hc).symm (core_link hc p false))
  | inr p =>
    cases p with
    | inl j => exact Reach.step (Reach.refl _) ((pairedCore mu hc).symm (core_link hc (.inl j) false))
    | inr j => exact Reach.step (Reach.refl _) ((pairedCore mu hc).symm (core_link hc (.inr j) false))

theorem reach_reverse {V E} (g : Graph V E) {x y : V} (h : Reach g.Adj x y) : Reach g.Adj y x := by
  induction h with
  | refl => exact Reach.refl _
  | step _ e ih => exact Reach.trans (Reach.step (Reach.refl _) (g.symm e)) ih

theorem paired_core_components {c s : Nat} {mu : Fin c → Nat} (hc : 0 < c) (x y : CoreV c s mu) :
    Reach (pairedCore mu hc).Adj x y ↔ coreComp hc x = coreComp hc y := by
  constructor
  · intro h
    induction h with
    | refl => rfl
    | step _ e ih => exact ih.trans (core_adj_comp hc e)
  · intro h
    exact Reach.trans (core_to_rep hc x) (h ▸ reach_reverse (pairedCore mu hc) (core_to_rep hc y))

theorem paired_core_component_surjective {c s : Nat} {mu : Fin c → Nat} (hc : 0 < c) :
    ∀ i : Fin c, ∃ x : CoreV c s mu, coreComp hc x = i := by
  intro i
  exact ⟨coreRep i,rfl⟩

theorem paired_core_rank (c s mu : Nat) :
    2*(mu+c+s)+c-((2*c+s)+(mu+c+s)) = mu := by omega

-- All final labels are the two disjoint intervals [1,M] and [M+1,2M-B].
theorem complement_range (B M z : Nat) (hBM : B ≤ M) (hz : B < z ∧ z ≤ M) :
    M < 2*M+1-z ∧ 2*M+1-z ≤ 2*M-B := by omega

theorem complement_inverse (B M y : Nat) (_hBM : B ≤ M) (hy : M < y ∧ y ≤ 2*M-B) :
    B < 2*M+1-y ∧ 2*M+1-y ≤ M ∧ 2*M+1-(2*M+1-y) = y := by omega

theorem complement_injective (M z w : Nat) (hz : z ≤ M) (hw : w ≤ M)
    (h : 2*M+1-z = 2*M+1-w) : z = w := by omega

theorem label_count (h e D M : Nat) (hM : h+e+D ≤ M) :
    h+e+D+2*(M-(h+e+D)) = 2*M-(h+e+D) := by omega

-- Distinct labels and high-degree grouping force the exact number of classes,
-- not merely the existence of a labeling using at most k+1 weights.
-- The graph adjacency/weight step is stated separately from arithmetic bounds.
theorem proper_group_weight {V E C : Type} (g : Graph V E) (col : V → C) (w : V → Nat)
    (proper : ∀ x y, g.Adj x y → col x ≠ col y)
    (injClass : ∀ x y, w x = w y → col x = col y) :
    ∀ x y, g.Adj x y → w x ≠ w y := by
  intro x y he hw
  exact proper x y he (injClass x y hw)

-- Arbitrary positive merge contributions, not just degree-two peripherals.
def mergeSums (b : Nat) : List Nat → List Nat
  | [] => []
  | a::as => (b+a)::mergeSums (b+a) as

def chainInputs (b : Nat) : List Nat → List Nat
  | [] => []
  | a::as => b::chainInputs (b+a) as

def chainEnd (b : Nat) : List Nat → Nat
  | [] => b
  | a::as => chainEnd (b+a) as

theorem chain_ledger (b : Nat) (as : List Nat) :
    chainInputs b as ++ [chainEnd b as] = b :: mergeSums b as := by
  induction as generalizing b with
  | nil => rfl
  | cons a as ih => simp [chainInputs, chainEnd, mergeSums, ih]

theorem merge_gt (b : Nat) (as : List Nat) (h : ∀ a ∈ as, 0 < a) (x : Nat)
    (hx : x ∈ mergeSums b as) : b < x := by
  induction as generalizing b with
  | nil => simp [mergeSums] at hx
  | cons a as ih =>
    have ha := h a (by simp)
    simp [mergeSums] at hx
    rcases hx with rfl | hx
    · omega
    · have htail : ∀ y ∈ as, 0 < y := fun y hy => h y (by simp [hy])
      have := ih (b+a) htail hx
      omega

theorem merge_nodup (b : Nat) (as : List Nat) (h : ∀ a ∈ as, 0 < a) :
    (mergeSums b as).Nodup := by
  induction as generalizing b with
  | nil => simp [mergeSums]
  | cons a as ih =>
    have htail : ∀ y ∈ as, 0 < y := fun y hy => h y (by simp [hy])
    simp only [mergeSums, List.nodup_cons]
    exact ⟨fun hm => Nat.lt_irrefl _ (merge_gt (b+a) as htail _ hm), ih (b+a) htail⟩

-- A free core-edge label in any interval of d consecutive integers
-- can make the doubled internal-edge contribution divisible by d.
theorem adjustable_residue (d b s : Int) (hd : 0 < d) :
    ∃ x : Int, b ≤ x ∧ x < b+d ∧ d ∣ s+x := by
  refine ⟨b + (-(s+b)) % d, ?_, ?_, ?_⟩
  · have := Int.emod_nonneg (-(s+b)) (by omega : d ≠ 0)
    omega
  · have := Int.emod_lt_of_pos (-(s+b)) hd
    omega
  · refine ⟨- (-(s+b) / d), ?_⟩
    have h := Int.emod_add_mul_ediv (-(s+b)) d
    rw [Int.mul_neg]
    omega

-- The two selected pairs in a consecutive 2q-block change by +/-1.
theorem cross_group_pair (K q : Int) :
    (K+1)+(K+2*q-1)=2*K+2*q ∧
    (K+2)+(K+2*q)=2*K+2*q+2 := by omega

theorem class_residue_preserved (S q C delta x : Int) (h : S+delta=q*x) :
    q ∣ S + q*C + delta := by
  refine ⟨x+C, ?_⟩
  rw [Int.mul_add]
  omega

#print axioms paired_core_components
#print axioms paired_core_component_surjective
#print axioms paired_core_rank
#print axioms chain_ledger
#print axioms merge_gt
#print axioms merge_nodup
#print axioms adjustable_residue
#print axioms cross_group_pair
#print axioms class_residue_preserved
#print axioms component_exact
#print axioms component_classifier
#print axioms cycle_rank_preserved
#print axioms complement_range
#print axioms complement_inverse
#print axioms complement_injective
#print axioms label_count
#print axioms proper_group_weight
end LauReview107
