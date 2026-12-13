import Std.Tactic

namespace UniformEquivariant78

def inside (l u x : Int) : Nat := if l <= x /\ x <= u then 1 else 0

def count (l u x : Int) : Nat -> Nat
  | 0 => 0
  | n+1 => inside l u x + count l u (x+1) n

theorem count_right (l u x : Int) (n : Nat) :
    count l u x (n+1) = count l u x n + inside l u (x+(n:Int)) := by
  induction n generalizing x with
  | zero => simp [count]
  | succ n ih =>
    change inside l u x + count l u (x+1) (n+1) = inside l u x + count l u (x+1) n + inside l u (x+((n+1:Nat):Int))
    rw [ih (x+1)]
    have he : x + 1 + (n:Int) = x + ((n+1:Nat):Int) := by omega
    rw [he]
    omega

theorem left_if_right (l m L R : Int)
    (hr : L <= R) (hc : m <= L+R)
    (h : l <= R+1 /\ R+1 <= m-l) :
    l <= L /\ L <= m-l := by omega

theorem endpoint_indicator (l m L R : Int)
    (hr : L <= R) (hc : m <= L+R) :
    inside l (m-l) (R+1) <= inside l (m-l) L := by
  unfold inside
  split <;> rename_i h
  next => simp [left_if_right l m L R hr hc h]
  next => omega

theorem central_window_shift (l m L : Int) (n : Nat)
    (hc : m <= L + (L+(n:Int))) :
    count l (m-l) (L+1) (n+1) <= count l (m-l) L (n+1) := by
  have h := endpoint_indicator l m L (L+(n:Int)) (by omega) hc
  rw [count_right l (m-l) (L+1) n]
  simp only [count]
  have he : L + 1 + (n:Int) = L + (n:Int) + 1 := by omega
  rw [he]
  omega

theorem pieri_interval (b c m s : Int) (hbc : b <= c)
    (hn : 2*s <= b+c-m) :
    m <= (m-b+s)+(c-s) /\ m-b+s <= c-s := by omega

theorem pieri_shift (b c m s : Int) :
    m-(b-1)+s = (m-b+s)+1 /\ (c+1)-s = (c-s)+1 := by omega

#print axioms count_right
#print axioms left_if_right
#print axioms endpoint_indicator
#print axioms central_window_shift
#print axioms pieri_interval
#print axioms pieri_shift
end UniformEquivariant78
