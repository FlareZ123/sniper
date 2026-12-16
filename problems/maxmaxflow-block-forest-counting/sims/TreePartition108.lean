import Std

namespace TreePartition108

/-- Finite sum/product codes for the canonical root-partition decompositions. -/
inductive Code where
  | empty | unit | plus (a b : Code) | times (a b : Code)
  deriving Repr

def Code.val : Code → Type
  | .empty => Empty
  | .unit => Unit
  | .plus a b => Sum a.val b.val
  | .times a b => a.val × b.val

def Code.card : Code → Nat
  | .empty => 0
  | .unit => 1
  | .plus a b => a.card + b.card
  | .times a b => a.card * b.card

def cross {α β : Type} (xs : List α) (ys : List β) : List (α × β) :=
  xs.flatMap (fun x => ys.map (fun y => (x,y)))

theorem cross_mem {α β : Type} (xs : List α) (ys : List β) (x : α) (y : β) :
    (x,y) ∈ cross xs ys ↔ x ∈ xs ∧ y ∈ ys := by
  simp [cross, List.mem_flatMap, List.mem_map]

theorem cross_length {α β : Type} (xs : List α) (ys : List β) :
    (cross xs ys).length = xs.length * ys.length := by
  induction xs with
  | nil => simp [cross]
  | cons x xs ih =>
    change (ys.map (fun y => (x,y)) ++ cross xs ys).length = (xs.length+1)*ys.length
    simp [ih, Nat.add_mul, Nat.add_comm]

private theorem nodup_map_inj {α β : Type} (f : α → β) (hf : ∀ a b, f a = f b → a = b)
    (xs : List α) (h : xs.Nodup) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨hn,ht⟩ := List.nodup_cons.mp h
    apply List.nodup_cons.mpr
    refine ⟨?_,ih ht⟩
    intro hm
    obtain ⟨y,hy,he⟩ := List.mem_map.mp hm
    have hxy := hf y x he
    exact hn (hxy ▸ hy)

theorem cross_nodup {α β : Type} (xs : List α) (ys : List β) (hx : xs.Nodup) (hy : ys.Nodup) :
    (cross xs ys).Nodup := by
  induction xs with
  | nil => simp [cross]
  | cons x xs ih =>
    obtain ⟨hn,ht⟩ := List.nodup_cons.mp hx
    change (ys.map (fun y => (x,y)) ++ cross xs ys).Nodup
    apply List.nodup_append.mpr
    refine ⟨nodup_map_inj (fun y => (x,y)) (fun a b h => congrArg Prod.snd h) ys hy, ih ht, ?_⟩
    intro a ha b hb he
    obtain ⟨y,_,rfl⟩ := List.mem_map.mp ha
    subst b
    exact hn ((cross_mem xs ys x y).mp hb).1

def Code.enum : (c : Code) → List c.val
  | .empty => []
  | .unit => [()]
  | .plus a b => a.enum.map Sum.inl ++ b.enum.map Sum.inr
  | .times a b => cross a.enum b.enum

theorem enum_complete (c : Code) (x : c.val) : x ∈ c.enum := by
  induction c with
  | empty => exact nomatch x
  | unit =>
    change x ∈ ([()] : List Unit)
    cases x
    exact List.Mem.head _
  | plus a b ia ib =>
    cases x with
    | inl x =>
      change Sum.inl x ∈ a.enum.map Sum.inl ++ b.enum.map Sum.inr
      exact List.mem_append.mpr (.inl (List.mem_map.mpr ⟨x,ia x,rfl⟩))
    | inr x =>
      change Sum.inr x ∈ a.enum.map Sum.inl ++ b.enum.map Sum.inr
      exact List.mem_append.mpr (.inr (List.mem_map.mpr ⟨x,ib x,rfl⟩))
  | times a b ia ib =>
    exact (cross_mem a.enum b.enum x.1 x.2).mpr ⟨ia x.1,ib x.2⟩

theorem enum_nodup (c : Code) : c.enum.Nodup := by
  induction c with
  | empty => simp [Code.enum]
  | unit =>
    change ([()] : List Unit).Nodup
    simp
  | plus a b ia ib =>
    apply List.nodup_append.mpr
    refine ⟨nodup_map_inj Sum.inl (fun x y h => Sum.inl.inj h) a.enum ia,
      nodup_map_inj Sum.inr (fun x y h => Sum.inr.inj h) b.enum ib, ?_⟩
    intro x hx y hy he
    obtain ⟨v,_,rfl⟩ := List.mem_map.mp hx
    obtain ⟨w,_,rfl⟩ := List.mem_map.mp hy
    contradiction
  | times a b ia ib => exact cross_nodup a.enum b.enum ia ib

theorem enum_length (c : Code) : c.enum.length = c.card := by
  induction c with
  | empty => rfl
  | unit => rfl
  | plus a b ia ib =>
    change (a.enum.map (Sum.inl : a.val → Sum a.val b.val) ++ b.enum.map Sum.inr).length = a.card+b.card
    simp [ia,ib]
  | times a b ia ib =>
    change (cross a.enum b.enum).length = a.card*b.card
    rw [cross_length,ia,ib]

inductive Tree where
  | leaf (root : Bool)
  | node (l r : Tree)
  deriving Repr, DecidableEq

inductive Mode where | one | some
  deriving Repr, DecidableEq

structure States (α : Type) where
  closed : α
  open0 : α
  open1 : α
  deriving Repr, DecidableEq

/-- Closed blocks, one exposed block containing no root, one exposed block
    containing at least one root (exactly one in Mode.one).
    The plus tags distinguish the restrictions/merge alternatives. -/
def joinCode (m : Mode) (a b : States Code) : States Code :=
  let extra := if m = .some then .times a.open1 b.open1 else .empty
  ⟨.plus (.plus (.times a.closed b.closed) (.times a.open0 b.open1))
      (.plus (.times a.open1 b.open0) extra),
   .plus (.plus (.times a.open0 b.closed) (.times a.closed b.open0)) (.times a.open0 b.open0),
   .plus (.plus (.times a.open1 b.closed) (.times a.closed b.open1))
      (.plus (.plus (.times a.open1 b.open0) (.times a.open0 b.open1)) extra)⟩

def codes (m : Mode) : Tree → States Code
  | .leaf false => ⟨.empty,.unit,.empty⟩
  | .leaf true => ⟨.unit,.empty,.unit⟩
  | .node a b => joinCode m (codes m a) (codes m b)

def joinCount (m : Mode) (a b : States Nat) : States Nat :=
  let extra := if m = .some then a.open1*b.open1 else 0
  ⟨a.closed*b.closed + a.open0*b.open1 + a.open1*b.open0 + extra,
    a.open0*b.closed + a.closed*b.open0 + a.open0*b.open0,
    a.open1*b.closed + a.closed*b.open1 + a.open1*b.open0 + a.open0*b.open1 + extra⟩

def counts (m : Mode) : Tree → States Nat
  | .leaf false => ⟨0,1,0⟩
  | .leaf true => ⟨1,0,1⟩
  | .node a b => joinCount m (counts m a) (counts m b)

def cards (s : States Code) : States Nat := ⟨s.closed.card,s.open0.card,s.open1.card⟩

theorem join_card (m : Mode) (a b : States Code) :
    cards (joinCode m a b) = joinCount m (cards a) (cards b) := by
  cases m <;> simp [cards, joinCode, joinCount, Code.card, Nat.add_assoc]

theorem count_correct (m : Mode) (t : Tree) : cards (codes m t) = counts m t := by
  induction t with
  | leaf b => cases b <;> rfl
  | node a b ia ib => simp [codes, counts, join_card, ia, ib]

theorem closed_count (m : Mode) (t : Tree) : (codes m t).closed.enum.length = (counts m t).closed := by
  rw [enum_length, ← count_correct]; rfl

/-- Coordinatewise Pareto dominance is preserved by each nonnegative
    polynomial join, so pruning dominated triples is exact. -/
def Dom (a b : States Nat) : Prop := a.closed ≤ b.closed ∧ a.open0 ≤ b.open0 ∧ a.open1 ≤ b.open1

theorem join_monotone (m : Mode) {a b a' b' : States Nat} (ha : Dom a a') (hb : Dom b b') :
    Dom (joinCount m a b) (joinCount m a' b') := by
  obtain ⟨hc,hp,hq⟩ := ha
  obtain ⟨hd,hr,hs⟩ := hb
  have hcd := Nat.mul_le_mul hc hd
  have hps := Nat.mul_le_mul hp hs
  have hqr := Nat.mul_le_mul hq hr
  have hpd := Nat.mul_le_mul hp hd
  have hcr := Nat.mul_le_mul hc hr
  have hpr := Nat.mul_le_mul hp hr
  have hqd := Nat.mul_le_mul hq hd
  have hcs := Nat.mul_le_mul hc hs
  have hqs := Nat.mul_le_mul hq hs
  cases m <;> simp [Dom, joinCount] <;> omega

/-- An X leaf attached above a subtree gives these states. -/
theorem join_mark (m : Mode) (c p q : Nat) :
    joinCount m ⟨0,1,0⟩ ⟨c,p,q⟩ = ⟨q,c+p,q⟩ := by
  cases m <;> simp [joinCount]

def arm : Nat → Tree
  | 0 => .leaf true
  | n+1 => .node (.leaf false) (arm n)

theorem arm_counts (m : Mode) (n : Nat) : counts m (arm n) = ⟨1,n,1⟩ := by
  induction n with
  | zero => rfl
  | succ n ih => simp [arm, counts, ih, join_mark, Nat.add_comm]

def tripod (a b c : Nat) : Tree := .node (arm a) (.node (arm b) (arm c))

theorem tripod_exact (a b c : Nat) :
    (counts .one (tripod a b c)).closed = 1+2*(a+b+c)+a*b+a*c+b*c := by
  simp [tripod, counts, arm_counts, joinCount, Nat.mul_add]
  grind

theorem tripod_some (a b c : Nat) :
    (counts .some (tripod a b c)).closed = 5+3*(a+b+c)+a*b+a*c+b*c := by
  simp [tripod, counts, arm_counts, joinCount, Nat.mul_add]
  grind

private theorem pair_square (a b : Nat) : 2*a*b ≤ a*a+b*b := by
  rcases Nat.le_total a b with h | h
  · obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le h
    simp [Nat.add_mul, Nat.mul_add, Nat.mul_comm]
    grind
  · obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le h
    simp [Nat.add_mul, Nat.mul_add, Nat.mul_comm]
    grind

theorem three_balance_upper (a b c : Nat) :
    a*b+a*c+b*c ≤ (a+b+c)*(a+b+c)/3 := by
  have h1 := pair_square a b
  have h2 := pair_square a c
  have h3 := pair_square b c
  have hh : 3*(a*b+a*c+b*c) ≤ (a+b+c)*(a+b+c) := by grind
  omega

theorem three_balance_attain (x : Nat) :
    ∃ a b c : Nat, a+b+c=x ∧ a*b+a*c+b*c=x*x/3 := by
  let q := x/3
  let r := x%3
  have hx : x = 3*q+r := by dsimp [q,r]; omega
  have hr : r < 3 := by dsimp [r]; omega
  have cases_r : r=0 ∨ r=1 ∨ r=2 := by omega
  rcases cases_r with h | h | h
  · refine ⟨q,q,q,by omega,?_⟩
    rw [hx,h]
    have hlow : 3*(q*q+q*q+q*q) ≤ (3*q+0)*(3*q+0) := by grind
    have hhi : (3*q+0)*(3*q+0) < 3*(q*q+q*q+q*q+1) := by grind
    omega
  · refine ⟨q,q,q+1,by omega,?_⟩
    rw [hx,h]
    have hlow : 3*(q*q+q*(q+1)+q*(q+1)) ≤ (3*q+1)*(3*q+1) := by grind
    have hhi : (3*q+1)*(3*q+1) < 3*(q*q+q*(q+1)+q*(q+1)+1) := by grind
    omega
  · refine ⟨q,q+1,q+1,by omega,?_⟩
    rw [hx,h]
    have hlow : 3*(q*(q+1)+q*(q+1)+(q+1)*(q+1)) ≤ (3*q+2)*(3*q+2) := by grind
    have hhi : (3*q+2)*(3*q+2) < 3*(q*(q+1)+q*(q+1)+(q+1)*(q+1)+1) := by grind
    omega

#print axioms enum_complete
#print axioms enum_nodup
#print axioms enum_length
#print axioms count_correct
#print axioms closed_count
#print axioms join_monotone
#print axioms arm_counts
#print axioms tripod_exact
#print axioms tripod_some
#print axioms three_balance_upper
#print axioms three_balance_attain
end TreePartition108
