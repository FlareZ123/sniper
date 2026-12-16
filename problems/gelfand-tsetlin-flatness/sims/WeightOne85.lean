import Std

/-!
Abacus transport lemmas for the weight-one fixed-prefix theorem.
Positions are unbounded integers. A bead count at threshold t increases
by one exactly on the interval (x,x+p] when a top bead x is moved by p.
The row-by-row intersection of two diagrams is encoded by the pointwise
minimum of their threshold counts. No assumptions about finite test ranges.
-/
namespace WeightOne85

def bump (p x t : Int) : Int := if x < t ∧ t ≤ x+p then 1 else 0
def drop (u t : Int) : Int := if u = t then 1 else 0

def capCount (p x y t : Int) : Int := min (bump p x t) (bump p y t)

theorem capCount_interval (p x y t : Int) (hxy : y < x) :
    capCount p x y t = (if x < t ∧ t ≤ y+p then 1 else 0) := by
  unfold capCount bump
  split <;> split <;> split <;> omega

-- A top on the preceding runner differs by -1 modulo p. With a
-- spread < 2p, the only possible downward option is x-p-1.
theorem preceding_runner (p x y v z : Int) (hp : 2 ≤ p)
    (gap : y+1 < x) (spread : x-v < 2*p)
    (res : v = x-1+p*z) (adj : v ≤ y ∨ x ≤ v) :
    v = x-p-1 ∨ x+p-1 ≤ v := by
  by_cases hz : z ≤ -2
  · have h : 0 ≤ p*(-2-z) := Int.mul_nonneg (by omega) (by omega)
    rw [Int.mul_sub, Int.mul_neg] at h
    have : p*z ≤ -(2*p) := by omega
    omega
  · by_cases hz' : z = -1
    · left; simp [res,hz']; omega
    · have hnon : 0 ≤ z := by omega
      by_cases hz0 : z = 0
      · simp [hz0] at res
        omega
      · right
        have hprod : p ≤ p*z := by
          have h : 0 ≤ p*(z-1) := Int.mul_nonneg (by omega) (by omega)
          rw [Int.mul_sub, Int.mul_one] at h
          omega
        omega

-- Symmetric claim for the runner immediately after y.
theorem following_runner (p x y u z : Int) (hp : 2 ≤ p)
    (gap : y+1 < x) (spread : u-y < 2*p)
    (res : u = y+1+p*z) (adj : u ≤ y ∨ x ≤ u) :
    u = y+p+1 ∨ u ≤ y-p+1 := by
  have h := preceding_runner p (-y) (-x) (-u) (-z) hp (by omega)
    (by omega) (by rw [res, Int.mul_neg]; omega) (by omega)
  omega

-- Either of the two extremal runner descents exists; otherwise the
-- spread would be at least gap+2p-2 >= 2p.
theorem adjacent_top_descent (p x y v u zv zu : Int) (hp : 2 ≤ p)
    (gap : y+1 < x) (sv : x-v < 2*p) (su : u-y < 2*p)
    (spread : v-u < 2*p)
    (rv : v = x-1+p*zv) (ru : u = y+1+p*zu)
    (av : v ≤ y ∨ x ≤ v) (au : u ≤ y ∨ x ≤ u) :
    v = x-p-1 ∨ u = y+p+1 := by
  rcases preceding_runner p x y v zv hp gap sv rv av with hv|hv
  · exact Or.inl hv
  rcases following_runner p x y u zu hp gap su ru au with hu|hu
  · exact Or.inr hu
  omega

-- If the gap exceeds p, an extremal descent forces exactly p+1 and
-- connects the two chosen runners; no larger gap is possible here.
theorem large_gap_pair (p x y : Int) (hp : 2 ≤ p)
    (gap : y+p < x)
    (av : x-p-1 ≤ y ∨ x ≤ x-p-1) : x = y+p+1 := by omega

theorem large_gap_pair_right (p x y : Int) (hp : 2 ≤ p)
    (gap : y+p < x)
    (au : y+p+1 ≤ y ∨ x ≤ y+p+1) : x = y+p+1 := by omega

-- If x's runner can be lowered, remove the bead at x+p from the first
-- partition and at x from the second. These are surplus threshold
-- counts and the diagram intersection is unchanged.
theorem left_descent_preserves (p x y t base : Int)
    (hp : 2 ≤ p) (hxy : y < x) (hg : x ≤ y+p) :
    min (base+bump p x t-drop (x+p) t)
        (base+bump p y t-drop x t) =
    base+capCount p x y t := by
  unfold capCount bump drop
  split <;> split <;> split <;> split <;> omega

-- Dual right-runner descent, removing at y+p+1 and y+1.
theorem right_descent_preserves (p x y t base : Int)
    (hp : 2 ≤ p) (hxy : y < x) (hg : x ≤ y+p) :
    min (base+bump p x t-drop (y+p+1) t)
        (base+bump p y t-drop (y+1) t) =
    base+capCount p x y t := by
  unfold capCount bump drop
  split <;> split <;> split <;> split <;> omega

-- Gap p+1: both exceptional runners occur in the pair.
theorem paired_descent_preserves (p x y t base : Int)
    (hp : 2 ≤ p) (hg : x = y+p+1) :
    min (base+bump p x t-drop (x+p) t)
        (base+bump p y t-drop (y+1) t) =
    base+capCount p x y t := by
  unfold capCount bump drop
  split <;> split <;> split <;> split <;> omega

-- Gap one: each partition has a one-box removal giving the same
-- defect-zero diagram, exactly their original intersection.
theorem unit_gap_common_predecessor (p x y t base : Int)
    (hp : 2 ≤ p) (hg : x = y+1) :
    base+bump p x t-drop (x+p) t = base+capCount p x y t ∧
    base+bump p y t-drop x t = base+capCount p x y t := by
  unfold capCount bump drop
  constructor <;> split <;> split <;> split <;> omega

-- The sorted positions of the two updated tops keep the same ranks
-- relative to every other top. The identities of the two runners swap.
theorem order_preservation (p u v z : Int) (hp : 2 ≤ p)
    (h : u = v+p+1) (hzu : z ≠ u) (hzv : z ≠ v)
    (hzu' : z ≠ u-1) (hzv' : z ≠ v+1) :
    (u < z ↔ u-1 < z) ∧ (z < u ↔ z < u-1) ∧
    (v < z ↔ v+1 < z) ∧ (z < v ↔ z < v+1) ∧ v+1 < u-1 := by omega

-- Containment of a fixed diagram is an interval condition in the
-- numerical order of the top bead: any threshold needing an extra
-- bead cuts out (t-p <= x < t), and intersection preserves convexity.
def Fits (p : Int) (core target : Int → Int) (x : Int) : Prop :=
  ∀ t, target t ≤ core t+bump p x t

theorem containment_interval (p x y z : Int) (core target : Int → Int)
    (hxy : x ≤ y) (hyz : y ≤ z)
    (hx : Fits p core target x) (hz : Fits p core target z) :
    Fits p core target y := by
  intro t
  specialize hx t
  specialize hz t
  unfold bump at *
  split at hx <;> split at hz <;> split <;> omega

-- Positive support of adjacent edges is exactly the set of adjacent
-- pairs of supported vertices if the edge positivity criterion holds.
-- The interval of vertices then supplies a contiguous edge interval.
theorem active_edges_interval (a : Int → Prop)
    (hconv : ∀ i j k, i ≤ j → j ≤ k → a i → a k → a j)
    (i j k : Int) (hij : i ≤ j) (hjk : j ≤ k)
    (hi : a i ∧ a (i+1)) (hk : a k ∧ a (k+1)) :
    a j ∧ a (j+1) := by
  exact ⟨hconv i j k hij hjk hi.1 hk.1,
    hconv (i+1) (j+1) (k+1) (by omega) (by omega) hi.2 hk.2⟩

-- Finite beta lists model a sufficiently long common truncation of the
-- infinite abaci. These identities check the literal bead move, not
-- merely an assumed threshold profile.
def beadCount (t : Int) (bs : List Int) : Int :=
  (bs.map (fun b => if t ≤ b then (1:Int) else 0)).sum

def moveBead (x d : Int) (bs : List Int) : List Int :=
  bs.map (fun b => if b = x then x+d else b)

theorem moveBead_absent (bs : List Int) (x d : Int) (h : x ∉ bs) :
    moveBead x d bs = bs := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    have hb : b ≠ x := by intro e; apply h; simp [e]
    have ht : x ∉ bs := by intro e; apply h; simp [e]
    simp [moveBead,hb,show List.map (fun b => if b = x then x+d else b) bs = bs from ih ht]

theorem beadCount_move (bs : List Int) (x d t : Int)
    (hn : bs.Nodup) (hm : x ∈ bs) :
    beadCount t (moveBead x d bs) = beadCount t bs +
      (if t ≤ x+d then 1 else 0) - (if t ≤ x then 1 else 0) := by
  induction bs with
  | nil => simp at hm
  | cons b bs ih =>
    have ht := List.nodup_cons.mp hn
    by_cases h : b = x
    · subst b
      have hh := moveBead_absent bs x d ht.1
      change (if t ≤ (if x = x then x+d else x) then 1 else 0) + beadCount t (moveBead x d bs) =
        (if t ≤ x then 1 else 0)+beadCount t bs+(if t ≤ x+d then 1 else 0)-(if t ≤ x then 1 else 0)
      rw [ite_eq_left rfl]
      rw [hh]
      split <;> split <;> omega
    · have hmem : x ∈ bs := by simpa [Ne.symm h] using hm
      have hh := ih ht.2 hmem
      change (if t ≤ (if b = x then x+d else b) then 1 else 0) + beadCount t (moveBead x d bs) =
        (if t ≤ b then 1 else 0)+beadCount t bs+(if t ≤ x+d then 1 else 0)-(if t ≤ x then 1 else 0)
      rw [ite_eq_right h]
      rw [hh]
      split <;> split <;> split <;> omega

theorem beadCount_raise (bs : List Int) (x p t : Int)
    (hp : 0 ≤ p) (hn : bs.Nodup) (hm : x ∈ bs) :
    beadCount t (moveBead x p bs) = beadCount t bs+bump p x t := by
  rw [beadCount_move bs x p t hn hm,bump]
  split <;> split <;> split <;> omega

theorem beadCount_lower (bs : List Int) (x t : Int)
    (hn : bs.Nodup) (hm : x ∈ bs) :
    beadCount t (moveBead x (-1) bs) = beadCount t bs-drop x t := by
  rw [beadCount_move bs x (-1) t hn hm,drop]
  split <;> split <;> split <;> omega

-- A finite diagram is encoded by its beta numbers in descending order.
-- The following lemma is the exact threshold criterion for rowwise
-- comparison of two such lists, including arbitrary negative positions.
def RowLe : List Int → List Int → Prop
  | [], [] => True
  | a::as, b::bs => a ≤ b ∧ RowLe as bs
  | _, _ => False

theorem rowLe_counts (as bs : List Int) (h : RowLe as bs) :
    ∀ t, beadCount t as ≤ beadCount t bs := by
  induction as generalizing bs with
  | nil => cases bs <;> simp [RowLe,beadCount] at *
  | cons a as ih =>
    cases bs with
    | nil => simp [RowLe] at h
    | cons b bs =>
      obtain ⟨hab,ht⟩ := h
      intro t
      have hh := ih bs ht t
      simp only [beadCount,List.map_cons,List.sum_cons] at *
      split <;> split <;> omega

theorem beadCount_zero (as : List Int) (t : Int)
    (h : ∀ a ∈ as, a < t) : beadCount t as = 0 := by
  induction as with
  | nil => rfl
  | cons a as ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp [beadCount,show ¬ t ≤ a by omega,show (List.map (fun b => if t ≤ b then (1:Int) else 0) as).sum = 0 from ht]

theorem beadCount_nonneg (as : List Int) (t : Int) : 0 ≤ beadCount t as := by
  induction as with
  | nil => simp [beadCount]
  | cons a as ih =>
    simp only [beadCount,List.map_cons,List.sum_cons] at *
    split <;> omega

theorem counts_rowLe (as bs : List Int) (hlen : as.length = bs.length)
    (ha : as.Pairwise (· > ·)) (hb : bs.Pairwise (· > ·))
    (h : ∀ t, beadCount t as ≤ beadCount t bs) : RowLe as bs := by
  induction as generalizing bs with
  | nil => cases bs <;> simp [RowLe] at *
  | cons a as ih =>
    cases bs with
    | nil => simp at hlen
    | cons b bs =>
      have ha' := List.pairwise_cons.mp ha
      have hb' := List.pairwise_cons.mp hb
      have hab : a ≤ b := by
        by_cases hbad : a ≤ b
        · exact hbad
        · have hz : beadCount a bs = 0 := beadCount_zero bs a (fun x hx => by have := hb'.1 x hx; omega)
          have h0 := h a
          have hnn := beadCount_nonneg as a
          change (if a ≤ a then 1 else 0)+beadCount a as ≤ (if a ≤ b then 1 else 0)+beadCount a bs at h0
          rw [ite_eq_left (Int.le_refl a),ite_eq_right hbad,hz] at h0
          omega
      refine ⟨hab, ih bs (by simpa using hlen) ha'.2 hb'.2 ?_⟩
      intro t
      by_cases hta : t ≤ a
      · have htb : t ≤ b := by omega
        have ht := h t
        change (if t ≤ a then 1 else 0)+beadCount t as ≤ (if t ≤ b then 1 else 0)+beadCount t bs at ht
        simp [hta,htb] at ht
        omega
      · have hz := beadCount_zero as t (fun x hx => by have := ha'.1 x hx; omega)
        rw [hz]
        exact beadCount_nonneg bs t

-- Full equivalence used to convert the threshold intersection transport
-- back into diagram containment, for actual sorted beta-number lists.
theorem beta_containment (as bs : List Int) (hlen : as.length = bs.length)
    (ha : as.Pairwise (· > ·)) (hb : bs.Pairwise (· > ·)) :
    RowLe as bs ↔ ∀ t, beadCount t as ≤ beadCount t bs :=
  ⟨rowLe_counts as bs, counts_rowLe as bs hlen ha hb⟩

#print axioms capCount_interval
#print axioms preceding_runner
#print axioms following_runner
#print axioms adjacent_top_descent
#print axioms large_gap_pair
#print axioms large_gap_pair_right
#print axioms left_descent_preserves
#print axioms right_descent_preserves
#print axioms paired_descent_preserves
#print axioms unit_gap_common_predecessor
#print axioms order_preservation
#print axioms containment_interval
#print axioms active_edges_interval
#print axioms moveBead_absent
#print axioms beadCount_move
#print axioms beadCount_raise
#print axioms beadCount_lower
#print axioms beta_containment
end WeightOne85
