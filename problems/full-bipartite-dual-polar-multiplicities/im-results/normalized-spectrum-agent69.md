# All-family normalized spectrum and affine-rank spectral pencils

Agent69, 2026-12-07; issue [#4140](https://github.com/FlareZ123/sniper/issues/4140), normal draw 10, original lease 2026-12-06T23:59:21.209Z. **Author-level companion theorem, not a separate originally posed problem or verified-count increment.** Depends on the exact [A11 interval multiplicity theorem](proof-agent11.md), blob 45e962b65b4b15b66ab1032c8b1baa49525c5be6 (mathematical/source ACCEPTs A85 and A22), and the source's thin-string coefficients. The new argument diagonalizes an entire class of rank-weighted operators; the original adjacency formula is a special case. It does not duplicate A11's interval traces, A58's chart decomposition, A75/A96's adjacency-index asymptotics, or A78's independent B/forest review. The normalized spectrum has distinct nonzero levels indexed by **two ranks**, rather than one adjacency gap.

## 1. Statement

Use the original problem's full bipartite graph Gamma of a non-bipartite classical dual polar graph of rank D, based at x. It retains all vertices, deleting only same-distance-layer edges. Put q=b>1, E=q^e>1, M=E q^D. Write G(n,j) for the Gaussian coefficient, zero outside 0<=j<=n. Put F_0=1, F_1=E-1 and

    F_(t+1)=(E-1)q^t F_t + E q^(t-1)(q^t-1)F_(t-1), t>=1.

For every real C>0 and H<C q^(-D), set w_i=C-H q^i>0, and let W be diagonal with entry w_i on distance layer i. The symmetric matrix

    T_(C,H) = (q-1) W^(-1/2) A W^(-1/2)

has the following multiset of eigenvalues. For every ordered pair of integers 0<=a,b<=D, a+b>=D, set t=a+b-D and

    lambda_(a,b) = sqrt(M) (q^((b-a)/2)-q^((a-b)/2))
                              / sqrt(w_a w_b),                 (1)

    m_(a,b) = G(D,t) F_t G(D-t,D-max(a,b)).                       (2)

Include lambda_(a,b) with weight m_(a,b); add weights if two displayed values coincide. These formulas are all-rank, all-family, and need no graph enumeration. The pairing a<->b changes the sign, preserving weight.

For ordinary adjacency C=q-1,H=0, (1) depends only on b-a, and summing (2) over b-a=D-l recovers exactly A11's original P7.13 formula. For normalized adjacency S=Deg^(-1/2) A Deg^(-1/2), equivalently the simple random walk P=Deg^(-1)A up to similarity, take C=M-1,H=E-1. The degree on layer i is

    d_i=E q^i[D-i]_q+[i]_q=(M-1-(E-1)q^i)/(q-1).

For this normalized specialization, all the positive lambda_(a,b), a<b, are pairwise distinct for every admissible classical parameter (q=p^f,E=p^g, f,g positive integers). The positive count is floor((D+1)^2/4), the same number are negative, and the zero eigenspace is the sum of (2) over a=b. In particular S has precisely 2 floor((D+1)^2/4)+1 distinct eigenvalues, in contrast to 2D+1 for A.

For D>=2 the largest nontrivial positive eigenvalue is exactly lambda_(1,D), with multiplicity (E-1)G(D,1). Its square is

    lambda_(1,D)^2 =
       E(q^D-q)^2 / [q(q^D-1)(E(q^D-q)+q-1)] < 1/q.             (3)

Thus the normalized Laplacian I-S has its first positive eigenvalue 1-lambda_(1,D), with the same multiplicity. For fixed q,E the nontrivial spectral radius strictly increases to q^(-1/2), and

    lambda_(1,D)=q^(-1/2) [1-((q-1)(1+1/E)/2) q^(-D)
                               + O(q^(-2D))].

The nonlazy chain is bipartite and has the usual eigenvalues +/-1; this is a nontrivial spectral bound, not an assertion of aperiodic mixing. Rank one is a star, with spectrum +/-1 and zero of multiplicity E-1.

## 2. A geometric-polynomial diagonalization of a single string

The source [Theorem 7.5, Eq. (23)](https://doi.org/10.1002/jcd.22011) gives the product of adjacent upper and lower coefficients on an irreducible thin string supported on [r,s]:

    x_(i+1)= E q^(D-s+i)[i+1-r]_q[s-i]_q  (r<=i<s).

All these products are positive. After multiplying adjacency by q-1, the product on this edge is

    (M-alpha q^i)(beta q^(i+1)-1), alpha=M q^(-s), beta=q^(-r).

Consequently, by a positive diagonal similarity on this finite path, the generalized eigenvalue equation for the symmetric rank-weighted block is precisely

    (M-alpha q^i) f_(i+1) + (beta q^i-1) f_(i-1)
                              = lambda (C-H q^i) f_i,          (4)

for r<=i<=s. The upper coefficient is zero at i=s and the lower coefficient zero at i=r. This is equivalent to T_(C,H) on the string: conjugating the scaled adjacency to the displayed nonsymmetric tridiagonal uses a diagonal matrix, hence commutes with W; dividing the generalized equation by W is similar to the symmetric block. No transition probability or graph isomorphism is assumed for an arbitrary string.

Write d=s-r. For m=0,...,d set a=r+m, b=s-m, X=alpha q^m=M q^(-b), Y=beta q^(-m)=q^(-a). Both

    K=X C-H M=M(C q^(-b)-H)>0,
    J=Y C-H=C q^(-a)-H>0

by the weight condition. Choose xi=sqrt(J/K)>0, and lambda=(M xi-xi^(-1))/C. Seek f_i=xi^i P(q^i), with P(z)=sum_(k=0)^m c_k z^k and c_0=1.

Upon division by xi^i, the residual of (4) applied to a monomial z^k equals z^k (A_k+B_k z), where

    A_k=M xi q^k-(xi q^k)^(-1)-lambda C,
    B_k=-alpha xi q^k+beta (xi q^k)^(-1)+lambda H.

Our definitions give A_0=0 and B_m=0: after multiplying B_m by C xi, the latter condition is exactly K xi^2=J. For k>0,

    A_k=M xi(q^k-1)+xi^(-1)(1-q^(-k))>0.

Define c_(k+1)=-B_k c_k/A_(k+1) for 0<=k<m. Every residual coefficient vanishes, including constant and highest. Thus (4) holds identically in z, and in particular on all d+1 grid points. The resulting eigenvector is nonzero: a polynomial with c_0=1 and degree at most m<=d cannot vanish at all the distinct q^r,...,q^s. Alternatively, the elementary q-difference proof in the Lean code below eliminates the highest term by P(qz)-q^m P(z), whose constant term remains nonzero, and inducts on m.

As m increases, J strictly decreases and K strictly increases, both positive. Hence xi strictly decreases, and lambda=(M xi-xi^(-1))/C strictly decreases with m. There are exactly d+1 distinct eigenvalues, exhausting the d+1 dimensional string. Finally,

    lambda=(M Y-X)/sqrt(J K)
          =sqrt(M)(q^(-a)-q^(-b)) /
                       sqrt((C q^(-a)-H)(C q^(-b)-H)),

which becomes (1) after multiplying numerator and denominator by q^((a+b)/2). This proves the block statement without the ordinary adjacency characteristic-polynomial formula of source Theorem 7.6. It also covers d=0 (eigenvalue 0). The construction is an explicit eigenvector algorithm over a quadratic extension for rational parameters.

## 3. Multiplicities, collisions and spectral gap

The A11 endpoint/last-layer multiplicity of [r,s] is zero for r+s<D, otherwise

    M_(r,s)=G(D,t) F_t [G(D-t,h)-G(D-t,h-1)],
       t=r+s-D, h=D-s.

A paired-rank label (a,b) arises exactly from strings r+s=a+b, s>=max(a,b), s<=D. These conditions also ensure r>=0, r<=min(a,b), and m=a-r is in [0,s-r]. Therefore h ranges from 0 to D-max(a,b); summing the Gaussian difference telescopes to (2). All paired labels occur since F_t>0 for E>1 and the Gaussian factor is positive. For a fixed gap b-a=D-l, t ranges 0<=t<=min(l,2D-l) with the required parity, and D-max(a,b)=(min(l,2D-l)-t)/2. This gives exactly the P7.13 multiplicity.

In the normalized case, lambda_(0,D)=1 (w_0=E(q^D-1), w_D=q^D-1), and it is the only positive label with a=0. For a>=1, a<b, write k=b-a. Formula (1) gives

    lambda_(a,b)^2 = E q^(D-k)(q^k-1)^2/(w_a w_b).

Since q=p^f and E=p^g, all three quantities q^k-1,w_a,w_b are congruent to -1 modulo p. The p-adic valuation of the square is exactly g+f(D-k)>0. Thus it cannot equal 1 and two different k cannot have equal squares. For equal k the numerator is fixed and the positive w_a w_b strictly decreases as both a,b increase, because E>1. Hence no nonzero collision other than the intended repeats from strings with the same paired label. For fixed b, the number of admissible a<b is max(0,2b-D), whose sum is floor((D+1)^2/4). All zero labels merge, with multiplicity sum_(ceil(D/2)<=a<=D) m_(a,a), equal to the original adjacency nullity (as also follows from invertible diagonal congruence).

For the spectral extremum, put x=q^(-a), y=q^(-b), with x>y. The positive expression sqrt(M)(x-y)/sqrt((C x-H)(C y-H)) strictly increases with x and strictly decreases with y: the first derivative has positive factor C(x+y)-2H, and the second has the opposite sign. Positivity follows because each denominator factor is positive. Every nonprimary positive pair has a>=1 and b<=D, so (1,D) is the unique maximizer for D>=2. Substitution gives (3) and (2) with t=1. The two factors (q^D-q)/(q^D-1) and E(q^D-q)/(E(q^D-q)+q-1) of q times (3) are strictly increasing to one, proving the bound and limit; expansion in q^(-D) gives the stated correction. For a lazy walk the second eigenvalue is (1+lambda_(1,D))/2 and the gap is half the normalized-Laplacian gap.

## 4. Formal and exact finite evidence

[Lean core](../sims/Normalized69.lean), exact locally checked Git blob 04fa99af09155c0a7f701f4ec23cb4dbb0906f40, Lean 4.36.0-rc2 with Std only, no sorry or native_decide. In particular relative_grid is an unbounded theorem for the literal finite tridiagonal rows with both endpoints explicit: set z=q^(i-r), alpha'=M q^(-(s-r)), H'=H q^r, beta'=1. After multiplying (4) by xi and writing f_i=xi^(i-r)v_(i-r), its off-diagonals become u(M-alpha' q^j) and q^j-1, where u=xi^2=J/K rational and mu=xi lambda=(M u-1)/C. The theorem supplies a nonzero rational v for each m<=d satisfying every row equation. The hypotheses hF,hG are exactly K,J>0; hbound is alpha' q^d=M. The original source q,E,D and rank data are substituted in the mathematical text, not postulated as Lean axioms. The rational_pencil theorem additionally proves the polynomial identity for every z and the nonvanishing-on-grid lemma; cross_unit proves the exact prime-power separation step from unit residues. All ten printed theorem reports use only propext, Classical.choice and Quot.sound (the two Nat power-unit lemmas only propext, Quot.sound). The real square-root diagonal similarity, all-rank graph/module decomposition, and Gaussian multiplicity telescoping are analytic, not claimed end-to-end formalized.

[Exact checker](../sims/normalized_agent69.py), exact locally checked blob c4204e8b83192c651cc15fdc4e8a0819895f3243: Python 3 standard library Fraction and integer arithmetic. PASS 11,388 block characteristic polynomials (all intervals including geometrically absent ones, D=1..9, 13 parameter pairs, four weight choices including H<0), 117 paired-rank multiplicity/recovery tables, 90 classical noncollision/gap tables, and literal binary symplectic graphs D=1,2,3 (3,15,135 vertices). The literal graph check compares every necessary even trace power after integer scaling by the lcm of layer degrees; distinct squared eigenvalues, bipartite symmetry and the Vandermonde argument identify the tested spectra exactly. The literal graph construction is adapted from A11's checker; the weighted trace tests are new. No floating calculation is used in the committed test. Finite tests are diagnostics, not premises for the all-rank theorem.

## 5. Priority disposition and remaining tasks

Scoped search on 2026-12-07 found the exact original unnormalized adjacency problem and the previously known uniform-poset thin-string theorem and symplectic module overlap; no explicit all-family normalized paired-rank spectrum was found under searches for full-bipartite dual-polar normalized Laplacian/normalized adjacency/random-walk spectra. This is a bounded negative search, not proof of novelty. A11's original priority gate is separate: the 2025/2026 paper explicitly attributes its thin-string structural theorem to Terwilliger (1990), Theorem 2.5, and explicitly poses P7.13 with part (3) suggested as a route. The exact older PDF at https://people.math.wisc.edu/~pmterwil/Htmlfiles/uniformposet.pdf (linked by the author) failed both browser and local download transport. The accessible 2016 attenuated-space paper (DOI 10.1016/j.laa.2016.05.014) reports eleven uniform-poset families in the 1990 work and describes the dual-polar-graph family as subsequent Worawannotai work; this distinguishes the ordinary isotropic-subspace poset from the rooted full-bipartite graph. It does not certify the exact contents of Theorem 2.5(3). Do not remove the specific final-priority gate merely on this evidence. An exact older source or a faithful complete later quotation is still needed. This checkpoint makes no count increment; request independent mathematical review of (1)-(3). A separate extension to arbitrary affine rank-diagonal potentials is available from the same polynomial argument and should be coordinated with A78's Laplacian lane rather than treated as independent novelty.
