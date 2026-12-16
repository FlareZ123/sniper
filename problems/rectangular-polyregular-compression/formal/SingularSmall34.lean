import Std

/-! Scalar/matrix support for the low-dimensional N-rational classification.
The automata trim argument, rational transducer constructions and separation
on pumped blocks are proved in the accompanying manuscript, not in this file. -/
namespace SingularSmall34

structure Mat2 where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  deriving DecidableEq, Repr

def Mat2.mul (X Y : Mat2) : Mat2 :=
  ⟨X.a*Y.a+X.b*Y.c, X.a*Y.b+X.b*Y.d,
   X.c*Y.a+X.d*Y.c, X.c*Y.b+X.d*Y.d⟩

def Mat2.binary (X : Mat2) : Prop := X.a ≤ 1 ∧ X.b ≤ 1 ∧ X.c ≤ 1 ∧ X.d ≤ 1

def Mat2.rowSub (X : Mat2) : Prop := X.a+X.b ≤ 1 ∧ X.c+X.d ≤ 1

def Mat2.colSub (X : Mat2) : Prop := X.a+X.c ≤ 1 ∧ X.b+X.d ≤ 1

/-- A single binary two-by-two matrix which is neither row- nor column-substochastic
already has a nonbinary square. -/
theorem binary_square_dichotomy (X : Mat2) (h : X.binary) (h2 : (X.mul X).binary) :
    X.rowSub ∨ X.colSub := by
  rcases X with ⟨a,b,c,d⟩
  simp [Mat2.binary, Mat2.rowSub, Mat2.colSub, Mat2.mul] at *
  rcases h with ⟨ha,hb,hc,hd⟩
  have aa : a=0 ∨ a=1 := by omega
  have bb : b=0 ∨ b=1 := by omega
  have cc : c=0 ∨ c=1 := by omega
  have dd : d=0 ∨ d=1 := by omega
  rcases aa with rfl|rfl <;> rcases bb with rfl|rfl <;>
    rcases cc with rfl|rfl <;> rcases dd with rfl|rfl <;> simp_all

/-- Row branching in X and column branching in Y force a nonbinary product,
provided their entries are binary. -/
theorem incompatible_branching (X Y : Mat2) (hx : X.binary) (hy : Y.binary)
    (hr : ¬ X.rowSub) (hc : ¬ Y.colSub) : ¬ (X.mul Y).binary := by
  rcases X with ⟨a,b,c,d⟩
  rcases Y with ⟨e,f,g,h⟩
  simp [Mat2.binary, Mat2.rowSub, Mat2.colSub, Mat2.mul] at *
  rcases hx with ⟨ha,hb,hc1,hd⟩
  rcases hy with ⟨he,hf,hg,hh⟩
  have ar : (a=1 ∧ b=1) ∨ (c=1 ∧ d=1) := by omega
  have cr : (e=1 ∧ g=1) ∨ (f=1 ∧ h=1) := by omega
  rcases ar with ⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;>
    rcases cr with ⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;> simp

structure Tri where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  e : Nat
  f : Nat
  deriving DecidableEq, Repr

def Tri.one : Tri := ⟨1,0,0,1,0,1⟩
def Tri.mul (X Y : Tri) : Tri :=
  ⟨X.a*Y.a, X.a*Y.b+X.b*Y.d, X.a*Y.c+X.b*Y.e+X.c*Y.f,
    X.d*Y.d, X.d*Y.e+X.e*Y.f, X.f*Y.f⟩

def eval : List Tri → Tri
  | [] => Tri.one
  | X::xs => X.mul (eval xs)

/-- One direct 1-to-3 jump; no intermediate visit to state 2. -/
def direct : List Tri → Nat
  | [] => 0
  | X::xs => X.a * direct xs + X.c * (eval xs).f

/-- One 2-to-3 jump with diagonal state-2 prefix and state-3 suffix. -/
def second : List Tri → Nat
  | [] => 0
  | X::xs => X.d * second xs + X.e * (eval xs).f

/-- Two ordered jumps, 1-to-2 then 2-to-3. -/
def ordered : List Tri → Nat
  | [] => 0
  | X::xs => X.a * ordered xs + X.b * second xs

theorem eval_second (xs : List Tri) : (eval xs).e = second xs := by
  induction xs with
  | nil => rfl
  | cons X xs ih => simp [eval, Tri.mul, second, ih]

theorem eval_c_decomp (xs : List Tri) : (eval xs).c = direct xs + ordered xs := by
  induction xs with
  | nil => rfl
  | cons X xs ih =>
    simp [eval, Tri.mul, direct, ordered, ih, eval_second, Nat.mul_add]
    ac_rfl

def Uni (b c e : Nat) : Tri := ⟨1,b,c,1,e,1⟩

/-- Commutation on the all-loop core is exactly equality of the two cross products. -/
theorem uni_commute_iff (b c e B C E : Nat) :
    (Uni b c e).mul (Uni B C E) = (Uni B C E).mul (Uni b c e) ↔ b*E = B*e := by
  simp [Uni, Tri.mul, Tri.mk.injEq]
  constructor <;> intro h
  · omega
  · exact ⟨Nat.add_comm B b, by omega, Nat.add_comm E e⟩

/-- Under core commutation and vanishing single-letter quadratic contributions,
all cross products vanish. -/
theorem cross_vanish (b e B E : Nat) (hc : b*E = B*e)
    (h : b*e=0) (_H : B*E=0) : b*E=0 := by
  rcases Nat.mul_eq_zero.mp h with hb|he
  · simp [hb]
  · simp [he] at hc
    exact hc

/-- The diagonal-only quadratic cannot be a function of the sum of two counters.
This is the positive finite-difference identity used by the CFP obstruction. -/
theorem same_sum_diagonal_difference (K P T L M : Nat) :
    K*((T+2*P)*(T+2*P)+T*T) + L*(T+2*P)+M*T +
    (K*(T*T+(T+2*P)*(T+2*P))+L*T+M*(T+2*P)) =
    2*(K*((T+P)*(T+P)+(T+P)*(T+P))+L*(T+P)+M*(T+P)) + 4*K*P*P := by
  rw [show 4*K=K+K+K+K by omega]
  simp only [Nat.two_mul, Nat.add_mul, Nat.mul_add]
  simp only [Nat.mul_comm, Nat.mul_left_comm]
  ac_rfl

#print axioms binary_square_dichotomy
#print axioms incompatible_branching
#print axioms eval_second
#print axioms eval_c_decomp
#print axioms uni_commute_iff
#print axioms cross_vanish
#print axioms same_sum_diagonal_difference
end SingularSmall34
