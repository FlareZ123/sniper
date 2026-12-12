import Std

set_option warningAsError true
namespace MarkedSlack

-- All variables are integers. B is twice beta, H is h, and S is the
-- original counterexample slack 4W-n. c is the signed chain excess.
theorem bound (m n S H M E B N K D c : Int)
    (hs : 0 ≤ S ∧ S ≤ 2) (hh : 0 ≤ H) (hm : 0 ≤ M)
    (he : 0 ≤ E ∧ E ≤ 1 ∧ E ≤ M)
    (hb : 0 ≤ B ∧ 2*B ≤ 2*S+4*E-H-4*M)
    (hn : N ≤ 3*B) (hd : D ≤ M+N)
    (hc : 2*c ≤ S+H-4*M-2*B)
    (hk : 2*K ≤ 3*B+6*M)
    (hk0 : B=2 → M=1 → K=0)
    (hp0 : m ≤ K+3*D+2*c)
    (hp1 : 0<B → m ≤ K+2*D+c)
    (horder : n ≤ 4*m+3*S) : n ≤ 62 := by
  have hB : B ≤ 2 := by omega
  by_cases h0 : B = 0
  · omega
  by_cases h1 : B = 1
  · omega
  have h2 : B = 2 := by omega
  have hm01 : M=0 ∨ M=1 := by omega
  rcases hm01 with hm0 | hm1
  · omega
  · have := hk0 h2 hm1
    omega

#print axioms bound
end MarkedSlack

namespace MarkedSlack

-- The zero-A-slack case with at least twelve marks.
-- L counts four-internal chains; J counts one-internal chains.
theorem sharpen (m n S H M E B N K D c L J : Int)
    (hs : 0 ≤ S ∧ S ≤ 2) (hh : 0 ≤ H) (hm : 0 ≤ M)
    (he : 0 ≤ E ∧ E ≤ 1 ∧ E ≤ M)
    (hb : 0 ≤ B ∧ 2*B ≤ 2*S+4*E-H-4*M)
    (hn : N ≤ 3*B) (hd : D ≤ M+N)
    (hc : 2*c ≤ S+H-4*M-2*B)
    (hk : 2*K ≤ 3*B+6*M)
    (hk0 : B=2 → M=1 → K=0)
    (hp0 : m ≤ K+3*D+2*c)
    (hp1 : 0<B → m ≤ K+2*D+c)
    (horder : n ≤ 4*m+3*S)
    (hcase : B=2 → M=0 → 0 ≤ L ∧ D+2*L=N)
    (hcase2 : B=2 → M=0 → L=0 → 2*c+J = -2 ∧ N ≤ 2*J)
    (hsmallcut : B=2 → M=0 → L=0 → N=6 → J=4 → False) : n ≤ 50 := by
  have hB : B ≤ 2 := by omega
  by_cases h0 : B = 0
  · omega
  by_cases h1 : B = 1
  · omega
  have h2 : B = 2 := by omega
  have hm01 : M=0 ∨ M=1 := by omega
  rcases hm01 with hm0 | hm1
  · have hl := hcase h2 hm0
    by_cases hL : L=0
    · have hJ := hcase2 h2 hm0 hL
      by_cases hN : N=6
      · by_cases hj : J=4
        · exact False.elim (hsmallcut h2 hm0 hL hN hj)
        · omega
      · omega
    · omega
  · have := hk0 h2 hm1
    omega

#print axioms sharpen
end MarkedSlack
