import Lean

namespace SingleCross56

-- The three length multiplicities toggled by one cycle merge.
def sig (a b n : Nat) : Bool :=
  (decide (n = a) ^^ decide (n = b)) ^^ decide (n = a + b)

theorem sig_at_sum {a b : Nat} (ha : 0 < a) (hb : 0 < b) :
    sig a b (a + b) = true := by
  simp [sig, Nat.ne_of_gt ha, Nat.ne_of_gt hb]

theorem sig_above {a b n : Nat} (h : a + b < n) : sig a b n = false := by
  have h1 : n ≠ a := by omega
  have h2 : n ≠ b := by omega
  have h3 : n ≠ a + b := by omega
  simp [sig, h1, h2, h3]

theorem sig_sum_eq {a b c d : Nat} (ha : 0 < a) (hb : 0 < b)
    (hc : 0 < c) (hd : 0 < d) (h : ∀ n, sig a b n = sig c d n) :
    a + b = c + d := by
  rcases Nat.lt_trichotomy (a+b) (c+d) with hl | he | hg
  · have hh := h (c+d)
    rw [sig_above hl, sig_at_sum hc hd] at hh
    contradiction
  · exact he
  · have hh := h (a+b)
    rw [sig_at_sum ha hb, sig_above hg] at hh
    contradiction

theorem sig_unique {a b c d : Nat} (ha : 0 < a) (hb : 0 < b)
    (hc : 0 < c) (hd : 0 < d) (h : ∀ n, sig a b n = sig c d n) :
    (a = c ∧ b = d) ∨ (a = d ∧ b = c) := by
  have hs := sig_sum_eq ha hb hc hd h
  by_cases hab : a = b
  · by_cases hcd : c = d
    · left; omega
    · have h1 : c ≠ a := by omega
      have h2 : c ≠ b := by omega
      have h3 : c ≠ a+b := by omega
      have hh := h c
      simp [sig,h1,h2,h3,hcd,Nat.ne_of_gt hd] at hh
  · by_cases hac : a = c
    · left; omega
    · by_cases had : a = d
      · right; omega
      · have h1 : a ≠ a+b := by omega
        have h2 : a ≠ c+d := by omega
        have hh := h a
        simp [sig,hab,hac,had,h2,Nat.ne_of_gt hb] at hh

-- A finite certificate uses literal disjoint cycle partitions.  The cycle map
-- is calculated by scanning each directed cycle's outgoing edges.
def edges (c : List Nat) : List (Nat × Nat) :=
  c.zip (c.drop 1 ++ c.take 1)

def image (cs : List (List Nat)) (i : Nat) : Nat :=
  match (cs.flatMap edges).find? (fun p => p.1 == i) with
  | some p => p.2
  | none => i

def lengthAt (cs : List (List Nat)) (i : Nat) : Nat :=
  match cs.find? (fun c => c.contains i) with
  | some c => c.length
  | none => 0

def partition (m : Nat) (cs : List (List Nat)) : Bool :=
  cs.all (fun c => !c.isEmpty) &&
  (cs.flatten.length == m) &&
  (List.range m).all (fun i => cs.flatten.count i == 1)

def paired (m : Nat) (ls : List Nat) : Bool :=
  (List.range (2*m+1)).all (fun i => ls.count i % 2 == 0)

def check (m : Nat) (r p q : List (List Nat)) (a b : Nat) : Bool :=
  partition m r && partition m p && partition m q &&
  (List.range m).all (fun i => image p (image r i) == image q i) &&
  a < m && b < m &&
  let A := lengthAt p a
  let B := lengthAt q b
  paired m ((p.map List.length).erase A ++ (q.map List.length).erase B ++ [A+B])

-- All certificates below are evaluated by the kernel, not native_decide.
def r23 : List (List Nat) := [[0,1],[2,3,4]]
def p23 : List (List Nat) := [[0],[1],[2],[3],[4]]
theorem cert1 : check 5 r23 p23 r23 0 0 = true := by decide
theorem cert2 : check 5 r23 p23 r23 0 1 = true := by decide

def r32 : List (List Nat) := [[0,1,2],[3,4]]
def p32 : List (List Nat) := [[0],[1,3,4,2]]
def q32 : List (List Nat) := [[0,3,2],[1],[4]]
theorem cert3 : check 5 r32 p32 q32 0 0 = true := by decide
theorem cert4 : check 5 r32 p32 q32 0 2 = true := by decide
theorem cert5 : image q32 1 = 1 ∧ image q32 4 = 4 := by decide

def r43 : List (List Nat) := [[0,1,2,3],[4,5,6]]
def p43 : List (List Nat) := [[0],[1],[2,3,4,5],[6]]
def q43 : List (List Nat) := [[0,1,3],[2,4],[5,6]]
def p43b : List (List Nat) := [[0],[1],[2,3],[4],[5],[6]]
def q43b : List (List Nat) := [[0,1,3],[2],[4,5,6]]
theorem cert6 : check 7 r43 p43 q43 0 0 = true := by decide
theorem cert7 : check 7 r43 p43 q43 0 1 = true := by decide
theorem cert8 : check 7 r43 p43b q43b 0 2 = true := by decide
theorem cert9 : check 7 r43 p43 q43 0 3 = true := by decide
theorem cert10 : image p43 6 = 6 ∧ image p43b 6 = 6 := by decide

def r222 : List (List Nat) := [[0,1],[2,3],[4,5]]
def p222 : List (List Nat) := [[0],[1,2,3,4,5]]
def q222 : List (List Nat) := [[0,2,4,1],[3],[5]]
theorem cert11 : check 6 r222 p222 q222 0 0 = true := by decide
theorem cert12 : check 6 r222 p222 q222 0 1 = true := by decide
theorem cert13 : image q222 3 = 3 ∧ image q222 5 = 5 := by decide

def r422 : List (List Nat) := [[0,1,2,3],[4,5],[6,7]]
def p422 : List (List Nat) := [[0],[1],[2,3],[4],[5,6],[7]]
def q422 : List (List Nat) := [[0,1,3],[2],[4,6,7,5]]
def p422b : List (List Nat) := [[0],[1],[2,4,5,3],[6],[7]]
def q422b : List (List Nat) := [[0,1,4,3],[2],[5],[6,7]]
theorem cert14 : check 8 r422 p422 q422 0 0 = true := by decide
theorem cert15 : check 8 r422 p422 q422 0 1 = true := by decide
theorem cert16 : check 8 r422 p422b q422b 0 2 = true := by decide
theorem cert17 : check 8 r422 p422 q422 0 3 = true := by decide
theorem cert18 : image p422 4 = 4 ∧ image p422 7 = 7 := by decide
theorem cert19 : image q422b 5 = 5 ∧ image p422b 6 = 6 := by decide

-- Isolated 4-cycle, offsets 0 and 3.
def r4 : List (List Nat) := [[0,1,2,3]]
def p4 : List (List Nat) := [[0],[1,3,2]]
def q4 : List (List Nat) := [[0,3],[1],[2]]
theorem cert20 : check 4 r4 p4 q4 0 0 = true := by decide
theorem cert21 : check 4 r4 p4 q4 0 3 = true := by decide

-- Add two new points at a Q-fixed j. The new points are Bools:
-- false = x, true = y. This splices j -> y -> x -> R(j).
def pPlus {α : Type} (p : α → α) : α ⊕ Bool → α ⊕ Bool
  | .inl z => .inl (p z)
  | .inr z => .inr (!z)

def qPlus {α : Type} [DecidableEq α] (q : α → α) (j : α) : α ⊕ Bool → α ⊕ Bool
  | .inl z => if z = j then .inr false else .inl (q z)
  | .inr false => .inl j
  | .inr true => .inr true

def rPlus {α : Type} [DecidableEq α] (r : α → α) (j : α) : α ⊕ Bool → α ⊕ Bool
  | .inl z => if z = j then .inr true else .inl (r z)
  | .inr false => .inl (r j)
  | .inr true => .inr false

theorem insertion_relation {α : Type} [DecidableEq α] (p q r : α → α) (j : α)
    (hr : ∀ z, p (r z) = q z) (hj : q j = j) :
    ∀ z, pPlus p (rPlus r j z) = qPlus q j z := by
  intro z
  cases z with
  | inl z =>
    by_cases hz : z = j
    · simp [rPlus,qPlus,pPlus,hz]
    · simp [rPlus,qPlus,pPlus,hz,hr]
  | inr z =>
    cases z <;> simp [rPlus,qPlus,pPlus,hr,hj]

theorem q_mark_unchanged {α : Type} [DecidableEq α] (q : α → α) (j b : α) (h : b ≠ j) :
    qPlus q j (.inl b) = .inl (q b) := by simp [qPlus,h]

-- The symmetric insertion before a P-fixed k.
def rBefore {α : Type} [DecidableEq α] (r : α → α) (k : α) : α ⊕ Bool → α ⊕ Bool
  | .inl z => if r z = k then .inr false else .inl (r z)
  | .inr false => .inr true
  | .inr true => .inl k

theorem insertion_before_relation {α : Type} [DecidableEq α] (p q r : α → α) (k : α)
    (hr : ∀ z, p (r z) = q z) (hk : p k = k) :
    ∀ z, qPlus p k (rBefore r k z) = pPlus q z := by
  intro z
  cases z with
  | inl z =>
    by_cases hz : r z = k
    · have hq : q z = k := by rw [← hr z, hz, hk]
      simp [rBefore,qPlus,pPlus,hz,hq]
    · simp [rBefore,qPlus,pPlus,hz,hr]
  | inr z =>
    cases z <;> simp [rBefore,qPlus,pPlus]

theorem paired_insert (ls : List Nat) (h : ∀ i, ls.count i % 2 = 0) :
    ∀ i, (ls ++ [2,2]).count i % 2 = 0 := by
  intro i
  have hi := h i
  by_cases h2 : i = 2
  · subst i; simp [List.count_append] at *; omega
  · simp [List.count_append, Ne.symm h2, hi]

#print axioms sig_unique
#print axioms insertion_relation
#print axioms insertion_before_relation
#print axioms paired_insert
#print axioms cert1
#print axioms cert21
end SingleCross56
