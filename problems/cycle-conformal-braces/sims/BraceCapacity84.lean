import Lean

/-! Independent finite matching model and separator-capacity proof.
No graph-cyclability theorem is assumed or proved here. -/
namespace BraceCapacity84

inductive Tag where
  | fA | fB | rA | rB | sA | sB
  deriving DecidableEq, Repr

open Tag

def sign : Tag → Int
  | fA | rA | sA => 1
  | _ => -1

def aPort : Tag → Int
  | sA => 1
  | _ => 0

def bPort : Tag → Int
  | sB => 1
  | _ => 0

def lo : Tag → Int
  | fA | sA => 1
  | fB => -1
  | _ => 0

def hi : Tag → Int
  | fB | sB => 1
  | fA => -1
  | _ => 0

def fSide : Tag → Prop
  | fA | fB | sA | sB => True
  | _ => False

def rSide : Tag → Prop
  | rA | rB | sA | sB => True
  | _ => False

def isPort : Tag → Prop
  | sA | sB => True
  | _ => False

def isF : Tag → Prop
  | fA | fB => True
  | _ => False

def isR : Tag → Prop
  | rA | rB => True
  | _ => False

def admissible (a b : Tag) : Prop :=
  sign a + sign b = 0 ∧ ¬(isF a ∧ isR b) ∧ ¬(isR a ∧ isF b)

theorem edge_lo (a b : Tag) (h : admissible a b) : 0 ≤ lo a + lo b := by
  cases a <;> cases b <;> simp [admissible, sign, isF, isR, lo] at h ⊢

theorem edge_hi (a b : Tag) (h : admissible a b) : 0 ≤ hi a + hi b := by
  cases a <;> cases b <;> simp [admissible, sign, isF, isR, hi] at h ⊢

def wt {α : Type} (w : α → Int) : List α → Int
  | [] => 0
  | x :: xs => w x + wt w xs

theorem wt_append {α : Type} (w : α → Int) (xs ys : List α) :
    wt w (xs ++ ys) = wt w xs + wt w ys := by
  induction xs with
  | nil => simp [wt]
  | cons x xs ih => simp [wt, ih]; omega

theorem wt_perm {α : Type} (w : α → Int) {xs ys : List α}
    (h : xs.Perm ys) : wt w xs = wt w ys := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp [wt, ih]
  | swap x y l => simp [wt]; omega
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

def flat {α : Type} : List (α × α) → List α
  | [] => []
  | (x,y) :: m => x :: y :: flat m

theorem matching_lo {α : Type} (tag : α → Tag) (m : List (α × α))
    (h : ∀ e ∈ m, admissible (tag e.1) (tag e.2)) :
    0 ≤ wt (fun x => lo (tag x)) (flat m) := by
  induction m with
  | nil => simp [flat, wt]
  | cons e m ih =>
    obtain ⟨x,y⟩ := e
    have hh := edge_lo (tag x) (tag y) (h (x,y) (by simp))
    have ht := ih (fun e he => h e (by simp [he]))
    simp [flat, wt]
    omega

theorem matching_hi {α : Type} (tag : α → Tag) (m : List (α × α))
    (h : ∀ e ∈ m, admissible (tag e.1) (tag e.2)) :
    0 ≤ wt (fun x => hi (tag x)) (flat m) := by
  induction m with
  | nil => simp [flat, wt]
  | cons e m ih =>
    obtain ⟨x,y⟩ := e
    have hh := edge_hi (tag x) (tag y) (h (x,y) (by simp))
    have ht := ih (fun e he => h e (by simp [he]))
    simp [flat, wt]
    omega

theorem deletion_capacity {α : Type} (tag : α → Tag)
    (all removed : List α) (m : List (α × α))
    (partition : all.Perm (removed ++ flat m))
    (h : ∀ e ∈ m, admissible (tag e.1) (tag e.2)) :
    wt (fun x => lo (tag x)) removed ≤ wt (fun x => lo (tag x)) all ∧
    wt (fun x => hi (tag x)) removed ≤ wt (fun x => hi (tag x)) all := by
  have l := wt_perm (fun x => lo (tag x)) partition
  have u := wt_perm (fun x => hi (tag x)) partition
  rw [wt_append] at l u
  have hl := matching_lo tag m h
  have hu := matching_hi tag m h
  omega

def AltPath {α : Type} (tag : α → Tag) (p : α) : List α → α → Prop
  | [], q => sign (tag p) + sign (tag q) = 0
  | x::xs, q => sign (tag p) + sign (tag x) = 0 ∧ AltPath tag x xs q

theorem alt_balance {α : Type} (tag : α → Tag) (p q : α) (xs : List α)
    (h : AltPath tag p xs q) :
    2 * wt (fun x => sign (tag x)) xs = -(sign (tag p) + sign (tag q)) := by
  induction xs generalizing p with
  | nil => simp [AltPath] at h; simp [wt, h]
  | cons x xs ih =>
    obtain ⟨h₁,h₂⟩ := h
    have hh := ih x h₂
    simp [wt]
    omega

theorem f_weights {α : Type} (tag : α → Tag) (xs : List α)
    (h : ∀ x ∈ xs, fSide (tag x)) :
    wt (fun x => lo (tag x)) xs =
      wt (fun x => sign (tag x)) xs + wt (fun x => bPort (tag x)) xs ∧
    wt (fun x => hi (tag x)) xs =
      -wt (fun x => sign (tag x)) xs + wt (fun x => aPort (tag x)) xs := by
  induction xs with
  | nil => simp [wt]
  | cons x xs ih =>
    have hx := h x (by simp)
    obtain ⟨hl,hh⟩ := ih (fun y hy => h y (by simp [hy]))
    simp only [wt]
    rw [hl,hh]
    cases e : tag x <;> simp [e, fSide] at hx <;>
      simp [lo, hi, sign, aPort, bPort] <;> omega

theorem r_weights {α : Type} (tag : α → Tag) (xs : List α)
    (h : ∀ x ∈ xs, rSide (tag x)) :
    wt (fun x => lo (tag x)) xs = wt (fun x => aPort (tag x)) xs ∧
    wt (fun x => hi (tag x)) xs = wt (fun x => bPort (tag x)) xs := by
  induction xs with
  | nil => simp [wt]
  | cons x xs ih =>
    have hx := h x (by simp)
    obtain ⟨hl,hh⟩ := ih (fun y hy => h y (by simp [hy]))
    simp only [wt]
    rw [hl,hh]
    cases e : tag x <;> simp [e, rSide] at hx <;>
      simp [lo, hi, aPort, bPort]

theorem port_eqs (t : Tag) (h : isPort t) :
    lo t = aPort t ∧ hi t = bPort t ∧
    2 * aPort t = 1 + sign t ∧ 2 * bPort t = 1 - sign t := by
  cases t <;> simp [isPort, lo, hi, aPort, bPort, sign] at h ⊢

/-- Two alternating paths in opposite shores: exact credits of their union.
The two endpoint vertices occur once each, and path interiors are counted once. -/
theorem mixed_removed_weights {α : Type} (tag : α → Tag) (p q : α)
    (u v : List α) (hp : isPort (tag p)) (hq : isPort (tag q))
    (hu : ∀ x ∈ u, fSide (tag x)) (hv : ∀ x ∈ v, rSide (tag x))
    (alt : AltPath tag p u q) :
    wt (fun x => lo (tag x)) ([p,q] ++ u ++ v) =
      1 + wt (fun x => bPort (tag x)) u + wt (fun x => aPort (tag x)) v ∧
    wt (fun x => hi (tag x)) ([p,q] ++ u ++ v) =
      1 + wt (fun x => aPort (tag x)) u + wt (fun x => bPort (tag x)) v := by
  obtain ⟨pl,ph,pa,pb⟩ := port_eqs (tag p) hp
  obtain ⟨ql,qh,qa,qb⟩ := port_eqs (tag q) hq
  obtain ⟨ul,uh⟩ := f_weights tag u hu
  obtain ⟨vl,vh⟩ := r_weights tag v hv
  have h := alt_balance tag p q u alt
  simp only [wt_append, wt, pl,ph,ql,qh,ul,uh,vl,vh]
  omega

/-- Exact matching capacity inequality for the deleted union, independently
of how its two paths are obtained. -/
theorem mixed_capacity {α : Type} (tag : α → Tag) (all : List α)
    (p q : α) (u v : List α) (m : List (α × α))
    (hp : isPort (tag p)) (hq : isPort (tag q))
    (hu : ∀ x ∈ u, fSide (tag x)) (hv : ∀ x ∈ v, rSide (tag x))
    (alt : AltPath tag p u q)
    (partition : all.Perm (([p,q] ++ u ++ v) ++ flat m))
    (hm : ∀ e ∈ m, admissible (tag e.1) (tag e.2)) :
    wt (fun x => bPort (tag x)) u + wt (fun x => aPort (tag x)) v
      ≤ wt (fun x => lo (tag x)) all - 1 ∧
    wt (fun x => aPort (tag x)) u + wt (fun x => bPort (tag x)) v
      ≤ wt (fun x => hi (tag x)) all - 1 := by
  obtain ⟨l,h⟩ := deletion_capacity tag all ([p,q] ++ u ++ v) m partition hm
  obtain ⟨ul,uh⟩ := mixed_removed_weights tag p q u v hp hq hu hv alt
  omega


/- Finite simple graphs and original-source statements. -/
structure Graph (n : Nat) where
  adj : Fin n → Fin n → Bool
  symmetric : ∀ x y, adj x y = adj y x
  loopless : ∀ x, adj x x = false

def Walk {n : Nat} (G : Graph n) (p : Fin n) : List (Fin n) → Fin n → Prop
  | [], q => G.adj p q = true
  | x :: xs, q => G.adj p x = true ∧ Walk G x xs q

def IsCycle {n : Nat} (G : Graph n) (c : List (Fin n)) : Prop :=
  c.Nodup ∧ c.length ≥ 3 ∧ ∃ p xs, c = p :: xs ∧ Walk G p xs p

def Matching {n : Nat} (G : Graph n) (m : List (Fin n × Fin n)) : Prop :=
  (flat m).Nodup ∧ ∀ e ∈ m, G.adj e.1 e.2 = true

def PerfectMatching {n : Nat} (G : Graph n) (m : List (Fin n × Fin n)) : Prop :=
  Matching G m ∧ (List.finRange n).Perm (flat m)

-- This partition is precisely a perfect matching of the graph after deleting C.
def Conformal {n : Nat} (G : Graph n) (c : List (Fin n)) : Prop :=
  ∃ m, Matching G m ∧ (List.finRange n).Perm (c ++ flat m)

def CycleConformal {n : Nat} (G : Graph n) : Prop :=
  (∃ m, PerfectMatching G m) ∧
  ∀ c, IsCycle G c → c.length % 2 = 0 → Conformal G c

def Bipartite {n : Nat} (G : Graph n) : Prop :=
  ∃ color : Fin n → Bool, ∀ x y, G.adj x y = true → color x ≠ color y

def ConnectedAfter {n : Nat} (G : Graph n) (del : List (Fin n)) : Prop :=
  ∀ x y, x ∉ del → y ∉ del → x = y ∨
    ∃ xs, (∀ z ∈ xs, z ∉ del) ∧ Walk G x xs y

def TwoConnected {n : Nat} (G : Graph n) : Prop :=
  n ≥ 3 ∧ ∀ del : List (Fin n), del.length ≤ 1 → ConnectedAfter G del

def Extends {n : Nat} (m M : List (Fin n × Fin n)) : Prop :=
  ∀ e ∈ m, e ∈ M ∨ (e.2,e.1) ∈ M

def IsBrace {n : Nat} (G : Graph n) : Prop :=
  TwoConnected G ∧ Bipartite G ∧
  ∀ m, Matching G m → m.length ≤ 2 →
    ∃ M, PerfectMatching G M ∧ Extends m M

def Regular {n : Nat} (G : Graph n) (d : Nat) : Prop :=
  ∀ x, ((List.finRange n).filter (G.adj x)).length = d

def CompleteBalancedBipartite {n : Nat} (G : Graph n) (d : Nat) : Prop :=
  ∃ color : Fin n → Bool,
    ((List.finRange n).filter color).length = d ∧
    ((List.finRange n).filter (fun x => !color x)).length = d ∧
    ∀ x y, G.adj x y = true ↔ color x ≠ color y

/-- Literal Conjecture 1.4 as a proposition, NOT a proved declaration. -/
def RegularBraceConjecture : Prop :=
  ∀ n d : Nat, d ≥ 2 → ∀ G : Graph n,
    IsBrace G → CycleConformal G → Regular G d →
      CompleteBalancedBipartite G d

/-- Literal Conjecture 1.5, where balance follows from perfect matchability.
This stronger proposition is also NOT claimed as a Lean theorem. -/
def FullBraceConjecture : Prop :=
  ∀ n : Nat, ∀ G : Graph n, IsBrace G → CycleConformal G →
    ∃ d : Nat, CompleteBalancedBipartite G d

theorem walk_concat {n : Nat} (G : Graph n) (p r q : Fin n)
    (u v : List (Fin n)) (h : Walk G p u r) (hh : Walk G r v q) :
    Walk G p (u ++ r :: v) q := by
  induction u generalizing p with
  | nil => exact ⟨h,hh⟩
  | cons x xs ih =>
    exact ⟨h.1, ih x h.2⟩

theorem walk_reverse {n : Nat} (G : Graph n) (p q : Fin n)
    (xs : List (Fin n)) (h : Walk G p xs q) :
    Walk G q xs.reverse p := by
  induction xs generalizing p with
  | nil =>
    change G.adj p q = true at h
    change G.adj q p = true
    rw [G.symmetric q p]
    exact h
  | cons x xs ih =>
    have hh : Walk G x [] p := by
      change G.adj x p = true
      rw [G.symmetric x p]
      exact h.1
    rw [List.reverse_cons]
    exact walk_concat G q x p xs.reverse [] (ih x h.2) hh

theorem walk_alt {n : Nat} (G : Graph n) (tag : Fin n → Tag)
    (adm : ∀ x y, G.adj x y = true → admissible (tag x) (tag y))
    (p q : Fin n) (xs : List (Fin n)) (h : Walk G p xs q) :
    AltPath tag p xs q := by
  induction xs generalizing p with
  | nil => exact (adm p q h).1
  | cons x xs ih => exact ⟨(adm p x h.1).1, ih x h.2⟩

theorem parity_weight {α : Type} (tag : α → Tag) (xs : List α) :
    wt (fun x => sign (tag x)) xs % 2 = (xs.length : Int) % 2 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [wt, List.length_cons, Int.natCast_succ]
    have hsign : sign (tag x) = 1 ∨ sign (tag x) = -1 := by
      cases tag x <;> simp [sign]
    omega

theorem closed_even {n : Nat} (G : Graph n) (tag : Fin n → Tag)
    (adm : ∀ x y, G.adj x y = true → admissible (tag x) (tag y))
    (p : Fin n) (xs : List (Fin n)) (h : Walk G p xs p) :
    (p :: xs).length % 2 = 0 := by
  have bal := alt_balance tag p p xs (walk_alt G tag adm p p xs h)
  have parity := parity_weight tag (p :: xs)
  have zero : wt (fun x => sign (tag x)) (p :: xs) = 0 := by
    simp [wt]
    omega
  rw [zero] at parity
  have hh : ((p :: xs).length : Int) % 2 = 0 := by omega
  have hcast : ((p :: xs).length % 2 : Nat) = 0 := by
    apply Int.ofNat_inj.mp
    have hh' : (((p :: xs).length % 2 : Nat) : Int) = 0 := by
      rw [Int.natCast_emod]
      exact hh
    exact hh' 
  exact hcast

theorem cycle_perm {α : Type} (p q : α) (u v : List α) :
    (p :: (u ++ q :: v.reverse)).Perm ([p,q] ++ u ++ v) := by
  apply List.Perm.cons p
  apply List.Perm.trans (List.perm_middle (a:=q) (l₁:=u) (l₂:=v.reverse))
  exact List.Perm.cons q ((List.reverse_perm v).append_left u)

/-- A graph-level theorem: a conformal two-shore cycle yields the exact
mixed capacity inequalities. Includes distinct vertices, actual adjacency,
cycle construction, evenness, and a perfect matching of the complement. -/
theorem graph_mixed_capacity {n : Nat} (G : Graph n) (tag : Fin n → Tag)
    (adm : ∀ x y, G.adj x y = true → admissible (tag x) (tag y))
    (cc : CycleConformal G) (p q : Fin n) (u v : List (Fin n))
    (hp : isPort (tag p)) (hq : isPort (tag q))
    (hu : ∀ x ∈ u, fSide (tag x)) (hv : ∀ x ∈ v, rSide (tag x))
    (pathF : Walk G p u q) (pathR : Walk G p v q)
    (disjoint : ([p,q] ++ u ++ v).Nodup)
    (size : ([p,q] ++ u ++ v).length ≥ 3) :
    wt (fun x => bPort (tag x)) u + wt (fun x => aPort (tag x)) v
      ≤ wt (fun x => lo (tag x)) (List.finRange n) - 1 ∧
    wt (fun x => aPort (tag x)) u + wt (fun x => bPort (tag x)) v
      ≤ wt (fun x => hi (tag x)) (List.finRange n) - 1 := by
  have perm := cycle_perm p q u v
  have walk := walk_concat G p q p u v.reverse pathF (walk_reverse G p q v pathR)
  have cy : IsCycle G (p :: (u ++ q :: v.reverse)) :=
    ⟨perm.nodup_iff.mpr disjoint, by rw [perm.length_eq]; exact size,
      ⟨p, u ++ q :: v.reverse, rfl, walk⟩⟩
  obtain ⟨m, hm, part⟩ := cc.2 _ cy (closed_even G tag adm p _ walk)
  have partition := part.trans (perm.append_right (flat m))
  exact mixed_capacity tag (List.finRange n) p q u v m hp hq hu hv
    (walk_alt G tag adm p q u pathF) partition (fun e he => adm e.1 e.2 (hm.2 e he))


def countTag {α : Type} (tag : α → Tag) (t : Tag) (xs : List α) : Int :=
  wt (fun x => if tag x = t then 1 else 0) xs

theorem capacities_as_counts {α : Type} (tag : α → Tag) (xs : List α) :
    wt (fun x => lo (tag x)) xs =
      countTag tag fA xs - countTag tag fB xs + countTag tag sA xs ∧
    wt (fun x => hi (tag x)) xs =
      countTag tag fB xs - countTag tag fA xs + countTag tag sB xs := by
  induction xs with
  | nil => simp [wt,countTag]
  | cons x xs ih =>
    obtain ⟨hl,hh⟩ := ih
    simp only [countTag, wt] at hl hh ⊢
    rw [hl,hh]
    cases e : tag x <;> simp [lo,hi] <;> omega

theorem countTag_filter {α : Type} (tag : α → Tag) (t : Tag) (xs : List α) :
    countTag tag t xs = ((xs.filter (fun x => decide (tag x = t))).length : Int) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    unfold countTag at *
    simp only [wt, List.filter_cons]
    by_cases h : tag x = t
    · simp [h,ih]; omega
    · simp [h,ih]

end BraceCapacity84
#print axioms BraceCapacity84.edge_lo
#print axioms BraceCapacity84.edge_hi
#print axioms BraceCapacity84.deletion_capacity
#print axioms BraceCapacity84.alt_balance
#print axioms BraceCapacity84.mixed_removed_weights
#print axioms BraceCapacity84.mixed_capacity
#print axioms BraceCapacity84.graph_mixed_capacity
#print axioms BraceCapacity84.capacities_as_counts
#print axioms BraceCapacity84.countTag_filter
