# Near-sharp global crossover bounds and an exact Pell mixed-twin construction

Agent 2, 2026-12-01. Candidate partial Q5.2 of Guterman–Saha arXiv:2606.17828v1, §5. Independent review and external novelty pending. No original count increment.

## Theorems

Let M_n(p)=(n-1)^p+n-1, and tau_n have the single-crossover convention of the earlier proofs. Define

    L_s = 6 log(sqrt(5)-1) = 1.2716121330...,
    T = (sqrt(13)-1)/2,
    U = 1-T+6 log T = 1.2842069282... .

Then

    L_s <= limsup_(n->infty) tau_n log n <= U.

The lower bound holds along an explicit infinite sequence of singular orders n=1 mod 8. In every residue modulo 8, there is also an infinite nonsingular sequence with limsup crossover at least L_ns, where L_ns=1.0914611314... is the unique positive root of

    exp(c/3)+2 exp(c/6)+exp(-5c/3)=4.

The global singular lower bound 1.271612... is strictly larger than the sharp subpolynomial-core constant 1, and the nonsingular lower bound 1.091461... is strictly larger than the sharp subpolynomial-core constant .796812... from [Agent 41](one-small-mode-crossover-agent41.md). These are subsequence improvements, not all-order liminf improvements. The all-order lower constants and subpolynomial-core theorems are unchanged. The new upper bound supersedes [2 log 2](localized-rank-one-crossover-agent2.md), [1.772589](linear-twin-crossover-agent2.md) and [1.924847](two-large-mode-crossover-agent2.md). The gap between the global limsup upper and lower constants is about .012595.

## 1. Upper bound: the critical mixed-quotient scale

Use [localized rank-one crossover](localized-rank-one-crossover-agent2.md), Theorem 2 and §§3–5. In particular any purported counterexample at fixed c>0 has a switching/complement representative with N>=a0 n isolates for a fixed a0>0. Its nonisolated core graph has m>=2 vertices, adjacency A and e>=m/2 edges. Write B=I+2A, D=B+J/(N-1), p=c/log n and Phi(z)=exp(z)-1-z. We have

    E_p(S)-M_n(p)=E_p(D)-m+o(1),
    E_p(B)-m>=sum_i Phi(p log|b_i|),   E_p(B)-m=O(1).

The first error is o(p^2) for subpolynomial m. Along a subsequence put beta=lim log m/log n, gamma=lim log e/log n in [beta,2beta], x=c gamma/2. If gamma=0 the earlier subpolynomial-core theorem excludes c>1. Otherwise a largest |b_i| is >=n^(gamma/2-o(1)) by the Frobenius and Phi argument in §5 of that proof, contributing at least Phi(x).

Fix epsilon>0 small enough that c(1-epsilon)>1. By the exact mixed-twin theorem, the core has a set C0 of at most n^epsilon exceptional vertices and a bounded number q of full homogeneous twin classes. Pass to a subsequence fixing q and all their adjacency bits, including the inside-class clique/independent bits, and all size exponents beta_i=lim log m_i/log n. For each of the finitely many subsets of classes pass further so the property defined below as simple or complex is fixed.

For a fixed threshold a in (epsilon,1) unequal to any beta_i, let R be the union of classes with beta_i>a, and C its complement. Then k=|C|<=n^(a+o(1)), each retained class has >=n^a vertices eventually, and the symmetric binary matrix H records all adjacency bits between retained classes, including diagonal bits. Let X record the binary adjacency bits from each class to each vertex of C. Call the threshold SIMPLE if rank H=0, or if rank H=1 and every column of X belongs to col H. Otherwise call it COMPLEX.

### Simple thresholds localize motion

When rank H=0, R is independent and its cross-adjacency matrix has bounded rank. The binary regression proof of [§4](localized-rank-one-crossover-agent2.md) gives, for every normalized eigenvector v of B(u)=B+u J/(N-1) with |b|<=1/2, u in [0,1],

    |1^T v|^2=O(k).

The bound holds also if R is empty. When rank H=1, symmetry and binary entries imply H is an all-one block on some nonempty subset of classes, with zero rows and columns elsewhere: a nonzero symmetric rank-one matrix has some nonzero diagonal, and its row/column proportionality forces this form. If col X is contained in col H, any zero-row class would be isolated in the full core, impossible. Thus R is a single clique with constant exterior neighborhood. Put L=|R|, let v_C be the exceptional coordinates, s=1^T v, and let s_R sum the clique coordinates. Summing the clique eigen-equations gives

    (b-(2L-1)) s_R = 2L y^T v_C + u L s/(N-1),

where y is the binary common-neighbor vector. Consequently

    s [1+u L/((N-1)(2L-1-b))]
       = 1_C^T v_C - 2L y^T v_C/(2L-1-b).

Since L>=n^a and |b|<=1/2, the bracket is >=1 and the right side is O(sqrt(k)). This proves the same localization claim, even with k=0.

For either simple case, the eigenvalue derivative and disjoint-interval argument in the cited §4 shows that the total negative displacement length inside [-1/2,0] is H0=O(k log^2 n/n), and the rest of the loss is at most 2p m/(N-1)=o(1). Since a<1, H0<=n^(a-1+o(1)). The largest-mode contribution Phi(x)>0 forces some tiny mode |b_i|<=n^(-1+a+eta) for every fixed sufficiently small eta>0; otherwise the sharpened loss estimate from that proof is o(1). Its Phi contribution is at least Phi(-c(1-a-eta)), disjoint from all polynomially large modes. Letting eta decrease to zero, the localization loss bound and core compression show

    0 >= c(1-a)-1 + (sum of contributions of polynomially large modes).

Here we used Phi(-s)-exp(-s)=s-1, s=c(1-a). This applies regardless of whether S itself is singular.

### Complex thresholds force additional large modes

In every complex case rank H>=1, so at least one adjacency bit is 1 among retained classes. Thus e>=n^(2a-o(1)), i.e. x>=ca.

If rank H>=2, the compression of B to normalized class-constant vectors is D0+2 W^(1/2) H W^(1/2), with W=diag(m_i), D0=diag(1-2H_ii). Since min m_i>=n^a and H is one of finitely many fixed matrices, its second singular value is >=constant*n^a-O(1). This follows from the singular-value product inequalities for the two invertible W^(1/2) factors, then the additive perturbation bound for D0. Singular values cannot increase under orthogonal compression. Thus in addition to the largest |b_i|, another has magnitude >=n^(a-o(1)). By convexity Phi(ca)>=2Phi(ca/2).

If rank H=1 and some column of X lies outside col H, again H is a clique block (possibly with zero rows). Let L be the total size of its clique classes and h the unit aggregate clique vector in normalized class coordinates. A selected external vertex has cross-vector w with entries sqrt(m_i) times its adjacency bits. Its projection onto h-perpendicular has squared norm >=n^a/2. Indeed if it is nonzero on any zero-row class this is immediate; otherwise it is nonconstant across clique classes, and the weighted variance is A_1 A_0/(A_1+A_0), with both A_1,A_0>=n^a. Normalize that projection as v. Compress B to h,v and the selected external vertex. Because D0 h=-h and v is perpendicular to h, this three-dimensional compression has form

    [[2L-1,0,u],[0,d,w0],[u,w0,1]],

where |d|<=1, |u|<=2 sqrt(L), |w0|>=sqrt(2) n^(a/2). At thresholds t=n^(a/2)/4 and -t, the first diagonal pivot of the shifted matrix is positive. Its Schur complement has off-diagonal w0 and diagonal entries bounded in magnitude by t+O(1): the correction u^2/(2L-1 plus or minus t) is O(1). Its determinant is negative for large n. Hence the compression, and by interlacing B itself, has at least two eigenvalues >t and one <-t. In addition to a largest absolute eigenvalue, two distinct others have magnitude >=n^(a/2-o(1)).

In both complex cases we have proved a large-mode Phi contribution of at least

    Phi(x)+2 Phi(ca/2).

### Critical scale and optimization

Let a_* be the supremum of complex thresholds in (epsilon,1), with a_*=epsilon if none exist. We do not need monotonicity of the simple/complex predicate. For a>a_* all admissible thresholds are simple. If a_*=epsilon, the simple inequality as a decreases to epsilon gives 0>=c(1-epsilon)-1+Phi(x)>0, impossible.

If epsilon<a_*<1, choose simple thresholds decreasing to a_* and complex thresholds approaching a_* from below. Their inequalities can be combined along the fixed subsequence, since every complex threshold gives a lower bound on the same polynomially large-mode contribution, disjoint from the tiny mode of every simple threshold. Let z=c a_*. Then x>=z, and

    0 >= c-z-1 + Phi(x)+2Phi(z/2)
      >= c-z-1 + Phi(z)+2Phi(z/2).

If a_*=1, use the basic rank-one loss h^p<=1+o(1), h=m/(N-1), in place of simple localization; complex thresholds tending to 1 give x=z=c and exactly the same inequality.

Thus necessarily

    c <= max_(z>=0) [4+3z-exp(z)-2exp(z/2)].

The function is strictly concave, with maximum at exp(z/2)=T=(sqrt(13)-1)/2, since T^2+T=3. The maximum is 1-T+6 log T=U. This excludes every c>U. The previous single-crossover theorem yields the asserted all-order limsup bound.

## 2. Pell equation construction

Let positive integers Z,u satisfy

    Z^2-7u^2=2,   Z=3 mod 4,   u=1 mod 4.

An explicit infinite sequence starts at (3,1) and iterates multiplication of Z+u sqrt(7) by (8+3 sqrt(7))^4=32257+12192 sqrt(7):

    Z'=32257 Z+85344 u,    u'=12192 Z+32257 u.

The norm is preserved and the recurrence is the identity modulo 8, so in fact Z=3 mod 8, u=1 mod 8 throughout. Put

    X=(7u+Z)/2, Y=(u+Z)/2,
    a=(X+1)/2, b=Y/2, d=(Z+1)/4.

The residues ensure these are positive integers. Since Z/u tends to sqrt(7), all a,b,d are Theta(u).

Form a core graph with a+b clique vertices split into groups A and B of sizes a and b, an independent set F of size d, and one special vertex v joined to precisely all B and F vertices. There are no other edges outside the clique. On the four class-constant coordinates, the shifted adjacency B0=I+2A_core has the equitable (not orthonormal) quotient

    Q=[[2a-1,2b,0,0],[2a,2b-1,0,2],
       [0,0,1,2],[0,2b,2d,1]].

All other eigenvalues of B0 equal +/-1, so absolute determinant and inverse calculations reduce to Q. Direct determinant expansion gives

    det Q = -8ab+8ad-2a+8bd+2b-4d+1
          = (X+Y)Z-2XY.

But 2X-Z=7u and 2Y-Z=u, whose product is Z^2-2. Therefore det Q=1 exactly. The weighted adjugate identity is

    L = (a,b,d,1) adj(Q) (1,1,1,1)^T
      = -8abd-4ab+10ad-3a+6bd+b-3d+1.

Since det Q=1, this equals 1^T B0^(-1) 1. In particular L=-Theta(u^3). The polynomial identities can also be replayed by [the exact integer checker](../sims/verify_pell_mixed_twin_agent2.py).

Set N_s=1-L, append N=N_s+delta isolated vertices, where delta is a bounded integer, and let S be the Seidel matrix of the resulting graph on n=N+a+b+d+1 vertices. The determinant lemma applied to S=J-diag(B0,I_N) yields

    |det S|=|1-N-L|=|delta|.

For delta=0, S is singular; its nullity is one since its mod-2 reduction is J-I. The recurrence is in fact the identity modulo 16: 32257=1 mod 16 and 85344,12192=0 mod 16. Hence Z=3 mod 16, u=1 mod 16, so a=3 mod 4, b=1 mod 4, d=1 mod 4. More directly n modulo 8 only requires the class sizes modulo 8, for which the recurrence is the identity modulo 32 (the same coefficients are 1,0,0 mod 32). Thus a=3 mod 8, b=1 mod 8, d=1 mod 8, and substituting in L and n gives n=17=1 mod 8. Here n=Theta(u^3), and core order m=Theta(u). In every case the graph is not switching/complement-equivalent to an empty graph: a triple of isolates and a triple of two clique vertices plus one isolate have opposite Seidel sign products, an invariant of switching.

## 3. Spectrum of the Pell family

In the orthonormal quotient, rotate the first two coordinates to the aggregate clique direction and its orthogonal difference direction. The quotient then has form

    [[2(a+b)-1,0,0,2b/sqrt(a+b)],
     [0,-1,0,2sqrt(ab/(a+b))],
     [0,0,1,2sqrt(d)],
     [2b/sqrt(a+b),2sqrt(ab/(a+b)),2sqrt(d),1]].

The aggregate mode has magnitude Theta(u), and after subtracting that one diagonal rank-one term the operator norm is O(sqrt(u)). There are two further eigenvalues of magnitude Theta(sqrt(u)): for example the compression to the aggregate direction, normalized coupling direction in the next two coordinates, and the special vertex has exactly the three-mode form of §1, with off-diagonal pair coupling Theta(sqrt(u)); its inertia at a small fixed multiple of +/-sqrt(u) gives two positive and one negative large eigenvalues. The determinant of the quotient is 1, hence its fourth eigenvalue has magnitude Theta(u^-2). No other nonunit eigenvalues occur.

Use the isolate quotient congruence with D=B0+J_m/(N-1). The perturbation norm is O(u^-2), so the three large modes of D retain magnitudes Theta(u), Theta(sqrt(u)), Theta(sqrt(u)). The unit difference modes are unchanged exactly. For delta=0, the fourth quotient eigenvalue of D is zero by the determinant relation |det S|=(N-1)|det D|. For bounded nonzero delta, its magnitude is Theta(u^-5), using |det D|=|delta|/(N-1) and the product Theta(u^2) of the three large modes. The dimension-free congruence error in energy is o(1).

Since log n=3 log u+O(1), for every fixed c>0 the energy differences tend to

    exp(c/3)+2 exp(c/6)-4                    if delta=0,
    exp(c/3)+2 exp(c/6)+exp(-5c/3)-4         if delta!=0.

The first expression is strictly increasing with positive root 6 log(sqrt(5)-1). The second is strictly convex, vanishes at zero, has derivative 1/3+1/3-5/3=-1 at zero and tends to infinity, so it has a unique positive root L_ns. Thus for each fixed c below the respective root the constructed matrix beats M_n(c/log n) eventually. The previous single-crossover theorem gives the claimed subsequence lower bounds. For any specified residue modulo 8, choose delta in {1,...,8} to reach that residue, keeping delta bounded and nonzero.

## Scope

This proves that polynomial-size cores genuinely improve on the previously sharp restricted constants; they are not merely an obstacle in an upper-bound proof. The global limsup now lies in the narrow interval [1.271612...,1.284207...]. The nonsingular lower bound improves to 1.091461... along subsequences in every residue. No all-order lower improvement or full finite-order Q5.2 classification is claimed. Closing the remaining limsup gap and determining separate nonsingular upper constants are natural next steps.
