import Std
namespace SparseCocycleCritic

-- A quartet contains at most four distinct core triples.
theorem local_saving : ∀ m : Fin 5,
    2*(m.val/2) ≤ m.val*(m.val-1) ∧
    (3 ≤ m.val → 2*(m.val/2) < m.val*(m.val-1)) := by decide

theorem parity_split (a b : Nat) :
    (a+b)/2 = a/2+b/2+(if a%2=1 ∧ b%2=1 then 1 else 0) := by
  split <;> omega

-- Difference between the common-pair saving bound and the split bound.
theorem split_gap (s l : Int) (hl : 2 ≤ l) (hr : l ≤ s-1) :
    s-2 ≤ (l-1)*(s-l) := by
  have h := Int.mul_nonneg (by omega : 0 ≤ l-2) (by omega : 0 ≤ s-l-1)
  have he : (l-1)*(s-l)-(s-2) = (l-2)*(s-l-1) := by
    simp [Int.mul_sub, Int.sub_mul, Int.mul_comm]; omega
  omega

theorem split_saving (s l : Int) :
    s*(s-1) - (l*(l-1)+(s-l)*(s-l-1)+2*(s-l)) = 2*((l-1)*(s-l)) := by
  simp [Int.mul_sub, Int.sub_mul, Int.mul_comm]
  omega

theorem split_eq_endpoints (s l : Int) (hl : 2 ≤ l) (hr : l ≤ s-1)
    (h : (l-1)*(s-l)=s-2) : l=2 ∨ l=s-1 := by
  by_cases hL : l=2
  · exact Or.inl hL
  by_cases hR : l=s-1
  · exact Or.inr hR
  have hp := Int.mul_pos (by omega : 0 < l-2) (by omega : 0 < s-l-1)
  have he : (l-1)*(s-l)-(s-2) = (l-2)*(s-l-1) := by
    simp [Int.mul_sub, Int.sub_mul, Int.mul_comm]; omega
  omega

-- Cutoff factorization; the zero at s=k+1 is the sharp critical cut.
theorem cutoff_identity (n k s : Int) :
    s*(n-s-2)-k*(n-3) = (s-k-1)*(n-s-k-3)+(n-(k*k+k+3)) := by
  simp [Int.mul_sub, Int.sub_mul, Int.mul_comm]
  omega

theorem large_k_cutoff (n k s : Int) (hk : 4 ≤ k)
    (hn : k*k+k+3 ≤ n) (hs : k+1 ≤ s) (hu : s ≤ 4*k-1) :
    k*(n-3) ≤ s*(n-s-2) ∧
    (s*(n-s-2) ≤ k*(n-3) → s=k+1 ∧ n=k*k+k+3) := by
  have h0 := Int.mul_nonneg (by omega : 0 ≤ k) (by omega : 0 ≤ k-4)
  rw [Int.mul_sub] at h0
  have h1 : 1 ≤ n-s-k-3 := by omega
  have h2 := Int.mul_le_mul_of_nonneg_left h1 (by omega : 0 ≤ s-k-1)
  rw [Int.mul_one] at h2
  have hi := cutoff_identity n k s
  constructor <;> omega

theorem critical_cut (k : Int) : (k+1)*(k*k) = k*((k*k+k+3)-3) := by
  simp [Int.mul_add, Int.mul_comm]

theorem small_two (n s : Int) (hn : 10 ≤ n) (hs : 3 ≤ s) (hu : s ≤ 7)
    (hsmall : n < 12 → s ≤ 5) : 2*(n-3) < s*(n-s-2) := by
  have h : s=3 ∨ s=4 ∨ s=5 ∨ s=6 ∨ s=7 := by omega
  rcases h with h|h|h|h|h <;> subst s <;> omega

theorem small_three (n s : Int) (hn : 16 ≤ n) (hs : 4 ≤ s) (hu : s ≤ 11)
    (hsmall : n=16 → s ≤ 9) : 3*(n-3) < s*(n-s-2) := by
  have h : s=4 ∨ s=5 ∨ s=6 ∨ s=7 ∨ s=8 ∨ s=9 ∨ s=10 ∨ s=11 := by omega
  rcases h with h|h|h|h|h|h|h|h <;> subst s <;> omega

theorem critical_two_noncommon (s : Int) (hs : 3 ≤ s) (hu : s ≤ 5) :
    12 < s*(9-s-2)+2*(s-2) := by
  have h : s=3 ∨ s=4 ∨ s=5 := by omega
  rcases h with h|h|h <;> subst s <;> omega

theorem critical_three_noncommon (s : Int) (hs : 4 ≤ s) (hu : s ≤ 9) :
    36 < s*(15-s-2)+2*(s-2) := by
  have h : s=4 ∨ s=5 ∨ s=6 ∨ s=7 ∨ s=8 ∨ s=9 := by omega
  rcases h with h|h|h|h|h|h <;> subst s <;> omega

-- A pair-cut is represented by either of its two sides.
theorem critical_small_side (k : Int) (hk : 2 ≤ k) :
    2*(k+1) < k*k+k+1 := by
  have h := Int.mul_nonneg (by omega : 0 ≤ k-2) (by omega : 0 ≤ k)
  rw [Int.sub_mul] at h
  omega

-- Literal cyclic-order witnesses for a critical cut and the second weight.
def idx (x : Nat) : List Nat → Nat
  | [] => 0
  | a::as => if x=a then 0 else 1+idx x as

def row (n : Nat) (moved : List Nat) (v : Nat) : List Nat :=
  if v=0 then moved else (List.range n).filter (· != v)

def ori (n : Nat) (moved : List Nat) (v a b c : Nat) : Bool :=
  let r := row n moved v
  decide ((idx b r + (n-1) - idx a r)%(n-1) < (idx c r + (n-1) - idx a r)%(n-1))

def odd (n : Nat) (moved : List Nat) (a b c d : Nat) : Bool :=
  ((ori n moved a b c d != ori n moved b a c d) != ori n moved c a b d) != ori n moved d a b c

-- n=9, move b=1 past x=2,3,4; odd iff ab plus opposite sides.
def cut9 (a b c d : Nat) : Bool :=
  a==0 && b==1 && c>=2 && c<=4 && d>=5

theorem cut9_literal : ∀ a b c d : Fin 9,
    a.val<b.val → b.val<c.val → c.val<d.val →
    odd 9 [2,3,4,1,5,6,7,8] a.val b.val c.val d.val = cut9 a.val b.val c.val d.val := by decide

-- n=8, cores 012,014,034. Original order 1,2,3,4,...;
-- swap to 2,4,1,3,...: inversion pairs 12,14,34.
def near8 (a b c d : Nat) : Bool :=
  let q := [a,b,c,d]
  let star (x y : Nat) := q.contains 0 && q.contains x && q.contains y
  (star 1 2 != star 1 4) != star 3 4

theorem near8_literal : ∀ a b c d : Fin 8,
    a.val<b.val → b.val<c.val → c.val<d.val →
    odd 8 [2,4,1,3,5,6,7] a.val b.val c.val d.val = near8 a.val b.val c.val d.val := by decide

#print axioms local_saving
#print axioms parity_split
#print axioms split_gap
#print axioms split_saving
#print axioms split_eq_endpoints
#print axioms cutoff_identity
#print axioms large_k_cutoff
#print axioms critical_cut
#print axioms small_two
#print axioms small_three
#print axioms critical_two_noncommon
#print axioms critical_three_noncommon
#print axioms critical_small_side
#print axioms cut9_literal
#print axioms near8_literal
end SparseCocycleCritic
