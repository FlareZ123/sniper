import Std

namespace AwanDifference90

/-- The nonnegative and negative parts of a signed composition direction. -/
def pos (d : List Int) : List Nat := d.map Int.toNat
def neg (d : List Int) : List Nat := d.map (fun x => (-x).toNat)
def diff (x y : List Nat) : List Int := List.zipWith (fun (a b : Nat) => (a : Int) - (b : Int)) x y
def weight (d : List Int) : Nat := (pos d).sum

 theorem split_signed (d : List Int) :
    diff (pos d) (neg d) = d := by
  induction d with
  | nil => rfl
  | cons a d ih =>
    simp only [pos, neg, diff, List.map_cons, List.zipWith_cons_cons] at ih ⊢
    have ha : (a.toNat : Int) - ((-a).toNat : Int) = a := by
      rw [Int.ofNat_toNat, Int.ofNat_toNat]
      omega
    rw [ha, ih]

 theorem sum_signed (x y : List Nat) (hl : x.length = y.length) :
    (diff x y).sum = (x.sum : Int) - (y.sum : Int) := by
  induction x generalizing y with
  | nil =>
    cases y with
    | nil => rfl
    | cons b y => simp at hl
  | cons a x ih =>
    cases y with
    | nil => simp at hl
    | cons b y =>
      have hxy : x.length = y.length := by simpa using hl
      simp only [diff, List.zipWith_cons_cons, List.sum_cons, Int.natCast_add]
      have h := ih y hxy
      unfold diff at h
      rw [h]
      omega

 theorem weight_bound (x y : List Nat) (hl : x.length = y.length) :
    weight (diff x y) ≤ x.sum := by
  induction x generalizing y with
  | nil => simp [weight, diff, pos]
  | cons a x ih =>
    cases y with
    | nil => simp at hl
    | cons b y =>
      have hxy : x.length = y.length := by simpa using hl
      have hh := ih y hxy
      have hab : ((a : Int) - (b : Int)).toNat ≤ a := by omega
      simp only [weight, diff, pos, List.zipWith_cons_cons, List.map_cons, List.sum_cons] at hh ⊢
      omega

/-- Padding both heads with the same unused mass gives literal h-compositions. -/
 theorem realize_direction (d : List Int) (h : Nat) (hn : d ≠ [])
    (hs : d.sum = 0) (hw : weight d ≤ h) :
    ∃ x y : List Nat, x.length = d.length ∧ y.length = d.length ∧
      x.sum = h ∧ y.sum = h ∧ diff x y = d := by
  have hlen : (pos d).length = (neg d).length := by simp [pos, neg]
  have heq : (pos d).sum = (neg d).sum := by
    have H := sum_signed (pos d) (neg d) hlen
    rw [split_signed, hs] at H
    omega
  cases d with
  | nil => exact False.elim (hn rfl)
  | cons a ds =>
    let t := h - weight (a :: ds)
    let x := (a.toNat + t) :: pos ds
    let y := ((-a).toNat + t) :: neg ds
    have hxs : x.sum = h := by
      simp only [x, List.sum_cons, t]
      simp only [weight, pos, List.map_cons, List.sum_cons] at hw ⊢
      omega
    have hys : y.sum = h := by
      simp only [y, List.sum_cons, t]
      simp only [weight, pos, neg, List.map_cons, List.sum_cons] at heq hw ⊢
      omega
    have hd : diff x y = a :: ds := by
      have hsplit := split_signed ds
      have ha : (((a.toNat + t) : Nat) : Int) - ((((-a).toNat + t) : Nat) : Int) = a := by
        rw [Int.natCast_add, Int.natCast_add, Int.ofNat_toNat, Int.ofNat_toNat]
        omega
      simp only [x, y, diff, List.zipWith_cons_cons]
      unfold diff at hsplit
      rw [ha, hsplit]
    exact ⟨x, y, by simp [x, pos], by simp [y, neg], hxs, hys, hd⟩

/-- Exact source-level vector set equivalence. No finite cutoff on h or k. -/
 theorem direction_iff (d : List Int) (h : Nat) (hn : d ≠ []) :
    (d.sum = 0 ∧ weight d ≤ h) ↔
    ∃ x y : List Nat, x.length = d.length ∧ y.length = d.length ∧
      x.sum = h ∧ y.sum = h ∧ diff x y = d := by
  constructor
  · rintro ⟨hs, hw⟩
    exact realize_direction d h hn hs hw
  · rintro ⟨x,y,hx,hy,hxs,hys,hd⟩
    have hl : x.length = y.length := hx.trans hy.symm
    constructor
    · rw [← hd, sum_signed x y hl, hxs, hys]
      omega
    · rw [← hd, ← hxs]
      exact weight_bound x y hl

 theorem diff_zero_iff (x y : List Nat) (hl : x.length = y.length) :
    (∀ a ∈ diff x y, a = 0) ↔ x = y := by
  induction x generalizing y with
  | nil =>
    cases y with
    | nil => simp [diff]
    | cons b y => simp at hl
  | cons a x ih =>
    cases y with
    | nil => simp at hl
    | cons b y =>
      have hxy : x.length = y.length := by simpa using hl
      rw [show diff (a :: x) (b :: y) = ((a : Int) - (b : Int)) :: diff x y by rfl]
      simp only [List.mem_cons, forall_eq_or_imp, List.cons.injEq]
      rw [ih y hxy]
      constructor <;> rintro ⟨hh, ht⟩ <;> exact ⟨by omega, ht⟩

/-- Source requires distinct compositions; this is exactly nonzero direction. -/
 theorem nonzero_direction_iff (d : List Int) (h : Nat)
    (hnz : ∃ a ∈ d, a ≠ 0) :
    (d.sum = 0 ∧ weight d ≤ h) ↔
    ∃ x y : List Nat, x.length = d.length ∧ y.length = d.length ∧
      x.sum = h ∧ y.sum = h ∧ x ≠ y ∧ diff x y = d := by
  have hn : d ≠ [] := by rintro rfl; simp at hnz
  constructor
  · intro H
    obtain ⟨x,y,hx,hy,hxs,hys,hd⟩ := (direction_iff d h hn).mp H
    have hxy : x ≠ y := by
      intro heq
      have z := (diff_zero_iff x y (hx.trans hy.symm)).mpr heq
      rw [hd] at z
      obtain ⟨a,ha,hne⟩ := hnz
      exact hne (z a ha)
    exact ⟨x,y,hx,hy,hxs,hys,hxy,hd⟩
  · rintro ⟨x,y,hx,hy,hxs,hys,_,hd⟩
    exact (direction_iff d h hn).mpr ⟨x,y,hx,hy,hxs,hys,hd⟩

def dot (d a : List Int) : Int := (List.zipWith Int.mul d a).sum
def sumAt (x : List Nat) (a : List Int) : Int :=
  dot (x.map (fun n : Nat => (n : Int))) a

 theorem dot_diff (x y : List Nat) (a : List Int) (hl : x.length = y.length) :
    dot (diff x y) a = sumAt x a - sumAt y a := by
  induction x generalizing y a with
  | nil =>
    cases y with
    | nil => simp [dot, sumAt, diff]
    | cons b y => simp at hl
  | cons c x ih =>
    cases y with
    | nil => simp at hl
    | cons b y =>
      have hxy : x.length = y.length := by simpa using hl
      cases a with
      | nil => simp [dot, sumAt]
      | cons z a =>
        have H := ih y a hxy
        simp only [dot, sumAt, diff, List.map_cons, List.zipWith_cons_cons, List.sum_cons] at H ⊢
        rw [H]
        have hmul := Int.sub_mul (c : Int) (b : Int) z
        change ((c : Int) - (b : Int)).mul z = (c : Int).mul z - (b : Int).mul z at hmul
        rw [hmul]
        omega

 theorem sum_nat_zero (l : List Nat) (h : l.sum = 0) : ∀ a ∈ l, a = 0 := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.sum_cons] at h
    have ha : a = 0 := by omega
    have ht : l.sum = 0 := by omega
    simp only [List.mem_cons, forall_eq_or_imp]
    exact ⟨ha, ih ht⟩

 theorem positive_weight (d : List Int) (hs : d.sum = 0) (hnz : ∃ a ∈ d, a ≠ 0) :
    0 < weight d := by
  apply Classical.byContradiction
  intro h
  have hw : (pos d).sum = 0 := by unfold weight at h; omega
  have heq : (pos d).sum = (neg d).sum := by
    have H := sum_signed (pos d) (neg d) (by simp [pos, neg])
    rw [split_signed, hs] at H
    omega
  have hw' : (neg d).sum = 0 := by omega
  obtain ⟨a,ha,hne⟩ := hnz
  have hp : a.toNat ∈ pos d := List.mem_map.mpr ⟨a,ha,rfl⟩
  have hm : (-a).toNat ∈ neg d := List.mem_map.mpr ⟨a,ha,rfl⟩
  have h1 := sum_nat_zero (pos d) hw a.toNat hp
  have h2 := sum_nat_zero (neg d) hw' (-a).toNat hm
  omega

/-- The exact event in Awan et al. Q3, for an arbitrary fixed labeled tuple a.
No sampling, ordering, support, or fixed-h assumption is hidden. -/
 theorem source_event (a : List Int) (h : Nat) (t : Int) :
    (∃ x y : List Nat, x.length = a.length ∧ y.length = a.length ∧
       x.sum = h ∧ y.sum = h ∧ x ≠ y ∧ sumAt x a - sumAt y a = t) ↔
    (∃ d : List Int, d.length = a.length ∧ d.sum = 0 ∧
       0 < weight d ∧ weight d ≤ h ∧ dot d a = t) := by
  classical
  constructor
  · rintro ⟨x,y,hx,hy,hxs,hys,hne,ht⟩
    have hl := hx.trans hy.symm
    have hdz : ∃ c ∈ diff x y, c ≠ 0 := by
      apply Classical.byContradiction
      intro nh
      apply hne
      apply (diff_zero_iff x y hl).mp
      intro c hc
      apply Classical.byContradiction
      intro hc0
      exact nh ⟨c,hc,hc0⟩
    have hs : (diff x y).sum = 0 := by rw [sum_signed x y hl, hxs, hys]; omega
    have hdlen : (diff x y).length = a.length := by
      simp [diff, List.length_zipWith, hx, hy]
    have hwt : weight (diff x y) ≤ h := by rw [← hxs]; exact weight_bound x y hl
    exact ⟨diff x y,hdlen,hs,positive_weight _ hs hdz,hwt,(dot_diff x y a hl).trans ht⟩
  · rintro ⟨d,hdlen,hs,hpos,hw,ht⟩
    have hnz : ∃ c ∈ d, c ≠ 0 := by
      apply Classical.byContradiction
      intro nh
      have allz : ∀ c ∈ d, c = 0 := by
        intro c hc
        apply Classical.byContradiction
        intro hc0
        exact nh ⟨c,hc,hc0⟩
      have aux : ∀ l : List Int, (∀ c ∈ l, c = 0) → weight l = 0 := by
        intro l hh
        induction l with
        | nil => rfl
        | cons z l ih =>
          have hz := hh z (by simp)
          have htail : ∀ c ∈ l, c = 0 := by intro c hc; exact hh c (by simp [hc])
          have hi := ih htail
          simp [weight, pos] at hi ⊢
          rw [hz, hi]
          omega
      have := aux d allz
      omega
    obtain ⟨x,y,hx,hy,hxs,hys,hne,hd⟩ := (nonzero_direction_iff d h hnz).mp ⟨hs,hw⟩
    have hdot := dot_diff x y a (hx.trans hy.symm)
    rw [hd,ht] at hdot
    exact ⟨x,y,hx.trans hdlen,hy.trans hdlen,hxs,hys,hne,hdot.symm⟩

#print axioms split_signed
#print axioms sum_signed
#print axioms weight_bound
#print axioms realize_direction
#print axioms direction_iff
#print axioms diff_zero_iff
#print axioms nonzero_direction_iff
#print axioms dot_diff
#print axioms positive_weight
#print axioms source_event
end AwanDifference90
