import Std

/-! Supporting kernel lemmas and exact arithmetic for A99's Kim-Park proof.
    No claim that this is a formalization of the full combinatorial or analytic theorem. -/
namespace KimPark99

-- Algebra behind the log-concavity induction for the Stirling recurrence.
theorem stirlingStep (j am2 am1 a ap1 : Int)
    (hj : 1 ≤ j) (hm2 : 0 ≤ am2) (hm1 : 0 ≤ am1) (ha : 0 ≤ a) (hp1 : 0 ≤ ap1)
    (hleft : am2 * a ≤ am1 * am1)
    (hright : am1 * ap1 ≤ a * a)
    (hwide : am2 * ap1 ≤ a * am1) :
    ((j-1)*am1+am2)*((j+1)*ap1+a) ≤ (j*a+am1)*(j*a+am1) := by
  have t1 : 0 ≤ j*j*(a*a-am1*ap1) :=
    Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  have t2 : 0 ≤ am1*ap1 := Int.mul_nonneg hm1 hp1
  have t3 : 0 ≤ (j+1)*(a*am1-am2*ap1) :=
    Int.mul_nonneg (by omega) (by omega)
  have t4 : 0 ≤ am1*am1-am2*a := by omega
  have id : (j*a+am1)*(j*a+am1) - ((j-1)*am1+am2)*((j+1)*ap1+a)
      = j*j*(a*a-am1*ap1) + am1*ap1 + (j+1)*(a*am1-am2*ap1) + (am1*am1-am2*a) := by grind
  omega

-- Adjacent minor for S(i+1,b+1)S(i,b)-S(i,b+1)S(i+1,b).
theorem stirlingMinor (b aPrev a aNext : Int)
    (ha : 0 ≤ a) (hn : 0 ≤ aNext) (hlc : aPrev*aNext ≤ a*a) :
    aNext*(b*a+aPrev) ≤ ((b+1)*aNext+a)*a := by
  have h : 0 ≤ aNext*a := Int.mul_nonneg hn ha
  have id : ((b+1)*aNext+a)*a-aNext*(b*a+aPrev) = aNext*a + (a*a-aPrev*aNext) := by grind
  omega

-- Log-concavity gives the wide product inequality when the two middle entries are positive.
theorem wideProduct (p q r s : Int) (hp : 0 ≤ p) (hq : 0 < q) (hr : 0 < r) (hs : 0 ≤ s)
    (h1 : p*r ≤ q*q) (h2 : q*s ≤ r*r) : p*s ≤ q*r := by
  have hpr : 0 ≤ p*r := Int.mul_nonneg hp (by omega)
  have hqs : 0 ≤ q*s := Int.mul_nonneg (by omega) hs
  have hrr : 0 ≤ r*r := Int.mul_nonneg (by omega) (by omega)
  have hmul1 := Int.mul_le_mul_of_nonneg_right h1 hqs
  have hmul2 := Int.mul_le_mul_of_nonneg_left h2 (Int.mul_nonneg (by omega : 0 ≤ q) (by omega : 0 ≤ q))
  have hprod : (q*r)*(p*s) ≤ (q*r)*(q*r) := by grind
  by_cases hn : p*s ≤ q*r
  · exact hn
  · have hqr : 0 < q*r := Int.mul_pos hq hr
    have hpos : 0 < (q*r)*(p*s-q*r) := Int.mul_pos hqr (by omega)
    have id : (q*r)*(p*s-q*r) = (q*r)*(p*s)-(q*r)*(q*r) := by grind
    omega

-- The literal integer Stirling recurrence and its support/log-concavity.
def S : Nat → Nat → Int
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 0
  | n+1, k+1 => ((↑(k+1) : Int))*S n (k+1)+S n k

theorem S_nonneg (n k : Nat) : 0 ≤ S n k := by
  induction n generalizing k with
  | zero => cases k <;> simp [S]
  | succ n ih =>
    cases k with
    | zero => simp [S]
    | succ k =>
      simp only [S]
      have h := Int.mul_nonneg (by omega : 0 ≤ (↑(k+1) : Int)) (ih (k+1))
      exact Int.add_nonneg h (ih k)

theorem S_above (n k : Nat) (h : n < k) : S n k = 0 := by
  induction n generalizing k with
  | zero => cases k <;> simp_all [S]
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k => simp [S, ih (k+1) (by omega), ih k (by omega)]

theorem S_diag (n : Nat) : S n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [S, S_above n (n+1) (by omega), ih]

theorem S_pos (n k : Nat) (hk : 0 < k) (hle : k ≤ n) : 0 < S n k := by
  induction n generalizing k with
  | zero => omega
  | succ n ih =>
    by_cases h : k = n+1
    · rw [h, S_diag]; omega
    · have hkn : k ≤ n := by omega
      cases k with
      | zero => omega
      | succ k =>
        simp only [S]
        have hprod := Int.mul_pos (by omega : 0 < (↑(k+1) : Int)) (ih (k+1) (by omega) hkn)
        have hsum := S_nonneg n k
        omega

theorem S_zero_column (n : Nat) : S (n+1) 0 = 0 := rfl

theorem S_wide (n k : Nat) (hl : S n k * S n (k+2) ≤ S n (k+1)*S n (k+1))
    (hr : S n (k+1)*S n (k+3) ≤ S n (k+2)*S n (k+2)) :
    S n k*S n (k+3) ≤ S n (k+1)*S n (k+2) := by
  by_cases hn : k+3 ≤ n
  · exact wideProduct _ _ _ _ (S_nonneg _ _) (S_pos n (k+1) (by omega) (by omega))
      (S_pos n (k+2) (by omega) (by omega)) (S_nonneg _ _) hl hr
  · rw [S_above n (k+3) (by omega), Int.mul_zero]
    exact Int.mul_nonneg (S_nonneg _ _) (S_nonneg _ _)

theorem S_logconcave (n k : Nat) : S n k*S n (k+2) ≤ S n (k+1)*S n (k+1) := by
  induction n generalizing k with
  | zero =>
    cases k with
    | zero => simp [S]
    | succ k => simp [S]
  | succ n ih =>
    cases k with
    | zero =>
      rw [S_zero_column, Int.zero_mul]
      exact Int.mul_nonneg (S_nonneg _ _) (S_nonneg _ _)
    | succ k =>
      have hw := S_wide n k (ih k) (ih (k+1))
      have h := stirlingStep ((↑(k+2) : Int)) (S n k) (S n (k+1)) (S n (k+2)) (S n (k+3))
        (by omega) (S_nonneg _ _) (S_nonneg _ _) (S_nonneg _ _) (S_nonneg _ _) (ih k) (ih (k+1)) (by simpa [Int.mul_comm] using hw)
      simp only [S] at ⊢
      have hcast1 : (↑(k+2) : Int)-1 = ↑(k+1) := by omega
      have hcast2 : (↑(k+2) : Int)+1 = ↑(k+3) := by omega
      rw [hcast1, hcast2] at h
      exact h

theorem S_adjacentMinor (i b : Nat) : S i (b+1)*S (i+1) b ≤ S (i+1) (b+1)*S i b := by
  cases b with
  | zero =>
    rw [S_zero_column, Int.mul_zero]
    exact Int.mul_nonneg (S_nonneg _ _) (S_nonneg _ _)
  | succ b =>
    have h := stirlingMinor ((↑(b+1) : Int)) (S i b) (S i (b+1)) (S i (b+2))
      (S_nonneg _ _) (S_nonneg _ _) (S_logconcave i b)
    simp only [S] at ⊢
    simpa [Int.natCast_add] using h

-- All-row adjacent-column minor, including the zero-support boundaries.
theorem S_minor (i j b : Nat) (hij : i ≤ j) : S i (b+1)*S j b ≤ S j (b+1)*S i b := by
  by_cases hb : b = 0
  · subst b
    by_cases hi : i = 0
    · subst i; simp only [S, Int.zero_mul, Int.mul_one]; exact S_nonneg _ _
    · cases i with
      | zero => contradiction
      | succ i =>
        cases j with
        | zero => omega
        | succ j => simp [S]
  · by_cases hi : i < b
    · rw [S_above i (b+1) (by omega), Int.zero_mul]
      exact Int.mul_nonneg (S_nonneg _ _) (S_nonneg _ _)
    · have hib : b ≤ i := by omega
      obtain ⟨d, hd⟩ := Nat.le.dest hij
      subst j
      clear hij
      induction d with
      | zero => simp
      | succ d ih =>
        let j := i+d
        have hjb : b ≤ j := by dsimp [j]; omega
        have hjpos := S_pos j b (by omega) hjb
        have ha := S_adjacentMinor j b
        have h1 := Int.mul_le_mul_of_nonneg_right ih (S_nonneg (j+1) b)
        have h2 := Int.mul_le_mul_of_nonneg_right ha (S_nonneg i b)
        have hprod : S j b*(S i (b+1)*S (j+1) b) ≤ S j b*(S (j+1) (b+1)*S i b) := by dsimp [j] at *; grind
        change S i (b+1)*S (j+1) b ≤ S (j+1) (b+1)*S i b
        by_cases h : S i (b+1)*S (j+1) b ≤ S (j+1) (b+1)*S i b
        · exact h
        · have hp : 0 < S j b*(S i (b+1)*S (j+1) b-S (j+1) (b+1)*S i b) := Int.mul_pos hjpos (by omega)
          have he : S j b*(S i (b+1)*S (j+1) b-S (j+1) (b+1)*S i b)
              = S j b*(S i (b+1)*S (j+1) b)-S j b*(S (j+1) (b+1)*S i b) := by grind
          omega

#print axioms S_nonneg
#print axioms S_above
#print axioms S_diag
#print axioms S_pos
#print axioms S_logconcave
#print axioms S_adjacentMinor
#print axioms S_minor

structure Term where
  w : Int
  p : Int
  r : Int

def W : List Term → Int
  | [] => 0
  | a::l => a.w + W l

def WP : List Term → Int
  | [] => 0
  | a::l => a.w*a.p + WP l

def WR : List Term → Int
  | [] => 0
  | a::l => a.w*a.r + WR l

def WPR : List Term → Int
  | [] => 0
  | a::l => a.w*a.p*a.r + WPR l

def cross (a : Term) : List Term → Int
  | [] => 0
  | b::l => a.w*b.w*(a.p-b.p)*(a.r-b.r) + cross a l

theorem crossIdentity (a : Term) (l : List Term) :
    cross a l = a.w*(a.p*a.r*W l - a.p*WR l - a.r*WP l + WPR l) := by
  induction l with
  | nil => simp [cross, W, WP, WR, WPR]
  | cons b l ih => simp only [cross, W, WP, WR, WPR, ih]; grind

theorem crossNonneg (a : Term) (l : List Term) (ha : 0 ≤ a.w)
    (hw : ∀ b ∈ l, 0 ≤ b.w)
    (horder : ∀ b ∈ l, 0 ≤ (a.p-b.p)*(a.r-b.r)) : 0 ≤ cross a l := by
  induction l with
  | nil => simp [cross]
  | cons b l ih =>
    have hb := hw b (by simp)
    have ho := horder b (by simp)
    have hh := ih (fun c hc => hw c (by simp [hc])) (fun c hc => horder c (by simp [hc]))
    have hmul := Int.mul_nonneg (Int.mul_nonneg ha hb) ho
    have id : a.w*b.w*(a.p-b.p)*(a.r-b.r)=a.w*b.w*((a.p-b.p)*(a.r-b.r)) := by grind
    simp only [cross]
    omega

-- Cross-multiplied weighted covariance. Rational finite weights can be cleared to integers.
theorem cappedComparison (l : List Term)
    (hw : ∀ a ∈ l, 0 ≤ a.w)
    (horder : ∀ a ∈ l, ∀ b ∈ l, 0 ≤ (a.p-b.p)*(a.r-b.r)) :
    WP l * WR l ≤ WPR l * W l := by
  induction l with
  | nil => simp [W,WP,WR,WPR]
  | cons a l ih =>
    have hh := ih (fun b hb => hw b (by simp [hb])) (fun b hb c hc => horder b (by simp [hb]) c (by simp [hc]))
    have hc := crossNonneg a l (hw a (by simp)) (fun b hb => hw b (by simp [hb])) (fun b hb => horder a (by simp) b (by simp [hb]))
    have hid := crossIdentity a l
    have id : WPR (a::l)*W (a::l) - WP (a::l)*WR (a::l)
        = WPR l*W l-WP l*WR l + cross a l := by
      simp only [W,WP,WR,WPR]
      rw [hid]
      grind
    omega

-- Finite Poisson moment certificates (exact natural-number computations).
def choose (n k : Nat) : Nat :=
  if k > n then 0 else (List.range k).foldl (fun c i => c*(n-i)/(i+1)) 1

def moments (k N : Nat) : Array Nat := Id.run do
  let mut a : Array Nat := #[1]
  for n in [:N] do
    let mut v := 0
    for j in [:n+1] do
      v := v + choose n j * a[j]!
    a := a.push (k*v)
  return a

def shiftMoment (a : Array Nat) (N s : Nat) : Nat :=
  (List.range (N+1)).foldl (fun v j => v + choose N j * s^(N-j) * a[j]!) 0

def poissonCheck (k : Nat) : Bool :=
  let a := moments k (k-1)
  decide (601 * shiftMoment a (k-1) 1 ≤ 200 * shiftMoment a (k-1) 3)

#eval (List.range 24).all (fun k => poissonCheck (k+36))

-- Exact rational comparisons for the large-k Jensen bound and the low-degree tail.
theorem poissonJensenSeed : (1743 * 5279^59 : Nat) < 1000 * 5329^59 := by decide +kernel

theorem poissonJensenMargin : (601*60*10^6+1743*1000*200 : Nat) < 1743^2*60*200 := by decide +kernel

theorem exceptionalTailCutoff : (801*100*10^13*25^100 : Nat) < 39^100 := by decide +kernel

#print axioms stirlingStep
#print axioms stirlingMinor
#print axioms wideProduct
#print axioms crossIdentity
#print axioms crossNonneg
#print axioms cappedComparison
#print axioms poissonJensenSeed
#print axioms poissonJensenMargin
#print axioms exceptionalTailCutoff
end KimPark99
