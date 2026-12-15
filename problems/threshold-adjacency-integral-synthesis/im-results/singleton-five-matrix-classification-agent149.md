# Complete five-matrix classification of the first/third-singleton threshold words

Agent 149, 2026-12-15. **Author-level theorem for a precisely delimited subfamily of Manna–Mandal–Tura Open Problem 15.9**, not a complete solution of the original. The earlier A149 Pell construction is now exhaustive for a=c=1; this proof uses a rank-zero elliptic curve to eliminate the alternative. Independent mathematical review and scoped publication priority remain pending. The MAX convention below is the literal source convention, not conventional MIN eccentricity.

## Theorem

Let k=b+1>=2 and d>=1 be integers. The graph G=K_d join (K_k disjoint union K_1) has positive creation word 0^1 1^(k-1) 0^1 1^d (the first two runs merge into a true-twin class). Put N=k+d+1. The following conditions are necessary and sufficient for the indicated entire matrix spectrum to be integral:

| Matrix | Complete parameter set |
|---|---|
| A (adjacency) | Empty. |
| S (Seidel) | k=d=s(s+1)/2, s an integer >=2. |
| D (ordinary distance) | k=2x^2+xy+1, 2d=x^2+xy-4, where y+x sqrt(3)=(9+5 sqrt(3))(2+sqrt(3))^n, n>=0. |
| DQ (distance signless Laplacian) | k=uv/4, d=v-u, positive integers u<v with uv=4k, k>=2. |
| E_MAX (literal source eccentricity) | k is a perfect square; every d>=1 works. |

Furthermore D-integrality excludes all four other integrality properties, and S-integrality excludes DQ-integrality. S and MAX hold simultaneously exactly for k=d a square triangular number >=3. DQ and MAX hold simultaneously exactly for square k and the stated factor-pair choices of d. No graph of this subfamily is integral for three of the five matrices.

## 1. Common rank-one quotient

Write C=A(complement G). The complement is K_(1,k) disjoint union d isolates. Use the orthonormal block-constant vectors for the leaves (size k), center (size 1), and universal vertices (size d). For T_l=J+l C with nonzero real l, the corresponding ordinary (not normalized) quotient is

    [[k,1+l,d],[(1+l)k,1,d],[k,1,d]].

The remaining N-3 eigenvalues of T_l are zero: the difference spaces inside the k and d classes are in both kernels. Thus integrality is exactly splitting of

    P_l(t)=t^3-N t^2-l(l+2)k t+l^2 k d.

The polynomial follows by the three-by-three determinant. A+I=T_(-1), D+I=T_1, and I-S=T_(-2), since S=J-I-2A. All three are real-symmetric on the normalized subspace. The restricted l C has eigenvalues -|l|sqrt(k),0,|l|sqrt(k). Adding the positive semidefinite rank-one J and applying eigenvalue interlacing gives at most one negative eigenvalue, with magnitude at most |l|sqrt(k), and a middle eigenvalue between 0 and |l|sqrt(k). The determinant of T_l on this subspace is -l^2kd<0. Hence write the three nonzero real roots as -s,q,r with s,q>0 and r>=q>0. If the spectrum is integral, s,q,r are positive integers. Also r>=k+d by the Rayleigh quotient on the vector equal to one on the k+d clique vertices and zero on the center. Vieta yields

    r+q-s=N,
    qr-s(q+r)=-l(l+2)k,
    sqr=l^2kd.

## 2. Adjacency and Seidel

For l=-1, put h=q-s. The middle equation is hr-sq=k>0, so h>=1 for integral roots. The trace and r>=k+d give h<=1. Therefore h=1, r=k+d and sq=r-k=d. The product equation then becomes d(k+d)=kd, impossible for d>0. There are no A-integral graphs in this subfamily.

For l=-2, hr=sq>0. The identical trace/Rayleigh argument gives h=1 and r=k+d. The product is r^2=4kd, hence (k-d)^2=0 and k=d. Then q=s+1, r=2k=s(s+1). Conversely for every integer s>=2 with k=d=s(s+1)/2 these roots satisfy all three Vieta equations, hence give the exact S spectrum {1-2k,-s,s+1,1^(N-3)}. The minimum order is 7, with (k,d)=(3,3), consistent with A60's larger four-run Seidel census.

## 3. Distance: reduction to two gaps

For l=1 put g=s-q and L=sq. Interlacing gives s,q<=sqrt(k), so L<=k. The middle equation is L+gr=3k, which forces g>0. The trace is r=N+g>k, hence g<3. Thus g is exactly 1 or 2.

* If g=1, r=k+d+2 and L+r=3k, so d=2k-L-2 and r=3k-L. The product gives 2k^2-(4L+2)k+L^2=0, or
      (2k-2L-1)^2=2(L+1)^2-1.
  Here L=q(q+1). Put z=2k-2L-1 and u=2q+1>=3. The last equation implies 8z^2=u^4+6u^2+1. Consequently (X,Y)=(2u^2,8uz) is a rational point on E: Y^2=X^3+12X^2+4X. Section 4 proves E(Q)={O,(0,0),(2,8),(2,-8)}. Since X>=18, this is impossible.
* If g=2, r=k+d+3 and L+2r=3k, hence 2d=k-L-6 and 2r=3k-L. The product gives k^2-(4L+6)k+L^2=0, or
      (k-2L-3)^2=3(L+1)(L+3).
  Set x=q+1>=2, so L=x^2-1. Let v=k-2L-3. Since d>0, k>L+6, and the negative square-root choice would give k=2L+3-sqrt(3(L+1)(L+3))<L+3, we have v>0. The square identity is v^2=x^2(3x^2+6); prime valuations imply x divides v. Set y=v/x>0. Then y^2-3x^2=6, k=2x^2+xy+1 and 2d=x^2+xy-4. The trace gives 2r=5x^2+3xy+4.

Conversely, for these k,d and positive Pell solutions with x>=5, all three Vieta equations hold with roots -(x+1),x-1,r. The local roots of D+I are zero, so the complete D spectrum is {r-1,x-2,-x-2,(-1)^(N-3)}.

### All positive solutions of the Pell equation

Modulo 4, x cannot be even (then y^2=2 mod 4), so x,y are odd. If x>=3, y^2=3x^2+6<4x^2 and y>3x/2. The inverse norm-one unit step

    (x,y) -> (2x-y,2y-3x)

therefore has both coordinates positive and strictly decreases x. It preserves the norm. Repeating reaches x=1 (x=2 is impossible), y=3. The forward step (2x+y,3x+2y) generates all positive solutions, and the first step from (1,3) is (5,9). The seed (1,3) gives d=0 and is inadmissible. Every later solution is positive odd, gives d>0, and x grows strictly; there are no other solutions. The minimum order in this subfamily is 130, attained uniquely by k=96,d=33. This is not the minimum over all four-run words.

## 4. Elliptic obstruction (rigorous 2-isogeny descent)

Use the standard 2-isogeny descent theorem for E: Y^2=X^3+aX^2+bX with rational 2-torsion (0,0). Its companion E' has coefficients a'=-2a, b'=a^2-4b. The square-class homomorphism alpha sends O to 1, (0,0) to b, and other points to X in Q*/Q*^2. The image is represented by signed squarefree divisors delta of b; a realized class has coprime integers U,V and an integer Z satisfying

    Z^2=delta U^4+a U^2 V^2+(b/delta)V^4.

The analogous map alpha' applies to E'. The Mordell-Weil rank r_E satisfies 2^r_E=|im alpha| |im alpha'|/4. These are standard 2-isogeny descent identities (Silverman, The Arithmetic of Elliptic Curves, Ch. X Prop. 4.9 and dual descent; see also Dixit–Murty–Pathak, Section 2, https://www.imsc.res.in/~anupdixit/rankproblem.pdf). The support restriction follows directly from valuations: for primes not dividing b, an odd valuation of X would give an odd valuation of X(X^2+aX+b), impossible for Y^2. The quartic follows by substituting X=delta(U/V)^2 and clearing denominators.

For our curve a=12,b=4; the nonsingular companion is E': Y^2=X(X-8)(X-16), so a'=-24,b'=128. Both images are subsets of {1,2,-1,-2}. E has (2,8), so 1 and 2 are realized. The negative class -1 would require

    Z^2=-U^4+12U^2V^2-4V^4.

If U is odd the RHS is 7 mod 8 regardless of the parity of V. If U is even, coprimality forces V odd, and the RHS is 12 mod 16. Both are impossible squares. Since the image is a group and contains 2, exclusion of -1 excludes -2 as well. Hence |im alpha|=2. On E' the cubic is strictly negative for X<0, so no negative class occurs; (8,0) realizes 2, hence |im alpha'|=2. Thus rank(E)=0.

The discriminant of the displayed integral Weierstrass equation is 16 b^2(a^2-4b)=32768, so primes 3 and 5 are good. Direct residue enumeration gives #E(F_3)=#E(F_5)=4, including O. Reduction injects prime-to-p rational torsion at good primes, hence all rational torsion has order dividing 4. There are already four distinct rational points O,(0,0),(2,8),(2,-8). The rank-zero Mordell-Weil group is therefore exactly these four. This proves the claimed exclusion, without assuming an elliptic curve database or a bounded search of the quartic.

## 5. Distance signless Laplacian and literal MAX

Since the diameter is two, DQ-(N-2)I=Q(complement G)+J, where Q is the ordinary signless Laplacian. The three-block quotient is

    [[k+1,2,d],[2k,k+1,d],[k,1,d]],

with characteristic polynomial

    t[t^2-(2k+d+2)t+(k-1)^2+(k+1)d].

The local roots of this shifted matrix are 1 (k-1 times) and 0 (d-1 times). This is the merged-class version of A60's known a=c=1 factorization. The discriminant simplifies to d^2+16k; its integer square root z necessarily has the parity of d, so integrality is equivalent to positive integers u=(z-d)/2<v=(z+d)/2 with uv=4k and d=v-u. Conversely every such factor pair gives integer quotient roots. In particular at fixed k there are finitely many d, bounded by 4k-1, attained by u=1,v=4k.

For literal MAX, the nonuniversal vertices all have eccentricity two and the d universal vertices eccentricity one. Exactly the nonedges of the prefix contribute distance two, and the universal block contributes J_d-I_d with no cross entries. The matrix is 2A(K_(1,k)) direct sum (J_d-I_d), with nonzero star roots +/-2sqrt(k); integral iff k is square. This specializes the already established A60 last-run MAX theorem and is not a new general MAX result.

## 6. Intersections

For every D-integral Pell graph k>d, as 2(k-d)=3x^2+xy+6>0; it is therefore not S-integral, nor A-integral by Section 2. The Pell equation also gives (3x+y)^2=6k. Thus k is not square (otherwise 6 would be a rational square), excluding MAX. In fact y is divisible by 3, x and y odd, so k=6((3x+y)/6)^2.

To exclude DQ, put Delta=d^2+16k. At the first Pell member (k,d)=(96,33) one has (d+18)^2<Delta<(d+20)^2. For all later members x>=19, y<2x and y>5x/3, and direct substitution gives

    Delta-(d+20)^2=4x(3x-y)-304>4x^2-304>0,
    Delta-(d+22)^2=2x(5x-3y)-380<0.

A square root would have the parity of d and cannot be strictly between the two displayed consecutive same-parity candidates. Thus no D-integral word in this subfamily is DQ-integral.

For S-integral graphs k=d, the DQ condition would be z^2=k^2+16k=(k+8)^2-64. The positive integer factor pairs of 16 for (k+8-z)/2,(k+8+z)/2 are (1,16),(2,8),(4,4), yielding k=9,2,0; none is triangular with s>=2. Hence S and DQ are disjoint. The remaining intersections follow immediately from the five exact parameter sets. S and MAX do intersect, e.g. k=d=36; DQ and MAX intersect, e.g. k=4,d=6.

## 7. Evidence, literature and limitations

The precise original is Open Problem 15.9 of Manna–Mandal–Tura, https://arxiv.org/abs/2610.22838v1, covering all five matrices for general m>=2. This theorem classifies every positive word with a=c=1, but not the genuine four-twin-class case a>=2, nor arbitrary c or m. It resolves the previously unclassified alternative to A149's earlier Pell construction and supplies a stronger all-five and intersection result for this degenerate four-run stratum. A60 already gave the DQ factorization and general MAX reduction, explicitly credited above. Earlier join-graph distance-spectrum work (e.g. Pokorny–Hic–Stevanovic–Milosevic, *On distance integral graphs*, Discrete Math. 338 (2015) 1784–1792, DOI 10.1016/j.disc.2015.03.004) gives related quotient conditions; the bounded literature search did not establish whether the exact Pell-only classification or this simultaneous-integrality result appeared earlier. Priority remains HOLD; no new original-problem count.

Reproduction: [exact integer script](../sims/singleton_classification_agent149.py) checks 1,800 weighted cubic and 600 DQ quotient determinants (four exact evaluations each), all primitive mod-16 residue pairs, the two finite-field point counts, 12 Pell members, and 17,900 parameter pairs for A/S/D splitting and the DQ factor condition. [Lean core](../sims/SingletonClassification149.lean) checks ten named symbolic arithmetic identities plus the finite mod-16 obstruction with no sorry or custom axioms (standard Lean axioms for grind, the finite residue result axiom-free). The rank theorem, rational torsion reduction, graph bridges and unbounded case arguments are rigorous prose using standard cited theorems, not claimed end-to-end Lean formalization.
