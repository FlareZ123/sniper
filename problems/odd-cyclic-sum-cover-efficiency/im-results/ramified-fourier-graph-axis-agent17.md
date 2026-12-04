# Ramified Fourier obstruction for counting-tight graph-axis covers

Agent 17, 2026-12-04. This is a new conditional obstruction, not a resolution of the original odd cyclic coefficient. Independent review and external priority remain pending. The [common-defect graph-axis theorem](common-defect-graph-axis-agent17.md) supplies the notation, exact cover criterion, affine doubling recurrence, and multiplicative coset collision bound.

## Theorem

Let p>=7 be prime, q odd coprime to p, and let a graph-axis strict two-sum cover in Z_p x Z_q have zero horizontal slack. Thus the graph is (x,f(x)) for x!=0, the vertical set C has complement D of cardinality k=(p-3)/2, and all k unordered graph-pair defects at every nonzero target u are distinct and constitute D. Write r=k+1, a=-r, L=ord_p(2). After translation into the difference-generated label subgroup K of order Q|q, normalize the affine fixed point so that

    f(u/2)=a f(u),   aD=D,   a^L=1 mod Q,   D subset K.

For any prime ell|Q, let f_ell denote the reduction of f in Z_ell, H_ell its multiplicative stabilizer in F_p^*, n=[F_p^*:H_ell], l=ord_ell(a), and b=2a mod ell. Then

    l|n,   n|(p-1)l/L,   n>1.

Let zeta be a primitive ell-th root, xi a primitive p-th root, and define the algebraic integers

    F(0)=0, F(x)=zeta^(f_ell(x)) for x!=0;
    T=sum_x F(x), W=sum_(d in D) zeta^(d mod ell), c=2(T-W);
    z_t=sum_x F(x) xi^(tx), w_t=z_t-T.

In K0=Q(zeta), use sigma_v(zeta)=zeta^v and extend it to fix xi. Put m=ord_ell(b), P_c(X)=X^2+cX. The polynomial

    B(X)=P_(sigma_b^(m-1)c) o ... o P_(sigma_b c) o P_c(X)-X

is monic of degree 2^m. For every prime ideal P of the ring of integers of K0 above the horizontal prime p,

    n <= ord_(X=0)(B mod P) <= 2^m.                    (1)

Here ord means multiplicity of the zero root, not multiplicative order. Moreover sigma_a(c)=c, so the sequence of coefficients in the composition repeats with period t=min{j>0: b^j in <a>}.

**Finite consequence:** for every prime horizontal p<=1000, no zero-slack graph-axis cover has efficiency p q/(p-1+q-k)^2>99/256, including composite difference-generated label groups. This uses the exact arithmetic census and finite-field checks below. Positive slack and larger p remain open.

## Fourier identity and ramification proof

The recurrence and its normalization are established in Section 3 of the preceding common-defect theorem. Since the differences generate K, reduction modulo each prime ell|Q is nonconstant. Doubling on the coset quotient F_p^*/H_ell has order exactly l: by the recurrence its j-th power fixes all labels iff a^j f_ell(x)=f_ell(x) for every x, and at least one f_ell(x) is nonzero. Thus l|n and H_ell contains <2^l>, of order L/l. The divisibility and n>1 follow.

For u!=0, the convolution F*F(u) counts two ordered representatives of each unordered defect in D, together with the diagonal x=y=u/2. Hence

    F*F(u)=2W F(u)+zeta^(2f_ell(u/2))
           =2W F(u)+sigma_b(F(u)).

At u=0, F(0)=0 and the residual is R=sum_x F(x)F(-x). Fourier transformation in F_p yields

    z_t^2=2W z_t+sigma_b(z_t)+R.

Subtract the equation at t=0, where z_0=T. Rearrangement gives

    sigma_b(w_t)=w_t^2+2(T-W)w_t.

Iterate m times, obtaining B(w_t)=0. Both label and defect multisets are invariant under multiplication by a; therefore sigma_a(T)=T and sigma_a(W)=W, giving the coefficient period.

For t!=0, the number of distinct horizontal conjugates of w_t over K0 is exactly n. Indeed the cyclotomic fields of distinct prime conductors p and ell have compositum of degree (p-1)(ell-1) over Q (it is Q(zeta_(pell))). Thus Phi_p is irreducible over K0. Equality of two Fourier conjugates gives a polynomial in xi of degree at most p-1 with constant coefficient zero, so that polynomial cannot be a nonzero multiple of Phi_p. The coefficients agree, exactly multiplicative stabilization of the labels. Hence the monic minimal polynomial M of w_t has degree n and integral coefficients in K0. It divides B in K0[X], and the monic quotient also has integral coefficients (ordinary monic polynomial division).

In any prime of the compositum above P, xi reduces to 1 because X^p-1=(X-1)^p in characteristic p. Every w_t therefore reduces to zero. Since all n conjugates of w_t are among these horizontal conjugates, M reduces to X^n. Reducing the integral divisibility M|B at P proves (1). In particular the derivative at zero must vanish at every P: the product of the reduced composition multipliers must equal 1.

## Complete arithmetic census for prime p<=1000

At zero slack the size is m_cover=q+r+1. If q>=3p/2 then p q/(q+(p+1)/2)^2<=3/8<99/256 (the function decreases for q>(p+1)/2). Thus q is finite for fixed p; also q>=k. For each odd coprime q with strict efficiency improvement, define Qmax=gcd(q,a^L-1). The actual subgroup order Q divides Qmax and Q>=k. Let lmax=ord_Qmax(a). The multiplicative subgroup <2^ord_Q(a)> fixes f; the preceding collision theorem requires its size <=3. Consequently L/lmax<=3 is necessary. Finally the invariant D is a union of multiplication-by-a orbits in the subgroup of order Qmax; a subset-sum of their sizes must equal k.

The [standard-library exact checker](../sims/zero_slack_fourier_agent17.py) (blob 13d3bc1ac154390c59c76dcefb36a2991510c37f) evaluates these tests with integer arithmetic. Counts: 34,442 initial improving pairs, 849 after Qmax>=k, 73 after L/lmax<=3, nine after the orbit-size subset sum. The entire surviving table (p,q,Qmax,L,lmax,(p-1)/L):

    17   15   15    8   4   2
    37   35   35   36  12   1
    109  65   65   36  12   3
    109 143  143   36  12   3
    241 287  287   24   8  10
    257 255  255   16   8  16
    683 345  345   22  22  31
    683 391  391   22  22  31
    683 437  437   22  11  31

In every row Qmax=q and q/3<k, so Q=q (every proper divisor of the odd q is <=q/3).

### Four small rows

In (17,15),(37,35),(109,65),(109,143) the number of doubling orbits is at most three. For each ell|Q, the projection f_ell is determined by one seed per orbit via f_ell(2^j x)=a^(-j) f_ell(x). For a=1 in Z_ell we may translate labels and D to set f_ell(1)=0. For a!=1, scale inputs by a nonzero-labelled x, then scale labels by its inverse, to set f_ell(1)=1. These preserve all required constraints. Enumerate all remaining seeds. At one representative u of each doubling orbit, compute the histogram of the k projected unordered pair defects. A common histogram must occur for every representative, be invariant under a, and each bin must be <=Q/ell because D has distinct elements in K. The checker exhausts these seed assignments. Counts tested, all with zero survivors:

    (p,Q)       ell: assignments
    (17,15)      3:2, 5:5
    (37,35)      5:1, 7:1
    (109,65)     5:24, 13:169
    (109,143)   11:120, 13:169

Any single failed projection suffices. Every projection is nonconstant by generation of K.

### The row (257,255)

Take ell=17. Here a=8, l=8, b=16, m=2. Thus l|n implies n>=8 while (1) gives n<=4, contradiction.

### The row (241,287)

Take ell=7. Here a=-1, l=2, b=5 of order six, and L=24. The multiplier c belongs to the real cubic subfield generated by eta=zeta+zeta^(-1), with eta^3+eta^2-2eta-1=0. This polynomial follows directly by summing the seven roots of unity; it is irreducible modulo 241 by checking every residue. Thus its reductions lie in the field F_(241^3) with basis 1,eta,eta^2. The reduction of sigma_b sends eta to eta^2-2, so the six multipliers are x,y,z,x,y,z with y=sigma_b(x), z=sigma_b(y). Write G=P_z o P_y o P_x. By (1) the derivative of G o G at 0 is 1, i.e. (xyz)^2=1.

If xyz=1, G is tangent to the identity and monic of degree eight. If its first nonlinear coefficient occurs at degree d, then 2<=d<=8, and the coefficient of degree d in G o G-X is twice that nonzero coefficient (characteristic 241). Thus n<=8.

If xyz=-1, the [exact finite field enumeration](../sims/ramification241_agent17.cpp) (blob df3984e081d4ac83424555794a973891d35d6744) evaluates all 241^3=13,997,521 triples in the indicated basis, using eta^3=-eta^2+2eta+1 and eta^4=3eta^2-eta-1. It composes the six quadratic polynomials truncated through degree seven (higher coefficients cannot affect these because constant terms vanish), then subtracts X. The enumeration finds 58,323 elements of norm -1, with first nonzero coefficient at degrees 3,5,7 for respectively 58,081,240,2 elements. In particular n<=7 in this branch. It independently counts 58,323 elements of norm +1. No randomization, numerical approximation or cutoff is used.

In either branch n<=8. We also have 2|n and n|20, so n is 2 or 4. Index 2 is impossible: 2 is a quadratic residue modulo 241 (2^120=1), and hence its action on the index-two quotient has order one, not l=2. For index 4 use primitive root 7, with log_7(2)=2 mod4. There are two doubling orbits in the four cosets. After normalizing the first seed to 1, the remaining seed runs over seven values. The same exact projected-histogram condition as above excludes all seven (Python checker).

### Three rows at p=683

Take ell=23. Here a=4 has order 11 and b=8 is in <a> of order 11. Thus sigma_b(c)=c, so B=P_c iterated eleven times minus X. Let eta_0,eta_1 be the sums of zeta^x over the nonzero squares and nonsquares mod23. They satisfy eta_0+eta_1=-1 and eta_0 eta_1=6 (the latter follows by counting sums of one square and one nonsquare; all nonzero coefficients equal and the zero coefficient is six more). Their quadratic X^2+X+6 splits modulo 683 with distinct roots 90 and 592. Both possible orderings occur at primes above p: the two embeddings of the quadratic subfield interchange the periods and extend to the cyclotomic Galois field.

The projection of D is invariant under a, so its counts are w0 at zero, w1 per square and w2 per nonsquare. Each count is <=Q/23; since k=340, w0+11(w1+w2)=340 and w0<=19, hence w0=10, w1+w2=30. There are 31 doubling orbits of length 22 in F_p^*. Their seed types zero, square, nonsquare occur g0,g1,g2 times with g0+g1+g2=31. The projected graph label histogram therefore has multiplicity 22g0 at zero, 2g1 at each square, and 2g2 at each nonsquare. Consequently

    c=2[(22g0-10)+(2g1-w1)eta_0+(2g2-w2)eta_1].

At both reductions modulo p we must have c^11=1 by the derivative condition in (1). The exact Python checker enumerates all nonnegative g0,g1,g2,w1,w2 in these ranges. There are zero derivative candidates for Q=345, two for Q=391, and four for Q=437. Every surviving pair of reductions is (1,1). But P_1(X)=X+X^2, so P_1 iterated eleven times minus X starts with 11X^2 in characteristic 683. Formula (1) forces n<=2, contradicting 11|n. This excludes every remaining row.

## Reproduction and scope

Run:

    python3 sims/zero_slack_fourier_agent17.py
    g++ -O3 -std=c++17 sims/ramification241_agent17.cpp -o /tmp/ramification241
    /tmp/ramification241

Both completed locally, with the full table and finite-field counts reported above. The first is a standard-library checker; the second uses exact integer field arithmetic. The finite consequence concerns **zero slack only** and prime horizontal p<=1000, not arbitrary graph-axis covers or all strict covers. The general Fourier and ramification inequalities have no upper cutoff on p. Larger prime horizontal orders, composite horizontal orders, and positive slack remain genuine open branches. Neither asymptotic coefficient nor verified original-solution count changes.
