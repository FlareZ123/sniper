import Std

namespace PavingRepeat21

set_option maxRecDepth 4096
set_option maxHeartbeats 0
-- A Boolean indicator and its product give the literal per-label count in the
-- four pairwise intersections of two ordered hyperplane pairs.
def bit (b : Bool) : Nat := if b then 1 else 0

def cross (a b c d : Bool) : Nat :=
  bit (a && c) + bit (a && d) + bit (b && c) + bit (b && d)

-- Fixed sets F and G lie in their own two hyperplanes and in the union of the
-- other pair. Three moving labels T lie in both unions and outside F and G.
theorem cross_point (a b c d f g t : Bool)
    (hf : f = true → a = true ∧ b = true ∧ (c || d) = true)
    (hg : g = true → c = true ∧ d = true ∧ (a || b) = true)
    (ht : t = true → f = false ∧ g = false ∧ (a || b) = true ∧ (c || d) = true) :
    2 * bit f + 2 * bit g + bit t ≤ cross a b c d := by
  cases f <;> cases g <;> cases t <;> cases a <;> cases b <;> cases c <;> cases d <;>
    first | decide | (simp at hf hg ht)

-- Explicit count over a finite list of labels (use a nodup enumeration of the
-- ground set to interpret this as cardinality).
def cnt {α : Type} (L : List α) (p : α → Bool) : Nat :=
  (L.map (fun x => bit (p x))).sum

theorem cross_count {α : Type} (L : List α)
    (A B C D F G T : α → Bool)
    (hf : ∀ x, F x = true → A x = true ∧ B x = true ∧ (C x || D x) = true)
    (hg : ∀ x, G x = true → C x = true ∧ D x = true ∧ (A x || B x) = true)
    (ht : ∀ x, T x = true → F x = false ∧ G x = false ∧ (A x || B x) = true ∧ (C x || D x) = true) :
    2 * cnt L F + 2 * cnt L G + cnt L T ≤
      cnt L (fun x => A x && C x) + cnt L (fun x => A x && D x) +
      cnt L (fun x => B x && C x) + cnt L (fun x => B x && D x) := by
  induction L with
  | nil => simp [cnt]
  | cons x L ih =>
    have hp := cross_point (A x) (B x) (C x) (D x) (F x) (G x) (T x) (hf x) (hg x) (ht x)
    unfold cross at hp
    simp only [cnt, List.map_cons, List.sum_cons] at ih ⊢
    omega

-- The all-present triple repair: mutual fixed-set coverage is impossible if
-- each of the four distinct hyperplane intersections has size at most r-2.
theorem no_mutual_cover {α : Type} (L : List α) (A B C D F G T : α → Bool)
    (r : Nat)
    (hf : ∀ x, F x = true → A x = true ∧ B x = true ∧ (C x || D x) = true)
    (hg : ∀ x, G x = true → C x = true ∧ D x = true ∧ (A x || B x) = true)
    (ht : ∀ x, T x = true → F x = false ∧ G x = false ∧ (A x || B x) = true ∧ (C x || D x) = true)
    (sf : cnt L F = r-2) (sg : cnt L G = r-2) (st : cnt L T = 3)
    (ac : cnt L (fun x => A x && C x) ≤ r-2)
    (ad : cnt L (fun x => A x && D x) ≤ r-2)
    (bc : cnt L (fun x => B x && C x) ≤ r-2)
    (bd : cnt L (fun x => B x && D x) ≤ r-2) : False := by
  have h := cross_count L A B C D F G T hf hg ht
  omega

-- Paving-cap saturation implies a single outside label for a tight hyperplane.
theorem at_most_one_outside (r core outside : Nat) (hr : 2 ≤ r)
    (hc : core = r-1) (hs : core+outside=r) : outside=1 := by omega

-- A core of r-2 shared fixed labels plus one additional moving label cannot
-- all lie in two distinct rank-(r-1) hyperplanes.
theorem shared_core_buffer (r fixed inter : Nat) (_hr : 2 ≤ r)
    (hf : fixed=r-2) (hi : inter≤r-2) (hcover : fixed+1≤inter) : False := by omega

-- The initial singleton pivot needs no bound on rank; the star path length
-- exactly s (including the two buffer moves) fits the 3/2 budget.
theorem star_budget (s : Nat) (hs : 3≤s) : s-2+2 ≤ 3*(s-1)/2 := by omega

theorem split_budget (s u v : Nat) (hu : 2≤u) (hv : 2≤v)
    (h : u+v≤s+1) : 3*(u-1)/2 + 3*(v-1)/2 ≤ 3*(s-1)/2 := by omega

-- A doubled four-slot residual with no cut costs three, an entire unit less
-- than the general bound; preserving the doubled slot in a chord child
-- preserves this unit in the parent when a saving is proved in that child.
theorem persistent_saving (s u v x y : Nat)
    (hu : 2≤u) (hv : 2≤v) (h : u+v≤s+1)
    (hx : x+1≤3*(u-1)/2) (hy : y≤3*(v-1)/2) :
    x+y+1≤3*(s-1)/2 := by
  have hs := split_budget s u v hu hv h
  omega

#print axioms cross_point
#print axioms cross_count
#print axioms no_mutual_cover
#print axioms at_most_one_outside
#print axioms shared_core_buffer
#print axioms star_budget
#print axioms split_budget
#print axioms persistent_saving

end PavingRepeat21
