import Std

namespace MixedSharp59

def imp (a b : Bool) : Bool := !a || b

/- The Director's previous ternary-support theorem used balanced flow,
   hence an arc-return hypothesis. Arbitrary saturated mixed profiles need
   not be balanced per label. Outgoing arcs alone suffice with rigidity. -/
def arcHyp (ab bc ca ba cb ac : Bool) (x y z : Fin 3) : Bool :=
  (ab || ac) && (bc || ba) && (ca || cb) &&
  imp ab (z != y) && imp bc (x != z) && imp ca (y != x) &&
  imp ba (z != x) && imp cb (x != y) && imp ac (y != z) &&
  imp (ab && ba) (x == y) &&
  imp (bc && cb) (y == z) &&
  imp (ca && ac) (z == x)

def arcConcl (ab bc ca ba cb ac : Bool) (x y z : Fin 3) : Bool :=
  ((ab && bc && ca && !ba && !cb && !ac) ||
   (!ab && !bc && !ca && ba && cb && ac)) &&
  (x != y) && (y != z) && (z != x)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem outgoing_ternary_support :
    ∀ (ab bc ca ba cb ac : Bool) (x y z : Fin 3),
      arcHyp ab bc ca ba cb ac x y z = true →
      arcConcl ab bc ca ba cb ac x y z = true := by decide

/- Exact binary mid-pair test at two shared ternary interiors. Relabel
   the two allowed colors at each mid label to 0 and 1, with 0 its low
   majority and 1 its minor. The omitted incoming low special is 2. -/
def left (d y : Fin 3) : Fin 3 := if d = y then 1 else 0
def right (s c : Fin 3) : Fin 3 := if s = c then 1 else 0

theorem mid_rectangle : ∀ d s : Fin 3,
    (∀ c y : Fin 2,
      left d ⟨y.val, by omega⟩ = ⟨c.val, by omega⟩ ∨
      right s ⟨c.val, by omega⟩ = ⟨y.val, by omega⟩) ↔
    ((d = 0 ∧ s = 1) ∨ (d = 1 ∧ s = 0)) := by decide

/- In a saturated all-mixed binary labeling, a color class of size 1
   is impossible, because the total low count of that class is positive. -/
theorem binary_class_at_least_two (q p k L : Nat)
    (hq : 4 ≤ q) (hp : 0 < p) (hL : 0 < L)
    (hm : (q-2)*L+p=k*p) : 2 ≤ k := by
  have hpos : 0 < (q-2)*L := Nat.mul_pos (by omega) hL
  by_cases hk : k ≤ 1
  · have hk' : k*p ≤ 1*p := Nat.mul_le_mul_right p hk
    omega
  · omega

/- A zero-low label forces uniform opposite margins. Int avoids truncated
   subtractions and captures the signed count equations exactly. -/
theorem zero_low_uniform (q p h L M : Int)
    (hq : 2 < q) (hb : q*h=2*p)
    (hr : (q-1)*L+M=p) (hc : L+M=h) : L=M ∧ q*L=p := by
  have h1 : (q-2)*L = p-h := by
    rw [Int.sub_mul] at hr ⊢
    simp at hr
    omega
  have h2 : q*((q-2)*L) = (q-2)*p := by
    rw [h1, Int.mul_sub, hb, Int.sub_mul]
  have h3 : (q-2)*(q*L) = (q-2)*p := by
    calc
      (q-2)*(q*L) = q*((q-2)*L) := by ac_rfl
      _ = (q-2)*p := h2
  have h4 : q*L = p := by
    have hh : (q-2)*(q*L-p)=0 := by rw [Int.mul_sub, h3]; omega
    rcases Int.mul_eq_zero.mp hh with hbad | hg
    · omega
    · omega
  have h5 : q*(L+L)=q*h := by rw [Int.mul_add,h4,hb,Int.two_mul]
  have h6 : q*((L+L)-h)=0 := by rw [Int.mul_sub,h5]; omega
  rcases Int.mul_eq_zero.mp h6 with hbad | hg
  · omega
  · exact ⟨by omega,h4⟩

#print axioms outgoing_ternary_support
#print axioms mid_rectangle
#print axioms binary_class_at_least_two
#print axioms zero_low_uniform
end MixedSharp59
