import Std

namespace RankEightIndependent24

def sumFin : {n : Nat} -> (Fin n -> Int) -> Int
  | 0, _ => 0
  | n+1, f => f 0 + sumFin (fun i : Fin n => f i.succ)

theorem sumFin_le {n : Nat} {f g : Fin n -> Int}
    (h : forall i, f i <= g i) : sumFin f <= sumFin g := by
  induction n with
  | zero => simp [sumFin]
  | succ n ih =>
    simp only [sumFin]
    apply Int.add_le_add
    · exact h 0
    · apply ih
      intro i
      exact h i.succ

theorem sumFin_add {n : Nat} (f g : Fin n -> Int) :
    sumFin (fun i => f i + g i) = sumFin f + sumFin g := by
  induction n with
  | zero => simp [sumFin]
  | succ n ih =>
    simp only [sumFin]
    rw [ih]
    omega

theorem sumFin_mul_left {n : Nat} (d : Int) (f : Fin n -> Int) :
    d * sumFin f = sumFin (fun i => d * f i) := by
  induction n with
  | zero => simp [sumFin]
  | succ n ih =>
    simp only [sumFin]
    rw [Int.mul_add, ih]

theorem exact_dual_bound {n : Nat}
    (W x c u : Fin n -> Int) (D R : Int)
    (hx0 : forall i, 0 <= x i)
    (hx1 : forall i, x i <= 1)
    (hu : forall i, 0 <= u i)
    (hcoef : forall i, D * W i <= c i + u i)
    (hrows : sumFin (fun i => c i * x i) <= R) :
    D * sumFin (fun i => W i * x i) <= R + sumFin u := by
  have hterm : forall i, D * (W i * x i) <= c i * x i + u i := by
    intro i
    calc
      D * (W i * x i) = (D * W i) * x i := by rw [Int.mul_assoc]
      _ <= (c i + u i) * x i := Int.mul_le_mul_of_nonneg_right (hcoef i) (hx0 i)
      _ = c i * x i + u i * x i := Int.add_mul _ _ _
      _ <= c i * x i + u i := by
        have hu1 : u i * x i <= u i := by
          calc
            u i * x i <= u i * 1 := Int.mul_le_mul_of_nonneg_left (hx1 i) (hu i)
            _ = u i := Int.mul_one _
        omega
  calc
    D * sumFin (fun i => W i * x i)
        = sumFin (fun i => D * (W i * x i)) := sumFin_mul_left D (fun i => W i * x i)
    _ <= sumFin (fun i => c i * x i + u i) := sumFin_le hterm
    _ = sumFin (fun i => c i * x i) + sumFin u := sumFin_add _ _
    _ <= R + sumFin u := by omega

theorem pair_deadline_local (s l a b h k ap bp : Nat)
    (ha : ap <= a)
    (hab : ap + bp <= k + h)
    (hh : h <= a + b - l)
    (hs : a + h <= s)
    (_hk : k <= l) :
    2 * ap + bp <= s + k := by omega

#print axioms exact_dual_bound
#print axioms pair_deadline_local

end RankEightIndependent24
