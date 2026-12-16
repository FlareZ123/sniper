import Std
namespace TransposeCuts20

-- At an inversion, x order makes row labels nondecreasing, y order makes
-- column labels nonincreasing. Within a row or column the other labels
-- must follow their own order, giving the key crossing equivalence.
theorem inversion_crossing (r0 r1 c0 c1 : Nat)
    (hr : r0 ≤ r1) (hc : c1 ≤ c0)
    (hrow : r0 = r1 → c0 ≤ c1) (hcol : c0 = c1 → r1 ≤ r0) :
    r0 < r1 ↔ c1 < c0 := by
  constructor
  · intro h
    by_cases hn : c1 < c0
    · exact hn
    · have he : c0 = c1 := by omega
      have := hcol he
      omega
  · intro h
    by_cases hn : r0 < r1
    · exact hn
    · have he : r0 = r1 := by omega
      have := hrow he
      omega

-- An increase between two ranks is equivalent to at least one adjacent
-- cut in the intervening range (the OR decoder).
theorem change_iff_add (a : Nat → Nat) (mono : ∀ i j, i ≤ j → a i ≤ a j)
    (i n : Nat) : a i < a (i+n) ↔ ∃ k, i ≤ k ∧ k < i+n ∧ a k < a (k+1) := by
  induction n with
  | zero =>
    constructor
    · intro h; simp at h
    · rintro ⟨k,hik,hkn,hinc⟩; omega
  | succ n ih =>
    constructor
    · intro h
      by_cases hp : a i < a (i+n)
      · obtain ⟨k,hk,hkn,hinc⟩ := ih.mp hp
        exact ⟨k,hk,by omega,hinc⟩
      · have hm := mono i (i+n) (by omega)
        have he : a i = a (i+n) := by omega
        have hidx : i+(n+1) = i+n+1 := by omega
        rw [hidx] at h
        exact ⟨i+n,by omega,by omega,by omega⟩
    · rintro ⟨k,hik,hkn,hinc⟩
      have h1 := mono i k hik
      have h2 := mono (k+1) (i+(n+1)) (by omega)
      omega

def tr (m b i : Nat) : Nat := (i%b)*m+i/b

def interval (a b : Nat) : Bool :=
  let lo := (List.range (b+1-a)).foldl (fun lo i => min lo (tr 4 5 (a+i))) 20
  let hi := (List.range (b+1-a)).foldl (fun hi i => max hi (tr 4 5 (a+i))) 0
  hi-lo == b-a

def intervalCheck : Bool := (List.range 20).all fun a => (List.range 20).all fun b =>
  if a < b && interval a b then a ≤ 1 && 18 ≤ b else true

def invCount : Nat := (List.range 20).foldl (fun a i =>
  a+(List.range 20).countP (fun j => i<j && tr 4 5 j<tr 4 5 i)) 0

theorem rectangular_middle_simple : intervalCheck = true := by decide

theorem rectangular_inverse : (List.range 20).all (fun i => tr 5 4 (tr 4 5 i) == i) = true := by decide

theorem rectangular_symmetry : (List.range 20).all (fun i => tr 4 5 (19-i) == 19-tr 4 5 i) = true := by decide

theorem rectangular_inversions : invCount = 60 := by decide

-- Final outward interval endpoints from transpose20_agent9.py, scale 10^9.
theorem upper_scalar : (1312208077 : Int) < 1313000000 := by decide

theorem lower_scalar : (852914195 - 156303 - 1328000000 : Int)*68 +
    5*(5101999741+6179291740-2179553861-2625581070) > 0 := by decide

#print axioms inversion_crossing
#print axioms change_iff_add
#print axioms rectangular_middle_simple
#print axioms rectangular_inverse
#print axioms rectangular_symmetry
#print axioms rectangular_inversions
#print axioms upper_scalar
#print axioms lower_scalar
end TransposeCuts20
