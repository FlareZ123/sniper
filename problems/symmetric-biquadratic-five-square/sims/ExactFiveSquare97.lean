import Std
open Lean.Grind Std
namespace Frame97
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def sumN : (n : Nat) → (Fin n → R) → R
  | 0, _ => 0
  | n+1, f => f 0 + sumN n (fun i => f i.succ)

theorem sum_congr {n : Nat} {f g : Fin n → R} (h : ∀ i, f i = g i) : sumN n f = sumN n g := by
  have : f = g := funext h
  rw [this]

theorem sum_add (n : Nat) (f g : Fin n → R) : sumN n (fun i => f i + g i) = sumN n f + sumN n g := by
  induction n with
  | zero => simp [sumN]; grind
  | succ n ih => simp only [sumN, ih]; grind

theorem sum_sub (n : Nat) (f g : Fin n → R) : sumN n (fun i => f i - g i) = sumN n f - sumN n g := by
  induction n with
  | zero => simp [sumN]; grind
  | succ n ih => simp only [sumN, ih]; grind

theorem sum_mul (n : Nat) (a : R) (f : Fin n → R) : sumN n (fun i => a * f i) = a * sumN n f := by
  induction n with
  | zero => simp [sumN]; grind
  | succ n ih => simp only [sumN, ih]; grind

theorem sum_mul_right (n : Nat) (a : R) (f : Fin n → R) : sumN n (fun i => f i * a) = sumN n f * a := by
  induction n with
  | zero => simp [sumN]; grind
  | succ n ih => simp only [sumN, ih]; grind

theorem sum_zero (n : Nat) : sumN n (fun _ => (0:R)) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumN, ih]; grind

theorem sum_swap (m n : Nat) (f : Fin m → Fin n → R) :
    sumN m (fun i => sumN n (f i)) = sumN n (fun j => sumN m (fun i => f i j)) := by
  induction m with
  | zero => simp [sumN, sum_zero]
  | succ m ih =>
    simp only [sumN, sum_add, ← ih]

theorem sum_nonneg (n : Nat) (f : Fin n → R) (h : ∀ i, 0 ≤ f i) : 0 ≤ sumN n f := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    have h0 := h 0
    have ht := ih (fun i => f i.succ) (fun i => h i.succ)
    simp only [sumN]; grind

theorem sum_eq_zero_terms (n : Nat) (f : Fin n → R) (h : ∀ i, 0 ≤ f i) (hs : sumN n f = 0) : ∀ i, f i = 0 := by
  induction n with
  | zero => intro i; exact Fin.elim0 i
  | succ n ih =>
    have h0 := h 0
    have ht := sum_nonneg n (fun i => f i.succ) (fun i => h i.succ)
    simp only [sumN] at hs
    have hz : f 0 = 0 := by grind
    have htz : sumN n (fun i => f i.succ) = 0 := by grind
    intro i
    refine Fin.cases hz (fun j => ?_) i
    exact ih (fun i => f i.succ) (fun i => h i.succ) htz j

theorem sum_delta (n : Nat) (f : Fin n → R) (j : Fin n) :
    sumN n (fun i => if i = j then f i else 0) = f j := by
  induction n with
  | zero => exact Fin.elim0 j
  | succ n ih =>
    refine Fin.cases ?_ (fun k => ?_) j
    · simp [sumN, Fin.succ_ne_zero, sum_zero]; grind
    · simp [sumN, Fin.succ_ne_zero, Fin.succ_inj, ih]; grind

def V (n : Nat) (R : Type) := Fin n → R

def dot {n : Nat} (v w : V n R) : R := sumN n (fun i => v i * w i)
def vadd {n : Nat} (v w : V n R) : V n R := fun i => v i + w i
def vsub {n : Nat} (v w : V n R) : V n R := fun i => v i - w i
def smul {n : Nat} (a : R) (v : V n R) : V n R := fun i => a * v i
def unit {n : Nat} (j : Fin n) : V n R := fun i => if i = j then 1 else 0

theorem dot_comm {n : Nat} (v w : V n R) : dot v w = dot w v := by
  apply sum_congr; intro i; grind

@[simp] theorem dot_add_l {n : Nat} (u v w : V n R) : dot (vadd u v) w = dot u w + dot v w := by
  unfold dot vadd
  rw [← sum_add]
  apply sum_congr; intro i; grind

@[simp] theorem dot_sub_l {n : Nat} (u v w : V n R) : dot (vsub u v) w = dot u w - dot v w := by
  unfold dot vsub
  rw [← sum_sub]
  apply sum_congr; intro i; grind

@[simp] theorem dot_smul_l {n : Nat} (a : R) (v w : V n R) : dot (smul a v) w = a * dot v w := by
  unfold dot smul
  rw [← sum_mul]
  apply sum_congr; intro i; grind

@[simp] theorem dot_add_r {n : Nat} (u v w : V n R) : dot u (vadd v w) = dot u v + dot u w := by
  rw [dot_comm u, dot_add_l, dot_comm v u, dot_comm w u]
@[simp] theorem dot_sub_r {n : Nat} (u v w : V n R) : dot u (vsub v w) = dot u v - dot u w := by
  rw [dot_comm u, dot_sub_l, dot_comm v u, dot_comm w u]
@[simp] theorem dot_smul_r {n : Nat} (a : R) (v w : V n R) : dot v (smul a w) = a * dot v w := by
  rw [dot_comm v, dot_smul_l, dot_comm w v]

@[simp] theorem dot_unit_l {n : Nat} (j : Fin n) (v : V n R) : dot (unit j) v = v j := by
  unfold dot unit
  rw [← sum_delta n v j]
  apply sum_congr; intro i; split <;> grind
@[simp] theorem dot_unit_r {n : Nat} (j : Fin n) (v : V n R) : dot v (unit j) = v j := by rw [dot_comm, dot_unit_l]

@[simp] theorem dot_unit_unit {n : Nat} (i j : Fin n) : dot (unit (R:=R) i) (unit j) = if i=j then 1 else 0 := by
  rw [dot_unit_l]; rfl

theorem sq_nonneg (x : R) : 0 ≤ x*x := by
  rcases (Std.le_total (a := (0 : R)) (b := x)) with h | h
  · exact OrderedRing.mul_nonneg h h
  · exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos h h

theorem dot_nonneg {n : Nat} (v : V n R) : 0 ≤ dot v v := sum_nonneg n _ (fun i => sq_nonneg (v i))

theorem dot_zero {n : Nat} (v : V n R) (h : dot v v = 0) : ∀ i, v i = 0 := by
  have h' := sum_eq_zero_terms n (fun i => v i * v i) (fun i => sq_nonneg (v i)) h
  intro i; have hi := h' i; grind

-- Dot product with a finite linear combination.
def lin {n k : Nat} (E : Fin k → V n R) (a : Fin k → R) : V n R := fun i => sumN k (fun j => a j * E j i)

theorem dot_lin_l {n k : Nat} (E : Fin k → V n R) (a : Fin k → R) (v : V n R) :
    dot (lin E a) v = sumN k (fun j => a j * dot (E j) v) := by
  unfold dot lin
  calc
    _ = sumN n (fun i => sumN k (fun j => (a j * E j i) * v i)) := by
      apply sum_congr; intro i; rw [sum_mul_right]
    _ = sumN k (fun j => sumN n (fun i => (a j * E j i) * v i)) := sum_swap n k _
    _ = _ := by
      apply sum_congr; intro j; rw [← sum_mul]
      apply sum_congr; intro i; grind

theorem dot_lin_r {n k : Nat} (E : Fin k → V n R) (a : Fin k → R) (v : V n R) :
    dot v (lin E a) = sumN k (fun j => a j * dot v (E j)) := by
  rw [dot_comm, dot_lin_l]
  apply sum_congr; intro j; rw [dot_comm]

def Orth {n k : Nat} (E : Fin k → V n R) : Prop := ∀ i j, dot (E i) (E j) = if i=j then 1 else 0

def proj {n k : Nat} (E : Fin k → V n R) (v : V n R) : V n R := lin E (fun j => dot v (E j))
def res {n k : Nat} (E : Fin k → V n R) (v : V n R) : V n R := vsub v (proj E v)

theorem proj_dot {n k : Nat} (E : Fin k → V n R) (hE : Orth E) (v : V n R) (j : Fin k) :
    dot (proj E v) (E j) = dot v (E j) := by
  unfold proj
  rw [dot_lin_l, ← sum_delta k (fun i => dot v (E i)) j]
  apply sum_congr; intro i; rw [hE i j]; split <;> grind

theorem res_orth {n k : Nat} (E : Fin k → V n R) (hE : Orth E) (v : V n R) (j : Fin k) : dot (res E v) (E j) = 0 := by
  simp [res, proj_dot E hE]; grind

theorem res_norm {n k : Nat} (E : Fin k → V n R) (hE : Orth E) (v : V n R) :
    dot (res E v) (res E v) = dot v v - sumN k (fun j => dot v (E j) * dot v (E j)) := by
  have h1 : dot (res E v) (proj E v) = 0 := by
    unfold proj; rw [dot_lin_r]
    calc
      _ = sumN k (fun _ => (0:R)) := by apply sum_congr; intro i; rw [res_orth E hE]; grind
      _ = 0 := sum_zero k
  have h2 : dot (proj E v) v = sumN k (fun j => dot v (E j) * dot v (E j)) := by
    unfold proj; rw [dot_lin_l]; apply sum_congr; intro i; rw [dot_comm (E i) v]
  calc
    dot (res E v) (res E v) = dot (res E v) v - dot (res E v) (proj E v) := by exact dot_sub_r _ _ _
    _ = dot v v - dot (proj E v) v := by rw [h1]; simp [res]; grind
    _ = _ := by rw [h2]

theorem res_trace {n k : Nat} (E : Fin k → V n R) (hE : Orth E) :
    sumN n (fun i => dot (res E (unit i)) (res E (unit i))) = sumN n (fun _ => (1:R)) - sumN k (fun _ => (1:R)) := by
  calc
    _ = sumN n (fun i => (1:R) - sumN k (fun j => E j i * E j i)) := by
      apply sum_congr; intro i; rw [res_norm E hE]; simp [unit]
    _ = sumN n (fun _ => (1:R)) - sumN n (fun i => sumN k (fun j => E j i * E j i)) := sum_sub n _ _
    _ = sumN n (fun _ => (1:R)) - sumN k (fun j => dot (E j) (E j)) := by rw [sum_swap n k]; rfl
    _ = _ := by
      congr 1; apply sum_congr; intro j; rw [hE j j]; simp

-- A four-frame in five dimensions extends by one vector. The sole extra
-- field property is positive square roots (true over the real numbers).
theorem extend4 (E : Fin 4 → V 5 R) (hE : Orth E)
    (root : ∀ a : R, 0 < a → ∃ t : R, t*t=a) :
    ∃ F : Fin 5 → V 5 R, Orth F ∧ ∀ i : Fin 4, F i.castSucc = E i := by
  have tr := res_trace E hE
  have tr1 : sumN 5 (fun i => dot (res E (unit i)) (res E (unit i))) = 1 := by
    rw [tr]; simp [sumN]; grind
  have ex : ∃ i : Fin 5, 0 < dot (res E (unit i)) (res E (unit i)) := by
    apply Classical.byContradiction
    intro h
    have hz : ∀ i : Fin 5, dot (res E (unit i)) (res E (unit i)) = 0 := by
      intro i
      have hn := dot_nonneg (res E (unit i))
      have hn' : ¬ 0 < dot (res E (unit i)) (res E (unit i)) := fun hi => h ⟨i,hi⟩
      grind
    have hsum : sumN 5 (fun i => dot (res E (unit i)) (res E (unit i))) = sumN 5 (fun _ => (0:R)) := sum_congr hz
    rw [sum_zero] at hsum
    grind
  obtain ⟨i, hi⟩ := ex
  let w := res E (unit i)
  obtain ⟨t, ht⟩ := root (dot w w) hi
  have ht0 : t ≠ 0 := by grind
  let g := smul (1/t) w
  have gnorm : dot g g = 1 := by
    simp [g]; grind
  have gorth (j : Fin 4) : dot g (E j) = 0 := by
    simp [g,w,res_orth E hE]; grind
  let F : Fin 5 → V 5 R := Fin.lastCases g E
  have hcast (j : Fin 4) : F j.castSucc = E j := by simp [F]
  have hlast : F (Fin.last 4) = g := Fin.lastCases_last
  refine ⟨F, ?_, hcast⟩
  intro j l
  refine Fin.lastCases ?_ (fun j' => ?_) j <;> refine Fin.lastCases ?_ (fun l' => ?_) l
  · rw [hlast,gnorm]; rfl
  · rw [hlast,hcast,gorth]
    have hh := Fin.castSucc_lt_last l'
    have h : Fin.last 4 ≠ l'.castSucc := by omega
    rw [ite_eq_right h]
  · rw [hcast,hlast,dot_comm,gorth]
    have hh := Fin.castSucc_lt_last j'
    have h : j'.castSucc ≠ Fin.last 4 := by omega
    rw [ite_eq_right h]
  · rw [hcast,hcast,hE]; congr 1; apply propext; exact Fin.castSucc_inj.symm

theorem parseval5 (E : Fin 5 → V 5 R) (hE : Orth E) (v : V 5 R) :
    dot v v = sumN 5 (fun j => dot v (E j) * dot v (E j)) := by
  have tr := res_trace E hE
  have tr0 : sumN 5 (fun i => dot (res E (unit i)) (res E (unit i))) = 0 := by rw [tr]; grind
  have rzero (i j : Fin 5) : res E (unit i) j = 0 := by
    have hn := sum_eq_zero_terms 5 _ (fun i => dot_nonneg (res E (unit i))) tr0 i
    exact dot_zero _ hn j
  have fixunit (i : Fin 5) : proj E (unit i) = unit i := by
    funext j
    have h := rzero i j
    simp [res,vsub] at h
    grind
  have fixv : proj E v = v := by
    funext i
    have h := congrArg (fun w => dot v w) (fixunit i)
    simp [proj,dot_lin_r,lin] at h ⊢
    rw [← h]
    apply sum_congr; intro j; grind
  have hz : dot (res E v) (res E v) = 0 := by
    simp [res,fixv,vsub,dot]
    rw [← sum_zero 5 (R:=R)]
    apply sum_congr; intro i; grind
  have h := res_norm E hE v
  grind

#print axioms extend4
#print axioms parseval5
end Frame97
open Lean.Grind Std
namespace FiveSquare97
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

theorem sq_nonneg (x : R) : 0 <= x*x := by
  rcases (Std.le_total (a := (0 : R)) (b := x)) with h | h
  · exact OrderedRing.mul_nonneg h h
  · exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos h h

-- Direct coefficient certificate: no rotation of x or y is necessary.
theorem coefficient_obstruction (a b c d p q r s : R)
    (h11 : a*a+c*c+p*p=1) (h12 : a*a+d*d+q*q=1)
    (h21 : b*b+c*c+r*r=1) (h22 : b*b+d*d+s*s=1)
    (hr1 : c*d+p*q=0) (hr2 : c*d+r*s=0)
    (hc1 : a*b+p*r=0) (hc2 : a*b+q*s=0)
    (hm : p*s+q*r=0) : False := by
  have hqr : (q*r)*(q*r) + (c*d)*(c*d) = 0 := by grind
  have hcd : c*d = 0 := by
    have h1 := sq_nonneg (q*r)
    have h2 := sq_nonneg (c*d)
    have he : (c*d)*(c*d)=0 := by grind
    grind
  have hqrz : q*r=0 := by
    have he : (q*r)*(q*r)=0 := by grind
    grind
  have hps : p*s=0 := by grind
  have hab : a*b=0 := by
    have he : (a*b)*(a*b)=0 := by grind
    grind
  have hpq : p*q=0 := by grind
  have hrs : r*s=0 := by grind
  have hpr : p*r=0 := by grind
  have hqs : q*s=0 := by grind
  rcases (show a=0 ∨ b=0 by grind) with ha | hb
  · rcases (show c=0 ∨ d=0 by grind) with hc | hd
    · have hp : p≠0 := by grind
      have hq : q=0 := by grind
      have hr : r=0 := by grind
      have hs : s=0 := by grind
      grind
    · have hq : q≠0 := by grind
      have hp : p=0 := by grind
      have hr : r=0 := by grind
      have hs : s=0 := by grind
      grind
  · rcases (show c=0 ∨ d=0 by grind) with hc | hd
    · have hr : r≠0 := by grind
      have hp : p=0 := by grind
      have hq : q=0 := by grind
      have hs : s=0 := by grind
      grind
    · have hs : s≠0 := by grind
      have hp : p=0 := by grind
      have hq : q=0 := by grind
      have hr : r=0 := by grind
      grind


structure B2 (R : Type) where
  a11 : R
  a12 : R
  a21 : R
  a22 : R

def B2.val (m : B2 R) (x1 x2 y1 y2 : R) : R :=
  m.a11*x1*y1 + m.a12*x1*y2 + m.a21*x2*y1 + m.a22*x2*y2

def Q (u x1 x2 v y1 y2 : R) : R :=
  u*u*(y1*y1+y2*y2) + v*v*(x1*x1+x2*x2) +
  (x1*x1+x2*x2)*(y1*y1+y2*y2)

-- All five putative squares after aligning the four orthogonal coefficient vectors.
def aligned (a b c d e : B2 R) (u x1 x2 v y1 y2 : R) : R :=
  let A := u*y1 + a.val x1 x2 y1 y2
  let B := u*y2 + b.val x1 x2 y1 y2
  let C := v*x1 + c.val x1 x2 y1 y2
  let D := v*x2 + d.val x1 x2 y1 y2
  let E := e.val x1 x2 y1 y2
  A*A+B*B+C*C+D*D+E*E

-- The skew-projection constraints are consequences of the polynomial identity,
-- not added hypotheses. We extract them by evaluation at +/-1.
theorem aligned_impossible (a b c d e : B2 R)
    (H : ∀ u x1 x2 v y1 y2 : R, aligned a b c d e u x1 x2 v y1 y2 = Q u x1 x2 v y1 y2) : False := by
  have ha11 : a.a11=0 := by
    have h := H 1 1 0 0 1 0
    have h' := H (-1) 1 0 0 1 0
    simp [aligned, Q, B2.val] at h h'
    grind
  have ha21 : a.a21=0 := by
    have h := H 1 0 1 0 1 0
    have h' := H (-1) 0 1 0 1 0
    simp [aligned, Q, B2.val] at h h'
    grind
  have hb12 : b.a12=0 := by
    have h := H 1 1 0 0 0 1
    have h' := H (-1) 1 0 0 0 1
    simp [aligned, Q, B2.val] at h h'
    grind
  have hb22 : b.a22=0 := by
    have h := H 1 0 1 0 0 1
    have h' := H (-1) 0 1 0 0 1
    simp [aligned, Q, B2.val] at h h'
    grind
  have ha12 : a.a12= -b.a11 := by
    have h := H 1 1 0 0 1 1
    have h' := H (-1) 1 0 0 1 1
    simp [aligned, Q, B2.val, ha11, hb12] at h h'
    grind
  have ha22 : a.a22= -b.a21 := by
    have h := H 1 0 1 0 1 1
    have h' := H (-1) 0 1 0 1 1
    simp [aligned, Q, B2.val, ha21, hb22] at h h'
    grind
  have hc11 : c.a11=0 := by
    have h := H 0 1 0 1 1 0
    have h' := H 0 1 0 (-1) 1 0
    simp [aligned, Q, B2.val] at h h'
    grind
  have hc12 : c.a12=0 := by
    have h := H 0 1 0 1 0 1
    have h' := H 0 1 0 (-1) 0 1
    simp [aligned, Q, B2.val] at h h'
    grind
  have hd21 : d.a21=0 := by
    have h := H 0 0 1 1 1 0
    have h' := H 0 0 1 (-1) 1 0
    simp [aligned, Q, B2.val] at h h'
    grind
  have hd22 : d.a22=0 := by
    have h := H 0 0 1 1 0 1
    have h' := H 0 0 1 (-1) 0 1
    simp [aligned, Q, B2.val] at h h'
    grind
  have hc21 : c.a21= -d.a11 := by
    have h := H 0 1 1 1 1 0
    have h' := H 0 1 1 (-1) 1 0
    simp [aligned, Q, B2.val, hc11, hd21] at h h'
    grind
  have hc22 : c.a22= -d.a12 := by
    have h := H 0 1 1 1 0 1
    have h' := H 0 1 1 (-1) 0 1
    simp [aligned, Q, B2.val, hc12, hd22] at h h'
    grind
  have reduced (x1 x2 y1 y2 : R) :
      (b.a11*x1+b.a21*x2)*(b.a11*x1+b.a21*x2)*(y1*y1+y2*y2) +
      (d.a11*y1+d.a12*y2)*(d.a11*y1+d.a12*y2)*(x1*x1+x2*x2) +
      e.val x1 x2 y1 y2 * e.val x1 x2 y1 y2 = (x1*x1+x2*x2)*(y1*y1+y2*y2) := by
    have h := H 0 x1 x2 0 y1 y2
    simp [aligned,Q,B2.val,ha11,ha21,hb12,hb22,ha12,ha22,hc11,hc12,hd21,hd22,hc21,hc22] at h
    simp [B2.val]
    grind
  have h11 := reduced 1 0 1 0
  have h12 := reduced 1 0 0 1
  have h21 := reduced 0 1 1 0
  have h22 := reduced 0 1 0 1
  have hr1 := reduced 1 0 1 1
  have hr2 := reduced 0 1 1 1
  have hc1 := reduced 1 1 1 0
  have hc2 := reduced 1 1 0 1
  have hm := reduced 1 1 1 1
  simp [B2.val] at h11 h12 h21 h22 hr1 hr2 hc1 hc2 hm
  apply coefficient_obstruction b.a11 b.a21 d.a11 d.a12 e.a11 e.a12 e.a21 e.a22
  all_goals grind

#print axioms coefficient_obstruction
#print axioms aligned_impossible
end FiveSquare97
open Lean.Grind Std Frame97 FiveSquare97
namespace FullFiveSquare97
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

structure Coeff (R : Type) (n : Nat := 5) where
  h : V n R
  e1 : V n R
  e2 : V n R
  f1 : V n R
  f2 : V n R
  w11 : V n R
  w12 : V n R
  w21 : V n R
  w22 : V n R

def zeroV {n : Nat} : V n R := fun _ => 0
@[simp] theorem dot_zero_l {n : Nat} (v : V n R) : dot zeroV v = 0 := by
  unfold dot zeroV
  calc
    _ = sumN n (fun _ => (0:R)) := by apply sum_congr; intro i; grind
    _ = 0 := sum_zero n
@[simp] theorem dot_zero_r {n : Nat} (v : V n R) : dot v zeroV = 0 := by rw [dot_comm, dot_zero_l]

-- Bilinear polynomial with arbitrary five-component coefficient vectors.
def T {n : Nat} (m : Coeff R n) (u x1 x2 v y1 y2 : R) : V n R :=
  vadd (smul (u*v) m.h) (vadd (smul (u*y1) m.e1) (vadd (smul (u*y2) m.e2)
    (vadd (smul (v*x1) m.f1) (vadd (smul (v*x2) m.f2)
      (vadd (smul (x1*y1) m.w11) (vadd (smul (x1*y2) m.w12)
        (vadd (smul (x2*y1) m.w21) (smul (x2*y2) m.w22))))))))

theorem dotT {n : Nat} (m : Coeff R n) (u x1 x2 v y1 y2 : R) (z : V n R) :
  dot (T m u x1 x2 v y1 y2) z =
  (u*v)*dot m.h z + (u*y1)*dot m.e1 z + (u*y2)*dot m.e2 z +
  (v*x1)*dot m.f1 z + (v*x2)*dot m.f2 z +
  (x1*y1)*dot m.w11 z + (x1*y2)*dot m.w12 z +
  (x2*y1)*dot m.w21 z + (x2*y2)*dot m.w22 z := by
  simp [T]; grind

theorem normal_no_five (m : Coeff R)
    (root : ∀ a : R, 0 < a → ∃ t : R, t*t=a)
    (H : ∀ u x1 x2 v y1 y2 : R, dot (T m u x1 x2 v y1 y2) (T m u x1 x2 v y1 y2) = Q u x1 x2 v y1 y2) : False := by
  have hh : dot m.h m.h = 0 := by
    have h := H 1 0 0 1 0 0
    simp [T,Q] at h; grind
  have hz : m.h = zeroV := by
    funext i; exact dot_zero _ hh i
  have he1 : dot m.e1 m.e1 = 1 := by
    have h := H 1 0 0 0 1 0
    simp [T,Q] at h; grind
  have he2 : dot m.e2 m.e2 = 1 := by
    have h := H 1 0 0 0 0 1
    simp [T,Q] at h; grind
  have hf1 : dot m.f1 m.f1 = 1 := by
    have h := H 0 1 0 1 0 0
    simp [T,Q] at h; grind
  have hf2 : dot m.f2 m.f2 = 1 := by
    have h := H 0 0 1 1 0 0
    simp [T,Q] at h; grind
  have he12 : dot m.e1 m.e2 = 0 := by
    have h := H 1 0 0 0 1 1
    simp [T,Q] at h
    rw [dot_comm m.e2 m.e1] at h
    grind
  have hf12 : dot m.f1 m.f2 = 0 := by
    have h := H 0 1 1 1 0 0
    simp [T,Q] at h
    rw [dot_comm m.f2 m.f1] at h
    grind
  have hef11 : dot m.e1 m.f1 = 0 := by
    have h1 := H 1 1 0 1 1 0
    have h2 := H 1 1 0 (-1) 1 0
    have h3 := H (-1) 1 0 1 1 0
    have h4 := H (-1) 1 0 (-1) 1 0
    simp [T,Q,hz] at h1 h2 h3 h4
    rw [dot_comm m.f1 m.e1] at h1 h2 h3 h4
    grind
  have hef12 : dot m.e1 m.f2 = 0 := by
    have h1 := H 1 0 1 1 1 0
    have h2 := H 1 0 1 (-1) 1 0
    have h3 := H (-1) 0 1 1 1 0
    have h4 := H (-1) 0 1 (-1) 1 0
    simp [T,Q,hz] at h1 h2 h3 h4
    rw [dot_comm m.f2 m.e1] at h1 h2 h3 h4
    grind
  have hef21 : dot m.e2 m.f1 = 0 := by
    have h1 := H 1 1 0 1 0 1
    have h2 := H 1 1 0 (-1) 0 1
    have h3 := H (-1) 1 0 1 0 1
    have h4 := H (-1) 1 0 (-1) 0 1
    simp [T,Q,hz] at h1 h2 h3 h4
    rw [dot_comm m.f1 m.e2] at h1 h2 h3 h4
    grind
  have hef22 : dot m.e2 m.f2 = 0 := by
    have h1 := H 1 0 1 1 0 1
    have h2 := H 1 0 1 (-1) 0 1
    have h3 := H (-1) 0 1 1 0 1
    have h4 := H (-1) 0 1 (-1) 0 1
    simp [T,Q,hz] at h1 h2 h3 h4
    rw [dot_comm m.f2 m.e2] at h1 h2 h3 h4
    grind
  let E : Fin 4 → V 5 R := fun i => if i=0 then m.e1 else if i=1 then m.e2 else if i=2 then m.f1 else m.f2
  have ho : Orth E := by
    intro i j
    rcases (show i=0 ∨ i=1 ∨ i=2 ∨ i=3 by omega) with hi|hi|hi|hi <;>
      rcases (show j=0 ∨ j=1 ∨ j=2 ∨ j=3 by omega) with hj|hj|hj|hj <;>
      subst i <;> subst j <;> simp [E,he1,he2,hf1,hf2,he12,hf12,hef11,hef12,hef21,hef22] <;>
      first | rw [dot_comm]; assumption | grind
  obtain ⟨F,hF,hcast⟩ := extend4 E ho root
  have h0 : F 0 = m.e1 := by exact hcast 0
  have h1 : F 1 = m.e2 := by exact hcast 1
  have h2 : F 2 = m.f1 := by exact hcast 2
  have h3 : F 3 = m.f2 := by exact hcast 3
  let W (j : Fin 5) : B2 R := ⟨dot m.w11 (F j),dot m.w12 (F j),dot m.w21 (F j),dot m.w22 (F j)⟩
  have coord (j : Fin 5) (u x1 x2 v y1 y2 : R) :
      dot (T m u x1 x2 v y1 y2) (F j) =
      (if j=0 then u*y1 else 0) + (if j=1 then u*y2 else 0) +
      (if j=2 then v*x1 else 0) + (if j=3 then v*x2 else 0) + (W j).val x1 x2 y1 y2 := by
    rw [dotT,hz,dot_zero_l,←h0,←h1,←h2,←h3]
    rw [hF 0 j,hF 1 j,hF 2 j,hF 3 j]
    rcases (show j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 by omega) with hj|hj|hj|hj|hj <;>
      subst j <;> simp [W,B2.val,h0,h1,h2,h3] <;> grind
  apply aligned_impossible (W 0) (W 1) (W 2) (W 3) (W 4)
  intro u x1 x2 v y1 y2
  have h := H u x1 x2 v y1 y2
  rw [parseval5 F hF] at h
  simp only [sumN] at h
  -- All five summands are the scalar coordinates in the extended frame.
  have c0 := coord 0 u x1 x2 v y1 y2
  have c1 := coord 1 u x1 x2 v y1 y2
  have c2 := coord 2 u x1 x2 v y1 y2
  have c3 := coord 3 u x1 x2 v y1 y2
  have c4 := coord 4 u x1 x2 v y1 y2
  simp at c0 c1 c2 c3 c4
  change dot (T m u x1 x2 v y1 y2) (F 0)*dot (T m u x1 x2 v y1 y2) (F 0) +
      (dot (T m u x1 x2 v y1 y2) (F 1)*dot (T m u x1 x2 v y1 y2) (F 1) +
      (dot (T m u x1 x2 v y1 y2) (F 2)*dot (T m u x1 x2 v y1 y2) (F 2) +
      (dot (T m u x1 x2 v y1 y2) (F 3)*dot (T m u x1 x2 v y1 y2) (F 3) +
      (dot (T m u x1 x2 v y1 y2) (F 4)*dot (T m u x1 x2 v y1 y2) (F 4) + 0)))) = _ at h
  rw [c0,c1,c2,c3,c4] at h
  unfold aligned
  grind

#print axioms normal_no_five
end FullFiveSquare97
open Lean.Grind Std Frame97 FiveSquare97 FullFiveSquare97
namespace OriginalFiveSquare97
set_option linter.unusedSectionVars false
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def norm3 (x y z : R) : R := x*x+y*y+z*z
def sum3 (x y z : R) : R := x+y+z
def Pstar (x0 x1 x2 y0 y1 y2 : R) : R :=
  (9*norm3 x0 x1 x2*norm3 y0 y1 y2 -
   sum3 x0 x1 x2*sum3 x0 x1 x2*sum3 y0 y1 y2*sum3 y0 y1 y2)/8

def tx0 (a b c u x1 x2 : R) : R := a*u+b*x1+c*x2
def tx1 (a b c u x1 x2 : R) : R := a*u-b*x1+c*x2
def tx2 (a c u x2 : R) : R := a*u-2*c*x2

theorem trans_norm (a b c u x1 x2 : R)
    (ha : 3*a*a=1) (hb : 2*b*b=1) (hc : 6*c*c=1) :
  norm3 (tx0 a b c u x1 x2) (tx1 a b c u x1 x2) (tx2 a c u x2) = u*u+x1*x1+x2*x2 := by
  unfold norm3 tx0 tx1 tx2; grind

theorem trans_sum (a b c u x1 x2 : R) :
  sum3 (tx0 a b c u x1 x2) (tx1 a b c u x1 x2) (tx2 a c u x2) = 3*a*u := by
  unfold sum3 tx0 tx1 tx2; grind

theorem trans_P (a b c u x1 x2 v y1 y2 : R)
    (ha : 3*a*a=1) (hb : 2*b*b=1) (hc : 6*c*c=1) :
  Pstar (tx0 a b c u x1 x2) (tx1 a b c u x1 x2) (tx2 a c u x2)
        (tx0 a b c v y1 y2) (tx1 a b c v y1 y2) (tx2 a c v y2) = 9*Q u x1 x2 v y1 y2/8 := by
  unfold Pstar
  rw [trans_norm a b c u x1 x2 ha hb hc, trans_norm a b c v y1 y2 ha hb hc, trans_sum, trans_sum]
  unfold Q; grind

-- Pull back all nine bilinear coefficients by an explicit linear substitution.
def transform {n : Nat} (m : Coeff R n) (a b c k : R) : Coeff R n where
  h := smul k (T m a a a a a a)
  e1 := smul k (T m a a a b (-b) 0)
  e2 := smul k (T m a a a c c (-2*c))
  f1 := smul k (T m b (-b) 0 a a a)
  f2 := smul k (T m c c (-2*c) a a a)
  w11 := smul k (T m b (-b) 0 b (-b) 0)
  w12 := smul k (T m b (-b) 0 c c (-2*c))
  w21 := smul k (T m c c (-2*c) b (-b) 0)
  w22 := smul k (T m c c (-2*c) c c (-2*c))

theorem transform_eval {n : Nat} (m : Coeff R n) (a b c k u x1 x2 v y1 y2 : R) :
  T (transform m a b c k) u x1 x2 v y1 y2 =
    smul k (T m (tx0 a b c u x1 x2) (tx1 a b c u x1 x2) (tx2 a c u x2)
      (tx0 a b c v y1 y2) (tx1 a b c v y1 y2) (tx2 a c v y2)) := by
  funext i
  simp [transform,T,vadd,smul,tx0,tx1,tx2]
  grind

theorem roots (root : ∀ a : R, 0 < a → ∃ t : R, t*t=a) :
    ∃ a b c k : R, 3*a*a=1 ∧ 2*b*b=1 ∧ 6*c*c=1 ∧ 9*k*k=8 := by
  obtain ⟨a,ha⟩ := root (1/3) (by grind)
  obtain ⟨b,hb⟩ := root (1/2) (by grind)
  obtain ⟨c,hc⟩ := root (1/6) (by grind)
  obtain ⟨k,hk⟩ := root (8/9) (by grind)
  exact ⟨a,b,c,k,by grind,by grind,by grind,by grind⟩

-- Exact original monic counterexample; every five-tuple of arbitrary
-- real bilinear forms is represented by the nine coefficient vectors.
theorem monic_no_five (root : ∀ a : R, 0 < a → ∃ t : R, t*t=a) :
  ¬ ∃ m : Coeff R 5, ∀ x0 x1 x2 y0 y1 y2 : R,
    dot (T m x0 x1 x2 y0 y1 y2) (T m x0 x1 x2 y0 y1 y2) = Pstar x0 x1 x2 y0 y1 y2 := by
  intro h
  obtain ⟨m,H⟩ := h
  obtain ⟨a,b,c,k,ha,hb,hc,hk⟩ := roots root
  apply normal_no_five (transform m a b c k) root
  intro u x1 x2 v y1 y2
  rw [transform_eval, dot_smul_l, dot_smul_r, H, trans_P a b c u x1 x2 v y1 y2 ha hb hc]
  grind

-- Positivity is an identity of sums and products of squares, with no
-- square-root premise at all.
def diff3 (x y z : R) : R := (x-y)*(x-y)+(x-z)*(x-z)+(y-z)*(y-z)
theorem diff3_nonneg (x y z : R) : 0 ≤ diff3 x y z := by
  have h1 := Frame97.sq_nonneg (x-y)
  have h2 := Frame97.sq_nonneg (x-z)
  have h3 := Frame97.sq_nonneg (y-z)
  unfold diff3; grind

theorem norm3_nonneg (x y z : R) : 0 ≤ norm3 x y z := by
  have h1 := Frame97.sq_nonneg x
  have h2 := Frame97.sq_nonneg y
  have h3 := Frame97.sq_nonneg z
  unfold norm3; grind

theorem monic_psd (x0 x1 x2 y0 y1 y2 : R) : 0 ≤ Pstar x0 x1 x2 y0 y1 y2 := by
  have h : 8*Pstar x0 x1 x2 y0 y1 y2 =
      diff3 x0 x1 x2*(3*norm3 y0 y1 y2) +
      sum3 x0 x1 x2*sum3 x0 x1 x2*diff3 y0 y1 y2 := by
    unfold Pstar diff3 norm3 sum3; grind
  have hx := diff3_nonneg x0 x1 x2
  have hy := diff3_nonneg y0 y1 y2
  have hs := Frame97.sq_nonneg (sum3 x0 x1 x2)
  have hn := norm3_nonneg y0 y1 y2
  have h3n : 0 ≤ 3*norm3 y0 y1 y2 := by grind
  have hp := OrderedRing.mul_nonneg hx h3n
  have hq := OrderedRing.mul_nonneg hs hy
  grind

-- Independent permutation invariance, represented by injective maps
-- on Fin 3 (equivalently all six permutations of the three coordinates).
theorem perm_norm_sum (x : Fin 3 → R) (s : Fin 3 → Fin 3)
    (inj : ∀ i j, s i = s j → i=j) :
    norm3 (x (s 0)) (x (s 1)) (x (s 2)) = norm3 (x 0) (x 1) (x 2) ∧
    sum3 (x (s 0)) (x (s 1)) (x (s 2)) = sum3 (x 0) (x 1) (x 2) := by
  have h01 : s 0 ≠ s 1 := by intro h; have z := inj 0 1 h; omega
  have h02 : s 0 ≠ s 2 := by intro h; have z := inj 0 2 h; omega
  have h12 : s 1 ≠ s 2 := by intro h; have z := inj 1 2 h; omega
  rcases (show s 0=0 ∨ s 0=1 ∨ s 0=2 by omega) with h0|h0|h0 <;>
    rcases (show s 1=0 ∨ s 1=1 ∨ s 1=2 by omega) with h1|h1|h1 <;>
    rcases (show s 2=0 ∨ s 2=1 ∨ s 2=2 by omega) with h2|h2|h2 <;>
    simp only [h0,h1,h2] at h01 h02 h12 ⊢ <;> simp [norm3,sum3] at * <;> grind

theorem monic_symmetry (x y : Fin 3 → R) (s t : Fin 3 → Fin 3)
    (hs : ∀ i j, s i = s j → i=j) (ht : ∀ i j, t i = t j → i=j) :
    Pstar (x (s 0)) (x (s 1)) (x (s 2)) (y (t 0)) (y (t 1)) (y (t 2)) =
    Pstar (x 0) (x 1) (x 2) (y 0) (y 1) (y 2) := by
  obtain ⟨hn,hsum⟩ := perm_norm_sum x s hs
  obtain ⟨hn',hsum'⟩ := perm_norm_sum y t ht
  unfold Pstar; rw [hn,hn',hsum,hsum']

-- Explicit six-square upper bound for the same polynomial, not just a
-- nearby form. The inverse coordinate substitution is evaluated directly.
def sixNormal : Coeff R 6 where
  h := zeroV
  e1 := unit 0
  e2 := unit 1
  f1 := unit 2
  f2 := unit 3
  w11 := unit 4
  w12 := unit 5
  w21 := smul (-1) (unit 5)
  w22 := unit 4

theorem six_normal (u x1 x2 v y1 y2 : R) :
  dot (T (sixNormal (R:=R)) u x1 x2 v y1 y2) (T sixNormal u x1 x2 v y1 y2) = Q u x1 x2 v y1 y2 := by
  simp [T,sixNormal,Q,unit,dot,zeroV,smul,vadd,sumN]
  grind

def ix0 (a x0 x1 x2 : R) : R := a*(x0+x1+x2)
def ix1 (b x0 x1 : R) : R := b*(x0-x1)
def ix2 (c x0 x1 x2 : R) : R := c*(x0+x1-2*x2)

def inverseTransform {n : Nat} (m : Coeff R n) (a b c k : R) : Coeff R n where
  h := smul k (T m a b c a b c)
  e1 := smul k (T m a b c a (-b) c)
  e2 := smul k (T m a b c a 0 (-2*c))
  f1 := smul k (T m a (-b) c a b c)
  f2 := smul k (T m a 0 (-2*c) a b c)
  w11 := smul k (T m a (-b) c a (-b) c)
  w12 := smul k (T m a (-b) c a 0 (-2*c))
  w21 := smul k (T m a 0 (-2*c) a (-b) c)
  w22 := smul k (T m a 0 (-2*c) a 0 (-2*c))

theorem inverse_eval {n : Nat} (m : Coeff R n) (a b c k x0 x1 x2 y0 y1 y2 : R) :
    T (inverseTransform m a b c k) x0 x1 x2 y0 y1 y2 =
    smul k (T m (ix0 a x0 x1 x2) (ix1 b x0 x1) (ix2 c x0 x1 x2)
      (ix0 a y0 y1 y2) (ix1 b y0 y1) (ix2 c y0 y1 y2)) := by
  funext i; simp [T,inverseTransform,ix0,ix1,ix2,smul,vadd]; grind

theorem inverse_norm (a b c x0 x1 x2 : R)
    (ha : 3*a*a=1) (hb : 2*b*b=1) (hc : 6*c*c=1) :
    (ix0 a x0 x1 x2)*(ix0 a x0 x1 x2) + (ix1 b x0 x1)*(ix1 b x0 x1) +
    (ix2 c x0 x1 x2)*(ix2 c x0 x1 x2) = norm3 x0 x1 x2 := by
  unfold ix0 ix1 ix2 norm3; grind

theorem inverse_P (a b c x0 x1 x2 y0 y1 y2 : R)
    (ha : 3*a*a=1) (hb : 2*b*b=1) (hc : 6*c*c=1) :
    9*Q (ix0 a x0 x1 x2) (ix1 b x0 x1) (ix2 c x0 x1 x2)
      (ix0 a y0 y1 y2) (ix1 b y0 y1) (ix2 c y0 y1 y2)/8 = Pstar x0 x1 x2 y0 y1 y2 := by
  have hx := inverse_norm a b c x0 x1 x2 ha hb hc
  have hy := inverse_norm a b c y0 y1 y2 ha hb hc
  have hsx : 3*(ix0 a x0 x1 x2)*(ix0 a x0 x1 x2) = sum3 x0 x1 x2*sum3 x0 x1 x2 := by unfold ix0 sum3; grind
  have hsy : 3*(ix0 a y0 y1 y2)*(ix0 a y0 y1 y2) = sum3 y0 y1 y2*sum3 y0 y1 y2 := by unfold ix0 sum3; grind
  unfold Pstar Q; grind

theorem monic_six (root : ∀ a : R, 0 < a → ∃ t : R, t*t=a) :
  ∃ m : Coeff R 6, ∀ x0 x1 x2 y0 y1 y2 : R,
    dot (T m x0 x1 x2 y0 y1 y2) (T m x0 x1 x2 y0 y1 y2) = Pstar x0 x1 x2 y0 y1 y2 := by
  obtain ⟨a,b,c,k,ha,hb,hc,hk⟩ := roots root
  obtain ⟨l,hl⟩ := root (9/8) (by grind)
  refine ⟨inverseTransform sixNormal a b c l, ?_⟩
  intro x0 x1 x2 y0 y1 y2
  rw [inverse_eval, dot_smul_l, dot_smul_r, six_normal]
  have he := inverse_P a b c x0 x1 x2 y0 y1 y2 ha hb hc
  grind

-- The diagonal coefficient of every X_i^2 Y_j^2 is 1, expressed as
-- evaluation on every pair of standard unit inputs.
theorem monic_diagonal (i j : Fin 3) :
    Pstar ((unit (R:=R) i) 0) ((unit i) 1) ((unit i) 2)
          ((unit j) 0) ((unit j) 1) ((unit j) 2) = 1 := by
  rcases (show i=0 ∨ i=1 ∨ i=2 by omega) with hi|hi|hi <;>
    rcases (show j=0 ∨ j=1 ∨ j=2 by omega) with hj|hj|hj <;>
    subst i <;> subst j <;> simp [Pstar,norm3,sum3,unit] <;> grind

#print axioms monic_six
#print axioms monic_diagonal
#print axioms monic_no_five
#print axioms monic_psd
#print axioms monic_symmetry
end OriginalFiveSquare97
