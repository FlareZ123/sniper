import Std

set_option warningAsError true
namespace TournamentParity14

def colour (v : Nat) : Bool := v % 2 == 0

def arc (u v : Nat) : Bool :=
  if u < v then colour u == colour v
  else if v < u then colour u != colour v else false

theorem no_loop (u : Nat) : arc u u = false := by simp [arc]

theorem tournament (u v : Nat) (h : u ≠ v) : arc u v = !(arc v u) := by
  have hlt : u < v ∨ v < u := by omega
  rcases hlt with huv | hvu
  · have hn : ¬ v < u := by omega
    cases hu : colour u <;> cases hv : colour v <;> simp [arc, huv, hn, hu, hv]
  · have hn : ¬ u < v := by omega
    cases hu : colour u <;> cases hv : colour v <;> simp [arc, hvu, hn, hu, hv]

def indeg (X : List Nat) (v : Nat) : Nat := X.countP (fun u => arc u v)

def degreeWord (pre : List Bool) (c : Bool) (post : List Bool) : Nat :=
  pre.count c + post.count (!c)

theorem count_partition (l : List Bool) :
    l.count true + l.count false = l.length := by
  induction l with
  | nil => simp
  | cons c cs ih => cases c <;> simp <;> omega

theorem indeg_split (pre post : List Nat) (v : Nat)
    (hs : (pre ++ v :: post).Pairwise (· < ·)) :
    indeg (pre ++ v :: post) v = degreeWord (pre.map colour) (colour v) (post.map colour) := by
  have h1 := (List.pairwise_append.mp hs).2.2
  have h2 := (List.pairwise_cons.mp (List.pairwise_append.mp hs).2.1).1
  have hp : pre.countP (fun u => arc u v) = (pre.map colour).count (colour v) := by
    rw [List.count_eq_countP, List.countP_map]
    apply List.countP_congr
    intro u hu
    have huv := h1 u hu v (by simp)
    simp [arc, huv]
  have hq : post.countP (fun u => arc u v) = (post.map colour).count (!colour v) := by
    rw [List.count_eq_countP, List.countP_map]
    apply List.countP_congr
    intro u hu
    have hvu := h2 u hu
    have hn : ¬ u < v := by omega
    cases hv : colour v <;> cases hc : colour u <;> simp [arc, hvu, hn, hv, hc]
  simp [indeg, List.countP_append, no_loop, hp, hq, degreeWord]

theorem odd_comparison (pre post : List Bool) (c d : Bool)
    (h : (pre.length + 2 + post.length) % 2 = 1) :
    degreeWord pre c (d :: post) % 2 = degreeWord (pre ++ [c]) d post % 2 ↔ c ≠ d := by
  have hp := count_partition pre
  have hs := count_partition post
  cases c <;> cases d <;> simp [degreeWord, List.count_append] <;> omega

theorem even_comparison (pre post : List Bool) (c d : Bool)
    (h : (pre.length + 2 + post.length) % 2 = 0) :
    degreeWord pre c (d :: post) % 2 ≠ degreeWord (pre ++ [c]) d post % 2 := by
  have hp := count_partition pre
  have hs := count_partition post
  cases c <;> cases d <;> simp [degreeWord, List.count_append] <;> omega

theorem actual_adjacent_odd (pre post : List Nat) (v w : Nat)
    (hs : (pre ++ v :: w :: post).Pairwise (· < ·))
    (ho : (pre ++ v :: w :: post).length % 2 = 1) :
    indeg (pre ++ v :: w :: post) v % 2 = indeg (pre ++ v :: w :: post) w % 2 ↔ colour v ≠ colour w := by
  have hshape : pre ++ v :: w :: post = (pre ++ [v]) ++ w :: post := by simp
  have hsw : ((pre ++ [v]) ++ w :: post).Pairwise (· < ·) := hshape ▸ hs
  rw [indeg_split pre (w :: post) v hs]
  rw [show indeg (pre ++ v :: w :: post) w = indeg ((pre ++ [v]) ++ w :: post) w from congrArg (fun X => indeg X w) hshape]
  rw [indeg_split (pre ++ [v]) post w hsw]
  simp only [List.map_cons, List.map_append, List.map_nil]
  apply odd_comparison
  simp at ho ⊢
  omega

theorem actual_adjacent_even (pre post : List Nat) (v w : Nat)
    (hs : (pre ++ v :: w :: post).Pairwise (· < ·))
    (he : (pre ++ v :: w :: post).length % 2 = 0) :
    indeg (pre ++ v :: w :: post) v % 2 ≠ indeg (pre ++ v :: w :: post) w % 2 := by
  have hshape : pre ++ v :: w :: post = (pre ++ [v]) ++ w :: post := by simp
  have hsw : ((pre ++ [v]) ++ w :: post).Pairwise (· < ·) := hshape ▸ hs
  rw [indeg_split pre (w :: post) v hs]
  rw [show indeg (pre ++ v :: w :: post) w = indeg ((pre ++ [v]) ++ w :: post) w from congrArg (fun X => indeg X w) hshape]
  rw [indeg_split (pre ++ [v]) post w hsw]
  simp only [List.map_cons, List.map_append, List.map_nil]
  apply even_comparison
  simp at he ⊢
  omega

-- The actual uniformity predicate, with no auxiliary assumed degree identity.
def equalParity (X : List Nat) : Prop :=
  ∀ u ∈ X, ∀ v ∈ X, indeg X u % 2 = indeg X v % 2

def adjacent {α : Type} (r : α → α → Prop) : List α → Prop
  | [] => True
  | [_] => True
  | a :: b :: xs => r a b ∧ adjacent r (b :: xs)

theorem chain_head {α : Type} (f : α → Nat) (x : α) (xs : List α)
    (h : adjacent (fun a b => f a = f b) (x :: xs)) :
    ∀ y ∈ x :: xs, f x = f y := by
  induction xs generalizing x with
  | nil => simp
  | cons z zs ih =>
    intro y hy
    rcases List.mem_cons.mp hy with rfl | hy
    · rfl
    · exact h.1.trans (ih z h.2 y hy)

theorem chain_iff_all {α : Type} (f : α → Nat) (xs : List α) :
    adjacent (fun a b => f a = f b) xs ↔ ∀ u ∈ xs, ∀ v ∈ xs, f u = f v := by
  constructor
  · intro h
    cases xs with
    | nil => simp
    | cons x ys =>
      intro u hu v hv
      exact (chain_head f x ys h u hu).symm.trans (chain_head f x ys h v hv)
  · induction xs with
    | nil => simp [adjacent]
    | cons x ys ih =>
      intro h
      cases ys with
      | nil => simp [adjacent]
      | cons y zs =>
        exact ⟨h x (by simp) y (by simp), ih (fun u hu v hv => h u (by simp [hu]) v (by simp [hv]))⟩

theorem odd_chain (pre tail : List Nat)
    (hs : (pre ++ tail).Pairwise (· < ·))
    (ho : (pre ++ tail).length % 2 = 1) :
    adjacent (fun u v => indeg (pre ++ tail) u % 2 = indeg (pre ++ tail) v % 2) tail ↔
    adjacent (fun u v => colour u ≠ colour v) tail := by
  induction tail generalizing pre with
  | nil => simp [adjacent]
  | cons v xs ih =>
    cases xs with
    | nil => simp [adjacent]
    | cons w ys =>
      have hshape : pre ++ v :: w :: ys = (pre ++ [v]) ++ w :: ys := by simp
      have hs' : ((pre ++ [v]) ++ w :: ys).Pairwise (· < ·) := hshape ▸ hs
      have ho' : ((pre ++ [v]) ++ w :: ys).length % 2 = 1 := hshape ▸ ho
      have ht := ih (pre ++ [v]) hs' ho'
      rw [← hshape] at ht
      exact and_congr (actual_adjacent_odd pre ys v w hs ho) ht

theorem original_predicate (X : List Nat) (hs : X.Pairwise (· < ·)) (hne : X ≠ []) :
    equalParity X ↔ X.length % 2 = 1 ∧ adjacent (fun u v => colour u ≠ colour v) X := by
  rw [equalParity, ← chain_iff_all]
  by_cases ho : X.length % 2 = 1
  · have h := odd_chain [] X (by simpa using hs) (by simpa using ho)
    simpa [ho] using h
  · have he : X.length % 2 = 0 := by omega
    cases X with
    | nil => contradiction
    | cons v xs =>
      cases xs with
      | nil => simp at he
      | cons w ys =>
        have hbad := actual_adjacent_even [] ys v w (by simpa using hs) (by simpa using he)
        constructor
        · intro h
          exact False.elim (hbad h.1)
        · intro h
          exact False.elim (ho h.1)

#print axioms no_loop
#print axioms tournament
#print axioms indeg_split
#print axioms actual_adjacent_odd
#print axioms actual_adjacent_even
#print axioms original_predicate
end TournamentParity14
