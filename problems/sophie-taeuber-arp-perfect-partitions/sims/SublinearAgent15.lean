import Std

/-! Arithmetic and discrete packing certificate for the three-rhombus construction.
The geometric identification of the three coordinate squares with lattice rhombi
is supplied in the accompanying proof. No Mathlib or external axioms. -/
namespace Roldan15

def tri : Nat → Int
  | 0 => 0
  | k+1 => tri k + (k : Int)

def prog (b : Int) : Nat → List Int
  | 0 => []
  | k+1 => b :: prog (b+1) k

theorem prog_length (b : Int) (k : Nat) : (prog b k).length = k := by
  induction k generalizing b with
  | zero => rfl
  | succ k ih => simp [prog, ih]

theorem prog_mem (b : Int) (k : Nat) (a : Int) (h : a ∈ prog b k) : b ≤ a ∧ a < b + (k : Int) := by
  induction k generalizing b with
  | zero => simp [prog] at h
  | succ k ih =>
    simp only [prog, List.mem_cons] at h
    rcases h with h | h
    · subst a; omega
    · have h' := ih (b+1) h
      omega

theorem prog_pairwise (b : Int) (k : Nat) : (prog b k).Pairwise (· < ·) := by
  induction k generalizing b with
  | zero => simp [prog]
  | succ k ih =>
    simp only [prog, List.pairwise_cons]
    constructor
    · intro a ha
      have := prog_mem (b+1) k a ha
      omega
    · exact ih (b+1)

theorem prog_sum (b : Int) (k : Nat) : (prog b k).sum = (k : Int)*b + tri k := by
  induction k generalizing b with
  | zero => simp [prog, tri]
  | succ k ih =>
    simp only [prog, List.sum_cons, ih, tri, Int.natCast_succ]
    grind

theorem tri_add (a b : Nat) : tri (a+b) = tri a + tri b + (a : Int)*(b : Int) := by
  induction b with
  | zero => simp [tri]
  | succ b ih =>
    rw [Nat.add_succ, tri, ih, tri]
    push_cast
    grind

def raised (b : Int) (k r : Nat) : List Int :=
  prog b (k-r) ++ prog (b+((k-r : Nat) : Int)+1) r

theorem raised_length (b : Int) (k r : Nat) (hr : r ≤ k) : (raised b k r).length = k := by
  simp [raised, prog_length]; omega

theorem raised_pairwise (b : Int) (k r : Nat) : (raised b k r).Pairwise (· < ·) := by
  rw [raised, List.pairwise_append]
  refine ⟨prog_pairwise _ _, prog_pairwise _ _, ?_⟩
  intro x hx y hy
  have hx' := prog_mem b (k-r) x hx
  have hy' := prog_mem (b+((k-r : Nat) : Int)+1) r y hy
  omega

theorem raised_mem (b : Int) (k r : Nat) (hr : r ≤ k) (x : Int) (hx : x ∈ raised b k r) :
    b ≤ x ∧ x ≤ b+(k : Int) := by
  simp only [raised, List.mem_append] at hx
  rcases hx with hx | hx
  · have := prog_mem b (k-r) x hx
    omega
  · have := prog_mem (b+((k-r : Nat) : Int)+1) r x hx
    omega

theorem raised_sum (b : Int) (k r : Nat) (hr : r ≤ k) :
    (raised b k r).sum = (k : Int)*b + tri k + (r : Int) := by
  have hk : k-r+r=k := by omega
  have htri := tri_add (k-r) r
  rw [hk] at htri
  have hc : ((k-r : Nat) : Int) + (r : Int) = (k : Int) := by omega
  simp only [raised, List.sum_append, prog_sum]
  rw [htri, ← hc]
  grind

theorem sum_between (L : List Int) (b c : Int)
    (h : ∀ a ∈ L, b ≤ a ∧ a ≤ c) : (L.length : Int)*b ≤ L.sum ∧ L.sum ≤ (L.length : Int)*c := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have ha := h a (by simp)
    have hL : ∀ x ∈ L, b ≤ x ∧ x ≤ c := by intro x hx; exact h x (by simp [hx])
    have hs := ih hL
    simp only [List.length_cons, List.sum_cons, Int.natCast_succ, Int.add_mul]
    omega

-- Exactly k distinct integers summing to N, and every entry is within k
-- of their mean. Positivity follows in the uses below from the mean bounds.
def balanceList (N : Int) (k : Nat) : List Int :=
  let M := N-tri k
  raised (M/(k : Int)) k (M%(k : Int)).toNat

theorem balanceList_spec (N : Int) (k : Nat) (hk : 0 < k) :
    let L := balanceList N k
    L.length = k ∧ L.Pairwise (· < ·) ∧ L.sum = N ∧
      ∀ a ∈ L, N-(k : Int)*(k : Int) ≤ (k : Int)*a ∧ (k : Int)*a ≤ N+(k : Int)*(k : Int) := by
  let K : Int := k
  let M := N-tri k
  let b := M/K
  let R := M%K
  have hK : 0 < K := by omega
  have hr0 : 0 ≤ R := Int.emod_nonneg _ (by omega)
  have hrK : R < K := Int.emod_lt_of_pos _ hK
  let r := R.toNat
  have hrc : (r : Int) = R := Int.toNat_of_nonneg hr0
  have hrk : r ≤ k := by omega
  let L := raised b k r
  have hlen : L.length=k := raised_length b k r hrk
  have hsum : L.sum=N := by
    change (raised b k r).sum=N
    rw [raised_sum b k r hrk, hrc]
    have hdiv : K*(M/K)+M%K=M := Int.mul_ediv_add_emod M K
    change K*(M/K)+tri k+M%K=N
    omega
  change L.length = k ∧ L.Pairwise (· < ·) ∧ L.sum = N ∧ _
  refine ⟨hlen, raised_pairwise b k r, hsum, ?_⟩
  have hm : ∀ a ∈ L, b ≤ a ∧ a ≤ b+K := by
    intro a ha; exact raised_mem b k r hrk a ha
  have hb := sum_between L b (b+K) hm
  rw [hlen, hsum] at hb
  intro a ha
  have ha' := hm a ha
  have h1 := Int.mul_le_mul_of_nonneg_left ha'.1 (Int.le_of_lt hK)
  have h2 := Int.mul_le_mul_of_nonneg_left ha'.2 (Int.le_of_lt hK)
  change K*b ≤ K*a at h1
  change K*a ≤ K*(b+K) at h2
  change K*b ≤ N ∧ N ≤ K*(b+K) at hb
  change N-K*K ≤ K*a ∧ K*a ≤ N+K*K
  rw [Int.mul_add] at h2 hb
  omega


theorem balanced (N : Int) (k : Nat) (hk : 0 < k) :
    ∃ L : List Int, L.length = k ∧ L.Pairwise (· < ·) ∧ L.sum = N ∧
      ∀ a ∈ L, N-(k : Int)*(k : Int) ≤ (k : Int)*a ∧ (k : Int)*a ≤ N+(k : Int)*(k : Int) :=
  ⟨balanceList N k, balanceList_spec N k hk⟩

def Near (N k a : Int) : Prop := N-k*k ≤ k*a ∧ k*a ≤ N+k*k

theorem width_bounds (n p w j : Int) (hp : 0 < p) (hlo : 100*p*p ≤ n)
    (hhi : n ≤ 200*p*p) (hj : 1 ≤ j ∧ j ≤ 3) (hw : Near n (j*p) w) :
    30*p ≤ w ∧ w ≤ 204*p := by
  have hpp := Int.mul_pos hp hp
  unfold Near at hw
  have hs : j=1 ∨ j=2 ∨ j=3 := by omega
  have h1 : p*(30*p) ≤ p*w := by
    rcases hs with h | h | h <;> subst j <;> grind
  have h2 : p*w ≤ p*(204*p) := by
    rcases hs with h | h | h <;> subst j <;> grind
  exact ⟨Int.le_of_mul_le_mul_left h1 hp, Int.le_of_mul_le_mul_left h2 hp⟩

theorem widths_disjoint (n p w j k : Int) (hp : 0 < p) (hlo : 100*p*p ≤ n)
    (hj : 1 ≤ j ∧ j ≤ 3) (hk : 1 ≤ k ∧ k ≤ 3) (hne : j ≠ k)
    (hwj : Near n (j*p) w) (hwk : Near n (k*p) w) : False := by
  have hpp := Int.mul_pos hp hp
  unfold Near at hwj hwk
  have hs : j=1 ∨ j=2 ∨ j=3 := by omega
  have ht : k=1 ∨ k=2 ∨ k=3 := by omega
  rcases hs with h | h | h <;> subst j <;> rcases ht with h | h | h <;> subst k <;> grind

theorem count_bounds (t w : Int) (ht : 0 < t)
    (hwlo : 30*t^3 ≤ w) (hwhi : w ≤ 204*t^3) :
    30*t^2 ≤ w/t ∧ w/t ≤ 204*t^2 := by
  have h1 : (30*t^2)*t ≤ w := by grind
  have h2 : w ≤ (204*t^2)*t := by grind
  exact ⟨Int.le_ediv_of_mul_le ht h1, Int.ediv_le_of_le_mul ht h2⟩

theorem height_bounds (n t l h : Int) (ht : 1000 ≤ t) (hnlo : 100*t^6 ≤ n)
    (hnhi : n ≤ 200*t^6) (hllo : 30*t^2 ≤ l) (hlhi : l ≤ 204*t^2)
    (hh : Near n l h) : 204*t^3 < h ∧ h ≤ 8*t^4 := by
  have ht0 : 0 < t := by omega
  have ht2 : 0 < t^2 := Int.pow_pos ht0
  have ht3 : 0 < t^3 := Int.pow_pos ht0
  have ht4 : 0 < t^4 := Int.pow_pos ht0
  have ht5 : 0 < t^5 := Int.pow_pos ht0
  have ht6 : 0 < t^6 := Int.pow_pos ht0
  have hl : 0 < l := by omega
  have hsq1 := Int.mul_le_mul_of_nonneg_left hlhi (Int.le_of_lt hl)
  have hsq2 := Int.mul_le_mul_of_nonneg_right hlhi (show 0 ≤ 204*t^2 by omega)
  have hs : l*l ≤ 41616*t^4 := by grind
  have ht65 : 1000*t^5 ≤ t^6 := by
    have H := Int.mul_le_mul_of_nonneg_right ht (Int.le_of_lt ht5)
    grind
  have ht54 : t^4 ≤ t^5 := by
    have H := Int.mul_le_mul_of_nonneg_right (show 1 ≤ t by omega) (Int.le_of_lt ht4)
    grind
  have ht64 : 1000000*t^4 ≤ t^6 := by
    have H := Int.mul_le_mul_of_nonneg_left ht54 (show 0 ≤ (1:Int) by decide)
    have ht2big : 1000000 ≤ t*t := by
      have H1 := Int.mul_le_mul_of_nonneg_right ht (Int.le_of_lt ht0)
      have H2 := Int.mul_le_mul_of_nonneg_left ht (show 0 ≤ (1000:Int) by decide)
      omega
    have H3 := Int.mul_le_mul_of_nonneg_right ht2big (Int.le_of_lt ht4)
    grind
  unfold Near at hh
  constructor
  · by_cases hc : 204*t^3 < h
    · exact hc
    have hle : h ≤ 204*t^3 := by omega
    have H1 := Int.mul_le_mul_of_nonneg_left hle (Int.le_of_lt hl)
    have H2 := Int.mul_le_mul_of_nonneg_right hlhi (show 0 ≤ 204*t^3 by omega)
    have H : l*h ≤ 41616*t^5 := by grind
    have H3 : 100000*t^5 ≤ n := by omega
    have H4 : l*l ≤ 41616*t^5 := by omega
    omega
  · by_cases hc : h ≤ 8*t^4
    · exact hc
    have hlt : 8*t^4 < h := by omega
    have H1 := Int.mul_lt_mul_of_pos_left hlt hl
    have H2 := Int.mul_le_mul_of_nonneg_right hllo (show 0 ≤ 8*t^4 by omega)
    have H : 240*t^6 < l*h := by grind
    have H3 : 41616*t^4 ≤ t^6 := by omega
    omega

theorem area_bounds (n t w l h r : Int) (ht : 0 < t)
    (hl : 0 ≤ l ∧ l ≤ 204*t^2) (hh : 0 ≤ h ∧ h ≤ 8*t^4)
    (hr : 0 ≤ r ∧ r < t) (hw : w=t*l+r) (hn : Near n l h) :
    n*t-42000*t^5 ≤ w*h ∧ w*h ≤ n*t+42000*t^5 := by
  have ht2 : 0 < t^2 := Int.pow_pos ht
  have ht4 : 0 < t^4 := Int.pow_pos ht
  have ht5 : 0 < t^5 := Int.pow_pos ht
  have hsq1 := Int.mul_le_mul_of_nonneg_left hl.2 hl.1
  have hsq2 := Int.mul_le_mul_of_nonneg_right hl.2 (show 0 ≤ 204*t^2 by omega)
  have hs : l*l ≤ 41616*t^4 := by grind
  have hts := Int.mul_le_mul_of_nonneg_left hs (Int.le_of_lt ht)
  have Hsq : t*(l*l) ≤ 41616*t^5 := by grind
  unfold Near at hn
  have H1 := Int.mul_le_mul_of_nonneg_left hn.1 (Int.le_of_lt ht)
  have H2 := Int.mul_le_mul_of_nonneg_left hn.2 (Int.le_of_lt ht)
  have H3 : 0 ≤ r*h := Int.mul_nonneg hr.1 hh.1
  have H4 := Int.mul_le_mul_of_nonneg_right (Int.le_of_lt hr.2) hh.1
  have H5 := Int.mul_le_mul_of_nonneg_left hh.2 (Int.le_of_lt ht)
  have H6 : r*h ≤ 8*t^5 := by grind
  have H7 : w*h=t*(l*h)+r*h := by grind
  grind

-- Deterministic complete strip plan, for j=1,2,3.
def widths (n t j : Int) : List Int := balanceList n (j*t^3).toNat

def heights (n t w : Int) : List Int := balanceList n (w/t).toNat

theorem widths_spec (n t j : Int) (ht : 1000 ≤ t) (hnlo : 100*t^6 ≤ n)
    (hnhi : n ≤ 200*t^6) (hj : 1 ≤ j ∧ j ≤ 3) :
    (widths n t j).length = (j*t^3).toNat ∧
    (widths n t j).Pairwise (· < ·) ∧ (widths n t j).sum=n ∧
    ∀ w ∈ widths n t j, Near n (j*t^3) w ∧ 30*t^3 ≤ w ∧ w ≤ 204*t^3 := by
  have ht0 : 0 < t := by omega
  have hp : 0 < t^3 := Int.pow_pos ht0
  have hK : 0 < j*t^3 := Int.mul_pos (by omega) hp
  have hc : ((j*t^3).toNat : Int) = j*t^3 := Int.toNat_of_nonneg (Int.le_of_lt hK)
  have hk : 0 < (j*t^3).toNat := by omega
  have hs := balanceList_spec n (j*t^3).toNat hk
  change (widths n t j).length = (j*t^3).toNat ∧
    (widths n t j).Pairwise (· < ·) ∧ (widths n t j).sum=n ∧ _ at hs
  refine ⟨hs.1, hs.2.1, hs.2.2.1, ?_⟩
  intro w hw
  have hnear : Near n (j*t^3) w := by
    have H := hs.2.2.2 w hw
    rw [hc] at H
    exact H
  have h1 : 100*(t^3)*(t^3) ≤ n := by grind
  have h2 : n ≤ 200*(t^3)*(t^3) := by grind
  exact ⟨hnear, width_bounds n (t^3) w j hp h1 h2 hj hnear⟩

theorem heights_spec (n t w : Int) (ht : 1000 ≤ t) (hnlo : 100*t^6 ≤ n)
    (hnhi : n ≤ 200*t^6) (hwlo : 30*t^3 ≤ w) (hwhi : w ≤ 204*t^3) :
    (heights n t w).length = (w/t).toNat ∧
    (heights n t w).Pairwise (· < ·) ∧ (heights n t w).sum=n ∧
    ∀ h ∈ heights n t w, 204*t^3 < h ∧ h ≤ 8*t^4 ∧
      n*t-42000*t^5 ≤ w*h ∧ w*h ≤ n*t+42000*t^5 := by
  have ht0 : 0 < t := by omega
  have ht2 : 0 < t^2 := Int.pow_pos ht0
  have ht3 : 0 < t^3 := Int.pow_pos ht0
  have hl := count_bounds t w ht0 hwlo hwhi
  have hpos : 0 < w/t := by omega
  have hc : ((w/t).toNat : Int) = w/t := Int.toNat_of_nonneg (Int.le_of_lt hpos)
  have hk : 0 < (w/t).toNat := by omega
  have hs := balanceList_spec n (w/t).toNat hk
  change (heights n t w).length = (w/t).toNat ∧
    (heights n t w).Pairwise (· < ·) ∧ (heights n t w).sum=n ∧ _ at hs
  refine ⟨hs.1, hs.2.1, hs.2.2.1, ?_⟩
  intro h hh
  have hnear : Near n (w/t) h := by
    have H := hs.2.2.2 h hh
    rw [hc] at H
    exact H
  have hb := height_bounds n t (w/t) h ht hnlo hnhi hl.1 hl.2 hnear
  have hr0 := Int.emod_nonneg w (show t ≠ 0 by omega)
  have hr1 := Int.emod_lt_of_pos w ht0
  have hdiv := Int.mul_ediv_add_emod w t
  have ha := area_bounds n t w (w/t) h (w%t) ht0
    ⟨Int.le_of_lt hpos, hl.2⟩ ⟨by omega, hb.2⟩ ⟨hr0, hr1⟩ hdiv.symm hnear
  exact ⟨hb.1, hb.2, ha⟩

def Piece (n t j w h : Int) : Prop :=
  (1 ≤ j ∧ j ≤ 3) ∧ w ∈ widths n t j ∧ h ∈ heights n t w

theorem piece_bounds (n t j w h : Int) (ht : 1000 ≤ t) (hnlo : 100*t^6 ≤ n)
    (hnhi : n ≤ 200*t^6) (hp : Piece n t j w h) :
    0 < w ∧ w < h ∧ n*t-42000*t^5 ≤ w*h ∧ w*h ≤ n*t+42000*t^5 := by
  have ht3 : 0 < t^3 := Int.pow_pos (by omega)
  have hw := (widths_spec n t j ht hnlo hnhi hp.1).2.2.2 w hp.2.1
  have hh := (heights_spec n t w ht hnlo hnhi hw.2.1 hw.2.2).2.2.2 h hp.2.2
  exact ⟨by omega, by omega, hh.2.2⟩

-- The unordered length pair is a complete obstruction to congruence here.
-- This theorem proves injectivity between strip/height choices. The two
-- Pairwise properties in widths_spec and heights_spec exclude duplicate
-- occurrences within the corresponding lists.
theorem shape_injective (n t j k w v h g : Int) (ht : 1000 ≤ t)
    (hnlo : 100*t^6 ≤ n) (hnhi : n ≤ 200*t^6)
    (hp : Piece n t j w h) (hq : Piece n t k v g)
    (hs : (w=v ∧ h=g) ∨ (w=g ∧ h=v)) : j=k ∧ w=v ∧ h=g := by
  have hb := piece_bounds n t j w h ht hnlo hnhi hp
  have hc := piece_bounds n t k v g ht hnlo hnhi hq
  have hwv : w=v ∧ h=g := by omega
  have H1 := (widths_spec n t j ht hnlo hnhi hp.1).2.2.2 w hp.2.1
  have H2 := (widths_spec n t k ht hnlo hnhi hq.1).2.2.2 v hq.2.1
  have ht3 : 0 < t^3 := Int.pow_pos (by omega)
  have hN : 100*(t^3)*(t^3) ≤ n := by grind
  have hjk : j=k := by
    by_cases hne : j=k
    · exact hne
    · have hkw : Near n (k*t^3) w := by rw [hwv.1]; exact H2.1
      exact False.elim (widths_disjoint n (t^3) w j k ht3 hN hp.1 hq.1 hne H1.1 hkw)
  exact ⟨hjk, hwv⟩

theorem defect_bound (n t j k w v h g : Int) (ht : 1000 ≤ t)
    (hnlo : 100*t^6 ≤ n) (hnhi : n ≤ 200*t^6)
    (hp : Piece n t j w h) (hq : Piece n t k v g) :
    2*(w*h)-2*(v*g) ≤ 168000*t^5 := by
  have h1 := (piece_bounds n t j w h ht hnlo hnhi hp).2.2
  have h2 := (piece_bounds n t k v g ht hnlo hnhi hq).2.2
  omega

-- A strip plan is an exact partition, not just a collection of near-area
-- dimensions: each integral coordinate is in a unique successive interval.
def Locate : List Int → Nat → Int → Prop
  | [], _, _ => False
  | a::_, 0, x => 0 ≤ x ∧ x < a
  | a::L, i+1, x => Locate L i (x-a)

theorem pos_sum_nonneg (L : List Int) (hpos : ∀ a ∈ L, 0 < a) : 0 ≤ L.sum := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have ha := hpos a (by simp)
    have hL : ∀ b ∈ L, 0 < b := by intro b hb; exact hpos b (by simp [hb])
    have H := ih hL
    simp only [List.sum_cons]
    omega

theorem locate_bounds (L : List Int) (i : Nat) (x : Int)
    (hpos : ∀ a ∈ L, 0 < a) (h : Locate L i x) :
    0 ≤ x ∧ x < L.sum ∧ i < L.length := by
  induction L generalizing i x with
  | nil => simp [Locate] at h
  | cons a L ih =>
    have ha := hpos a (by simp)
    have hL : ∀ b ∈ L, 0 < b := by intro b hb; exact hpos b (by simp [hb])
    cases i with
    | zero =>
      change 0 ≤ x ∧ x < a at h
      have hsum := pos_sum_nonneg L hL
      simp only [List.sum_cons, List.length_cons]
      omega
    | succ i =>
      change Locate L i (x-a) at h
      have H := ih i (x-a) hL h
      simp only [List.sum_cons, List.length_cons]
      omega

theorem locate_partition (L : List Int) (x : Int) (hpos : ∀ a ∈ L, 0 < a)
    (hx : 0 ≤ x ∧ x < L.sum) : ∃ i : Nat, Locate L i x ∧ ∀ j, Locate L j x → j=i := by
  induction L generalizing x with
  | nil => simp at hx; omega
  | cons a L ih =>
    have ha := hpos a (by simp)
    have hL : ∀ b ∈ L, 0 < b := by intro b hb; exact hpos b (by simp [hb])
    by_cases hxa : x<a
    · refine ⟨0, ?_, ?_⟩
      · exact ⟨hx.1, hxa⟩
      · intro j hj
        cases j with
        | zero => rfl
        | succ j =>
          change Locate L j (x-a) at hj
          have H := locate_bounds L j (x-a) hL hj
          omega
    · have htail : 0 ≤ x-a ∧ x-a < L.sum := by
        simp only [List.sum_cons] at hx
        omega
      obtain ⟨i, hi, huniq⟩ := ih (x-a) hL htail
      refine ⟨i+1, hi, ?_⟩
      intro j hj
      cases j with
      | zero =>
        change 0 ≤ x ∧ x<a at hj
        omega
      | succ j =>
        change Locate L j (x-a) at hj
        have H := huniq j hj
        omega

-- Exact coordinate model for unit triangles. x,y are THREE times the
-- axial coordinates of the centroid. A valid triangle centroid has x,y
-- both 1 mod 3 or both 2 mod 3. Since hex boundaries have integer axial
-- coordinates, the strict bounds are equivalent to whole-triangle containment.
def Tri (x y : Int) : Prop := (x%3=1 ∧ y%3=1) ∨ (x%3=2 ∧ y%3=2)

def HexTri (n x y : Int) : Prop :=
  Tri x y ∧ -3*n < x ∧ x < 3*n ∧ -3*n < y ∧ y < 3*n ∧ -3*n < x+y ∧ x+y < 3*n

def RhombTri (n a b : Int) : Prop :=
  ((a%3=1 ∧ b%3=2) ∨ (a%3=2 ∧ b%3=1)) ∧ 0<a ∧ a<3*n ∧ 0<b ∧ b<3*n

-- These are the three pairs of integral oblique coordinates for the
-- rhombi spanned by alternating radial lattice directions.
def toRhomb (j x y : Int) : Int × Int :=
  if j=1 then (x+y,y) else if j=2 then (-x,-x-y) else (-y,x)

def fromRhomb (j a b : Int) : Int × Int :=
  if j=1 then (a-b,b) else if j=2 then (-a,a-b) else (b,-a)

theorem tri_nonzero (x y : Int) (h : Tri x y) : x ≠ 0 ∧ y ≠ 0 ∧ x+y ≠ 0 := by
  unfold Tri at h
  omega

theorem hex_to_rhombi (n x y : Int) (h : HexTri n x y) :
    ∃ j : Int, (1 ≤ j ∧ j ≤ 3) ∧ RhombTri n (toRhomb j x y).1 (toRhomb j x y).2 ∧
      ∀ k : Int, (1 ≤ k ∧ k ≤ 3) → RhombTri n (toRhomb k x y).1 (toRhomb k x y).2 → k=j := by
  have hn := tri_nonzero x y h.1
  have hr := h.1
  unfold Tri at hr
  unfold HexTri at h
  by_cases h1 : 0<y ∧ 0<x+y
  · refine ⟨1, by decide, ?_, ?_⟩
    · simp [toRhomb, RhombTri]; omega
    · intro k hk hh
      have H : k=1 ∨ k=2 ∨ k=3 := by omega
      rcases H with H|H|H <;> subst k <;> simp [toRhomb,RhombTri] at hh <;> omega
  · by_cases h2 : x<0 ∧ x+y<0
    · refine ⟨2, by decide, ?_, ?_⟩
      · simp [toRhomb,RhombTri]; omega
      · intro k hk hh
        have H : k=1 ∨ k=2 ∨ k=3 := by omega
        rcases H with H|H|H <;> subst k <;> simp [toRhomb,RhombTri] at hh <;> omega
    · have h3 : y<0 ∧ 0<x := by omega
      refine ⟨3, by decide, ?_, ?_⟩
      · simp [toRhomb,RhombTri]; omega
      · intro k hk hh
        have H : k=1 ∨ k=2 ∨ k=3 := by omega
        rcases H with H|H|H <;> subst k <;> simp [toRhomb,RhombTri] at hh <;> omega

theorem rhombi_to_hex (n j a b : Int) (hj : 1 ≤ j ∧ j ≤ 3) (h : RhombTri n a b) :
    HexTri n (fromRhomb j a b).1 (fromRhomb j a b).2 := by
  have H : j=1 ∨ j=2 ∨ j=3 := by omega
  unfold RhombTri at h
  rcases H with H|H|H <;> subst j <;> simp [fromRhomb,HexTri,Tri] <;> omega

theorem rhomb_inverse (j x y : Int) (hj : 1 ≤ j ∧ j ≤ 3) :
    fromRhomb j (toRhomb j x y).1 (toRhomb j x y).2=(x,y) := by
  have H : j=1 ∨ j=2 ∨ j=3 := by omega
  rcases H with H|H|H <;> subst j <;> simp [fromRhomb,toRhomb] <;> omega

theorem hex_inverse (j a b : Int) (hj : 1 ≤ j ∧ j ≤ 3) :
    toRhomb j (fromRhomb j a b).1 (fromRhomb j a b).2=(a,b) := by
  have H : j=1 ∨ j=2 ∨ j=3 := by omega
  rcases H with H|H|H <;> subst j <;> simp [fromRhomb,toRhomb] <;> omega

-- Every fundamental cell (p,q) has exactly two triangles, encoded as
-- (3p+1,3q+2) and (3p+2,3q+1) in its rhombus basis.
theorem rhomb_cell (n a b : Int) (h : RhombTri n a b) :
    0 ≤ a/3 ∧ a/3<n ∧ 0 ≤ b/3 ∧ b/3<n ∧
    ((a=3*(a/3)+1 ∧ b=3*(b/3)+2) ∨ (a=3*(a/3)+2 ∧ b=3*(b/3)+1)) := by
  unfold RhombTri at h
  omega

theorem cell_triangles (n p q : Int) (hp : 0 ≤ p ∧ p<n) (hq : 0 ≤ q ∧ q<n) :
    RhombTri n (3*p+1) (3*q+2) ∧ RhombTri n (3*p+2) (3*q+1) := by
  unfold RhombTri
  omega

-- The integer-cell partition in each coordinate rhombus. For every cell
-- (x,y), there is a unique strip index and, within it, a unique height index.
-- The strip width can be read by getElem using locate_bounds.
theorem plan_covers (n t j x y : Int) (ht : 1000 ≤ t) (hnlo : 100*t^6 ≤ n)
    (hnhi : n ≤ 200*t^6) (hj : 1 ≤ j ∧ j ≤ 3)
    (hx : 0 ≤ x ∧ x<n) (hy : 0 ≤ y ∧ y<n) :
    ∃ i : Nat, ∃ hi : i < (widths n t j).length,
      Locate (widths n t j) i x ∧
      (∀ k, Locate (widths n t j) k x → k=i) ∧
      ∃ l : Nat, Locate (heights n t (widths n t j)[i]) l y ∧
        ∀ m, Locate (heights n t (widths n t j)[i]) m y → m=l := by
  have hW := widths_spec n t j ht hnlo hnhi hj
  have ht3 : 0 < t^3 := Int.pow_pos (by omega)
  have hwpos : ∀ w ∈ widths n t j, 0 < w := by
    intro w hw
    have H := hW.2.2.2 w hw
    omega
  have hx' : 0 ≤ x ∧ x<(widths n t j).sum := by rw [hW.2.2.1]; exact hx
  obtain ⟨i, hi, huniq⟩ := locate_partition (widths n t j) x hwpos hx'
  have hi' := (locate_bounds (widths n t j) i x hwpos hi).2.2
  refine ⟨i, hi', hi, huniq, ?_⟩
  let w := (widths n t j)[i]
  have hw := hW.2.2.2 w (List.getElem_mem hi')
  have hH := heights_spec n t w ht hnlo hnhi hw.2.1 hw.2.2
  have hhpos : ∀ h ∈ heights n t w, 0 < h := by
    intro h hh
    have H := hH.2.2.2 h hh
    omega
  have hy' : 0 ≤ y ∧ y<(heights n t w).sum := by rw [hH.2.2.1]; exact hy
  exact locate_partition (heights n t w) y hhpos hy'

-- Existence of the sixth-root parameter for every large integer n.
theorem root6 (m : Nat) : ∃ t : Nat, t^6 ≤ m ∧ m < (t+1)^6 := by
  induction m with
  | zero => exact ⟨0, by decide, by decide⟩
  | succ m ih =>
    obtain ⟨t, h1, h2⟩ := ih
    by_cases H : m+1 < (t+1)^6
    · exact ⟨t, by omega, H⟩
    · have H' : m+1=(t+1)^6 := by omega
      exact ⟨t+1, by omega, by rw [H']; exact Nat.pow_lt_pow_left (by omega) (by decide)⟩

-- A deliberately loose binomial estimate adequate for t >= 1000.
theorem sixth_step (t : Int) (ht : 1000 ≤ t) : (t+1)^6 ≤ 2*t^6 := by
  have ht0 : 0 < t := by omega
  have ht1 : 1 ≤ t := by omega
  have h0 : 1 ≤ t^5 := by
    have H1 : 1 ≤ t*t := by
      have A := Int.mul_le_mul_of_nonneg_right ht1 (Int.le_of_lt ht0)
      grind
    have H2 : 1 ≤ t^3 := by
      have A := Int.mul_le_mul_of_nonneg_right H1 (Int.le_of_lt ht0)
      grind
    have H3 : 1 ≤ t^4 := by
      have A := Int.mul_le_mul_of_nonneg_right H2 (Int.le_of_lt ht0)
      grind
    have A := Int.mul_le_mul_of_nonneg_right H3 (Int.le_of_lt ht0)
    grind
  have ht2 : 0 < t^2 := Int.pow_pos ht0
  have ht3 : 0 < t^3 := Int.pow_pos ht0
  have ht4 : 0 < t^4 := Int.pow_pos ht0
  have ht5 : 0 < t^5 := Int.pow_pos ht0
  have h12 : t ≤ t^2 := by
    have A := Int.mul_le_mul_of_nonneg_right ht1 (Int.le_of_lt ht0)
    grind
  have h23 : t^2 ≤ t^3 := by
    have A := Int.mul_le_mul_of_nonneg_right ht1 (Int.le_of_lt ht2)
    grind
  have h34 : t^3 ≤ t^4 := by
    have A := Int.mul_le_mul_of_nonneg_right ht1 (Int.le_of_lt ht3)
    grind
  have h45 : t^4 ≤ t^5 := by
    have A := Int.mul_le_mul_of_nonneg_right ht1 (Int.le_of_lt ht4)
    grind
  have h56 : 1000*t^5 ≤ t^6 := by
    have A := Int.mul_le_mul_of_nonneg_right ht (Int.le_of_lt ht5)
    grind
  grind

theorem parameter (n T : Nat) (hT : 1000 ≤ T) (hn : 100*T^6 ≤ n) :
    ∃ t : Nat, T ≤ t ∧ 100*(t : Int)^6 ≤ (n : Int) ∧ (n : Int) ≤ 200*(t : Int)^6 := by
  obtain ⟨t, h1, h2⟩ := root6 (n/100)
  have h3 : T^6 ≤ n/100 := (Nat.le_div_iff_mul_le (by decide : 0<100)).2 (by omega)
  have ht : T ≤ t := by
    by_cases H : T≤t
    · exact H
    · have H' : t+1≤T := by omega
      have H'' := Nat.pow_le_pow_left H' 6
      omega
  have hlo : 100*t^6≤n := by
    have H := (Nat.le_div_iff_mul_le (by decide : 0<100)).1 h1
    omega
  have hhi : n<100*(t+1)^6 := by
    have H := (Nat.div_lt_iff_lt_mul (by decide : 0<100)).1 h2
    omega
  have hlo' : 100*(t : Int)^6 ≤ (n : Int) := by
    exact_mod_cast hlo
  have hhi' : (n : Int)<100*((t : Int)+1)^6 := by
    exact_mod_cast hhi
  have hstep := sixth_step (t : Int) (by omega)
  exact ⟨t, ht, hlo', by omega⟩

-- Relate the recursive interval partition to the literal integer endpoints.
theorem locate_interval (L : List Int) (i : Nat) (x : Int) (hi : i<L.length) :
    Locate L i x ↔ (L.take i).sum ≤ x ∧ x < (L.take i).sum + L[i] := by
  induction L generalizing i x with
  | nil => simp at hi
  | cons a L ih =>
    cases i with
    | zero => simp [Locate]
    | succ i =>
      have hi' : i<L.length := by simpa using hi
      change Locate L i (x-a) ↔ _
      rw [ih i (x-a) hi']
      simp only [List.take_succ_cons, List.sum_cons, List.getElem_cons_succ]
      omega

theorem strict_list_injective (L : List Int) (hL : L.Pairwise (· < ·))
    (i j : Nat) (hi : i<L.length) (hj : j<L.length) (h : L[i]=L[j]) : i=j := by
  have H := List.pairwise_iff_getElem.mp hL
  by_cases hij : i<j
  · have H' := H i j hi hj hij
    omega
  · by_cases hji : j<i
    · have H' := H j i hj hi hji
      omega
    · omega

-- A literal piece indexed by its strip and its height interval.
structure TileIndex (n t : Int) where
  j : Int
  jvalid : 1 ≤ j ∧ j ≤ 3
  i : Nat
  ivalid : i < (widths n t j).length
  l : Nat
  lvalid : l < (heights n t (widths n t j)[i]).length

def TileIndex.w {n t : Int} (P : TileIndex n t) : Int := (widths n t P.j)[P.i]'P.ivalid

def TileIndex.h {n t : Int} (P : TileIndex n t) : Int := (heights n t P.w)[P.l]'P.lvalid

def TileIndex.area {n t : Int} (P : TileIndex n t) : Int := 2*(P.w*P.h)

def TileIndex.contains {n t : Int} (P : TileIndex n t) (x y : Int) : Prop :=
  RhombTri n (toRhomb P.j x y).1 (toRhomb P.j x y).2 ∧
  Locate (widths n t P.j) P.i ((toRhomb P.j x y).1/3) ∧
  Locate (heights n t P.w) P.l ((toRhomb P.j x y).2/3)

theorem tile_piece {n t : Int} (P : TileIndex n t) : Piece n t P.j P.w P.h :=
  ⟨P.jvalid, List.getElem_mem P.ivalid, List.getElem_mem P.lvalid⟩

theorem tile_shape_injective {n t : Int} (P Q : TileIndex n t)
    (ht : 1000 ≤ t) (hnlo : 100*t^6 ≤ n) (hnhi : n ≤ 200*t^6)
    (hs : (P.w=Q.w ∧ P.h=Q.h) ∨ (P.w=Q.h ∧ P.h=Q.w)) : P=Q := by
  have H := shape_injective n t P.j Q.j P.w Q.w P.h Q.h ht hnlo hnhi (tile_piece P) (tile_piece Q) hs
  rcases P with ⟨j,hj,i,hi,l,hl⟩
  rcases Q with ⟨k,hk,m,hm,r,hr⟩
  simp only [TileIndex.w, TileIndex.h] at H
  rcases H with ⟨hjk,hw,hh⟩
  subst k
  have hi' := strict_list_injective (widths n t j) (widths_spec n t j ht hnlo hnhi hj).2.1 i m hi hm hw
  subst m
  have hwmem := (widths_spec n t j ht hnlo hnhi hj).2.2.2 (widths n t j)[i] (List.getElem_mem hi)
  have hl' := strict_list_injective (heights n t (widths n t j)[i])
    (heights_spec n t (widths n t j)[i] ht hnlo hnhi hwmem.2.1 hwmem.2.2).2.1 l r hl hr hh
  subst r
  rfl

theorem tile_partition (n t x y : Int) (ht : 1000 ≤ t) (hnlo : 100*t^6 ≤ n)
    (hnhi : n ≤ 200*t^6) (H : HexTri n x y) :
    ∃ P : TileIndex n t, P.contains x y ∧ ∀ Q : TileIndex n t, Q.contains x y → Q=P := by
  obtain ⟨j,hj,hR,hunique⟩ := hex_to_rhombi n x y H
  let a := (toRhomb j x y).1
  let b := (toRhomb j x y).2
  have hc := rhomb_cell n a b hR
  obtain ⟨i,hi,hloc,huloc,l,hl,hul⟩ := plan_covers n t j (a/3) (b/3) ht hnlo hnhi hj ⟨hc.1,hc.2.1⟩ ⟨hc.2.2.1,hc.2.2.2.1⟩
  let w := (widths n t j)[i]
  have ht3 : 0 < t^3 := Int.pow_pos (by omega)
  have hw := (widths_spec n t j ht hnlo hnhi hj).2.2.2 w (List.getElem_mem hi)
  have hpos : ∀ h ∈ heights n t w, 0 < h := by
    intro h hh
    have H' := (heights_spec n t w ht hnlo hnhi hw.2.1 hw.2.2).2.2.2 h hh
    omega
  have hl' : l < (heights n t w).length := (locate_bounds (heights n t w) l (b/3) hpos hl).2.2
  let P : TileIndex n t := ⟨j,hj,i,hi,l,hl'⟩
  refine ⟨P, ⟨hR,hloc,hl⟩, ?_⟩
  intro Q hQ
  rcases Q with ⟨k,hk,m,hm,r,hr⟩
  have hjk : k=j := hunique k hk hQ.1
  subst k
  have him : m=i := huloc m hQ.2.1
  subst m
  have hrl : r=l := hul r hQ.2.2
  subst r
  rfl

theorem tile_inside {n t : Int} (P : TileIndex n t) (x y : Int) (h : P.contains x y) : HexTri n x y := by
  have H := rhombi_to_hex n P.j (toRhomb P.j x y).1 (toRhomb P.j x y).2 P.jvalid h.1
  have H' := rhomb_inverse P.j x y P.jvalid
  rw [H'] at H
  exact H

-- Existence of a nonempty tile in each rhombus (so the admissible partition
-- has at least three pieces). Its membership of a literal triangle also
-- follows from the covering result and the inverse maps.
theorem tile_each_rhomb (n t j : Int) (ht : 1000 ≤ t) (hnlo : 100*t^6 ≤ n)
    (hnhi : n ≤ 200*t^6) (hj : 1 ≤ j ∧ j ≤ 3) :
    ∃ P : TileIndex n t, P.j=j := by
  have ht6 : 0 < t^6 := Int.pow_pos (by omega)
  have hn : 0 < n := by omega
  have hR : RhombTri n 1 2 := (cell_triangles n 0 0 ⟨by decide,hn⟩ ⟨by decide,hn⟩).1
  have hHex := rhombi_to_hex n j 1 2 hj hR
  obtain ⟨P,hP,_⟩ := tile_partition n t (fromRhomb j 1 2).1 (fromRhomb j 1 2).2 ht hnlo hnhi hHex
  have H' := hex_inverse j 1 2 hj
  obtain ⟨k,hk,hkR,hku⟩ := hex_to_rhombi n (fromRhomb j 1 2).1 (fromRhomb j 1 2).2 hHex
  have hjk : j=k := hku j hj (by rw [H']; exact hR)
  have hPk : P.j=k := hku P.j P.jvalid hP.1
  exact ⟨P, by omega⟩

-- Exact local cell coordinates of a tile. The two orientations of each
-- fundamental parallelogram have centroid offsets (1,2) and (2,1).
def TileIndex.x0 {n t : Int} (P : TileIndex n t) : Int := ((widths n t P.j).take P.i).sum

def TileIndex.y0 {n t : Int} (P : TileIndex n t) : Int := ((heights n t P.w).take P.l).sum

def TileIndex.localTri {n t : Int} (P : TileIndex n t) (u v c : Int) : Int × Int :=
  fromRhomb P.j (3*(P.x0+u)+c) (3*(P.y0+v)+3-c)

theorem tile_local_in {n t : Int} (P : TileIndex n t) (u v c : Int)
    (ht : 1000 ≤ t) (hnlo : 100*t^6 ≤ n) (hnhi : n ≤ 200*t^6)
    (hu : 0 ≤ u ∧ u<P.w) (hv : 0 ≤ v ∧ v<P.h) (hc : c=1 ∨ c=2) :
    P.contains (P.localTri u v c).1 (P.localTri u v c).2 := by
  have hW := widths_spec n t P.j ht hnlo hnhi P.jvalid
  have ht3 : 0 < t^3 := Int.pow_pos (by omega)
  have hwpos : ∀ w ∈ widths n t P.j, 0<w := by
    intro w hw; have H := hW.2.2.2 w hw; omega
  have hw := hW.2.2.2 P.w (List.getElem_mem P.ivalid)
  have hH := heights_spec n t P.w ht hnlo hnhi hw.2.1 hw.2.2
  have hhpos : ∀ h ∈ heights n t P.w, 0<h := by
    intro h hh; have H := hH.2.2.2 h hh; omega
  have hlocW : Locate (widths n t P.j) P.i (P.x0+u) := by
    apply (locate_interval _ _ _ P.ivalid).2
    change P.x0 ≤ P.x0+u ∧ P.x0+u<P.x0+P.w
    omega
  have hlocH : Locate (heights n t P.w) P.l (P.y0+v) := by
    apply (locate_interval _ _ _ P.lvalid).2
    change P.y0 ≤ P.y0+v ∧ P.y0+v<P.y0+P.h
    omega
  have H1 := locate_bounds _ _ _ hwpos hlocW
  have H2 := locate_bounds _ _ _ hhpos hlocH
  rw [hW.2.2.1] at H1
  rw [hH.2.2.1] at H2
  have H3 := cell_triangles n (P.x0+u) (P.y0+v) ⟨H1.1,H1.2.1⟩ ⟨H2.1,H2.2.1⟩
  unfold TileIndex.contains TileIndex.localTri
  rw [hex_inverse P.j _ _ P.jvalid]
  rcases hc with hc|hc <;> subst c
  · have he : 3*(P.y0+v)+3-1=3*(P.y0+v)+2 := by omega
    rw [he]
    have he1 : (3*(P.x0+u)+1)/3=P.x0+u := by omega
    have he2 : (3*(P.y0+v)+2)/3=P.y0+v := by omega
    rw [he1,he2]
    exact ⟨H3.1,hlocW,hlocH⟩
  · have he : 3*(P.y0+v)+3-2=3*(P.y0+v)+1 := by omega
    rw [he]
    have he1 : (3*(P.x0+u)+2)/3=P.x0+u := by omega
    have he2 : (3*(P.y0+v)+1)/3=P.y0+v := by omega
    rw [he1,he2]
    exact ⟨H3.2,hlocW,hlocH⟩

theorem tile_local_out {n t : Int} (P : TileIndex n t) (x y : Int)
    (H : P.contains x y) : ∃ u v c : Int,
      (0≤u ∧ u<P.w) ∧ (0≤v ∧ v<P.h) ∧ (c=1 ∨ c=2) ∧
      P.localTri u v c=(x,y) := by
  let a := (toRhomb P.j x y).1
  let b := (toRhomb P.j x y).2
  have h1 := (locate_interval _ _ _ P.ivalid).1 H.2.1
  have h2 := (locate_interval _ _ _ P.lvalid).1 H.2.2
  change P.x0≤a/3 ∧ a/3<P.x0+P.w at h1
  change P.y0≤b/3 ∧ b/3<P.y0+P.h at h2
  have hc := (rhomb_cell n a b H.1).2.2.2.2
  let u := a/3-P.x0
  let v := b/3-P.y0
  have hu : 0≤u ∧ u<P.w := by omega
  have hv : 0≤v ∧ v<P.h := by omega
  have hi := rhomb_inverse P.j x y P.jvalid
  change fromRhomb P.j a b=(x,y) at hi
  rcases hc with hc|hc
  · refine ⟨u,v,1,hu,hv,Or.inl rfl,?_⟩
    unfold TileIndex.localTri
    have ha : 3*(P.x0+u)+1=a := by omega
    have hb : 3*(P.y0+v)+3-1=b := by omega
    rw [ha,hb,hi]
  · refine ⟨u,v,2,hu,hv,Or.inr rfl,?_⟩
    unfold TileIndex.localTri
    have ha : 3*(P.x0+u)+2=a := by omega
    have hb : 3*(P.y0+v)+3-2=b := by omega
    rw [ha,hb,hi]

theorem tile_local_injective {n t : Int} (P : TileIndex n t) (u v c u' v' c' : Int)
    (hc : c=1 ∨ c=2) (hc' : c'=1 ∨ c'=2)
    (H : P.localTri u v c=P.localTri u' v' c') : u=u' ∧ v=v' ∧ c=c' := by
  unfold TileIndex.localTri at H
  have H' := congrArg (fun z : Int × Int => toRhomb P.j z.1 z.2) H
  rw [hex_inverse P.j _ _ P.jvalid,hex_inverse P.j _ _ P.jvalid] at H'
  have h1 := congrArg Prod.fst H'
  have h2 := congrArg Prod.snd H'
  omega


-- Enumerate exactly the triangles of a tile. The count is the actual
-- length of this duplicate-free list, not an assumed area formula.
def TileIndex.points {n t : Int} (P : TileIndex n t) : List (Int × Int) :=
  (List.range P.w.toNat).flatMap fun (u : Nat) =>
    (List.range P.h.toNat).flatMap fun (v : Nat) =>
      [P.localTri u v 1, P.localTri u v 2]

theorem flat_length_const {α β : Type} (L : List α) (f : α → List β) (k : Nat)
    (H : ∀ a ∈ L, (f a).length=k) : (L.flatMap f).length=L.length*k := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have Ha := H a (by simp)
    have HL : ∀ b ∈ L, (f b).length=k := by intro b hb; exact H b (by simp [hb])
    have h := ih HL
    simp [List.flatMap_cons, Ha, h, Nat.add_mul, Nat.add_comm]

theorem tile_points_count {n t : Int} (P : TileIndex n t) (ht : 1000 ≤ t)
    (hnlo : 100*t^6 ≤ n) (hnhi : n ≤ 200*t^6) : (P.points.length : Int)=P.area := by
  have hp := piece_bounds n t P.j P.w P.h ht hnlo hnhi (tile_piece P)
  have hw : (P.w.toNat : Int)=P.w := Int.toNat_of_nonneg (by omega)
  have hh : (P.h.toNat : Int)=P.h := Int.toNat_of_nonneg (by omega)
  unfold TileIndex.points TileIndex.area
  have H (u : Nat) : ((List.range P.h.toNat).flatMap fun (v : Nat) => [P.localTri u v 1,P.localTri u v 2]).length=P.h.toNat*2 := by
    rw [flat_length_const _ _ 2 (by intro a ha; rfl),List.length_range]
  rw [flat_length_const _ _ (P.h.toNat*2) (by intro u hu; exact H u),List.length_range]
  push_cast
  rw [hw,hh]
  grind

theorem tile_points_mem {n t : Int} (P : TileIndex n t) (x y : Int) (ht : 1000 ≤ t)
    (hnlo : 100*t^6 ≤ n) (hnhi : n ≤ 200*t^6) : (x,y) ∈ P.points ↔ P.contains x y := by
  have hp := piece_bounds n t P.j P.w P.h ht hnlo hnhi (tile_piece P)
  have hw : (P.w.toNat : Int)=P.w := Int.toNat_of_nonneg (by omega)
  have hh : (P.h.toNat : Int)=P.h := Int.toNat_of_nonneg (by omega)
  constructor
  · intro H
    unfold TileIndex.points at H
    simp only [List.mem_flatMap,List.mem_range,List.mem_cons,List.mem_nil_iff,or_false] at H
    obtain ⟨u,hu,v,hv,H⟩ := H
    have hu' : 0 ≤ (u : Int) ∧ (u : Int)<P.w := by omega
    have hv' : 0 ≤ (v : Int) ∧ (v : Int)<P.h := by omega
    rcases H with H|H
    · have h := tile_local_in P u v 1 ht hnlo hnhi hu' hv' (Or.inl rfl)
      rw [←H] at h; exact h
    · have h := tile_local_in P u v 2 ht hnlo hnhi hu' hv' (Or.inr rfl)
      rw [←H] at h; exact h
  · intro H
    obtain ⟨u,v,c,hu,hv,hc,htri⟩ := tile_local_out P x y H
    have hu' : (u.toNat : Int)=u := Int.toNat_of_nonneg hu.1
    have hv' : (v.toNat : Int)=v := Int.toNat_of_nonneg hv.1
    unfold TileIndex.points
    simp only [List.mem_flatMap,List.mem_range,List.mem_cons,List.mem_nil_iff,or_false]
    refine ⟨u.toNat,by omega,v.toNat,by omega,?_⟩
    rw [hu',hv']
    rcases hc with hc|hc <;> subst c
    · exact Or.inl htri.symm
    · exact Or.inr htri.symm

theorem tile_points_nodup {n t : Int} (P : TileIndex n t) : P.points.Nodup := by
  unfold TileIndex.points
  rw [List.nodup_iff_pairwise_ne,List.pairwise_flatMap]
  constructor
  · intro u hu
    rw [List.pairwise_flatMap]
    constructor
    · intro v hv
      simp only [List.pairwise_cons,List.mem_cons,List.mem_nil_iff,or_false]
      refine ⟨?_,by simp⟩
      intro a ha h
      subst a
      have H := tile_local_injective P u v 1 u v 2 (Or.inl rfl) (Or.inr rfl) h
      omega
    · apply List.Pairwise.imp_of_mem _ (List.nodup_iff_pairwise_ne.mp List.nodup_range)
      intro v v' hv hv' hne a ha b hb hab
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at ha hb
      rcases ha with ha|ha <;> rcases hb with hb|hb <;> rw [ha,hb] at hab
      all_goals first
        | have H := tile_local_injective P u v 1 u v' 1 (Or.inl rfl) (Or.inl rfl) hab; omega
        | have H := tile_local_injective P u v 1 u v' 2 (Or.inl rfl) (Or.inr rfl) hab; omega
        | have H := tile_local_injective P u v 2 u v' 1 (Or.inr rfl) (Or.inl rfl) hab; omega
        | have H := tile_local_injective P u v 2 u v' 2 (Or.inr rfl) (Or.inr rfl) hab; omega
  · apply List.Pairwise.imp_of_mem _ (List.nodup_iff_pairwise_ne.mp List.nodup_range)
    intro u u' hu hu' hne a ha b hb hab
    simp only [List.mem_flatMap,List.mem_range,List.mem_cons,List.mem_nil_iff,or_false] at ha hb
    obtain ⟨v,hv,ha⟩ := ha
    obtain ⟨v',hv',hb⟩ := hb
    rcases ha with ha|ha <;> rcases hb with hb|hb <;> rw [ha,hb] at hab
    all_goals first
      | have H := tile_local_injective P u v 1 u' v' 1 (Or.inl rfl) (Or.inl rfl) hab; omega
      | have H := tile_local_injective P u v 1 u' v' 2 (Or.inl rfl) (Or.inr rfl) hab; omega
      | have H := tile_local_injective P u v 2 u' v' 1 (Or.inr rfl) (Or.inl rfl) hab; omega
      | have H := tile_local_injective P u v 2 u' v' 2 (Or.inr rfl) (Or.inr rfl) hab; omega


-- An integer formulation of the little-o statement, avoiding an analytic
-- library: for every prescribed multiplier M, all sufficiently large n
-- admit a covering by pairwise noncongruent coordinate parallelograms
-- with M times every signed area difference at most n.
theorem sublinear (M : Nat) : ∃ N : Nat, ∀ n : Nat, N ≤ n → ∃ t : Int,
    (1000 ≤ t ∧ 100*t^6 ≤ (n : Int) ∧ (n : Int) ≤ 200*t^6) ∧
    (∀ x y : Int, HexTri (n : Int) x y → ∃ P : TileIndex (n : Int) t,
        P.contains x y ∧ ∀ Q : TileIndex (n : Int) t, Q.contains x y → Q=P) ∧
    (∀ (P : TileIndex (n : Int) t) (x y : Int), P.contains x y → HexTri (n : Int) x y) ∧
    (∀ j : Int, 1 ≤ j ∧ j ≤ 3 → ∃ P : TileIndex (n : Int) t, P.j=j) ∧
    (∀ P Q : TileIndex (n : Int) t,
      ((P.w=Q.w ∧ P.h=Q.h) ∨ (P.w=Q.h ∧ P.h=Q.w)) → P=Q) ∧
    (∀ P Q : TileIndex (n : Int) t, (M : Int)*(P.area-Q.area) ≤ (n : Int)) := by
  let T := max 1000 (1680*M)
  refine ⟨100*T^6, ?_⟩
  intro n hn
  have hT : 1000 ≤ T := Nat.le_max_left _ _
  obtain ⟨t,ht,hnlo,hnhi⟩ := parameter n T hT hn
  have ht' : 1000 ≤ (t : Int) := by omega
  have hMt : 1680*(M : Int) ≤ (t : Int) := by
    have H : 1680*M ≤ T := Nat.le_max_right _ _
    omega
  refine ⟨(t : Int), ⟨ht',hnlo,hnhi⟩, ?_, ?_, ?_, ?_, ?_⟩
  · intro x y H; exact tile_partition n t x y ht' hnlo hnhi H
  · intro P x y H; exact tile_inside P x y H
  · intro j hj; exact tile_each_rhomb n t j ht' hnlo hnhi hj
  · intro P Q H; exact tile_shape_injective P Q ht' hnlo hnhi H
  · intro P Q
    have hd := defect_bound n t P.j Q.j P.w Q.w P.h Q.h ht' hnlo hnhi (tile_piece P) (tile_piece Q)
    change (M : Int)*(2*(P.w*P.h)-2*(Q.w*Q.h)) ≤ (n : Int)
    have HM := Int.mul_le_mul_of_nonneg_left hd (show 0 ≤ (M : Int) by omega)
    have ht5 : 0 < (t : Int)^5 := Int.pow_pos (by omega)
    have Ht := Int.mul_le_mul_of_nonneg_right hMt (Int.le_of_lt ht5)
    grind

-- Final exact triangular-cell version: the defect uses the actual counts
-- of triangles in the disjoint pieces. The real-plane bridge is that each
-- local cell rectangle is a convex lattice parallelogram and Euclidean
-- congruence preserves its unordered side lengths.
theorem sublinear_counted (M : Nat) : ∃ N : Nat, ∀ n : Nat, N ≤ n → ∃ t : Int,
    (∀ x y : Int, HexTri (n : Int) x y → ∃ P : TileIndex (n : Int) t,
        (x,y) ∈ P.points ∧ ∀ Q : TileIndex (n : Int) t, (x,y) ∈ Q.points → Q=P) ∧
    (∀ (P : TileIndex (n : Int) t) (x y : Int), (x,y) ∈ P.points → HexTri (n : Int) x y) ∧
    (∀ P : TileIndex (n : Int) t, P.points.Nodup ∧ 0 < P.points.length ∧ 0<P.w ∧ P.w<P.h) ∧
    (∀ j : Int, 1 ≤ j ∧ j ≤ 3 → ∃ P : TileIndex (n : Int) t, P.j=j) ∧
    (∀ P Q : TileIndex (n : Int) t,
      ((P.w=Q.w ∧ P.h=Q.h) ∨ (P.w=Q.h ∧ P.h=Q.w)) → P=Q) ∧
    (∀ P Q : TileIndex (n : Int) t, (M : Int)*((P.points.length : Int)-(Q.points.length : Int)) ≤ (n : Int)) := by
  obtain ⟨N,hN⟩ := sublinear M
  refine ⟨N,?_⟩
  intro n hn
  obtain ⟨t,⟨ht,hlo,hhi⟩,hcov,hinside,heach,hshape,harea⟩ := hN n hn
  refine ⟨t,?_,?_,?_,heach,hshape,?_⟩
  · intro x y H
    obtain ⟨P,hP,hU⟩ := hcov x y H
    exact ⟨P,(tile_points_mem P x y ht hlo hhi).2 hP, fun Q hQ => hU Q ((tile_points_mem Q x y ht hlo hhi).1 hQ)⟩
  · intro P x y H
    exact hinside P x y ((tile_points_mem P x y ht hlo hhi).1 H)
  · intro P
    have hp := piece_bounds n t P.j P.w P.h ht hlo hhi (tile_piece P)
    have hlen := tile_points_count P ht hlo hhi
    have hwh : 0 < P.w*P.h := Int.mul_pos hp.1 (by omega)
    change (P.points.length : Int)=2*(P.w*P.h) at hlen
    exact ⟨tile_points_nodup P,by omega,hp.1,hp.2.1⟩
  · intro P Q
    rw [tile_points_count P ht hlo hhi,tile_points_count Q ht hlo hhi]
    exact harea P Q

end Roldan15

#print axioms Roldan15.balanced
#print axioms Roldan15.width_bounds
#print axioms Roldan15.widths_disjoint
#print axioms Roldan15.count_bounds
#print axioms Roldan15.height_bounds
#print axioms Roldan15.area_bounds
#print axioms Roldan15.widths_spec
#print axioms Roldan15.heights_spec
#print axioms Roldan15.shape_injective
#print axioms Roldan15.defect_bound
#print axioms Roldan15.locate_partition
#print axioms Roldan15.hex_to_rhombi
#print axioms Roldan15.rhombi_to_hex
#print axioms Roldan15.rhomb_inverse
#print axioms Roldan15.hex_inverse
#print axioms Roldan15.rhomb_cell
#print axioms Roldan15.cell_triangles
#print axioms Roldan15.plan_covers
#print axioms Roldan15.parameter
#print axioms Roldan15.locate_interval
#print axioms Roldan15.tile_shape_injective
#print axioms Roldan15.tile_partition
#print axioms Roldan15.tile_each_rhomb
#print axioms Roldan15.sublinear

#print axioms Roldan15.tile_local_in
#print axioms Roldan15.tile_local_out
#print axioms Roldan15.tile_local_injective

#print axioms Roldan15.tile_points_count
#print axioms Roldan15.tile_points_mem
#print axioms Roldan15.tile_points_nodup

#print axioms Roldan15.sublinear_counted
