import Std
open Lean.Grind
namespace CenterCarry49
set_option maxHeartbeats 0

-- The triangular remainder on the interval [0,2q).
def tri (q s : Int) : Int := min s (2*q-s)

-- All quantities are integer-valued. This is the exact Legendre summand,
-- not merely a heuristic for prime carries or for even n.
theorem centered_carry (a b q : Int) (hq : 0 < q) :
    let n := a+b
    let d := b-a
    let r := n % (2*q)
    let s := d % (2*q)
    let δ := tri q s
    n/q-a/q-b/q = 1 ↔ (if r<q then r<δ else r+δ<2*q) := by
  dsimp only
  let n := a+b
  let d := b-a
  let N := n/(2*q)
  let D := d/(2*q)
  let r := n%(2*q)
  let s := d%(2*q)
  change n/q-a/q-b/q = 1 ↔ (if r<q then r<tri q s else r+tri q s<2*q)
  have hn := Int.ediv_mul_add_emod n (2*q)
  have hd := Int.ediv_mul_add_emod d (2*q)
  change N*(2*q)+r=n at hn
  change D*(2*q)+s=d at hd
  have hr0 : 0 ≤ r := Int.emod_nonneg _ (by omega)
  have hr1 : r < 2*q := Int.emod_lt_of_pos _ (by omega)
  have hs0 : 0 ≤ s := Int.emod_nonneg _ (by omega)
  have hs1 : s < 2*q := Int.emod_lt_of_pos _ (by omega)
  have ha : 2*a=2*(N*q-D*q)+r-s := by
    dsimp [n,d] at hn hd
    calc 2*a = n-d := by dsimp [n,d]; omega
         _ = 2*(N*q-D*q)+r-s := by grind
  have hb : 2*b=2*(N*q+D*q)+r+s := by
    calc 2*b = n+d := by dsimp [n,d]; omega
         _ = 2*(N*q+D*q)+r+s := by grind
  have hN : n/q = 2*N + (if r<q then 0 else 1) := by
    rw [Int.ediv_eq_iff_of_pos hq]
    split <;> rename_i hh
    all_goals
      constructor <;> grind
  have hA : a/q = N-D-(if r<s then 1 else 0) := by
    rw [Int.ediv_eq_iff_of_pos hq]
    split <;> rename_i hh
    all_goals
      constructor <;> grind
  have hB : b/q = N+D+(if r+s<2*q then 0 else 1) := by
    rw [Int.ediv_eq_iff_of_pos hq]
    split <;> rename_i hh
    all_goals
      constructor <;> grind
  rw [hN,hA,hB]
  unfold tri
  by_cases h : s ≤ 2*q-s
  · rw [Int.min_eq_left h]
    split <;> split <;> split <;> simp_all <;> omega
  · rw [Int.min_eq_right (by omega : 2*q-s ≤ s)]
    split <;> split <;> split <;> simp_all <;> omega

-- If both endpoints lie in one quotient run the endpoint remainders
-- bound every interior remainder. This is the affine-envelope premise.
theorem quotient_run (q l x u t : Int) (hq : 0 < q)
    (hl : l ≤ x) (hu : x ≤ u) (htl : l/q=t) (htu : u/q=t) :
    x/q=t ∧ l-t*q ≤ x%q ∧ x%q ≤ u-t*q := by
  have a := (Int.ediv_eq_iff_of_pos hq).mp htl
  have b := (Int.ediv_eq_iff_of_pos hq).mp htu
  have h : x/q=t := (Int.ediv_eq_iff_of_pos hq).mpr ⟨by omega,by omega⟩
  have he := Int.ediv_mul_add_emod x q
  rw [h] at he
  exact ⟨h,by omega,by omega⟩

-- In a quotient run the triangular remainder is either increasing or
-- decreasing, so only the two endpoints can be extrema.
theorem triangle_endpoints (q l x u : Int)
    (hl : l ≤ x) (hu : x ≤ u) (h : u ≤ q ∨ q ≤ l) :
    min (tri q l) (tri q u) ≤ tri q x ∧ tri q x ≤ max (tri q l) (tri q u) := by
  unfold tri
  rcases h with h | h
  · rw [Int.min_eq_left (by omega : l ≤ 2*q-l),Int.min_eq_left (by omega : u ≤ 2*q-u),Int.min_eq_left (by omega : x ≤ 2*q-x),Int.min_eq_left (by omega : l ≤ u),Int.max_eq_right (by omega : l ≤ u)]
    exact ⟨hl,hu⟩
  · rw [Int.min_eq_right (by omega : 2*q-l ≤ l),Int.min_eq_right (by omega : 2*q-u ≤ u),Int.min_eq_right (by omega : 2*q-x ≤ x),Int.min_eq_right (by omega : 2*q-u ≤ 2*q-l),Int.max_eq_left (by omega : 2*q-u ≤ 2*q-l)]
    exact ⟨by omega,by omega⟩

-- The two comparison inequalities used in the centered-box bound.
theorem centered_even_bound (r δ rmin δmax : Int)
    (hr : rmin ≤ r) (hd : δ ≤ δmax) (h : r<δ) : rmin<δmax := by omega

theorem centered_odd_bound (q r δ rmin δmin : Int)
    (hr : rmin ≤ r) (hd : δmin ≤ δ) (h : r+δ<q) : rmin+δmin<q := by omega

-- Rewriting n,d to a,b is exact under the parity constraint, and the
-- symmetry-reduced domain is neither enlarged nor shortened.
theorem centered_domain (n d : Int) (_hn : 2 ≤ n) (hd : 0 ≤ d)
    (hnd : d ≤ n-2) (hp : (n-d)%2=0) :
    let k := (n-d)/2
    1 ≤ k ∧ 2*k ≤ n ∧ n-2*k=d := by
  dsimp only
  have he := Int.ediv_mul_add_emod (n-d) 2
  rw [hp,Int.add_zero] at he
  omega

theorem centered_inverse (n k : Int) (hk : 1 ≤ k) (hkn : 2*k ≤ n) :
    let d := n-2*k
    0 ≤ d ∧ d ≤ n-2 ∧ (n-d)%2=0 ∧ (n-d)/2=k := by
  dsimp only
  omega

#print axioms centered_carry
#print axioms quotient_run
#print axioms triangle_endpoints
#print axioms centered_even_bound
#print axioms centered_odd_bound
#print axioms centered_domain
#print axioms centered_inverse
end CenterCarry49
