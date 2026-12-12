import Std

/-! Independent all-order near-clique classification for Snort.
    Local states represent complete graphs minus a matching, with a universal vertex.
    No mathlib dependency. -/
namespace NearClique116

inductive Local where
  | free (imperfect : Bool)
  | owned (owner : Bool) (remaining : Nat)
  | hot (owner : Bool) (exclusive : Nat)
  | dead
  deriving DecidableEq, Repr

open Local

inductive Move (n : Nat) (c : Bool) : Local → Local → Prop where
  | freeU (t : Bool) : Move n c (free t) (owned c (n-1))
  | freeM : Move n c (free true) (hot c (n-2))
  | spend (r : Nat) : Move n c (owned c (r+1)) (owned c r)
  | secure (r : Nat) : Move n c (hot c r) (owned c r)
  | seize (r : Nat) : Move n c (hot (!c) r) dead

-- A ranking by number of uncolored vertices (dead states need no moves).
def rank (n : Nat) : Local → Nat
  | free _ => n
  | owned _ r => r
  | hot _ r => r+1
  | dead => 0

theorem move_decreases {n : Nat} (hn : 2 ≤ n) {c : Bool} {a b : Local}
    (h : Move n c a b) : rank n b < rank n a := by
  cases h <;> simp [rank] <;> omega

-- Two local components after complete rounds, from the attacker's perspective.
-- The defender owns the indicated reserve. The first player can use at most r
-- own moves or r+1 moves in an unsecured Hot state; a mirror Hot pair permits
-- both securing and seizing with matching responses.
inductive GoodPair (n : Nat) (c : Bool) : Local → Local → Prop where
  | unopened (t u : Bool) : GoodPair n c (free t) (free u)
  | reserve (r s : Nat) (h : r ≤ s) : GoodPair n c (owned c r) (owned (!c) s)
  | hotReserve (r s : Nat) (h : r+1 ≤ s) : GoodPair n c (hot c r) (owned (!c) s)
  | mirrorHot (r : Nat) : GoodPair n c (hot c r) (hot (!c) r)
  | deadPair : GoodPair n c dead dead
  | swap {a b : Local} : GoodPair n c a b → GoodPair n c b a

inductive PairMove (n : Nat) (c : Bool) : Local × Local → Local × Local → Prop where
  | left {a a' b : Local} : Move n c a a' → PairMove n c (a,b) (a',b)
  | right {a b b' : Local} : Move n c b b' → PairMove n c (a,b) (a,b')

theorem pair_swap {n : Nat} {c : Bool} {a b : Local × Local} (h : PairMove n c a b) :
    PairMove n c (a.2,a.1) (b.2,b.1) := by
  cases h with
  | left h => exact PairMove.right h
  | right h => exact PairMove.left h

theorem not_owned_other {n : Nat} {c : Bool} {r : Nat} {s : Local} :
    ¬ Move n c (owned (!c) r) s := by
  cases c <;> intro h <;> cases h

theorem move_free_cases {n : Nat} {c t : Bool} {s : Local} (h : Move n c (free t) s) :
    s = owned c (n-1) ∨ (t = true ∧ s = hot c (n-2)) := by
  cases h with
  | freeU => exact Or.inl rfl
  | freeM => exact Or.inr ⟨rfl,rfl⟩

theorem move_owned_cases {n : Nat} {c : Bool} {r : Nat} {s : Local} (h : Move n c (owned c r) s) :
    ∃ k, r = k+1 ∧ s = owned c k := by
  cases h with
  | spend k => exact ⟨k,rfl,rfl⟩

theorem move_hot_self {n : Nat} {c : Bool} {r : Nat} {s : Local} (h : Move n c (hot c r) s) :
    s = owned c r := by
  cases c <;> cases h <;> rfl

theorem move_hot_other {n : Nat} {c : Bool} {r : Nat} {s : Local} (h : Move n c (hot (!c) r) s) :
    s = dead := by
  cases c <;> cases h <;> rfl

theorem no_dead_move {n : Nat} {c : Bool} {s : Local} : ¬ Move n c dead s := by
  intro h; cases h

theorem pair_reply {n : Nat} (hn : 2 ≤ n) {c : Bool} {a b : Local}
    (hg : GoodPair n c a b) {p : Local × Local} (hm : PairMove n c (a,b) p) :
    ∃ q, PairMove n (!c) p q ∧ GoodPair n c q.1 q.2 := by
  induction hg generalizing p with
  | unopened t u =>
    cases hm with
    | left h =>
      rcases move_free_cases h with rfl | ⟨_,rfl⟩
      · exact ⟨(owned c (n-1),owned (!c) (n-1)),PairMove.right (Move.freeU u),GoodPair.reserve _ _ (by omega)⟩
      · exact ⟨(hot c (n-2),owned (!c) (n-1)),PairMove.right (Move.freeU u),GoodPair.hotReserve _ _ (by omega)⟩
    | right h =>
      rcases move_free_cases h with rfl | ⟨_,rfl⟩
      · exact ⟨(owned (!c) (n-1),owned c (n-1)),PairMove.left (Move.freeU t),GoodPair.swap (GoodPair.reserve _ _ (by omega))⟩
      · exact ⟨(owned (!c) (n-1),hot c (n-2)),PairMove.left (Move.freeU t),GoodPair.swap (GoodPair.hotReserve _ _ (by omega))⟩
  | reserve r s hrs =>
    cases hm with
    | left h =>
      obtain ⟨k,rfl,rfl⟩ := move_owned_cases h
      have hs : s = (s-1)+1 := by omega
      have hr : Move n (!c) (owned (!c) s) (owned (!c) (s-1)) := by
        conv => lhs; rw [hs]
        exact Move.spend _
      exact ⟨_,PairMove.right hr,GoodPair.reserve k (s-1) (by omega)⟩
    | right h => exact False.elim (not_owned_other h)
  | hotReserve r s hrs =>
    cases hm with
    | left h =>
      have he := move_hot_self h
      subst_vars
      have hs : s = (s-1)+1 := by omega
      have hr : Move n (!c) (owned (!c) s) (owned (!c) (s-1)) := by
        conv => lhs; rw [hs]
        exact Move.spend _
      exact ⟨_,PairMove.right hr,GoodPair.reserve r (s-1) (by omega)⟩
    | right h => exact False.elim (not_owned_other h)
  | mirrorHot r =>
    cases hm with
    | left h =>
      have he := move_hot_self h
      subst_vars
      exact ⟨_,PairMove.right (Move.secure r),GoodPair.reserve r r (by omega)⟩
    | right h =>
      have he := move_hot_other h
      subst_vars
      have hr : Move n (!c) (hot c r) dead := by
        simpa using (Move.seize (n:=n) (c:=!c) r)
      exact ⟨_,PairMove.left hr,GoodPair.deadPair⟩
  | deadPair =>
    cases hm with
    | left h => exact False.elim (no_dead_move h)
    | right h => exact False.elim (no_dead_move h)
  | swap hg ih =>
    obtain ⟨q,hq,hgq⟩ := ih (pair_swap hm)
    have hq' := pair_swap hq
    cases p; cases q
    exact ⟨_,hq',GoodPair.swap hgq⟩

-- Ordered list of components; adjacency between components is absent.
inductive BoardMove (n : Nat) (c : Bool) : List Local → List Local → Prop where
  | head {a b : Local} {L : List Local} : Move n c a b → BoardMove n c (a::L) (b::L)
  | tail {a : Local} {L L' : List Local} : BoardMove n c L L' → BoardMove n c (a::L) (a::L')

def boardRank (n : Nat) : List Local → Nat
  | [] => 0
  | a::L => rank n a + boardRank n L

theorem board_move_decreases {n : Nat} (hn : 2 ≤ n) {c : Bool} {L K : List Local}
    (h : BoardMove n c L K) : boardRank n K < boardRank n L := by
  induction h with
  | head h => simp [boardRank]; exact move_decreases hn h
  | tail h ih => simp [boardRank]; omega

inductive GoodBoard (n : Nat) (c : Bool) : List Local → Prop where
  | nil : GoodBoard n c []
  | pair {a b : Local} {L : List Local} : GoodPair n c a b → GoodBoard n c L → GoodBoard n c (a::b::L)
  | idle {a : Local} {L : List Local} : (∀ s, ¬ Move n c a s) → GoodBoard n c L → GoodBoard n c (a::L)

theorem board_reply {n : Nat} (hn : 2 ≤ n) {c : Bool} {L : List Local} (hg : GoodBoard n c L)
    {K : List Local} (hm : BoardMove n c L K) :
    ∃ Q, BoardMove n (!c) K Q ∧ GoodBoard n c Q := by
  induction hg generalizing K with
  | nil => cases hm
  | idle hno hg ih =>
    cases hm with
    | head h => exact False.elim (hno _ h)
    | tail h =>
      obtain ⟨Q,hQ,hG⟩ := ih h
      exact ⟨_,BoardMove.tail hQ,GoodBoard.idle hno hG⟩
  | pair hp hg ih =>
    cases hm with
    | head h =>
      obtain ⟨Q,hQ,hG⟩ := pair_reply hn hp (PairMove.left h)
      cases hQ with
      | left hr => exact ⟨_,BoardMove.head hr,GoodBoard.pair hG hg⟩
      | right hr => exact ⟨_,BoardMove.tail (BoardMove.head hr),GoodBoard.pair hG hg⟩
    | tail h =>
      cases h with
      | head h =>
        obtain ⟨Q,hQ,hG⟩ := pair_reply hn hp (PairMove.right h)
        cases hQ with
        | left hr => exact ⟨_,BoardMove.head hr,GoodBoard.pair hG hg⟩
        | right hr => exact ⟨_,BoardMove.tail (BoardMove.head hr),GoodBoard.pair hG hg⟩
      | tail h =>
        obtain ⟨Q,hQ,hG⟩ := ih h
        exact ⟨_,BoardMove.tail (BoardMove.tail hQ),GoodBoard.pair hp hG⟩

-- Literal normal-play minimax, alternating the two colors. Rank guarantees
-- that fuel >= boardRank is enough: every legal move lowers it strictly.
def Win (n : Nat) : Nat → Bool → List Local → Prop
  | 0, _, _ => False
  | k+1, c, L => ∃ K, BoardMove n c L K ∧ ¬ Win n k (!c) K

theorem good_loses {n : Nat} (hn : 2 ≤ n) (fuel : Nat) {c : Bool} {L : List Local}
    (hbound : boardRank n L ≤ fuel) (hg : GoodBoard n c L) : ¬ Win n fuel c L := by
  induction fuel using Nat.strongRecOn generalizing c L with
  | ind fuel ih =>
    cases fuel with
    | zero => simp [Win]
    | succ k =>
      intro hw
      obtain ⟨K,hm,hl⟩ := hw
      obtain ⟨Q,hQ,hgQ⟩ := board_reply hn hg hm
      have hk := board_move_decreases hn hm
      have hq := board_move_decreases hn hQ
      cases k with
      | zero => omega
      | succ j =>
        apply hl
        refine ⟨Q,hQ,?_⟩
        have hrec : ¬ Win n j c Q := ih j (by omega) (by omega) hgQ
        simpa using hrec

theorem winning_move {n fuel : Nat} {c : Bool} {L K : List Local}
    (hn : 2 ≤ n) (hb : boardRank n L ≤ fuel) (hm : BoardMove n c L K)
    (hg : GoodBoard n (!c) K) : Win n fuel c L := by
  have hk := board_move_decreases hn hm
  cases fuel with
  | zero => omega
  | succ k => exact ⟨K,hm,good_loses hn k (by omega) hg⟩

def freeBoard (ts : List Bool) : List Local := ts.map free

theorem even_good (n : Nat) (c : Bool) (ts : List Bool) (he : ts.length % 2 = 0) :
    GoodBoard n c (freeBoard ts) := by
  cases ts with
  | nil => exact GoodBoard.nil
  | cons t ts =>
    cases ts with
    | nil => simp at he
    | cons u ts =>
      have h : ts.length % 2 = 0 := by simp at he; omega
      exact GoodBoard.pair (GoodPair.unopened t u) (even_good n c ts h)
termination_by ts.length

theorem even_free_loses {n : Nat} (hn : 2 ≤ n) (c : Bool) (ts : List Bool)
    (he : ts.length % 2 = 0) (fuel : Nat) (hb : boardRank n (freeBoard ts) ≤ fuel) :
    ¬ Win n fuel c (freeBoard ts) := good_loses hn fuel hb (even_good n c ts he)

theorem odd_free_wins {n : Nat} (hn : 2 ≤ n) (c : Bool) (ts : List Bool)
    (ho : ts.length % 2 = 1) (fuel : Nat) (hb : boardRank n (freeBoard ts) ≤ fuel) :
    Win n fuel c (freeBoard ts) := by
  cases ts with
  | nil => simp at ho
  | cons t ts =>
    have he : ts.length % 2 = 0 := by simp at ho; omega
    apply winning_move hn hb (BoardMove.head (Move.freeU t))
    apply GoodBoard.idle
    · intro s hs; cases c <;> cases hs
    · exact even_good n (!c) ts he

-- The actual two-sided P-position test after a first pair.
def PPosition (n : Nat) (L : List Local) : Prop :=
    ∀ c : Bool, ¬ Win n (boardRank n L) c L

theorem same_universal_pair {n : Nat} (hn : 2 ≤ n) (ts : List Bool)
    (he : ts.length % 2 = 0) :
    PPosition n (owned false (n-1)::owned true (n-1)::freeBoard ts) := by
  intro c
  apply good_loses hn _ (by omega)
  cases c
  · exact GoodBoard.pair (GoodPair.reserve _ _ (by omega)) (even_good n false ts he)
  · exact GoodBoard.pair (GoodPair.swap (GoodPair.reserve _ _ (by omega))) (even_good n true ts he)

theorem same_mate_pair {n : Nat} (hn : 2 ≤ n) (ts : List Bool)
    (he : ts.length % 2 = 0) :
    PPosition n (hot false (n-2)::hot true (n-2)::freeBoard ts) := by
  intro c
  apply good_loses hn _ (by omega)
  cases c
  · exact GoodBoard.pair (GoodPair.mirrorHot _) (even_good n false ts he)
  · exact GoodBoard.pair (GoodPair.swap (GoodPair.mirrorHot _)) (even_good n true ts he)

theorem different_type_pair {n : Nat} (hn : 2 ≤ n) (c : Bool) (ts : List Bool)
    (he : ts.length % 2 = 0) :
    Win n (boardRank n (owned c (n-1)::hot (!c) (n-2)::freeBoard ts)) c
      (owned c (n-1)::hot (!c) (n-2)::freeBoard ts) := by
  apply winning_move hn (by omega) (BoardMove.tail (BoardMove.head (Move.seize _)))
  apply GoodBoard.idle
  · intro s hs; cases c <;> cases hs
  · apply GoodBoard.idle
    · intro s hs; cases hs
    · exact even_good n (!c) ts he

theorem same_component_mate_pair {n : Nat} (hn : 2 ≤ n) (ts : List Bool)
    (ho : ts.length % 2 = 1) (c : Bool) :
    Win n (boardRank n (dead::freeBoard ts)) c (dead::freeBoard ts) := by
  cases ts with
  | nil => simp at ho
  | cons t ts =>
    have he : ts.length % 2 = 0 := by simp at ho; omega
    change Win n (boardRank n (dead::free t::freeBoard ts)) c (dead::free t::freeBoard ts)
    apply winning_move hn (Nat.le_refl _) (BoardMove.tail (BoardMove.head (Move.freeU t)))
    apply GoodBoard.idle
    · intro s hs; cases hs
    · apply GoodBoard.idle
      · intro s hs; cases c <;> cases hs
      · exact even_good n (!c) ts he

-- Literal graph bridge: the missing edges of each local complete graph are
-- the nontrivial orbits of an involution mu; its fixed vertices are universal.
abbrev Pos (n : Nat) := Bool → List (Fin n)
abbrev Mate (n : Nat) := Fin n → Fin n

def NearM {n : Nat} (mu : Mate n) (x y : Fin n) : Prop := x ≠ y ∧ mu x = y

def Invol {n : Nat} (mu : Mate n) : Prop := ∀ x, mu (mu x) = x

def HasMate {n : Nat} (mu : Mate n) : Prop := ∃ x, mu x ≠ x

def Legal {n : Nat} (mu : Mate n) (p : Pos n) (c : Bool) (x : Fin n) : Prop :=
    x ∉ p c ∧ ∀ y, y ∈ p (!c) → NearM mu y x

def add {n : Nat} (p : Pos n) (c : Bool) (x : Fin n) : Pos n :=
    fun d => if d = c then x::p d else p d

@[simp] theorem add_own {n : Nat} (p : Pos n) (c : Bool) (x : Fin n) : add p c x c = x::p c := by simp [add]
@[simp] theorem add_opp {n : Nat} (p : Pos n) (c : Bool) (x : Fin n) : add p c x (!c) = p (!c) := by cases c <;> simp [add]

def Blocked {n : Nat} (mu : Mate n) (A : List (Fin n)) : Prop :=
    ∀ x, ¬ (∀ y, y ∈ A → NearM mu y x)

theorem near_sym {n : Nat} {mu : Mate n} (hi : Invol mu) {x y : Fin n} : NearM mu x y ↔ NearM mu y x := by
  constructor <;> rintro ⟨hne,he⟩
  · refine ⟨Ne.symm hne,?_⟩; rw [← he]; exact hi x
  · refine ⟨Ne.symm hne,?_⟩; rw [← he]; exact hi y

theorem blocked_fixed {n : Nat} {mu : Mate n} {x : Fin n} (hx : mu x = x) : Blocked mu [x] := by
  intro z h
  have hzx := h x (by simp)
  exact hzx.1 (hx.symm.trans hzx.2)

theorem blocked_cons {n : Nat} {mu : Mate n} {A : List (Fin n)} (h : Blocked mu A) (x : Fin n) : Blocked mu (x::A) := by
  intro z hz
  exact h z (fun y hy => hz y (List.mem_cons_of_mem _ hy))

theorem blocked_two {n : Nat} {mu : Mate n} (hi : Invol mu) {x y : Fin n} (hne : x ≠ y) : Blocked mu [x,y] := by
  intro z hz
  have h1 := (hz x (by simp)).2
  have h2 := (hz y (by simp)).2
  have he : mu x = mu y := h1.trans h2.symm
  exact hne (by rw [← hi x,← hi y,he])

theorem nodup_bound {n : Nat} {A : List (Fin n)} (h : A.Nodup) : A.length ≤ n := by
  have hsub : A ⊆ List.finRange n := fun x _ => List.mem_finRange x
  simpa using h.length_le_of_subset hsub

theorem fresh_exists {n : Nat} {A : List (Fin n)} (hlt : A.length < n) : ∃ x, x ∉ A := by
  apply Classical.byContradiction
  intro h
  have hs : List.finRange n ⊆ A := by
    intro x hx
    apply Classical.byContradiction
    intro hnx
    exact h ⟨x,hnx⟩
  have := (List.nodup_finRange n).length_le_of_subset hs
  simp at this
  omega

theorem nodup_add {n : Nat} {A : List (Fin n)} {x : Fin n} (hn : A.Nodup) (hx : x ∉ A) : (x::A).Nodup := by
  simp [List.nodup_cons,hx,hn]

-- Representation relation for exactly the reachable local positions. The
-- owned case includes all nonempty monochromatic positions whose opponent
-- has no legal vertex, and counts remaining own-color moves exactly.
inductive Rep {n : Nat} (mu : Mate n) (imp : Bool) : Pos n → Local → Prop where
  | free {p : Pos n} (h : ∀ c, p c = []) : Rep mu imp p (free imp)
  | owned {p : Pos n} (c : Bool) (ho : p (!c) = []) (hd : (p c).Nodup)
      (hb : Blocked mu (p c)) : Rep mu imp p (owned c (n-(p c).length))
  | hot {p : Pos n} (c : Bool) (x : Fin n) (hs : p c = [x]) (ho : p (!c) = [])
      (hm : mu x ≠ x) : Rep mu imp p (hot c (n-2))
  | dead {p : Pos n} (x y : Fin n) (h0 : p false = [x]) (h1 : p true = [y])
      (hm : NearM mu x y) : Rep mu imp p dead

theorem free_legal {n : Nat} {mu : Mate n} {p : Pos n} (hp : ∀ c, p c = []) (c : Bool) (x : Fin n) :
    Legal mu p c x := by simp [Legal,hp]

theorem free_take_universal {n : Nat} {mu : Mate n} {imp : Bool} {p : Pos n}
    (hp : ∀ c, p c = []) (c : Bool) (x : Fin n) (hx : mu x = x) :
    Rep mu imp (add p c x) (owned c (n-1)) := by
  have hd : (add p c x c).Nodup := by simp [hp]
  have hb : Blocked mu (add p c x c) := by simpa [hp] using (blocked_fixed hx)
  have hr := Rep.owned (mu:=mu) (imp:=imp) c (by simp [hp]) hd hb
  simpa [hp] using hr

theorem free_take_mate {n : Nat} {mu : Mate n} {imp : Bool} {p : Pos n}
    (hp : ∀ c, p c = []) (c : Bool) (x : Fin n) (hx : mu x ≠ x) :
    Rep mu imp (add p c x) (hot c (n-2)) := by
  exact Rep.hot c x (by simp [hp]) (by simp [hp]) hx

theorem owned_legal {n : Nat} {mu : Mate n} {p : Pos n} {c : Bool}
    (ho : p (!c) = []) {x : Fin n} (hx : x ∉ p c) : Legal mu p c x := by simp [Legal,ho,hx]

theorem blocked_no_move {n : Nat} {mu : Mate n} {p : Pos n} {c : Bool}
    (hb : Blocked mu (p c)) {x : Fin n} : ¬ Legal mu p (!c) x := by
  intro h
  exact hb x (by simpa using h.2)

theorem owned_take {n : Nat} {mu : Mate n} {imp : Bool} {p : Pos n} {c : Bool}
    (ho : p (!c) = []) (hd : (p c).Nodup) (hb : Blocked mu (p c))
    {x : Fin n} (hx : x ∉ p c) :
    0 < n-(p c).length ∧ Rep mu imp (add p c x) (owned c (n-((p c).length+1))) := by
  have hd' : (add p c x c).Nodup := by simpa using nodup_add hd hx
  have hlen := nodup_bound hd'
  simp at hlen
  refine ⟨by omega,?_⟩
  have hb' : Blocked mu (add p c x c) := by simpa using blocked_cons hb x
  have hr := Rep.owned (mu:=mu) (imp:=imp) c (by simp [ho]) hd' hb'
  simpa using hr

theorem hot_take_own {n : Nat} {mu : Mate n} {imp : Bool} {p : Pos n} {c : Bool} {x y : Fin n}
    (hi : Invol mu) (hs : p c = [x]) (ho : p (!c) = []) (hy : y ≠ x) :
    Rep mu imp (add p c y) (owned c (n-2)) := by
  have hd : (add p c y c).Nodup := by simp [hs,hy]
  have hb : Blocked mu (add p c y c) := by simpa [hs] using blocked_two hi hy
  have hr := Rep.owned (mu:=mu) (imp:=imp) c (by simp [ho]) hd hb
  simpa [hs] using hr

theorem hot_take_opp {n : Nat} {mu : Mate n} {imp : Bool} {p : Pos n} {c : Bool} {x : Fin n}
    (hi : Invol mu) (hs : p c = [x]) (ho : p (!c) = []) (hm : mu x ≠ x) :
    Legal mu p (!c) (mu x) ∧ Rep mu imp (add p (!c) (mu x)) dead := by
  have hnear : NearM mu x (mu x) := ⟨Ne.symm hm,rfl⟩
  constructor
  · constructor
    · simp [ho]
    · intro y hy
      have hy' : y = x := by simpa [hs] using hy
      subst y; exact hnear
  · cases c with
    | false =>
      change p true = [] at ho
      exact Rep.dead x (mu x) (by simp [add,hs]) (by simp [add,ho]) hnear
    | true =>
      change p false = [] at ho
      exact Rep.dead (mu x) x (by simp [add,ho]) (by simp [add,hs]) ((near_sym hi).1 hnear)

theorem dead_no_move {n : Nat} {mu : Mate n} {p : Pos n} {x y : Fin n}
    (hi : Invol mu) (h0 : p false = [x]) (h1 : p true = [y]) (hm : NearM mu x y)
    (c : Bool) (z : Fin n) : ¬ Legal mu p c z := by
  intro hz
  cases c with
  | false =>
    have he := (hz.2 y (by simp [h1])).2
    have hmy := ((near_sym hi).1 hm).2
    have : z = x := he.symm.trans hmy
    exact hz.1 (by simp [h0,this])
  | true =>
    have he := (hz.2 x (by simp [h0])).2
    have : z = y := he.symm.trans hm.2
    exact hz.1 (by simp [h1,this])

-- Forward simulation: every literal legal vertex move has exactly the stated
-- abstract kind of transition; no actual adversarial move is discarded.
theorem local_forward {n : Nat} (hn : 2 ≤ n) {mu : Mate n} (hi : Invol mu) {imp : Bool}
    (himp : imp = true ↔ HasMate mu) {p : Pos n} {s : Local} (hr : Rep mu imp p s)
    {c : Bool} {x : Fin n} (hl : Legal mu p c x) :
    ∃ t, Move n c s t ∧ Rep mu imp (add p c x) t := by
  cases hr with
  | free hp =>
    by_cases hx : mu x = x
    · exact ⟨_,Move.freeU _,free_take_universal hp c x hx⟩
    · have ht := himp.2 ⟨x,hx⟩
      subst imp
      exact ⟨_,Move.freeM,free_take_mate hp c x hx⟩
  | owned o ho hd hb =>
    by_cases hc : c = o
    · subst c
      obtain ⟨hpos,hrep⟩ := owned_take (imp:=imp) ho hd hb hl.1
      let k := n-((p o).length+1)
      have he : n-(p o).length = k+1 := by dsimp [k]; omega
      have hm : Move n o (owned o (n-(p o).length)) (owned o k) := by rw [he]; exact Move.spend k
      exact ⟨_,hm,hrep⟩
    · have hco : c = !o := by cases c <;> cases o <;> simp_all
      subst c
      exact False.elim (blocked_no_move hb hl)
  | hot o y hs ho hm =>
    by_cases hc : c = o
    · subst c
      have hxy : x ≠ y := by simpa [hs] using hl.1
      exact ⟨_,Move.secure _,hot_take_own hi hs ho hxy⟩
    · have hco : c = !o := by cases c <;> cases o <;> simp_all
      subst c
      have he : mu y = x := (hl.2 y (by simpa [hs])).2
      subst x
      have hrep := (hot_take_opp (imp:=imp) hi hs ho hm).2
      refine ⟨dead,?_,hrep⟩
      simpa using (Move.seize (n:=n) (c:=!o) (n-2))
  | dead y z h0 h1 hm => exact False.elim (dead_no_move hi h0 h1 hm c x hl)

-- Backward simulation: every abstract choice has an actual legal vertex
-- realizing it. This is the key existence check in the game abstraction.
theorem local_backward {n : Nat} (hn : 2 ≤ n) {mu : Mate n} (hi : Invol mu)
    (hu : ∃ x, mu x = x) {imp : Bool} (himp : imp = true ↔ HasMate mu)
    {p : Pos n} {s t : Local} (hr : Rep mu imp p s) {c : Bool} (hm : Move n c s t) :
    ∃ x, Legal mu p c x ∧ Rep mu imp (add p c x) t := by
  cases hr with
  | free hp =>
    cases hm with
    | freeU =>
      obtain ⟨x,hx⟩ := hu
      exact ⟨x,free_legal hp c x,free_take_universal hp c x hx⟩
    | freeM =>
      obtain ⟨x,hx⟩ := himp.1 rfl
      exact ⟨x,free_legal hp c x,free_take_mate hp c x hx⟩
  | owned o ho hd hb =>
    by_cases hc : c = o
    · subst c
      obtain ⟨k,hk,rfl⟩ := move_owned_cases hm
      have hlt : (p o).length < n := by omega
      obtain ⟨x,hx⟩ := fresh_exists hlt
      refine ⟨x,owned_legal ho hx,?_⟩
      have hrep := (owned_take (imp:=imp) ho hd hb hx).2
      have he : n-((p o).length+1) = k := by omega
      simpa [he] using hrep
    · have hco : o = !c := by cases c <;> cases o <;> simp_all
      subst o
      exact False.elim (not_owned_other hm)
  | hot o y hs ho hmy =>
    by_cases hc : c = o
    · subst c
      have ht := move_hot_self hm
      subst t
      obtain ⟨x,hx⟩ := fresh_exists (n:=n) (A:=[y]) (by simp; omega)
      have hne : x ≠ y := by simpa using hx
      exact ⟨x,owned_legal ho (by simpa [hs] using hx),hot_take_own hi hs ho hne⟩
    · have hco : o = !c := by cases c <;> cases o <;> simp_all
      subst o
      have ht := move_hot_other hm
      subst t
      have h := hot_take_opp (imp:=imp) hi hs ho hmy
      exact ⟨mu y,by simpa using h.1,by simpa using h.2⟩
  | dead x y h0 h1 hxy => cases hm

#print axioms pair_reply
#print axioms board_reply
#print axioms good_loses
#print axioms even_free_loses
#print axioms odd_free_wins
#print axioms same_universal_pair
#print axioms same_mate_pair
#print axioms different_type_pair
#print axioms same_component_mate_pair

-- A board is a disjoint union of literal finite graphs. Each vertex consists
-- of a component index and an element of Fin n. GMove is exactly legal Snort
-- on this disjoint union, using the complement relation of each component.
structure Comp (n : Nat) where
  mu : Mate n
  imp : Bool
  invol : Invol mu
  universal : ∃ x, mu x = x
  flag : imp = true ↔ HasMate mu

abbrev CPos (n : Nat) := Comp n × Pos n

inductive GMove (n : Nat) (c : Bool) : List (CPos n) → List (CPos n) → Prop where
  | head {A : Comp n} {p : Pos n} {x : Fin n} {L : List (CPos n)} :
      Legal A.mu p c x → GMove n c ((A,p)::L) ((A,add p c x)::L)
  | tail {a : CPos n} {L L' : List (CPos n)} : GMove n c L L' → GMove n c (a::L) (a::L')

inductive BoardRep (n : Nat) : List (CPos n) → List Local → Prop where
  | nil : BoardRep n [] []
  | cons {A : Comp n} {p : Pos n} {s : Local} {Q : List (CPos n)} {L : List Local} :
      Rep A.mu A.imp p s → BoardRep n Q L → BoardRep n ((A,p)::Q) (s::L)

theorem global_forward {n : Nat} (hn : 2 ≤ n) {P Q : List (CPos n)} {L : List Local} {c : Bool}
    (hr : BoardRep n P L) (hm : GMove n c P Q) :
    ∃ K, BoardMove n c L K ∧ BoardRep n Q K := by
  induction hm generalizing L with
  | head h =>
    cases hr with
    | cons hrep htail =>
      obtain ⟨t,ht,hr'⟩ := local_forward hn (Comp.invol _) (Comp.flag _) hrep h
      exact ⟨_,BoardMove.head ht,BoardRep.cons hr' htail⟩
  | tail h ih =>
    cases hr with
    | cons hrep htail =>
      obtain ⟨K,hK,hr'⟩ := ih htail
      exact ⟨_,BoardMove.tail hK,BoardRep.cons hrep hr'⟩

theorem global_backward {n : Nat} (hn : 2 ≤ n) {P : List (CPos n)} {L K : List Local} {c : Bool}
    (hr : BoardRep n P L) (hm : BoardMove n c L K) :
    ∃ Q, GMove n c P Q ∧ BoardRep n Q K := by
  induction hm generalizing P with
  | head h =>
    cases hr with
    | cons hrep htail =>
      obtain ⟨x,hx,hr'⟩ := local_backward hn (Comp.invol _) (Comp.universal _) (Comp.flag _) hrep h
      exact ⟨_,GMove.head hx,BoardRep.cons hr' htail⟩
  | tail h ih =>
    cases hr with
    | cons hrep htail =>
      obtain ⟨Q,hQ,hr'⟩ := ih htail
      exact ⟨_,GMove.tail hQ,BoardRep.cons hrep hr'⟩

def GWin (n : Nat) : Nat → Bool → List (CPos n) → Prop
  | 0, _, _ => False
  | k+1, c, P => ∃ Q, GMove n c P Q ∧ ¬ GWin n k (!c) Q

-- All-fuel bisimulation, with no assumption that a player follows the
-- proposed strategy. Every legal choice on either board is accounted for.
theorem win_equiv {n : Nat} (hn : 2 ≤ n) (fuel : Nat) {c : Bool} {P : List (CPos n)}
    {L : List Local} (hr : BoardRep n P L) : GWin n fuel c P ↔ Win n fuel c L := by
  induction fuel generalizing c P L with
  | zero => rfl
  | succ k ih =>
    constructor
    · rintro ⟨Q,hm,hlose⟩
      obtain ⟨K,hK,hr'⟩ := global_forward hn hr hm
      exact ⟨K,hK,fun hw => hlose ((ih hr').2 hw)⟩
    · rintro ⟨K,hm,hlose⟩
      obtain ⟨Q,hQ,hr'⟩ := global_backward hn hr hm
      exact ⟨Q,hQ,fun hw => hlose ((ih hr').1 hw)⟩

theorem fuel_equiv {n : Nat} (hn : 2 ≤ n) (f g : Nat) {c : Bool} {L : List Local}
    (hf : boardRank n L ≤ f) (hg : boardRank n L ≤ g) : Win n f c L ↔ Win n g c L := by
  induction f generalizing g c L with
  | zero =>
    cases g with
    | zero => rfl
    | succ g =>
      constructor
      · exact False.elim
      · rintro ⟨K,hm,_⟩
        have := board_move_decreases hn hm
        omega
  | succ f ih =>
    cases g with
    | zero =>
      constructor
      · rintro ⟨K,hm,_⟩
        have := board_move_decreases hn hm
        omega
      · exact False.elim
    | succ g =>
      constructor
      · rintro ⟨K,hm,hlose⟩
        have := board_move_decreases hn hm
        exact ⟨K,hm,fun hw => hlose ((ih g (by omega) (by omega)).2 hw)⟩
      · rintro ⟨K,hm,hlose⟩
        have := board_move_decreases hn hm
        exact ⟨K,hm,fun hw => hlose ((ih g (by omega) (by omega)).1 hw)⟩

def initial {n : Nat} (cs : List (Comp n)) : List (CPos n) := cs.map (fun A => (A,fun _ => []))
def flags {n : Nat} (cs : List (Comp n)) : List Bool := cs.map Comp.imp

theorem initial_rep {n : Nat} (cs : List (Comp n)) : BoardRep n (initial cs) (freeBoard (flags cs)) := by
  induction cs with
  | nil => exact BoardRep.nil
  | cons A cs ih => exact BoardRep.cons (Rep.free (fun _ => rfl)) ih

theorem rank_free (n : Nat) (ts : List Bool) : boardRank n (freeBoard ts) = n*ts.length := by
  induction ts with
  | nil => simp [freeBoard,boardRank]
  | cons t ts ih =>
    change n + boardRank n (freeBoard ts) = n * (ts.length+1)
    rw [ih,Nat.mul_succ,Nat.add_comm]

-- The exact initially uncolored P/N classification, all n and k, with the
-- full legal-move bound n*k (one new vertex per turn).
theorem literal_initial {n : Nat} (hn : 2 ≤ n) (cs : List (Comp n)) (c : Bool) :
    GWin n (n*cs.length) c (initial cs) ↔ cs.length % 2 = 1 := by
  rw [win_equiv hn _ (initial_rep cs)]
  have he : (flags cs).length = cs.length := by simp [flags]
  have hb : boardRank n (freeBoard (flags cs)) ≤ n*cs.length := by rw [rank_free,he]; exact Nat.le_refl _
  constructor
  · intro hw
    apply Classical.byContradiction
    intro h
    have hz : (flags cs).length % 2 = 0 := by omega
    exact even_free_loses hn c (flags cs) hz _ hb hw
  · intro h
    exact odd_free_wins hn c (flags cs) (by omega) _ hb

-- Post-pair outcomes in literal graph positions, not just abstract states.
def pairPos {n : Nat} (A B : Comp n) (x y : Fin n) (cs : List (Comp n)) : List (CPos n) :=
    (A,add (fun _ => []) false x)::(B,add (fun _ => []) true y)::initial cs

def sameCompPos {n : Nat} (A : Comp n) (x y : Fin n) (cs : List (Comp n)) : List (CPos n) :=
    (A,add (add (fun _ => []) false x) true y)::initial cs

def GPPosition {n : Nat} (fuel : Nat) (P : List (CPos n)) : Prop := ∀ c : Bool, ¬ GWin n fuel c P

theorem pair_sameU_rep {n : Nat} (A B : Comp n) (x y : Fin n) (cs : List (Comp n))
    (hx : A.mu x = x) (hy : B.mu y = y) :
    BoardRep n (pairPos A B x y cs) (owned false (n-1)::owned true (n-1)::freeBoard (flags cs)) :=
  BoardRep.cons (free_take_universal (fun _ => rfl) false x hx)
    (BoardRep.cons (free_take_universal (fun _ => rfl) true y hy) (initial_rep cs))

theorem pair_sameM_rep {n : Nat} (A B : Comp n) (x y : Fin n) (cs : List (Comp n))
    (hx : A.mu x ≠ x) (hy : B.mu y ≠ y) :
    BoardRep n (pairPos A B x y cs) (hot false (n-2)::hot true (n-2)::freeBoard (flags cs)) :=
  BoardRep.cons (free_take_mate (fun _ => rfl) false x hx)
    (BoardRep.cons (free_take_mate (fun _ => rfl) true y hy) (initial_rep cs))

theorem pair_diffUM_rep {n : Nat} (A B : Comp n) (x y : Fin n) (cs : List (Comp n))
    (hx : A.mu x = x) (hy : B.mu y ≠ y) :
    BoardRep n (pairPos A B x y cs) (owned false (n-1)::hot true (n-2)::freeBoard (flags cs)) :=
  BoardRep.cons (free_take_universal (fun _ => rfl) false x hx)
    (BoardRep.cons (free_take_mate (fun _ => rfl) true y hy) (initial_rep cs))

theorem pair_diffMU_rep {n : Nat} (A B : Comp n) (x y : Fin n) (cs : List (Comp n))
    (hx : A.mu x ≠ x) (hy : B.mu y = y) :
    BoardRep n (pairPos A B x y cs) (hot false (n-2)::owned true (n-1)::freeBoard (flags cs)) :=
  BoardRep.cons (free_take_mate (fun _ => rfl) false x hx)
    (BoardRep.cons (free_take_universal (fun _ => rfl) true y hy) (initial_rep cs))

theorem different_type_pair_reversed {n : Nat} (hn : 2 ≤ n) (c : Bool) (ts : List Bool)
    (he : ts.length % 2 = 0) :
    Win n (boardRank n (hot (!c) (n-2)::owned c (n-1)::freeBoard ts)) c
      (hot (!c) (n-2)::owned c (n-1)::freeBoard ts) := by
  apply winning_move hn (by omega) (BoardMove.head (Move.seize _))
  apply GoodBoard.idle
  · intro s hs; cases hs
  · apply GoodBoard.idle
    · intro s hs; cases c <;> cases hs
    · exact even_good n (!c) ts he

-- Equality of abstract rank with the literal count after two moves, except
-- in the dead case where blocked vertices need no further fuel.
theorem pair_rank_bound {n : Nat} (hn : 2 ≤ n) (ts : List Bool) (a b : Local)
    (ha : rank n a ≤ n-1) (hb : rank n b ≤ n-1) :
    boardRank n (a::b::freeBoard ts) ≤ n*(ts.length+2)-2 := by
  simp [boardRank,rank_free,Nat.mul_add] ; omega

theorem literal_pair_sameU {n : Nat} (hn : 2 ≤ n) (A B : Comp n) (x y : Fin n) (cs : List (Comp n))
    (he : cs.length % 2 = 0) (hx : A.mu x = x) (hy : B.mu y = y) :
    GPPosition (n*(cs.length+2)-2) (pairPos A B x y cs) := by
  intro c
  rw [win_equiv hn _ (pair_sameU_rep A B x y cs hx hy)]
  have hr := pair_rank_bound hn (flags cs) (owned false (n-1)) (owned true (n-1)) (by simp [rank]) (by simp [rank])
  rw [show (flags cs).length = cs.length by simp [flags]] at hr
  rw [← fuel_equiv hn _ _ (Nat.le_refl _) hr]
  exact same_universal_pair hn (flags cs) (by simpa [flags] using he) c

theorem literal_pair_sameM {n : Nat} (hn : 2 ≤ n) (A B : Comp n) (x y : Fin n) (cs : List (Comp n))
    (he : cs.length % 2 = 0) (hx : A.mu x ≠ x) (hy : B.mu y ≠ y) :
    GPPosition (n*(cs.length+2)-2) (pairPos A B x y cs) := by
  intro c
  rw [win_equiv hn _ (pair_sameM_rep A B x y cs hx hy)]
  have hr := pair_rank_bound hn (flags cs) (hot false (n-2)) (hot true (n-2)) (by simp [rank]; omega) (by simp [rank]; omega)
  rw [show (flags cs).length = cs.length by simp [flags]] at hr
  rw [← fuel_equiv hn _ _ (Nat.le_refl _) hr]
  exact same_mate_pair hn (flags cs) (by simpa [flags] using he) c

theorem literal_pair_diffUM {n : Nat} (hn : 2 ≤ n) (A B : Comp n) (x y : Fin n) (cs : List (Comp n))
    (he : cs.length % 2 = 0) (hx : A.mu x = x) (hy : B.mu y ≠ y) :
    GWin n (n*(cs.length+2)-2) false (pairPos A B x y cs) := by
  rw [win_equiv hn _ (pair_diffUM_rep A B x y cs hx hy)]
  have hr := pair_rank_bound hn (flags cs) (owned false (n-1)) (hot true (n-2)) (by simp [rank]) (by simp [rank]; omega)
  rw [show (flags cs).length = cs.length by simp [flags]] at hr
  rw [← fuel_equiv hn _ _ (Nat.le_refl _) hr]
  exact different_type_pair hn false (flags cs) (by simpa [flags] using he)

theorem literal_pair_diffMU {n : Nat} (hn : 2 ≤ n) (A B : Comp n) (x y : Fin n) (cs : List (Comp n))
    (he : cs.length % 2 = 0) (hx : A.mu x ≠ x) (hy : B.mu y = y) :
    GWin n (n*(cs.length+2)-2) true (pairPos A B x y cs) := by
  rw [win_equiv hn _ (pair_diffMU_rep A B x y cs hx hy)]
  have hr := pair_rank_bound hn (flags cs) (hot false (n-2)) (owned true (n-1)) (by simp [rank]; omega) (by simp [rank])
  rw [show (flags cs).length = cs.length by simp [flags]] at hr
  rw [← fuel_equiv hn _ _ (Nat.le_refl _) hr]
  exact different_type_pair_reversed hn true (flags cs) (by simpa [flags] using he)

theorem literal_pair_iff_same_type {n : Nat} (hn : 2 ≤ n) (A B : Comp n) (x y : Fin n) (cs : List (Comp n))
    (he : cs.length % 2 = 0) :
    GPPosition (n*(cs.length+2)-2) (pairPos A B x y cs) ↔ (A.mu x = x ↔ B.mu y = y) := by
  by_cases hx : A.mu x = x <;> by_cases hy : B.mu y = y
  · simp [hx,hy,literal_pair_sameU hn A B x y cs he hx hy]
  · simp only [hx,hy,iff_false,not_true_eq_false]; intro h; exact h false (literal_pair_diffUM hn A B x y cs he hx hy)
  · simp only [hx,hy,false_iff,not_true_eq_false,iff_false]; intro h; exact h true (literal_pair_diffMU hn A B x y cs he hx hy)
  · simp [hx,hy,literal_pair_sameM hn A B x y cs he hx hy]

theorem same_component_rep {n : Nat} (A : Comp n) (x y : Fin n) (cs : List (Comp n))
    (hxy : NearM A.mu x y) : BoardRep n (sameCompPos A x y cs) (dead::freeBoard (flags cs)) :=
  BoardRep.cons (Rep.dead x y (by simp [add]) (by simp [add]) hxy) (initial_rep cs)

theorem literal_same_component {n : Nat} (hn : 2 ≤ n) (A : Comp n) (x y : Fin n) (cs : List (Comp n))
    (ho : cs.length % 2 = 1) (hxy : NearM A.mu x y) (c : Bool) :
    GWin n (n*(cs.length+1)-2) c (sameCompPos A x y cs) := by
  rw [win_equiv hn _ (same_component_rep A x y cs hxy)]
  have hb : boardRank n (dead::freeBoard (flags cs)) ≤ n*(cs.length+1)-2 := by
    simp [boardRank,rank,rank_free,flags,Nat.mul_succ]; omega
  rw [← fuel_equiv hn _ _ (Nat.le_refl _) hb]
  exact same_component_mate_pair hn (flags cs) (by simpa [flags] using ho) c

#print axioms local_forward
#print axioms local_backward
#print axioms global_forward
#print axioms global_backward
#print axioms win_equiv
#print axioms fuel_equiv
#print axioms literal_initial
#print axioms literal_pair_iff_same_type
#print axioms literal_same_component

-- Fixed-response structure on the literal disjoint union of k components.
abbrev Vertex (k n : Nat) := Fin k × Fin n

def GM {k n : Nat} (C : Fin k → Comp n) (x y : Vertex k n) : Prop :=
    x.1 ≠ y.1 ∨ (x.1 = y.1 ∧ NearM (C x.1).mu x.2 y.2)

theorem gm_sym {k n : Nat} (C : Fin k → Comp n) (x y : Vertex k n) : GM C x y ↔ GM C y x := by
  rcases x with ⟨i,a⟩; rcases y with ⟨j,b⟩
  by_cases h : i = j
  · subst j
    simpa [GM] using (near_sym (C i).invol (x:=a) (y:=b))
  · simp [GM,h,Ne.symm h]

theorem gm_irrefl {k n : Nat} (C : Fin k → Comp n) (x : Vertex k n) : ¬ GM C x x := by simp [GM,NearM]

structure Policy {k n : Nat} (C : Fin k → Comp n) where
  f : Vertex k n → Vertex k n
  g : Vertex k n → Vertex k n
  left : ∀ x, g (f x) = x
  right : ∀ x, f (g x) = x
  legal : ∀ x, GM C x (f x)
  cross : ∀ x y, GM C x (f y) ↔ GM C y (f x)

theorem policy_twist {k n : Nat} {C : Fin k → Comp n} (P : Policy C) (x y : Vertex k n) :
    GM C (P.f x) (P.g y) ↔ GM C x y := by
  calc
    GM C (P.f x) (P.g y) ↔ GM C (P.g y) (P.f x) := gm_sym C _ _
    _ ↔ GM C x (P.f (P.g y)) := P.cross _ _
    _ ↔ GM C x y := by rw [P.right]

theorem policy_fg_component {k n : Nat} {C : Fin k → Comp n} (P : Policy C) (x : Vertex k n) :
    (P.f x).1 = (P.g x).1 := by
  apply Classical.byContradiction
  intro h
  have hm : GM C (P.f x) (P.g x) := Or.inl h
  exact gm_irrefl C x ((policy_twist P x x).1 hm)

noncomputable def universalVertex {k n : Nat} (C : Fin k → Comp n) (i : Fin k) : Fin n :=
    Classical.choose (C i).universal

theorem universalVertex_fixed {k n : Nat} (C : Fin k → Comp n) (i : Fin k) :
    (C i).mu (universalVertex C i) = universalVertex C i := Classical.choose_spec (C i).universal

theorem universal_no_internal {k n : Nat} (C : Fin k → Comp n) {x y : Vertex k n}
    (hxy : x.1 = y.1) (hx : (C x.1).mu x.2 = x.2) : ¬ GM C x y := by
  intro hm
  rcases hm with he | ⟨_,hne,hm⟩
  · exact he hxy
  · exact hne (hx.symm.trans hm)

noncomputable def sigma {k n : Nat} {C : Fin k → Comp n} (P : Policy C) (i : Fin k) : Fin k :=
    (P.f (i,universalVertex C i)).1

theorem f_component {k n : Nat} {C : Fin k → Comp n} (P : Policy C) (x : Vertex k n) :
    (P.f x).1 = sigma P x.1 := by
  let u : Vertex k n := (x.1,universalVertex C x.1)
  have hno : ¬ GM C u x := universal_no_internal C rfl (universalVertex_fixed C x.1)
  have he : (P.f u).1 = (P.g x).1 := by
    apply Classical.byContradiction
    intro h
    exact hno ((policy_twist P u x).1 (Or.inl h))
  exact (policy_fg_component P x).trans he.symm

theorem g_component {k n : Nat} {C : Fin k → Comp n} (P : Policy C) (x : Vertex k n) :
    (P.g x).1 = sigma P x.1 := (policy_fg_component P x).symm.trans (f_component P x)

theorem sigma_invol {k n : Nat} {C : Fin k → Comp n} (P : Policy C) (i : Fin k) :
    sigma P (sigma P i) = i := by
  let u : Vertex k n := (i,universalVertex C i)
  have h := f_component P (P.g u)
  rw [P.right,g_component] at h
  exact h.symm

theorem sigma_fixedfree {k n : Nat} {C : Fin k → Comp n} (P : Policy C) (i : Fin k) :
    sigma P i ≠ i := by
  intro h
  let u : Vertex k n := (i,universalVertex C i)
  have hc : u.1 = (P.f u).1 := (f_component P u).trans h |>.symm
  exact universal_no_internal C hc (universalVertex_fixed C i) (P.legal u)

-- A vertex is universal inside its own component iff its mate involution
-- fixes it. This intrinsic condition is preserved by every fixed policy.
def InternalUniversal {k n : Nat} (C : Fin k → Comp n) (x : Vertex k n) : Prop :=
    ∀ y : Vertex k n, y.1 = x.1 → ¬ GM C x y

theorem internal_universal_iff {k n : Nat} (C : Fin k → Comp n) (x : Vertex k n) :
    InternalUniversal C x ↔ (C x.1).mu x.2 = x.2 := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro hn
    let y : Vertex k n := (x.1,(C x.1).mu x.2)
    exact h y rfl (Or.inr ⟨rfl,Ne.symm hn,rfl⟩)
  · intro h y hy
    exact universal_no_internal C hy.symm h

theorem policy_universal {k n : Nat} {C : Fin k → Comp n} (P : Policy C) (x : Vertex k n) :
    InternalUniversal C (P.f x) ↔ InternalUniversal C x := by
  constructor
  · intro h y hy hm
    have hz : (P.g y).1 = (P.f x).1 := by rw [g_component,f_component,hy]
    exact h (P.g y) hz ((policy_twist P x y).2 hm)
  · intro h z hz hm
    have hcomp : (P.f z).1 = x.1 := by rw [f_component,hz,f_component,sigma_invol]
    have ht : GM C x (P.f z) := (P.cross z x).1 ((gm_sym C _ _).1 hm)
    exact h (P.f z) hcomp ht

theorem policy_mate_fixed {k n : Nat} {C : Fin k → Comp n} (P : Policy C) (x : Vertex k n) :
    (C (P.f x).1).mu (P.f x).2 = (P.f x).2 ↔ (C x.1).mu x.2 = x.2 := by
  rw [← internal_universal_iff,← internal_universal_iff]
  exact policy_universal P x

-- Explicit bijections between the component fibers; all universal-vertex
-- counts are consequently equal in a policy-paired pair of components.
def fiberF {k n : Nat} {C : Fin k → Comp n} (P : Policy C) (i : Fin k) (x : Fin n) : Fin n := (P.f (i,x)).2

def fiberG {k n : Nat} {C : Fin k → Comp n} (P : Policy C) (j : Fin k) (y : Fin n) : Fin n := (P.g (j,y)).2

theorem fiber_left {k n : Nat} {C : Fin k → Comp n} (P : Policy C) (i : Fin k) (x : Fin n) :
    fiberG P (sigma P i) (fiberF P i x) = x := by
  have he : (sigma P i,fiberF P i x) = P.f (i,x) := Prod.ext (f_component P (i,x)).symm rfl
  unfold fiberG
  rw [he,P.left]

theorem fiber_right {k n : Nat} {C : Fin k → Comp n} (P : Policy C) (i : Fin k) (y : Fin n) :
    fiberF P i (fiberG P (sigma P i) y) = y := by
  have hcomp : (P.g (sigma P i,y)).1 = i := (g_component P (sigma P i,y)).trans (sigma_invol P i)
  have he : (i,fiberG P (sigma P i) y) = P.g (sigma P i,y) := Prod.ext hcomp.symm rfl
  unfold fiberF
  rw [he,P.right]

theorem fiber_fixed_iff {k n : Nat} {C : Fin k → Comp n} (P : Policy C) (i : Fin k) (x : Fin n) :
    (C (sigma P i)).mu (fiberF P i x) = fiberF P i x ↔ (C i).mu x = x := by
  have h := policy_mate_fixed P (i,x)
  rw [f_component] at h
  exact h

def fixedList {n : Nat} (mu : Mate n) : List (Fin n) := (List.finRange n).filter (fun x => mu x == x)

theorem fixedList_mem {n : Nat} (mu : Mate n) (x : Fin n) : x ∈ fixedList mu ↔ mu x = x := by
  simp [fixedList,List.mem_finRange]

theorem fixedList_nodup {n : Nat} (mu : Mate n) : (fixedList mu).Nodup := by
  exact (List.nodup_finRange n).filter _

theorem fiber_fixed_count {k n : Nat} {C : Fin k → Comp n} (P : Policy C) (i : Fin k) :
    (fixedList (C i).mu).length = (fixedList (C (sigma P i)).mu).length := by
  let A := fixedList (C i).mu
  let B := fixedList (C (sigma P i)).mu
  let f := fiberF P i
  let g := fiberG P (sigma P i)
  have hinjf : ∀ a b, f a = f b → a = b := by
    intro a b hab
    have hh := congrArg g hab
    simpa [g,f,fiber_left] using hh
  have hinjg : ∀ a b, g a = g b → a = b := by
    intro a b hab
    have hh := congrArg f hab
    simpa [f,g,fiber_right] using hh
  have hsubf : A.map f ⊆ B := by
    intro x hx
    obtain ⟨a,ha,rfl⟩ := List.mem_map.1 hx
    exact (fixedList_mem _ _).2 ((fiber_fixed_iff P i a).2 ((fixedList_mem _ _).1 ha))
  have hsubg : B.map g ⊆ A := by
    intro x hx
    obtain ⟨b,hb,rfl⟩ := List.mem_map.1 hx
    apply (fixedList_mem _ _).2
    apply (fiber_fixed_iff P i (g b)).1
    have hfg : fiberF P i (g b) = b := fiber_right P i b
    rw [hfg]
    exact (fixedList_mem _ _).1 hb
  have hna : A.Nodup := fixedList_nodup _
  have hnb : B.Nodup := fixedList_nodup _
  have hnfa : (A.map f).Nodup := hna.map f (fun a b hab he => hab (hinjf a b he))
  have hngb : (B.map g).Nodup := hnb.map g (fun a b hab he => hab (hinjg a b he))
  have hle := hnfa.length_le_of_subset hsubf
  have hge := hngb.length_le_of_subset hsubg
  simp at hle hge
  exact Nat.le_antisymm hle hge

-- Exact policy obstruction: a fixed-point-free involution on components
-- must preserve the number of fixed vertices of their mate involutions.
theorem literal_policy_component_pairing {k n : Nat} {C : Fin k → Comp n} (P : Policy C) :
    ∃ s : Fin k → Fin k, (∀ i, s (s i) = i) ∧ (∀ i, s i ≠ i) ∧
      (∀ i, (fixedList (C i).mu).length = (fixedList (C (s i)).mu).length) ∧
      (∀ x, (P.f x).1 = s x.1) :=
  ⟨sigma P,sigma_invol P,sigma_fixedfree P,fiber_fixed_count P,f_component P⟩

#print axioms policy_twist
#print axioms literal_policy_component_pairing

-- Conversely, equal numbers of fixed vertices imply conjugacy of the mate
-- involutions. The finite proof is by matching the fixed vertices and the
-- smaller endpoints of nontrivial orbits in increasing-list order.
def lowList {n : Nat} (mu : Mate n) : List (Fin n) := (List.finRange n).filter (fun x => decide (x < mu x))
def highList {n : Nat} (mu : Mate n) : List (Fin n) := (List.finRange n).filter (fun x => decide (mu x < x))

theorem low_mem {n : Nat} (mu : Mate n) (x : Fin n) : x ∈ lowList mu ↔ x < mu x := by simp [lowList,List.mem_finRange]
theorem high_mem {n : Nat} (mu : Mate n) (x : Fin n) : x ∈ highList mu ↔ mu x < x := by simp [highList,List.mem_finRange]
theorem low_nodup {n : Nat} (mu : Mate n) : (lowList mu).Nodup := (List.nodup_finRange n).filter _
theorem high_nodup {n : Nat} (mu : Mate n) : (highList mu).Nodup := (List.nodup_finRange n).filter _

theorem low_high_eq {n : Nat} {mu : Mate n} (hi : Invol mu) : (lowList mu).length = (highList mu).length := by
  have hinj : ∀ a b, mu a = mu b → a = b := by intro a b h; rw [← hi a,← hi b,h]
  have hs₁ : (lowList mu).map mu ⊆ highList mu := by
    intro x hx
    obtain ⟨a,ha,rfl⟩ := List.mem_map.1 hx
    apply (high_mem _ _).2
    rw [hi]; exact (low_mem _ _).1 ha
  have hs₂ : (highList mu).map mu ⊆ lowList mu := by
    intro x hx
    obtain ⟨a,ha,rfl⟩ := List.mem_map.1 hx
    apply (low_mem _ _).2
    rw [hi]; exact (high_mem _ _).1 ha
  have hnd₁ : ((lowList mu).map mu).Nodup := (low_nodup mu).map mu (fun a b hab he => hab (hinj a b he))
  have hnd₂ : ((highList mu).map mu).Nodup := (high_nodup mu).map mu (fun a b hab he => hab (hinj a b he))
  have hle := hnd₁.length_le_of_subset hs₁
  have hge := hnd₂.length_le_of_subset hs₂
  simp at hle hge
  exact Nat.le_antisymm hle hge

theorem orbit_partition {n : Nat} (mu : Mate n) (L : List (Fin n)) :
    (L.filter (fun x => mu x == x)).length + (L.filter (fun x => decide (x < mu x))).length +
      (L.filter (fun x => decide (mu x < x))).length = L.length := by
  induction L with
  | nil => simp
  | cons x L ih =>
    have he : x = mu x ∨ x < mu x ∨ mu x < x := by omega
    rcases he with he | hlt | hgt
    · have hnot₁ : ¬ x < mu x := by omega
      have hnot₂ : ¬ mu x < x := by omega
      have he' : mu x = x := he.symm
      simp [he',hnot₁,hnot₂]
      omega
    · have hne : mu x ≠ x := by omega
      have hnot : ¬ mu x < x := by omega
      simp [List.filter_cons,hlt,hne,hnot] at *
      omega
    · have hne : mu x ≠ x := by omega
      have hnot : ¬ x < mu x := by omega
      simp [List.filter_cons,hgt,hne,hnot] at *
      omega

theorem orbit_count {n : Nat} {mu : Mate n} (hi : Invol mu) :
    (fixedList mu).length + 2*(lowList mu).length = n := by
  have h := orbit_partition mu (List.finRange n)
  change (fixedList mu).length + (lowList mu).length + (highList mu).length = (List.finRange n).length at h
  rw [← low_high_eq hi] at h
  simp at h; omega

def transfer {n : Nat} (A B : List (Fin n)) (h : A.length = B.length) (x : Fin n) (hx : x ∈ A) : Fin n :=
    B[A.idxOf x]'(by rw [← h]; exact List.idxOf_lt_length_of_mem hx)

theorem transfer_mem {n : Nat} {A B : List (Fin n)} (h : A.length = B.length) (x : Fin n) (hx : x ∈ A) :
    transfer A B h x hx ∈ B := List.getElem_mem _

theorem transfer_back {n : Nat} {A B : List (Fin n)} (h : A.length = B.length) (hB : B.Nodup)
    (x : Fin n) (hx : x ∈ A) :
    transfer B A h.symm (transfer A B h x hx) (transfer_mem h x hx) = x := by
  let y := transfer A B h x hx
  have hy : y ∈ B := transfer_mem h x hx
  have hidx : B.idxOf y = A.idxOf x := by
    apply (List.getElem_inj hB (h₀:=List.idxOf_lt_length_of_mem hy)
      (h₁:=by rw [← h]; exact List.idxOf_lt_length_of_mem hx)).1
    exact List.getElem_idxOf _
  unfold transfer
  change A[B.idxOf y]'(by rw [hidx]; exact List.idxOf_lt_length_of_mem hx) = x
  have hfin : (⟨B.idxOf y,by rw [hidx]; exact List.idxOf_lt_length_of_mem hx⟩ : Fin A.length) =
      ⟨A.idxOf x,List.idxOf_lt_length_of_mem hx⟩ := Fin.ext hidx
  calc
    _ = A[A.idxOf x]'(List.idxOf_lt_length_of_mem hx) := congrArg A.get hfin
    _ = x := List.getElem_idxOf _

-- This explicit finite graph isomorphism carries matched endpoints to
-- matched endpoints and fixed vertices to fixed vertices.
def mateIso {n : Nat} (mu nu : Mate n) (hi : Invol mu)
    (hf : (fixedList mu).length = (fixedList nu).length)
    (hl : (lowList mu).length = (lowList nu).length) (x : Fin n) : Fin n :=
  if hx : mu x = x then transfer (fixedList mu) (fixedList nu) hf x ((fixedList_mem mu x).2 hx)
  else if hx' : x < mu x then transfer (lowList mu) (lowList nu) hl x ((low_mem mu x).2 hx')
  else nu (transfer (lowList mu) (lowList nu) hl (mu x) ((low_mem mu (mu x)).2 (by rw [hi]; omega)))

theorem mateIso_low {n : Nat} {mu nu : Mate n} (hi : Invol mu)
    (hf : (fixedList mu).length = (fixedList nu).length) (hl : (lowList mu).length = (lowList nu).length)
    {x : Fin n} (hx : x < mu x) :
    mateIso mu nu hi hf hl x = transfer (lowList mu) (lowList nu) hl x ((low_mem mu x).2 hx) := by
  have hne : mu x ≠ x := by omega
  simp [mateIso,hne,hx]

theorem mateIso_fixed {n : Nat} {mu nu : Mate n} (hi : Invol mu)
    (hf : (fixedList mu).length = (fixedList nu).length) (hl : (lowList mu).length = (lowList nu).length)
    {x : Fin n} (hx : mu x = x) :
    mateIso mu nu hi hf hl x = transfer (fixedList mu) (fixedList nu) hf x ((fixedList_mem mu x).2 hx) := by
  simp [mateIso,hx]

theorem mateIso_high {n : Nat} {mu nu : Mate n} (hi : Invol mu)
    (hf : (fixedList mu).length = (fixedList nu).length) (hl : (lowList mu).length = (lowList nu).length)
    {x : Fin n} (hx : mu x < x) :
    mateIso mu nu hi hf hl x = nu (transfer (lowList mu) (lowList nu) hl (mu x) ((low_mem mu (mu x)).2 (by rw [hi]; exact hx))) := by
  have hne : mu x ≠ x := by omega
  have hnot : ¬ x < mu x := by omega
  simp [mateIso,hne,hnot]

theorem mateIso_commutes {n : Nat} {mu nu : Mate n} (hi : Invol mu) (hj : Invol nu)
    (hf : (fixedList mu).length = (fixedList nu).length) (hl : (lowList mu).length = (lowList nu).length)
    (x : Fin n) : mateIso mu nu hi hf hl (mu x) = nu (mateIso mu nu hi hf hl x) := by
  by_cases hx : mu x = x
  · have hmem := transfer_mem hf x ((fixedList_mem mu x).2 hx)
    have he := (fixedList_mem nu _).1 hmem
    rw [hx,mateIso_fixed hi hf hl hx,he]
  · by_cases hlo : x < mu x
    · have hhi : mu (mu x) < mu x := by rw [hi]; exact hlo
      rw [mateIso_high hi hf hl hhi,mateIso_low hi hf hl hlo]
      have he := hi x
      apply congrArg nu
      have ht : ∀ a b (hab : a = b) (ha : a ∈ lowList mu) (hb : b ∈ lowList mu),
          transfer (lowList mu) (lowList nu) hl a ha = transfer (lowList mu) (lowList nu) hl b hb := by
        intro a b hab ha hb; subst b; rfl
      exact ht _ _ he _ _
    · have hhigh : mu x < x := by omega
      have hlo' : mu x < mu (mu x) := by rw [hi]; exact hhigh
      rw [mateIso_low hi hf hl hlo',mateIso_high hi hf hl hhigh,hj]

theorem mateIso_inverse {n : Nat} {mu nu : Mate n} (hi : Invol mu) (hj : Invol nu)
    (hf : (fixedList mu).length = (fixedList nu).length) (hl : (lowList mu).length = (lowList nu).length)
    (x : Fin n) : mateIso nu mu hj hf.symm hl.symm (mateIso mu nu hi hf hl x) = x := by
  by_cases hx : mu x = x
  · rw [mateIso_fixed hi hf hl hx]
    have hm := transfer_mem hf x ((fixedList_mem mu x).2 hx)
    rw [mateIso_fixed hj hf.symm hl.symm ((fixedList_mem nu _).1 hm)]
    exact transfer_back hf (fixedList_nodup nu) x ((fixedList_mem mu x).2 hx)
  · by_cases hlo : x < mu x
    · rw [mateIso_low hi hf hl hlo]
      have hm := transfer_mem hl x ((low_mem mu x).2 hlo)
      rw [mateIso_low hj hf.symm hl.symm ((low_mem nu _).1 hm)]
      exact transfer_back hl (low_nodup nu) x ((low_mem mu x).2 hlo)
    · have hhigh : mu x < x := by omega
      have hlo' : mu x < mu (mu x) := by rw [hi]; exact hhigh
      rw [mateIso_high hi hf hl hhigh,mateIso_commutes hj hi]
      have hm := transfer_mem hl (mu x) ((low_mem mu (mu x)).2 hlo')
      rw [mateIso_low hj hf.symm hl.symm ((low_mem nu _).1 hm)]
      rw [transfer_back hl (low_nodup nu) (mu x) ((low_mem mu (mu x)).2 hlo'),hi]

theorem mateIso_target_congr {n : Nat} {mu nu nu' : Mate n} (he : nu = nu') (hi : Invol mu)
    (hf : (fixedList mu).length = (fixedList nu).length) (hl : (lowList mu).length = (lowList nu).length)
    (hf' : (fixedList mu).length = (fixedList nu').length) (hl' : (lowList mu).length = (lowList nu').length)
    (x : Fin n) : mateIso mu nu hi hf hl x = mateIso mu nu' hi hf' hl' x := by
  subst nu'; rfl

structure Opposition {k n : Nat} (C : Fin k → Comp n) where
  o : Vertex k n → Vertex k n
  invol : ∀ x, o (o x) = x
  legal : ∀ x, GM C x (o x)
  preserves : ∀ x y, GM C (o x) (o y) ↔ GM C x y

def opposition_policy {k n : Nat} {C : Fin k → Comp n} (O : Opposition C) : Policy C where
  f := O.o
  g := O.o
  left := O.invol
  right := O.invol
  legal := O.legal
  cross := by
    intro x y
    have h := O.preserves x (O.o y)
    rw [O.invol] at h
    exact h.symm.trans (gm_sym C _ _)

-- Build a graph opposition from a component pairing preserving fixed counts.
noncomputable def pairing_opposition {k n : Nat} {C : Fin k → Comp n} (s : Fin k → Fin k)
    (hs : ∀ i, s (s i) = i) (hfree : ∀ i, s i ≠ i)
    (hf : ∀ i, (fixedList (C i).mu).length = (fixedList (C (s i)).mu).length) : Opposition C := by
  have hl : ∀ i, (lowList (C i).mu).length = (lowList (C (s i)).mu).length := by
    intro i
    have h₁ := orbit_count (C i).invol
    have h₂ := orbit_count (C (s i)).invol
    have h₃ := hf i
    omega
  let F : ∀ i, Fin n → Fin n := fun i => mateIso (C i).mu (C (s i)).mu (C i).invol (hf i) (hl i)
  have hF : ∀ i x, F (s i) (F i x) = x := by
    intro i x
    dsimp [F]
    have he := mateIso_inverse (C i).invol (C (s i)).invol (hf i) (hl i) x
    -- Dependent proof arguments are irrelevant; rewriting the paired
    -- component identity makes this exactly the inverse map above.
    have hEq : (C (s (s i))).mu = (C i).mu := congrArg (fun j => (C j).mu) (hs i)
    rw [mateIso_target_congr hEq _ _ _ (hf i).symm (hl i).symm]
    exact he
  have hcomm : ∀ i x, F i ((C i).mu x) = (C (s i)).mu (F i x) := by
    intro i x; exact mateIso_commutes (C i).invol (C (s i)).invol (hf i) (hl i) x
  have hinj : ∀ i a b, F i a = F i b → a = b := by
    intro i a b he
    have hh := congrArg (F (s i)) he
    rw [hF,hF] at hh
    exact hh
  let o : Vertex k n → Vertex k n := fun x => (s x.1,F x.1 x.2)
  refine { o := o, invol := ?_, legal := ?_, preserves := ?_ }
  · intro x
    exact Prod.ext (hs x.1) (hF x.1 x.2)
  · intro x
    exact Or.inl (Ne.symm (hfree x.1))
  · intro x y
    rcases x with ⟨i,a⟩; rcases y with ⟨j,b⟩
    by_cases hij : i = j
    · subst j
      change GM C (s i,F i a) (s i,F i b) ↔ GM C (i,a) (i,b)
      simp only [GM,Prod.fst,Prod.snd,ne_eq,not_true_eq_false,true_and,false_or]
      constructor
      · rintro ⟨hne,hm⟩
        refine ⟨fun h => hne (congrArg (F i) h),?_⟩
        rw [← hcomm] at hm
        exact hinj i _ _ hm
      · rintro ⟨hne,hm⟩
        refine ⟨fun h => hne (hinj i _ _ h),?_⟩
        rw [← hcomm,hm]
    · have hsij : s i ≠ s j := by intro h; exact hij (by rw [← hs i,← hs j,h])
      change GM C (s i,F i a) (s j,F j b) ↔ GM C (i,a) (j,b)
      simp [GM,hij,hsij]

-- Complete exact criterion, with no counting/parity assumptions hidden in
-- the construction. Equivalently, each component type occurs evenly often.
theorem literal_policy_iff_pairing {k n : Nat} (C : Fin k → Comp n) :
    Nonempty (Policy C) ↔ ∃ s : Fin k → Fin k, (∀ i, s (s i) = i) ∧ (∀ i, s i ≠ i) ∧
      (∀ i, (fixedList (C i).mu).length = (fixedList (C (s i)).mu).length) := by
  constructor
  · rintro ⟨P⟩
    obtain ⟨s,h₁,h₂,h₃,_⟩ := literal_policy_component_pairing P
    exact ⟨s,h₁,h₂,h₃⟩
  · rintro ⟨s,h₁,h₂,h₃⟩
    exact ⟨opposition_policy (pairing_opposition s h₁ h₂ h₃)⟩

theorem literal_policy_iff_opposition {k n : Nat} (C : Fin k → Comp n) :
    Nonempty (Policy C) ↔ Nonempty (Opposition C) := by
  constructor
  · intro h
    obtain ⟨s,h₁,h₂,h₃⟩ := (literal_policy_iff_pairing C).1 h
    exact ⟨pairing_opposition s h₁ h₂ h₃⟩
  · rintro ⟨O⟩; exact ⟨opposition_policy O⟩

#print axioms mateIso_inverse
#print axioms mateIso_commutes
#print axioms literal_policy_iff_pairing
#print axioms literal_policy_iff_opposition

-- Explicit cardinal versions of the response-cover and policy criteria.
def TypeCover {k n : Nat} (C : Fin k → Comp n) : Prop :=
    ∀ (i : Fin k) (x : Fin n), ∃ (j : Fin k) (y : Fin n), j ≠ i ∧ ((C i).mu x = x ↔ (C j).mu y = y)

def impList {k n : Nat} (C : Fin k → Comp n) : List (Fin k) :=
    (List.finRange k).filter (fun i => (C i).imp)

theorem imp_mem {k n : Nat} (C : Fin k → Comp n) (i : Fin k) : i ∈ impList C ↔ (C i).imp = true := by
  simp [impList,List.mem_finRange]

theorem other_index {k : Nat} (hk : 2 ≤ k) (i : Fin k) : ∃ j, j ≠ i := by
  obtain ⟨j,hj⟩ := fresh_exists (n:=k) (A:=[i]) (by simp; omega)
  exact ⟨j,by simpa using hj⟩

theorem typeCover_iff_imperfect_partner {k n : Nat} (hk : 2 ≤ k) (C : Fin k → Comp n) :
    TypeCover C ↔ ∀ i, (C i).imp = true → ∃ j, j ≠ i ∧ (C j).imp = true := by
  constructor
  · intro h i hi
    obtain ⟨x,hx⟩ := (C i).flag.1 hi
    obtain ⟨j,y,hne,hiff⟩ := h i x
    exact ⟨j,hne,(C j).flag.2 ⟨y,fun hy => hx (hiff.2 hy)⟩⟩
  · intro h i x
    by_cases hx : (C i).mu x = x
    · obtain ⟨j,hne⟩ := other_index hk i
      obtain ⟨y,hy⟩ := (C j).universal
      exact ⟨j,y,hne,by simp [hx,hy]⟩
    · obtain ⟨j,hne,hj⟩ := h i ((C i).flag.2 ⟨x,hx⟩)
      obtain ⟨y,hy⟩ := (C j).flag.1 hj
      exact ⟨j,y,hne,by simp [hx,hy]⟩

theorem no_singleton_iff_partner {α : Type} (L : List α) (hnd : L.Nodup) :
    (∀ x, x ∈ L → ∃ y, y ∈ L ∧ y ≠ x) ↔ L.length ≠ 1 := by
  cases L with
  | nil => simp
  | cons a L =>
    cases L with
    | nil =>
      constructor
      · intro h
        obtain ⟨y,hy,hn⟩ := h a (by simp)
        exact False.elim (hn (by simpa using hy))
      · simp
    | cons b L =>
      have hab : a ≠ b := by
        intro h; subst b; simp at hnd
      constructor
      · intro _; simp
      · intro _ x hx
        by_cases he : x = a
        · exact ⟨b,by simp,by intro h; exact hab (he.symm.trans h.symm)⟩
        · exact ⟨a,by simp,Ne.symm he⟩

-- Combined with literal_initial and literal_pair_iff_same_type, this is the
-- complete response-cover classification for the nonempty equal-order union.
theorem literal_cover_iff_count {k n : Nat} (hk : 2 ≤ k) (C : Fin k → Comp n) :
    TypeCover C ↔ (impList C).length ≠ 1 := by
  rw [typeCover_iff_imperfect_partner hk]
  have hd : (impList C).Nodup := (List.nodup_finRange k).filter _
  rw [← no_singleton_iff_partner _ hd]
  constructor
  · intro h i hi
    obtain ⟨j,hne,hj⟩ := h i ((imp_mem C i).1 hi)
    exact ⟨j,(imp_mem C j).2 hj,hne⟩
  · intro h i hi
    obtain ⟨j,hj,hne⟩ := h i ((imp_mem C i).2 hi)
    exact ⟨j,hne,(imp_mem C j).1 hj⟩

def typ {k n : Nat} (C : Fin k → Comp n) (i : Fin k) : Nat := (fixedList (C i).mu).length

def typeList {k n : Nat} (C : Fin k → Comp n) (t : Nat) : List (Fin k) :=
    (List.finRange k).filter (fun i => typ C i == t)

theorem type_mem {k n : Nat} (C : Fin k → Comp n) (t : Nat) (i : Fin k) : i ∈ typeList C t ↔ typ C i = t := by
  simp [typeList,List.mem_finRange]

theorem type_nodup {k n : Nat} (C : Fin k → Comp n) (t : Nat) : (typeList C t).Nodup :=
    (List.nodup_finRange k).filter _

-- A finite stable list under a fixed-point-free involution has even length.
theorem stable_even {k : Nat} (s : Fin k → Fin k) (hs : Invol s) (hfree : ∀ i, s i ≠ i)
    (L : List (Fin k)) (hnd : L.Nodup) (hstable : ∀ x, x ∈ L → s x ∈ L) : L.length % 2 = 0 := by
  let A := L.filter (fun x => decide (x < s x))
  let B := L.filter (fun x => decide (s x < x))
  have hA : ∀ x, x ∈ A ↔ x ∈ L ∧ x < s x := by intro x; simp [A]
  have hB : ∀ x, x ∈ B ↔ x ∈ L ∧ s x < x := by intro x; simp [B]
  have hinj : ∀ a b, s a = s b → a = b := by intro a b h; rw [← hs a,← hs b,h]
  have hsA : A.map s ⊆ B := by
    intro x hx
    obtain ⟨a,ha,rfl⟩ := List.mem_map.1 hx
    obtain ⟨ha',hlt⟩ := (hA a).1 ha
    exact (hB _).2 ⟨hstable _ ha',by rw [hs]; exact hlt⟩
  have hsB : B.map s ⊆ A := by
    intro x hx
    obtain ⟨a,ha,rfl⟩ := List.mem_map.1 hx
    obtain ⟨ha',hlt⟩ := (hB a).1 ha
    exact (hA _).2 ⟨hstable _ ha',by rw [hs]; exact hlt⟩
  have hnA : (A.map s).Nodup := (hnd.filter _).map s (fun a b hab he => hab (hinj a b he))
  have hnB : (B.map s).Nodup := (hnd.filter _).map s (fun a b hab he => hab (hinj a b he))
  have hle := hnA.length_le_of_subset hsA
  have hge := hnB.length_le_of_subset hsB
  simp at hle hge
  have hfix : L.filter (fun x => s x == x) = [] := by
    simp [hfree]
  have hsum := orbit_partition s L
  change (L.filter (fun x => s x == x)).length + A.length + B.length = L.length at hsum
  rw [hfix] at hsum
  simp at hsum
  omega

theorem pairing_counts_even {k n : Nat} (C : Fin k → Comp n) (s : Fin k → Fin k)
    (hs : Invol s) (hfree : ∀ i, s i ≠ i) (hpres : ∀ i, typ C i = typ C (s i)) (t : Nat) :
    (typeList C t).length % 2 = 0 := by
  apply stable_even s hs hfree _ (type_nodup C t)
  intro x hx
  exact (type_mem C t (s x)).2 ((hpres x).symm.trans ((type_mem C t x).1 hx))

def adjacentRank (r : Nat) : Nat := if r % 2 = 0 then r+1 else r-1

theorem adjacentRank_bound {r m : Nat} (hr : r < m) (hm : m % 2 = 0) : adjacentRank r < m := by
  unfold adjacentRank
  split <;> omega

theorem adjacentRank_invol (r : Nat) : adjacentRank (adjacentRank r) = r := by
  unfold adjacentRank
  split <;> split <;> omega

theorem adjacentRank_ne (r : Nat) : adjacentRank r ≠ r := by
  unfold adjacentRank
  split <;> omega

-- In a nodup list, the adjacent-index involution gives a pairing.
def adjacentPair {k : Nat} (L : List (Fin k)) (he : L.length % 2 = 0) (x : Fin k) (hx : x ∈ L) : Fin k :=
    L[adjacentRank (L.idxOf x)]'(adjacentRank_bound (List.idxOf_lt_length_of_mem hx) he)

theorem adjacentPair_mem {k : Nat} (L : List (Fin k)) (he : L.length % 2 = 0) (x : Fin k) (hx : x ∈ L) :
    adjacentPair L he x hx ∈ L := List.getElem_mem _

theorem adjacentPair_idx {k : Nat} (L : List (Fin k)) (hd : L.Nodup) (he : L.length % 2 = 0) (x : Fin k) (hx : x ∈ L) :
    L.idxOf (adjacentPair L he x hx) = adjacentRank (L.idxOf x) := by
  apply (List.Nodup.getElem_inj hd (hi:=List.idxOf_lt_length_of_mem (adjacentPair_mem L he x hx))
    (hj:=adjacentRank_bound (List.idxOf_lt_length_of_mem hx) he)).1
  exact List.getElem_idxOf _

theorem adjacentPair_ne {k : Nat} (L : List (Fin k)) (hd : L.Nodup) (he : L.length % 2 = 0) (x : Fin k) (hx : x ∈ L) :
    adjacentPair L he x hx ≠ x := by
  intro h
  have hidx := adjacentPair_idx L hd he x hx
  rw [h] at hidx
  exact adjacentRank_ne _ hidx.symm

theorem adjacentPair_invol {k : Nat} (L : List (Fin k)) (hd : L.Nodup) (he : L.length % 2 = 0) (x : Fin k) (hx : x ∈ L) :
    adjacentPair L he (adjacentPair L he x hx) (adjacentPair_mem L he x hx) = x := by
  let y := adjacentPair L he x hx
  have hidx := adjacentPair_idx L hd he x hx
  have hidx2 : adjacentRank (L.idxOf y) = L.idxOf x := by
    rw [show L.idxOf y = adjacentRank (L.idxOf x) from hidx,adjacentRank_invol]
  change L[adjacentRank (L.idxOf y)]'(adjacentRank_bound (List.idxOf_lt_length_of_mem (adjacentPair_mem L he x hx)) he) = x
  have hfin : (⟨adjacentRank (L.idxOf y),adjacentRank_bound (List.idxOf_lt_length_of_mem (adjacentPair_mem L he x hx)) he⟩ : Fin L.length) =
      ⟨L.idxOf x,List.idxOf_lt_length_of_mem hx⟩ := Fin.ext hidx2
  calc
    _ = L[L.idxOf x]'(List.idxOf_lt_length_of_mem hx) := congrArg L.get hfin
    _ = x := List.getElem_idxOf _

def pairingFromCounts {k n : Nat} (C : Fin k → Comp n) (he : ∀ t, (typeList C t).length % 2 = 0) (x : Fin k) : Fin k :=
    adjacentPair (typeList C (typ C x)) (he (typ C x)) x ((type_mem C (typ C x) x).2 rfl)

theorem count_pair_preserves {k n : Nat} (C : Fin k → Comp n) (he : ∀ t, (typeList C t).length % 2 = 0) (x : Fin k) :
    typ C x = typ C (pairingFromCounts C he x) := by
  symm
  exact (type_mem C (typ C x) _).1 (adjacentPair_mem _ _ _ _)

theorem count_pair_ne {k n : Nat} (C : Fin k → Comp n) (he : ∀ t, (typeList C t).length % 2 = 0) (x : Fin k) :
    pairingFromCounts C he x ≠ x := adjacentPair_ne _ (type_nodup C _) _ _ _

theorem adjacentPair_congr {k : Nat} {L K : List (Fin k)} (h : L = K) (he : L.length % 2 = 0)
    (he' : K.length % 2 = 0) (x : Fin k) (hx : x ∈ L) (hx' : x ∈ K) :
    adjacentPair L he x hx = adjacentPair K he' x hx' := by subst K; rfl

theorem count_pair_invol {k n : Nat} (C : Fin k → Comp n) (he : ∀ t, (typeList C t).length % 2 = 0) (x : Fin k) :
    pairingFromCounts C he (pairingFromCounts C he x) = x := by
  let y := pairingFromCounts C he x
  have htype : typ C y = typ C x := (count_pair_preserves C he x).symm
  have hlist : typeList C (typ C y) = typeList C (typ C x) := congrArg (typeList C) htype
  have hy : y ∈ typeList C (typ C x) := (type_mem C (typ C x) y).2 htype
  calc
    _ = adjacentPair (typeList C (typ C y)) (he (typ C y)) y ((type_mem C (typ C y) y).2 rfl) := rfl
    _ = adjacentPair (typeList C (typ C x)) (he (typ C x)) y hy := adjacentPair_congr hlist _ _ _ _ _
    _ = x := adjacentPair_invol (typeList C (typ C x)) (type_nodup C _) (he _) x ((type_mem C (typ C x) x).2 rfl)

-- Full numerical classification: each matching-size multiplicity must be
-- even. The type count here is n-2*m, equivalent to matching size m.
theorem literal_policy_iff_even_counts {k n : Nat} (C : Fin k → Comp n) :
    Nonempty (Policy C) ↔ ∀ t, (typeList C t).length % 2 = 0 := by
  rw [literal_policy_iff_pairing]
  constructor
  · rintro ⟨s,hs,hfree,hpres⟩ t
    exact pairing_counts_even C s hs hfree hpres t
  · intro he
    exact ⟨pairingFromCounts C he,count_pair_invol C he,count_pair_ne C he,count_pair_preserves C he⟩

#print axioms literal_cover_iff_count
#print axioms literal_policy_iff_even_counts
end NearClique116
