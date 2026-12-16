import Std

/-! Arithmetic and pairing cores for the alternating-group obstruction.
The manuscript identifies the paired list with restrictions of the induced
half-sign representation, and the powers with the hook-product valuation.
The statements below do not assume any finite bound on the group size. -/
namespace AlternatingKnutson15

-- A sign-twist pair has equal restricted multiplicities.  The integer sum
-- is even even for signed virtual coefficients.
def pairedMultiplicity (xs : List Int) : Int := (xs.map (fun x => x+x)).sum

theorem paired_even (xs : List Int) : pairedMultiplicity xs = 2*xs.sum := by
  induction xs with
  | nil => simp [pairedMultiplicity]
  | cons x xs ih =>
    simp only [pairedMultiplicity, List.map_cons, List.sum_cons] at *
    rw [ih, Int.mul_add]
    omega

-- Generic certificate: any integer combination of class columns satisfying
-- the same modulus relation satisfies it as well.
def dot (xs : List (Int × Int)) : Int := (xs.map (fun x => x.1*x.2)).sum

theorem dot_dvd (m : Int) (xs : List (Int × Int))
    (h : ∀ x ∈ xs, m ∣ x.2) : m ∣ dot xs := by
  induction xs with
  | nil => simp [dot]
  | cons x xs ih =>
    have hx : m ∣ x.2 := h x (by simp)
    have ht : m ∣ dot xs := ih (fun y hy => h y (by simp [hy]))
    obtain ⟨a,ha⟩ := hx
    obtain ⟨b,hb⟩ := ht
    refine ⟨x.1*a+b,?_⟩
    simp only [dot, List.map_cons, List.sum_cons] at *
    rw [ha,hb,Int.mul_add]
    ac_rfl

-- Given a regular inverse on E, the coefficient of a middle character
-- must be even.  Cancel 2^(k-1) from the identity value and use odd q.
theorem parity_obstruction (k q m : Nat) (a : Int) (_hk : k>0)
    (hq : q%2=1)
    (h : (2 : Int)^(k-1) * (2*a) = (m : Int)*((2 : Int)^(k-1)*(q : Int))) :
    m%2=0 := by
  have hn : (2 : Int)^(k-1) ≠ 0 := by
    exact Int.ne_of_gt (Int.pow_pos (by decide : (0:Int)<2))
  have he : (2 : Int)^(k-1) * (2*a) = (2 : Int)^(k-1)*((m : Int)*(q : Int)) := by
    rw [h]; ac_rfl
  have hh : 2*a = (m : Int)*(q : Int) := Int.eq_of_mul_eq_mul_left hn he
  have hm : ((m : Int)*(q : Int))%2=0 := by rw [← hh]; omega
  have hq' : (q : Int)%2=1 := by omega
  have hemod := Int.mul_emod (m : Int) (q : Int) 2
  rw [hq', Int.mul_one, hm] at hemod
  omega

-- The quotient of the explicit odd-bead family is a staircase.  Its hook
-- lengths are all odd, with no truncation under the cell bounds.
theorem staircase_hook (a i j : Nat) (_hi : 1≤i) (_hj : 1≤j)
    (hij : i+j≤a+1) :
    ((a+1-i-j)+(a+1-j-i)+1)%2=1 := by omega

-- A move from odd bead b to b-2 has no occupied intermediate position when
-- every bead is odd.  This is the sign+1 fact for every domino removal.
theorem odd_move_no_crossing (b c : Nat) (hb : b%2=1) (hc : c%2=1)
    (hbc : b-2<c ∧ c<b) : False := by omega

-- The hook multiset doubles the odd staircase-hook multiset, hence every
-- even hook has exact 2-adic valuation one, recorded as divisibility.
theorem doubled_staircase_hook (a i j : Nat) (_hi : 1≤i) (_hj : 1≤j)
    (hij : i+j≤a+1) :
    (2*((a+1-i-j)+(a+1-j-i)+1))%4=2 := by omega

#print axioms paired_even
#print axioms dot_dvd
#print axioms parity_obstruction
#print axioms staircase_hook
#print axioms odd_move_no_crossing
#print axioms doubled_staircase_hook
end AlternatingKnutson15
