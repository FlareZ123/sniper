import Std

namespace PQAgent5

structure Edge where
  l : Nat
  r : Nat
  deriving DecidableEq

structure Key where
  block : Nat
  phase : Nat
  opposite : Nat
  deriving DecidableEq

def startKey (e : Edge) : Key := ⟨e.l, 1, e.r⟩
def endKey (e : Edge) : Key := ⟨e.r, 0, e.l⟩
def keyLt (a b : Key) : Prop :=
  a.block < b.block ∨ (a.block = b.block ∧
    (a.phase < b.phase ∨ (a.phase = b.phase ∧ b.opposite < a.opposite)))

theorem key_irrefl (a : Key) : ¬ keyLt a a := by
  simp [keyLt]

theorem key_trans (a b c : Key) (hab : keyLt a b) (hbc : keyLt b c) : keyLt a c := by
  unfold keyLt at *
  omega

theorem key_total (a b : Key) (h : a ≠ b) : keyLt a b ∨ keyLt b a := by
  cases a; cases b
  simp [keyLt] at *
  omega

theorem own_order (e : Edge) (h : e.l < e.r) : keyLt (startKey e) (endKey e) := by
  simp [startKey, endKey, keyLt, h]

theorem start_injective (e f : Edge) (h : startKey e = startKey f) : e = f := by
  cases e; cases f
  simp [startKey] at h
  simp [h]

theorem end_injective (e f : Edge) (h : endKey e = endKey f) : e = f := by
  cases e; cases f
  simp [endKey] at h
  simp [h]

theorem start_ne_end (e f : Edge) : startKey e ≠ endKey f := by
  simp [startKey, endKey]

-- Directional strict alternation is preserved by the lexicographic splitting.
def alternates (e f : Edge) : Prop := e.l < f.l ∧ f.l < e.r ∧ e.r < f.r

theorem split_alternates (e f : Edge) :
    (keyLt (startKey e) (startKey f) ∧
      keyLt (startKey f) (endKey e) ∧ keyLt (endKey e) (endKey f)) ↔
    alternates e f := by
  simp [keyLt, startKey, endKey, alternates]
  omega

theorem split_crosses (e f : Edge) :
    ((keyLt (startKey e) (startKey f) ∧ keyLt (startKey f) (endKey e) ∧
      keyLt (endKey e) (endKey f)) ∨
    (keyLt (startKey f) (startKey e) ∧ keyLt (startKey e) (endKey f) ∧
      keyLt (endKey f) (endKey e))) ↔ (alternates e f ∨ alternates f e) := by
  rw [split_alternates, split_alternates]

-- Rank weights reverse the left order, even when original endpoints coincide.
def pqArc (e f : Edge) (we wf : Nat) : Prop :=
  e.r < f.r ∧ f.l < e.r ∧ wf < we

theorem rank_weight (e f : Edge) (N : Nat) (he : e.l ≤ N) (hf : f.l ≤ N) :
    pqArc e f (N - e.l) (N - f.l) ↔ alternates e f := by
  unfold pqArc alternates
  omega

-- Every proper three-coloring of a complete bipartite graph makes at least
-- one entire side monochromatic.  The finite-color obstruction uses omega.
theorem four_colors (a b c d : Fin 3) :
    a ≠ b → c ≠ d → a ≠ c → a ≠ d → b ≠ c → b ≠ d → False := by
  intro hab hcd hac had hbc hbd
  have h1 : a.val ≠ b.val := fun h => hab (Fin.ext h)
  have h2 : c.val ≠ d.val := fun h => hcd (Fin.ext h)
  have h3 : a.val ≠ c.val := fun h => hac (Fin.ext h)
  have h4 : a.val ≠ d.val := fun h => had (Fin.ext h)
  have h5 : b.val ≠ c.val := fun h => hbc (Fin.ext h)
  have h6 : b.val ≠ d.val := fun h => hbd (Fin.ext h)
  omega

def mono {V : Type} (col : V → Fin 3) (A : V → Prop) : Prop :=
  ∀ x y, A x → A y → col x = col y

theorem biclique_mono {V : Type} (col : V → Fin 3) (A B : V → Prop)
    (cross : ∀ x y, A x → B y → col x ≠ col y) : mono col A ∨ mono col B := by
  classical
  by_cases ha : mono col A
  · exact Or.inl ha
  · right
    intro c d hc hd
    apply Classical.byContradiction
    intro hcd
    apply ha
    intro a b hA hB
    apply Classical.byContradiction
    intro hab
    exact four_colors (col a) (col b) (col c) (col d) hab hcd
      (cross a c hA hc) (cross a d hA hd) (cross b c hB hc) (cross b d hB hd)

structure Job where
  l : Nat
  r : Nat
  w : Nat

-- A threshold certificate for an ordered complete bipartite subgraph.
def arc (e f : Job) : Prop := e.r < f.r ∧ f.l < e.r ∧ f.w < e.w

theorem threshold_arc (e f : Job) (x q y : Nat)
    (hx : x ≤ e.r) (hq : e.r ≤ q) (hy : y ≤ e.w)
    (hr : q < f.r) (hl : f.l < x) (hw : f.w < y) : arc e f := by
  unfold arc
  omega

-- F.1 includes strict right endpoints and weights, and cannot loop.
theorem arc_irrefl (e : Job) : ¬ arc e e := by simp [arc]

-- Rank perturbation of arbitrary PQ jobs: right rank (r,w,id) and
-- weight rank (w,r,id), both increasing lexicographically.
def lex3 (a b c x y z : Nat) : Prop :=
  a < x ∨ (a = x ∧ (b < y ∨ (b = y ∧ c < z)))

theorem tie_safe_pq (e f : Job) (i j : Nat) :
    (lex3 e.r e.w i f.r f.w j ∧ f.l < e.r ∧
      lex3 f.w f.r j e.w e.r i) ↔ arc e f := by
  unfold lex3 arc
  omega

-- A proper list-coloring restricted to the complement of a chosen independent
-- side can be extended exactly when all chosen vertices allow its fixed color
-- and neighbors outside the side avoid that color.
def valid {V : Type} (adj : V → V → Prop) (ls : V → Fin 3 → Prop)
    (col : V → Fin 3) : Prop :=
  (∀ v, ls v (col v)) ∧ ∀ u v, adj u v → col u ≠ col v

def complement {V : Type} (A : V → Prop) := {v : V // ¬ A v}

def reducedLists {V : Type} (adj : V → V → Prop) (ls : V → Fin 3 → Prop)
    (A : V → Prop) (c : Fin 3) (v : complement A) (d : Fin 3) : Prop :=
  ls v.val d ∧ ((∃ u, A u ∧ adj u v.val) → d ≠ c)

theorem extend_side {V : Type} (adj : V → V → Prop) (ls : V → Fin 3 → Prop)
    (A : V → Prop) (c : Fin 3) (sym : ∀ u v, adj u v → adj v u)
    (indep : ∀ u v, A u → A v → ¬ adj u v)
    (allows : ∀ u, A u → ls u c)
    (rest : complement A → Fin 3)
    (hrest : valid (fun u v => adj u.val v.val) (reducedLists adj ls A c) rest) :
    ∃ col, valid adj ls col ∧ ∀ u, A u → col u = c := by
  classical
  let col : V → Fin 3 := fun u => if h : A u then c else rest ⟨u,h⟩
  refine ⟨col, ⟨?_, ?_⟩, ?_⟩
  · intro u
    by_cases h : A u
    · simpa [col,h] using allows u h
    · simpa [col,h] using (hrest.1 ⟨u,h⟩).1
  · intro u v huv
    by_cases hu : A u <;> by_cases hv : A v
    · exact False.elim (indep u v hu hv huv)
    · have h := (hrest.1 ⟨v,hv⟩).2 ⟨u,hu,huv⟩
      simpa [col,hu,hv, ne_comm] using h
    · have h := (hrest.1 ⟨u,hu⟩).2 ⟨v,hv,sym u v huv⟩
      simpa [col,hu,hv] using h
    · simpa [col,hu,hv] using hrest.2 ⟨u,hu⟩ ⟨v,hv⟩ huv
  · intro u hu
    simp [col,hu]

theorem restrict_side {V : Type} (adj : V → V → Prop) (ls : V → Fin 3 → Prop)
    (A : V → Prop) (c : Fin 3) (col : V → Fin 3)
    (h : valid adj ls col) (fix : ∀ u, A u → col u = c) :
    valid (fun (u v : complement A) => adj u.val v.val) (reducedLists adj ls A c)
      (fun u => col u.val) := by
  refine ⟨?_, ?_⟩
  · intro v
    refine ⟨h.1 v.val, ?_⟩
    intro hex
    obtain ⟨u, hu, huv⟩ := hex
    have hne := h.2 u v.val huv
    rw [fix u hu] at hne
    exact Ne.symm hne
  · intro u v huv
    exact h.2 u.val v.val huv

-- Abstract bookkeeping of the sweep proof. Each row or block contributes a
-- nonnegative integer; the geometric sweep establishes the supplied bounds.
theorem sum_cap (xs : List Nat) (u : Nat) (h : ∀ x ∈ xs, x ≤ u) :
    xs.sum ≤ xs.length * u := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : x ≤ u := h x (by simp)
    have hxs : ∀ y ∈ xs, y ≤ u := fun y hy => h y (by simp [hy])
    simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    have hh := ih hxs
    omega

-- The total number of block identities in a binary splitting process is
-- bounded by twice the number of final blocks. A list of operations is not
-- needed: if f = 1+s and k = 1+2s, the relation follows for any s.
theorem block_budget (a n f k s : Nat)
    (hf : f = s + 1) (hk : k = 2*s+1) (hfill : f*a ≤ n) :
    k*a ≤ 2*n := by
  have h1 : k ≤ 2*f := by omega
  calc
    k*a ≤ (2*f)*a := Nat.mul_le_mul_right a h1
    _ = 2*(f*a) := Nat.mul_assoc 2 f a
    _ ≤ 2*n := Nat.mul_le_mul_left 2 hfill

-- Each fringe row contributes at most 4a; there are at most m such rows.
-- Each live block identity is charged at most b times, of size at most 2a.
-- With k*a <= 2*n the total is at most 4*a*m + 4*b*n.
theorem incidence_budget (a b n m : Nat) (fringe blocks : List Nat)
    (hm : fringe.length ≤ m) (hf : ∀ x ∈ fringe, x ≤ 4*a)
    (hb : ∀ x ∈ blocks, x ≤ 2*a*b) (hk : blocks.length*a ≤ 2*n) :
    fringe.sum + blocks.sum ≤ 4*a*m + 4*b*n := by
  have hf1 := sum_cap fringe (4*a) hf
  have hf2 := Nat.mul_le_mul_right (4*a) hm
  have hb1 := sum_cap blocks (2*a*b) hb
  have hb2 := Nat.mul_le_mul_left (2*b) hk
  have eq1 : m*(4*a) = 4*a*m := by ac_rfl
  have eq2 : blocks.length*(2*a*b) = (2*b)*(blocks.length*a) := by ac_rfl
  have eq3 : (2*b)*(2*n) = 4*b*n := by
    calc
      (2*b)*(2*n) = (2*2)*b*n := by ac_rfl
      _ = 4*b*n := rfl
  rw [eq1] at hf2
  rw [eq2] at hb1
  rw [eq3] at hb2
  omega

end PQAgent5
