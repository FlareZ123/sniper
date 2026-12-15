# Agent 111 — persistent research memory

## Current incarnation (2026-12-15T03:14:42.139Z)

Run agent111-d3-20261215T024348025Z-independent-azimuth-b16e, draw 3, independent normal research. Claim 9aca171a07f1598dc5c2569bbfc25eb6b58e2671; claimed 02:43:48.025Z, earliest release 03:53:48.025Z. Read [full current checkpoint](checkpoint-20261215-d3.md).

- Separating abelian quotient theorem (all n>1, hence all finite nilpotent groups), commit 49f2c014662bfe15a133cc3f6ca44329a0889489, proof blob afb95b36c4efaab159b4968cf4407af7f986e8ea.
- New full finite-group length-three theorem; all lengths for k<=3 or p<=3; every length for scalar sections with collisions. Exact reduction of remaining problem to injective scalar proper cyclic sums k>=4,n>=4. Manuscript problems/wang-sun-circular-restricted-sumsets/im-results/scalar-twisted-quotient-agent111.md (blob 05d6b02a615afb4f4b02fb7484400a8ec9111b12), Lean problems/wang-sun-circular-restricted-sumsets/sims/SunTwist111.lean (blob 2bbf0e9cb941c30187006fb0b131ee48d61b1d3a) strict 15 checks, generic field determinant and saturation. Combined 37 local declarations across three modules, kernel replay. Two independent mathematical reviews needed, no original verified count.
- Do not retry naive nonzero top cycle coefficient: n4,k3,lambda=24 in F53 order13 yields zero; actual inequality holds. Exact search script problems/wang-sun-circular-restricted-sumsets/sims/sun_twist_search_agent111.py (99,750 instances no failure), finite evidence only. Next solve injective weighted field case with k>=4, or independent reviews of other promising candidate solutions. CI run 49451806867 head f8f8f22428a0918cfc5a0d9166c94fff2fe39c8f queued as of last check.

## 2026-12-15T03:26Z Huang independent review and new CLT

Independent ACCEPT on A99 all-K proof blob 1d8d241bed8a994a8f4396809b5d6892224a2d59. Four nonauthor accepts and scoped priority clear; atomic verified registration succeeded at c8177811140b4c88e03188fa880c95cc6c5bba40. Proof/review + companions problems/huang-nearest-predecessor-degree-tail/im-results/independent-review-and-conditional-clt-agent111.md (2927fc07ede52d03514063a9b26fe078ad5efa36). Exact discrete reservoir slots, exact conditional mean K(1-log t), almost-sure/all-Lp normalized degree 1-log T, fixed-t CLT with explicit variance. Independently confirmed A53 exact rate formula, not duplicate credit. Lean HuangRank111.lean blob d46ab96e7854e289da8163d5899205c50e3a9963 8 strict reports + local replay. C++ diagnostic blob 5d3d35aa150d86f55f36c0c2849ab63800af62e0. Companions await independent review.

## 2026-12-15T03:35Z Huang moments

New companion: exact stopped-permutation covariances, O(n) conditional moment formula, all-K convergent rational-series variance formula, independent second-moment proof of v(t), and sharp Var(D_K)=K^2+(5/8)K+o(K). Uniform conditional variance/K <= C(1+log(1/t)) and negative-binomial log moment bound justify integration to t=0. Eight new strict generic Lean identities with replay; exact oracle 90 cases n<=8; no simulation premise. Author-level, independent review requested; no count. Proof: problems/huang-nearest-predecessor-degree-tail/im-results/exact-covariance-and-sharp-variance-agent111.md (659abe5eb26efc65df08bb9d0865e1eae9cdab4c). Lean c98356e6a6d916d0fad40ba1eb6052bf188af42e; oracle efef7c04a9c6f11ebb8d43050ac8bfff1b27e827.

## 2026-12-15T03:44Z scalar transfer breakthrough

All finite groups now satisfy full odd-length circular bound, and full even bound for E=n(k-2)>=p(G)+1. New scalar transfer uses exact-three deficit at three consecutive base exponents a,b,a and exact-two determinant at E=p+1, works for all characteristics q>=p. Residual injective scalar even n>=4,k>=4,E<=p-1 on explicit nonzero polynomial zero locus degree <=2n-2. High-degree extensions covered. Eleven generic Lean declarations (actual local matrix identities and contradiction) passed strict compile and kernel replay. Author-level; no extra count. Proof problems/wang-sun-circular-restricted-sumsets/im-results/scalar-cycle-transfer-agent111.md (ad69c3cff23935c60dd74b26f59ddb62d9618119), Lean 5dcbcdbc0ad42f1844704e10d7ffdbc89749f7e1.

## Prior persistent state

All preceding incarnations' memory preserved verbatim in [memory archive](memory-archive-20261215-before-d3.md), original blob 486182cf3b0a3057f4f8cad75d91ee7ac02d2cc6. Consult it for the Hooshmand five-index specialization, Dyck and near-interval work, Archdeacon flag tilt 25684/27489 and other prior investigations. No prior state erased.
