import Std

/- All-order polynomial-cone arithmetic. R can be Z[X], and nn can mean
   coefficientwise nonnegative. No total order on R is assumed. -/
namespace Weighted2Tree135
open Lean.Grind
variable {R : Type} [CommRing R]

structure Cone (R : Type) [CommRing R] where
  nn : R → Prop
  zero : nn 0
  one : nn 1
  add : ∀ {a b}, nn a → nn b → nn (a+b)
  mul : ∀ {a b}, nn a → nn b → nn (a*b)

variable (K : Cone R) (x : R)

def pc (x : R) : Nat → R × R
  | 0 => (1,1)
  | n+1 => let (p,c) := pc x n; (1+x*c,p+x*c)
def p (x : R) (n : Nat) : R := (pc x n).1
def c (x : R) (n : Nat) : R := (pc x n).2
@[simp] theorem p_zero : p x 0 = 1 := rfl
@[simp] theorem c_zero : c x 0 = 1 := rfl
@[simp] theorem p_succ (n : Nat) : p x (n+1) = 1+x*c x n := by
  simp [p,c,pc]
@[simp] theorem c_succ (n : Nat) : c x (n+1) = p x n+x*c x n := by
  simp [p,c,pc]

def delta (f : Nat → R) (n : Nat) := f (n+1)-f n
def Rec (x : R) (f : Nat → R) : Prop := ∀ n,
  delta f (n+2) = x*(delta f (n+1)+delta f n)

theorem rec_p : Rec x (p x) := by
  intro n
  simp only [delta, p_succ, c_succ]
  grind

theorem rec_c : Rec x (c x) := by
  intro n
  simp only [delta, p_succ, c_succ]
  grind

theorem rec_shift {f : Nat → R} (h : Rec x f) (s : Nat) :
    Rec x (fun n => f (s+n)) := by
  intro n
  have h' := h (s+n)
  simpa only [delta, Nat.add_assoc] using h'

theorem rec_const (a : R) : Rec x (fun _ => a) := by
  intro n; simp only [delta]; grind

theorem rec_add {f g : Nat → R} (h : Rec x f) (hg : Rec x g) :
    Rec x (fun n => f n+g n) := by
  intro n
  have hf := h n; have hh := hg n
  simp only [delta] at *
  grind

theorem rec_sub {f g : Nat → R} (h : Rec x f) (hg : Rec x g) :
    Rec x (fun n => f n-g n) := by
  intro n
  have hf := h n; have hh := hg n
  simp only [delta] at *
  grind

theorem rec_lmul {f : Nat → R} (h : Rec x f) (a : R) :
    Rec x (fun n => a*f n) := by
  intro n
  have hf := h n
  simp only [delta] at *
  grind

theorem rec_rmul {f : Nat → R} (h : Rec x f) (a : R) :
    Rec x (fun n => f n*a) := by
  intro n
  have hf := h n
  simp only [delta] at *
  grind

theorem nonneg_rec {f : Nat → R} (hx : K.nn x) (h : Rec x f)
    (h0 : K.nn (f 0)) (h1 : K.nn (delta f 0)) (h2 : K.nn (delta f 1)) :
    ∀ n, K.nn (f n) := by
  have hd : ∀ n, K.nn (delta f n) ∧ K.nn (delta f (n+1)) := by
    intro n
    induction n with
    | zero => exact ⟨h1,h2⟩
    | succ n ih =>
      refine ⟨ih.2,?_⟩
      change K.nn (delta f (n+2))
      rw [h n]
      exact K.mul hx (K.add ih.2 ih.1)
  intro n
  induction n with
  | zero => exact h0
  | succ n ih =>
    have he : f (n+1) = f n+delta f n := by unfold delta; grind
    rw [he]
    exact K.add ih (hd n).1

def di (D : Nat → Nat → R) (i j : Nat) := D (i+1) j-D i j
def dj (D : Nat → Nat → R) (i j : Nat) := D i (j+1)-D i j

theorem nonneg_grid {D : Nat → Nat → R} (hx : K.nn x)
    (ri : ∀ j, Rec x (fun i => D i j)) (rj : ∀ i, Rec x (D i))
    (h00 : K.nn (D 0 0))
    (h10 : K.nn (di D 0 0)) (h20 : K.nn (di D 1 0))
    (h01 : K.nn (dj D 0 0)) (h02 : K.nn (dj D 0 1))
    (h11 : K.nn (dj (di D) 0 0)) (h12 : K.nn (dj (di D) 0 1))
    (h21 : K.nn (dj (di D) 1 0)) (h22 : K.nn (dj (di D) 1 1)) :
    ∀ i j, K.nn (D i j) := by
  have rdi (i : Nat) : Rec x (di D i) := rec_sub x (rj (i+1)) (rj i)
  have b0 : ∀ j, K.nn (D 0 j) := nonneg_rec K x hx (rj 0) h00 h01 h02
  have b1 : ∀ j, K.nn (di D 0 j) := nonneg_rec K x hx (rdi 0) h10 h11 h12
  have b2 : ∀ j, K.nn (di D 1 j) := nonneg_rec K x hx (rdi 1) h20 h21 h22
  intro i j
  exact nonneg_rec K x hx (ri j) (b0 j) (b1 j) (b2 j) i

-- The five differences from the graph transfer inequalities.
def D1 (x : R) (i j : Nat) := c x i*c x j-c x (i+j)
def D2 (x : R) (i j : Nat) := p x i*p x j+x*c x i*c x j-c x (i+j+1)
def D3 (x : R) (i j : Nat) := p x i*c x j+c x i*p x j+x*c x i*c x j-c x (i+j+1)-c x (i+j)
def D4 (x : R) (i j : Nat) := p x i+x*c x i*p x j+x*p x i*c x j+x*x*c x i*c x j-c x (i+j+2)
def D5 (x : R) (i j : Nat) := p x i+p x j+x*c x i*p x j+x*p x i*c x j+x*(1+x)*c x i*c x j-c x (i+j+2)-c x (i+j+1)

-- A small tactic for closure of Rec under affine combinations. Each application
-- of rec_lmul/rec_rmul must leave a genuinely variable-dependent function.
syntax "rec_solve" : tactic
macro_rules
  | `(tactic| rec_solve) => `(tactic|
    first
    | exact rec_p _
    | exact rec_c _
    | exact rec_shift _ (rec_p _) _
    | exact rec_shift _ (rec_c _) _
    | exact rec_const _ _
    | (apply rec_add <;> rec_solve)
    | (apply rec_sub <;> rec_solve)
    | (apply rec_lmul <;> rec_solve)
    | (apply rec_rmul <;> rec_solve))

-- Canonicalize the variable-dependent shift to s+n for the closure lemma.
theorem d1i (j : Nat) : Rec x (fun i => D1 x i j) := by
  simp only [D1, Nat.add_comm _ j]
  rec_solve

theorem d1j (i : Nat) : Rec x (D1 x i) := by
  unfold D1
  rec_solve

theorem d2i (j : Nat) : Rec x (fun i => D2 x i j) := by
  unfold D2
  simp only [show ∀ i : Nat, i+j+1=j+1+i by omega]
  rec_solve

theorem d2j (i : Nat) : Rec x (D2 x i) := by
  unfold D2
  simp only [show ∀ j : Nat, i+j+1=i+1+j by omega]
  rec_solve

theorem d3i (j : Nat) : Rec x (fun i => D3 x i j) := by
  unfold D3
  simp only [show ∀ i : Nat, i+j=j+i by omega, show ∀ i : Nat, j+i+1=j+1+i by omega]
  rec_solve

theorem d3j (i : Nat) : Rec x (D3 x i) := by
  unfold D3
  simp only [show ∀ j : Nat, i+j+1=i+1+j by omega]
  rec_solve

theorem d4i (j : Nat) : Rec x (fun i => D4 x i j) := by
  unfold D4
  simp only [show ∀ i : Nat, i+j+2=j+2+i by omega]
  rec_solve

theorem d4j (i : Nat) : Rec x (D4 x i) := by
  unfold D4
  simp only [show ∀ j : Nat, i+j+2=i+2+j by omega]
  rec_solve

theorem d5i (j : Nat) : Rec x (fun i => D5 x i j) := by
  unfold D5
  simp only [show ∀ i : Nat, i+j+2=j+2+i by omega, show ∀ i : Nat, i+j+1=j+1+i by omega]
  rec_solve

theorem d5j (i : Nat) : Rec x (D5 x i) := by
  unfold D5
  simp only [show ∀ j : Nat, i+j+2=i+2+j by omega, show ∀ j : Nat, i+j+1=i+1+j by omega]
  rec_solve


-- All base corners, differences and mixed differences of the five grids.
set_option linter.unusedSimpArgs false

theorem D1_nonneg (hx : K.nn x) : ∀ i j, K.nn (D1 x i j) := by
  have two : K.nn (2:R) := by
    have he : (2:R) = 1+1 := by grind
    rw [he]; exact K.add K.one K.one
  apply nonneg_grid K x hx (d1i x) (d1j x)
  · have he : D1 x 0 0 = 0 := by
      simp only [D1, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.zero
  · have he : di (D1 x) 0 0 = 0 := by
      simp only [D1, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.zero
  · have he : di (D1 x) 1 0 = 0 := by
      simp only [D1, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.zero
  · have he : dj (D1 x) 0 0 = 0 := by
      simp only [D1, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.zero
  · have he : dj (D1 x) 0 1 = 0 := by
      simp only [D1, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.zero
  · have he : dj (di (D1 x)) 0 0 = 0 := by
      simp only [D1, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.zero
  · have he : dj (di (D1 x)) 0 1 = x := by
      simp only [D1, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact hx
  · have he : dj (di (D1 x)) 1 0 = x := by
      simp only [D1, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact hx
  · have he : dj (di (D1 x)) 1 1 = 2*x*x := by
      simp only [D1, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.mul (K.mul two hx) hx
theorem D2_nonneg (hx : K.nn x) : ∀ i j, K.nn (D2 x i j) := by
  apply nonneg_grid K x hx (d2i x) (d2j x)
  · have he : D2 x 0 0 = 0 := by
      simp only [D2, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.zero
  · have he : di (D2 x) 0 0 = 0 := by
      simp only [D2, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.zero
  · have he : di (D2 x) 1 0 = 0 := by
      simp only [D2, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.zero
  · have he : dj (D2 x) 0 0 = 0 := by
      simp only [D2, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.zero
  · have he : dj (D2 x) 0 1 = 0 := by
      simp only [D2, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.zero
  · have he : dj (di (D2 x)) 0 0 = x := by
      simp only [D2, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact hx
  · have he : dj (di (D2 x)) 0 1 = x*x := by
      simp only [D2, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.mul hx hx
  · have he : dj (di (D2 x)) 1 0 = x*x := by
      simp only [D2, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.mul hx hx
  · have he : dj (di (D2 x)) 1 1 = x*x*(x+1) := by
      simp only [D2, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.mul (K.mul hx hx) (K.add hx K.one)
theorem D3_nonneg (hx : K.nn x) : ∀ i j, K.nn (D3 x i j) := by
  have two : K.nn (2:R) := by
    have he : (2:R) = 1+1 := by grind
    rw [he]; exact K.add K.one K.one
  apply nonneg_grid K x hx (d3i x) (d3j x)
  · have he : D3 x 0 0 = 0 := by
      simp only [D3, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.zero
  · have he : di (D3 x) 0 0 = 0 := by
      simp only [D3, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.zero
  · have he : di (D3 x) 1 0 = 0 := by
      simp only [D3, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.zero
  · have he : dj (D3 x) 0 0 = 0 := by
      simp only [D3, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.zero
  · have he : dj (D3 x) 0 1 = 0 := by
      simp only [D3, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.zero
  · have he : dj (di (D3 x)) 0 0 = x := by
      simp only [D3, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact hx
  · have he : dj (di (D3 x)) 0 1 = x*(x+1) := by
      simp only [D3, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.mul hx (K.add hx K.one)
  · have he : dj (di (D3 x)) 1 0 = x*(x+1) := by
      simp only [D3, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.mul hx (K.add hx K.one)
  · have he : dj (di (D3 x)) 1 1 = x*x*(x+2) := by
      simp only [D3, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.mul (K.mul hx hx) (K.add hx two)
theorem D4_nonneg (hx : K.nn x) : ∀ i j, K.nn (D4 x i j) := by
  have two : K.nn (2:R) := by
    have he : (2:R) = 1+1 := by grind
    rw [he]; exact K.add K.one K.one
  apply nonneg_grid K x hx (d4i x) (d4j x)
  · have he : D4 x 0 0 = 0 := by
      simp only [D4, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.zero
  · have he : di (D4 x) 0 0 = x := by
      simp only [D4, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact hx
  · have he : di (D4 x) 1 0 = x*x := by
      simp only [D4, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.mul hx hx
  · have he : dj (D4 x) 0 0 = 0 := by
      simp only [D4, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.zero
  · have he : dj (D4 x) 0 1 = 0 := by
      simp only [D4, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.zero
  · have he : dj (di (D4 x)) 0 0 = x*x := by
      simp only [D4, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.mul hx hx
  · have he : dj (di (D4 x)) 0 1 = x*x*(x+1) := by
      simp only [D4, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.mul (K.mul hx hx) (K.add hx K.one)
  · have he : dj (di (D4 x)) 1 0 = x*x*(x+1) := by
      simp only [D4, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.mul (K.mul hx hx) (K.add hx K.one)
  · have he : dj (di (D4 x)) 1 1 = x*x*x*(x+2) := by
      simp only [D4, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.mul (K.mul (K.mul hx hx) hx) (K.add hx two)
theorem D5_nonneg (hx : K.nn x) : ∀ i j, K.nn (D5 x i j) := by
  have two : K.nn (2:R) := by
    have he : (2:R) = 1+1 := by grind
    rw [he]; exact K.add K.one K.one
  have three : K.nn (3:R) := by
    have he : (3:R) = 1+2 := by grind
    rw [he]; exact K.add K.one two
  apply nonneg_grid K x hx (d5i x) (d5j x)
  · have he : D5 x 0 0 = 0 := by
      simp only [D5, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.zero
  · have he : di (D5 x) 0 0 = 0 := by
      simp only [D5, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.zero
  · have he : di (D5 x) 1 0 = 0 := by
      simp only [D5, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.zero
  · have he : dj (D5 x) 0 0 = 0 := by
      simp only [D5, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.zero
  · have he : dj (D5 x) 0 1 = 0 := by
      simp only [D5, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.zero
  · have he : dj (di (D5 x)) 0 0 = x := by
      simp only [D5, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact hx
  · have he : dj (di (D5 x)) 0 1 = 2*x*x := by
      simp only [D5, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.mul (K.mul two hx) hx
  · have he : dj (di (D5 x)) 1 0 = 2*x*x := by
      simp only [D5, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.mul (K.mul two hx) hx
  · have he : dj (di (D5 x)) 1 1 = x*x*(3*x+1) := by
      simp only [D5, di, dj, p_succ, c_succ, p_zero, c_zero, Nat.reduceAdd]
      grind
    rw [he]; exact K.mul (K.mul hx hx) (K.add (K.mul three hx) K.one)

-- Algebraic cone transfer: m is a coefficientwise meet, or any admissible
-- lower bound on both weights satisfying the final slack constraint.
theorem nn_eq {u v : R} (e : u=v) (h : K.nn v) : K.nn u := by rw [e]; exact h

theorem transfer (A B C P Q w v z m : R)
    (hc : K.nn (C-Q))
    (ha : K.nn (A+x*C-P-x*Q))
    (hb : K.nn (B+x*C-P-x*Q))
    (hs : K.nn (A+B+x*C-P-(1+x)*Q))
    (hm : K.nn m) (hw : K.nn (w-m)) (hv : K.nn (v-m))
    (hz : K.nn (z-x*(w+v-m))) :
    K.nn (w*A+v*B+z*C-P*(w+v)-(Q-P)*m-Q*z) := by
  refine nn_eq K ?_ (K.add (K.add (K.mul hm hs) (K.mul hw ha))
    (K.add (K.mul hv hb) (K.mul hz hc)))
  grind

-- All required cone comparisons for a graph-derived signature.
structure Good (K : Cone R) (x P Q A B C : R) : Prop where
  a1 : K.nn (A-1)
  b1 : K.nn (B-1)
  ca : K.nn (C-A)
  cb : K.nn (C-B)
  hc : K.nn (C-Q)
  ha : K.nn (A+x*C-P-x*Q)
  hb : K.nn (B+x*C-P-x*Q)
  hs : K.nn (A+B+x*C-P-(1+x)*Q)

structure Comp (K : Cone R) (P Q : R) : Prop where
  p1 : K.nn (P-1)
  qp : K.nn (Q-P)

theorem comp_p (hx : K.nn x) : ∀ i, Comp K (p x i) (c x i) := by
  intro i
  induction i with
  | zero =>
    constructor <;> simp only [p_zero,c_zero]
    all_goals exact nn_eq K (by grind) K.zero
  | succ i ih =>
    have hp : K.nn (p x i) := nn_eq K (by grind) (K.add K.one ih.p1)
    have hq : K.nn (c x i) := nn_eq K (by grind) (K.add hp ih.qp)
    constructor
    · rw [p_succ]
      exact nn_eq K (by grind) (K.mul hx hq)
    · rw [p_succ,c_succ]
      exact nn_eq K (by grind) ih.p1

theorem add_ge {a b d : R} (h1 : K.nn (a-b)) (h2 : K.nn (b-d)) : K.nn (a-d) :=
  nn_eq K (by grind) (K.add h1 h2)

theorem comp_nonneg {P Q : R} (h : Comp K P Q) : K.nn P ∧ K.nn Q := by
  have hp : K.nn P := nn_eq K (by grind) (K.add K.one h.p1)
  exact ⟨hp, nn_eq K (by grind) (K.add hp h.qp)⟩

theorem good_nonneg {P Q A B C : R} (h : Good K x P Q A B C) :
    K.nn A ∧ K.nn B ∧ K.nn C := by
  have ha : K.nn A := nn_eq K (by grind) (K.add K.one h.a1)
  have hb : K.nn B := nn_eq K (by grind) (K.add K.one h.b1)
  exact ⟨ha,hb,nn_eq K (by grind) (K.add ha h.ca)⟩

-- A one-sided cost: the middle weight is zero. This supplies both the
-- parallel single-root and triangle both-root lower bounds.
theorem one_side {P Q A B C w z : R} (g : Good K x P Q A B C)
    (hw : K.nn w) (hz : K.nn (z-x*w)) : K.nn (w*A+z*C-P*w-Q*z) := by
  have hh := transfer K x A B C P Q w 0 z 0 g.hc g.ha g.hb g.hs K.zero
      (nn_eq K (by grind) hw) (nn_eq K (by grind) K.zero) (nn_eq K (by grind) hz)
  exact nn_eq K (by grind) hh

theorem swap_good {P Q A B C : R} (g : Good K x P Q A B C) : Good K x P Q B A C :=
  ⟨g.b1,g.a1,g.cb,g.ca,g.hc,g.hb,g.ha,nn_eq K (by grind) g.hs⟩

-- For the parallel total, the actual coefficientwise meet m of a,b has
-- the three properties below. The final cancellation is the new step.
theorem parallel_total {P Q p0 q0 A B C a b d m : R} (hx : K.nn x)
    (g : Good K x P Q A B C) (h : Good K x p0 q0 a b d)
    (cp : Comp K P Q)
    (hm : K.nn m) (hma : K.nn (a-m)) (hmb : K.nn (b-m))
    (hmax : K.nn (d-(a+b-m))) (hlow : K.nn (m-p0+x*(d-q0))) :
    K.nn (A*a+B*b+x*C*d-(P*q0+Q*p0+x*Q*q0)) := by
  have ht := transfer K x A B C P Q a b (x*d) m g.hc g.ha g.hb g.hs hm hma hmb
      (nn_eq K (by grind) (K.mul hx hmax))
  have h2 := K.add (K.mul (comp_nonneg K cp).1 h.hs) (K.mul cp.qp hlow)
  exact nn_eq K (by grind) (K.add ht h2)

-- Universal parallel C and A+xC inequalities.
theorem parallel_both {P Q p0 q0 A B C a b d : R}
    (g : Good K x P Q A B C) (h : Good K x p0 q0 a b d)
    (cp : Comp K P Q) : K.nn (C*d-Q*q0) := by
  exact nn_eq K (by grind) (K.add (K.mul g.hc (good_nonneg K x h).2.2)
    (K.mul (comp_nonneg K cp).2 h.hc))

theorem parallel_one {P Q p0 q0 A B C a b d : R} (hx : K.nn x)
    (g : Good K x P Q A B C) (h : Good K x p0 q0 a b d) (cp : Comp K P Q) :
    K.nn (A*a+x*C*d-(P*p0+x*Q*q0)) := by
  have h1 := one_side K x g (z:=x*d) (good_nonneg K x h).1 (nn_eq K (by grind) (K.mul hx h.ca))
  have h2 := K.add (K.mul (comp_nonneg K cp).1 h.ha) (K.mul (K.mul hx cp.qp) h.hc)
  exact nn_eq K (by grind) (K.add h1 h2)

-- Universal triangle C, A+xC, and A+B+xC inequalities.
theorem triangle_both {P Q p0 q0 A B C a b d : R} (hx : K.nn x)
    (g : Good K x P Q A B C) (h : Good K x p0 q0 a b d) (cp : Comp K P Q) :
    K.nn (A*b+x*C*d-(P*p0+x*Q*q0)) := by
  have h1 := one_side K x g (z:=x*d) (good_nonneg K x h).2.1 (nn_eq K (by grind) (K.mul hx h.cb))
  have h2 := K.add (K.mul (comp_nonneg K cp).1 h.hb) (K.mul (K.mul hx cp.qp) h.hc)
  exact nn_eq K (by grind) (K.add h1 h2)

theorem triangle_one {P Q p0 q0 A B C a b d : R} (hx : K.nn x)
    (g : Good K x P Q A B C) (h : Good K x p0 q0 a b d) (cp : Comp K P Q) :
    K.nn (A+x*C*a+x*(A*b+x*C*d)-(P+x*Q*p0+x*P*q0+x*x*Q*q0)) := by
  have h1 := one_side K x g (z:=x*(a+x*d)) (K.add K.one (K.mul hx (good_nonneg K x h).2.1))
      (nn_eq K (by grind) (K.mul hx (K.add h.a1 (K.mul hx h.cb))))
  have h2 := transfer K x a b d p0 q0 (x*Q) (x*P) (x*x*Q) (x*P)
      h.hc h.ha h.hb h.hs (K.mul hx (comp_nonneg K cp).1)
      (nn_eq K (by grind) (K.mul hx cp.qp)) (nn_eq K (by grind) K.zero)
      (nn_eq K (by grind) K.zero)
  exact nn_eq K (by grind) (K.add h1 h2)

theorem triangle_total {P Q p0 q0 A B C a b d : R} (hx : K.nn x)
    (g : Good K x P Q A B C) (h : Good K x p0 q0 a b d) (cp : Comp K P Q) :
    K.nn (A+b+x*C*a+x*B*d+x*(A*b+x*C*d)-
      (P+p0+x*Q*p0+x*P*q0+x*(1+x)*Q*q0)) := by
  have h1 := transfer K x A B C P Q (1+x*b) (x*d) (x*(a+x*d)) (x*b)
    g.hc g.ha g.hb g.hs (K.mul hx (good_nonneg K x h).2.1)
    (nn_eq K (by grind) K.one) (nn_eq K (by grind) (K.mul hx h.cb))
    (nn_eq K (by grind) (K.mul hx h.a1))
  have h2 := transfer K x a b d p0 q0 (x*Q) (1+x*Q) (x*(P+x*Q)) (x*Q)
    h.hc h.ha h.hb h.hs (K.mul hx (comp_nonneg K cp).2)
    (nn_eq K (by grind) K.zero) (nn_eq K (by grind) K.one)
    (nn_eq K (by grind) (K.mul hx cp.p1))
  exact nn_eq K (by grind) (K.add h1 h2)

#print axioms transfer
#print axioms parallel_total
#print axioms parallel_both
#print axioms parallel_one
#print axioms triangle_both
#print axioms triangle_one
#print axioms triangle_total
#print axioms D1_nonneg
#print axioms D2_nonneg
#print axioms D3_nonneg
#print axioms D4_nonneg
#print axioms D5_nonneg
-- A meet supplies the three properties of coefficientwise minimum.
structure Meet (K : Cone R) where
  inf : R → R → R
  left : ∀ a b, K.nn (a-inf a b)
  right : ∀ a b, K.nn (b-inf a b)
  greatest : ∀ {a b k}, K.nn (a-k) → K.nn (b-k) → K.nn (inf a b-k)

theorem parallel_good (M : Meet K) (hx : K.nn x) (i j : Nat)
    {A B C a b d : R} (g : Good K x (p x i) (c x i) A B C)
    (h : Good K x (p x j) (c x j) a b d) :
    Good K x (p x (i+j)) (c x (i+j)) (A*a) (B*b) (C*d) := by
  have gn := good_nonneg K x g
  have hn := good_nonneg K x h
  have cp := comp_p K x hx i
  have m0 : K.nn (M.inf a b) := nn_eq K (by grind)
    (M.greatest (a:=a) (b:=b) (k:=0) (nn_eq K (by grind) hn.1) (nn_eq K (by grind) hn.2.1))
  have mx : K.nn (d-(a+b-M.inf a b)) := nn_eq K (by grind)
    (M.greatest (a:=a) (b:=b) (k:=a+b-d) (nn_eq K (by grind) h.cb) (nn_eq K (by grind) h.ca))
  have ml : K.nn (M.inf a b-p x j+x*(d-c x j)) := nn_eq K (by grind)
    (M.greatest (a:=a) (b:=b) (k:=p x j-x*(d-c x j)) (nn_eq K (by grind) h.ha) (nn_eq K (by grind) h.hb))
  constructor
  · exact nn_eq K (by grind) (K.add (K.mul g.a1 hn.1) h.a1)
  · exact nn_eq K (by grind) (K.add (K.mul g.b1 hn.2.1) h.b1)
  · exact nn_eq K (by grind) (K.add (K.mul g.ca hn.2.2) (K.mul gn.1 h.ca))
  · exact nn_eq K (by grind) (K.add (K.mul g.cb hn.2.2) (K.mul gn.2.1 h.cb))
  · exact add_ge K (parallel_both K x g h cp) (D1_nonneg K x hx i j)
  · have hh := D2_nonneg K x hx i j
    simp only [D2,c_succ] at hh
    exact nn_eq K (by grind) (K.add (parallel_one K x hx g h cp) hh)
  · have hh := D2_nonneg K x hx i j
    simp only [D2,c_succ] at hh
    exact nn_eq K (by grind) (K.add (parallel_one K x hx (swap_good K x g) (swap_good K x h) cp) hh)
  · have hh := D3_nonneg K x hx i j
    simp only [D3,c_succ] at hh
    exact nn_eq K (by grind) (K.add (parallel_total K x hx g h cp m0 (M.left a b) (M.right a b) mx ml) hh)

theorem triangle_good (hx : K.nn x) (i j : Nat)
    {A B C a b d : R} (g : Good K x (p x i) (c x i) A B C)
    (h : Good K x (p x j) (c x j) a b d) :
    Good K x (p x (i+j+1)) (c x (i+j+1)) (A+x*C*a) (b+x*B*d) (A*b+x*C*d) := by
  have gn := good_nonneg K x g
  have hn := good_nonneg K x h
  have cp := comp_p K x hx i
  constructor
  · exact nn_eq K (by grind) (K.add g.a1 (K.mul (K.mul hx gn.2.2) hn.1))
  · exact nn_eq K (by grind) (K.add h.b1 (K.mul (K.mul hx gn.2.1) hn.2.2))
  · exact nn_eq K (by grind) (K.add (K.mul gn.1 h.b1) (K.mul (K.mul hx gn.2.2) h.ca))
  · exact nn_eq K (by grind) (K.add (K.mul hn.2.1 g.a1) (K.mul (K.mul hx hn.2.2) g.cb))
  · exact add_ge K (triangle_both K x hx g h cp) (D2_nonneg K x hx i j)
  · have hh := D4_nonneg K x hx i j
    change K.nn (p x i+x*c x i*p x j+x*p x i*c x j+x*x*c x i*c x j-c x ((i+j+1)+1)) at hh
    rw [c_succ x (i+j+1)] at hh
    exact nn_eq K (by grind) (K.add (triangle_one K x hx g h cp) hh)
  · have hh := D4_nonneg K x hx j i
    change K.nn (p x j+x*c x j*p x i+x*p x j*c x i+x*x*c x j*c x i-c x ((j+i+1)+1)) at hh
    rw [Nat.add_comm j i,c_succ x (i+j+1)] at hh
    exact nn_eq K (by grind) (K.add (triangle_one K x hx (swap_good K x h) (swap_good K x g) (comp_p K x hx j)) hh)
  · have hh := D5_nonneg K x hx i j
    change K.nn (p x i+p x j+x*c x i*p x j+x*p x i*c x j+x*(1+x)*c x i*c x j-c x ((i+j+1)+1)-c x (i+j+1)) at hh
    rw [c_succ x (i+j+1)] at hh
    exact nn_eq K (by grind) (K.add (triangle_total K x hx g h cp) hh)

-- Rooted 2-tree expressions, with oriented endpoint signatures.
inductive Expr where
  | edge
  | par (l r : Expr)
  | tri (l r : Expr)

def Expr.order : Expr → Nat
  | .edge => 0
  | .par l r => l.order+r.order
  | .tri l r => l.order+r.order+1

def Expr.sig (x : R) : Expr → R × R × R
  | .edge => (1,1,1)
  | .par l r => let (A,B,C) := l.sig x; let (a,b,d) := r.sig x; (A*a,B*b,C*d)
  | .tri l r => let (A,B,C) := l.sig x; let (a,b,d) := r.sig x; (A+x*C*a,b+x*B*d,A*b+x*C*d)

theorem all_good (M : Meet K) (hx : K.nn x) (e : Expr) :
    Good K x (p x e.order) (c x e.order) (e.sig x).1 (e.sig x).2.1 (e.sig x).2.2 := by
  induction e with
  | edge =>
    simp only [Expr.order,Expr.sig,p_zero,c_zero]
    constructor <;> exact nn_eq K (by grind) K.zero
  | par l r hl hr =>
    exact parallel_good K x M hx l.order r.order hl hr
  | tri l r hl hr =>
    exact triangle_good K x hx l.order r.order hl hr

#print axioms parallel_good
#print axioms triangle_good
#print axioms all_good

-- Root-free connected sets and the complete generating series.
def Expr.avoid (x : R) : Expr → R
  | .edge => 0
  | .par l r => l.avoid x+r.avoid x
  | .tri l r => l.avoid x+r.avoid x+x*(l.sig x).2.1*(r.sig x).1

def Expr.poly (x : R) (e : Expr) : R :=
  e.avoid x+x*((e.sig x).1+(e.sig x).2.1)+x*x*(e.sig x).2.2

def Expr.rev : Expr → Expr
  | .edge => .edge
  | .par l r => .par l.rev r.rev
  | .tri l r => .tri r.rev l.rev

@[simp] theorem rev_order (e : Expr) : e.rev.order=e.order := by
  induction e with
  | edge => rfl
  | par l r hl hr => simp only [Expr.rev,Expr.order,hl,hr]
  | tri l r hl hr => simp only [Expr.rev,Expr.order,hl,hr]; omega

@[simp] theorem rev_sig (e : Expr) : e.rev.sig x=((e.sig x).2.1,(e.sig x).1,(e.sig x).2.2) := by
  induction e with
  | edge => rfl
  | par l r hl hr => simp only [Expr.rev,Expr.sig,hl,hr]
  | tri l r hl hr =>
    simp only [Expr.rev,Expr.sig,hl,hr,Prod.mk.injEq]
    constructor
    · grind
    · constructor <;> grind

@[simp] theorem rev_avoid (e : Expr) : e.rev.avoid x=e.avoid x := by
  induction e with
  | edge => rfl
  | par l r hl hr => simp only [Expr.rev,Expr.avoid,hl,hr]
  | tri l r hl hr => simp only [Expr.rev,Expr.avoid,hl,hr,rev_sig]; grind

@[simp] theorem rev_poly (e : Expr) : e.rev.poly x=e.poly x := by
  simp only [Expr.poly,rev_avoid,rev_sig]; grind

theorem par_assoc_poly (l r o : Expr) :
    (Expr.par (Expr.par l r) o).poly x=(Expr.par l (Expr.par r o)).poly x := by
  simp only [Expr.poly,Expr.avoid,Expr.sig]; grind

theorem par_comm_poly (l r : Expr) : (Expr.par l r).poly x=(Expr.par r l).poly x := by
  simp only [Expr.poly,Expr.avoid,Expr.sig]; grind

theorem par_assoc_comm_poly (l r o : Expr) :
    (Expr.par (Expr.par l r) o).poly x=(Expr.par r (Expr.par l o)).poly x := by
  simp only [Expr.poly,Expr.avoid,Expr.sig]; grind

@[simp] theorem par_edge_poly (l : Expr) : (Expr.par l .edge).poly x=l.poly x := by
  simp only [Expr.poly,Expr.avoid,Expr.sig]; grind

-- Reroot the triangle u,v,w from uv to uw, or from uv to wv.
-- All three attached expressions remain in place; only orientations change.
theorem reroot_left (l r o : Expr) :
    (Expr.par (Expr.tri l r) o).poly x=(Expr.par l (Expr.tri o r.rev)).poly x := by
  simp only [Expr.poly,Expr.avoid,Expr.sig,rev_sig,rev_avoid]
  grind

theorem reroot_right (l r o : Expr) :
    (Expr.par (Expr.tri l r) o).poly x=(Expr.par r (Expr.tri l.rev o)).poly x := by
  simp only [Expr.poly,Expr.avoid,Expr.sig,rev_sig,rev_avoid]
  grind

theorem order_zero_sig (e : Expr) (h : e.order=0) : e.sig x=(1,1,1) ∧ e.avoid x=0 := by
  induction e with
  | edge => exact ⟨rfl,rfl⟩
  | par l r hl hr =>
    simp only [Expr.order] at h
    have hl0 := hl (by omega)
    have hr0 := hr (by omega)
    simp only [Expr.sig,Expr.avoid,hl0.1,hr0.1,hl0.2,hr0.2]
    constructor <;> grind
  | tri l r hl hr => simp only [Expr.order] at h; omega

-- Peel one last-added vertex by recursively moving the outside to the
-- chosen root. The conclusion only asserts total-polynomial equality;
-- no unwarranted equality of differently rooted signatures is required.
theorem peel (e : Expr) (he : 0<e.order) (o : Expr) :
    ∃ h : Expr, h.order+1=e.order+o.order ∧
      (Expr.par e o).poly x=(Expr.par h (Expr.tri .edge .edge)).poly x := by
  induction e generalizing o with
  | edge => simp only [Expr.order] at he; omega
  | par l r hl hr =>
    simp only [Expr.order] at he
    by_cases h : 0<l.order
    · obtain ⟨t,ht,eq⟩ := hl h (.par r o)
      refine ⟨t,?_,?_⟩
      · simp only [Expr.order] at ht ⊢; omega
      · exact (par_assoc_poly x l r o).trans eq
    · obtain ⟨t,ht,eq⟩ := hr (by omega) (.par l o)
      refine ⟨t,?_,?_⟩
      · simp only [Expr.order] at ht ⊢; omega
      · exact (par_assoc_comm_poly x l r o).trans eq
  | tri l r hl hr =>
    by_cases h : 0<l.order
    · obtain ⟨t,ht,eq⟩ := hl h (.tri o r.rev)
      refine ⟨t,?_,?_⟩
      · simp only [Expr.order,rev_order] at ht ⊢; omega
      · exact (reroot_left x l r o).trans eq
    · by_cases h' : 0<r.order
      · obtain ⟨t,ht,eq⟩ := hr h' (.tri l.rev o)
        refine ⟨t,?_,?_⟩
        · simp only [Expr.order,rev_order] at ht ⊢; omega
        · exact (reroot_right x l r o).trans eq
      · have hl0 := order_zero_sig x l (by omega)
        have hr0 := order_zero_sig x r (by omega)
        refine ⟨o,?_,?_⟩
        · simp only [Expr.order]; omega
        · simp only [Expr.poly,Expr.avoid,Expr.sig,hl0.1,hr0.1,hl0.2,hr0.2]; grind

theorem leaf_increment (e : Expr) :
    (Expr.par e (Expr.tri .edge .edge)).poly x =
      e.poly x+x+x*x*((e.sig x).1+(e.sig x).2.1+x*(e.sig x).2.2) := by
  simp only [Expr.poly,Expr.avoid,Expr.sig]; grind

def minPoly (x : R) : Nat → R
  | 0 => 2*x+x*x
  | r+1 => minPoly x r+x+x*x*(c x r+c x (r+1))

theorem poly_lower (M : Meet K) (hx : K.nn x) (r : Nat) :
    ∀ e : Expr, e.order=r → K.nn (e.poly x-minPoly x r) := by
  induction r with
  | zero =>
    intro e he
    have h := order_zero_sig x e he
    simp only [Expr.poly,minPoly,h.1,h.2]
    exact nn_eq K (by grind) K.zero
  | succ r ih =>
    intro e he
    obtain ⟨t,ht,eq⟩ := peel x e (by omega) .edge
    simp only [Expr.order] at ht
    have htr : t.order=r := by omega
    have htgood := all_good K x M hx t
    rw [htr] at htgood
    have hcone : K.nn ((t.sig x).1+(t.sig x).2.1+x*(t.sig x).2.2-(c x r+c x (r+1))) := by
      rw [c_succ]
      exact nn_eq K (by grind) htgood.hs
    simp only [par_edge_poly,leaf_increment] at eq
    rw [eq,minPoly]
    exact nn_eq K (by grind) (K.add (ih t htr) (K.mul (K.mul hx hx) hcone))

-- The endpoint-rooted path-square expression (left endpoint newest).
def pathExpr : Nat → Expr
  | 0 => .edge
  | r+1 => .tri .edge (pathExpr r).rev

@[simp] theorem path_order (r : Nat) : (pathExpr r).order=r := by
  induction r with
  | zero => rfl
  | succ r ih => simp only [pathExpr,Expr.order,rev_order,ih]; omega

@[simp] theorem path_sig (r : Nat) : (pathExpr r).sig x=(p x r,c x r,c x r) := by
  induction r with
  | zero => rfl
  | succ r ih =>
    simp only [pathExpr,Expr.sig,rev_sig,ih,p_succ,c_succ,Prod.mk.injEq]
    constructor
    · grind
    · constructor <;> grind

theorem path_poly (r : Nat) : (pathExpr r).poly x=minPoly x r := by
  induction r with
  | zero => simp only [pathExpr,Expr.poly,Expr.avoid,Expr.sig,minPoly]; grind
  | succ r ih =>
    simp only [Expr.poly,path_sig] at ih
    simp only [pathExpr,Expr.poly,Expr.avoid,Expr.sig,rev_sig,rev_avoid,path_sig,minPoly,c_succ]
    grind

#print axioms peel
#print axioms poly_lower
#print axioms path_poly

end Weighted2Tree135

namespace Series135
open Lean.Grind

structure Series where
  coeff : Nat → Int

@[ext] theorem ext {f g : Series} (h : ∀ n, f.coeff n = g.coeff n) : f=g := by
  cases f; cases g; congr; funext n; exact h n

def constant (a : Int) : Series := ⟨fun n => if n=0 then a else 0⟩
def plus (f g : Series) : Series := ⟨fun n => f.coeff n+g.coeff n⟩
def neg (f : Series) : Series := ⟨fun n => -f.coeff n⟩
def sub (f g : Series) : Series := ⟨fun n => f.coeff n-g.coeff n⟩
def scalar (a : Int) (f : Series) : Series := ⟨fun n => a*f.coeff n⟩
def tail (f : Series) : Series := ⟨fun n => f.coeff (n+1)⟩

def conv (f g : Series) (n : Nat) : Int := match n with
  | 0 => f.coeff 0*g.coeff 0
  | n+1 => f.coeff 0*g.coeff (n+1)+conv (tail f) g n

def times (f g : Series) : Series := ⟨conv f g⟩

@[simp] theorem const_zero (a : Int) : (constant a).coeff 0=a := rfl
@[simp] theorem const_succ (a : Int) (n : Nat) : (constant a).coeff (n+1)=0 := by simp [constant]
@[simp] theorem plus_coeff (f g : Series) (n : Nat) : (plus f g).coeff n=f.coeff n+g.coeff n := rfl
@[simp] theorem neg_coeff (f : Series) (n : Nat) : (neg f).coeff n= -f.coeff n := rfl
@[simp] theorem sub_coeff (f g : Series) (n : Nat) : (sub f g).coeff n=f.coeff n-g.coeff n := rfl
@[simp] theorem scalar_coeff (a : Int) (f : Series) (n : Nat) : (scalar a f).coeff n=a*f.coeff n := rfl
@[simp] theorem tail_coeff (f : Series) (n : Nat) : (tail f).coeff n=f.coeff (n+1) := rfl
@[simp] theorem times_zero (f g : Series) : (times f g).coeff 0=f.coeff 0*g.coeff 0 := rfl
@[simp] theorem times_succ (f g : Series) (n : Nat) : (times f g).coeff (n+1)=f.coeff 0*g.coeff (n+1)+(times (tail f) g).coeff n := rfl

theorem tail_plus (f g : Series) : tail (plus f g)=plus (tail f) (tail g) := rfl
theorem tail_scalar (a : Int) (f : Series) : tail (scalar a f)=scalar a (tail f) := rfl
theorem tail_times (f g : Series) : tail (times f g)=plus (scalar (f.coeff 0) (tail g)) (times (tail f) g) := rfl

theorem times_succ_right (f g : Series) (n : Nat) :
    (times f g).coeff (n+1)=f.coeff (n+1)*g.coeff 0+(times f (tail g)).coeff n := by
  induction n generalizing f g with
  | zero => simp only [times_succ,times_zero,tail_coeff]; grind
  | succ n ih =>
    simp only [times_succ f g, times_succ f (tail g), tail_coeff]
    rw [ih (tail f) g]
    simp only [tail_coeff]
    grind

theorem times_comm (f g : Series) : times f g=times g f := by
  apply ext
  intro n
  induction n generalizing f g with
  | zero => simp only [times_zero]; grind
  | succ n ih =>
    rw [times_succ f g, times_succ_right g f, ih (tail f) g]
    grind

theorem times_plus (f g h : Series) : times f (plus g h)=plus (times f g) (times f h) := by
  apply ext
  intro n
  induction n generalizing f g h with
  | zero => simp only [times_zero,plus_coeff]; grind
  | succ n ih =>
    simp only [times_succ,plus_coeff,ih]
    grind

theorem plus_times (f g h : Series) : times (plus f g) h=plus (times f h) (times g h) := by
  rw [times_comm (plus f g) h,times_plus,times_comm h f,times_comm h g]

theorem times_scalar (a : Int) (f g : Series) : times f (scalar a g)=scalar a (times f g) := by
  apply ext; intro n
  induction n generalizing f g with
  | zero => simp only [times_zero,scalar_coeff]; grind
  | succ n ih => simp only [times_succ,scalar_coeff,ih]; grind

theorem scalar_times (a : Int) (f g : Series) : times (scalar a f) g=scalar a (times f g) := by
  rw [times_comm (scalar a f) g,times_scalar,times_comm g f]

theorem times_assoc (f g h : Series) : times (times f g) h=times f (times g h) := by
  apply ext; intro n
  induction n generalizing f g h with
  | zero => simp only [times_zero]; grind
  | succ n ih =>
    rw [times_succ (times f g) h,times_succ f (times g h),tail_times,plus_times,scalar_times]
    simp only [times_zero,plus_coeff,scalar_coeff,times_succ]
    rw [ih (tail f) g h]
    grind

theorem constant_times (a : Int) (f : Series) : times (constant a) f=scalar a f := by
  apply ext; intro n
  induction n generalizing a f with
  | zero => simp only [times_zero,const_zero,scalar_coeff]
  | succ n ih =>
    rw [times_succ]
    have he : tail (constant a)=constant 0 := by
      apply ext; intro k; simp only [tail_coeff,const_succ]; cases k <;> simp
    rw [he,ih 0 f]
    simp only [const_zero,scalar_coeff]
    grind

-- All operations and ring structure for integer formal series.
instance : Add Series := ⟨plus⟩
instance : Mul Series := ⟨times⟩
instance : Neg Series := ⟨neg⟩
instance : Sub Series := ⟨sub⟩
instance : NatCast Series := ⟨fun n => constant (Int.ofNat n)⟩
instance : IntCast Series := ⟨constant⟩
instance (n : Nat) : OfNat Series n := ⟨constant (Int.ofNat n)⟩
instance : SMul Nat Series := ⟨fun n f => scalar (Int.ofNat n) f⟩
instance : SMul Int Series := ⟨scalar⟩
def pow (f : Series) : Nat → Series
  | 0 => constant 1
  | n+1 => times (pow f n) f
instance : HPow Series Nat Series := ⟨pow⟩

instance : CommRing Series where
  add_zero f := by apply ext; intro n; change (plus f (constant 0)).coeff n=f.coeff n; cases n <;> simp
  add_comm f g := by apply ext; intro n; change f.coeff n+g.coeff n=g.coeff n+f.coeff n; omega
  add_assoc f g h := by apply ext; intro n; change (f.coeff n+g.coeff n)+h.coeff n=f.coeff n+(g.coeff n+h.coeff n); omega
  mul_assoc := times_assoc
  mul_comm := times_comm
  mul_one f := by change times f (constant 1)=f; rw [times_comm,constant_times]; apply ext; intro n; simp
  one_mul f := by change times (constant 1) f=f; rw [constant_times]; apply ext; intro n; simp
  left_distrib := times_plus
  right_distrib := plus_times
  zero_mul f := by change times (constant 0) f=constant 0; rw [constant_times]; apply ext; intro n; cases n <;> simp
  mul_zero f := by change times f (constant 0)=constant 0; rw [times_comm,constant_times]; apply ext; intro n; cases n <;> simp
  pow_zero f := rfl
  pow_succ f n := rfl
  ofNat_succ n := by change constant (Int.ofNat (n+1))=plus (constant (Int.ofNat n)) (constant 1); apply ext; intro k; cases k <;> simp <;> omega
  nsmul_eq_natCast_mul n f := by change scalar (Int.ofNat n) f=times (constant (Int.ofNat n)) f; exact (constant_times _ _).symm
  neg_add_cancel f := by change plus (neg f) f=constant 0; apply ext; intro n; cases n <;> simp <;> omega
  sub_eq_add_neg f g := by change sub f g=plus f (neg g); apply ext; intro n; simp only [sub_coeff,plus_coeff,neg_coeff]; omega
  neg_zsmul a f := by change scalar (-a) f=neg (scalar a f); apply ext; intro n; simp only [scalar_coeff,neg_coeff]; grind
  intCast_neg a := by change constant (-a)=neg (constant a); apply ext; intro n; cases n <;> simp

-- x is the single degree-one monomial.
def X : Series := ⟨fun n => if n=1 then 1 else 0⟩
def nn (f : Series) : Prop := ∀ n, 0≤f.coeff n

theorem nn_times {f g : Series} (hf : nn f) (hg : nn g) : nn (times f g) := by
  intro n
  induction n generalizing f g with
  | zero => simp only [times_zero]; exact Int.mul_nonneg (hf 0) (hg 0)
  | succ n ih =>
    rw [times_succ]
    exact Int.add_nonneg (Int.mul_nonneg (hf 0) (hg (n+1))) (ih (fun k => hf (k+1)) hg)

-- The defining recursion is exactly the ordinary finite convolution.
theorem conv_sum (f g : Series) (n : Nat) :
    conv f g n = ((List.range (n+1)).map (fun k => f.coeff k*g.coeff (n-k))).sum := by
  induction n generalizing f with
  | zero => simp [conv]
  | succ n ih =>
    rw [conv,List.range_succ_eq_map]
    simp only [List.map_cons,List.sum_cons,List.map_map,Nat.sub_zero]
    rw [ih (tail f)]
    simp only [tail_coeff,Function.comp_def,Nat.succ_eq_add_one,Nat.add_sub_add_right]

def coeffMin (f g : Series) : Series := ⟨fun n => if f.coeff n≤g.coeff n then f.coeff n else g.coeff n⟩

def cone : Weighted2Tree135.Cone Series where
  nn := nn
  zero := by intro n; change 0≤(constant 0).coeff n; cases n <;> simp
  one := by intro n; change 0≤(constant 1).coeff n; cases n <;> simp
  add := by intro f g hf hg n; change 0≤f.coeff n+g.coeff n; exact Int.add_nonneg (hf n) (hg n)
  mul := nn_times

def meet : Weighted2Tree135.Meet cone where
  inf := coeffMin
  left := by intro f g n; change 0≤f.coeff n-(coeffMin f g).coeff n; unfold coeffMin; simp only; split <;> omega
  right := by intro f g n; change 0≤g.coeff n-(coeffMin f g).coeff n; unfold coeffMin; simp only; split <;> omega
  greatest := by
    intro f g k hf hg n
    change 0≤(coeffMin f g).coeff n-k.coeff n
    have h1 : 0≤f.coeff n-k.coeff n := hf n
    have h2 : 0≤g.coeff n-k.coeff n := hg n
    unfold coeffMin; simp only; split <;> omega

theorem X_nonneg : cone.nn X := by
  intro n; change 0≤(if n=1 then 1 else 0 : Int); split <;> omega

-- This quantifies over every rooted expression, every internal order, and
-- every coefficient, not merely evaluations at particular positive x.
theorem coefficientwise_min (e : Weighted2Tree135.Expr) (k : Nat) :
    ((Weighted2Tree135.pathExpr e.order).poly X).coeff k ≤ (e.poly X).coeff k := by
  have h := Weighted2Tree135.poly_lower cone X meet X_nonneg e.order e rfl
  rw [← Weighted2Tree135.path_poly X e.order] at h
  have hk : 0≤(e.poly X).coeff k-((Weighted2Tree135.pathExpr e.order).poly X).coeff k := h k
  omega

#print axioms conv_sum
#print axioms coefficientwise_min

end Series135
