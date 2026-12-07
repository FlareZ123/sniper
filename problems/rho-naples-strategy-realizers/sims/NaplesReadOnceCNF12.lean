import Std

namespace NaplesReadOnceCNF12

def Pred (H : Nat → Prop) (a p : Nat) : Prop :=
  H p ∧ p ≤ a ∧ ∀ z, H z → z ≤ a → z ≤ p

def MinHole (H : Nat → Prop) (p : Nat) : Prop :=
  H p ∧ ∀ z, H z → p ≤ z

def FullChoice (H : Nat → Prop) (a p : Nat) : Prop :=
  Pred H a p ∨ ((∀ z, H z → a < z) ∧ MinHole H p)

def Choice (H : Nat → Prop) (a r p : Nat) : Prop :=
  H p ∧ ((p ≤ a ∧ a ≤ p+r ∧ ∀ z, H z → z ≤ a → a ≤ z+r → z ≤ p) ∨
    (a < p ∧ (∀ z, H z → z ≤ a → z+r < a) ∧ ∀ z, H z → a < z → p ≤ z))

def Adj (H : Nat → Prop) (x y : Nat) : Prop :=
  x < y ∧ H x ∧ ¬ H y ∧ ∀ z, x < z → z < y → ¬ H z

/-- The higher future barrier remains above the restored right hole. -/
theorem right_below_barrier {H : Nat → Prop} {x y b : Nat}
    (adj : Adj H x y) (hb : H b) (hxb : x < b) : y < b := by
  by_cases h : y < b
  · exact h
  · exfalso
    by_cases he : b = y
    · exact adj.2.2.1 (he ▸ hb)
    · exact adj.2.2.2 b hxb (by omega) hb

/-- A shared positive step at the exact lower cutoff cannot cause the
left-moving exchange: any proposed lower destination is ineligible. -/
theorem cutoff_no_left_shift {H : Nat → Prop} {a r h p : Nat}
    (ha : a = h+r) (hp : Choice H a r p) : h ≤ p := by
  rcases hp.2 with hb | hf
  · have hh := hb.2.1
    omega
  · have hh := hf.1
    omega

/-- The selected choice is unchanged if two free sets agree inside its
band and every eligible backward spot is in the band. -/
theorem band_choice_transfer {H G : Nat → Prop} {lo hi a r p : Nat}
    (ha : a ≤ hi) (hlo : lo ≤ p) (hhi : p ≤ hi)
    (hcut : ∀ z, z ≤ a → a ≤ z+r → lo ≤ z)
    (agree : ∀ z, lo ≤ z → z ≤ hi → (H z ↔ G z))
    (hp : Choice H a r p) : Choice G a r p := by
  refine ⟨(agree p hlo hhi).mp hp.1,?_⟩
  rcases hp.2 with hb | hf
  · refine Or.inl ⟨hb.1,hb.2.1,?_⟩
    intro z hgz hza hzr
    exact hb.2.2 z ((agree z (hcut z hza hzr) (by omega)).mpr hgz) hza hzr
  · refine Or.inr ⟨hf.1,?_,?_⟩
    · intro z hgz hza
      by_cases hzr : z+r < a
      · exact hzr
      · have hzlo := hcut z hza (by omega)
        exact hf.2.1 z ((agree z hzlo (by omega)).mpr hgz) hza
    · intro z hgz haz
      by_cases hpz : p ≤ z
      · exact hpz
      · have hza := hcut a (Nat.le_refl _) (by omega)
        exact hf.2.2 z ((agree z (by omega) (by omega)).mpr hgz) haz

/-- A free higher barrier cannot be taken by a low-preference full-budget
car when any lower free hole is available. -/
theorem low_stays_below {H : Nat → Prop} {a h p q : Nat}
    (ha : a < h) (hq : H q) (hqh : q < h) (hp : FullChoice H a p) : p < h := by
  rcases hp with hp | hp
  · have hpa := hp.2.1
    omega
  · have hpq := hp.2.2 q hq
    omega

/-- A B-first leftover R is free at every step. A fully matched backward
request consumes a slot below R exactly when its preference is below R. -/
theorem matched_below_leftover_iff {H : Nat → Prop} {R a p : Nat}
    (hR : H R) (_hne : p ≠ R) (hp : Pred H a p) : p < R ↔ a < R := by
  constructor
  · intro hpr
    by_cases har : a < R
    · exact har
    · have hRp := hp.2.2 R hR (by omega)
      omega
  · intro har
    have hpa := hp.2.1
    omega

/-- The top-to-bottom backward matching scan consumes one additional slot
iff the cumulative eligible request count exceeds the matched count. -/
def scanStep (matched eligible : Nat) : Nat := min (matched+1) eligible

theorem scanStep_mono {m m' a a' : Nat}
    (hm : m ≤ m') (ha : a ≤ a') : scanStep m a ≤ scanStep m' a' := by
  unfold scanStep
  omega

def scanCounts (matched : Nat) : List Nat → List Nat
  | [] => []
  | a::as => let m := scanStep matched a; m :: scanCounts m as

inductive PointwiseLE : List Nat → List Nat → Prop
  | nil : PointwiseLE [] []
  | cons : x ≤ y → PointwiseLE xs ys → PointwiseLE (x::xs) (y::ys)

/-- Pointwise upper-suffix demand domination implies domination of matched
counts at every spatial cutoff, for any number of slots. -/
theorem scanCounts_mono {m m' : Nat} {xs ys : List Nat}
    (hm : m ≤ m') (h : PointwiseLE xs ys) :
    PointwiseLE (scanCounts m xs) (scanCounts m' ys) := by
  induction h generalizing m m' with
  | nil => exact PointwiseLE.nil
  | cons hxy htail ih =>
    simp only [scanCounts]
    exact PointwiseLE.cons (scanStep_mono hm hxy) (ih (scanStep_mono hm hxy))

/-- Subtracting matched counts reverses domination for unfilled slots. -/
theorem unfilled_dom {slots matched matched' : Nat}
    (hm : matched ≤ matched') : slots-matched' ≤ slots-matched := by omega

/-- A higher leftover rank in the smaller-deficit list cannot exceed the
corresponding rank in the larger-deficit list: local counting contradiction. -/
theorem leftover_rank_dom {x y rank countSmall countLarge : Nat}
    (hdom : countSmall ≤ countLarge) (hsmall : rank+1 ≤ countSmall)
    (hlarge : x > y → countLarge ≤ rank) : x ≤ y := by
  by_cases h : x ≤ y
  · exact h
  · have hc := hlarge (by omega)
    omega

/-- Complement slots below a reserved position j number v_j-j. Their count
is monotone under a componentwise larger reserve sequence and larger rank. -/
theorem complement_prefix_mono {v w w' j j' : Nat}
    (_hj : j ≤ j') (hv : v ≤ w) (hgrowth : w+j' ≤ w'+j) : v-j ≤ w'-j' := by omega

/-- Matching old holes by rank from the right gives the same marker index
when the smaller deficit is embedded as a tail of the larger one. -/
theorem right_rank_alignment {m d d' l : Nat}
    (hd : d ≤ d') (hm : d' < m) (hl : m-1-d < l) (hlm : l < m) :
    m-1-d' < l ∧ d-(l-(m-1-d)) = d'-(l-(m-1-d')) := by omega

/-- Cumulative width domination supplies enough earlier unused actual jobs
when a greedy singleton uses more unmarked slots than the actual singleton. -/
theorem singleton_extra_charge {S S' s s' : Nat}
    (hS : S ≤ S') (hnext : S+s ≤ S'+s') : s-s' ≤ S'-S := by omega

/-- Exchanging two inverted job deadlines at increasing unmarked indices
preserves feasibility. Iterating gives the earliest-deadline schedule. -/
theorem earliest_deadline_swap {i j d e : Nat}
    (hij : i ≤ j) (hde : d ≤ e) (_hi : i < e) (hj : j < d) :
    i < d ∧ j < e := by omega

/-- The actual job assignment can be transported through any deadline-wise
injection, one job at a time. -/
theorem deadline_transport {i dActual dGreedy : Nat}
    (hi : i < dActual) (hd : dActual ≤ dGreedy) : i < dGreedy := by omega

end NaplesReadOnceCNF12

#print axioms NaplesReadOnceCNF12.right_below_barrier
#print axioms NaplesReadOnceCNF12.cutoff_no_left_shift
#print axioms NaplesReadOnceCNF12.band_choice_transfer
#print axioms NaplesReadOnceCNF12.low_stays_below
#print axioms NaplesReadOnceCNF12.matched_below_leftover_iff
#print axioms NaplesReadOnceCNF12.scanStep_mono
#print axioms NaplesReadOnceCNF12.scanCounts_mono
#print axioms NaplesReadOnceCNF12.unfilled_dom
#print axioms NaplesReadOnceCNF12.leftover_rank_dom
#print axioms NaplesReadOnceCNF12.complement_prefix_mono
#print axioms NaplesReadOnceCNF12.right_rank_alignment
#print axioms NaplesReadOnceCNF12.singleton_extra_charge
#print axioms NaplesReadOnceCNF12.earliest_deadline_swap
#print axioms NaplesReadOnceCNF12.deadline_transport
