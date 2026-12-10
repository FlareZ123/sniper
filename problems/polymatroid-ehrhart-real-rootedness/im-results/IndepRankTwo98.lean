import Std
namespace IndepRankTwo98
structure Row where
  x0 : Nat
  x1 : Nat
  x2 : Nat
  x3 : Nat

def rowInit : Row := ⟨1,0,0,0⟩
def rowStep (n j : Nat) (r : Row) : Row :=
  ⟨r.x0*(n-j)/(j+1),r.x0,r.x1,r.x2⟩

-- Explicit expansion of h_j, using A-size 3 and B,C row windows.
def coeff (j : Nat) (B C : Row) : Nat :=
  B.x0*C.x0 +
  (if j >= 1 then 3*(B.x0*C.x1+B.x1*C.x0) else 0) +
  (if j >= 2 then 3*(B.x0*C.x2+B.x1*C.x1+B.x2*C.x0) + 3*B.x1*C.x1 else 0) +
  (if j >= 3 then B.x0*C.x3+B.x1*C.x2+B.x2*C.x1+B.x3*C.x0 + 3*(B.x1*C.x2+B.x2*C.x1) else 0) +
  (if j >= 4 then B.x1*C.x3+B.x2*C.x2+B.x3*C.x1 else 0)

structure State where
  j : Nat
  B : Row
  C : Row
  scale : Int
  a0 : Int
  a1 : Int
  a2 : Int

def initial : State := ⟨0,rowInit,rowInit,1,0,0,0⟩
def advance (s : State) : State :=
  let p : Int := -481
  let q : Int := 318096
  let c : Int := Int.ofNat (coeff s.j s.B s.C)
  ⟨s.j+1, rowStep 561 s.j s.B, rowStep 600 s.j s.C,
   q*s.scale, p*s.a0+c*s.scale, p*s.a1+s.a0, p*s.a2+2*s.a1⟩

def go : Nat → State → State
  | 0, s => s
  | n+1, s => go n (advance s)

-- A second specification: binomial coefficients by multiplicative recurrence,
-- not by the sliding-window state used in the arithmetic evaluator.
def binom (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => binom n k * (n-k)/(k+1)

def window (n : Nat) : Nat → Row
  | 0 => ⟨1,0,0,0⟩
  | 1 => ⟨binom n 1,1,0,0⟩
  | 2 => ⟨binom n 2,binom n 1,1,0⟩
  | k+3 => ⟨binom n (k+3),binom n (k+2),binom n (k+1),binom n k⟩

theorem window_next (n j : Nat) : rowStep n j (window n j) = window n (j+1) := by
  cases j with
  | zero => rfl
  | succ j =>
    cases j with
    | zero => rfl
    | succ j =>
      cases j with
      | zero => rfl
      | succ j => rfl

def hcoef (j : Nat) : Nat := coeff j (window 561 j) (window 600 j)

structure Eval where
  scale : Int
  a0 : Int
  a1 : Int
  a2 : Int

def evalStep (j : Nat) (e : Eval) : Eval :=
  ⟨318096*e.scale,(-481)*e.a0+Int.ofNat (hcoef j)*e.scale,
   (-481)*e.a1+e.a0,(-481)*e.a2+2*e.a1⟩

def eval : Nat → Eval
  | 0 => ⟨1,0,0,0⟩
  | j+1 => evalStep j (eval j)

def project (s : State) : Eval := ⟨s.scale,s.a0,s.a1,s.a2⟩
def good (s : State) : Prop := s.B = window 561 s.j ∧
  s.C = window 600 s.j ∧ project s = eval s.j

theorem good_initial : good initial := ⟨rfl,rfl,rfl⟩
theorem good_advance (s : State) (hs : good s) : good (advance s) := by
  rcases hs with ⟨hB,hC,hE⟩
  refine ⟨?_,?_,?_⟩
  · change rowStep 561 s.j s.B = window 561 (s.j+1)
    rw [hB,window_next]
  · change rowStep 600 s.j s.C = window 600 (s.j+1)
    rw [hC,window_next]
  · change project (advance s) = evalStep s.j (eval s.j)
    rw [← hE]
    unfold project advance evalStep hcoef
    rw [hB,hC]

theorem good_go (n : Nat) (s : State) (hs : good s) : good (go n s) := by
  induction n generalizing s with
  | zero => exact hs
  | succ n ih => exact ih _ (good_advance _ hs)

theorem go_j (n : Nat) (s : State) : (go n s).j = s.j+n := by
  induction n generalizing s with
  | zero => simp [go]
  | succ n ih =>
    rw [go,ih]
    change s.j+1+n = s.j+(n+1)
    omega

def finish : State := go 565 initial

def negative : Prop := finish.a1*finish.a1 < finish.a0*finish.a2
#eval (decide (finish.a1*finish.a1 < finish.a0*finish.a2))
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
 theorem exact_negative : negative := by unfold negative; decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem exact_binom_eval : (eval 565).a1*(eval 565).a1 < (eval 565).a0*(eval 565).a2 := by
  have h := (good_go 565 initial good_initial).2.2
  have hj : (go 565 initial).j = 565 := go_j 565 initial
  rw [hj] at h
  have ha := congrArg Eval.a0 h
  have hb := congrArg Eval.a1 h
  have hd := congrArg Eval.a2 h
  rw [← ha,← hb,← hd]
  exact exact_negative
#print axioms window_next
#print axioms good_go
#print axioms go_j
#print axioms exact_negative
#print axioms exact_binom_eval
end IndepRankTwo98
