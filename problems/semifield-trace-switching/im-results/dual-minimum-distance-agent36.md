# Exact binary dual distance and all minimum supports

Agent36, 2026-12-04; issue #3100. Quantitative/coding-theoretic companion to Hou–Ozbudak–Zhou, *Switchings of semifield multiplications*, arXiv:1406.1067v1, Proposition 5.1. Independent review and scoped external priority pending; no additional original-question count. The unrestricted primal degree-eleven minimum is not claimed.

## Theorem

Let K=GF(Q), Q=2^n, and let C_n be the binary code on K* formed by the functions

    f(x)=c+sum_(d=1)^(n-1) Tr_(K/F2)(a_d x^(2^d-1)).

For every n>=4, the dual C_n^perp has minimum distance exactly 10. Its number of weight-ten words is

    A10=(Q-1)(Q-2)(Q-8)/720   if n is odd,
    A10=(Q-1)(Q-4)^2/720      if n is even.                 (1)

Their supports are precisely the ten roots in K of the separable polynomials

    P(X)=X^10+A X^6+B X^5+C X^4+B^2,   A,C in K, B in K*.  (2)

Equivalently they are the complements of the six roots of

    R(X)=X^6+A X^2+B X+C                                  (3)

inside the corresponding affine four-flat over F2. More generally, over every K the number of K-roots of any polynomial (2) belongs to {0,1,2,4,10}; (2) splits if and only if (3) splits.

For a minimum support S, let r=dim_F2 span(S) and r'=dim_F2 span(S^{-1}). Then

    r=4 if C=0, otherwise 5; r'=4 if A=0, otherwise 5.

Write D=A10, E=(Q-1)(Q-4)/60 for even n and E=0 for odd n, and F=(Q-1)/5 if 4|n and F=0 otherwise. The counts for (r,r')=(4,4),(4,5),(5,4),(5,5) are respectively F,E-F,E-F,D-2E+F. In particular every degree-eleven minimum support has ranks (5,5), and D=11,866,459. Degrees 1,2,3 have zero dual (the interval exponents exhaust all nonzero residues, with the constant completing the code).

## 1. Small dual supports and necessity

By nondegeneracy of the field trace pairing, a set S of distinct nonzero field elements supports a dual word exactly when its cardinality is even and

    p_(2^d-1)=sum_(x in S) x^(2^d-1)=0, d=1,...,n-1.       (4)

For each 1<=d<n, raising p_(2^(n-d)-1)=0 to 2^d gives p_(-(2^d-1))=0, using x^(Q-1)=1. Thus (4) includes both first and third power sums of S and S^{-1} for n>=4. Write e_j for the elementary symmetric coefficients of S, e_0=1, and m=|S|. In characteristic two Newton's identities give e_1=p_1=0 and e_3=p_3=0 whenever m>=3 (p_2=p_1^2). The elementary coefficients of S^{-1} are e_(m-j)/e_m. Consequently e_(m-1)=0 and e_(m-3)=0 when those indices are applicable. For every positive even m<=8 these equations kill all odd-indexed elementary coefficients. The monic support polynomial would be a polynomial in X^2, contradicting distinct roots. Hence the dual distance is at least ten.

Let m=10. The only possible odd-indexed coefficient is e_5=B, necessarily nonzero by separability. Newton's identity gives p_5=B and p_7=e_2 B (all other terms vanish by p_1=p_2=p_3=p_4=0 and e_1=e_3=e_7=0). Since p_7=0, e_2=0. Applying this same argument to S^{-1}, using p_-7=0, yields e_8=0. Put A=e_4 and C=e_6. The polynomial is now X^10+A X^6+B X^5+C X^4+e_10. The recurrence for powers beyond degree ten gives

    p_9=A B, p_11=C B, p_10=B^2,
    p_15=A p_11+B p_10+C p_9+e_10 p_5
        =B(B^2+e_10).

Here p_15=0 by (4) if n>=5; if n=4 it is zero because every x^15=1 and |S|=10 is even. Hence e_10=B^2, proving (2).

## 2. Sufficiency and the six-root duality

The following exact product identity holds:

    P(X)R(X)=X^16+A^2 X^8+C^2 X^4+A B^2 X^2+B^3 X+B^2 C. (5)

The derivative of the right side is B^3!=0. Its nonconstant part is F2-linear on an algebraic closure, so its sixteen distinct roots constitute one affine four-flat H (a translate of the four-dimensional kernel). The roots of P and R partition H; P has no zero root. This also proves their separability and disjointness.

Suppose P splits in K, with root set S. Its shape gives p_-1=e_9/e_10=0, p_0=0, p_1=p_3=p_7=0 by Newton identities. By (5), on H the function X^16 is a K-linear combination of 1,X,X^2,X^4,X^8. Repeated squaring and substitution show the same for every X^(2^d), d>=4. Divide each identity by x and sum over S. The five initial sums p_-1,p_0,p_1,p_3,p_7 vanish, hence so do all the sums (4). This proves sufficiency without any finite-degree cutoff.

Ten distinct points of an affine four-flat affinely span it (a three-flat has only eight). Thus P splitting implies H subset K and R splitting. Conversely the six distinct roots T of R have sum zero. No four-element subset of T sums to zero, since its complement would be two distinct elements summing to zero. No two-element subset sums to zero either. Consequently every five of the six are affinely independent over F2: an affine dependence among at most five points would have an even, nonempty support of size two or four. Thus they affinely span H, and R splitting also implies H subset K and P splitting. The two maps on split polynomials are inverse, with identical A,B,C. This proves the equivalence and the support bijection.

In fact the ten points of H outside T are the sums of three roots of R, indexed by the ten unordered partitions of T into two triples: complementary triples have equal sums, while any other equality would give a two- or four-element subset summing to zero. No triple sum is in T, for the same reason. Frobenius on T permutes the six roots and hence acts on the ten triple partitions. Its number of fixed partitions, which is exactly the number of K-roots of P, depends only on the cycle type on T:

    1^6:10; 2 1^4:4; 2^2 1^2:2; 2^3:4;
    3 1^3:1; 3 2 1:1; 3^2:1;
    4 1^2:0; 4 2:2; 5 1:0; 6:1.

The table follows by counting triples that are fixed as a set or sent to their complement and dividing by two. This explains the root-count restriction for arbitrary parameters, not just split P.

## 3. Exact all-field count

Count ordered six-tuples of pairwise distinct elements of K with elementary coefficients e_1=e_2=e_3=0; zero is allowed as a root. Their support polynomial has form R(X). Its derivative is B=e_5; distinct roots imply B!=0. Conversely each split R is counted 6! times.

Group the ordered tuple into consecutive pairs. Their nonzero differences are u,v,w=u+v, because e_1=0. In particular u,v are nonzero and distinct, and so are all three differences. Let p,q,r be the products within the three pairs, so their quadratics are X^2+uX+p, X^2+vX+q, X^2+wX+r. Comparing e_2 and e_3 gives

    p+q+r=u^2+uv+v^2,   u p+v q+w r=uvw.
    v p+u q=w^3.

Every solution is uniquely of the form

    p=vw+t, q=uw+(v/u)t, r=uv+(w/u)t, t in K.

At t=0 the three pairs are {v,w},{u,w},{u,v}, hence not pairwise disjoint. The quadratic with nonzero linear coefficient u splits in K iff Tr(p/u^2)=0, and similarly for the others (the image of z -> z^2+z is the trace-zero hyperplane). The t=0 pair quadratics split, so all three splitting conditions reduce to the homogeneous trace equations

    Tr(t/u^2)=Tr(t/(uv))=Tr(t/(uw))=0.                    (6)

There are exactly Q/2^j solutions for t, with j the F2-rank of 1/u^2,1/(uv),1/(uw). With z=v/u this rank equals that of 1,1/z,1/(1+z). All three elements are distinct and nonzero. Their only possible nontrivial dependence is their sum, which is zero iff z^2+z+1=0. Thus j=2 for the two primitive cube roots when n is even, and j=3 otherwise.

No other splitting solution has a repeated root. Indeed the product of the pair quadratics has e_1=e_2=e_3=0, so its derivative is the constant B. Any repeated root forces B=0, making every multiplicity even. Since the three pairs are internally distinct, every root then occurs exactly twice, with the three unordered pairs forming a triangle. Its three vertices have sum zero because e_2 is their sum squared; the three differences u,v,w are exactly its vertices. This is precisely t=0.

For fixed u,v there are therefore 8*(Q/2^j-1) ordered distinct sextuples, the factor 8 independently ordering the two roots in each pair. Sum over u!=0 and z=v/u not 0,1. With delta=1 for even n and 0 otherwise the ordered count is

    (Q-1)[(Q-2-2delta)(Q-8)+2delta(2Q-8)]
      =(Q-1)[(Q-2)(Q-8)+2delta Q].

Divide by 6!=720 to obtain (1). For n>=4 this number is positive, so the lower bound is attained for every such degree.

## 4. Exact rank profile

The constant term of (5) is B^2 C. Thus H contains zero iff C=0. Since the ten points of S affinely span H, their linear rank is 4 when H is linear and 5 otherwise. The reciprocal polynomial of P, normalized to be monic, is again (2), with parameters (C/B^2,1/B,A/B^2). Hence r'=4 iff A=0.

To count C=0, count split R with one root zero. In the previous ordered-pair argument insist the first root is zero and the second is u. Then p=0, q=w^3/u, r=v^3/u. For z=v/u the remaining quadratic split conditions are

    Tr((1+z)^3/z^2)=0, Tr(z^3/(1+z)^2)=0.

The first trace equals Tr(z+1), the second Tr(z), since the extra terms are respectively z^(-1)+z^(-2) and (1+z)^(-1)+(1+z)^(-2). Both vanish iff n is even and Tr(z)=0. There are Q/2-2 such z excluding 0,1. The repeated-root case p=vw is impossible since v,w!=0. Each u,z supplies four ordered tuples with first root zero. Dividing 4(Q-1)(Q/2-2) by 5! gives E as stated. The same count holds for A=0 by inversion. If A=C=0 then R=X(X^5+B) splits iff 5 divides Q-1 and B is a nonzero fifth power; exactly F choices. Inclusion–exclusion gives the full rank profile.

## 5. Consequences and exact diagnostic

The primal code is an orthogonal array of strength nine: any nine coordinate evaluations are independent, since otherwise their relation is a nonzero dual word of weight <=9. For a uniform random codeword with weight W and length N=Q-1,

    E[binom(W,j)] = binom(N,j)/2^j      (0<=j<=9),
    E[binom(W,10)] = (binom(N,10)+A10)/2^10.

Indeed a ten-subset outside the dual minimum supports has full projection rank, while each minimum support has exactly the single parity relation (a second relation would have smaller support); the all-ones vector satisfies it because ten is even. These are exact constraints on the primal weight enumerator, not a proof of the primal minimum. The ten-point checks are much more structured than generic low-weight dual relations. Their span, higher dual weights, and possible sharper primal constraints are separate mathematical questions.

An independent finite diagnostic [dual_minimum_agent36.py](../sims/dual_minimum_agent36.py) enumerates polynomial parameters after scaling B through fifth-power cosets, computes all roots via the linear equation for C at fixed A,x, checks every split support's power sums directly, and checks its two binary ranks. It verifies the analytic count/rank formula and observed root-count restriction in degrees 4 through 11. No finite computation is a premise of the theorem.

    n    A10
    4    3
    5    31
    6    315
    7    2667
    8    22491
    9    182427
    10   1478235
    11   11866459

Source comparison: [arXiv:1406.1067v1, Prop. 5.1](https://arxiv.org/abs/1406.1067) identifies the cyclic code with exactly these dual defining zeros but does not state the all-degree dual-distance/count theorem in the indexed text. A scoped search for the specific defining exponents and weight-ten formula did not identify this result; related weight-ten results for the distinct two-zero BCH family are not the same theorem. Final journal PDF/complete priority remains pending. In particular the existing Q3.7 A+B accepted primal candidate remains unchanged, and this result is not a new original-problem count.
