import Std

namespace DDIHypergraph24

abbrev Edge := Prod (List Nat) Int

def present (t : List Nat) (j : List Nat) : Bool :=
  j.all (fun v => t.contains v)

def del (x : Nat) (j : List Nat) : List Nat :=
  j.filter (fun v => v != x)

theorem present_del (x : Nat) (j t : List Nat) :
    present t (del x j) = present (x :: t) j := by
  induction j with
  | nil => rfl
  | cons a j ih =>
    by_cases h : a = x
    · subst a
      simpa [present, del] using ih
    · have hb : (a != x) = true := by simp [h]
      simp [present, del, h, hb] at ih ⊢
      rw [ih]

def eval (es : List Edge) (t : List Nat) : Int :=
  (es.map (fun e => if present t e.1 then e.2 else 0)).sum

def cond (x : Nat) (es : List Edge) : List Edge :=
  es.map (fun e => (del x e.1, e.2))

theorem conditioning (x : Nat) (es : List Edge) (t : List Nat) :
    eval (cond x es) t = eval es (x :: t) := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    simp [eval, cond, present_del] at ih ⊢
    rw [ih]

def budget (es : List Edge) : Nat := (es.map (fun e => e.2.natAbs)).sum

theorem conditioning_budget (x : Nat) (es : List Edge) :
    budget (cond x es) = budget es := by
  simp [budget, cond, Function.comp_def]

theorem merge_budget (a b : Int) : (a+b).natAbs <= a.natAbs + b.natAbs :=
  Int.natAbs_add_le a b

-- With a fixed degree and order, two coordinates identify the entire profile.
theorem profile4 (d n a2 a3 a4 b2 b3 b4 : Nat)
    (ha : 1+d+a2+a3+a4=n) (hb : 1+d+b2+b3+b4=n)
    (h2 : a2=b2) (h3 : a3=b3) : a4=b4 := by omega

theorem profile5 (d n p a3 a4 a5 b3 b4 b5 : Nat)
    (ha : 1+d+p+a3+a4+a5=n) (hb : 1+d+p+b3+b4+b5=n)
    (h3 : a3=b3) (h4 : a4=b4) : a5=b5 := by omega

theorem secondSphere (p active inside missing otherB otherR : Nat)
    (hi : inside=active) (hm : active+missing=p)
    (hb : otherB=0) (hr : otherR=0) :
    inside+missing+otherB+otherR=p := by omega

-- The exact final charge, expressed without truncated subtraction.
theorem charge (d r small k long cost : Nat)
    (hlong : d <= long+r) (hsmall : small <= long)
    (hcost : (k+1)*(long-small) <= cost) (hc : cost <= 2*r*r) :
    (k+1)*d <= 2*r*r+(k+1)*(r+small) := by
  have h : d <= long-small+(r+small) := by omega
  have hm := Nat.mul_le_mul_left (k+1) h
  rw [Nat.mul_add] at hm
  omega

-- Alpha_k = 2(3^k - 2^k)/3^k, exact numerator recurrence.
theorem exp_recurrence (k : Nat) :
    2*(3^(k+1)-2^(k+1)) = 2*(3^k+2*(3^k-2^k)) := by
  have h : 2^k <= 3^k := Nat.pow_le_pow_left (by omega) k
  rw [Nat.pow_succ, Nat.pow_succ]
  omega

#print axioms present_del
#print axioms conditioning
#print axioms conditioning_budget
#print axioms merge_budget
#print axioms profile4
#print axioms profile5
#print axioms secondSphere
#print axioms charge
#print axioms exp_recurrence
end DDIHypergraph24
