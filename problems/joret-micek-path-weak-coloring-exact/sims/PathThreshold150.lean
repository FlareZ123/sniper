import Std

namespace PathThreshold150

/-- The state consists of distances to earlier spine boundaries. Distances
    beyond r may be retained: they never contribute to a positive offset. -/
def visible (r : Nat) (s : List Nat) (i : Nat) : Nat :=
  (s.filter (fun d => decide (d+i <= r))).length

def load (r : Nat) (s : List Nat) : Nat → Nat
  | 0 => 0
  | n+1 => load r s n + 2 ^ visible r s (n+1)

def feasible (r m h : Nat) (s : List Nat) (L : Nat) : Prop :=
  1 <= L ∧ L <= m ∧ 1 + visible r s L <= h+1 ∧ load r s (L-1) < m

def greedy (r m h : Nat) (s : List Nat) (L : Nat) : Prop :=
  feasible r m h s L ∧ ∀ l, feasible r m h s l → l <= L

theorem visible_cons (r a i : Nat) (s : List Nat) :
    visible r (a::s) i = (if a+i <= r then 1 else 0) + visible r s i := by
  simp [visible]
  split <;> simp_all <;> omega

theorem visible_inactive (r i : Nat) (s : List Nat)
    (hi : 0 < i) (hs : ∀ d ∈ s, r <= d) : visible r s i = 0 := by
  induction s with
  | nil => simp [visible]
  | cons a s ih =>
    have ha := hs a (by simp)
    have ht : ∀ d ∈ s, r <= d := by
      intro d hd
      exact hs d (by simp [hd])
    rw [visible_cons, ih ht]
    have hn : ¬ a+i <= r := by omega
    simp [hn]

theorem visible_one (r a i : Nat) (s : List Nat)
    (hi : 0 < i) (hs : ∀ d ∈ s, r <= d) :
    visible r (a::s) i = if a+i <= r then 1 else 0 := by
  rw [visible_cons, visible_inactive r i s hi hs]
  omega

theorem visible_two (r a b i : Nat) (s : List Nat)
    (hi : 0 < i) (ha : a+i <= r) (hs : ∀ d ∈ s, r <= d) :
    visible r (a::b::s) i = 1 + (if b+i <= r then 1 else 0) := by
  rw [visible_cons, visible_one r b i s hi hs]
  simp [ha]

theorem load_one (r a n : Nat) (s : List Nat) (hs : ∀ d ∈ s, r <= d) :
    load r (a::s) n = n + min n (r-a) := by
  induction n with
  | zero => simp [load]
  | succ n ih =>
    rw [load, ih, visible_one r a (n+1) s (by omega) hs]
    by_cases h : a+(n+1) <= r
    · have h1 : n <= r-a := by omega
      have h2 : n+1 <= r-a := by omega
      simp [h, Nat.min_eq_left h1, Nat.min_eq_left h2]
      omega
    · have h1 : r-a <= n := by omega
      have h2 : r-a <= n+1 := by omega
      simp [h, Nat.min_eq_right h1, Nat.min_eq_right h2]
      omega

theorem load_two (r a b n : Nat) (s : List Nat) (hn : a+n <= r)
    (hs : ∀ d ∈ s, r <= d) :
    load r (a::b::s) n = 2*(n + min n (r-b)) := by
  induction n with
  | zero => simp [load]
  | succ n ih =>
    rw [load, ih (by omega), visible_two r a b (n+1) s (by omega) (by omega) hs]
    by_cases h : b+(n+1) <= r
    · have h1 : n <= r-b := by omega
      have h2 : n+1 <= r-b := by omega
      simp [h, Nat.min_eq_left h1, Nat.min_eq_left h2]
      omega
    · have h1 : r-b <= n := by omega
      have h2 : r-b <= n+1 := by omega
      simp [h, Nat.min_eq_right h1, Nat.min_eq_right h2]
      omega

theorem budget_iff (P e n : Nat) :
    n + min n e < 2*P ↔ n < max P (2*P-e) := by
  by_cases hn : n <= e
  · rw [Nat.min_eq_left hn]
    by_cases he : e <= P
    · rw [Nat.max_eq_right (by omega)]
      omega
    · rw [Nat.max_eq_left (by omega)]
      omega
  · rw [Nat.min_eq_right (by omega)]
    by_cases he : e <= P
    · rw [Nat.max_eq_right (by omega)]
      omega
    · rw [Nat.max_eq_left (by omega)]
      omega

theorem load_mono (r : Nat) (s : List Nat) {a b : Nat} (hab : a <= b) :
    load r s a <= load r s b := by
  induction b with
  | zero =>
    have he : a = 0 := by omega
    subst a
    exact Nat.le_refl _
  | succ b ih =>
    by_cases he : a = b+1
    · subst a; exact Nat.le_refl _
    · have hb : a <= b := by omega
      have h := ih hb
      rw [load]
      exact Nat.le_trans h (Nat.le_add_right _ _)

theorem first_step (P k h : Nat) (hP : 0 < P) :
    greedy (2*P+k) (2*P) h [] (2*P) := by
  have he : ∀ n : Nat, load (2*P+k) [] n = n := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih => simp [load, ih, visible]
  constructor
  · unfold feasible
    simp [visible, he]
    omega
  · intro l hl
    exact hl.2.1

/-- Exact first phase: if the newest gap a >= P, all older distances
    are >= r, the next gap is max(P,a-k). -/
theorem arithmetic_step (P k h a : Nat) (s : List Nat)
    (hP : 0 < P) (hh : 1 <= h) (ha : a <= 2*P)
    (hs : ∀ d ∈ s, 2*P+k <= d) :
    greedy (2*P+k) (2*P) h (a::s) (max P (a-k)) := by
  let r := 2*P+k
  let L := max P (a-k)
  have hL1 : 1 <= L := by dsimp [L]; omega
  have hL2 : L <= 2*P := by dsimp [L]; omega
  have heq : max P (2*P-(r-a)) = L := by dsimp [r,L]; omega
  constructor
  · refine ⟨hL1,hL2,?_,?_⟩
    · rw [visible_one r a L s (by omega) hs]
      split <;> omega
    · rw [load_one r a (L-1) s hs, budget_iff, heq]
      omega
  · intro l hl
    have hb := hl.2.2.2
    rw [load_one r a (l-1) s hs, budget_iff, heq] at hb
    have hl1 := hl.1
    omega

/-- Exact second phase: first boundary visible throughout all offsets <=2Q,
    second boundary partially visible for e offsets, older ones inactive. -/
theorem fibonacci_step (Q k h a b : Nat) (s : List Nat)
    (hQ : 0 < Q) (hh : 2 <= h) (ha : a <= 2*Q)
    (hs : ∀ d ∈ s, 4*Q+k <= d) :
    greedy (4*Q+k) (4*Q) h (a::b::s) (max Q (2*Q-(4*Q+k-b))) := by
  let r := 4*Q+k
  let L := max Q (2*Q-(r-b))
  have hL1 : 1 <= L := by dsimp [L]; omega
  have hL2 : L <= 2*Q := by dsimp [L]; omega
  have hA : a+2*Q <= r := by dsimp [r]; omega
  constructor
  · refine ⟨hL1, by omega, ?_, ?_⟩
    · rw [visible_two r a b L s (by omega) (by omega) hs]
      split <;> omega
    · rw [load_two r a b (L-1) s (by omega) hs]
      have hb : L-1+min (L-1) (r-b) < 2*Q := (budget_iff Q (r-b) (L-1)).2 (by dsimp [L]; omega)
      omega
  · intro l hl
    have hb := hl.2.2.2
    have hbound : l <= 2*Q := by
      by_cases hn : l <= 2*Q
      · exact hn
      · exfalso
        have hm := load_mono r (a::b::s) (a := 2*Q) (b := l-1) (by omega)
        rw [load_two r a b (2*Q) s hA hs] at hm
        change load r (a::b::s) (l-1) < 4*Q at hb
        omega
    rw [load_two r a b (l-1) s (by omega) hs] at hb
    have hb' : l-1+min (l-1) (r-b) < 2*Q := by omega
    have hc := (budget_iff Q (r-b) (l-1)).1 hb'
    have hl1 := hl.1
    dsimp [L] at *
    omega

/-- Distances to all older boundaries remain inactive if the last two
    arithmetic-phase gaps differ by k and the newest is >= P. -/
theorem arithmetic_older_inactive (P k a b : Nat)
    (ha : P <= a) (hb : b = a+k) : 2*P+k <= a+b := by omega

/-- At the second phase use shifted deficits z=P+k-gap.  The exact local
    update is the Fibonacci sum, capped at Q+k, P=2Q. -/
theorem fibonacci_deficit (Q k a b z zprev : Nat)
    (ha : a+z = 2*Q+k) (hb : b+zprev = 2*Q+k)
    (hz : k <= z+zprev) :
    2*Q+k - max Q (2*Q-(4*Q+k-(a+b))) = min (Q+k) (z+zprev) := by omega

/-- Third and all older boundaries do not contribute before the half-scale
    crossing: z is the preceding Fibonacci sum. -/
theorem fibonacci_older_inactive (Q k a b c z zprev zprevprev : Nat)
    (ha : a+z = 2*Q+k) (hb : b+zprev = 2*Q+k)
    (hc : c+zprevprev = 2*Q+k)
    (hz : z = zprev+zprevprev) (hcap : z <= Q+k) :
    4*Q+k <= a+b+c := by omega

/-- Initialization: the prior two arithmetic gaps are P+delta and
    P+delta+k; the first gap of the second phase is P. -/
theorem fibonacci_initialization (Q k delta : Nat) (hdelta : 0 < delta) (hd : delta <= k) :
    4*Q+k <= 2*Q+(2*Q+delta)+(2*Q+delta+k) ∧
    4*Q+k-(2*Q+(2*Q+delta)) = k-delta := by omega

/-- Positive offsets that see a fixed number of earlier boundaries have
    at least the corresponding power-of-two load. -/
theorem load_bound (r : Nat) (s : List Nat) (n k : Nat)
    (hv : ∀ i, 1 <= i → i <= n → k <= visible r s i) :
    n * 2^k <= load r s n := by
  induction n with
  | zero => simp [load]
  | succ n ih =>
    have ha := ih (fun i hi hj => hv i hi (by omega))
    have hb := Nat.pow_le_pow_right (by decide : 0 < 2) (hv (n+1) (by omega) (by omega))
    rw [load, Nat.succ_mul]
    omega

/-- If the entire candidate interior has >= j+1 earlier boundaries in
    range, then its length cannot exceed the next dyadic scale. -/
theorem tail_scale (r h j L : Nat) (s : List Nat)
    (hL : 1 <= L) (hj : j+1 <= h)
    (hload : load r s (L-1) < 2^h)
    (hv : ∀ i, 1 <= i → i <= L-1 → j+1 <= visible r s i) :
    L <= 2^(h-(j+1)) := by
  have hb := load_bound r s (L-1) (j+1) hv
  have he : h = (h-(j+1))+(j+1) := by omega
  have hp : 2^h = 2^(h-(j+1))*2^(j+1) := by
    conv => lhs; rw [he, Nat.pow_add]
    -- rw [he] also rewrites h on the right of the equality? conv lhs only.
  have hmul : (L-1)*2^(j+1) < 2^(h-(j+1))*2^(j+1) := by omega
  have hpos : 0 < 2^(j+1) := Nat.pow_pos (by decide)
  have hc : L-1 < 2^(h-(j+1)) := (Nat.mul_lt_mul_right hpos).mp hmul
  omega

/-- The arithmetic inequality underlying the short dyadic-band tail:
    for j>=2, (j+2)*2^(h-j) <= 2^h. -/
theorem band_radius (h j : Nat) (hj : 2 <= j) (hh : j <= h) :
    (j+2)*2^(h-j) <= 2^h := by
  have aux : ∀ j : Nat, 2 <= j → j+2 <= 2^j := by
    intro j h
    induction j with
    | zero => omega
    | succ j ih =>
      by_cases he : j=1
      · subst j; decide
      · have hj : 2 <= j := by omega
        have ha := ih hj
        rw [Nat.pow_succ]
        omega
  have ha := Nat.mul_le_mul_right (2^(h-j)) (aux j hj)
  have he : h = j+(h-j) := by omega
  have hp : 2^h = 2^j*2^(h-j) := by
    conv => lhs; rw [he, Nat.pow_add]
  omega

#print axioms arithmetic_step
#print axioms fibonacci_step
#print axioms fibonacci_deficit
#print axioms fibonacci_older_inactive
#print axioms tail_scale
#print axioms band_radius

end PathThreshold150
