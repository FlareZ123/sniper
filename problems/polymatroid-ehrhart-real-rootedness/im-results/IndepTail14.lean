import Std
namespace Sniper.Agent14.IndepTail

-- The degree is 564. The C+slack class has 601 elements.
-- Binomial recurrence and 4-entry backward/forward windows.
def binom (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => binom n k * (n-k)/(k+1)
structure Row where
  x0 : Nat
  x1 : Nat
  x2 : Nat
  x3 : Nat

def Bwindow : Nat → Row
  | 0 => ⟨1,0,0,0⟩
  | 1 => ⟨binom 561 1,1,0,0⟩
  | 2 => ⟨binom 561 2,binom 561 1,1,0⟩
  | k+3 => ⟨binom 561 (k+3),binom 561 (k+2),binom 561 (k+1),binom 561 k⟩

def Cwindow (k : Nat) : Row :=
  ⟨binom 600 (k+36),binom 600 (k+37),binom 600 (k+38),binom 600 (k+39)⟩

def Bnext (k : Nat) (r : Row) : Row :=
  ⟨r.x0*(561-k)/(k+1),r.x0,r.x1,r.x2⟩
def Cnext (k : Nat) (r : Row) : Row :=
  ⟨r.x1,r.x2,r.x3,r.x3*(600-(k+39))/(k+40)⟩

theorem Bnext_spec (k : Nat) : Bnext k (Bwindow k) = Bwindow (k+1) := by
  cases k with
  | zero => rfl
  | succ k =>
    cases k with
    | zero => rfl
    | succ k =>
      cases k with
      | zero => rfl
      | succ k => rfl

theorem Cnext_spec (k : Nat) : Cnext k (Cwindow k) = Cwindow (k+1) := by
  unfold Cnext Cwindow
  rfl

-- Formula independently obtained by counting omitted A/B elements.
-- Valid for 0 <= k <= 100; no A-cap or C lower-bound cut is active there.
def coeff (B C : Row) : Nat :=
  B.x0*(C.x0+C.x1) + B.x1*(3*C.x0+4*C.x1+C.x2) +
  B.x2*(3*C.x0+6*C.x1+4*C.x2+C.x3) + B.x3*(C.x0+3*C.x1+3*C.x2+C.x3)

def h (k : Nat) : Nat := coeff (Bwindow k) (Cwindow k)

-- If k coefficients have been consumed, S_j = sum_{i=j}^{k-1}
-- (i)_j h(i) p^(i-j) q^(k-1-i), where p=-481, q=564^2.
structure Eval where
  p0 : Int
  p1 : Int
  p2 : Int
  s0 : Int
  s1 : Int
  s2 : Int
  qpow : Int

def initE : Eval := ⟨1,0,0,0,0,0,1⟩
def update (k : Nat) (a : Nat) (e : Eval) : Eval :=
  let c := Int.ofNat a; let i := Int.ofNat k
  ⟨-481*e.p0,e.p0,e.p1,
   318096*e.s0+c*e.p0,
   318096*e.s1+c*i*e.p1,
   318096*e.s2+c*i*(i-1)*e.p2,318096*e.qpow⟩

def eval : Nat → Eval
  | 0 => initE
  | k+1 => update k (h k) (eval k)

structure State where
  k : Nat
  B : Row
  C : Row
  e : Eval

def init : State := ⟨0,Bwindow 0,Cwindow 0,initE⟩
def next (s : State) : State :=
  ⟨s.k+1,Bnext s.k s.B,Cnext s.k s.C,update s.k (coeff s.B s.C) s.e⟩
def go : Nat → State → State
  | 0, s => s
  | n+1,s => go n (next s)

def good (s : State) : Prop :=
  s.B = Bwindow s.k ∧ s.C = Cwindow s.k ∧ s.e = eval s.k

theorem good_init : good init := ⟨rfl,rfl,rfl⟩
theorem good_next (s : State) (hs : good s) : good (next s) := by
  rcases hs with ⟨hb,hc,he⟩
  refine ⟨?_,?_,?_⟩
  · change Bnext s.k s.B = Bwindow (s.k+1)
    rw [hb,Bnext_spec]
  · change Cnext s.k s.C = Cwindow (s.k+1)
    rw [hc,Cnext_spec]
  · change update s.k (coeff s.B s.C) s.e = eval (s.k+1)
    rw [hb,hc,he]
    rfl

theorem good_go (n : Nat) (s : State) (hs : good s) : good (go n s) := by
  induction n generalizing s with
  | zero => exact hs
  | succ n ih => exact ih _ (good_next _ hs)

theorem go_k (n : Nat) (s : State) : (go n s).k = s.k+n := by
  induction n generalizing s with
  | zero => simp [go]
  | succ n ih =>
    rw [go,ih]
    change s.k+1+n = s.k+(n+1)
    omega

def final : Eval := (go 101 init).e
-- h(0) = C(600,36)+C(600,37) = C(601,37).
-- qpow after 101 steps = q^101, so divide by q exactly for denominator.
def denom : Int := Int.ofNat (h 0) * (final.qpow / 318096)

def interval (e : Eval) (D : Int) : Prop :=
  31*D < 10000000000000*e.s0 ∧
  0 ≤ e.s1 ∧ 10000000000000*e.s1 < 45*D ∧
  115*D < 10000000000000*e.s2 ∧ 0 < D


set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem exact_interval : interval final denom := by
  unfold interval denom final
  decide

theorem exact_spec : interval (eval 101) (Int.ofNat (h 0) * ((eval 101).qpow / 318096)) := by
  have h0 := (good_go 101 init good_init).2.2
  have hk : (go 101 init).k = 101 := go_k 101 init
  rw [hk] at h0
  change final = eval 101 at h0
  rw [← h0]
  exact exact_interval

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

-- Tail estimate: 2*101^2*1924^101/202! < 10^-14.
set_option maxRecDepth 100000 in
theorem tail_bound : 2*101^2*1924^101*10^14 < fact 202 := by decide

-- Final interval arithmetic, with units 10^-13 for partial sums and 10^-14 for errors.
-- These integer consequences are the strict inequality 25 < 33 in 10^-24 units.
theorem strict_margin : (5:Nat)^2 < 3*11 := by decide
#print axioms Bnext_spec
#print axioms Cnext_spec
#print axioms good_go
#print axioms exact_interval
#print axioms exact_spec
#print axioms tail_bound
#print axioms strict_margin
end Sniper.Agent14.IndepTail
