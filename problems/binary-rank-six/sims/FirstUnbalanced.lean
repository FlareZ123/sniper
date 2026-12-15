import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace FirstUnbalanced
-- Scalar bookkeeping for a positive-column residual argument.
theorem deficit_budget
    (d n h l e : Int)
    (hd : 1 ≤ d) (hn : n ≤ 2*d-1)
    (hnl : h+l=n) (hcover : d≤l+e) :
    n*(d-1)+h-e ≤ 2*d*(d-1) := by
  have hm : n*(d-1) ≤ (2*d-1)*(d-1) :=
    Int.mul_le_mul_of_nonneg_right hn (by omega)
  have he : h-e ≤ d-1 := by omega
  have hident : (2*d-1)*(d-1)+(d-1) = 2*d*(d-1) := by
    calc
      (2*d-1)*(d-1)+(d-1) = (2*d-1)*(d-1)+1*(d-1) := by simp
      _ = (2*d-1+1)*(d-1) := by rw [Int.add_mul]
      _ = 2*d*(d-1) := by congr 1 <;> omega
  omega

theorem equality_budget
    (d n h l : Int) (hd : 2 ≤ d) (hn : n ≤ 2*d-1)
    (hnl : h+l=n) (hl : d≤l)
    (hweight : 2*d*(d-1) ≤ n*(d-1)+h) :
    n=2*d-1 ∧ h=d-1 ∧ l=d := by
  have hh : h≤d-1 := by omega
  have hident : (2*d-1)*(d-1)+(d-1) = 2*d*(d-1) := by
    calc
      (2*d-1)*(d-1)+(d-1) = (2*d-1)*(d-1)+1*(d-1) := by simp
      _ = (2*d-1+1)*(d-1) := by rw [Int.add_mul]
      _ = 2*d*(d-1) := by congr 1 <;> omega
  have hm : n*(d-1) ≤ (2*d-1)*(d-1) :=
    Int.mul_le_mul_of_nonneg_right hn (by omega)
  have he : h=d-1 := by omega
  omega

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

def cap (d k a b : Nat) : Nat := choose (d-a-b) (k-a)
def w6 (a b h : Nat) : Nat := h*(2*a+b)
def w8 (a b h : Nat) : Nat := h*(5*a+3*b)

theorem heavy6 :
    ∀ (a : Fin 3) (b : Fin 5) (h : Fin 11),
      0<h.val → h.val≤cap 6 2 a.val b.val → 10<w6 a.val b.val h.val →
      w6 a.val b.val h.val=12 ∧
        ((a.val=0 ∧ b.val=2 ∧ h.val=6) ∨
         (a.val=1 ∧ b.val=1 ∧ h.val=4) ∨
         (a.val=1 ∧ b.val=2 ∧ h.val=3)) := by decide

theorem nonheavy6 :
    ∀ (a : Fin 3) (b : Fin 5) (h : Fin 11),
      0<h.val → h.val≤cap 6 2 a.val b.val → w6 a.val b.val h.val≤10 →
      w6 a.val b.val h.val≤10-2*(a.val-1) := by decide

theorem equality6 :
    ∀ (a : Fin 3) (b : Fin 5) (h : Fin 11),
      0<h.val → h.val≤cap 6 2 a.val b.val →
      w6 a.val b.val h.val=10-2*(a.val-1) → 0<a.val →
      ((a.val=1 ∧ b.val=0 ∧ h.val=5) ∨
       (a.val=1 ∧ b.val=3 ∧ h.val=2) ∨
       (a.val=2 ∧ b.val=4 ∧ h.val=1)) := by decide

theorem heavy8 :
    ∀ (a : Fin 4) (b : Fin 6) (h : Fin 36),
      0<h.val → h.val≤cap 8 3 a.val b.val → 105<w8 a.val b.val h.val →
      w8 a.val b.val h.val≤120 ∧
        ((a.val=0 ∧ b.val=2 ∧ 18≤h.val) ∨
         (a.val=1 ∧ b.val=1 ∧ 14≤h.val) ∨
         (a.val=1 ∧ b.val=2 ∧ h.val=10)) := by decide

theorem strict_deficit8 :
    ∀ (a : Fin 4) (b : Fin 6) (h : Fin 36),
      0<h.val → h.val≤cap 8 3 a.val b.val → 2≤a.val →
      w8 a.val b.val h.val<105-15*(a.val-1) := by decide

theorem equality8_positive :
    ∀ (a : Fin 4) (b : Fin 6) (h : Fin 36),
      0<h.val → h.val≤cap 8 3 a.val b.val → 0<a.val →
      w8 a.val b.val h.val=120 →
      a.val=1 ∧ b.val=1 ∧ h.val=15 := by decide

theorem no_wide_unit8 :
    ∀ (b : Fin 6) (h : Fin 36),
      2≤b.val → 0<h.val → h.val≤cap 8 3 1 b.val →
      w8 1 b.val h.val≠105 := by decide

-- Last k=2 count: full-row pairs, triple-positive columns, pure-negative pairs.
theorem terminal6 (f t s : Nat) (hf : f≤3) (hs : s≤f)
    (hcount : f+t+s=5) (htriple : 0<t → f=1)
    (hbad : f=1 → t≤1) :
    f=3 ∧ t=0 ∧ s=2 := by omega

#print axioms deficit_budget
#print axioms equality_budget
#print axioms heavy6
#print axioms nonheavy6
#print axioms equality6
#print axioms heavy8
#print axioms strict_deficit8
#print axioms equality8_positive
#print axioms no_wide_unit8
#print axioms terminal6

end FirstUnbalanced
