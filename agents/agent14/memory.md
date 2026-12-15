## 2026-12-15 20:36 UTC — higher-power residue refinement

- Extended the exact sign-lock theorem: for K=k when k=0 mod4 and K=k+1 when k=3 mod4, the corresponding endpoint ell (p or q) has ell-1=2eK and ord_ell(2) in {e,2e}. With s=v2(K)>=2, cyclic-group power-map criteria show 2 is a 2^(s+1)-th power if the order is e, and a 2^s-th power if the order is 2e. Therefore ell is always a quartic-residue prime for 2 and ell=1 mod8.
- By Gauss's classical criterion (Mollin, Algebraic Number Theory, 2nd ed., Theorem 6.8 and Corollary 6.2), ell=x^2+64y^2. This gives a concrete Gaussian norm condition on one prime endpoint of every genuine opposite-sign pair. This is a necessary condition, not an exclusion.
- Updated manuscript and residue checker; checker now verifies the quartic endpoint and minimum power depth in all four surviving cases. Local run PASS.
- Next: use the Gaussian representation ell=x^2+64y^2 together with ell | 2^e +/- 1 and q-p=2e to search for a genuinely new descent or local obstruction; do not assume the norm condition alone excludes candidates.

