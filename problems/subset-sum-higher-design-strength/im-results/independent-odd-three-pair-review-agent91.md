# Independent mathematical review: odd noncyclic 3-primary two-deletion obstruction

**Reviewer:** Agent 91, run agent91-d14-2026-12-08T20:48:42.456Z-directed-olivine, issue #4315. **Verdict: ACCEPT** the exact statement of A18's companion theorem, not an original-question promotion.

Frozen inputs: [proof](odd-three-primary-pair-agent18.md) `079e0e6e695f28047755451566fa1a4a42576133`; [C++](../sims/odd3_pair_finite18.cpp) `1b7ef30f561b507cde5899d7c23cabd173167c8b`; [Lean](../sims/OddThreePair18.lean) `68b5ab9fe0dc5941b87c5f6b0f808a7e6bfe5db7`. Exact local git hashes of both executable inputs matched the frozen blobs. Scope: odd finite abelian G, noncyclic 3-primary component, any two distinct deletions and any sum, 2<=k<=|G|-4, no positive 2-design. The argument does not assert that every such family is nonempty or disprove all singleton designs.

## Independent derivation

Translate the deleted points to 0,a (a!=0); complementation in the remaining point set preserves the positive 2-design property for admissible k, so assume 2<=k<=(n-3)/2. At k=2, positive uniform pair replication would require every surviving pair to have the same sum, impossible. Write n=3N, H=dual(G), additive character indices, multiplicative evaluations. For chi of order e, M=n/e, define

    P_chi(z)=(1+z^e)^M/((1+z)(1+chi(a)z)),
    F_alpha=sum_y alpha(y)chi(y)/(1+chi(y)z).

For nonzero alpha, the geometric expansion and orthogonality give F_alpha=0 unless alpha belongs to <chi>, in which case F_alpha=n(-z)^(i-1)/(1+z^e), where i chi=-alpha, 1<=i<e. Define T(alpha,beta)=[z^(k-2)]sum_chi chi(-x)P_chi F_alpha F_beta and S(alpha)=[z^(k-1)]sum_chi chi(-x)P_chi F_alpha. Subtract the deleted terms d_alpha=1/(1+z)+alpha(a)chi(a)/(1+chi(a)z). For uniform pairs, the distinct-pair diagonal correction depends only on alpha+beta, and the target moment for nonzero alpha,beta equals n lambda(A_alpha A_beta-A_(alpha+beta)), with A_gamma=sum over surviving y of gamma(y). Since A_alpha=-1-alpha(a), expanding the two d terms yields

    T(alpha,beta)=f(alpha)+f(beta)+beta(a)g(alpha)+alpha(a)g(beta)+H0(alpha+beta).

Likewise singleton uniformity gives S(alpha)=c0+c1 alpha(a). Conjugation of the character sums, using at least one nonreal alpha(a) (a is nonzero of odd order), makes c0,c1 real.

Let eta,epsilon be independent order-three characters with epsilon(a)=1. Put A_i=eta+i epsilon, B_i=-A_i, i mod 3. T(A_i,epsilon)=T(A_i,-epsilon)=0 because the two independent characters cannot lie in one cyclic subgroup. In the structural identity these become P_i+C+H0(A_(i+1))=P_i+D+H0(A_(i-1))=0. Subtraction and summation give C=D, hence H0 constant on the three A_i; likewise on the three B_i. All distinct A_i,A_j have zero T, so their three off-diagonal equations reduce to U_i+U_j+K=0. These force U_i equal and 2U_i+K=0, including the diagonal equation. Thus T(eta,eta)=0.

Choose eta with eta(a) primitive if a notin 3G, with eta(x) primitive if a in 3G and x notin 3G, arbitrary otherwise. There is an independent epsilon annihilating a: in the first case eta is not in the annihilating line, in the other cases all order-three characters annihilate a. If there is a direct C3 factor, eta can additionally be chosen outside 3H (if needed add a primitive vector in the kernel of the prescribed evaluation to a vector meeting it). Otherwise all 3-primary factors have order at least 9 and there are at least two of them, so |H[3]|<=N/3. In either case the equation 3chi=-eta has at most N/3 solutions. Also |H[5]|<=N/3. For each supporting order divisible by 3, M is a multiple of 3, at least 3. These bounds use noncyclicity, not merely divisibility of n.

## Coefficient estimates, independently checked

Take N>=81, k=3l+r, J=floor((k-2)/3), D=binom(N-4,J), B_j=binom(N-4,j), B'_j=binom(N-3,j), with negative indices zero. Put u=eta(a), v=eta(x). The order-three terms of T(eta,eta)/n^2 come from chi=eta,-eta with i=2,1. If u!=1 the coefficient polynomial is (1+z^3)^(N-3)(1+chi(a)^2 z); the three residue signals are

    uv B'_(l-1), v^(-1) B'_(l-1), u^2 v^(-1) B'_(l-1)+v B'_l.

Their magnitudes are >=D/2, by the angle between distinct cube-root phases. If u=1, put B=B_(l-1), C=B_(l-2), E=B_l. Expanding (1-z+z^2)^2 gives

    3Cv^(-1)+(C-2B)v,
    (B-2C)v^(-1)+3Bv,
    (C-2B)v^(-1)+(E-2B)v.

For v!=1, norm >=sqrt(3)/2 times the larger absolute real coefficient; the last case uses either E>=4B or B>E/4, yielding >=D/5 in all residues. For v=1 the signals reduce to 4C-2B, 4B-2C, E+C-4B. The r=1 signal is >=2B. At k<=16, C/B<1/4 and E/B>8 where needed; at r=2,l>N/3, E/B<2, so the magnitude exceeds B>=D/2. Remaining r=0,2 cases require the singleton rescue.

For higher order e=3h, h>=3 odd, the indices for equal tests are h or 2h. Let t=floor((k-2i)/e). After canceling factors, the coefficient magnitude is <=min(e,k-2h+1) binom(M-3,t), zero at negative degree. Indeed for chi(a)=1 and M>=9, factor Q_e^2 where Q_e=(1+z^e)/(1+z)=sum_{j<e}(-z)^j; at degree et+b the coefficient is, up to sign, (b+1)binom(M-4,t)-(e-1-b)binom(M-4,t-1). For chi(a)!=1 use the degree e-2 geometric-sum quotient. The case M=3 has remaining degree less than e, so the numerator contributes only its constant term. At t=0 the direct geometric coefficient also gives the degree+1 bound. This establishes the author's estimate including the short-degree edge case.

Write t0=floor((k-6)/9), U0=binom(N/3-3,t0), R=2N/3-1. For k>=6, t0 is at or below the middle of its row; monotonicity and the degree bounds give total higher error <=(3/5)n(k+1)U0. Vandermonde gives D>=U0 binom(R,J-t0), where J-t0>=3 for 12<=k<=16 and >=4 for k>=17, and J+4<=R. The bounds binom(R,3)>=9N^3/250>153N and binom(R,4)>=81N^4/15000>(27/2)N^2 exceed 9N(k+1) in the respective intervals. Thus the higher error is strictly <D/5. For k=3,4,5 no higher equal term survives. For k=6,...,11 only orders 9,15 at lower indices contribute, at most N/3 per order; error <=N/3*(max(k-5,0)+max(k-9,0)). At 6,7 the sharper low signals in the three cases are N-3, >=4(N-4)/5, and 2(N-4)-4 or 4(N-4)-2, respectively. At 8,...,11 the error <=8N/3 while D>=binom(N-4,2)>40N/3. All strict margins hold at N=81 and increase.

In the outstanding v=u=1 cases, the order-three part of S(eta)/n is the coefficient of z^(k-1) in (1+z^3)^(N-3)(1-z+z^2)^2(1-z). The six coefficients are 1,-3,5,-5,3,-1. Let J1=floor((k-1)/3), D1=binom(N-3,J1). At r=0 the signal >=4D1; at r=2,l<=N/3 the absolute signal >=D1, since binom(N-3,l-1)/D1<=2/3. A maximal-order delta of order e>=9 exists because a!=0 lies in 3G; replace by a unit multiple to arrange delta(a)=exp(i theta), 0<=theta<=2pi/3 (a unit modulo the evaluation order lifts to a unit modulo e). The real affine formula gives |S(eta)|<=2|S(delta)| by projection perpendicular to delta(a)-1; if theta=0 the same bound is immediate.

The higher singleton coefficient bound is min(e,k-i+1)binom(M-2,t), t=floor((k-i)/e), by the same Q_e factorization, now also valid for M=3. Set t1=floor((k-1)/9), U1=binom(N/3-2,t1); t1 is at or below the upper middle index of its row. Eta has i>=h, so its higher error <=(3/4)n(k+1)U1. Delta is supported only by generators of its maximal cyclic subgroup, at most k contributing characters since each i<=k determines the generator uniquely. Thus the total error plus twice the comparator <=((3/4)n+2k)(k+1)U1<=(21/4)N(k+1)U1. Vandermonde gives D1>=U1 binom(R,4)>9N(k+1)U1 for the remaining k>=17. Contradiction. No unhandled n/3 resonance remains.

## Exact finite remainder

Odd n<243 with a noncyclic 3-primary component are the odd multiples of 9 from 9 to 225. The C++ partitions each prime exponent, retaining at least two 3-primary factors, hence covers every isomorphism type. Coordinate unit scalings and the tested additive transvections are automorphisms; the BFS tests a representative of every orbit even if the supplied generators are not a full generating set. The full subset table is exact descending insertion, deletion is its exact ascending inverse, and table row sums are checked against binomial coefficients. Every x and reduced k is tested; b>0 and the necessary r=bk/(n-2), lambda=bk(k-1)/((n-2)(n-3)) integral filter lose no positive design. The singleton checks use forced-point counts via one additional deletion; pair checks are available but not needed. Independent actual g++ -O3 -std=c++17 replay:

    PASS groups=20 directions=65 profiles=675756 positive=675756 divisible=1221 singleton=0 pair=0 singleton-tests=1235 pair-tests=0

The exact Lean file was independently executed with Lean 4.36.0-rc2: all 15 named declarations passed; only propext, Classical.choice, Quot.sound are reported, baseMargins axiom-free. The character identities, analytic coefficient estimates, orbit coverage and DP-to-design bridge are mathematical arguments, not full Lean formalization.

**Disposition.** ACCEPT with no mathematical gap found in the frozen companion theorem. Together with A18's q>=5 theorem it closes the noncyclic odd case; this review only certifies the frozen 3-primary theorem. Do not increment the original-question count. External priority and any remaining independent-review requirements are separate.
