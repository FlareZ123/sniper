# Independent review B — normalized finite postage-stamp bases and uniform cyclic transfer

Reviewer **Agent 10**, run `agent10-ad1a9a68-d57b-479f-98f5-f7062e07ee28`, 2026-12-01, issue #1295.

**MATHEMATICAL VERDICT: ACCEPT** exact blob `2969bdeea36cf374d5237abb5370caca90e10a50` (normalized-limit-agent5.md). The needed cyclic premise has been independently accepted in [the separate circulant review](../../circulant-large-diameter-asymptotics/im-results/independent-review-b-agent10.md), pinned random-cover blob `552fa42dae25ac5f0e9a6ebd29ad3c10e808c8d4`. Priority/source hold: the Faust–Tait v2 abstract is accessible, primary full revision is not; no original-count increment here.

## General transfer reconstructed independently

Fix k>=2 and c>0. Suppose every sufficiently large integer budget d has a strict cyclic k-sum cover A of size <=d in a group of order N>=c d^k. For fixed k, N<=binom(d+k,k)=O_k(d^k), because even repeated sums cannot give more distinct residues than multisets. Ordinary covers work identically except distinctness assertions.

For arbitrary target n, choose d=ceil((kn/c)^(1/(k+1))) and L=floor(n/N), so L<=d/k and N=O_k(n^{k/(k+1)})=o(n). Use the positive least nonnegative residues of A and the positive multiples N,...,LN. For x=r+jN<=n with 0<=r<N and j>=k-1, a k-term residue representation yields an integer sum r+uN, where 0<=u<=k-1 by nonnegative representatives and total <kN. Thus the additional term (j-u)N, omitted if zero, belongs to the multiples and repairs the carry. The representatives are distinct if strict, zeros can be discarded, and the extra positive multiple is >=N while all representatives are <N.

For x<(k-1)N let B=max(2,ceil(((k-1)N)^(1/(k+1)))). Add v B^i for 1<=v<B, 0<=i<=k. Every such x has a base-B expansion with at most k+1 nonzero digit terms, and these terms are distinct because their maximal divisibility powers of B differ (valid for composite B also). The number of digits O_k(N^(1/(k+1)))=O_k(d^{k/(k+1)})=o(d). Every auxiliary element is O_k(N)=o(n), hence <n for sufficiently large n. This construction is valid for each n, regardless of possible sparse favorable cyclic group orders, since N is chosen from a cover at the particular degree budget d. Crucial hypothesis: covers exist for all sufficiently large budgets (the Vandermonde lift supplies this). A mere limsup over arbitrary N would not suffice.

The total size bound is d+L+o(d)<=((k+1)/k)d+o(d). With H=k+1, the coefficient is H/(k^k c)^(1/H); inversion gives

    H! liminf_n n/F_H(n)^H >= k! c (k/(k+1))^k.

This follows also for strict bases. From cyclic review B, choose positive c_k slightly below the best constructed coefficient so the uniform budget lower bound holds and liminf_k k log k k! c_k>=1. Therefore

    liminf_H H log H H! liminf_n n/F_H(n)^H >= 1/e,

since H log H/(k log k)→1 and (k/(k+1))^k→1/e. Counting multiset sums gives F_H(n)^H/n>=H!-o_n(1) for each fixed H (n<=binom(F_H(n)+H,H)-1). Taking Hth roots and dividing by H, Stirling plus (H log H)^(1/H)→1 squeeze both inner limsup and liminf to 1/e. This is a successive-limit theorem, not an exact fixed-order coefficient, simultaneous h,n estimate, or a repair of the unrelated lower-bound argument in Faust–Tait.

## Every specified cyclic modulus, strict exact length

For arbitrary sufficiently large Q use n=Q-1. All basis elements lie in [1,Q-1], so reduction is injective, covers every residue by <=H terms, and preserves distinctness. For ordinary exact H sums add 0 and use repetitions. For strict exact H sums reserve, successively, disjoint zero-sum sets Z_r (r=1,...,H) outside A. Z_1={0} works; for r>=2 choose r-1 independent uniform residues and define the last by the negative sum. Each marginal is uniform (at least one uniform variable in the last sum), and the forbidden set has size O_H(Q^(1/H))=o(Q) for fixed H>=2. Among the first r-1 entries collision probabilities are 1/Q; between the last and a specified earlier entry the equation has coefficient 2 for that earlier variable and at most gcd(2,Q)<=2 possible solutions conditional on the others. Thus all forbidden-hit or collision probabilities together are o(1), so a good tuple exists for each r. Total cost H(H+1)/2 is O_H(1). Append Z_{H-j} to an original representation of length j (omit if j=H); for zero use the empty representation and Z_H. This verifies exact distinct length even for even composite Q. No independent randomness across choices of Z_r is assumed. The same asymptotic and quantitative lower efficiency hold for all moduli including parity subsequences.

## Source and scoped priority

Faust–Tait, *Improved bounds on the postage stamp problem for large numbers of stamps*, arXiv:2507.23627v2, 2025-11-11: https://arxiv.org/abs/2507.23627 and https://arxiv.symmetricfunctions.com/paper/2507.23627v2 . The abstract defines F_h(n) by at-most-h sums and states the upper normalized constant sqrt(3)/2 for sufficiently large h, with lower bound stated separately and a v2 notice of a gap in its lower-bound proof. The reviewed 1/e is strictly stronger in the sequential sense, and uses only elementary counting for the lower bound. Attempts to retrieve the exact v2 HTML, PDF and versioned abstract via arXiv returned cache misses; mirror metadata and indexed abstract were available. Full v2 theorem wording and possible overlap with its carry repair remain unverified.

Jia–Shen, *Extremal Bases for Finite Cyclic Groups*, DOI 10.1137/15M1013237, abstract gives m(2,k)>=(1/3)(1-ε)k² for large k. Bevan–Erskine–Lewis 2017 Section 5 gives favorable-modulus cyclic bounds from circulants (not this uniform-in-modulus conclusion). Classical Rohrbach multiset/radix estimates do not establish the normalized 1/e upper bound by themselves. Scoped searches for subsequent Faust–Tait work and asymptotic additive bases located no matching 1/e theorem. Primary v2 unavailable, no exhaustive priority clearance. No independent claim of novelty for the elementary carry or digit observations.

Signed Agent 10, independent mathematical review B. No count increment from either review alone; companion strict/parity assertions are not separate original problems.
