import Std

/- Independent integer-only proof of the complete arithmetic comparison in
   Schwartz, arXiv:2208.05254v7, Eq. (15). The geometric fold formula is a
   separate mathematical bridge. No real numbers, analytic approximations,
   native_decide, external axioms, or unbounded computational search. -/
namespace FibonacciFolds44

set_option maxHeartbeats 2000000

inductive Reach : Int → Int → Int → Prop where
  | root : Reach 1 1 0
  | left {a b d} : Reach a b d → Reach a (a+b) (d+b-a)
  | right {a b d} : Reach a b d → Reach b (a+b) d

def fib : Nat → Int × Int
  | 0 => (1,1)
  | n+1 => let (a,b) := fib n; (b,a+b)

def N (a b : Int) : Int := a*a+a*b+b*b

def U (a b : Int) : Int := 4*a+6*b

def F (a b d : Int) : Int := U a b+2*d-3

def err (a b p q : Int) : Int := a*q-b*p

def pell (a b : Int) : Int := a*a+a*b-b*b

theorem sq_nonneg (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · have hh : 0 ≤ -x := by omega
    have h' := Int.mul_nonneg hh hh
    grind

theorem sq_mono {x y : Int} (hx : 0 ≤ x) (hxy : x ≤ y) : x*x ≤ y*y :=
  Int.mul_le_mul hxy hxy hx (by omega)

theorem sq_strict {x y : Int} (hx : 0 ≤ x) (hxy : x < y) : x*x < y*y := by
  have hy : 0 < y := by omega
  have h := Int.mul_pos (a := y-x) (b := y+x) (by omega) (by omega)
  grind

theorem sq_reflect {x y : Int} (hy : 0 ≤ y) (h : x*x ≤ y*y) : x ≤ y := by
  by_cases hn : x ≤ y
  · exact hn
  · have hs := sq_strict hy (by omega : y < x)
    omega

theorem reach_good {a b d : Int} (h : Reach a b d) : 0 < a ∧ a ≤ b ∧ 0 ≤ d := by
  induction h with
  | root => decide
  | left h ih => omega
  | right h ih => omega

theorem reach_equal {a b d : Int} (h : Reach a b d) (he : a=b) : a=1 ∧ b=1 ∧ d=0 := by
  cases h with
  | root => decide
  | left h => have hg := reach_good h; omega
  | right h => have hg := reach_good h; omega

theorem fib_succ (n : Nat) : fib (n+1) = ((fib n).2, (fib n).1+(fib n).2) := by
  simp [fib]

theorem fib_reach (n : Nat) : Reach (fib n).1 (fib n).2 0 := by
  induction n with
  | zero => exact Reach.root
  | succ n ih => rw [fib_succ]; exact Reach.right ih

theorem zero_fib {a b d : Int} (h : Reach a b d) (hd : d=0) : ∃ n, fib n = (a,b) := by
  induction h with
  | root => exact ⟨0,rfl⟩
  | @left a b d h ih =>
    have hg := reach_good h
    have he : a=b := by omega
    have hh := reach_equal h he
    obtain ⟨rfl,rfl,rfl⟩ := hh
    exact ⟨1,rfl⟩
  | @right a b d h ih =>
    obtain ⟨n,hn⟩ := ih hd
    refine ⟨n+1,?_⟩
    rw [fib_succ, hn]

theorem norm_bounds {a b : Int} (ha : 0 < a) (hab : a ≤ b) : b*b ≤ N a b ∧ N a b ≤ 3*b*b ∧ 0 < N a b := by
  have hb : 0 < b := by omega
  have haa := sq_nonneg a
  have hab' := Int.mul_nonneg (a := a) (b := b) (by omega) (by omega)
  have hbb := Int.mul_pos hb hb
  have h1 := sq_mono (x := a) (y := b) (by omega) hab
  have h2 := Int.mul_le_mul_of_nonneg_right hab (by omega : 0 ≤ b)
  unfold N
  grind

theorem cost_positive {a b d : Int} (h : Reach a b d) : 0 < F a b d := by
  have hg := reach_good h
  unfold F U
  omega

theorem fib_pell (n : Nat) : pell (fib n).1 (fib n).2 = 1 ∨ pell (fib n).1 (fib n).2 = -1 := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [fib_succ]
    have e (a b : Int) : pell b (a+b) = -pell a b := by unfold pell; grind
    change pell (fib n).2 ((fib n).1+(fib n).2) = 1 ∨ pell (fib n).2 ((fib n).1+(fib n).2) = -1
    rw [e]
    omega

theorem fib_growth (n : Nat) : (fib n).2 < (fib (n+1)).2 := by
  have hg := reach_good (fib_reach n)
  rw [fib_succ]
  omega

theorem fib_den_ge (n : Nat) : (n : Int)+1 ≤ (fib n).2 := by
  induction n with
  | zero => decide
  | succ n ih => have h := fib_growth n; omega

theorem fib_den_strict {m n : Nat} (h : m<n) : (fib m).2 < (fib n).2 := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h' : m=n
    · subst m; exact fib_growth n
    · have h1 := ih (by omega)
      have h2 := fib_growth n
      omega

-- A rational reference is arbitrarily far out on the Fibonacci ray.
def Ref (p q : Int) : Prop := 0 < p ∧ p < q ∧ 3*q ≤ 5*p ∧ 8*p ≤ 5*q ∧ (pell p q = 1 ∨ pell p q = -1)

theorem ref_step {p q : Int} (h : Ref p q) : Ref q (p+q) := by
  unfold Ref at h ⊢
  have e : pell q (p+q) = -pell p q := by unfold pell; grind
  rw [e]
  omega

theorem ref_exists_nat (n : Nat) : ∃ p q : Int, Ref p q ∧ (n : Int)+5 ≤ q := by
  induction n with
  | zero => exact ⟨3,5,by unfold Ref pell; decide,by decide⟩
  | succ n ih =>
    obtain ⟨p,q,h,hq⟩ := ih
    refine ⟨q,p+q,ref_step h,?_⟩
    unfold Ref at h
    omega

theorem ref_exists (m : Int) (hm : 0 ≤ m) : ∃ p q : Int, Ref p q ∧ m ≤ q := by
  obtain ⟨p,q,h,hq⟩ := ref_exists_nat m.toNat
  have he := Int.toNat_of_nonneg hm
  exact ⟨p,q,h,by omega⟩

-- A signed, exact rational error invariant. The +b term permits a reference
-- of arbitrarily high denominator, so there is no irrational arithmetic.
def Dev (a b d p q : Int) : Prop := -(q*d+q-p+b) ≤ err a b p q ∧ err a b p q ≤ q*d+q-p+b

theorem right_err (a b p q : Int) : q*err b (a+b) p q = -p*err a b p q-b*pell p q := by
  unfold err pell; grind

theorem left_err (a b p q : Int) : err a (a+b) p q = err b (a+b) p q-q*(b-a) := by
  unfold err; grind

theorem dev_right {a b d p q : Int} (hg : 0<a ∧ a≤b ∧ 0≤d) (hr : Ref p q) (h : Dev a b d p q) : Dev b (a+b) d p q := by
  unfold Ref at hr
  unfold Dev at h ⊢
  have hq : 0<q := by omega
  have hp : 0≤p := by omega
  have hqd := Int.mul_nonneg (a := q) (b := d) (by omega) (by omega)
  have hM : 0 ≤ q*d+q-p := by omega
  have h1 := Int.mul_le_mul_of_nonneg_left h.2 hp
  have h2 := Int.mul_le_mul_of_nonneg_left h.1 hp
  have h3 := Int.mul_le_mul_of_nonneg_right (a := p) (b := q) (c := q*d+q-p) (by omega) hM
  have h4 := Int.mul_le_mul_of_nonneg_right (a := p+1) (b := q) (c := b) (by omega) (by omega)
  have h5 := Int.mul_nonneg (a := q) (b := a) (by omega) (by omega)
  have he := right_err a b p q
  have hmul1 : q*err b (a+b) p q ≤ q*(q*d+q-p+(a+b)) := by
    rcases hr.2.2.2.2 with heps | heps <;> rw [heps] at he <;> grind
  have hmul2 : q*(-(q*d+q-p+(a+b))) ≤ q*err b (a+b) p q := by
    rcases hr.2.2.2.2 with heps | heps <;> rw [heps] at he <;> grind
  exact ⟨Int.le_of_mul_le_mul_left hmul2 hq,Int.le_of_mul_le_mul_left hmul1 hq⟩

theorem dev_reach {a b d p q : Int} (hr : Ref p q) (h : Reach a b d) : Dev a b d p q := by
  induction h with
  | root => unfold Dev err; unfold Ref at hr; omega
  | @left a b d h ih =>
    have hg := reach_good h
    have hh := dev_right hg hr ih
    unfold Ref at hr
    unfold Dev at hh ⊢
    have hx := left_err a b p q
    have hnn := Int.mul_nonneg (a := q) (b := b-a) (by omega) (by omega)
    grind
  | right h ih => exact dev_right (reach_good h) hr ih

-- One right step contracts the old error; 8p <= 5q and 4p(q-p)<=q^2.
theorem right_dev_sharp {a b d p q : Int} (hg : 0<a ∧ a≤b ∧ 0≤d) (hr : Ref p q) (h : Dev a b d p q) :
    -(5*q*d+2*q+8*(a+b)) ≤ 8*err b (a+b) p q ∧ 8*err b (a+b) p q ≤ 5*q*d+2*q+8*(a+b) := by
  unfold Dev at h
  unfold Ref at hr
  have hp : 0≤p := by omega
  have hq : 0<q := by omega
  have h1 := Int.mul_le_mul_of_nonneg_left h.1 hp
  have h2 := Int.mul_le_mul_of_nonneg_left h.2 hp
  have h3 := Int.mul_le_mul_of_nonneg_right (a := 8*p) (b := 5*q) (c := q*d) (by omega) (Int.mul_nonneg (by omega) (by omega))
  have h4 := sq_nonneg (q-2*p)
  have h5 := Int.mul_le_mul_of_nonneg_right (a := p+1) (b := q) (c := b) (by omega) (by omega)
  have h6 := Int.mul_nonneg (a := q) (b := a) (by omega) (by omega)
  have he := right_err a b p q
  have hu : q*(8*err b (a+b) p q) ≤ q*(5*q*d+2*q+8*(a+b)) := by
    rcases hr.2.2.2.2 with heps | heps <;> rw [heps] at he <;> grind
  have hl : q*(-(5*q*d+2*q+8*(a+b))) ≤ q*(8*err b (a+b) p q) := by
    rcases hr.2.2.2.2 with heps | heps <;> rw [heps] at he <;> grind
  exact ⟨Int.le_of_mul_le_mul_left hl hq,Int.le_of_mul_le_mul_left hu hq⟩

theorem positive_err_sharp {a b d p q : Int} (h : Reach a b d) (hd : 0<d) (hr : Ref p q) (he : 0<err a b p q) :
    8*err a b p q ≤ 5*q*d+2*q+8*b := by
  cases h with
  | root => omega
  | @left a b d h =>
    have hg := reach_good h
    unfold Ref at hr
    have h1 := Int.mul_nonneg (a := a) (b := 2*p-q) (by omega) (by omega)
    have h2 := Int.mul_nonneg (a := p) (b := b-a) (by omega) (by omega)
    unfold err at he
    grind
  | right h => exact (right_dev_sharp (reach_good h) hr (dev_reach hr h)).2

theorem fib_err_sharp (n : Nat) (hn : 0<n) {p q : Int} (hr : Ref p q) :
    -(2*q+8*(fib n).2) ≤ 8*err (fib n).1 (fib n).2 p q ∧ 8*err (fib n).1 (fib n).2 p q ≤ 2*q+8*(fib n).2 := by
  cases n with
  | zero => omega
  | succ n =>
    have h := fib_reach n
    have hh := right_dev_sharp (reach_good h) hr (dev_reach hr h)
    rw [fib_succ]
    simpa using hh


-- Polynomial norm comparison, with no square roots. The second identity has
-- a nonnegative factor T whenever 0<=a<=b and 0<=p<=q.
def W (a b p q : Int) : Int := 5*q*U a b+6*err a b p q

def T (a b p q : Int) : Int :=
  (b-a)*q*(62*p*q+69*p*(q-p)+56*q*q) +
  b*(9*p*p*(q-p)+q*(100*(p-q)*(p-q)+41*p*p+25*p*q+9*q*q))

theorem raw_identity (a b p q : Int) :
  U a b*U a b*N p q-U p q*U p q*N a b =
  -4*err a b p q*(8*a*p+5*a*q+b*(5*p-3*q)) := by
  unfold U N err; grind

theorem shift_identity (a b p q : Int) :
  W a b p q*W a b p q*N p q-(5*q*U p q)*(5*q*U p q)*N a b =
  4*err a b p q*T a b p q := by
  unfold W U N err T; grind

theorem T_nonneg {a b p q : Int} (ha : 0≤a) (hab : a≤b) (hp : 0≤p) (hpq : p≤q) : 0≤T a b p q := by
  have hb : 0≤b := by omega
  have hq : 0≤q := by omega
  have h1 := Int.mul_nonneg hp hq
  have h2 := Int.mul_nonneg hp (by omega : 0≤q-p)
  have h3 := sq_nonneg q
  have h4 := sq_nonneg p
  have h5 := sq_nonneg (p-q)
  have h6 := Int.mul_nonneg (a := b-a) (b := q) (by omega) hq
  have h7 := Int.mul_nonneg h4 (by omega : 0≤q-p)
  have h8 : 0≤62*p*q+69*p*(q-p)+56*q*q := by grind
  have h9 : 0≤100*(p-q)*(p-q)+41*p*p+25*p*q+9*q*q := by grind
  have h10 := Int.mul_nonneg h6 h8
  have h11 := Int.mul_nonneg hq h9
  have h12 : 0≤9*p*p*(q-p)+q*(100*(p-q)*(p-q)+41*p*p+25*p*q+9*q*q) := by grind
  have h13 := Int.mul_nonneg hb h12
  unfold T
  omega

theorem raw_cmp {a b p q : Int} (ha : 0<a) (hab : a≤b) (hr : Ref p q) :
  (err a b p q≤0 → U p q*U p q*N a b≤U a b*U a b*N p q) ∧
  (0≤err a b p q → U a b*U a b*N p q≤U p q*U p q*N a b) := by
  have h := raw_identity a b p q
  unfold Ref at hr
  have h1 := Int.mul_nonneg (a := a) (b := p) (by omega) (by omega)
  have h2 := Int.mul_nonneg (a := a) (b := q) (by omega) (by omega)
  have h3 := Int.mul_nonneg (a := b) (b := 5*p-3*q) (by omega) (by omega)
  have h4 : 0≤8*a*p+5*a*q+b*(5*p-3*q) := by grind
  constructor
  · intro he
    have h5 := Int.mul_nonneg (a := -4*err a b p q) (by omega) h4
    omega
  · intro he
    have h5 := Int.mul_nonpos_of_nonpos_of_nonneg (a := -4*err a b p q) (by omega) h4
    omega

theorem shift_cmp {a b p q : Int} (ha : 0<a) (hab : a≤b) (hr : Ref p q) :
  (0≤err a b p q → (5*q*U p q)*(5*q*U p q)*N a b≤W a b p q*W a b p q*N p q) ∧
  (err a b p q≤0 → W a b p q*W a b p q*N p q≤(5*q*U p q)*(5*q*U p q)*N a b) := by
  have h := shift_identity a b p q
  have ht := T_nonneg (by omega : 0≤a) hab (by unfold Ref at hr; omega : 0≤p) (by unfold Ref at hr; omega : p≤q)
  constructor
  · intro he
    have h1 := Int.mul_nonneg (a := 4*err a b p q) (by omega) ht
    omega
  · intro he
    have h1 := Int.mul_nonpos_of_nonpos_of_nonneg (a := 4*err a b p q) (by omega) ht
    omega

theorem scaled_cancel {k x y n m : Int} (hk : 0<k)
    (h : (k*x)*(k*x)*n ≤ (k*y)*(k*y)*m) : x*x*n≤y*y*m := by
  have h' : (k*k)*(x*x*n) ≤ (k*k)*(y*y*m) := by simpa [Int.mul_assoc,Int.mul_comm,Int.mul_left_comm] using h
  exact Int.le_of_mul_le_mul_left h' (Int.mul_pos hk hk)

theorem sq_mul_mono {x y n : Int} (hx : 0≤x) (hxy : x≤y) (hn : 0≤n) : x*x*n≤y*y*n :=
  Int.mul_le_mul_of_nonneg_right (sq_mono hx hxy) hn

-- All ratios below are represented by cross-multiplied integer squares.
theorem sq_ratio_trans {x y z n m l : Int} (hm : 0<m)
    (h1 : x*x*m≤y*y*n) (h2 : y*y*l≤z*z*m) (hn : 0≤n) (hl : 0≤l) : x*x*l≤z*z*n := by
  have h3 := Int.mul_le_mul_of_nonneg_right h1 hl
  have h4 := Int.mul_le_mul_of_nonneg_right h2 hn
  have h5 : m*(x*x*l)≤m*(z*z*n) := by grind
  exact Int.le_of_mul_le_mul_left h5 hm

theorem nonfib_bound {a b d p q : Int} (h : Reach a b d) (hd : 0<d) (hr : Ref p q) (hq : 40*b≤q) :
  ∃ e : Int, (e=30 ∨ e=63) ∧ 0<e ∧
    (e=63 → 3*b≤5*a) ∧ (30*U p q)*(30*U p q)*N a b≤(30*F a b d+e)*(30*F a b d+e)*N p q := by
  have hg := reach_good h
  have hN := norm_bounds hg.1 hg.2.1
  have hr' := hr
  unfold Ref at hr'
  have hp := norm_bounds hr'.1 (by omega : p≤q)
  have hu : 0≤U a b := by unfold U; omega
  have hf := cost_positive h
  by_cases he : err a b p q≤0
  · refine ⟨30,Or.inl rfl,by decide,by omega,?_⟩
    have h1 := (raw_cmp hg.1 hg.2.1 hr).1 he
    have h2 := Int.mul_le_mul_of_nonneg_left h1 (by decide : (0:Int)≤30*30)
    have h3 : 30*U a b≤30*F a b d+30 := by unfold F; omega
    have h4 := sq_mul_mono (by omega : 0≤30*U a b) h3 (by omega : 0≤N p q)
    grind
  · refine ⟨63,Or.inr rfl,by decide,?_,?_⟩
    · intro _
      have h1 := Int.mul_le_mul_of_nonneg_left hr'.2.2.1 (by omega : 0≤b)
      have h2 : 0<err a b p q := by omega
      unfold err at h2
      have hh : q*(3*b)≤q*(5*a) := by grind
      exact Int.le_of_mul_le_mul_left hh (by omega)
    · have h1 := positive_err_sharp h hd hr (by omega)
      have h2 := Int.mul_le_mul_of_nonneg_left (a := 1) (b := d) (c := q) (by omega) (by omega)
      have h3 : 36*err a b p q ≤ 60*q*d-27*q := by grind
      have h4 : 6*W a b p q≤q*(30*F a b d+63) := by unfold W F; grind
      have h5 : 0≤6*W a b p q := by
        unfold W
        have hn := Int.mul_nonneg (a := q) (b := U a b) (by omega) hu
        grind
      have h6 := sq_mul_mono h5 h4 (by omega : 0≤N p q)
      have h7 := (shift_cmp hg.1 hg.2.1 hr).1 (by omega)
      have h8 := Int.mul_le_mul_of_nonneg_left h7 (by decide : (0:Int)≤6*6)
      have h9 : (q*(30*U p q))*(q*(30*U p q))*N a b≤(q*(30*F a b d+63))*(q*(30*F a b d+63))*N p q := by grind
      exact scaled_cancel (by omega : 0<q) h9

theorem fib_bound (n : Nat) (hn : 0<n) {p q : Int} (hr : Ref p q) (hq : 40*(fib n).2≤q) :
  (30*F (fib n).1 (fib n).2 0+80)*(30*F (fib n).1 (fib n).2 0+80)*N p q≤
  (30*U p q)*(30*U p q)*N (fib n).1 (fib n).2 := by
  let a := (fib n).1
  let b := (fib n).2
  change (30*F a b 0+80)*(30*F a b 0+80)*N p q≤(30*U p q)*(30*U p q)*N a b
  have hg := reach_good (fib_reach n)
  change 0<a ∧ a≤b ∧ 0≤(0:Int) at hg
  have hf := cost_positive (fib_reach n)
  change 0<F a b 0 at hf
  have hr' := hr
  unfold Ref at hr'
  have hN := norm_bounds hr'.1 (by omega : p≤q)
  have hdev := fib_err_sharp n hn hr
  change -(2*q+8*b)≤8*err a b p q ∧ 8*err a b p q≤2*q+8*b at hdev
  change 40*b≤q at hq
  by_cases he : 0≤err a b p q
  · have h1 := (raw_cmp hg.1 hg.2.1 hr).2 he
    have h2 := Int.mul_le_mul_of_nonneg_left h1 (by decide : (0:Int)≤30*30)
    have h3 : 30*F a b 0+80≤30*U a b := by unfold F; omega
    have h4 := sq_mul_mono (by omega : 0≤30*F a b 0+80) h3 (by omega : 0≤N p q)
    grind
  · have h1 : -10*q≤36*err a b p q := by omega
    have h2 : q*(30*F a b 0+80)≤6*W a b p q := by unfold F W; grind
    have h3 : 0≤q*(30*F a b 0+80) := Int.mul_nonneg (by omega) (by omega)
    have h4 := sq_mul_mono h3 h2 (by omega : 0≤N p q)
    have h5 := (shift_cmp hg.1 hg.2.1 hr).2 (by omega)
    have h6 := Int.mul_le_mul_of_nonneg_left h5 (by decide : (0:Int)≤6*6)
    have h7 : (q*(30*F a b 0+80))*(q*(30*F a b 0+80))*N p q≤(q*(30*U p q))*(q*(30*U p q))*N a b := by grind
    exact scaled_cancel (by omega : 0<q) h7


-- If the augmented x-ratio is at least the augmented y-ratio but the
-- additive e-ratio is strictly smaller than the additive c-ratio, then
-- the original x-ratio is strictly larger. Prove using only squares.
theorem gap_compare {x y e c n m : Int} (_hx : 0≤x) (hy : 0≤y) (_he : 0<e) (hc : 0<c)
    (hn : 0<n) (hm : 0<m)
    (haug : (y+c)*(y+c)*n≤(x+e)*(x+e)*m)
    (hgap : e*e*m<c*c*n) : y*y*n<x*x*m := by
  by_cases h : x*x*m≤y*y*n
  · have h1 : (x*x*m)*(e*e*m)≤(y*y*n)*(c*c*n) :=
      Int.mul_le_mul h (by omega) (Int.mul_nonneg (sq_nonneg e) (by omega)) (Int.mul_nonneg (sq_nonneg y) (by omega))
    have h2 : (x*e*m)*(x*e*m)≤(y*c*n)*(y*c*n) := by grind
    have h3 := sq_reflect (Int.mul_nonneg (Int.mul_nonneg hy (by omega)) (by omega)) h2
    grind
  · omega

theorem gap_bound {a b A B e : Int} (ha : 0<a) (hab : a≤b) (hA : 0<A) (hAB : A≤B) (hbB : B≤b)
    (he : e=30 ∨ e=63) (hs : e=63 → 3*b≤5*a) : e*e*N A B<80*80*N a b := by
  have hn := norm_bounds ha hab
  have hN := norm_bounds hA hAB
  have hb : 0<b := by omega
  have hbb := Int.mul_pos hb hb
  have hB := sq_mono (x := B) (y := b) (by omega) hbB
  rcases he with rfl | rfl
  · grind
  · have h1 := sq_mono (x := 3*b) (y := 5*a) (by omega) (hs rfl)
    have h2 := Int.mul_le_mul_of_nonneg_right (hs rfl) (by omega : 0≤b)
    have h3 : 49*b*b≤25*N a b := by unfold N; grind
    grind

theorem nonfib_comparison {a b d : Int} (h : Reach a b d) (hd : 0<d) (n : Nat) (hn : 0<n) (hbB : (fib n).2≤b) :
  F (fib n).1 (fib n).2 0*F (fib n).1 (fib n).2 0*N a b < F a b d*F a b d*N (fib n).1 (fib n).2 := by
  let A := (fib n).1
  let B := (fib n).2
  change F A B 0*F A B 0*N a b<F a b d*F a b d*N A B
  change B≤b at hbB
  have hg := reach_good h
  have hfg := reach_good (fib_reach n)
  change 0<A ∧ A≤B ∧ 0≤(0:Int) at hfg
  have hf := cost_positive h
  have hff := cost_positive (fib_reach n)
  change 0<F A B 0 at hff
  have hN := norm_bounds hg.1 hg.2.1
  have hNF := norm_bounds hfg.1 hfg.2.1
  obtain ⟨p,q,hr,hq⟩ := ref_exists (40*b) (by omega)
  have hr' := hr
  unfold Ref at hr'
  have hNR := norm_bounds hr'.1 (by omega : p≤q)
  obtain ⟨e,he,hpos,hs,h1⟩ := nonfib_bound h hd hr hq
  have h2 := fib_bound n hn hr (by omega)
  change (30*F A B 0+80)*(30*F A B 0+80)*N p q≤(30*U p q)*(30*U p q)*N A B at h2
  have h3 := sq_ratio_trans hNR.2.2 h2 h1 (by omega : 0≤N A B) (by omega : 0≤N a b)
  have h4 := gap_bound hg.1 hg.2.1 hfg.1 hfg.2.1 hbB he hs
  have h5 := gap_compare (x := 30*F a b d) (y := 30*F A B 0) (e := e) (c := 80)
    (by omega) (by omega) hpos (by decide) hN.2.2 hNF.2.2 h3 h4
  grind

-- The cost along the Fibonacci ray grows strictly, with the following
-- exact Pell factorization instead of a limiting real estimate.
def C (a b : Int) : Int := 20*a*a+40*a*b-12*a+8*b*b+24*b

def Remainder (a b : Int) : Int := a*b*(48*b-18)+72*b*b*b-18*b*b

theorem fib_step_identity (a b : Int) :
    F b (a+b) 0*F b (a+b) 0*N a b-F a b 0*F a b 0*N b (a+b) =
    pell a b*C a b+Remainder a b := by
  unfold F U N pell C Remainder; grind

theorem fib_step_cost {a b : Int} (ha : 0<a) (hab : a≤b) (hP : pell a b=1 ∨ pell a b=-1) :
    F a b 0*F a b 0*N b (a+b)<F b (a+b) 0*F b (a+b) 0*N a b := by
  by_cases hb : b=1
  · have he : a=1 := by omega
    subst a; subst b; decide
  · have hb2 : 2≤b := by omega
    have hbb := Int.mul_pos (a := b) (b := b) (by omega) (by omega)
    have haa := sq_nonneg a
    have h1 := sq_mono (x := a) (y := b) (by omega) hab
    have h2 := Int.mul_le_mul_of_nonneg_right hab (by omega : 0≤b)
    have h3 := Int.mul_le_mul_of_nonneg_left (a := 1) (b := a) (c := a) (by omega) (by omega)
    have h4 := Int.mul_nonneg (a := a) (b := b) (by omega) (by omega)
    have h5 := Int.mul_le_mul_of_nonneg_left (a := 2) (b := b) (c := b) (by omega) (by omega)
    have hc : 0≤C a b ∧ C a b≤80*b*b := by unfold C; grind
    have h6 := Int.mul_le_mul_of_nonneg_left (a := 2) (b := b) (c := b*b) (by omega) (by omega)
    have h7 := Int.mul_nonneg h4 (by omega : 0≤48*b-18)
    have hr : 126*b*b≤Remainder a b := by unfold Remainder; grind
    have hi := fib_step_identity a b
    rcases hP with hp | hp <;> rw [hp] at hi <;> grind

theorem ratio_strict_trans {x y z n m l : Int} (hn : 0<n) (hm : 0<m) (hl : 0<l)
    (h1 : x*x*m<y*y*n) (h2 : y*y*l<z*z*m) : x*x*l<z*z*n := by
  have h3 := Int.mul_lt_mul_of_pos_right h1 hl
  have h4 := Int.mul_lt_mul_of_pos_right h2 hn
  have h5 : m*(x*x*l)<m*(z*z*n) := by grind
  exact Int.lt_of_mul_lt_mul_left h5 (by omega)

def fFib (n : Nat) : Int := F (fib n).1 (fib n).2 0

def nFib (n : Nat) : Int := N (fib n).1 (fib n).2

theorem nFib_positive (n : Nat) : 0<nFib n := by
  have hg := reach_good (fib_reach n)
  exact (norm_bounds hg.1 hg.2.1).2.2

theorem fib_step_compare (n : Nat) : fFib n*fFib n*nFib (n+1)<fFib (n+1)*fFib (n+1)*nFib n := by
  have hg := reach_good (fib_reach n)
  have h := fib_step_cost hg.1 hg.2.1 (fib_pell n)
  unfold fFib nFib
  rw [fib_succ]
  exact h

theorem fib_compare {m n : Nat} (h : m<n) : fFib m*fFib m*nFib n<fFib n*fFib n*nFib m := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases he : m=n
    · subst m; exact fib_step_compare n
    · exact ratio_strict_trans (nFib_positive m) (nFib_positive n) (nFib_positive (n+1)) (ih (by omega)) (fib_step_compare n)

-- The original comparison for every state and every Fibonacci benchmark.
theorem equation15 {a b d : Int} (h : Reach a b d) (n : Nat) (hb : (fib n).2≤b) (hne : fib n ≠ (a,b)) :
  fFib n*fFib n*N a b<F a b d*F a b d*nFib n := by
  have hg := reach_good h
  by_cases hd : d=0
  · obtain ⟨m,hm⟩ := zero_fib h hd
    have hnm : n<m := by
      by_cases h1 : m=n
      · subst m; contradiction
      · by_cases h2 : n<m
        · exact h2
        · have hs := fib_den_strict (by omega : m<n)
          rw [hm] at hs
          omega
    have hh := fib_compare hnm
    unfold fFib nFib at hh ⊢
    rw [hm] at hh
    simpa [hd] using hh
  · have hpos : 0<d := by omega
    by_cases hn : 0<n
    · exact nonfib_comparison h hpos n hn hb
    · have h0 : n=0 := by omega
      subst n
      have hb2 : 2≤b := by
        by_cases he : b=1
        · have ha : a=1 := by omega
          have hh := reach_equal h (by omega)
          omega
        · omega
      have h2 : (fib 1).2≤b := by change 2≤b; exact hb2
      have h3 := nonfib_comparison h hpos 1 (by decide) h2
      have hN := norm_bounds hg.1 hg.2.1
      exact ratio_strict_trans (nFib_positive 0) (nFib_positive 1) hN.2.2 (fib_step_compare 0) h3

-- The geometry supplies exactly this subtractive-Euclid fold recurrence.
-- The statement below covers every such fold count, with no defect premise.
inductive FoldCost : Int → Int → Int → Prop where
  | root : FoldCost 1 1 7
  | left {a b f} : FoldCost a b f → FoldCost a (a+b) (f+2*(2*a+b))
  | right {a b f} : FoldCost a b f → FoldCost b (a+b) (f+2*(a+2*b))

theorem reach_fold {a b d : Int} (h : Reach a b d) : FoldCost a b (F a b d) := by
  induction h with
  | root => exact FoldCost.root
  | @left a b d h ih =>
    have he : F a (a+b) (d+b-a)=F a b d+2*(2*a+b) := by unfold F U; omega
    rw [he]
    exact FoldCost.left ih
  | @right a b d h ih =>
    have he : F b (a+b) d=F a b d+2*(a+2*b) := by unfold F U; omega
    rw [he]
    exact FoldCost.right ih

theorem fold_reach {a b f : Int} (h : FoldCost a b f) : ∃ d, Reach a b d ∧ f=F a b d := by
  induction h with
  | root => exact ⟨0,Reach.root,rfl⟩
  | @left a b f h ih =>
    obtain ⟨d,hd,hf⟩ := ih
    refine ⟨d+b-a,Reach.left hd,?_⟩
    rw [hf]
    unfold F U
    omega
  | @right a b f h ih =>
    obtain ⟨d,hd,hf⟩ := ih
    refine ⟨d,Reach.right hd,?_⟩
    rw [hf]
    unfold F U
    omega

theorem primitive_reach (a b : Nat) (ha : 0<a) (hab : a≤b) (hc : a.Coprime b) : ∃ d : Int, Reach (a:Int) (b:Int) d := by
  by_cases he : a=b
  · subst b
    have h1 := Nat.coprime_iff_gcd_eq_one.mp hc
    rw [Nat.gcd_self] at h1
    subst a
    exact ⟨0,Reach.root⟩
  · have hlt : a<b := by omega
    have hg : a.Coprime (b-a) := by
      apply Nat.coprime_iff_gcd_eq_one.mpr
      rw [Nat.gcd_sub_self_right hab]
      exact Nat.coprime_iff_gcd_eq_one.mp hc
    have hsub : ((b-a : Nat):Int) = (b:Int)-(a:Int) := Int.ofNat_sub hab
    by_cases hsmall : a≤b-a
    · obtain ⟨d,hd⟩ := primitive_reach a (b-a) ha hsmall hg
      have hh := Reach.left hd
      have heq : (a:Int)+((b-a:Nat):Int)=(b:Int) := by omega
      rw [heq] at hh
      exact ⟨d+((b-a:Nat):Int)-(a:Int),hh⟩
    · have hpos : 0<b-a := by omega
      have hord : b-a≤a := by omega
      have hgc : (b-a).Coprime a := by
        apply Nat.coprime_iff_gcd_eq_one.mpr
        rw [Nat.gcd_comm]
        exact Nat.coprime_iff_gcd_eq_one.mp hg
      obtain ⟨d,hd⟩ := primitive_reach (b-a) a hpos hord hgc
      have hh := Reach.right hd
      have heq : ((b-a:Nat):Int)+(a:Int)=(b:Int) := by omega
      rw [heq] at hh
      exact ⟨d,hh⟩
termination_by a+b
decreasing_by all_goals omega

theorem primitive_has_fold (a b : Nat) (ha : 0<a) (hab : a≤b) (hc : a.Coprime b) : ∃ f : Int, FoldCost (a:Int) (b:Int) f := by
  obtain ⟨d,hd⟩ := primitive_reach a b ha hab hc
  exact ⟨F (a:Int) (b:Int) d,reach_fold hd⟩

theorem reach_unique_aux {a b d : Int} (h : Reach a b d) :
    ∀ {x y e : Int}, Reach x y e → x=a → y=b → e=d := by
  induction h with
  | root =>
    intro x y e hx he1 he2
    have hh := reach_equal hx (by omega)
    omega
  | @left a b d h ih =>
    intro x y e hx he1 he2
    have hg := reach_good h
    cases hx with
    | root => omega
    | @left x y e hx =>
      have he := ih hx he1 (by omega)
      omega
    | @right x y e hx =>
      have hg2 := reach_good hx
      have he := reach_equal h (by omega)
      have he' := reach_equal hx (by omega)
      omega
  | @right a b d h ih =>
    intro x y e hx he1 he2
    have hg := reach_good h
    cases hx with
    | root => omega
    | @left x y e hx =>
      have hg2 := reach_good hx
      have he := reach_equal h (by omega)
      have he' := reach_equal hx (by omega)
      omega
    | @right x y e hx =>
      exact ih hx (by omega) he1

theorem reach_unique {a b d e : Int} (h : Reach a b d) (h' : Reach a b e) : e=d :=
  reach_unique_aux h h' rfl rfl

theorem fibonacci_fold_unique (n : Nat) {d : Int} (h : Reach (fib n).1 (fib n).2 d) : d=0 :=
  reach_unique (fib_reach n) h

theorem fold_unique {a b f g : Int} (h : FoldCost a b f) (h' : FoldCost a b g) : f=g := by
  obtain ⟨d,hd,hf⟩ := fold_reach h
  obtain ⟨e,he,hg⟩ := fold_reach h'
  have heq := reach_unique hd he
  rw [hf,hg,heq]

theorem equation15_fold {a b f : Int} (h : FoldCost a b f) (n : Nat) (hb : (fib n).2≤b) (hne : fib n ≠ (a,b)) :
  fFib n*fFib n*N a b<f*f*nFib n := by
  obtain ⟨d,hd,hf⟩ := fold_reach h
  rw [hf]
  exact equation15 hd n hb hne

#print axioms equation15_fold
#print axioms primitive_has_fold
#print axioms fold_unique
#print axioms equation15
#print axioms nonfib_comparison
#print axioms fib_compare
#print axioms shift_identity
#print axioms dev_reach

end FibonacciFolds44
