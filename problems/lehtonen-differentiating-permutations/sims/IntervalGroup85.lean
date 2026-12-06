import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace IntervalGroup85

structure Perm (n : Nat) where
  f : Fin n → Fin n
  g : Fin n → Fin n
  fg : ∀ x, f (g x) = x
  gf : ∀ x, g (f x) = x

namespace Perm

def one (n : Nat) : Perm n := ⟨id,id,fun _ => rfl,fun _ => rfl⟩

def mul {n : Nat} (p q : Perm n) : Perm n where
  f x := p.f (q.f x)
  g x := q.g (p.g x)
  fg x := by rw [q.fg,p.fg]
  gf x := by rw [p.gf,q.gf]

def inv {n : Nat} (p : Perm n) : Perm n := ⟨p.g,p.f,p.gf,p.fg⟩

theorem ext {n : Nat} {p q : Perm n} (h : ∀ x, p.f x = q.f x) : p = q := by
  have hf : p.f = q.f := funext h
  have hg : p.g = q.g := by
    funext x
    calc
      p.g x = p.g (q.f (q.g x)) := by rw [q.fg]
      _ = p.g (p.f (q.g x)) := by rw [h]
      _ = q.g x := p.gf _
  cases p
  cases q
  simp_all

-- Literal interval cycle, implemented on the same rank domain as the source.
def up (a b x : Nat) : Nat :=
  if x = b then a else if a ≤ x ∧ x < b then x+1 else x

def down (a b x : Nat) : Nat :=
  if x = a then b else if a < x ∧ x ≤ b then x-1 else x

theorem up_down {a b : Nat} (h : a ≤ b) (x : Nat) : up a b (down a b x) = x := by
  by_cases hx : x = a
  · subst x
    simp [down,up]
  · by_cases hm : a < x ∧ x ≤ b
    · have hnot : x-1 ≠ b := by omega
      have hm' : a ≤ x-1 ∧ x-1 < b := by omega
      simp [down,up,hx,hm,hnot,hm']
      omega
    · have hnot : x ≠ b := by omega
      have hm' : ¬ (a ≤ x ∧ x < b) := by omega
      simp [down,up,hx,hm,hnot,hm']

theorem down_up {a b : Nat} (h : a ≤ b) (x : Nat) : down a b (up a b x) = x := by
  by_cases hx : x = b
  · subst x
    simp [down,up]
  · by_cases hm : a ≤ x ∧ x < b
    · have hnot : x+1 ≠ a := by omega
      have hm' : a < x+1 ∧ x+1 ≤ b := by omega
      simp [down,up,hx,hm,hnot,hm']
    · have hnot : x ≠ a := by omega
      have hm' : ¬ (a < x ∧ x ≤ b) := by omega
      simp [down,up,hx,hm,hnot,hm']

theorem up_bound {n a b x : Nat} (h : a ≤ b) (hb : b < n) (hx : x < n) : up a b x < n := by
  unfold up
  split <;> (try split) <;> omega

theorem down_bound {n a b x : Nat} (_h : a ≤ b) (hb : b < n) (hx : x < n) : down a b x < n := by
  unfold down
  split <;> (try split) <;> omega

def cycle (n a b : Nat) : Perm n :=
  if h : a ≤ b ∧ b < n then
    { f := fun x => ⟨up a b x.val, up_bound h.1 h.2 x.isLt⟩
      g := fun x => ⟨down a b x.val, down_bound h.1 h.2 x.isLt⟩
      fg := fun x => Fin.ext (up_down h.1 x.val)
      gf := fun x => Fin.ext (down_up h.1 x.val) }
  else one n

end Perm

-- This is the least subgroup: membership is an actual inductive derivation.
inductive Generated {n : Nat} (gs : List (Perm n)) : Perm n → Prop
  | gen (p) : p ∈ gs → Generated gs p
  | one : Generated gs (Perm.one n)
  | mul {p q} : Generated gs p → Generated gs q → Generated gs (Perm.mul p q)
  | inv {p} : Generated gs p → Generated gs (Perm.inv p)

inductive Expr where
  | one
  | gen (i : Nat)
  | mul (x y : Expr)
  | inv (x : Expr)
  deriving Repr

def Expr.eval {n : Nat} (gs : List (Perm n)) : Expr → Perm n
  | .one => Perm.one n
  | .gen i => gs[i]?.getD (Perm.one n)
  | .mul x y => Perm.mul (x.eval gs) (y.eval gs)
  | .inv x => Perm.inv (x.eval gs)

theorem Expr.eval_generated {n : Nat} (gs : List (Perm n)) (e : Expr) :
    Generated gs (e.eval gs) := by
  induction e with
  | one => exact Generated.one
  | gen i =>
    unfold Expr.eval
    cases h : gs[i]? with
    | none => exact Generated.one
    | some p =>
      simp only [Option.getD_some]
      apply Generated.gen
      exact List.mem_of_getElem? h
  | mul x y hx hy => exact Generated.mul hx hy
  | inv x hx => exact Generated.inv hx

def Expr.conj (g p : Expr) : Expr := .mul (.mul g p) (.inv g)
def Expr.comm (p q : Expr) : Expr := .mul (.mul (.mul p q) (.inv p)) (.inv q)

def eqCheck {n : Nat} (p q : Perm n) : Bool := decide (∀ i : Fin n, p.f i = q.f i)

theorem eqCheck_sound {n : Nat} {p q : Perm n} (h : eqCheck p q = true) : p = q :=
  Perm.ext (of_decide_eq_true h)

-- A positive conjugating word, applied from left to right as successive conjugations.
def conjugateWord (w : List Nat) (p : Expr) : Expr :=
  w.foldl (fun x i => Expr.conj (.gen i) x) p

structure Crossing where
  a : Nat
  b : Nat
  t : Nat
  deriving DecidableEq, Repr

def Crossing.n (c : Crossing) : Nat := c.a + c.b - c.t

def Crossing.gs (c : Crossing) : List (Perm c.n) :=
  [Perm.cycle c.n 0 (c.a-1), Perm.cycle c.n (c.a-c.t) (c.n-1)]

-- 0,1 select the corresponding generator; 2 selects [A,B]; 3 selects
-- [[A,B], w[A,B]w^{-1}], using the displayed conjugation word.
def seedExpr (kind : Nat) (w : List Nat) : Expr :=
  let d := Expr.comm (.gen 0) (.gen 1)
  if kind < 2 then .gen kind else if kind = 2 then d
  else Expr.comm d (conjugateWord w d)

structure Cert where
  c : Crossing
  seedKind : Nat
  seedWord : List Nat
  targets : List (Bool × List Nat)
  deriving Repr

def Cert.targetExpr (r : Cert) (j : Nat) : Expr :=
  let p := seedExpr r.seedKind r.seedWord
  let (reverse,w) := r.targets[j]?.getD (false, [])
  conjugateWord w (if reverse then Expr.inv p else p)

def Cert.check (r : Cert) : Bool :=
  (List.range (r.c.n-2)).all fun j =>
    eqCheck ((r.targetExpr j).eval r.c.gs) (Perm.cycle r.c.n j (j+2))

theorem Cert.sound (r : Cert) (h : r.check = true) (j : Nat) (hj : j+2 < r.c.n) :
    Generated r.c.gs (Perm.cycle r.c.n j (j+2)) := by
  have H := List.all_eq_true.mp h j (List.mem_range.mpr (by omega))
  have he := eqCheck_sound H
  rw [← he]
  exact Expr.eval_generated _ _

def certs : List Cert := [
  ⟨⟨2,2,1⟩,2,[],[(true,[])]⟩,
  ⟨⟨2,3,1⟩,1,[],[(false,[0,1,1]),(false,[])]⟩,
  ⟨⟨2,4,1⟩,2,[],[(true,[]),(true,[1,0]),(true,[1,0,1])]⟩,
  ⟨⟨2,5,1⟩,2,[],[(true,[]),(true,[1,0]),(true,[1,0,1]),(true,[1,0,1,1])]⟩,
  ⟨⟨2,6,1⟩,2,[],[(true,[]),(true,[1,0]),(true,[1,0,1]),(true,[1,0,1,1]),(true,[1,0,1,1,1])]⟩,
  ⟨⟨2,7,1⟩,2,[],[(true,[]),(true,[1,0]),(true,[1,0,1]),(true,[1,0,1,1]),(true,[1,0,1,1,1]),(true,[1,0,1,1,1,1])]⟩,
  ⟨⟨3,2,1⟩,0,[],[(false,[]),(false,[1,0])]⟩,
  ⟨⟨3,3,1⟩,0,[],[(false,[]),(false,[1,0]),(false,[1,0,1,0])]⟩,
  ⟨⟨3,3,2⟩,0,[],[(false,[]),(true,[1,0,0])]⟩,
  ⟨⟨3,4,1⟩,0,[],[(false,[]),(false,[1,0]),(false,[1,0,1,0]),(false,[1,0,1,0,1])]⟩,
  ⟨⟨3,4,2⟩,0,[],[(false,[]),(true,[1,0,0]),(false,[1,1,0,0])]⟩,
  ⟨⟨3,5,1⟩,0,[],[(false,[]),(false,[1,0]),(false,[1,0,1,0]),(false,[1,0,1,0,1]),(false,[1,0,1,0,1,1])]⟩,
  ⟨⟨3,5,2⟩,0,[],[(false,[]),(true,[1,0,0]),(false,[1,1,0,0]),(false,[1,1,0,0,1])]⟩,
  ⟨⟨3,6,1⟩,0,[],[(false,[]),(false,[1,0]),(false,[1,0,1,0]),(false,[1,0,1,0,1]),(false,[1,0,1,0,1,1]),(false,[1,0,1,0,1,1,1])]⟩,
  ⟨⟨3,6,2⟩,0,[],[(false,[]),(true,[1,0,0]),(false,[1,1,0,0]),(false,[1,1,0,0,1]),(false,[1,1,0,0,1,1])]⟩,
  ⟨⟨3,7,1⟩,0,[],[(false,[]),(false,[1,0]),(false,[1,0,1,0]),(false,[1,0,1,0,1]),(false,[1,0,1,0,1,1]),(false,[1,0,1,0,1,1,1]),(false,[1,0,1,0,1,1,1,1])]⟩,
  ⟨⟨3,7,2⟩,0,[],[(false,[]),(true,[1,0,0]),(false,[1,1,0,0]),(false,[1,1,0,0,1]),(false,[1,1,0,0,1,1]),(false,[1,1,0,0,1,1,1])]⟩,
  ⟨⟨4,2,1⟩,2,[],[(false,[0,1,0]),(false,[0,0,1]),(false,[0,0,0])]⟩,
  ⟨⟨4,3,1⟩,1,[],[(false,[0,1,0,1,0]),(false,[0,1,0,0,1]),(false,[0,0,0,1,1]),(false,[])]⟩,
  ⟨⟨4,3,2⟩,1,[],[(false,[0,0,1]),(false,[0,0,1,0]),(false,[])]⟩,
  ⟨⟨4,4,1⟩,2,[],[(false,[0,1,1,1,0]),(false,[0,0,1,1,1]),(false,[0,0,0]),(true,[1,0,0,0]),(true,[1,0,0,0,1])]⟩,
  ⟨⟨4,4,3⟩,3,[0,1],[(false,[0,1]),(false,[0,1,0]),(true,[0,0,0])]⟩,
  ⟨⟨4,5,1⟩,2,[],[(false,[0,1,1,1,1,0]),(false,[0,0,1,1,1,1]),(false,[0,0,0]),(true,[1,0,0,0]),(true,[1,0,0,0,1]),(true,[1,0,0,0,1,1])]⟩,
  ⟨⟨4,5,2⟩,3,[0,1,1],[(false,[1,1,1,0,0]),(false,[0,1,1,1]),(false,[0,1,0,1,1]),(false,[0,0,0]),(false,[0,0,0,1])]⟩,
  ⟨⟨4,6,1⟩,2,[],[(false,[0,1,1,1,1,1,0]),(false,[0,0,1,1,1,1,1]),(false,[0,0,0]),(true,[1,0,0,0]),(true,[1,0,0,0,1]),(true,[1,0,0,0,1,1]),(true,[1,0,0,0,1,1,1])]⟩,
  ⟨⟨4,6,2⟩,3,[0,1,1],[(false,[1,1,1,1,0,0]),(false,[0,1,1,1,1]),(false,[0,1,1,0,1,1]),(false,[0,0,0]),(false,[0,0,0,1]),(false,[0,0,0,1,1])]⟩,
  ⟨⟨4,6,3⟩,3,[0,1,1],[(true,[1,1,1]),(false,[1,1,0,1]),(false,[1,1,0,1,1]),(true,[0,0,0]),(true,[0,0,0,1])]⟩,
  ⟨⟨4,7,1⟩,2,[],[(false,[0,1,1,1,1,1,1,0]),(false,[0,0,1,1,1,1,1,1]),(false,[0,0,0]),(true,[1,0,0,0]),(true,[1,0,0,0,1]),(true,[1,0,0,0,1,1]),(true,[1,0,0,0,1,1,1]),(true,[1,0,0,0,1,1,1,1])]⟩,
  ⟨⟨4,7,2⟩,3,[0,1,1],[(false,[1,1,1,1,1,0,0]),(false,[0,1,1,1,1,1]),(false,[0,1,1,1,0,1,1]),(false,[0,0,0]),(false,[0,0,0,1]),(false,[0,0,0,1,1]),(false,[0,0,0,1,1,1])]⟩,
  ⟨⟨4,7,3⟩,3,[0,1,1],[(true,[1,1,1,1]),(false,[1,1,1,0,1]),(false,[1,1,1,0,1,1]),(true,[0,0,0]),(true,[0,0,0,1]),(true,[0,0,0,1,1])]⟩,
  ⟨⟨5,2,1⟩,2,[],[(false,[0,1,0]),(false,[0,1,0,0]),(false,[0,0,0,1]),(false,[0,0,0,0])]⟩,
  ⟨⟨5,3,1⟩,1,[],[(false,[0,1,0,1,0]),(false,[0,1,0,1,0,0]),(false,[0,1,0,0,0,1]),(false,[0,0,0,0,1,1]),(false,[])]⟩,
  ⟨⟨5,3,2⟩,1,[],[(false,[0,0,1,1,0]),(false,[0,0,0,1]),(false,[0,0,0,1,0]),(false,[])]⟩,
  ⟨⟨5,4,1⟩,2,[],[(false,[0,1,1,1,0]),(false,[0,1,1,1,0,0]),(false,[0,0,0,1,1,1]),(false,[0,0,0,0]),(true,[1,0,0,0,0]),(true,[1,0,0,0,0,1])]⟩,
  ⟨⟨5,4,2⟩,3,[0,0,1],[(true,[1,1,1,0]),(true,[0,1,1]),(false,[0,1,0,1]),(true,[0,0,0]),(true,[0,0,0,1])]⟩,
  ⟨⟨5,5,1⟩,2,[],[(false,[0,1,1,1,1,0]),(false,[0,1,1,1,1,0,0]),(false,[0,0,0,1,1,1,1]),(false,[0,0,0,0]),(true,[1,0,0,0,0]),(true,[1,0,0,0,0,1]),(true,[1,0,0,0,0,1,1])]⟩,
  ⟨⟨5,5,2⟩,3,[0,0,1],[(true,[1,1,1,1,0]),(true,[0,1,1,1]),(false,[0,1,1,0,1]),(true,[0,0,0]),(true,[0,0,0,1]),(true,[0,0,0,1,1])]⟩,
  ⟨⟨5,5,3⟩,3,[0,1],[(true,[0,1,1]),(false,[0,1,0,1]),(false,[0,1,0,1,0]),(true,[0,0,0,0]),(false,[1,0,0,0,0])]⟩,
  ⟨⟨5,5,4⟩,3,[0,0,0,1],[(false,[0,1,0,0]),(false,[0,1,0,0,0]),(false,[0,1,0,0,0,0]),(false,[1,0])]⟩,
  ⟨⟨5,6,1⟩,2,[],[(false,[0,1,1,1,1,1,0]),(false,[0,1,1,1,1,1,0,0]),(false,[0,0,0,1,1,1,1,1]),(false,[0,0,0,0]),(true,[1,0,0,0,0]),(true,[1,0,0,0,0,1]),(true,[1,0,0,0,0,1,1]),(true,[1,0,0,0,0,1,1,1])]⟩,
  ⟨⟨5,6,2⟩,3,[0,0,1],[(true,[1,1,1,1,1,0]),(true,[0,1,1,1,1]),(false,[0,1,1,1,0,1]),(true,[0,0,0]),(true,[0,0,0,1]),(true,[0,0,0,1,1]),(true,[0,0,0,1,1,1])]⟩,
  ⟨⟨5,6,3⟩,3,[0,1],[(true,[0,1,1,1]),(false,[0,1,1,0,1]),(false,[0,1,1,0,1,0]),(true,[0,0,0,0]),(false,[1,0,0,0,0]),(false,[1,0,0,0,0,1])]⟩,
  ⟨⟨5,6,4⟩,3,[0,1],[(false,[0,0,0,0,1]),(true,[1]),(true,[1,0]),(true,[1,0,1]),(true,[1,0,1,1])]⟩,
  ⟨⟨5,7,1⟩,2,[],[(false,[0,1,1,1,1,1,1,0]),(false,[0,1,1,1,1,1,1,0,0]),(false,[0,0,0,1,1,1,1,1,1]),(false,[0,0,0,0]),(true,[1,0,0,0,0]),(true,[1,0,0,0,0,1]),(true,[1,0,0,0,0,1,1]),(true,[1,0,0,0,0,1,1,1]),(true,[1,0,0,0,0,1,1,1,1])]⟩,
  ⟨⟨5,7,2⟩,3,[0,0,1],[(true,[1,1,1,1,1,1,0]),(true,[0,1,1,1,1,1]),(false,[0,1,1,1,1,0,1]),(true,[0,0,0]),(true,[0,0,0,1]),(true,[0,0,0,1,1]),(true,[0,0,0,1,1,1]),(true,[0,0,0,1,1,1,1])]⟩,
  ⟨⟨5,7,3⟩,3,[0,1],[(true,[0,1,1,1,1]),(false,[0,1,1,1,0,1]),(false,[0,1,1,1,0,1,0]),(true,[0,0,0,0]),(false,[1,0,0,0,0]),(false,[1,0,0,0,0,1]),(false,[1,0,0,0,0,1,1])]⟩,
  ⟨⟨5,7,4⟩,3,[0,1],[(false,[0,1,0,0,1]),(false,[0,1,0,0,1,0]),(false,[0,1,0,0,1,0,0]),(true,[0,1,0,1,0,0,0]),(true,[1,1,1,1,0]),(true,[1,1,1,1,0,1])]⟩,
  ⟨⟨6,2,1⟩,2,[],[(false,[0,1,0]),(false,[0,1,0,0]),(false,[0,1,0,0,0]),(false,[0,0,0,0,1]),(false,[0,0,0,0,0])]⟩,
  ⟨⟨6,3,1⟩,1,[],[(false,[0,1,0,1,0]),(false,[0,1,0,1,0,0]),(false,[0,1,0,1,0,0,0]),(false,[0,1,0,0,0,0,1]),(false,[0,0,0,0,0,1,1]),(false,[])]⟩,
  ⟨⟨6,3,2⟩,1,[],[(false,[0,0,1,1,0]),(false,[0,0,1,1,0,0]),(false,[0,0,0,0,1]),(false,[0,0,0,0,1,0]),(false,[])]⟩,
  ⟨⟨6,4,1⟩,2,[],[(false,[0,1,1,1,0]),(false,[0,1,1,1,0,0]),(false,[0,1,1,1,0,0,0]),(false,[0,0,0,0,1,1,1]),(false,[0,0,0,0,0]),(true,[1,0,0,0,0,0]),(true,[1,0,0,0,0,0,1])]⟩,
  ⟨⟨6,4,2⟩,3,[0,0,0],[(false,[1,1,1,0,1,0]),(false,[1,1,1,0,1,0,0]),(false,[1,1,1,0,1,0,0,0]),(false,[0,0,1,0,1,1]),(false,[0,0,1,0,0,1,1]),(false,[0,0,1,0,0,0])]⟩,
  ⟨⟨6,4,3⟩,3,[0,0,1],[(false,[0,0,0,0]),(false,[0,0,0,0,0]),(false,[]),(false,[0]),(false,[0,1])]⟩,
  ⟨⟨6,5,1⟩,2,[],[(false,[0,1,1,1,1,0]),(false,[0,1,1,1,1,0,0]),(false,[0,1,1,1,1,0,0,0]),(false,[0,0,0,0,1,1,1,1]),(false,[0,0,0,0,0]),(true,[1,0,0,0,0,0]),(true,[1,0,0,0,0,0,1]),(true,[1,0,0,0,0,0,1,1])]⟩,
  ⟨⟨6,5,2⟩,3,[0,0,0],[(false,[1,1,1,1,0,1,0]),(false,[1,1,1,1,0,1,0,0]),(false,[1,1,1,1,0,1,0,0,0]),(false,[0,0,1,0,1,1,1]),(false,[0,0,1,0,1,0,1,1]),(false,[0,0,1,0,0,0]),(false,[0,0,1,0,0,0,1])]⟩,
  ⟨⟨6,5,3⟩,3,[0,1],[(false,[1,1,1,1,0,0]),(true,[0,0,1,1]),(false,[0,0,1,0,1]),(false,[0,0,1,0,1,0]),(true,[0,0,0,0,0]),(false,[1,0,0,0,0,0])]⟩,
  ⟨⟨6,5,4⟩,3,[0,1],[(false,[0,0,0,0,0]),(false,[]),(false,[0]),(false,[0,0]),(false,[0,0,1])]⟩,
  ⟨⟨6,6,1⟩,2,[],[(false,[0,1,1,1,1,1,0]),(false,[0,1,1,1,1,1,0,0]),(false,[0,1,1,1,1,1,0,0,0]),(false,[0,0,0,0,1,1,1,1,1]),(false,[0,0,0,0,0]),(true,[1,0,0,0,0,0]),(true,[1,0,0,0,0,0,1]),(true,[1,0,0,0,0,0,1,1]),(true,[1,0,0,0,0,0,1,1,1])]⟩,
  ⟨⟨6,6,2⟩,3,[0,0,0],[(false,[1,1,1,1,1,0,1,0]),(false,[1,1,1,1,1,0,1,0,0]),(false,[1,1,1,1,1,0,1,0,0,0]),(false,[0,0,1,0,1,1,1,1]),(false,[0,0,1,0,1,1,0,1,1]),(false,[0,0,1,0,0,0]),(false,[0,0,1,0,0,0,1]),(false,[0,0,1,0,0,0,1,1])]⟩,
  ⟨⟨6,6,3⟩,3,[0,1],[(false,[1,1,1,1,1,0,0]),(true,[0,0,1,1,1]),(false,[0,0,1,1,0,1]),(false,[0,0,1,1,0,1,0]),(true,[0,0,0,0,0]),(false,[1,0,0,0,0,0]),(false,[1,0,0,0,0,0,1])]⟩,
  ⟨⟨6,6,4⟩,3,[0,0,0,0,1],[(true,[1,1]),(false,[1,0,1]),(false,[1,0,1,0]),(false,[1,0,1,0,0]),(true,[0,0,0,0]),(true,[0,0,0,0,1])]⟩,
  ⟨⟨6,6,5⟩,3,[0,0,0],[(false,[0,1,0,1,1,0,0]),(false,[0,1,0,1,1,0,0,0]),(false,[0,1,0,1,1,0,0,0,0]),(false,[0,1,0,1,1,0,0,0,0,0]),(false,[0,1,1,0,0])]⟩,
  ⟨⟨6,7,1⟩,2,[],[(false,[0,1,1,1,1,1,1,0]),(false,[0,1,1,1,1,1,1,0,0]),(false,[0,1,1,1,1,1,1,0,0,0]),(false,[0,0,0,0,1,1,1,1,1,1]),(false,[0,0,0,0,0]),(true,[1,0,0,0,0,0]),(true,[1,0,0,0,0,0,1]),(true,[1,0,0,0,0,0,1,1]),(true,[1,0,0,0,0,0,1,1,1]),(true,[1,0,0,0,0,0,1,1,1,1])]⟩,
  ⟨⟨6,7,2⟩,3,[0,0,0],[(false,[1,1,1,1,1,1,0,1,0]),(false,[1,1,1,1,1,1,0,1,0,0]),(false,[1,1,1,1,1,1,0,1,0,0,0]),(false,[0,0,1,0,1,1,1,1,1]),(false,[0,0,1,0,1,1,1,0,1,1]),(false,[0,0,1,0,0,0]),(false,[0,0,1,0,0,0,1]),(false,[0,0,1,0,0,0,1,1]),(false,[0,0,1,0,0,0,1,1,1])]⟩,
  ⟨⟨6,7,3⟩,3,[0,1],[(false,[1,1,1,1,1,1,0,0]),(true,[0,0,1,1,1,1]),(false,[0,0,1,1,1,0,1]),(false,[0,0,1,1,1,0,1,0]),(true,[0,0,0,0,0]),(false,[1,0,0,0,0,0]),(false,[1,0,0,0,0,0,1]),(false,[1,0,0,0,0,0,1,1])]⟩,
  ⟨⟨6,7,4⟩,3,[1,1],[(false,[1,1,1,1,0,1,0]),(false,[1,1,1,1,0,1,0,0]),(false,[1,1,1,1,0,1,0,0,0]),(false,[1,1,1,1,0,1,0,0,0,0]),(false,[0,1,1,1,0,1,0]),(false,[0,0,1,1,1,1,1,0]),(false,[0,0,1,1,1,1,1,0,1])]⟩,
  ⟨⟨6,7,5⟩,3,[0,1],[(false,[0,0,0,0,0,1]),(true,[1]),(true,[1,0]),(true,[1,0,0]),(true,[1,0,0,1]),(true,[1,0,0,1,1])]⟩,
  ⟨⟨7,2,1⟩,2,[],[(false,[0,1,0]),(false,[0,1,0,0]),(false,[0,1,0,0,0]),(false,[0,1,0,0,0,0]),(false,[0,0,0,0,0,1]),(false,[0,0,0,0,0,0])]⟩,
  ⟨⟨7,3,1⟩,1,[],[(false,[0,1,0,1,0]),(false,[0,1,0,1,0,0]),(false,[0,1,0,1,0,0,0]),(false,[0,1,0,1,0,0,0,0]),(false,[0,1,0,0,0,0,0,1]),(false,[0,0,0,0,0,0,1,1]),(false,[])]⟩,
  ⟨⟨7,3,2⟩,1,[],[(false,[0,0,1,1,0]),(false,[0,0,1,1,0,0]),(false,[0,0,1,1,0,0,0]),(false,[0,0,0,0,0,1]),(false,[0,0,0,0,0,1,0]),(false,[])]⟩,
  ⟨⟨7,4,1⟩,2,[],[(false,[0,1,1,1,0]),(false,[0,1,1,1,0,0]),(false,[0,1,1,1,0,0,0]),(false,[0,1,1,1,0,0,0,0]),(false,[0,0,0,0,0,1,1,1]),(false,[0,0,0,0,0,0]),(true,[1,0,0,0,0,0,0]),(true,[1,0,0,0,0,0,0,1])]⟩,
  ⟨⟨7,4,2⟩,3,[0,0,0],[(false,[0,0,0,1,0,1,1,0,0,0]),(false,[0,0,0,1,0,1,1,0,0,0,0]),(false,[0,0,0,1,0,1,1,0,0,0,0,0]),(false,[1,1,1,0,0,0,1,0,1,1]),(false,[0,0,0,1,0,1,1]),(false,[0,0,0,1,0,0,1,1]),(false,[0,0,0,1,0,0,0])]⟩,
  ⟨⟨7,4,3⟩,3,[0,0,1],[(false,[0,0,0,1,0]),(false,[0,0,0,1,0,0]),(false,[0,0,0,0,1,0,1]),(false,[0,1,1,1]),(false,[0,1,1,1,0]),(true,[0,1,1,0,0])]⟩,
  ⟨⟨7,5,1⟩,2,[],[(false,[0,1,1,1,1,0]),(false,[0,1,1,1,1,0,0]),(false,[0,1,1,1,1,0,0,0]),(false,[0,1,1,1,1,0,0,0,0]),(false,[0,0,0,0,0,1,1,1,1]),(false,[0,0,0,0,0,0]),(true,[1,0,0,0,0,0,0]),(true,[1,0,0,0,0,0,0,1]),(true,[1,0,0,0,0,0,0,1,1])]⟩,
  ⟨⟨7,5,2⟩,3,[0,0,0],[(false,[0,0,0,1,0,1,1,1,0,0,0]),(false,[0,0,0,1,0,1,1,1,0,0,0,0]),(false,[0,0,0,1,0,1,1,1,0,0,0,0,0]),(false,[1,1,1,1,0,0,0,1,0,1,1,1]),(false,[0,0,0,1,0,1,1,1]),(false,[0,0,0,1,0,1,0,1,1]),(false,[0,0,0,1,0,0,0]),(false,[0,0,0,1,0,0,0,1])]⟩,
  ⟨⟨7,5,3⟩,3,[0,1],[(false,[1,1,1,1,0,0]),(false,[1,1,1,1,0,0,0]),(true,[0,0,0,1,1]),(false,[0,0,0,1,0,1]),(false,[0,0,0,1,0,1,0]),(true,[0,0,0,0,0,0]),(false,[1,0,0,0,0,0,0])]⟩,
  ⟨⟨7,5,4⟩,3,[0,0],[(false,[0,0,0,1,0,1,0,0]),(false,[0,0,0,1,0,1,0,0,0]),(false,[1,0,0,1,1,1,1]),(false,[0,1,0,1,1,1,0,1]),(false,[0,1,0,1,1,1,0,1,0]),(false,[0,0,0,1,1,0])]⟩,
  ⟨⟨7,6,1⟩,2,[],[(false,[0,1,1,1,1,1,0]),(false,[0,1,1,1,1,1,0,0]),(false,[0,1,1,1,1,1,0,0,0]),(false,[0,1,1,1,1,1,0,0,0,0]),(false,[0,0,0,0,0,1,1,1,1,1]),(false,[0,0,0,0,0,0]),(true,[1,0,0,0,0,0,0]),(true,[1,0,0,0,0,0,0,1]),(true,[1,0,0,0,0,0,0,1,1]),(true,[1,0,0,0,0,0,0,1,1,1])]⟩,
  ⟨⟨7,6,2⟩,3,[0,0,0],[(false,[0,0,0,1,0,1,1,1,1,0,0,0]),(false,[0,0,0,1,0,1,1,1,1,0,0,0,0]),(false,[0,0,0,1,0,1,1,1,1,0,0,0,0,0]),(false,[1,1,1,1,1,0,0,0,1,0,1,1,1,1]),(false,[0,0,0,1,0,1,1,1,1]),(false,[0,0,0,1,0,1,1,0,1,1]),(false,[0,0,0,1,0,0,0]),(false,[0,0,0,1,0,0,0,1]),(false,[0,0,0,1,0,0,0,1,1])]⟩,
  ⟨⟨7,6,3⟩,3,[0,1],[(false,[1,1,1,1,1,0,0]),(false,[1,1,1,1,1,0,0,0]),(true,[0,0,0,1,1,1]),(false,[0,0,0,1,1,0,1]),(false,[0,0,0,1,1,0,1,0]),(true,[0,0,0,0,0,0]),(false,[1,0,0,0,0,0,0]),(false,[1,0,0,0,0,0,0,1])]⟩,
  ⟨⟨7,6,4⟩,3,[0,0],[(false,[1,0,0,0,1,0,1,0,0]),(false,[0,0,0,0,0,1,0,0,1]),(false,[1,1,0,0,1,1,1,1,1]),(false,[0,0,0,0,1,0,1,1,1]),(false,[0,0,0,0,1,0,1,1,1,0]),(false,[0,0,1,0,1,0,0]),(false,[0,0,0,0,1,0])]⟩,
  ⟨⟨7,6,5⟩,3,[0,1],[(false,[0,0,0,0,0,0]),(false,[]),(false,[0]),(false,[0,0]),(false,[0,0,0]),(false,[0,0,0,1])]⟩,
  ⟨⟨7,7,1⟩,2,[],[(false,[0,1,1,1,1,1,1,0]),(false,[0,1,1,1,1,1,1,0,0]),(false,[0,1,1,1,1,1,1,0,0,0]),(false,[0,1,1,1,1,1,1,0,0,0,0]),(false,[0,0,0,0,0,1,1,1,1,1,1]),(false,[0,0,0,0,0,0]),(true,[1,0,0,0,0,0,0]),(true,[1,0,0,0,0,0,0,1]),(true,[1,0,0,0,0,0,0,1,1]),(true,[1,0,0,0,0,0,0,1,1,1]),(true,[1,0,0,0,0,0,0,1,1,1,1])]⟩,
  ⟨⟨7,7,2⟩,3,[0,0,0],[(false,[0,0,0,1,0,1,1,1,1,1,0,0,0]),(false,[0,0,0,1,0,1,1,1,1,1,0,0,0,0]),(false,[0,0,0,1,0,1,1,1,1,1,0,0,0,0,0]),(false,[0,0,0,1,0,1,1,1,0,1,0,0,0,0,0,1]),(false,[0,0,0,1,0,1,1,1,1,1]),(false,[0,0,0,1,0,1,1,1,0,1,1]),(false,[0,0,0,1,0,0,0]),(false,[0,0,0,1,0,0,0,1]),(false,[0,0,0,1,0,0,0,1,1]),(false,[0,0,0,1,0,0,0,1,1,1])]⟩,
  ⟨⟨7,7,3⟩,3,[0,1],[(false,[1,1,1,1,1,1,0,0]),(false,[1,1,1,1,1,1,0,0,0]),(true,[0,0,0,1,1,1,1]),(false,[0,0,0,1,1,1,0,1]),(false,[0,0,0,1,1,1,0,1,0]),(true,[0,0,0,0,0,0]),(false,[1,0,0,0,0,0,0]),(false,[1,0,0,0,0,0,0,1]),(false,[1,0,0,0,0,0,0,1,1])]⟩,
  ⟨⟨7,7,4⟩,3,[0,0],[(false,[0,0,1,1,0,1,1,1,0,0]),(false,[0,0,0,1,0,1,0,0,1]),(false,[0,0,0,1,0,1,0,0,1,0]),(false,[0,0,0,0,1,0,1,1,1,1]),(false,[0,0,0,0,1,0,1,1,1,1,0]),(false,[1,0,0,1,0,1,0,0]),(false,[0,0,0,0,1,0]),(false,[0,0,0,0,1,0,1])]⟩,
  ⟨⟨7,7,5⟩,3,[0,0,1],[(true,[0,0,0,0,0,1]),(false,[0,0,0,0,0,0,1]),(true,[1]),(true,[1,0]),(true,[1,0,0]),(true,[1,0,0,1]),(true,[1,0,0,1,1])]⟩,
  ⟨⟨7,7,6⟩,3,[0,0,0],[(false,[0,1,0,0,1,1,0,0]),(false,[0,1,0,0,1,1,0,0,0]),(false,[0,1,0,0,1,1,0,0,0,0]),(false,[0,1,0,0,1,1,0,0,0,0,0]),(false,[0,1,0,0,1,1,0,0,0,0,0,0]),(false,[0,1,0,1,0,0])]⟩
]

def exceptional : List Crossing := [⟨4,4,2⟩,⟨4,5,3⟩,⟨5,4,3⟩]
def allCrossings : List Crossing :=
  (List.range 6).flatMap fun a =>
    (List.range 6).flatMap fun b =>
      (List.range (min (a+2) (b+2)-1)).map fun t => ⟨a+2,b+2,t+1⟩

theorem cert_count : certs.length = 88 := by decide
theorem exact_coverage : certs.map Cert.c = allCrossings.filter (fun c => !exceptional.contains c) := by decide
theorem all_certificates : certs.all Cert.check = true := by decide +kernel

theorem crossing_mem (a b t : Nat) (ha : 2 ≤ a ∧ a ≤ 7) (hb : 2 ≤ b ∧ b ≤ 7)
    (ht : 1 ≤ t ∧ t < min a b) : (⟨a,b,t⟩ : Crossing) ∈ allCrossings := by
  unfold allCrossings
  apply List.mem_flatMap.mpr
  refine ⟨a-2,List.mem_range.mpr (by omega),?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨b-2,List.mem_range.mpr (by omega),?_⟩
  apply List.mem_map.mpr
  refine ⟨t-1,List.mem_range.mpr (by omega),?_⟩
  have h1 : a-2+2 = a := by omega
  have h2 : b-2+2 = b := by omega
  have h3 : t-1+1 = t := by omega
  rw [h1,h2,h3]

-- All 534 adjacent 3-cycles are actually in the least generated group.
-- Quantification is over the literal integer crossing parameters, not a
-- hand-selected list of successful test cases.
theorem bounded_crossing_generated (a b t j : Nat)
    (ha : 2 ≤ a ∧ a ≤ 7) (hb : 2 ≤ b ∧ b ≤ 7)
    (ht : 1 ≤ t ∧ t < min a b) (he : (⟨a,b,t⟩ : Crossing) ∉ exceptional)
    (hj : j+2 < (⟨a,b,t⟩ : Crossing).n) :
    Generated (⟨a,b,t⟩ : Crossing).gs (Perm.cycle (⟨a,b,t⟩ : Crossing).n j (j+2)) := by
  have hm : (⟨a,b,t⟩ : Crossing) ∈ certs.map Cert.c := by
    rw [exact_coverage]
    apply List.mem_filter.mpr
    exact ⟨crossing_mem a b t ha hb ht, by simpa using he⟩
  rcases List.mem_map.mp hm with ⟨r,hr,hc⟩
  have hcheck := List.all_eq_true.mp all_certificates r hr
  have hgen := Cert.sound r hcheck j (by rw [hc]; exact hj)
  rw [← hc]
  exact hgen

-- The three length-four overlapping intervals are the only all-exceptional
-- chain with three members.  Again certify every adjacent 3-cycle.
def tripleGs : List (Perm 8) := [Perm.cycle 8 0 3,Perm.cycle 8 2 5,Perm.cycle 8 4 7]
def tripleExpr (j : Nat) : Expr :=
  let d := Expr.comm (.gen 0) (.gen 1)
  let p := Expr.comm d (Expr.conj (.gen 2) d)
  let (r,w) := ([(false,[1,1,0,0]),(false,[0,1,1]),(false,[0,0,1,1]),(false,[0,0,0]),(false,[0,0,1,2,1,1]),(false,[0,0,0,2,2,1,1])])[j]?.getD (false, [])
  conjugateWord w (if r then Expr.inv p else p)
theorem triple_cert : (List.range 6).all (fun j => eqCheck ((tripleExpr j).eval tripleGs) (Perm.cycle 8 j (j+2))) = true := by decide +kernel
theorem triple_generated (j : Nat) (hj : j < 6) : Generated tripleGs (Perm.cycle 8 j (j+2)) := by
  have h := eqCheck_sound (List.all_eq_true.mp triple_cert j (List.mem_range.mpr hj))
  rw [← h]
  exact Expr.eval_generated _ _

#print axioms Expr.eval_generated
#print axioms eqCheck_sound
#print axioms bounded_crossing_generated
#print axioms triple_generated
end IntervalGroup85
