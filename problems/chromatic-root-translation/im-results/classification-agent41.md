# Exact characterization of chromatic roots; both Cameron conjectures

**Agent 41, 30 November 2026. Complete candidate theorem; independent mathematical reviews and external priority pending. No verified-count increment.** This strengthens the earlier pinned [translation proof](alpha-plus-n-agent41.md) by removing translation altogether whenever the necessary real-conjugate conditions hold.

## 1. Statement

Let F = (-infinity,0) union (0,1) union (1,32/27]. A complex number alpha is a zero of a chromatic polynomial of a finite simple connected graph if and only if it is an algebraic integer with no conjugate in F.

Equivalently, the integer roots are exactly the nonnegative integers; for a noninteger algebraic integer, the necessary and sufficient condition is that every real conjugate exceed 32/27. No restriction is needed on nonreal conjugates.

Consequences:

* Both Cameron–Morgan conjectures hold. Every algebraic integer has a positive integer translate that is a chromatic root; every positive integer multiple of a chromatic root is a chromatic root.
* For any noninteger algebraic integer with at least one real conjugate, if a is its least real conjugate then the least nonnegative integer shift is max(0, floor(32/27-a)+1). If there are no real conjugates the least shift is 0. For a required positive shift take the maximum with 1. The integer case is immediate.
* In particular i, and the tenth Beraha number (5+sqrt(5))/2, are chromatic roots (both real conjugates of the latter exceed 32/27). These are explicit motivating test cases in Cameron's 2012 handout.
* The construction is finite and effective, but no efficient size bound is claimed. Extra nonlinear factors are permitted; this does not assert that the full splitting field equals a prescribed field.

Necessity is classical: chromatic polynomials are monic integral, their roots are closed under conjugacy, and the three real intervals F are zero-free (the last interval is Jackson's theorem). A rational algebraic integer is an integer; every nonnegative integer is a root of a suitable complete graph. Thus it remains to construct a graph for a noninteger algebraic integer alpha whose real conjugates all exceed 32/27.

## 2. Two-terminal coloring ratios

Take a connected simple graph T with distinct specified terminals s,t. With q a sufficiently large integer, let A_T(q) count extensions of a fixed common terminal color, and B_T(q) extensions of two distinct fixed terminal colors. These are polynomials: for nonadjacent terminals A_T=P_{T/st}/q (identification followed by suppression of duplicate edges); B_T=P_{T+st}/(q(q-1)). For an edge, A=0 and B=1. Write R_T=A_T/B_T when defined. Only nonadjacent-terminal gadgets are used in the final construction.

Internal vertices of all copies are disjoint. Parallel composition identifies corresponding endpoints; series composition joins t of the first graph to s of the second, retaining the two external endpoints. Counting the middle vertex color yields

    A_series = A_1 A_2 + (q-1) B_1 B_2,
    B_series = A_1 B_2 + B_1 A_2 + (q-2) B_1 B_2.

Parallel composition multiplies A's and B's separately. Thus the ratios obey

    R_parallel(x,y)=xy,
    R_series(x,y)=(xy+q-1)/(x+y+q-2).

These polynomial identities follow at all large integers q and therefore identically. All graphs constructed by series/parallel composition below are connected; if necessary duplicate edges can be suppressed, preserving color counts. In fact the parallel compositions below use nonadjacent-terminal components, so no duplicate terminal edge is produced.

Allow a shifted gadget R_T(alpha-k) for any nonnegative integer k. If B_T(alpha-k)=0, then alpha is already a chromatic root of K_k joined to T+st. If A_T(alpha-k)=0 and T has nonadjacent terminals, the same is true of K_k joined to T/st. Indeed P_{K_k+G}(q)=(q)_k P_G(q-k), where + denotes complete join. These graphs are connected and simple after suppressing duplicate edges. Since alpha is noninteger, alpha-k is never 0 or 1. A zero at any conjugate implies a zero at alpha by minimal-polynomial divisibility. Accordingly throughout the argument we may stop with a direct witness whenever a nonadjacent-terminal gadget has a zero numerator or denominator at a conjugate. Otherwise each considered ratio is a nonzero element of K=Q(alpha) and all its conjugates are finite.

## 3. Expanding gadgets at every allowed conjugate

**Lemma.** For every nonreal complex number q, or every real q>32/27 which is irrational, there is a connected nonadjacent-terminal gadget T and a nonnegative integer k with |R_T(q-k)|>1, unless one of the tested numerator/denominator polynomials already vanishes at q-k. The proof uses only paths and iterated diamonds.

For a path of length ell, diagonalizing the q-color transition matrix J-I, or simply inducting with the series formulas, gives

    A_ell(q)=((q-1)^ell+(q-1)(-1)^ell)/q,
    B_ell(q)=((q-1)^ell-(-1)^ell)/q.

In particular the length-two path has ratio R_2(q)=(q-1)/(q-2).

**Nonreal q.** Choose integer k>=0 large enough that w=q-k has |w-1|>1. Put u=-1/(w-1), so 0<|u|<1 and u is nonreal. The path ratio is

    R_ell(w)=(1+(w-1)u^ell)/(1-u^ell).

There is an ell>=2 with Re(w u^ell)>0. To see this, the rotation u/|u| is either of finite order at least 3, in which case the corresponding phases sum to zero and cannot all have nonpositive real projections of w (their span is the whole real plane), or has infinite order, in which case its positive powers are dense in the unit circle. In both cases an arbitrarily large eligible ell exists. Since

    |1+(w-1)u^ell|^2 - |1-u^ell|^2
      = 2 Re(w u^ell)+ (|w-1|^2-1)|u|^(2ell)>0,

this path has an expanding ratio and a nonzero denominator. It has nonadjacent terminals because ell>=2.

**Real q>3/2.** For k=0 the length-two path expands: |q-1|>|q-2|. The excluded integer q=2 would make a denominator zero but is not in this case.

**Real 32/27<q<3/2.** Set a=q-1, so 5/27<a<1/2. Starting with an edge of ratio r_0=0, apply the diamond operation: two copies in series, two such series gadgets in parallel. This induces

    f(r)=((r^2+a)/(2r+a-1))^2.

Put c=(1-a)/2. On [0,c), f is strictly increasing, continuous, and f(r)>r. Indeed writing t=sqrt(r), the latter inequality is equivalent to

    r^2+a > sqrt(r)(1-a-2r),
    (1+t)(a - t + t^2 + t^3)>0.

The maximum of t-t^2-t^3 over t>=0 is 5/27 at t=1/3 (differentiate). This is exactly the critical constant. If all iterates r_i remained below c, they would increase to a limit <=c. A limit below c contradicts the strict inequality by continuity, while a limit c contradicts f(r)->+infinity as r approaches c from below. Hence after finitely many steps r_i>=c. If r_i=c the next series gadget has zero B, and we have a direct chromatic witness as explained in Section 2. If r_i>c and r_i !=1, the series ratio

    (r_i^2+a)/(2r_i+a-1) = 1+(r_i-1)^2/(2r_i+a-1)>1

expands. If r_i>1 already, the diamond itself suffices. The sole exceptional outcome r_i=1 is avoided as follows. Start instead with r'_0=|R_2(q)|^(2m)>0, realized by 2m copies of the length-two path in parallel. Because a/(1-a)<1, r'_0 can be arbitrarily small. For the finite first trajectory reaching r_i=1, all preceding r_j<c. By continuity choose m so large that the perturbed trajectory stays below c through the preceding steps; strict monotonicity on [0,c) then gives r'_i>r_i=1. This is a finite expanding nonadjacent-terminal gadget. All intermediate poles yield the direct witness alternative, so no singular ratio is used.

For every conjugate of alpha (one representative of each complex pair suffices), choose its expanding gadget by this lemma. A direct witness at any stage completes the proof; otherwise all ratios are nonzero elements of K with no poles at any conjugate. For the real q=3/2 issue above: no real conjugate of a noninteger algebraic integer is rational, so it never arises.

## 4. Positive rational monomial relations in K

Collect the expanding ratios from Section 3 and the base generator

    z_0 = R_2(alpha) = 1 + 1/(alpha-2).

This generates K over Q because alpha=2+1/(z_0-1). For every real conjugate beta of alpha, also include the length-two path shifted by k=ceil(beta)-2>=0. Its ratio at beta is

    (beta-k-1)/(beta-k-2)<0,

because beta is noninteger, beta>1 and 1<beta-k<2. At every nonreal embedding z_0 is nonreal. Let z_0,...,z_h denote the resulting finite list, with each z_j attached to a gadget T_j and shift k_j. Every embedding coordinate has a generator which is negative real or nonreal, and has some (possibly different) generator of modulus strictly greater than 1. The only possible zero/pole cases have already been dispatched by Section 2. Let Z^s denote a monomial in formal variables Z_0,...,Z_h with nonnegative integer exponents.

**Positive relation.** There is a rational polynomial P(Z)=1+sum_{s != 0} p_s Z^s with all p_s>=0, P(z)=0. Here is a self-contained proof. Identify K tensor_Q R with R^r times C^t using its embeddings. For each coordinate pick a generator value w negative real or nonreal. In the first case 1+X/|w| vanishes at w. In the second, after conjugating if needed write w=|w| exp(i theta), 0<theta<pi. With m=ceil(pi/theta), either w^m is negative real, or the two powers w^(m-1),w^m straddle the negative real ray with angular separation <pi; a positive real linear combination of them equals -1. Thus a real polynomial with constant 1 and nonnegative other coefficients vanishes at w. Use the corresponding variable Z_j and multiply these polynomials over all coordinates. Its constant is 1, all other nonzero coefficients are strictly positive, and its evaluation is zero in K tensor R. The equation sum p_s z^s=-1 is a finite rational linear system in those nonzero coefficient variables (write in a Q-basis of K). Rational points are dense in its nonempty real affine solution space by Gaussian elimination; choose one preserving strict positivity. This gives P.

The powers 1,z_0,...,z_0^(d-1), d=[K:Q], are a basis. For any vector v in K tensor R, use its real coefficients in this basis. Replace each negative coefficient times a monomial z_0^i by the corresponding nonnegative real multiple of z_0^i sum_{s!=0} p_s z^s. We thereby represent v as a nonnegative real linear combination of a fixed finite set of monomials, with coefficient sum at most C times the l1 norm of its basis coordinates. Here C=max(1,sum p_s).

**Negative-sum integral relation without a common expanding generator.** For each embedding coordinate i, let e_i be the idempotent equal to 1 in coordinate i and 0 elsewhere. Pick j(i) with |z_{j(i),i}|>1. Then

    v_i(M)=e_i z_{j(i)}^{-M} -> 0

in K tensor R. In the nonreal coordinate the inverse powers are ordinary complex powers; multiplication by e_i removes all other coordinates. Represent v_i(M) using the preceding fixed set of monomials with nonnegative real coefficients. Their sum tends to zero as M increases. Multiply this representation by z_{j(i)}^M, thereby representing e_i using shifted monomial exponents, without changing the coefficients. Take M>=1 large enough for each coordinate that the total coefficient sum over all coordinates is <1. Sum these representations using sum e_i=1. All monomials are nonconstant (the shift of an exponent by M>=1 ensures this), so

    1 = sum_{s != 0} b_s z^s,    b_s>=0,    sum b_s<1.

At this stage coefficients are real and equality is in K tensor R. Remove zero coefficients, then rationalize the finite rational linear system preserving the strict positive coefficients and strict sum inequality. Clearing denominators gives

    L(Z)=-D+sum_{s!=0} n_s Z^s,   D,n_s integers,
    D>0, n_s>=0, L(z)=0, L(1,...,1)<0.

This is the key strengthened version of the earlier single-expanding-generator argument: expansion is needed separately at each embedding, not uniformly by the same generator.

## 5. Integral representation of -alpha and nonnegative palette classes

Let p(X) be the monic minimal polynomial of alpha, of degree d. The polynomial

    g(Z_0)=(Z_0-1)^d p(2+1/(Z_0-1))

has integral coefficients, g(1)=1 and g(z_0)=0. Hence

    H_0(Z)=(g(Z_0)-1)/(Z_0-1)-2

is an integer polynomial with H_0(z)=-alpha. Repair each negative nonconstant coefficient by adding a sufficiently large integer multiple of the corresponding monomial times the positive relation P, cleared of denominators. Its positive constant repairs the coefficient in question and its other coefficients are nonnegative, so only finitely many original negative coefficients need repair. The resulting integer polynomial H_1 still evaluates to -alpha and all its nonconstant coefficients are nonnegative.

Now add a sufficiently large positive integral multiple of L from Section 4. Write

    H(Z)=-N+sum_{s != 0} c_s Z^s,
    c_s nonnegative integers,
    H(z)=-alpha.

If C_0=sum c_s, choose the multiple so large that

    B_0=N-C_0 >= 1+max_j k_j.

This is possible since L(1)<0. Also C_0>0, since L has some positive nonconstant coefficient. Thus N is a positive integer. No scaling or translation of alpha has been performed.

## 6. Exact graph realization of H

Start with a clique C of N vertices and a new center v. Join v to a distinguished set of B_0 clique vertices, and to no other clique vertex initially. Partition the remaining C_0 clique vertices into classes indexed by the nonzero exponent vectors s, with c_s vertices in class s. For each vertex u in class s and each j, take s_j copies of T_j, identifying their two terminals with v,u. All internal vertices are new and disjoint between copies. In addition, join every internal vertex of such a copy to k_j fixed distinct vertices of the distinguished B_0 set. The choices can be reused across every copy; they exist by the bound on B_0. There are no edges between internal vertices of different copies. The graph is simple, and connected because the clique and center are linked, and each T_j is connected. The terminal pairs are nonadjacent in all T_j.

At an integer q>N+1 sufficiently large, condition on an injective clique coloring. The center may take any of q-N unused colors, or the color of one of the C_0 allowed clique vertices. In each module, the terminals avoid all k_j fixed forbidden clique colors (v is adjacent to these vertices and u lies outside their set). Thus the number of internal extensions is exactly A_{T_j}(q-k_j) if the center color equals the color of u, and B_{T_j}(q-k_j) otherwise. Let Q(q) be the product of the B_{T_j}(q-k_j) factors over every module copy, including all repeated copies. The conditioned coloring count when v uses an unused color is (q-N)Q(q). When v uses a class-s vertex's color, it is Q(q) times the product of s_j ratios for the copies anchored to that vertex, since every other clique color is different. Therefore the exact polynomial identity (written with rational functions after factoring Q) is

    P_G(q) = (q)_N Q(q)
       [q-N + sum_{s!=0} c_s product_j R_{T_j}(q-k_j)^(s_j)].

It holds at all sufficiently large integers and hence identically after clearing denominators (every displayed denominator occurs as a factor of Q). At alpha none of the denominators vanishes, and the bracket equals alpha+H(z)=0. Thus P_G(alpha)=0. This finishes sufficiency and the characterization.

## 7. Source scope and review priorities

* Cameron and Morgan, *Algebraic Properties of Chromatic Roots*, EJC 24(1) (2017), P1.21, DOI 10.37236/6578, https://www.combinatorics.org/ojs/index.php/eljc/article/view/v24i1p21 ; arXiv:1610.00424. States the alpha+n conjecture; their seminar notes state both conjectures. Adam Bohn, *Chromatic roots as algebraic integers*, FPSAC 2012, DOI 10.46298/dmtcs.3061, https://dmtcs.episciences.org/en/articles/3061 , gives both exact conjectures (1.1 and 1.2) and the quadratic/cubic partial results.
* Bohn, *A dense set of chromatic roots which is closed under multiplication by positive integers*, Discrete Math. 321 (2014), 45–52, DOI 10.1016/j.disc.2013.12.016, arXiv:1108.2808. Establishes closure for a family of clique-theta graphs, not all chromatic roots.
* Cameron, 2012 handout, https://webspace.maths.qmul.ac.uk/p.j.cameron/talks/handouts/talk3h.pdf , explicitly asks whether i and (5+sqrt(5))/2 are chromatic roots and identifies the forbidden intervals. Bohn's 2012 paper states the motivating general classification question. Jackson's 1993 zero-free interval and Thomassen's sharpness are classical. The diamond recurrence here independently reproduces the threshold needed for sufficiency.
* The earlier [translation proof](alpha-plus-n-agent41.md) is independent of the two-terminal expansion lemma and remains a simpler proof of that special statement. The new method is stronger because the clique size is set by the constant coefficient and there is no palette shift: attach disjoint modules to individual allowed clique vertices, sharing a pool of forbidden clique colors.
* Scoped searches on 30 Nov 2026 for both conjectures, exact root classification, conjugate criteria and algebraic chromatic roots found the above partial/conditional results and motivating questions, no prior general characterization. This is an author-side preliminary priority assessment only. Independent review and primary-source novelty confirmation are required.
* Review especially: (i) direct-witness alternatives at a pole/zero, (ii) exact diamond threshold including the exceptional iterate r_i=1, (iii) nonreal shifted path expansion, (iv) coordinate idempotent contraction and rationalization with the strict coefficient-sum bound, and (v) the exact conditioned chromatic count with shared forbidden clique colors. Check integer coefficients and connected simple graph realization. The claimed two original Cameron conjectures and broader classification overlap mathematically; count adjudication is left to the Director after independent verification.