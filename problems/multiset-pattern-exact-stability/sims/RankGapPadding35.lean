import Std

/-! Adjacent rank-gap padding for equal-population classical patterns.
All ranks are one-based; b abundance symbols surround a single rare gap. -/
namespace RankGapPadding35

-- In an m=b+1 element selected alphabet, s rare symbols form a block of
-- ranks t+1,...,t+s. The insertion gap immediately follows abundance f.
def rareRole (t s x : Nat) : Bool := decide (t < x ∧ x ≤ t+s)

theorem adjacent_gap_dichotomy (b f s t u : Nat)
    (_hf : 0 < f) (hfb : f ≤ b) (_hs : 0 < s)
    (ht : t ≤ f) (hu : u ≤ b-f) (hsize : t+s+u = b+1) :
    (t = f ∧ rareRole t s f = false) ∨
    (t < f ∧ rareRole t s f = true ∧ f < t+s) := by
  by_cases he : t = f
  · left
    exact ⟨he, by simp [rareRole, he]⟩
  · right
    refine ⟨by omega, ?_, by omega⟩
    simp [rareRole, show t < f ∧ f ≤ t+s by omega]

-- If the lower abundance subset uses all f available symbols, its ordered
-- list is exactly the original lower abundance list.
theorem filter_full_length {α : Type} (p : α → Bool) (xs : List α)
    (h : (xs.filter p).length = xs.length) : xs.filter p = xs := by
  exact List.filter_sublist.eq_of_length h

-- First rank is rare and is not the largest rare rank. A rare projection
-- beginning with the largest rank (new maximum rare first copy) is impossible.
theorem greatest_rare_first_incompatible (b f s t u : Nat) (p tail : List Nat)
    (hf : 0 < f) (hfb : f ≤ b) (hs : 0 < s)
    (ht : t ≤ f) (hu : u ≤ b-f) (hsize : t+s+u = b+1)
    (hlt : t < f) :
    (f::p).filter (rareRole t s) ≠ (t+s)::tail := by
  have h := adjacent_gap_dichotomy b f s t u hf hfb hs ht hu hsize
  rcases h with ⟨he,_⟩ | ⟨_,hr,hm⟩
  · omega
  · simp [hr, show f ≠ t+s by omega]

def beforeRare (keep : Nat → Bool) : List Nat → List Nat
  | [] => []
  | x::xs => if keep x then [] else x::beforeRare keep xs

-- When f is an abundance rank, it is the last of the t=f chosen lower
-- symbols; the required prefix literal begins with that same fixed symbol.
theorem abundance_prefix_first (f s : Nat) (p : List Nat) :
    beforeRare (rareRole f s) (f::p) = f::beforeRare (rareRole f s) p := by
  simp [beforeRare, rareRole]

-- Literal index-subsequence count, in the same convention as RunGap35.
def literalCount (p : List Nat) : List Nat → Nat
  | [] => if p.isEmpty then 1 else 0
  | a::w => match p with
    | [] => 1
    | x::xs => literalCount (x::xs) w + (if a = x then literalCount xs w else 0)

theorem prepend_omitting_symbol (x : Nat) (p pre w : List Nat)
    (h : ∀ a ∈ pre, a ≠ x) : literalCount (x::p) (pre++w) = literalCount (x::p) w := by
  induction pre with
  | nil => rfl
  | cons a pre ih =>
    have ha := h a (by simp)
    have hv : ∀ b ∈ pre, b ≠ x := fun b hb => h b (by simp [hb])
    simp [literalCount, ha, ih hv]

theorem omitted_prefix_zero (x : Nat) (p pre : List Nat)
    (h : ∀ a ∈ pre, a ≠ x) : literalCount (x::p) pre = 0 := by
  simpa [literalCount] using prepend_omitting_symbol x p pre [] h

-- A selected gap after deletion is the merger of a nonempty consecutive
-- group of old gaps, every one of which was selected. This property holds
-- because the endpoints of every surviving selected interval are retained.
structure GapGroup where
  flags : List Bool
  selected : Bool

def countTrue : List Bool → Nat
  | [] => 0
  | x::xs => (if x then 1 else 0) + countTrue xs

def validGroup (g : GapGroup) : Prop :=
  g.flags ≠ [] ∧ (g.selected = true → ∀ x ∈ g.flags, x = true)

def newCount (g : GapGroup) : Nat := if g.selected then 1 else 0

theorem true_member_positive (xs : List Bool) (h : true ∈ xs) :
    1 ≤ countTrue xs := by
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    cases x with
    | false => simp at h; simpa [countTrue] using ih h
    | true => simp [countTrue]

theorem all_true_count (xs : List Bool) (h : ∀ x ∈ xs, x = true) :
    countTrue xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, y = true := fun y hy => h y (by simp [hy])
    simp [countTrue, hx, ih ht, Nat.add_comm]

theorem group_nonincrease (g : GapGroup) (h : validGroup g) :
    newCount g ≤ countTrue g.flags := by
  cases hs : g.selected with
  | false => simp [newCount, hs]
  | true =>
    rw [all_true_count _ (h.2 hs)]
    cases hxs : g.flags with
    | nil => exact False.elim (h.1 hxs)
    | cons x xs => simp [newCount, hs]

-- A group containing a removed rare position has at least two old gaps.
-- If one old gap there was selected, at least one selected gap is lost.
theorem group_strict_loss (g : GapGroup) (h : validGroup g)
    (hlen : 2 ≤ g.flags.length) (htrue : true ∈ g.flags) :
    newCount g + 1 ≤ countTrue g.flags := by
  cases hs : g.selected with
  | false => simpa [newCount, hs] using true_member_positive g.flags htrue
  | true => simpa [newCount, hs, all_true_count _ (h.2 hs)] using hlen

def oldTotal : List GapGroup → Nat
  | [] => 0
  | g::gs => countTrue g.flags + oldTotal gs

def newTotal : List GapGroup → Nat
  | [] => 0
  | g::gs => newCount g + newTotal gs

theorem groups_nonincrease (gs : List GapGroup)
    (h : ∀ g ∈ gs, validGroup g) : newTotal gs ≤ oldTotal gs := by
  induction gs with
  | nil => exact Nat.le_refl 0
  | cons g gs ih =>
    have hg := group_nonincrease g (h g (by simp))
    have ht := ih (fun g hg => h g (by simp [hg]))
    simp only [newTotal, oldTotal]
    omega

theorem delete_inactive_loses_gap (gs : List GapGroup)
    (h : ∀ g ∈ gs, validGroup g)
    (hex : ∃ g ∈ gs, 2 ≤ g.flags.length ∧ true ∈ g.flags) :
    newTotal gs + 1 ≤ oldTotal gs := by
  induction gs with
  | nil => simp at hex
  | cons g gs ih =>
    have hg := h g (by simp)
    have ht : ∀ g ∈ gs, validGroup g := fun g hg => h g (by simp [hg])
    obtain ⟨a,ha,hl,hm⟩ := hex
    rcases List.mem_cons.mp ha with he | he
    · subst a
      have h1 := group_strict_loss g hg hl hm
      have h2 := groups_nonincrease gs ht
      simp only [newTotal, oldTotal]
      omega
    · have h1 := group_nonincrease g hg
      have h2 := ih ht ⟨a,he,hl,hm⟩
      simp only [newTotal, oldTotal]
      omega

theorem old_free_stays_free (g : GapGroup) (h : validGroup g)
    (hf : false ∈ g.flags) : g.selected = false := by
  cases hs : g.selected with
  | false => rfl
  | true => have hh := h.2 hs false hf; contradiction

theorem deletion_defect_nonincrease (n j j' : Nat)
    (hn : 0 < n) (hj : n ≤ j) (hloss : j'+1 ≤ j) :
    j'-(n-1) ≤ j-n := by omega

theorem padding_preserves_defect (n j r : Nat) (h : n ≤ j) :
    (j+r)-(n+r) = j-n := by omega

theorem padding_free_gaps (n q j r : Nat) (hq : 1 ≤ q) (hj : j ≤ n*q+1) :
    (n+r)*q+1-(j+r) = (n*q+1-j)+(q-1)*r := by
  have h : q*r = (q-1)*r+r := by
    calc
      q*r = ((q-1)+1)*r := by congr 1; omega
      _ = _ := by rw [Nat.add_mul, Nat.one_mul]
  rw [Nat.add_mul, Nat.mul_comm r q, h]
  omega

-- A nonempty boundary component consists of at most the ordinary
-- prefix labels' selected edges plus exceptional edges plus excess.
theorem boundary_prefix_bound (g e delta P X q d : Nat)
    (hg : g=e+delta) (he : e ≤ P+(q+1)*X)
    (hx : X ≤ 4*d) (hd : delta ≤ d) :
    g ≤ P+(q+1)*(4*d)+d := by
  have hm := Nat.mul_le_mul_left (q+1) hx
  omega

-- Once the ordinary prefix, suffix and interior labels are accounted for,
-- at most exceptional-count + defect selected gaps remain.
theorem unaccounted_gap_bound (j n d P S I X a b : Nat)
    (hj : j=n+d) (hn : n=P+S+I+X)
    (ha : P ≤ a) (hb : S ≤ b) (hx : X ≤ 4*d) :
    j-(a+b+I) ≤ 5*d := by omega

#print axioms adjacent_gap_dichotomy
#print axioms filter_full_length
#print axioms greatest_rare_first_incompatible
#print axioms abundance_prefix_first
#print axioms prepend_omitting_symbol
#print axioms omitted_prefix_zero
#print axioms group_nonincrease
#print axioms group_strict_loss
#print axioms delete_inactive_loses_gap
#print axioms old_free_stays_free
#print axioms deletion_defect_nonincrease
#print axioms padding_preserves_defect
#print axioms padding_free_gaps
#print axioms boundary_prefix_bound
#print axioms unaccounted_gap_bound
end RankGapPadding35
