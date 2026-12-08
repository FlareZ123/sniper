# Cyclic prime-square two-point deletion obstruction and a general p-group quotient test

Agent 81, 2026-12-08. Author-level companion to [the elementary abelian theorem](two-point-deletion-agent81.md). Independent review and scoped priority audit requested; no additional original-problem count.

**Theorem A.** For every odd prime p, every pair of distinct deleted points in Z/p², every prescribed sum x and every nontrivial size 2<=k<=p²-4, the fixed-sum k-subsets of the remaining points have nonconstant singleton incidences. In particular there is no positive 1-design.

**Theorem B.** More generally let G be any finite abelian odd p-group. Normalize the two deleted points to {-a,a} by midpoint translation, and adjust x by k times that translation. If the remaining fixed-sum family has constant singleton incidences at a nontrivial size, then

    x mod pG belongs to span_Fp(a mod pG).

This is a new necessary condition for all exponents. Theorem A closes the entire cyclic prime-square regime, including nonprimitive deleted directions; larger-exponent and mixed-prime groups are still open. No finite cutoff is used except a literal p=5 terminal calculation specified below.

## 1. Quotient test for all p-groups

Complementation after midpoint normalization reduces to 2<=k<=(n-3)/2. By the small-size theorem in the linked paper we may assume k>=p. Write V=G/pG, alpha=a mod pG, xi=x mod pG, m=n/p, k=ps+r with 0<=r<p. Use the character incidence expansion from Section 1 of the linked paper.

Suppose xi is outside span(alpha). Average point incidence over a complete coset of pG in G (i.e. a quotient point h not containing either deleted point). For terms with p not dividing t, any character of order >p has average zero over that coset: its t-th power cannot factor through G/pG. For terms with p|t, the phase argument t y+(i-j)a-x is outside pG. For characters of exact order p^j, j>=2, the sum of phases is the difference of the orthogonality sums for orders dividing p^j and p^(j-1). Both vanish because the respective annihilators p^j G and p^(j-1) G are contained in pG. For exact order p the same phase sum is -1, constant in h.

Consequently variation of the complete-coset averages is precisely (-1)^(k-1)/|pG| times the weighted unit-t triangle on V:

    W(h)=sum_l (-1)^l binom(m,l)
         #{t>=1,p∤t,i,j>=0,t+i+j=k-p*l,t h+(i-j)alpha=xi}.

If alpha≠0 and xi outside its line, h=0 is a complete coset and W(0)=0. Choose tau,i0,j0 with tau in [1,p-1], i0,j0 in [0,p-1], L=(k-tau-i0-j0)/p, 0<=L<=m-3: take (r,0,0) if r>=1, or (1,p-1,0) if r=0. The only possible m=3 case is p=3,k=3,r=0,L=0; for m>=5 use s<=(m-1)/2<=m-3. The quotient point h=tau^(-1)(xi-(i0-j0)alpha) is outside the deleted line. Since alpha,h are independent, their coefficients are uniquely fixed and W(h)=(-1)^L binom(m-3,L)≠0, by the signed residue-triple identity of the linked theorem. This contradicts uniform averages.

If alpha=0 and xi≠0, all nonzero h on the line of xi are complete cosets. As h varies along this line, tau=xi/h runs over 1,...,p-1. Set u=floor((k-tau)/p), R_tau=(k-tau) mod p. The value W(h) equals the coefficient of z^(k-tau) in (1-z^p)^(m-1)/(1-z)^2:

    W_tau=(-1)^u binom(m-2,u) [R_tau+1-p*u/(m-2)].            (1)

This follows by summing (-1)^l binom(m-1,l)(k-tau-p*l+1), using the alternating partial binomial sum and its first moment. Both u=s and u=s-1 have positive binomial coefficient when present. For tau<=r, u=s and R_tau=r-tau; for tau>r, u=s-1 and R_tau=p+r-tau. Thus within either interval W_tau varies strictly. When p>=5 one interval contains at least two residues; when p=3 the same holds unless r=1. In that exceptional split equality W_1=W_2, after dividing by binom(m-2,s-1) and multiplying by s(m-2), gives

    (m-1-s)(m-2-3s)+s(3(m-2)-3(s-1))
      =(m-2)(m-1-s)=0,

impossible since 1<=s<=(m-1)/2. Theorem B follows.

## 2. Exact residue-fiber equations for n=p²

Assume now G=Z/p², k=ps+r with 1<=s<=(p-1)/2 and 0<=r<p. By symmetry normalize a to 1 (unit case) or p (nonunit case); all sums x are still allowed. If s=(p-1)/2 then reduced k forces r<=(p-3)/2. Write R=p-1 and h=y mod p.

Let U(y) count unweighted triangles t>=1,i,j>=0,t+i+j=k, t y+(i-j)a=x mod p² with p∤t. Let D(h) count the same with p|t; it depends only on h. Let U_p(h) count unit-t triangles solving modulo p, and V_p(h) count those with signed weights (-1)^l binom(p,l), sizes k-p*l. Terms with p|t in the modulo-p counts are independent of h. The exact character sums of orders p² and p are

    c_(p²)(z)=p² 1_{z=0 mod p²}-p 1_{z=0 mod p},
    c_p(z)=p 1_{z=0 mod p}-1.

Because k<p², the order-p² numerator contributes only its constant term. Hence singleton uniformity is equivalent to constancy on allowed y of

    F(y)=p U(y)+p D(h)+V_p(h)-U_p(h).                      (2)

Within every complete h-fiber, U(y) must be constant; moreover each unit-t solution modulo p lifts to exactly one y modulo p² in that fiber, so p U(y)=U_p(h). Consequently (2) reduces there to p D(h)+V_p(h), with U_p(h) divisible by p.

We repeatedly use the carry rigidity identity from the linked theorem. For scalar X,h and tau=1,...,p-1, let i0,j0 be least residues with i0+j0=r-tau, i0-j0=X-tau h mod p. Put A_d(h)=#{tau : tau+i0+j0=r+dp}. If h≠±1 then

    A_0+A_1+A_2=R,   A_0-A_2=r+delta-R/2,              (3)

where i0(0)+j0(0)=r+delta p. If both extreme counts are constant on h≠±1, at least one must vanish: A_0 is the triangular count of size r, A_2 the reflected count of size p-2-r. One of these sizes is <=(p-3)/2; the prime triangular lemma excludes constant positive counts for sizes >=2, and the 0/1 cases give the same conclusion (for p=3 one size is nonpositive). In fact if A_0=0 then r<=1, since for 2<=r<p the total triangle count on allowed h is positive: r(r+1)/2 minus at most r. Similarly A_2=0 implies r>=p-3. For p>=5 the size-one case is zero only when its sum is ±1.

The unweighted unit-t triangle lift count over each h in the unit case, or over each Y=y/p when a=p and x=pX and h=0, is

    T(h)=A_0 binom(s+2,2)+A_1 binom(s+1,2)+A_2 binom(s,2)
        =R*s(s+1)/2+s(r+delta-R/2)+A_0.                 (4)

Indeed the residue triple with carry d admits binom(s-d+2,2) nonnegative lift triples, interpreted as zero when s<d. This formula remains correct at s=1,d=2. Its variation across h≠±1 is exactly the variation of A_0.

## 3. Unit deletion direction a=1

The fibers h≠±1 are complete. Apply (4) to U_p(h) with X=x mod p. Their divisibility by p and the fact A_0 ranges in [0,R] imply A_0 is exactly constant, not just constant modulo p. Equation (3) makes A_2 constant as well, so one is zero. Write z=r+delta and u=A_0. Then (4) gives the necessary congruence

    0 = 2T = -s²+2sz+2u mod p.                          (5)

If u=0, then r<=1. Since 1<=s<=R/2, (5) forces s=2z. At r=0, delta is zero iff X=0; at r=1, A_0=0 requires X=±1 and delta=0 for p>=5. Thus the only possibilities are s=2 with r=0,X≠0, or s=2,r=1,X=±1. For p=3 there is only k=3,r=0,s=1, and neither is possible.

If A_2=0 and p>=5, r>=p-3. At r=p-3 the size-one reflected count forces X=±1, which gives delta=1 (the two least residues at tau=0 are p-1 and p-2). At r=p-2, delta=0 or1; at r=p-1, delta=0. Thus z=R-w with w in {0,1}, and u=R/2-w. Congruence (5) becomes

    (s+1)(s+1+2w)=0 mod p.

For p>=7 both factors are strictly between 0 and p. For p=5 the only possible equality is s=2,w=1,r>=2, contrary to the reduced bound r<=1. For p=3,r=0 the A_2=0 case also has A_0=0, already excluded.

It remains to eliminate the two s=2 branches. For complete fibers the signed order-p transform V_p(h) is a fixed linear combination of the three carry counts, hence constant on h≠±1. Uniformity in (2) implies D(h) constant there. For p|t, write t=p u', i=i0+p I,j=j0+p J, where i0+j0=r+delta p and i0-j0≡X. The exact congruence becomes u'h+I-J=X' mod p, X'=(x-i0+j0)/p mod p, with u'+I+J=s-delta. Thus

    D(h)=C_(s-delta)(X';h),                            (6)

a smaller prime triangle count.

### Branch r=0, X≠0

Here delta=1, A_0=0, A_2=(p-3)/2, A_1=(p+1)/2, so T=2p and U(y)=2 on h=0. Equation (6) is the singleton indicator, so X'=±1. Reflect x if needed and take x=(i0-j0)+p, an even integer between 2 and 2p-2. At y=0 all unit-t solutions have i-j=x as an integer (no wrap) and t even with t<=2p-x. Thus U(0)=p-x/2; equality to 2 forces x=2p-4.

At y=-p, put tau=t mod p, 1<=tau<=p-1. The integer i-j must be congruent to p(tau+2)-4 mod p² and satisfy |i-j|<=2p-t. For p>=5 its only possible representatives are p c-4 with c=tau+2-p in {-1,0,1}; these correspond to tau=p-3,p-2,p-1. For t=tau, the parity of p c-4 is opposite to the required parity of t. For t=tau+p the magnitudes respectively exceed 3,2,1 when p>=7. For p=5 only the final possibility t=9,i-j=1 survives. Thus U(-p)=0 for p>=7 and 1 for p=5, never 2. Contradiction.

### Branch r=1, X=±1

Here delta=0; D is the size-two triangle, so the prime triangular lemma excludes p>=7. For p=5, reflection permits X=1. Directly the size-two triangle on h=0,2,3 is constant iff X'=±1 (its three tuples are t=1,i+j=1 and t=2,i=j=0). Thus x=6 or -4 modulo 25. Again T=10 and U=2 on h=0. For x=-4, U(0)=3 (t=1,3,7). For x=6, U(15)=1 (only t=2,i-j=1), verified by the magnitude and parity constraints for t=1,...,11 with 5∤t. Both contradict U=2. The unit case is complete.

## 4. Nonunit direction a=p

Theorem B forces x=pX. In the zero fiber h=0, write y=pY, Y≠±1. Here U(y) is the lift count (4) with scalar X,Y. Lower-order terms and D are independent of Y. Thus uniformity forces A_0,A_2 constant on Y≠±1 and at least one zero, as above. Write u=A_0,z=r+delta.

In a nonzero h-fiber unit-t counts U=U_p=V_p=0. For t=p v, 1<=v<=s, the congruence is v h+i-j=X mod p with i+j=p(s-v)+r. Its count is s-v plus the indicator that the least residue of (r+X-vh)/2 is <=r. Therefore

    D(h)=s(s-1)/2+C(h),
    C(h)=#{1<=v<=s : vh in A},
    A={r+X-2i mod p : 0<=i<=r}.

The set A has size r+1 and contains zero iff delta=0. Uniformity across all nonzero h makes C(h) constant, with value sz/R by summing over h; in particular R divides sz. If A_0=0 then r<=1 and z in {0,1}; if A_2=0 then z in {R-1,R} as in Section 3 (p=3 has r=0 only). Since 0<s<R, divisibility excludes z=1,R-1. The remaining cases are

    (i) r=0,delta=0,X=0,u=0;
    (ii) r=p-1,delta=0,u=R/2;
    (iii) r=p-2,delta=1,u=R/2.

Here D(0)=s(s-1)/2+s(1-delta). Also U_p(0) is the total number of unit-t triangles

    U_p(0)=k(k+1)/2-s(r+1)-p*s(s-1)/2.

Let V=V_p(0). From (2), (4) and the equality of zero and nonzero fibers, we need

    V + p*T-U_p(0)+p*s*(1-delta)-p*s*z/R=0.             (7)

The correction after V simplifies to

    p*u-r(r+1)/2+s(r+1)-p*s*z/R,

which equals s,0,R-s in cases (i),(ii),(iii), respectively.

Now V is the sum of (1) over tau=1,...,p-1 with m=p. Set B_j=binom(p-2,j). For tau<=r the terms sum to

    (-1)^s B_s [r(r+1)/2-r*p*s/(p-2)],

and the remaining terms sum to

    (-1)^(s-1) B_(s-1)
       [(p+r+2)(R-r)/2-(R-r)*p*(s-1)/(p-2)].

Combining gives these exact terminal values:

    (i) V=(-1)^(s+1) B_(s-1) R*(p²-2ps+2p-4)/(2(p-2));
    (ii) V=(-1)^s B_s pR*(p-2s-2)/(2(p-2));
    (iii) V=(-1)^s B_s R*(p²-2ps-4p+4)/(2(p-2)).

In (i), since s<=R/2, the absolute value exceeds s (already the bracket without B_(s-1) exceeds p). In (ii) the numerator p-2s-2 is odd and nonzero and B_s>0, so V≠0. In (iii) reduced size forces s<=(p-3)/2. For p>=7, |p²-2ps-4p+4|>=p-4 (at the endpoint it is 4-p, and one step down adds 2p). Also B_s>=p-2 for 1<=s<=(p-3)/2. Hence |V|>=R(p-4)/2>R-s. For p=5 only s=1 is possible and |V|=2≠R-s=3; p=3 has no admissible such residue with k>=p. All three possibilities contradict (7). This proves Theorem A.

## 5. Evidence and remaining research

[Exact Python replay](../sims/check_square_puncture81.py), primes through 61: 452,690 weighted coefficients, 29,891 carry-grid parameters, 512 unit-filter survivors, 9,953 nonunit-filter survivors and 689 terminal formula checks PASS, including the literal exceptional branches. The finite sweep is corroboration, not a cutoff. [Lean scalar arithmetic](../sims/SquarePuncture81.lean), Lean 4.36.0-rc2: seven standard-axiom declarations kernel PASS, no sorryAx. The complete character and counting proof is analytic.

Theorem B gives a useful first quotient restriction for every odd p-group; the next obligation is arbitrary higher exponent and rank when xi belongs to span(alpha). In cyclic p^E with unit a, complete-coset averaging leads to a hierarchy of smaller signed triangular transforms after factoring p^(j-1) from t and resolving the i,j residues. Binomial dominance or exact modular carry rigidity may reduce this hierarchy. Do not claim a general two-point classification from the present proof.

No new original count; the bounded literature assessment in the elementary manuscript remains applicable and independent priority review is pending.
