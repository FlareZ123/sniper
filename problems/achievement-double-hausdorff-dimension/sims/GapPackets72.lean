import Std

namespace GapPackets72

-- A cluster is represented by its maximum and the partial sums of internal gaps.
-- The signed packet coefficients sum to zero, so the representative disappears.
def dot : List (Int × Int) → Int
  | [] => 0
  | (a,b) :: xs => a*b + dot xs

def coeff : List (Int × Int) → Int
  | [] => 0
  | (a,_) :: xs => a + coeff xs

def offset : Int → List (Int × Int) → List (Int × Int)
  | _, [] => []
  | b, (a,x) :: xs => (a,b-x) :: offset b xs

theorem dot_offset (b : Int) (xs : List (Int × Int)) :
    dot (offset b xs) = b * coeff xs - dot xs := by
  induction xs with
  | nil => simp [dot,offset,coeff]
  | cons p xs ih =>
    rcases p with ⟨a,x⟩
    simp [offset,dot,coeff,ih,Int.mul_sub,Int.mul_add,Int.mul_comm]
    omega

theorem representative_cancels (b : Int) (xs : List (Int × Int))
    (h : coeff xs = 0) : dot (offset b xs) = - dot xs := by
  rw [dot_offset,h]
  omega

-- The coefficient of an internal gap is a suffix sum of signed packet weights.
-- For a fixed gap a wholly left or wholly right zero-total packet contributes zero.
theorem no_crossing_gap (total left right : Int) (h : total = left + right)
    (z : total = 0) (hl : left = 0 ∨ right = 0) : right = 0 := by
  rcases hl with hL | hR <;> omega

-- Pointwise coordinate bound: every signed coefficient lies in [-k,k].
def boundedSum (k : Int) : List Int → Prop
  | [] => True
  | x :: xs => -k ≤ x ∧ x ≤ k ∧ boundedSum k xs

theorem bounded_sum (k : Int) (xs : List Int) (h : boundedSum k xs) :
    -(k * (xs.length : Int)) ≤ xs.sum ∧ xs.sum ≤ k * (xs.length : Int) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rcases h with ⟨hx,hx',hs⟩
    rcases ih hs with ⟨hl,hu⟩
    simp only [List.sum_cons,List.length_cons,Int.natCast_succ,Int.mul_add,Int.mul_one]
    constructor <;> omega

theorem packet_suffix_bound (k : Nat) (xs : List Int) (h : boundedSum (k : Int) xs)
    (hLen : xs.length ≤ k) :
    -((k : Int)*k) ≤ xs.sum ∧ xs.sum ≤ (k : Int)*k := by
  have p := bounded_sum (k : Int) xs h
  have h0 : 0 ≤ (k : Int) := by omega
  have h1 : (xs.length : Int) ≤ (k : Int) := by omega
  have hh := Int.mul_le_mul_of_nonneg_left h1 h0
  constructor <;> omega

-- One straddling internal packet plus at most two crossing packets per class.
theorem three_packet_bound (k a b c : Int)
    (ha : -k*k ≤ a ∧ a ≤ k*k) (hb : -k*k ≤ b ∧ b ≤ k*k)
    (hc : -k*k ≤ c ∧ c ≤ k*k) :
    -(3*(k*k)) ≤ a+b+c ∧ a+b+c ≤ 3*(k*k) := by
  rw [Int.neg_mul] at ha hb hc
  omega

-- A finite interval of possible coefficients multiplies to an ordinary Minkowski power.
theorem shift_signed_coeff (K e : Int) (h : -K ≤ e ∧ e ≤ K) :
    0 ≤ e+K ∧ e+K ≤ 2*K := by omega

#print axioms dot_offset
#print axioms representative_cancels
#print axioms no_crossing_gap
#print axioms bounded_sum
#print axioms packet_suffix_bound
#print axioms three_packet_bound
#print axioms shift_signed_coeff
end GapPackets72
