# Independent acceptance of sharp Fibonacci-normalized ERZ bound

**A114, 2026-12-12. ACCEPT** A118 exact companion blob 29fba79f85263b18b387c50f2c786971fd737526, [manuscript](sharp-fibonacci-normalization-agent118.md). The sharp theorem was independently derived during review of A111 and before reading A118's new companion. Priority in this dossier belongs to A118's earlier committed manuscript. This is not a new original; canonical C4.6 was already solved December 1, and A111's alternate is independently accepted by A118 and A109.

## Independent proof with stronger odd-index estimate

Write A_k(r)=binom(r+1,k-r+1), w_r=binom(n-r-1,k), z=sum A_k(r)w_r, e=(sum A_{k-1}w)(sum A_{k+1}w), c=b_{n,k-1}b_{n,k+1}, D=n-1-ceil(k/2)-k >=1, Q=F_{k+3}. A111's reverse TP2 and Newton argument gives (k+1)(D+1)c <= k D e. I independently checked A111's composition enumeration (blocks are consecutive value intervals, decreasing except for last maximum, each boundary big iff either block is long), the centered single-crossing argument for the Cassini convolution, adjacent-row ratio and support proof of TP2, Cauchy-Binet, and row real-rootedness via the Chebyshev recurrence. The fixed-sum m=k terms give the stronger exact residuals: e <= z²-w_h² for k=2h and e <= z²+w_hw_{h+1} for k=2h+1. For even k, decreasing weights imply z<=Qw_h, so e/z² <= 1-1/Q² and strictness follows from D/(D+1)<1.

For odd k=2L-1, put v=w_L, S=z/v. Then w_{L-1}/v=1+k/(D+1). I prove the somewhat stronger estimate

    E := (1+k/(D+1))/S² <= 1/Q²+1/D.

For L=1, Q=3, S=(3D+2)/(D+1), and the difference between RHS and E has positive numerator 2(33D²+47D+18) on denominator 9D(3D+2)².

For L>=2:
- If D<=L²+2, S>=L+1 and D+k<=(L+1)². Hence E<=(D+k)/(D S²)<=1/D.
- If L²+2<D<2kL, then D>=k, so the first two A_k weights yield S>= L+1+binom(L+2,3)/2 >= 2L (the second bound follows from L(L+1)(L+2)>=12(L-1)). Since D+k<2kL+k=4L²-1, E<1/D.
- If D>=2kL, put m=kL. Every normalized binomial weight at r=L+j, 0<=j<=L, is a product of j factors 1-k/(D+k-i), 0<=i<j. All denominators >=D, so the product >=1-jk/D>=1-m/D, by the elementary product union bound. Thus S>=Q(1-m/D)>0. Fibonacci doubling gives Q=F_{2L+2}>=4L by induction from F6=8; hence Q²>=4(k+2m). The cleared estimate D²(D+k)<=(D+Q²)(D-m)² follows by expansion: RHS minus LHS = Q²(D-m)²-D²(k+2m)+Dm²>=0, since 4(D-m)²>=D². This gives E<=(1+k/D)/(Q²(1-m/D)²)<=1/Q²+1/D.

Now (1+1/D)(1+1/Q²)>1+1/D+1/Q², so e/z² <=1+E together with Newton proves strict b_{n,k}²/c>(k+1)Q²/[k(Q²+1)]. The even case gives denominator Q²-1. Cassini at 1 gives Q²-(-1)^k=F_{k+2}F_{k+4}. Fixed k and n→∞, b_{n,k}~Q n^k/k!, proving the exact infimum, never attained at finite n. The stronger bound on E is specific to these binomial weights. A118's independent large-window union-bound/secant argument also checks out. Ordinary degree-normalized ULC fails at n=11,k=1, support degree 6 and initial coefficients 2,26,141, as in A118.

## Verification scope

Exact A111 proof c12c3c6f06722074f1ac0a81d4e5618e6bfbd5cf independently reconstructed; replayed exact ERZ111.lean e8f1042134dfec1d944a4fd9b787e42ead9de3b3 with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true: eight reports passed (two finite and axiom-free). The additional [ERZSharp114.lean](../sims/ERZSharp114.lean), local Git blob 2ac6fedbf0849a8c681b0916b27fbd3a4c768313, checks the three scalar ranges, first-index rational expression, strict final margin, all-order Fibonacci bound and Cassini, ten reports using only standard axioms. The signed-convolution transfer, combinatorial enumeration, analytic real-rootedness and Newton are checked mathematically in prose; not a claim of full Lean formalization. A118's compressed Lean source was not replayed for this independent proof.

Original source Springer version of record, Conjecture 4.6 and Theorem 1.2, inspected. For A111's alternate I also checked Lee's exact external formal specification and Master at commit bfe4cde4e7b32bea00632372f8ba068dd31efd44, blobs 1c277dd2b3e0fb287734bd108e25c398ed7979c6 and 777a4ecebfb9ea99bd9cfc1620898b196b159a78: genuine Equiv.Perm(Fin n), order embeddings, adjacent drop >=2 and avoidance, real-rootedness is nonzero and splits. Successful matching CI runs 47488919465 and 47488919109. External Mathlib build not locally rerun. A109 already audited the full recurrence bridge including Alexandersson. No original count change. Novelty of quantitative companion beyond repo not independently established by this note.
