import Std

/-! Scalar certificates for the checkerboard-charge argument.
The grid semantics, cap split, and Agent 86 strip replacement are analytic. -/
namespace ExceptionalWidth66

theorem signed_step (q0 q1 del s : Int)
    (hdeg : q0 + q1 = -2 * del) (hs : s = 1 ∨ s = -1) :
    s*q1 - (-s)*q0 = -2*(s*del) := by
  rcases hs with h | h <;> subst s <;> simp <;> omega

def charge (ds : List Int) : Int := -2 * ds.sum

theorem charge_append (ds : List Int) (d : Int) :
    charge (ds ++ [d]) = charge ds - 2*d := by
  simp [charge, List.sum_append]
  omega

theorem charge_budget (l r : Nat) (s t : Int)
    (hb : s+t=0)
    (hl : -(l:Int) ≤ s ∧ s ≤ (l:Int))
    (hr : -(r:Int) ≤ t ∧ t ≤ (r:Int)) :
    -(l+r:Nat) ≤ 2*s ∧ 2*s ≤ (l+r:Nat) := by
  omega

theorem exact_charge_split (k l r : Nat) (s t : Int)
    (hb : s+t=0) (hd : l+r=2*k)
    (hl : -(l:Int) ≤ s ∧ s ≤ (l:Int))
    (hr : -(r:Int) ≤ t ∧ t ≤ (r:Int))
    (he : 2*s=2*(k:Int) ∨ 2*s= -2*(k:Int)) :
    l=k ∧ r=k ∧ (s=(k:Int) ∨ s= -(k:Int)) := by
  omega

theorem monochromatic (p n k : Nat) (hc : p+n=k)
    (hs : (p:Int)-(n:Int)=(k:Int) ∨ (p:Int)-(n:Int)= -(k:Int)) :
    (p=k ∧ n=0) ∨ (p=0 ∧ n=k) := by
  omega

theorem balanced_even (p n : Nat) (h : (p:Int)-(n:Int)=0) :
    (p+n)%2=0 := by omega

theorem extreme_stubs (r a b : Nat) (ha : a≤r) (hb : b≤r)
    (h : (a:Int)-(b:Int)=(r:Int) ∨ (a:Int)-(b:Int)= -(r:Int)) :
    (a=r ∧ b=0) ∨ (a=0 ∧ b=r) := by omega

theorem extreme_vertical (v : Nat → Nat) (m : Nat) (hzero : v 0=0)
    (hdeg : ∀ i, i<m → v i+v (i+1)=1) :
    ∀ i, i≤m → v i=i%2 := by
  intro i
  induction i with
  | zero => simp [hzero]
  | succ i ih =>
    intro hi
    have h := hdeg i (by omega)
    have hp := ih (by omega)
    omega

theorem even_threshold (k d n L : Nat) (hd : d%2=0)
    (hn : (2*k-1)*L ≤ n) (hstrip : d<2*k → n<(d+1)*L) :
    2*k≤d := by
  by_cases hs : d<2*k
  · have hm : d+1≤2*k-1 := by omega
    have hp := Nat.mul_le_mul_right L hm
    have hb := hstrip hs
    omega
  · omega

theorem cap_bound (a b k L : Nat) (hb : b≤k) (hL : 1≤L)
    (ha : a≤b+b*(L-1)) : a≤k*L := by
  have h : b+b*(L-1)=b*L := by
    have h1 : (L-1)+1=L := by omega
    calc
      b+b*(L-1) = b*((L-1)+1) := by rw [Nat.mul_add, Nat.mul_one, Nat.add_comm]
      _ = b*L := by rw [h1]
  have hm := Nat.mul_le_mul_right L hb
  omega

theorem long_run_required (n b d L : Nat) (hb : b≤d)
    (hn : (d+1)*L≤n) : ¬ n < (b+1)*L := by
  have hm : b+1≤d+1 := by omega
  have h := Nat.mul_le_mul_right L hm
  omega

end ExceptionalWidth66
#print axioms ExceptionalWidth66.signed_step
#print axioms ExceptionalWidth66.charge_append
#print axioms ExceptionalWidth66.charge_budget
#print axioms ExceptionalWidth66.exact_charge_split
#print axioms ExceptionalWidth66.monochromatic
#print axioms ExceptionalWidth66.balanced_even
#print axioms ExceptionalWidth66.extreme_stubs
#print axioms ExceptionalWidth66.extreme_vertical
#print axioms ExceptionalWidth66.even_threshold
#print axioms ExceptionalWidth66.cap_bound
#print axioms ExceptionalWidth66.long_run_required
