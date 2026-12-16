import Std

/-! Agent 41: an obstruction to inferring double log-convexity from
single preservation in both orientations. Core certificate is generic over
linearly ordered commutative rings, not just finite numerical tests. -/
namespace DoubleLCObstruction41
open Lean.Grind

section Ordered
variable {R : Type} [CommRing R] [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

private theorem sq_nonneg (x : R) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact OrderedRing.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have hs := OrderedRing.mul_nonneg hn hn
    grind

private theorem quad1 (t b : R) : 0 ≤ 153*t*t - 387*t*b + 314*b*b := by
  have h1 := sq_nonneg (306*t-387*b)
  have h2 := sq_nonneg b
  have hid : (612:R)*(153*t*t-387*t*b+314*b*b) =
      (306*t-387*b)*(306*t-387*b) + 42399*(b*b) := by grind
  grind

private theorem quad2 (t b : R) : 0 ≤ 1000*t*t + 441*t*b + 107*b*b := by
  have h1 := sq_nonneg (2000*t+441*b)
  have h2 := sq_nonneg b
  have hid : (4000:R)*(1000*t*t+441*t*b+107*b*b) =
      (2000*t+441*b)*(2000*t+441*b) + 233519*(b*b) := by grind
  grind

private theorem quad3 (p b : R) (hp : 0 ≤ p) (hb : 0 ≤ b) :
    0 ≤ 34*p*p-111*p*b+737*b*b := by
  have h1 := sq_nonneg (p-2*b)
  have h2 := sq_nonneg b
  have h3 := OrderedRing.mul_nonneg hp hb
  have hid : 34*p*p-111*p*b+737*b*b =
    34*((p-2*b)*(p-2*b)) + 25*(p*b) + 601*(b*b) := by grind
  grind

private theorem quartic (p b : R) :
    0 ≤ 153*p^4-999*p^3*b+3393*p^2*b^2-3960*p*b^3+1520*b^4 := by
  let t := p-b
  have h1 := OrderedRing.mul_nonneg (sq_nonneg t) (quad1 t b)
  have h2 := OrderedRing.mul_nonneg (sq_nonneg b) (quad2 t b)
  have hid : 153*p^4-999*p^3*b+3393*p^2*b^2-3960*p*b^3+1520*b^4 =
    (t*t)*(153*t*t-387*t*b+314*b*b) + (b*b)*(1000*t*t+441*t*b+107*b*b) := by
    dsimp [t]; grind
  grind

private theorem D_nonneg (a p b : R) (_ha : 0 ≤ a) (hp : 0 ≤ p) (hb : 0 < b)
    (hLC : p*p ≤ a*b) :
    0 ≤ (9*(3*(a+b)+p)-10*b)*(9*a+280*b)-90*(a+6*p+6*b)^2 := by
  let d := a*b-p*p
  have hd : 0 ≤ d := by grind
  have hs := sq_nonneg d
  have h1 := OrderedRing.mul_nonneg (quad3 p b hp (by grind)) hd
  have h2 := quartic p b
  have hid : (b*b)*((9*(3*(a+b)+p)-10*b)*(9*a+280*b)-90*(a+6*p+6*b)^2) =
      153*(d*d)+9*((34*p*p-111*p*b+737*b*b)*d)+
      (153*p^4-999*p^3*b+3393*p^2*b^2-3960*p*b^3+1520*b^4) := by
    dsimp [d]; grind
  have hpos := OrderedRing.mul_pos hb hb
  have hprod : 0 ≤ (b*b)*((9*(3*(a+b)+p)-10*b)*(9*a+280*b)-90*(a+6*p+6*b)^2) := by grind
  apply Classical.byContradiction
  intro hn
  have hneg : (9*(3*(a+b)+p)-10*b)*(9*a+280*b)-90*(a+6*p+6*b)^2 < 0 := by grind
  have hm := OrderedRing.mul_lt_mul_of_pos_left hneg hpos
  grind

/-- The nontrivial local PLCX inequality. The adjacent constraints at
indices 1 and 3 suffice; the middle constraint is not needed. It is scaled
by 40 to use integer coefficients. -/
theorem row3_single (a p b q r : R) (ha : 0 ≤ a) (hp : 0 ≤ p) (hb : 0 ≤ b)
    (hq : 0 ≤ q) (hr : 0 ≤ r) (h1 : p*p ≤ a*b) (h3 : q*q ≤ b*r) :
    10*(a+6*p+6*b+q)^2 ≤ (3*(a+b)+p)*(9*a+280*b+9*r) := by
  by_cases hz : b=0
  · have hps := sq_nonneg p
    have hqs := sq_nonneg q
    have hpz : p=0 := by
      apply Classical.byContradiction
      intro hn
      have hp' : 0 < p := by grind
      have hm := OrderedRing.mul_pos hp' hp'
      grind
    have hqz : q=0 := by
      apply Classical.byContradiction
      intro hn
      have hq' : 0 < q := by grind
      have hm := OrderedRing.mul_pos hq' hq'
      grind
    have har := OrderedRing.mul_nonneg ha hr
    have haa := sq_nonneg a
    grind
  · have hb' : 0 < b := by grind
    let L := 3*(a+b)+p
    let H := a+6*p+6*b
    let C := 9*L-10*b
    let D := C*(9*a+280*b)-90*H^2
    let F := L*(9*a+280*b+9*r)-10*(H+q)^2
    have hL : 0 ≤ L := by dsimp [L]; grind
    have hC : 0 < C := by dsimp [C,L]; grind
    have hD : 0 ≤ D := by
      dsimp [D,C,L,H]
      exact D_nonneg a p b ha hp hb' h1
    have hBL := OrderedRing.mul_nonneg hb hL
    have hBLD := OrderedRing.mul_nonneg hBL hD
    have hL9 : 0 ≤ 9*L := by grind
    have hgap : 0 ≤ b*r-q*q := by grind
    have hg := OrderedRing.mul_nonneg hL9 hgap
    have hg2 := OrderedRing.mul_nonneg (show 0 ≤ C by grind) hg
    have hsq := sq_nonneg (C*q-10*b*H)
    have hid : (C*b)*F = (C*q-10*b*H)*(C*q-10*b*H) + (b*L)*D + C*(9*L*(b*r-q*q)) := by
      dsimp [F,D,C,H,L]; grind
    have hprod : 0 ≤ (C*b)*F := by grind
    have hpos := OrderedRing.mul_pos hC hb'
    have hf : 0 ≤ F := by
      apply Classical.byContradiction
      intro hn
      have hn' : F < 0 := by grind
      have hm := OrderedRing.mul_lt_mul_of_pos_left hn' hpos
      grind
    dsimp [F,L,H] at hf
    grind

/-- First local inequality for rows 0,1,2. -/
theorem row1_single (a p b : R) (ha : 0 ≤ a) (hp : 0 ≤ p) (_hb : 0 ≤ b)
    (h : p*p ≤ a*b) :
    (18*(a+p))^2 ≤ 216*a*(3*a+p+3*b) := by
  have hs := sq_nonneg (a-p)
  have hap := OrderedRing.mul_nonneg ha hp
  grind

/-- Second local inequality for rows 1,2,3 (twice the rational coefficients
of row 3, with the corresponding factor 9 instead of 18). -/
theorem row2_single (a p b q : R) (ha : 0 ≤ a) (hp : 0 ≤ p) (hb : 0 ≤ b)
    (hq : 0 ≤ q) (h : b*b ≤ p*q) :
    (3*a+p+3*b)^2 ≤ 9*(a+p)*(a+6*p+6*b+q) := by
  have hs := sq_nonneg (p+3*b-3*a)
  have h1 := OrderedRing.mul_nonneg ha hp
  have h2 := OrderedRing.mul_nonneg ha hb
  have h3 := OrderedRing.mul_nonneg ha hq
  have h4 := OrderedRing.mul_nonneg hp hb
  have h5 := OrderedRing.mul_nonneg hp hq
  have h6 := sq_nonneg p
  grind

end Ordered

/-- Integer-scaled rows. After row 4, every row is constant, with the
constant growing rapidly enough to preserve single log-convexity. -/
def bound : Nat → Nat
  | 0 => 7000
  | n+1 => 2 * bound n * bound n

def A (n k : Nat) : Nat :=
  if k > n then 0 else
  match n with
  | 0 => 216000
  | 1 => 18000
  | 2 => if k=1 then 1000 else 3000
  | 3 => if k=0 ∨ k=3 then 500 else 3000
  | 4 => if k=0 ∨ k=4 then 225 else if k=2 then 7000 else 1
  | n+5 => bound (n+1)

theorem bound_pos (n : Nat) : 0 < bound n := by
  induction n with
  | zero => decide
  | succ n ih => simp only [bound]; exact Nat.mul_pos (Nat.mul_pos (by decide) ih) ih

theorem A_pos (n k : Nat) (hk : k≤n) : 0 < A n k := by
  match n with
  | 0 => simp [A, Nat.not_lt_of_ge hk]
  | 1 => simp [A, Nat.not_lt_of_ge hk]
  | 2 => simp only [A,Nat.not_lt_of_ge hk,ite_false]; split <;> decide
  | 3 => simp only [A,Nat.not_lt_of_ge hk,ite_false]; split <;> decide
  | 4 => simp only [A,Nat.not_lt_of_ge hk,ite_false]; split <;> (try split) <;> decide
  | n+5 => simpa [A, Nat.not_lt_of_ge hk] using bound_pos (n+1)

theorem A_symmetric (n k : Nat) (hk : k≤n) : A n k=A n (n-k) := by
  match n with
  | 0 =>
    have h : k=0 := by omega
    subst k
    rfl
  | 1 =>
    have h : k=0 ∨ k=1 := by omega
    rcases h with h|h <;> subst k <;> rfl
  | 2 =>
    have h : k=0 ∨ k=1 ∨ k=2 := by omega
    rcases h with h|h|h <;> subst k <;> rfl
  | 3 =>
    have h : k=0 ∨ k=1 ∨ k=2 ∨ k=3 := by omega
    rcases h with h|h|h|h <;> subst k <;> rfl
  | 4 =>
    have h : k=0 ∨ k=1 ∨ k=2 ∨ k=3 ∨ k=4 := by omega
    rcases h with h|h|h|h|h <;> subst k <;> rfl
  | n+5 => simp [A,Nat.not_lt_of_ge hk, Nat.not_lt_of_ge (Nat.sub_le (n+5) k)]

theorem A_upper (n k : Nat) (hn : 4≤n) (hk : k≤n) : A n k ≤ bound (n-4) := by
  match n with
  | 0 | 1 | 2 | 3 => omega
  | 4 =>
    have h : k=0 ∨ k=1 ∨ k=2 ∨ k=3 ∨ k=4 := by omega
    rcases h with h|h|h|h|h <;> subst k <;> decide
  | n+5 =>
    have he : n+5-4=n+1 := by omega
    simp [A,Nat.not_lt_of_ge hk,he]

theorem A_next (n k : Nat) (hn : 4≤n) (hk : k≤n+1) :
    A (n+1) k = 2 * bound (n-4) * bound (n-4) := by
  have he : n+1 = (n-4)+5 := by omega
  rw [he]
  simp [A, Nat.not_lt_of_ge (show k≤n-4+5 by omega),bound]

section AllInputs
variable {R : Type} [CommRing R] [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]
local instance : NatCast R := Semiring.natCast

/-- First m terms, indexed from zero. -/
def sumTo (f : Nat → R) : Nat → R
  | 0 => 0
  | m+1 => sumTo f m + f m

def LogConvex (x : Nat → R) : Prop :=
  (∀ n, 0≤x n) ∧ (∀ n, x (n+1)*x (n+1) ≤ x n*x (n+2))

def single (x : Nat → R) (n : Nat) : R :=
  sumTo (fun k => (↑(A n k) : R)*x k) (n+1)

def double (x y : Nat → R) (n : Nat) : R :=
  sumTo (fun k => (↑(A n k) : R)*x k*y (n-k)) (n+1)

def PreservesSingle : Prop := ∀ x : Nat→R, LogConvex x → LogConvex (single x)
def PreservesDouble : Prop := ∀ x y : Nat→R, LogConvex x → LogConvex y → LogConvex (double x y)

private theorem cast_le {m n : Nat} (h : m≤n) : (↑(m):R)≤(↑(n):R) := by
  have he : n=m+(n-m) := by omega
  calc
    (↑(m):R) ≤ (↑(m):R)+(↑(n-m):R) := by
      have hn : (0:R)≤(↑(n-m):R) := OrderedRing.natCast_nonneg
      grind
    _ = (↑(n):R) := by rw [← Semiring.natCast_add, ← he]

private theorem cast_pos {m : Nat} (h : 0<m) : (0:R)<(↑(m):R) := by
  have h1 : (1:R)≤(↑(m):R) := by simpa only [← Semiring.ofNat_eq_natCast] using (cast_le (R:=R) (show 1≤m by omega))
  have h2 : (0:R)<1 := OrderedRing.zero_lt_one
  grind

private theorem sum_nonneg (f : Nat→R) (m : Nat) (h : ∀ k<m, 0≤f k) : 0≤sumTo f m := by
  induction m with
  | zero => simp [sumTo] <;> grind
  | succ m ih =>
    have h1 := ih (fun k hk => h k (by omega))
    have h2 := h m (by omega)
    simp only [sumTo]
    grind

private theorem sum_le (f g : Nat→R) (m : Nat) (h : ∀ k<m, f k≤g k) :
    sumTo f m ≤ sumTo g m := by
  induction m with
  | zero => simp [sumTo] <;> grind
  | succ m ih =>
    have h1 := ih (fun k hk => h k (by omega))
    have h2 := h m (by omega)
    simp only [sumTo]
    grind

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
private theorem sum_scale (f : Nat→R) (c : R) (m : Nat) :
    sumTo (fun k => c*f k) m = c*sumTo f m := by
  induction m with
  | zero => simp [sumTo] <;> grind
  | succ m ih => simp only [sumTo,ih]; grind

private theorem single_nonneg (x : Nat→R) (h : ∀ n,0≤x n) (n : Nat) : 0≤single x n := by
  apply sum_nonneg
  intro k hk
  exact OrderedRing.mul_nonneg OrderedRing.natCast_nonneg (h k)

/-- A uniform upper bound for the unweighted partial sums, using only the
last adjacent log-convexity inequality. -/
private theorem sum_square_bound (x : Nat→R) (hx : LogConvex x) (m : Nat) :
    (sumTo x (m+2))^2 ≤ 2*sumTo x (m+1)*sumTo x (m+3) := by
  have h0 := sum_nonneg x m (fun k _ => hx.1 k)
  have h1 := sum_nonneg x (m+1) (fun k _ => hx.1 k)
  have h2 := hx.1 (m+1)
  have h3 := hx.1 (m+2)
  have h4 := hx.2 m
  have hxlast : x m ≤ sumTo x (m+1) := by simp only [sumTo]; grind
  have hp := OrderedRing.mul_le_mul_of_nonneg_right hxlast h3
  have h5 := OrderedRing.mul_nonneg h1 h3
  have h6 := sq_nonneg (sumTo x (m+1))
  simp only [show m+2=(m+1)+1 by omega, sumTo] at ⊢ h1 hp h5 h6
  grind

private theorem extend_single (x : Nat→R) (hx : LogConvex x) (m : Nat) (hm : 3≤m) :
    (single x (m+1))^2 ≤ single x m * single x (m+2) := by
  let B : R := ↑(bound (m+1-4))
  have hB : 0≤B := OrderedRing.natCast_nonneg
  have hB2 := sq_nonneg B
  have hSm := sum_nonneg x (m+1) (fun k _ => hx.1 k)
  have hSn := sum_nonneg x (m+2) (fun k _ => hx.1 k)
  have hSp := sum_nonneg x (m+3) (fun k _ => hx.1 k)
  have hlow : sumTo x (m+1) ≤ single x m := by
    apply sum_le
    intro k hk
    have h1 : (1:R)≤(↑(A m k):R) := by simpa only [← Semiring.ofNat_eq_natCast] using (cast_le (R:=R) (show 1≤A m k from A_pos m k (by omega)))
    have h2 := OrderedRing.mul_le_mul_of_nonneg_right h1 (hx.1 k)
    grind
  have hupp : single x (m+1) ≤ B*sumTo x (m+2) := by
    rw [← sum_scale]
    apply sum_le
    intro k hk
    have ha : (↑(A (m+1) k):R)≤B := cast_le (A_upper (m+1) k (by omega) (by omega))
    exact OrderedRing.mul_le_mul_of_nonneg_right ha (hx.1 k)
  have heq : single x (m+2) = 2*B*B*sumTo x (m+3) := by
    rw [← sum_scale]
    unfold single
    apply Std.IsPartialOrder.le_antisymm
    · apply sum_le
      intro k hk
      have ha := A_next (m+1) k (by omega) (by omega)
      rw [ha]
      simp only [Semiring.natCast_mul]
      dsimp [B]
      grind
    · apply sum_le
      intro k hk
      have ha := A_next (m+1) k (by omega) (by omega)
      rw [ha]
      simp only [Semiring.natCast_mul]
      dsimp [B]
      grind
  have hz := single_nonneg x hx.1 (m+1)
  have hBS := OrderedRing.mul_nonneg hB hSn
  have hmul1 := OrderedRing.mul_le_mul_of_nonneg_right hupp hz
  have hmul2 := OrderedRing.mul_le_mul_of_nonneg_left hupp hBS
  have hsq := sum_square_bound x hx m
  have hmul3 := OrderedRing.mul_le_mul_of_nonneg_left hsq hB2
  have hcoeff : 0≤2*B*B*sumTo x (m+3) := by
    have h := OrderedRing.mul_nonneg hB2 hSp
    grind
  have hmul4 := OrderedRing.mul_le_mul_of_nonneg_right hlow hcoeff
  rw [heq]
  grind

/-- The positive symmetric infinite triangle preserves log-convexity. -/
theorem single_preserves : PreservesSingle (R:=R) := by
  intro x hx
  constructor
  · exact single_nonneg x hx.1
  · intro m
    match m with
    | 0 =>
      have h := row1_single (x 0) (x 1) (x 2) (hx.1 0) (hx.1 1) (hx.1 2) (hx.2 0)
      simp [single,sumTo,A,← Semiring.ofNat_eq_natCast]
      grind
    | 1 =>
      have h := row2_single (x 0) (x 1) (x 2) (x 3) (hx.1 0) (hx.1 1) (hx.1 2) (hx.1 3) (hx.2 1)
      simp [single,sumTo,A,← Semiring.ofNat_eq_natCast]
      grind
    | 2 =>
      have h := row3_single (x 0) (x 1) (x 2) (x 3) (x 4) (hx.1 0) (hx.1 1) (hx.1 2) (hx.1 3) (hx.1 4) (hx.2 0) (hx.2 2)
      have hL : 0 ≤ 3*(x 0+x 2)+x 1 := by
        have ha := hx.1 0
        have hb := hx.1 1
        have hc := hx.1 2
        grind
      have hpq : 0 ≤ x 1+x 3 := by
        have hp := hx.1 1
        have hq := hx.1 3
        grind
      have hgap := OrderedRing.mul_nonneg hL hpq
      simp [single,sumTo,A,← Semiring.ofNat_eq_natCast]
      grind
    | m+3 =>
      have h := extend_single x hx (m+3) (by omega)
      grind

/-- Geometric ratios p,p,q,q,... . -/
def ratio (p q : R) (n : Nat) : R := if n<2 then p else q

def seq (p q : R) : Nat → R
  | 0 => 1
  | n+1 => seq p q n * ratio p q n

theorem seq_lc (p q : R) (hp : 0≤p) (hpq : p≤q) : LogConvex (seq p q) := by
  have hq : 0≤q := by grind
  have hratio (n : Nat) : 0≤ratio p q n := by
    unfold ratio
    split <;> assumption
  have hseq (n : Nat) : 0≤seq p q n := by
    induction n with
    | zero => simp [seq]; exact OrderedRing.zero_le_one
    | succ n ih => exact OrderedRing.mul_nonneg ih (hratio n)
  refine ⟨hseq,?_⟩
  intro n
  have hm : ratio p q n ≤ ratio p q (n+1) := by
    unfold ratio
    split <;> split <;> try grind <;> omega
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hm (hratio n)
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left h1 (sq_nonneg (seq p q n))
  simp only [seq]
  grind

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem double2 : double (seq (3:R) 6) (seq 4 12) 2 = 87000 := by
  simp [double,sumTo,A,seq,ratio,← Semiring.ofNat_eq_natCast]
  grind

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem double3 : double (seq (3:R) 6) (seq 4 12) 3 = 375000 := by
  simp [double,sumTo,A,seq,ratio,← Semiring.ofNat_eq_natCast]
  grind

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem double4 : double (seq (3:R) 6) (seq 4 12) 4 = 1600092 := by
  simp [double,sumTo,A,seq,ratio,← Semiring.ofNat_eq_natCast]
  grind

theorem not_double_preserves : ¬ PreservesDouble (R:=R) := by
  intro h
  have hx : LogConvex (seq (3:R) 6) := seq_lc 3 6 (by grind) (by grind)
  have hy : LogConvex (seq (4:R) 12) := seq_lc 4 12 (by grind) (by grind)
  have hh := (h _ _ hx hy).2 2
  rw [double3,double2,double4] at hh
  grind

/-- The literal implication is false even with strictly positive,
row-symmetric, integer triangle coefficients and infinite inputs. -/
theorem counterexample : PreservesSingle (R:=R) ∧ ¬ PreservesDouble (R:=R) :=
  ⟨single_preserves,not_double_preserves⟩

#print axioms A_pos
#print axioms A_symmetric
#print axioms single_preserves
#print axioms seq_lc
#print axioms double2
#print axioms double3
#print axioms double4
#print axioms not_double_preserves
#print axioms counterexample

end AllInputs
end DoubleLCObstruction41
