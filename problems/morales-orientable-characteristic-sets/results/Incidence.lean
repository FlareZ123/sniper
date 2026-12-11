import Std
set_option linter.unusedSimpArgs false

open Lean.Grind
attribute [local instance] Semiring.natCast

namespace Morales

inductive Kind (n : Nat) where
  | A | B | s (i : Fin n)
  deriving DecidableEq

inductive Var (n : Nat) where
  | a | b | slack (i : Fin n) | offset (g : Kind n) | test
  deriving DecidableEq

inductive Col (n : Nat) where
  | U (i : Fin n) (e : Bool)
  | W (i : Fin n) (e : Bool)
  | T (e : Bool)
  deriving DecidableEq

inductive Edge (n : Nat) where
  | A (i : Fin n) | B (i : Fin n) | sp (i : Fin n) | sm (i : Fin n)
  | testA | testB
  deriving DecidableEq

def Edge.kind : Edge n → Kind n
  | .A _ | .testA => .A
  | .B _ | .testB => .B
  | .sp i | .sm i => .s i

def Edge.isTest : Edge n → Bool
  | .testA | .testB => true
  | _ => false

def Col.isTest : Col n → Bool
  | .T _ => true
  | _ => false

def Col.support : Col n → Fin n → Bool
  | .U i _, j => decide (j.val < i.val)
  | .W i _, j => decide (i.val ≤ j.val)
  | .T _, _ => false

def first (hn : 0 < n) : Fin n := ⟨0, hn⟩

def nextU (hn : 0 < n) (i : Fin n) : Col n :=
  if h : i.val + 1 < n then .U ⟨i.val+1,h⟩ false else .W (first hn) false

def nextW (hn : 0 < n) (i : Fin n) : Col n :=
  if h : i.val + 1 < n then .W ⟨i.val+1,h⟩ false else .U (first hn) false

-- A finite point is an edge and its row level, rather than its direction along the cycle.
def Edge.col (hn : 0 < n) : Edge n → Bool → Col n
  | .A i, e => .U i e
  | .B i, e => .W i (!e)
  | .sp i, false => .U i true
  | .sp i, true => nextU hn i
  | .sm i, false => nextW hn i
  | .sm i, true => .W i true
  | .testA, e | .testB, e => .T e

abbrev Point (n : Nat) := Edge n × Bool

def Point.col (hn : 0 < n) (p : Point n) := p.1.col hn p.2

def Point.kind (p : Point n) := p.1.kind

variable {F : Type} [Field F]

def bit (b : Bool) : F := if b then 1 else 0

def basis (v w : Var n) : F := if v = w then 1 else 0

def bVar (merged : Bool) : Var n := if merged then .a else .b

def len (merged : Bool) (g : Kind n) (v : Var n) : F :=
  match g with
  | .A => basis .a v
  | .B => basis (bVar merged) v
  | .s i => basis (.slack i) v

-- These are coefficient vectors of linear polynomials over an arbitrary base field F.
def x (merged : Bool) (c : Col n) (v : Var n) : F :=
  match c with
  | .U i e => ((i.val : F) + bit e) * basis .a v +
      (match v with | .slack j => bit (c.support j) | _ => 0)
  | .W i e => (n : F) * basis .a v - ((i.val : F) + bit e) * basis (bVar merged) v +
      (match v with | .slack j => bit (c.support j) | _ => 0)
  | .T e => basis .test v + bit e * basis .a v

def y (merged : Bool) (p : Point n) (v : Var n) : F :=
  basis (.offset p.kind) v + bit p.2 * len merged p.kind v

theorem bit_inj {a b : Bool} (h : (bit a : F) = bit b) : a = b := by
  cases a <;> cases b <;> simp [bit] at *
  · exact (Field.zero_ne_one h).elim
  · exact (Field.zero_ne_one h.symm).elim

theorem x_slack (m : Bool) (c : Col n) (j : Fin n) :
    x (F:=F) m c (.slack j) = bit (c.support j) := by
  cases c <;> cases m <;> simp [x, basis, bVar, Col.support, bit, Semiring.mul_zero, Semiring.zero_mul, Semiring.add_zero, Ring.sub_eq_add_neg, AddCommGroup.neg_zero, AddCommMonoid.zero_add]

theorem x_test (m : Bool) (c : Col n) : x (F:=F) m c .test = bit c.isTest := by
  cases c <;> cases m <;> simp [x,basis,bVar,Col.isTest,bit,Semiring.mul_zero,Semiring.zero_mul,Semiring.add_zero,Ring.sub_eq_add_neg,AddCommGroup.neg_zero,AddCommMonoid.zero_add]

theorem x_offset (m : Bool) (c : Col n) (g : Kind n) : x (F:=F) m c (.offset g) = 0 := by
  cases c <;> cases m <;> simp [x,basis,bVar,Semiring.mul_zero,Semiring.zero_mul,Semiring.add_zero,Ring.sub_eq_add_neg,AddCommGroup.neg_zero,AddCommMonoid.zero_add]

theorem len_offset (m : Bool) (g h : Kind n) : len (F:=F) m g (.offset h) = 0 := by
  cases g <;> cases m <;> simp [len,basis,bVar]

theorem len_test (m : Bool) (g : Kind n) : len (F:=F) m g .test = 0 := by
  cases g <;> cases m <;> simp [len,basis,bVar]

theorem len_slack_AB (m : Bool) (j : Fin n) : len (F:=F) m .A (.slack j) = 0 ∧ len (F:=F) m .B (.slack j) = 0 := by
  cases m <;> simp [len,basis,bVar]

theorem len_slack_ne (m : Bool) (i j : Fin n) (h : i ≠ j) : len (F:=F) m (.s i) (.slack j) = 0 := by
  simp [len,basis,h]

theorem len_nonzero (m : Bool) (g : Kind n) : ∃ v, len (F:=F) m g v ≠ 0 := by
  cases g with
  | A => exact ⟨.a, by simp [len,basis]; exact Ne.symm Field.zero_ne_one⟩
  | B => exact ⟨bVar m, by simp [len,basis]; exact Ne.symm Field.zero_ne_one⟩
  | s i => exact ⟨.slack i, by simp [len,basis]; exact Ne.symm Field.zero_ne_one⟩

theorem y_offset (m : Bool) (p : Point n) (g : Kind n) :
    y (F:=F) m p (.offset g) = bit (decide (p.kind = g)) := by
  simp [y, len_offset, basis, bit, Semiring.mul_zero, Semiring.add_zero]

theorem y_test (m : Bool) (p : Point n) : y (F:=F) m p .test = 0 := by
  simp [y, len_test, basis, Semiring.mul_zero, Semiring.add_zero]

theorem y_same_kind (m : Bool) (p q : Point n) (h : p.kind = q.kind) (v : Var n) :
    y (F:=F) m p v - y m q v = (bit p.2 - bit q.2) * len m p.kind v := by
  unfold y; rw [← h]; grind


-- The slack supports distinguish the column pairs independently of characteristic.
theorem prefix_inj {i j : Fin n} (h : ∀ k : Fin n, decide (k.val < i.val) = decide (k.val < j.val)) : i = j := by
  apply Fin.ext
  have hi := h i
  have hj := h j
  simp at hi hj
  omega

theorem suffix_inj {i j : Fin n} (h : ∀ k : Fin n, decide (i.val ≤ k.val) = decide (j.val ≤ k.val)) : i = j := by
  apply Fin.ext
  have hi := h i
  have hj := h j
  simp at hi hj
  omega

theorem prefix_ne_suffix (hn : 0 < n) (i j : Fin n) :
    ∃ k : Fin n, decide (k.val < i.val) ≠ decide (j.val ≤ k.val) := by
  refine ⟨⟨n-1, by omega⟩, ?_⟩
  simp
  omega

theorem x_U_a (m : Bool) (i : Fin n) (e : Bool) :
    x (F:=F) m (.U i e) .a = (i.val : F) + bit e := by
  simp [x,basis,Semiring.mul_one,Semiring.add_zero]

theorem x_W_b (m : Bool) (i : Fin n) (e : Bool) :
    x (F:=F) m (.W i e) (bVar m) = (n : F) * basis (n:=n) .a (bVar m) - ((i.val : F) + bit e) := by
  cases m <;> simp [x,basis,bVar,Semiring.mul_one,Semiring.mul_zero,Semiring.add_zero]

theorem x_T_a (m e : Bool) : x (F:=F) (n:=n) m (.T e) .a = bit e := by
  simp [x,basis,Semiring.mul_one,AddCommMonoid.zero_add]

theorem x_injective (hn : 0 < n) (m : Bool) (c d : Col n)
    (h : ∀ v, x (F:=F) m c v = x m d v) : c = d := by
  have ht := bit_inj ((x_test (F:=F) m c).symm.trans ((h .test).trans (x_test m d)))
  have hs : ∀ j, c.support j = d.support j := fun j =>
    bit_inj ((x_slack (F:=F) m c j).symm.trans ((h (.slack j)).trans (x_slack m d j)))
  cases c <;> cases d
  case U.U i e j f =>
    have he : i = j := prefix_inj hs
    subst j
    have hv := h .a
    rw [x_U_a, x_U_a] at hv
    have hb : (bit e : F) = bit f := by grind
    rw [bit_inj hb]
  case W.W i e j f =>
    have he : i = j := suffix_inj hs
    subst j
    have hv := h (bVar m)
    rw [x_W_b, x_W_b] at hv
    have hb : (bit e : F) = bit f := by grind
    rw [bit_inj hb]
  case U.W i e j f =>
    obtain ⟨k,hk⟩ := prefix_ne_suffix hn i j
    exact (hk (hs k)).elim
  case W.U i e j f =>
    obtain ⟨k,hk⟩ := prefix_ne_suffix hn j i
    exact (hk (hs k).symm).elim
  case T.T e f =>
    have hv := h .a
    rw [x_T_a, x_T_a] at hv
    rw [bit_inj hv]
  all_goals contradiction

theorem y_eq_iff (m : Bool) (p q : Point n) :
    (∀ v, y (F:=F) m p v = y m q v) ↔ p.kind = q.kind ∧ p.2 = q.2 := by
  constructor
  · intro h
    have hb := bit_inj ((y_offset (F:=F) m p p.kind).symm.trans ((h (.offset p.kind)).trans (y_offset m q p.kind)))
    have hk : p.kind = q.kind := by simp at hb; exact hb.symm
    obtain ⟨v,hv⟩ := len_nonzero (F:=F) m p.kind
    have hh := y_same_kind (F:=F) m p q hk v
    rw [h v] at hh
    have hz : ((bit p.2 - bit q.2) : F) = 0 := by grind
    exact ⟨hk, bit_inj (F:=F) (by grind)⟩
  · rintro ⟨hk,hl⟩ v
    simp [y,hk,hl]


theorem col_isTest (hn : 0 < n) (p : Point n) : (p.col hn).isTest = p.1.isTest := by
  rcases p with ⟨e,b⟩
  cases e <;> cases b <;> try rfl
  case sp.true i =>
    by_cases h : i.val + 1 < n <;> simp [Point.col,Edge.col,nextU,Col.isTest,Edge.isTest,h]
  case sm.false i =>
    by_cases h : i.val + 1 < n <;> simp [Point.col,Edge.col,nextW,Col.isTest,Edge.isTest,h]

theorem sp_support (hn : 0 < n) (i j : Fin n) (h : i ≠ j) (b : Bool) :
    ((Edge.sp i).col hn b).support j = decide (j.val < i.val) := by
  have hne : i.val ≠ j.val := fun h' => h (Fin.ext h')
  cases b
  · rfl
  · simp only [Edge.col,nextU]
    split
    · simp [Col.support]; omega
    · simp [Col.support,first]; omega

theorem sm_support (hn : 0 < n) (i j : Fin n) (h : i ≠ j) (b : Bool) :
    ((Edge.sm i).col hn b).support j = decide (i.val < j.val) := by
  have hne : i.val ≠ j.val := fun h' => h (Fin.ext h')
  cases b
  · simp only [Edge.col,nextW]
    split
    · simp [Col.support]; omega
    · simp [Col.support,first]; omega
  · simp [Edge.col,Col.support]; omega

theorem other_slack (hn : 2 ≤ n) (i : Fin n) : ∃ j : Fin n, i ≠ j := by
  by_cases h : i.val = 0
  · exact ⟨⟨1,by omega⟩,fun h' => by have hh := congrArg Fin.val h'; change i.val = 1 at hh; omega⟩
  · exact ⟨⟨0,by omega⟩,fun h' => h (congrArg Fin.val h')⟩

-- Two distinct cycle edges of the same kind can be distinguished by a slack
-- variable which has coefficient zero in that kind's length.
theorem cross_slack (hn : 2 ≤ n) (m : Bool) (e f : Edge n) (b c : Bool)
    (hk : e.kind = f.kind) (hne : e ≠ f) (ht : e.isTest = f.isTest) :
    ∃ j : Fin n, len (F:=F) m e.kind (.slack j) = 0 ∧
      (e.col (by omega) b).support j ≠ (f.col (by omega) c).support j := by
  cases e <;> cases f <;> simp [Edge.kind,Edge.isTest] at hk ht hne
  case A.A i j =>
    have hv : i.val ≠ j.val := fun h => hne (Fin.ext h)
    by_cases h : i.val < j.val
    · exact ⟨i,(len_slack_AB m i).1,by simp [Edge.col,Col.support,h]⟩
    · exact ⟨j,(len_slack_AB m j).1,by simp [Edge.col,Col.support]; omega⟩
  case B.B i j =>
    have hv : i.val ≠ j.val := fun h => hne (Fin.ext h)
    by_cases h : i.val < j.val
    · exact ⟨i,(len_slack_AB m i).2,by simp [Edge.col,Col.support]; omega⟩
    · exact ⟨j,(len_slack_AB m j).2,by simp [Edge.col,Col.support]; omega⟩
  case sp.sm i j =>
    subst j
    obtain ⟨k,hk⟩ := other_slack hn i
    refine ⟨k,len_slack_ne m i k hk,?_⟩
    rw [sp_support _ _ _ hk,sm_support _ _ _ hk]
    have hv : i.val ≠ k.val := fun h => hk (Fin.ext h)
    simp; omega
  case sm.sp i j =>
    subst j
    obtain ⟨k,hk⟩ := other_slack hn i
    refine ⟨k,len_slack_ne m i k hk,?_⟩
    rw [sm_support _ _ _ hk,sp_support _ _ _ hk]
    have hv : i.val ≠ k.val := fun h => hk (Fin.ext h)
    simp; omega
  all_goals contradiction

theorem point_injective (hn : 2 ≤ n) (m : Bool) (p q : Point n)
    (hx : ∀ v, x (F:=F) m (p.col (by omega)) v = x m (q.col (by omega)) v)
    (hy : ∀ v, y (F:=F) m p v = y m q v) : p = q := by
  have hc := x_injective (by omega) m _ _ hx
  obtain ⟨hk,hl⟩ := (y_eq_iff (F:=F) m p q).mp hy
  have ht : p.1.isTest = q.1.isTest := by
    rw [← col_isTest (by omega) p, ← col_isTest (by omega) q, hc]
  by_cases he : p.1 = q.1
  · exact Prod.ext he hl
  · obtain ⟨j,_,hj⟩ := cross_slack (F:=F) hn m p.1 q.1 p.2 q.2 hk he ht
    exact (hj (congrArg (fun c : Col n => c.support j) hc)).elim


-- The closed cycle is valid either after merging a and b or when n vanishes in F.
def Closed (n : Nat) (m : Bool) : Prop := m = true ∨ (n : F) = 0

theorem closure_coeff (m : Bool) (hc : Closed (F:=F) n m) (v : Var n) :
    (n : F) * basis .a v = (n : F) * basis (bVar m) v := by
  rcases hc with rfl | hz
  · rfl
  · rw [hz]; simp [Semiring.zero_mul]

-- Each edge's length equals its change in x from level zero to level one.
-- The test B edge is the sole exception when a and b are independent.
theorem edge_delta (hn : 0 < n) (m : Bool) (hc : Closed (F:=F) n m) (e : Edge n) (v : Var n) :
    x (F:=F) m (e.col hn true) v - x m (e.col hn false) v =
      (if e = .testB then basis .a v else len m e.kind v) := by
  cases e
  case A i =>
    simp [Edge.col,Edge.kind,x,len,Col.support,bit]
    grind
  case B i =>
    simp [Edge.col,Edge.kind,x,len,Col.support,bit]
    grind
  case testA =>
    simp [Edge.col,Edge.kind,x,len,bit]
    grind
  case testB =>
    simp [Edge.col,x,bit]
    grind
  case sp i =>
    simp only [Edge.col,nextU]
    by_cases h : i.val + 1 < n
    · simp [h,x,Col.support,bit,len,Edge.kind,Semiring.natCast_add,Semiring.natCast_one,Semiring.natCast_zero]
      cases v <;> try grind [basis,bVar]

    · have hi : i.val + 1 = n := by omega
      simp [h,x,Col.support,first,bit,len,Edge.kind,Semiring.natCast_zero]
      have hnF : ((i.val : F) + 1) = (n : F) := by
        have hcast := congrArg (fun k : Nat => (k : F)) hi
        simpa [Semiring.natCast_add, Semiring.natCast_one] using hcast
      rw [hnF]
      cases v <;> try grind [basis,bVar]

  case sm i =>
    simp only [Edge.col,nextW]
    by_cases h : i.val + 1 < n
    · simp [h,x,Col.support,bit,len,Edge.kind,Semiring.natCast_add,Semiring.natCast_one,Semiring.natCast_zero]
      cases v <;> try grind [basis,bVar]

    · have hi : i.val+1=n := by omega
      simp [h,x,Col.support,first,bit,len,Edge.kind,Semiring.natCast_zero]
      have hnF : ((i.val : F) + 1) = (n : F) := by
        have hcast := congrArg (fun k : Nat => (k : F)) hi
        simpa [Semiring.natCast_add, Semiring.natCast_one] using hcast
      rw [hnF, closure_coeff m hc v]
      cases v <;> try grind [basis,bVar]


-- All diagonal (D-infinity) incidences, over any field and any N >= 2.
def Diag (hn : 0 < n) (m : Bool) (p q : Point n) : Prop :=
    ∀ v, y (F:=F) m p v - x m (p.col hn) v = y m q v - x m (q.col hn) v

theorem diag_iff (hn : 2 ≤ n) (m : Bool) (hc : Closed (F:=F) n m) (p q : Point n) :
    Diag (F:=F) (by omega) m p q ↔ p = q ∨ (p.1 = q.1 ∧ (p.1 ≠ .testB ∨ m = true)) := by
  constructor
  · intro h
    have ho := h (.offset p.kind)
    rw [y_offset,y_offset,x_offset,x_offset] at ho
    have hb : (bit (decide (p.kind = p.kind)) : F) = bit (decide (q.kind = p.kind)) := by grind
    have heq := bit_inj hb
    have hk : p.kind = q.kind := by simp at heq; exact heq.symm
    have ht0 := h .test
    rw [y_test,y_test,x_test,x_test] at ht0
    have ht1 : (bit (p.col (by omega)).isTest : F) = bit (q.col (by omega)).isTest := by grind
    have ht := bit_inj ht1
    rw [col_isTest,col_isTest] at ht
    have he : p.1 = q.1 := by
      by_cases hne : p.1 = q.1
      · exact hne
      · exfalso
        obtain ⟨j,hj,hsep⟩ := cross_slack (F:=F) hn m p.1 q.1 p.2 q.2 hk hne ht
        have hy := y_same_kind (F:=F) m p q hk (.slack j)
        change len (F:=F) m p.kind (.slack j) = 0 at hj
        rw [hj] at hy
        have hh := h (.slack j)
        rw [x_slack,x_slack] at hh
        have hbits : (bit ((p.col (by omega)).support j) : F) = bit ((q.col (by omega)).support j) := by grind
        exact hsep (bit_inj hbits)
    by_cases hl : p.2 = q.2
    · exact Or.inl (Prod.ext he hl)
    · right; refine ⟨he,?_⟩
      by_cases hB : p.1 = .testB
      · right
        have heB : q.1 = .testB := he.symm.trans hB
        rcases p with ⟨e,b⟩; rcases q with ⟨f,c⟩
        simp at hB heB hl
        subst e; subst f
        cases b <;> cases c <;> simp at hl
        all_goals
          have hh := h .a
          cases m
          · simp [Point.col,Point.kind,Edge.col,Edge.kind,y,x,len,basis,bVar,bit] at hh
            grind [Field.zero_ne_one]
          · rfl
      · exact Or.inl hB
  · rintro (rfl | ⟨he,hgood⟩)
    · intro v; rfl
    · rcases p with ⟨e,b⟩; rcases q with ⟨f,c⟩
      simp at he; subst f
      cases b <;> cases c <;> try (intro v; rfl)
      all_goals
        intro v
        have hd := edge_delta (by omega) m hc e v
        have hy := y_same_kind (F:=F) m (e,true) (e,false) rfl v
        simp [bit] at hy
        have hd' : x (F:=F) m (e.col (by omega) true) v - x m (e.col (by omega) false) v = len m e.kind v := by
          rcases hgood with hne | hmerge
          · simpa [hne] using hd
          · subst m
            by_cases hB : e = .testB
            · subst e; simpa [Edge.kind,len,bVar] using hd
            · simpa [hB] using hd
        change _
        simp only [Point.col,Point.kind] at *
        grind


-- Work with coefficients of monomials of degree two, including squares.
-- This avoids any assumption about characteristic or polarization by 2.
abbrev Lin (n : Nat) (F : Type) := Var n → F

def minus (l r : Lin n F) : Lin n F := fun v => l v - r v

def prodCoef (l r : Lin n F) (u v : Var n) : F :=
  if u = v then l u * r u else l u * r v + l v * r u

theorem prod_zero_left (l r : Lin n F) (h : ∀ v, l v = 0) (u v : Var n) : prodCoef l r u v = 0 := by
  by_cases hu : u = v <;> simp [prodCoef,hu,h,Semiring.zero_mul,AddCommMonoid.zero_add]

theorem prod_zero_right (l r : Lin n F) (h : ∀ v, r v = 0) (u v : Var n) : prodCoef l r u v = 0 := by
  by_cases hu : u = v <;> simp [prodCoef,hu,h,Semiring.mul_zero,AddCommMonoid.zero_add]

theorem prod_nonzero (l r : Lin n F) (hl : ∃ u, l u ≠ 0) (hr : ∃ v, r v ≠ 0) :
    ∃ u v, prodCoef l r u v ≠ 0 := by
  obtain ⟨u,hu⟩ := hl
  obtain ⟨v,hv⟩ := hr
  by_cases hru : r u = 0
  · by_cases hlv : l v = 0
    · have hne : u ≠ v := fun h => hu (h ▸ hlv)
      exact ⟨u,v,by simp [prodCoef,hne,hru,hlv,Semiring.zero_mul,Semiring.mul_zero,Semiring.add_zero]; grind⟩
    · exact ⟨v,v,by simp [prodCoef]; grind⟩
  · exact ⟨u,u,by simp [prodCoef]; grind⟩

def detC (x1 y1 x2 y2 x3 y3 : Lin n F) (u v : Var n) : F :=
    prodCoef (minus x1 x2) (minus y3 y2) u v - prodCoef (minus x3 x2) (minus y1 y2) u v

def Dep (hn : 0 < n) (m : Bool) (p q r : Point n) : Prop :=
  ∀ u v, detC (F:=F) (x m (p.col hn)) (y m p) (x m (q.col hn)) (y m q)
      (x m (r.col hn)) (y m r) u v = 0

-- Reordering the affine determinant only changes its sign.
theorem det_swap12 (x1 y1 x2 y2 x3 y3 : Lin n F) (u v : Var n) :
    detC x2 y2 x1 y1 x3 y3 u v = -detC x1 y1 x2 y2 x3 y3 u v := by
  by_cases h : u = v <;> simp [detC,prodCoef,minus,h] <;> grind

theorem det_swap13 (x1 y1 x2 y2 x3 y3 : Lin n F) (u v : Var n) :
    detC x3 y3 x2 y2 x1 y1 u v = -detC x1 y1 x2 y2 x3 y3 u v := by
  by_cases h : u = v <;> simp [detC,prodCoef,minus,h] <;> grind

theorem dep_swap12 (hn : 0 < n) (m : Bool) (p q r : Point n) :
    Dep (F:=F) hn m p q r ↔ Dep (F:=F) hn m q p r := by
  constructor <;> intro h u v
  · unfold Dep at h; rw [det_swap12,h u v,AddCommGroup.neg_zero]
  · unfold Dep at h; rw [det_swap12,h u v,AddCommGroup.neg_zero]

theorem dep_swap13 (hn : 0 < n) (m : Bool) (p q r : Point n) :
    Dep (F:=F) hn m p q r ↔ Dep (F:=F) hn m r q p := by
  constructor <;> intro h u v
  · unfold Dep at h; rw [det_swap13,h u v,AddCommGroup.neg_zero]
  · unfold Dep at h; rw [det_swap13,h u v,AddCommGroup.neg_zero]

theorem minus_nonzero (l r : Lin n F) (h : ¬ ∀ v, l v = r v) : ∃ v, minus l r v ≠ 0 := by
  classical
  by_cases h' : ∃ v, l v ≠ r v
  · obtain ⟨v,hv⟩ := h'
    exact ⟨v,by unfold minus; grind⟩
  · exfalso; apply h; intro v; by_cases hv : l v = r v
    · exact hv
    · exact (h' ⟨v,hv⟩).elim

theorem x_minus_nonzero (hn : 0 < n) (m : Bool) (c d : Col n) (h : c ≠ d) :
    ∃ v, minus (x (F:=F) m c) (x m d) v ≠ 0 :=
  minus_nonzero _ _ (fun h' => h (x_injective hn m c d h'))

theorem y_minus_nonzero (m : Bool) (p q : Point n) (h : ¬ (p.kind = q.kind ∧ p.2 = q.2)) :
    ∃ v, minus (y (F:=F) m p) (y m q) v ≠ 0 :=
  minus_nonzero _ _ (fun h' => h ((y_eq_iff (F:=F) m p q).mp h'))

def SameRow (p q : Point n) : Prop := p.kind = q.kind ∧ p.2 = q.2

theorem sameRow_symm {p q : Point n} (h : SameRow p q) : SameRow q p := ⟨h.1.symm,h.2.symm⟩
theorem sameRow_trans {p q r : Point n} (h : SameRow p q) (h' : SameRow q r) : SameRow p r := ⟨h.1.trans h'.1,h.2.trans h'.2⟩

theorem rowcol_ne {F : Type} [Field F] (hn : 2 ≤ n) (m : Bool) (p q : Point n) (hc : p.col (by omega) = q.col (by omega)) (hne : p ≠ q) : ¬ SameRow p q := by
  intro hr
  apply hne
  exact point_injective (F:=F) hn m p q (fun v => congrArg (fun c => x m c v) hc) ((y_eq_iff (F:=F) m p q).mpr hr)

-- If the first two points share a column, a third point on their line
-- has to share that column, provided the first two points are distinct.
theorem dep_of_col12 (hn : 2 ≤ n) (m : Bool) (p q r : Point n)
    (hne : p ≠ q) (hc : p.col (by omega) = q.col (by omega))
    (h : Dep (F:=F) (by omega) m p q r) : r.col (by omega) = q.col (by omega) := by
  by_cases hrc : r.col (by omega) = q.col (by omega)
  · exact hrc
  · exfalso
    obtain ⟨u,v,hv⟩ := prod_nonzero _ _ (x_minus_nonzero (F:=F) (by omega) m _ _ hrc)
      (y_minus_nonzero (F:=F) m p q (rowcol_ne (F:=F) hn m p q hc hne))
    have hz := prod_zero_left (minus (x (F:=F) m (p.col (by omega))) (x m (q.col (by omega))))
      (minus (y m r) (y m q)) (by intro w; simp [minus,hc]; grind) u v
    have hh := h u v
    unfold detC at hh
    rw [hz] at hh
    exact hv (by grind)

-- Dually, if two distinct points share a row, any third point on their
-- line shares that row.
theorem dep_of_row12 (hn : 2 ≤ n) (m : Bool) (p q r : Point n)
    (hne : p ≠ q) (hr : SameRow p q)
    (h : Dep (F:=F) (by omega) m p q r) : SameRow r q := by
  classical
  by_cases hrr : SameRow r q
  · exact hrr
  · exfalso
    have hc : p.col (by omega) ≠ q.col (by omega) := fun hc => rowcol_ne (F:=F) hn m p q hc hne hr
    obtain ⟨u,v,hv⟩ := prod_nonzero _ _ (x_minus_nonzero (F:=F) (by omega) m _ _ hc)
      (y_minus_nonzero (F:=F) m r q hrr)
    have hy := (y_eq_iff (F:=F) m p q).mpr hr
    have hz := prod_zero_right (minus (x (F:=F) m (r.col (by omega))) (x m (q.col (by omega))))
      (minus (y m p) (y m q)) (by intro w; simp [minus,hy]; grind) u v
    have hh := h u v
    unfold detC at hh
    rw [hz] at hh
    exact hv (by grind)


theorem singleton_kind_not_dep (hn : 0 < n) (m : Bool) (p q r : Point n)
    (hpq : p.kind ≠ q.kind) (hpr : p.kind ≠ r.kind)
    (hc : r.col hn ≠ q.col hn) : ¬ Dep (F:=F) hn m p q r := by
  intro h
  obtain ⟨v,hv⟩ := x_minus_nonzero (F:=F) hn m _ _ hc
  let u := Var.offset p.kind
  have hxu1 : x (F:=F) m (p.col hn) u = 0 := x_offset _ _ _
  have hxu2 : x (F:=F) m (q.col hn) u = 0 := x_offset _ _ _
  have hxu3 : x (F:=F) m (r.col hn) u = 0 := x_offset _ _ _
  have hyu1 : y (F:=F) m p u = 1 := by simp [u,y_offset,bit]
  have hyu2 : y (F:=F) m q u = 0 := by simp [u,y_offset,bit,Ne.symm hpq]
  have hyu3 : y (F:=F) m r u = 0 := by simp [u,y_offset,bit,Ne.symm hpr]
  have huv : u ≠ v := by
    intro he; subst v; unfold minus at hv; rw [hxu2,hxu3] at hv; grind
  have hh := h u v
  unfold detC prodCoef minus at hh
  simp [huv,hxu1,hxu2,hxu3,hyu1,hyu2,hyu3] at hh
  unfold minus at hv
  grind

theorem dep_swap23 (hn : 0 < n) (m : Bool) (p q r : Point n) :
    Dep (F:=F) hn m p q r ↔ Dep (F:=F) hn m p r q :=
  (dep_swap12 hn m p q r).trans ((dep_swap13 hn m q p r).trans (dep_swap12 hn m r p q))

-- If three different points have zero formal affine determinant,
-- exactly one of the intended horizontal or vertical incidences occurs.
theorem finite_dep_iff (hn : 2 ≤ n) (m : Bool) (p q r : Point n)
    (hpq : p ≠ q) (hpr : p ≠ r) (hqr : q ≠ r) :
    Dep (F:=F) (by omega) m p q r ↔
    (p.col (by omega) = q.col (by omega) ∧ r.col (by omega) = q.col (by omega)) ∨
    (SameRow p q ∧ SameRow r q) := by
  classical
  constructor
  · intro h
    by_cases hc : p.col (by omega) = q.col (by omega)
    · exact Or.inl ⟨hc,dep_of_col12 hn m p q r hpq hc h⟩
    by_cases hc2 : p.col (by omega) = r.col (by omega)
    · have h' := (dep_swap23 (F:=F) (by omega) m p q r).mp h
      have hc3 := dep_of_col12 hn m p r q hpr hc2 h'
      exact (hc (hc2.trans hc3.symm)).elim
    by_cases hc3 : q.col (by omega) = r.col (by omega)
    · have h' := (dep_swap13 (F:=F) (by omega) m p q r).mp h
      have hh := dep_of_col12 hn m r q p (Ne.symm hqr) hc3.symm h'
      exact (hc hh).elim
    have hk : p.kind = q.kind := by
      by_cases h' : p.kind = q.kind
      · exact h'
      · exfalso
        by_cases h'' : p.kind = r.kind
        · apply singleton_kind_not_dep (F:=F) (by omega) m q p r (Ne.symm h') (by rw [← h'']; exact Ne.symm h') (Ne.symm hc2)
          exact (dep_swap12 (F:=F) (by omega) m p q r).mp h
        · exact singleton_kind_not_dep (F:=F) (by omega) m p q r h' h'' (Ne.symm hc3) h
    have hk2 : p.kind = r.kind := by
      by_cases h' : p.kind = r.kind
      · exact h'
      · exfalso
        apply singleton_kind_not_dep (F:=F) (by omega) m r q p (by rw [← hk]; exact Ne.symm h') (Ne.symm h') hc
        exact (dep_swap13 (F:=F) (by omega) m p q r).mp h
    have hl : p.2 = q.2 ∨ p.2 = r.2 ∨ q.2 = r.2 := by
      cases p.2 <;> cases q.2 <;> cases r.2 <;> simp
    right
    rcases hl with hl | hl | hl
    · have hr : SameRow p q := ⟨hk,hl⟩
      exact ⟨hr,dep_of_row12 hn m p q r hpq hr h⟩
    · have hr : SameRow p r := ⟨hk2,hl⟩
      have hr' := dep_of_row12 hn m p r q hpr hr ((dep_swap23 (F:=F) (by omega) m p q r).mp h)
      exact ⟨sameRow_trans hr (sameRow_symm hr'),sameRow_symm hr'⟩
    · have hr : SameRow r q := ⟨hk2.symm.trans hk,hl.symm⟩
      have hp := dep_of_row12 hn m r q p (Ne.symm hqr) hr ((dep_swap13 (F:=F) (by omega) m p q r).mp h)
      exact ⟨hp,hr⟩
  · rintro (⟨hc,hc'⟩ | ⟨hr,hr'⟩) u v
    · unfold detC
      rw [prod_zero_left _ _ (by intro w; simp [minus,hc]; grind),prod_zero_left _ _ (by intro w; simp [minus,hc']; grind)]
      grind
    · unfold detC
      have h := (y_eq_iff (F:=F) m p q).mpr hr
      have h' := (y_eq_iff (F:=F) m r q).mpr hr'
      rw [prod_zero_right _ _ (by intro w; simp [minus,h']; grind),prod_zero_right _ _ (by intro w; simp [minus,h]; grind)]
      grind


-- The arbitrary-representation direction does not assume the generic
-- coefficient formula. Use arbitrary coordinates satisfying the incidences.
abbrev Vec3 (F : Type) := F × F × F

def det3 (p q r : Vec3 F) : F :=
    p.1*(q.2.1*r.2.2-q.2.2*r.2.1) - p.2.1*(q.1*r.2.2-q.2.2*r.1) + p.2.2*(q.1*r.2.1-q.2.1*r.1)

def affine (x y : F) : Vec3 F := (x,y,1)
def H : Vec3 F := (1,0,0)
def V : Vec3 F := (0,1,0)
def D : Vec3 F := (1,1,0)

theorem H_det (x y x' y' : F) : det3 H (affine x y) (affine x' y') = y-y' := by unfold det3 H affine; grind
theorem V_det (x y x' y' : F) : det3 V (affine x y) (affine x' y') = x'-x := by unfold det3 V affine; grind
theorem D_det (x y x' y' : F) : det3 D (affine x y) (affine x' y') = (y-x)-(y'-x') := by unfold det3 D affine; grind

def pointAt (hn : 0 < n) (X : Col n → F) (Y : Kind n → Bool → F) (p : Point n) : Vec3 F :=
    affine (X (p.col hn)) (Y p.kind p.2)

def edgeDet (hn : 0 < n) (X : Col n → F) (Y : Kind n → Bool → F) (e : Edge n) : F :=
  det3 D (pointAt hn X Y (e,true)) (pointAt hn X Y (e,false))

def rowLen (Y : Kind n → Bool → F) (k : Kind n) : F := Y k true - Y k false

theorem edgeDet_eq (hn : 0 < n) (X : Col n → F) (Y : Kind n → Bool → F) (e : Edge n) :
    edgeDet hn X Y e = rowLen Y e.kind - (X (e.col hn true) - X (e.col hn false)) := by
  unfold edgeDet pointAt
  rw [D_det]
  simp [Point.col,Point.kind,rowLen]
  grind

theorem telescope (a b : F) (U W : Nat → F) (n : Nat)
    (h : ∀ i, i < n → U (i+1) + W (i+1) = U i + W i + (a-b)) :
    U n + W n = U 0 + W 0 + (n : F)*(a-b) := by
  induction n with
  | zero => simp [Semiring.natCast_zero]; grind
  | succ n ih =>
    have hp := ih (fun i hi => h i (by omega))
    have hs := h n (by omega)
    rw [Semiring.natCast_succ]
    grind

-- A and B have N edges each, plus N positive and N negative slack edges.
-- All the listed collinearities are forced in every representation.
theorem arbitrary_representation_obstruction (hn : 0 < n) (X : Col n → F) (Y : Kind n → Bool → F)
    (h : ∀ e : Edge n, e ≠ .testB → edgeDet hn X Y e = 0)
    (hB : edgeDet hn X Y .testB ≠ 0) : (n : F) = 0 := by
  let a := rowLen Y .A
  let b := rowLen Y .B
  let U : Nat → F := fun i => if hi : i < n then X (.U ⟨i,hi⟩ false) else X (.W (first hn) false)
  let W : Nat → F := fun i => if hi : i < n then X (.W ⟨i,hi⟩ false) else X (.U (first hn) false)
  have huv : U n = W 0 := by simp [U,W,hn,first]
  have hvu : W n = U 0 := by simp [U,W,hn,first]
  have hstep : ∀ i, i < n → U (i+1) + W (i+1) = U i + W i + (a-b) := by
    intro i hi
    let j : Fin n := ⟨i,hi⟩
    have hA := h (.A j) (by intro h; cases h)
    have hB := h (.B j) (by intro h; cases h)
    have hs := h (.sp j) (by intro h; cases h)
    have ht := h (.sm j) (by intro h; cases h)
    rw [edgeDet_eq] at hA hB hs ht
    simp only [Edge.col,Edge.kind, Bool.not_true, Bool.not_false] at hA hB hs ht
    have hU : U i = X (.U j false) := by simp [U,hi,j]
    have hW : W i = X (.W j false) := by simp [W,hi,j]
    have hU' : U (i+1) = X (nextU hn j) := by by_cases h : i+1<n <;> simp [U,nextU,j,h]
    have hW' : W (i+1) = X (nextW hn j) := by by_cases h : i+1<n <;> simp [W,nextW,j,h]
    rw [hU,hW,hU',hW']
    dsimp [a,b]
    grind
  have hsum := telescope a b U W n hstep
  rw [huv,hvu] at hsum
  have hAt := h .testA (by intro h; cases h)
  rw [edgeDet_eq] at hAt hB
  simp only [Edge.col,Edge.kind] at hAt hB
  have hab : a ≠ b := by dsimp [a,b]; grind
  grind

theorem characteristic_obstruction (p : Nat) [IsCharP F p] (hn : 0 < n)
    (X : Col n → F) (Y : Kind n → Bool → F)
    (h : ∀ e : Edge n, e ≠ .testB → edgeDet hn X Y e = 0)
    (hB : edgeDet hn X Y .testB ≠ 0) : n % p = 0 ∧ p ≠ 0 := by
  have hz := arbitrary_representation_obstruction hn X Y h hB
  have hp := (IsCharP.natCast_eq_zero_iff p n).mp hz
  exact ⟨hp,fun h => by subst p; simp at hp; omega⟩


inductive Elem (n : Nat) where
  | H | V | D | pt (p : Point n)
  deriving DecidableEq

-- The intended incidences, stated combinatorially, do not depend on the field.
def DepLine (hn : 0 < n) (merged : Bool) (a b c : Elem n) : Prop :=
  match a,b,c with
  | .pt p, .pt q, .pt r =>
      (p.col hn = q.col hn ∧ r.col hn = q.col hn) ∨ (SameRow p q ∧ SameRow r q)
  | .H, .pt p, .pt q | .pt p, .H, .pt q | .pt p, .pt q, .H => SameRow p q
  | .V, .pt p, .pt q | .pt p, .V, .pt q | .pt p, .pt q, .V => p.col hn = q.col hn
  | .D, .pt p, .pt q | .pt p, .D, .pt q | .pt p, .pt q, .D =>
      p.1 = q.1 ∧ (p.1 ≠ .testB ∨ merged = true)
  | .H,.V,.D | .V,.D,.H | .D,.H,.V | .D,.V,.H | .H,.D,.V | .V,.H,.D => True
  | _,_,_ => False

def TestLine (a b c : Elem n) : Prop :=
  match a,b,c with
  | .D, .pt p, .pt q | .pt p, .D, .pt q | .pt p, .pt q, .D =>
      p.1 = .testB ∧ q.1 = .testB
  | _,_,_ => False

-- On distinct triples, the only change between the two field-independent
-- incidence patterns is the test line (the circuit-hyperplane).
theorem relaxation_pattern (hn : 0 < n) (a b c : Elem n) :
    DepLine hn true a b c ↔ DepLine hn false a b c ∨ TestLine a b c := by
  cases a <;> cases b <;> cases c <;> simp [DepLine,TestLine] <;> grind

theorem test_line_unique (hn : 0 < n) (p : Point n)
    (h : DepLine hn true .D (.pt (.testB,false)) (.pt p)) : p.1 = .testB := by
  exact h.1.symm

-- The abstract coefficient test, as opposed to the desired combinatorial test.
def DepCoeff (hn : 0 < n) (m : Bool) (a b c : Elem n) : Prop :=
  match a,b,c with
  | .pt p,.pt q,.pt r => Dep (F:=F) hn m p q r
  | .H,.pt p,.pt q | .pt p,.H,.pt q | .pt p,.pt q,.H => ∀ v, y (F:=F) m p v = y m q v
  | .V,.pt p,.pt q | .pt p,.V,.pt q | .pt p,.pt q,.V => ∀ v, x (F:=F) m (p.col hn) v = x m (q.col hn) v
  | .D,.pt p,.pt q | .pt p,.D,.pt q | .pt p,.pt q,.D => Diag (F:=F) hn m p q
  | .H,.V,.D | .V,.D,.H | .D,.H,.V | .D,.V,.H | .H,.D,.V | .V,.H,.D => True
  | _,_,_ => False

theorem coefficient_classification (hn : 2 ≤ n) (m : Bool) (hc : Closed (F:=F) n m)
    (a b c : Elem n) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    DepCoeff (F:=F) (by omega) m a b c ↔ DepLine (by omega) m a b c := by
  cases a <;> cases b <;> cases c <;> try contradiction
  all_goals
    simp only [DepCoeff,DepLine]
    try rfl
    try (apply y_eq_iff)
    try (constructor; intro hh; exact x_injective (by omega) m _ _ hh; intro hh v; rw [hh])
    try (rw [diag_iff hn m hc]; grind)
    try (apply finite_dep_iff hn m <;> intro hh <;> subst_vars <;> contradiction)

-- The theorem relating arbitrary fields is obtained by comparing these
-- coefficient classifications, not by comparing integer determinants mod p.
theorem exactly_one_relaxed_triple {n : Nat} {K : Type} [Field K] (hn : 2 ≤ n) (hc : (n : F) = 0)
    (a b c : Elem n) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    DepCoeff (F:=K) (by omega) true a b c ↔
      DepCoeff (F:=F) (by omega) false a b c ∨ TestLine a b c := by
  rw [coefficient_classification hn true (Or.inl rfl) a b c hab hac hbc,
      coefficient_classification hn false (Or.inr hc) a b c hab hac hbc]
  exact relaxation_pattern (by omega) a b c

end Morales

#print axioms Morales.coefficient_classification
#print axioms Morales.exactly_one_relaxed_triple
#print axioms Morales.characteristic_obstruction
