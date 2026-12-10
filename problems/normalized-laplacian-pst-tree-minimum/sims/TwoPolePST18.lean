import Std
open Lean.Grind Std
namespace TwoPolePST18
set_option maxHeartbeats 1000000

-- A proper child divisor f=r+1 of N: for odd N, r is even.
theorem child_even_of_odd (N r k : Nat) (hN : N % 2 = 1)
    (h : N = (r+1)*k) : r % 2 = 0 := by
  have hm := congrArg (fun x : Nat => x % 2) h
  rw [Nat.mul_mod] at hm
  by_cases hr : r % 2 = 0
  · exact hr
  · have h0 : (r+1)%2=0 := by omega
    rw [h0] at hm
    simp at hm
    omega

-- Every proper-divisor child contributes an even r when N is odd.
theorem sum_even (rs : List Nat) (h : ∀ r ∈ rs, r % 2 = 0) :
    rs.sum % 2 = 0 := by
  induction rs with
  | nil => simp
  | cons r rs ih =>
    have hr := h r (by simp)
    have ht := ih (by intro x hx; exact h x (by simp [hx]))
    simp only [List.sum_cons]
    rw [Nat.add_mod, hr, ht]

-- Each quadratic branch has constant B=(N-1)a+sum r.
-- If B is odd then its numerator slope N must be even.
theorem quadratic_slope_even (N a R B : Nat) (hN : 1 ≤ N)
    (hB : B % 2 = 1) (h : B = (N-1)*a+R)
    (hR : N % 2 = 1 → R % 2 = 0) : N % 2 = 0 := by
  by_cases hn : N%2=0
  · exact hn
  have ho : N % 2 = 1 := by omega
  have hnr : (N-1)%2=0 := by omega
  have hmod := congrArg (fun x : Nat => x % 2) h
  rw [Nat.add_mod, Nat.mul_mod, hnr, hR ho, hB] at hmod
  simp at hmod

-- A one-pole star contributes complementary linear factor N X-(N-1).
theorem star_slope_even (N L B : Nat) (hN : 1 ≤ N)
    (hB : B % 2 = 1) (h : B = (N-1)*(L-1)) : N % 2 = 0 := by
  by_cases hn : N%2=0
  · exact hn
  have hnr : (N-1)%2=0 := by omega
  have hm := congrArg (fun x : Nat => x % 2) h
  rw [Nat.mul_mod, hnr, hB] at hm
  simp at hm

-- Root denominator with quadratic leading coefficient T = N d_B.
-- Its normalized numerator is N X - (N-1).
-- Integer coefficient identity, in the untruncated form.
theorem branch_middle (N a b R d T B : Int)
    (hd : d=a+b+1) (hT : T=N*d) (hB : B=(N-1)*a+R) :
    (N-1)*d+N*a+b+R=T+B-1 := by
  subst d T B
  grind

-- A sum of k residues 2 mod 4 is congruent to 2k mod 4.
theorem sum_twos (ns : List Nat) (h : ∀ n ∈ ns, n % 4 = 2) :
    ns.sum % 4 = (2*ns.length) % 4 := by
  induction ns with
  | nil => simp
  | cons n ns ih =>
    have hn := h n (by simp)
    have ht := ih (by intro x hx; exact h x (by simp [hx]))
    simp only [List.sum_cons,List.length_cons]
    rw [Nat.add_mod, hn, ht]
    omega

-- If N is an even divisor of T=2 mod 4, then N=2 mod 4.
theorem divisor_two_mod_four (T N J : Nat) (hT : T % 4 = 2)
    (hN : N % 2 = 0) (h : T=N*J) : N % 4=2 := by
  have hm := congrArg (fun x : Nat => x % 4) h
  rw [Nat.mul_mod, hT] at hm
  by_cases hn : N%4=2
  · exact hn
  have h0 : N % 4=0 := by omega
  rw [h0] at hm
  simp at hm

-- If d*T=2 (mod 4), and T is even, then T=2 (mod 4), d odd.
theorem product_two_mod_four (d T : Nat) (h : (d*T)%4=2)
    (hT : T%2=0) : T%4=2 ∧ d%2=1 := by
  rw [Nat.mul_mod] at h
  have hT4 : T%4=0 ∨ T%4=2 := by omega
  rcases hT4 with h0 | h2
  · rw [h0] at h; simp at h
  · rw [h2] at h
    exact ⟨h2, by omega⟩

-- Odd squares are 1 modulo 4.
theorem odd_square_mod_four (u : Nat) (h : u%2=1) : u*u%4=1 := by
  rw [Nat.mul_mod]
  have h4 : u%4=1 ∨ u%4=3 := by omega
  rcases h4 with h1 | h3
  · rw [h1]
  · rw [h3]

-- Literal parity obstruction in the s=2 coefficient equations.
-- D(X)=T X^2-(T+B-1)X+B; each branch numerator slope is ns[i].
-- B=l*U, d*T=2*l*V, S+d(B-1)+2T=2*l*W, with U,V=1 mod 4,
-- W=2 mod 4. Branch structural lemmas force all slopes even if B odd.
theorem multiplier_not_one_mod_four (l U V W B d T S : Nat) (ns : List Nat)
    (hU : U%4=1) (hV : V%4=1) (hW : W%4=2)
    (hB : B=l*U) (hDT : d*T=2*l*V)
    (hS : S+d*(B-1)+2*T=2*l*W)
    (hLen : ns.length+2=d) (hNonempty : 0<ns.length)
    (hSum : ns.sum=S)
    (hDiv : ∀ N ∈ ns, ∃ J : Nat, T=N*J)
    (hEven : B%2=1 → ∀ N ∈ ns, N%2=0) : l%4 ≠ 1 := by
  intro hl
  have hB4 : B%4=1 := by
    rw [hB, Nat.mul_mod, hl, hU]
  have hB2 : B%2=1 := by omega
  have hDT4 : (d*T)%4=2 := by
    rw [hDT, Nat.mul_mod (2*l) V 4, hV]
    have hl2 : (2*l)%4=2 := by omega
    rw [hl2]
  have hT2 : T%2=0 := by
    cases hns : ns with
    | nil => simp [hns] at hNonempty
    | cons N tail =>
      have hn : N ∈ ns := by simp [hns]
      obtain ⟨J,hj⟩ := hDiv N hn
      rw [hj, Nat.mul_mod, hEven hB2 N hn]
      simp
  obtain ⟨hT4,hd2⟩ := product_two_mod_four d T hDT4 hT2
  have hn4 : ∀ N ∈ ns, N%4=2 := by
    intro N hn
    obtain ⟨J,hj⟩ := hDiv N hn
    exact divisor_two_mod_four T N J hT4 (hEven hB2 N hn) hj
  have hSum4 := sum_twos ns hn4
  rw [hSum] at hSum4
  have hS2 : S%4=2 := by omega
  have hC4 : (B-1)%4=0 := by omega
  have hEq := congrArg (fun x : Nat => x%4) hS
  have hdC : (d*(B-1))%4=0 := by rw [Nat.mul_mod, hC4]; simp
  have h2T : (2*T)%4=0 := by omega
  have hRHS : (2*l*W)%4=0 := by
    rw [Nat.mul_mod (2*l) W 4, hW]
    have h2l : (2*l)%4=2 := by omega
    rw [h2l]
  have hLHS : (S+d*(B-1)+2*T)%4=2 := by omega
  rw [hLHS, hRHS] at hEq
  omega

-- The residue assumptions on the three symmetric spectral products
-- are consequences of odd numerators and denominators, not extra axioms.
theorem spectral_residues (u v w z : Nat)
    (hu : u%2=1) (hv : v%2=1) (hw : w%2=1) (hz : z%2=1) :
    ((u*u)*(w*w))%4=1 ∧ ((v*v)*(z*z))%4=1 ∧
      ((v*v)*(w*w)+(z*z)*(u*u))%4=2 := by
  have hu4 := odd_square_mod_four u hu
  have hv4 := odd_square_mod_four v hv
  have hw4 := odd_square_mod_four w hw
  have hz4 := odd_square_mod_four z hz
  refine ⟨?_,?_,?_⟩
  · rw [Nat.mul_mod,hu4,hw4]
  · rw [Nat.mul_mod,hv4,hz4]
  · rw [Nat.add_mod, Nat.mul_mod (v*v) (w*w) 4,
          Nat.mul_mod (z*z) (u*u) 4, hv4, hw4, hz4, hu4]

theorem min_edges (l a b m : Nat) (hl : 0<l) (hl4 : l%4 ≠ 1)
    (ha : 8≤a) (hb : 16≤b) (hm : m=2*l*a*b) : 512≤m := by
  have h2 : 2≤l := by omega
  have h4 : 4≤2*l := by omega
  have h32 : 32≤2*l*a := Nat.mul_le_mul h4 ha
  have h512 : 512≤2*l*a*b := Nat.mul_le_mul h32 hb
  omega

-- At the sharp example d=15, the four branch numerator slopes
-- 2,3,4,10 occur with counts 7,1,3,2. Check both cardinalities
-- and the exact polynomial identity over all integer X.
theorem witness_branches :
    (7+1+3+2 : Nat)=13 ∧ 7*2+1*3+3*4+2*10=49 ∧
    7*(1+18+11*2)+1*(1+9+10*3)+3*(1+6+8*4)+2*(1+2+3*10)+2=512 := by decide

theorem witness_identity (X : Int) :
    (15*X-2)*(60*X^2-77*X+18)-X*(49*X-36) =
    4*(X-1)*(9*X-1)*(25*X-9) := by grind

#print axioms child_even_of_odd
#print axioms sum_even
#print axioms quadratic_slope_even
#print axioms star_slope_even
#print axioms branch_middle
#print axioms sum_twos
#print axioms divisor_two_mod_four
#print axioms product_two_mod_four
#print axioms odd_square_mod_four
#print axioms multiplier_not_one_mod_four
#print axioms spectral_residues
#print axioms min_edges
#print axioms witness_branches
#print axioms witness_identity
end TwoPolePST18
