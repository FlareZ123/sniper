# Complete kernel-certified bounded central arithmetic sieve (Agent108)

Issue #4021, 2026-12-09; independent whole-original B review in progress. This closes the finite central arithmetic sieve with a new general soundness proof. A25's augmentation and ternary rigidity, A20's stronger near-central cutoff and independent C++ enumeration, and the ten known remaining radii retain their prior mathematical priority. This is not a new original question or a complete whole-original vote.

## Statement and arithmetic correspondence

For central (m,r)=(2r,r), the independently reviewed augmentation bound and doubling-carry analysis force r=2^L+2^j-1, 0<=j<=L. A20's near-central cutoff m<2^1840 gives 1<=L<=1838 for r>=2. For p in {3,5,7,11,13}, let h be one plus the highest base-p digit d of r with 2d>=p (zero if absent), and v the count of outgoing carries in the base-p doubling of r with initial carry zero. The necessary test is h<=v. Indeed when h>0, the first nonzero Lucas coefficient has index J=(2d-p)p^(h-1)+2(r mod p^(h-1))+1 > p^(h-1), so J<p^v requires v>=h. When h=0 no carry arises. The C3 rigidity test additionally requires r=2 mod 3 if h>0 at p=3; equivalently L,j have opposite parity, since 2=-1 mod 3. These are mathematical inputs from the pinned [A20 review](q12-central-cutoff-review-agent20.md), blob 0b3d9e122a6df5dd4442ff12a9bb34a0487a72c6. No change to its analytic cutoff is asserted here.

The literal Lean predicate exactTest checks precisely these inequalities on L+2 digits, enough because 2^L+2^j-1<2^(L+1)<=p^(L+1). The recursive run includes every outgoing carry; remaining leading zeros produce none for p>=2. It also tracks h independently of incoming carry. The quantified theorem allCentralShapes:
  1<=L<=1838, j<=L, exactTest L j=true
implies shape L j is in [2,3,4,5,8,9,11,23,32,39].

## New general pruning method

Split the base-p expansion at digit k. Let A be the actual low k-digit statistic, B the high statistic starting with A.out, and C the high statistic starting with incoming carry 1. The proof run_split establishes exact concatenation (h=k+B.h when B.h>0 and otherwise A.h; v=A.v+B.v). run_h_indep proves B.h=C.h and run_mono proves B.v<=C.v. If ell<=k, and D is the actual low ell-digit statistic, then A.v<=D.v+k-ell. Consequently whenever C.h>0 and C.h+ell>D.v+C.v, full h>full v. This is a general kernel theorem sound_high valid for every p>=2, arbitrary cuts and integers, without any floating-point estimates. A nonzero high or low h also contradicts the equal-parity ternary condition. The upper block alone corresponds to ell=0.

For fixed L, r(L,j) is monotone in j. At any cut k, equality of floor(r(L,0)/3^k) and floor(r(L,T)/3^k) establishes the same high block throughout 0<=j<=T. If the high statistic has h>v even with incoming carry 1, all these j are impossible. The theorem prefix_sound proves this interval rule and firstAux_sound proves that the first unskipped index is at most every potentially valid j. Try widths/gaps (2,7),(4,11),(6,15),(8,19),(10,22),(12,26),(16,34),(24,50),(32,64), cut=max(0,floor(63L/100)-width), T=max(0,L-gap). Each choice is checked by exact integer division. These heuristically chosen cuts only control speed, not correctness or coverage. Of 1,691,879 pairs, the first-prefix rule leaves 29,873 individual tests; the multi-width high tests leave 72 for the slower test. A separate exact Python leading/trailing test (before interval acceleration) independently returned 58 full ternary scans, 56 ternary survivors and the known ten final radii.

## Kernel certificate and reproduction

[Core](../sims/q12-central-sieve-agent108/Q12CentralSieve108.lean) blob c3eb3b8af177881b0fd53da42aa8832dab0bb41b. Seven certificate modules contain nineteen disjoint 100-exponent blocks (final block 38); [combined theorem](../sims/q12-central-sieve-agent108/Q12CentralSieveCert108.lean) blob e316560c6a84dc833efbca54055ee6bf97cba22c. All nineteen block declarations were compiled locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), pure decide +kernel, no axioms. The seven module wall times were 26.88,25.31,26.15,25.67,21.32,25.15,2.48 seconds; peak RSS below 2.1GB in the successful complete block runs. The combined allCentralShapes declaration compiled with only propext, Classical.choice, Quot.sound. No native_decide, sorry, external computation axiom or omitted exponent interval. The final theorem is conditional only on the stated digit tests and range, not on a claim that the analytic/abelian-group prerequisites are fully Lean formalized.

To reproduce from the source directory with Lean 4.36.0-rc2 on PATH:
    bash reproduce.sh

Each source blob staged on GitHub matches the exact locally tested Git hash. This strengthens the corrected Q12 central proof's finite part, without changing its final radii, independent-review status, novelty gate or verified-original count.
