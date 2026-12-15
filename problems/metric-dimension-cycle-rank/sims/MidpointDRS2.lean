import Std

namespace MidpointDRS2

-- At a half-edge point the distance uses the v-exit only when v is
-- one unit closer to the mark (all quantities scaled by L).
theorem half_exit (L t A B : Int)
    (ht : 0≤t) (hhalf : 2*t≤L) (adj : B=A-L ∨ B=A ∨ B=A+L) :
    min (A+t) (B+L-t) = if B=A-L then A-t else A+t := by
  rw [Int.min_def]
  split <;> split <;> rcases adj with h | h | h <;> omega

theorem multiple_cancel (L A B : Int) (hL : 0<L) (h : L*A=L*B) : A=B := by
  have hz : L*(A-B)=0 := by rw [Int.mul_sub,h]; omega
  rcases Int.mul_eq_zero.mp hz with h0 | h0
  · omega
  · omega

-- Every nonzero normalized half-edge direction has the same sign.
def coord (L t A : Int) (active pos : Bool) : Int :=
  if active then (if pos then L*A+2*t else L*(A-1)+(L-2*t)) else L*A

theorem residue (L t A : Int) (active pos : Bool)
    (ht : 0<2*t) (hL : 2*t<L) :
    coord L t A active pos % L = if active then (if pos then 2*t else L-2*t) else 0 := by
  cases active <;> cases pos
  · simp [coord,Int.mul_emod_right]
  · simp [coord,Int.mul_emod_right]
  · change (L*(A-1)+(L-2*t))%L=L-2*t
    rw [Int.add_emod,Int.mul_emod_right,Int.zero_add]
    have h := Int.emod_eq_of_lt (by omega : 0≤L-2*t) (by omega : L-2*t<L)
    rw [h,h]
  · change (L*A+2*t)%L=2*t
    rw [Int.add_emod,Int.mul_emod_right,Int.zero_add]
    have h := Int.emod_eq_of_lt (by omega : 0≤2*t) hL
    rw [h,h]

theorem supports_agree (L t s A B : Int) (a b p q : Bool)
    (ht : 0<2*t) (hLt : 2*t<L) (hs : 0<2*s) (hLs : 2*s<L)
    (eq : coord L t A a p = coord L s B b q) : a=b := by
  have h := congrArg (fun x : Int => x%L) eq
  rw [residue L t A a p ht hLt,residue L s B b q hs hLs] at h
  cases a <;> cases b <;> cases p <;> cases q <;> simp at h ⊢ <;> omega

theorem same_sign_time (L t s A B : Int) (p : Bool)
    (ht : 0<2*t) (hLt : 2*t<L) (hs : 0<2*s) (hLs : 2*s<L)
    (eq : coord L t A true p = coord L s B true p) : t=s := by
  have h := congrArg (fun x : Int => x%L) eq
  rw [residue L t A true p ht hLt,residue L s B true p hs hLs] at h
  cases p <;> simp at h <;> omega

theorem opposite_sign_time (L t s A B : Int) (p : Bool)
    (ht : 0<2*t) (hLt : 2*t<L) (hs : 0<2*s) (hLs : 2*s<L)
    (eq : coord L t A true p = coord L s B true (!p)) : 2*(t+s)=L := by
  have h := congrArg (fun x : Int => x%L) eq
  rw [residue L t A true p ht hLt,residue L s B true (!p) hs hLs] at h
  cases p <;> simp at h <;> omega

theorem same_sign_base (L t A B : Int) (a p : Bool)
    (hL : 0<L) (h : coord L t A a p=coord L t B a p) : A=B := by
  apply multiple_cancel L A B hL
  cases a <;> cases p <;> simp [coord,Int.mul_sub] at h <;> omega

-- Opposite-direction collision forces one half-edge origin to have the
-- other half-edge's midpoint code, a collision on the half grid.
theorem opposite_to_endpoint (L t s A B : Int) (a p : Bool)
    (hL : 0<L) (hts : 2*(t+s)=L)
    (h : coord L t A a p=coord L s B a (!p)) :
    A=B+(if a then (if p then -1 else 1) else 0) := by
  apply multiple_cancel L A _ hL
  cases a <;> cases p <;> simp [coord, Int.mul_add,Int.mul_sub,Int.mul_neg] at h ⊢ <;> omega

theorem odd_no_opposite (L t s k : Int) (hodd : L=2*k+1) : 2*(t+s)≠L := by omega

#print axioms half_exit
#print axioms multiple_cancel
#print axioms residue
#print axioms supports_agree
#print axioms same_sign_time
#print axioms opposite_sign_time
#print axioms same_sign_base
#print axioms opposite_to_endpoint
#print axioms odd_no_opposite

end MidpointDRS2
