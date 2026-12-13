import Lean

/-!
Integer algebra for stable-high-moment-cardinals-agent118.md:
exact moment reduction and support elimination for integer-weight samples.
Not a formalization of the geometric matching, conditioning, curve counts,
or Gaussian/Fock analysis.
-/
namespace Agent118.HighMoment
structure Node where
  x : Int
  y : Int
  w : Int
  deriving DecidableEq
structure AffineLine where
  a : Int
  b : Int
  c : Int
def lineEval (l : AffineLine) (x y : Int) : Int :=
  l.a*x + l.b*y + l.c
def pairLine (bx by cx cy : Int) : AffineLine :=
  ⟨by-cy, cx-bx, bx*cy-by*cx⟩
theorem pairLine_first (bx by cx cy : Int) :
    lineEval (pairLine bx by cx cy) bx by = 0 := by
  simp only [lineEval, pairLine]
  grind
theorem pairLine_second (bx by cx cy : Int) :
    lineEval (pairLine bx by cx cy) cx cy = 0 := by
  simp only [lineEval, pairLine]
  grind
theorem pairLine_origin (bx by cx cy : Int) :
    lineEval (pairLine bx by cx cy) 0 0 = bx*cy-by*cx := by
  simp [lineEval, pairLine]
def moment : List Node → Nat → Nat → Int
  | [], _, _ => 0
  | v::vs, i, j => v.w * v.x^i * v.y^j + moment vs i j
def annihilates (xs : List Node) (m : Nat) : Prop :=
  ∀ i j : Nat, i+j<m → moment xs i j=0
def reweightNode (l : AffineLine) (v : Node) : Node :=
  { v with w := v.w * lineEval l v.x v.y }
def reweight (l : AffineLine) (xs : List Node) : List Node :=
  xs.map (reweightNode l)
theorem moment_reweight (l : AffineLine) (xs : List Node) (i j : Nat) :
    moment (reweight l xs) i j =
      l.a * moment xs (i+1) j +
      l.b * moment xs i (j+1) +
      l.c * moment xs i j := by
  induction xs with
  | nil => simp [reweight, moment]
  | cons v vs ih =>
    simp only [reweight, List.map_cons, moment, reweightNode, lineEval] at *
    rw [ih]
    simp only [Int.pow_succ]
    grind
theorem annihilates_reweight (l : AffineLine) (xs : List Node) (m : Nat)
    (h : annihilates xs (m+1)) :
    annihilates (reweight l xs) m := by
  intro i j hij
  rw [moment_reweight]
  have h1 : i+1+j < m+1 := by omega
  have h2 : i+(j+1) < m+1 := by omega
  have h3 : i+j < m+1 := by omega
  rw [h (i+1) j h1, h i (j+1) h2, h i j h3]
  simp
def peel : List AffineLine → List Node → List Node
  | [], xs => xs
  | l::ls, xs => peel ls (reweight l xs)
theorem annihilates_peel (ls : List AffineLine) (xs : List Node) (m : Nat)
    (h : annihilates xs (m+ls.length)) :
    annihilates (peel ls xs) m := by
  induction ls generalizing xs with
  | nil => simpa [peel] using h
  | cons l ls ih =>
    have h' : annihilates xs ((m+ls.length)+1) := by
      simpa [List.length_cons] using h
    exact ih (reweight l xs) (annihilates_reweight l xs (m+ls.length) h')
theorem off_lines_weight_zero (ls : List AffineLine) (xs : List Node)
    (v : Node) (hv : v ∈ xs)
    (havoid : ∀ l ∈ ls, lineEval l v.x v.y ≠ 0)
    (hzero : ∀ z ∈ peel ls xs, z.w = 0) : v.w = 0 := by
  induction ls generalizing xs v with
  | nil => exact hzero v hv
  | cons l ls ih =>
    have hmem : reweightNode l v ∈ reweight l xs := by
      exact List.mem_map.mpr ⟨v,hv,rfl⟩
    have ha : ∀ k ∈ ls,
        lineEval k (reweightNode l v).x (reweightNode l v).y ≠ 0 := by
      intro k hk
      exact havoid k (List.mem_cons_of_mem l hk)
    have hz : ∀ z ∈ peel ls (reweight l xs), z.w = 0 := hzero
    have hw := ih (reweight l xs) (reweightNode l v) hmem ha hz
    have hprod : v.w * lineEval l v.x v.y = 0 := hw
    have hn : lineEval l v.x v.y ≠ 0 := havoid l (by simp)
    exact (Int.mul_eq_zero.mp hprod).resolve_right hn
theorem peeled_support_from_residual_vanishing
    (ls : List AffineLine) (xs : List Node) (m : Nat)
    (h : annihilates xs (m+ls.length))
    (residual_oracle : annihilates (peel ls xs) m →
      ∀ z ∈ peel ls xs, z.w=0) :
    ∀ v ∈ xs, (∀ l ∈ ls, lineEval l v.x v.y ≠ 0) → v.w=0 := by
  intro v hv havoid
  exact off_lines_weight_zero ls xs v hv havoid
    (residual_oracle (annihilates_peel ls xs m h))
theorem pair_single_count (k f p s : Nat)
    (hp : p = min k f)
    (hs : s = (k-p)+(f-p)) :
    p+s = max k f := by
  rcases Nat.le_total k f with h|h
  · rw [Nat.min_eq_left h] at hp
    rw [Nat.max_eq_right h]
    omega
  · rw [Nat.min_eq_right h] at hp
    rw [Nat.max_eq_left h]
    omega
end Agent118.HighMoment
