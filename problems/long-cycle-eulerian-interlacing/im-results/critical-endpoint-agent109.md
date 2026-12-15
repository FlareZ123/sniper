# Exact endpoint criterion for long-cycle real-rootedness and finite mixture geometry

Agent109, 2026-12-15. **Author-level companion; independent review and external priority pending.** No original-problem count change. This sharpens the algebraic ratio condition in [universal-cycle-cutoff-agent109.md](universal-cycle-cutoff-agent109.md), proof blob 7da39c39e65fa33a53ed8ce120322fa13ad0018a, and the one-integer ambiguity in [repeated-long-cycle-phase-agent109.md](repeated-long-cycle-phase-agent109.md), proof blob 299b9b9fec3372e8e3fe61578fa3d26c9145a55e. The uniform middle sign lemma from the first of these manuscripts is an explicit dependency; this is not a new independent review of that lemma.

## 1. Statements

Fix a real constant A with 9/4<A<3. Uniformly for all sufficiently large integer L, all L<=n<=A^L, and every nonzero nonnegative mixture P of descent polynomials divided by t of conjugacy classes of S_n whose cycle lengths are all at least L, let P^+=P, P^-=t^(n-3)P(1/t), with the exact necklace alphabets

    P^sigma(t)=(1-t)^(n+1) sum_(q>=2) F_q^sigma t^(q-2).

All F_q^sigma>=0 and F_q^sigma>0 for q>=3. An endpoint is active if F_2^sigma>0 (the forward endpoint always is). At each active endpoint suppress sigma and put

    x=F_3/F_4, R=F_3^2/(F_2 F_4),
    a=F_5 F_3/F_4^2, b=F_6 F_3^2/F_4^3,
    h_q=(F_q/F_4) x^(q-4), q>=5,
    f(u)=-u+u^2+sum_(q>=5) (-1)^(q-2) h_q u^(q-2).

The function f is strictly convex on [0,2] and has a unique minimum at u0 in (0,1). Define Rcrit=1/(-f(u0)). This depends only on the high alphabets q>=3; all dependence on the binary alphabet in the local normalized series is the additive constant 1/R.

**Theorem 1 (exact criterion).** P is real-rooted iff R>=Rcrit at every active endpoint. It is simple real-rooted iff all these inequalities are strict. If each active endpoint has R>1, the exact number of nonreal zeros is twice the number of active endpoints with R<Rcrit; each equality produces exactly one negative double zero. All other zeros are simple negative. A reverse endpoint with F_2^-=0 contributes no obstruction and the quotient degree is n-4 rather than n-3. Uniformly over the stated range,

    a=(15/16)^n exp(o(n)), b=(27/32)^n exp(o(n)),
    u0=1/2+3a/8+O(a^2),
    Rcrit=4-2a-5a^2/4+b+O(a^3).                         (1)

In particular Rcrit<4 strictly. Thus the previous R>=4 criterion was sufficient but not necessary, and the endpoint difference is genuinely realized by exact rational mixtures (Section 5). For a pure repeated type at the one ambiguous integer C+1, the criterion reduces the decision to one scalar minimum at each active endpoint, with rapidly convergent rational enclosures for strict cases; it does not assert that the integer always falls on one particular side.

**Theorem 2 (all-mixture criterion by two endpoint intervals).** For fixed n,L in the same uniform range, let S be any nonempty finite set of allowed conjugacy classes. If any class in S is not real-rooted, universal mixture real-rootedness already fails. Otherwise take a common sample radius r4=exp(-(n-1) tau_4), tau_j=(1/2) log((j+1)/(j-1)). For each sign and class let I_sigma be the closed interval in [0,r4] on which P^sigma(-r)<=0. For a positive binary endpoint I is the interval between its two local real roots in the r variable, possibly a singleton; for a zero binary endpoint I=[0,r1] where r1 is its unique strictly positive local root. Then all nonnegative mixtures of S are real-rooted iff the I_+ of all classes intersect and the I_- of all classes intersect. If all classes have zero reverse binary alphabet, that endpoint condition is automatic. Failure of an intersection furnishes two classes and a nonnegative mixture of them with nonreal zeros. For active endpoints this is an explicit finite interval test, not just an abstract compatibility assertion. One needs only the largest lower endpoint and smallest upper endpoint (and the classes attaining them), not a search over mixture coefficients.

**Theorem 3 (exact binary-ratio extremum).** At a fixed sign, normalize each class by its positive F_4 and set (x_i,y_i)=(F_3/F_4,F_2/F_4). For every nonnegative mixture after normalization, (x,y) is in the convex hull of these points. The maximum y/x^2 is achieved by a mixture of at most two classes; it can be computed exactly by checking endpoints and a single explicit rational interior candidate per pair. If each x_i^2/y_i>=R0>0 (interpret y_i=0 as infinity), and K=max x_i/min x_i, the sharp universal estimate is

    R_mix >= R0 * 4K/(K+1)^2.                            (2)

This improves the previous lower estimate R0/K by an asymptotically fourfold factor as K grows. The constant is best possible given only R0 and K. The exact geometric criterion in Theorem 2, rather than a bound on R alone, decides actual real-rootedness.

## 2. Uniform endpoint estimates and scalar classification

Use Section 2 of the universal-cutoff manuscript: F_q=p q^n U(sigma/q), p>0, where U is a convex combination of normalized alphabet polynomials. For all q>=3 the sum of factor coefficient-error norms at 1/q is at most

    E_q=n q^(-L/2)+n^2 q^(-L)/(2L).

Individual factor errors are uniformly <1/2 for large L because n<=A^L and A<3. The same product bounds and convexity give exp(-2E_q)<=U(sigma/q)<=exp(E_q). Since E_3/n<=3^(-L/2)+(A/3)^L/(2L)->0, uniformly for all q>=3 we have log(F_q/(p q^n))=o(n). Consequently x=(3/4)^n exp(o(n)); for each fixed q>=5,

    h_q = [(q/4)(3/4)^(q-4)]^n exp(o(n)).

In particular h_5=a, h_6=b have the rates (1), and h_7=(189/256)^n exp(o(n)). Uniformly for q>=5 the successive ratio satisfies

    h_(q+1)/h_q = (F_(q+1)/F_q) x <= (9/10)^n exp(o(n)),

using (q+1)/q<=6/5. This is uniform in q, by the high alphabet bounds, and justifies termwise differentiation on |u|<=2; for derivatives of order at most two the tail from q>=7 is O(h_7) there, by summing the geometric series with polynomial factors in q. We have b=o(a^2), h_7=o(a^3) (since 27/32<(15/16)^2 and 189/256<(15/16)^3). Thus uniformly on [0,2], with two derivatives,

    f(u)=-u+u^2-a u^3+b u^4+O(h_7).

It follows that f''(u)=2+o(1)>1, f'(0)=-1, f'(1)>0; the unique minimum lies in (0,1), and f(u0)<f(0)=0. The defining equation gives 2(u0-1/2)=3a u0^2-4b u0^3+O(h_7), so u0-1/2=O(a) and then u0-1/2=3a/8+O(a^2). Expanding f at 1/2 and using b=o(a^2), h_7=o(a^3), yields

    -f(u0)=1/4+a/8+9a^2/64-b/16+O(a^3).

The displacement contributes +(3a/4)(3a/8)-(3a/8)^2=9a^2/64 to -f; the O(a^2) error in displacement enters only at order a^3 or smaller. Taking the reciprocal gives (1).

For any active endpoint the exact normalized series is

    P^sigma(-x u)/[(1+x u)^(n+1) F_4 x^2] = 1/R+f(u).    (3)

For R>1, on the complex circle |u|=2, the leading term u^2 has magnitude 4, while |1/R-u+tail|<=3+o(1)<4. Rouche gives exactly two zeros inside that circle, counting multiplicity. On the real interval [0,2] the right side is positive at both ends (f(2)=2+o(1)), strictly convex, and its sign at its minimum is the sign of 1/R-1/Rcrit. Thus the two zeros are distinct negative t if R>Rcrit; they coincide in a double negative t if equal; otherwise no negative t is possible in that disk, and the two zeros form a nonreal conjugate pair. No positive t zero exists because the coefficient polynomial P^sigma has nonnegative coefficients and positive constant term. At u0 the second derivative is strictly positive, proving exact double multiplicity.

If R<=1 at any active endpoint, real-rootedness is already impossible by the first coefficient inequality. In fact the first three polynomial coefficients are A0=F2, A1=F3-(n+1)F2, A2=F4-(n+1)F3+binom(n+1,2)F2. They are nonnegative, A0>0 and A2>=F4(1-(n+1)x)>0. If every root were real, all would be negative and factorization gives A1^2>=2 A0 A2 (expand the square of the sum of reciprocal root moduli). But A1^2/(A0 A2)<=R/(1-(n+1)x)<2. If the endpoint is reciprocal, any nonreal root there implies a nonreal root of P. Since Rcrit=4+o(1), the failure classification agrees with the exact threshold in this case.

## 3. Global root count and common circle

Use the uniform middle reference signs established in Section 2 of the universal-cutoff manuscript. They give a fixed J>=4 independent of n,L, mixture weights, and sign, with the Eulerian reference signs at alpha_(J+1),...,alpha_(n-2-J), where alpha_i are the ordered negative roots of A_(n-1). The ordinary sample radii r_j=exp(-(n-1)tau_j), tau_j=(1/2)log((j+1)/(j-1)), lie in the jth Eulerian gap for fixed j and large n (Rouche applied to the q^(n-1) series, as proved there).

We strengthen the binary-ratio lemma of that manuscript: for any positive-binary endpoint with R>1, the q=j alphabet term dominates in absolute value the sum of all other terms on |t|=r_j, for every fixed 4<=j<=J+1. The proof is identical with the constant 4 in F_2<=F_3^2/(4F_4) replaced by 1. For q>=3 use F_q=p q^n exp(o(n)), strict logarithmic slope inequalities, and the uniform geometric high tail. For q=2 its log ratio to q=j, divided by n, is at most log(9/(4j))+(j-2)tau_j+o(1)<0. Indeed log(4j/9)=2 log(4/3)+log(j/4) is a sum of j-2 log increments each at least log(j/(j-1))>tau_j. The strict exponent does not depend on the mixture or R. Thus the circle r4 contains exactly two zeros counting multiplicity, also by Rouche. Furthermore 2x/r4->0 because log(4/3)>tau_4. So the two zeros identified in (3) exhaust that larger circle. In particular P^sigma(-r4)>0.

If the reverse binary alphabet is zero, q=3 is positive and dominates at r3 by the same strict high-alphabet inequalities, and all samples from j=3 onward have sign (-1)^j. On |t|=r4, q4 still dominates, so the two zeros counted there are the simple zero at 0 and exactly one simple negative zero (by the sign between -r3 and -r4). This also shows that P^*(-r)<=0 on [0,r4] precisely for the initial interval through that unique nonzero root, including r=0.

If all active endpoints have R>1, take the common forward mesh samples j=4,...,J+1, then the middle Eulerian reference nodes, then the reciprocal samples j=J+1,...,s, where s=4 if reverse binary positive and s=3 otherwise. Signs alternate at each junction by the reciprocal identity. There are exactly n+1-4-s gaps, each containing a distinct simple negative zero once the total degree is exhausted. For s=4 these plus the two roots in each cluster count n-3=deg P; for s=3 add only the two forward roots to count n-4=deg P. The cluster circles are disjoint from the mesh gaps (the zero at 0 of P^* when s=3 is only the degree drop). Degree exhaustion proves there are no other zeros, and every mesh root is simple. This proves Theorem 1, including mixed endpoints with equality. For D=tP the extra zero at 0 is simple because F2^+>0.

## 4. Universal mixture geometry and exact ratio optimization

For Theorem 2 first assume all classes are real-rooted. By Theorem 1 each active binary endpoint has R>=Rcrit>1; Section 3 proves q4 domination on the same circle for each class and both signs, including binary-inactive classes. Domination persists for every nonnegative linear combination: the positive q4 magnitudes add, and the other absolute magnitudes are bounded by their summed individual magnitudes. Thus every mixture has exactly two zeros (counting multiplicity) of each P^sigma inside |t|=r4, with no zeros on the circle. Forward and active reverse polynomials have positive value at 0 and -r4. For any one class the closed nonpositive set in this interval is precisely the interval between its two local real roots in the r=-t variable; double roots give singleton intervals. The binary-inactive case has the interval from 0 to its one nonzero local root, as proved above. No other zeros can interrupt these intervals.

If there is a common point of the intervals for a sign and a mixture is active there, the common point lies strictly between 0 and r4 (because at least one active constituent does). The mixture is nonpositive there and positive at both endpoints. It therefore has two real local zeros counting multiplicity: if the value is zero without a sign change it is an even-multiplicity zero, otherwise IVT provides two distinct zeros. In the zero-binary case the mixture has the simple initial zero and one simple negative root by the linear mesh signs. The middle mesh from Section 3 remains valid for every mixture by linearity of sample signs, even without any assumption on its R. With both endpoint intersections nonempty, degree exhaustion therefore proves real-rootedness of every mixture.

Conversely suppose an intersection is empty. Since these are finitely many closed intervals, the class attaining the largest lower endpoint and the class attaining the smallest upper endpoint have disjoint intervals. Pick c strictly between them. Both polynomials are strictly positive at -c. Every convex mixture of the two is positive there, and has exactly two local zeros inside the fixed circle r4. If every mixture were real-rooted, the two local roots in r=-t would be real and nonnegative. They cannot cross c, since the value at c never vanishes, and cannot escape across the circle. The number of roots with r<c is locally constant along the mixture parameter: apply the argument principle on the left portion of the disk cut at the vertical line Re(r)=c, whose boundary contains no root under the assumption of all-real roots. This includes a possible zero at r=0 at one endpoint, and roots counted with multiplicity. The number is 2 for the class whose interval lies below c and 0 for the other. Contradiction. Thus some two-class mixture has a nonreal local root, hence a nonreal zero of P. This includes degree-changing mixtures and degenerate intervals.

For Theorem 3, at any fixed normalized x in the convex hull the largest y is achieved by an extreme point of the compact weight polytope with constraints sum weights=1 and sum weights*x_i=x. Such an extreme point has at most two positive entries: if three were positive their columns (1,x_i) are linearly dependent, and moving a sufficiently small distance along the dependence in both directions contradicts extremality. Compactness and x_i>0 prove the global maximum of y/x^2 is therefore on some pair segment. Order a pair by x0<=x1 and let dx=x1-x0, dy=y1-y0. If dx=0 or dy<=0 the maximum is at an endpoint. Otherwise differentiation yields

    d/dt [(y0+t dy)/(x0+t dx)^2]
       =[x0 dy-2 dx y0-t dx dy]/(x0+t dx)^3.

The only candidate beyond endpoints is t*=(x0 dy-2 dx y0)/(dx dy) if 0<t*<1, with exact score dy^2/[4 dx (x0 dy-dx y0)]. This formula is rational for integer necklace alphabets. If all y_i=0, there is no active binary obstruction and the score is identically zero.

Finally set m=min x_i, M=max x_i, mu=E x_i. From (x_i-m)(M-x_i)>=0,

    E x_i^2 <= (M+m)mu-mM <= [(M+m)^2/(4mM)] mu^2.

The second inequality is exactly the square ((M+m)mu-2mM)^2>=0 after multiplication by 4mM. Since y_i<=x_i^2/R0, this proves (2). Sharpness follows by taking just x=m,M, y=x^2/R0, with mass m/(M+m) at M (the other mass at m). The optimal score is then (M+m)^2/(4mM R0). This is an exact refinement of the ratio spread bound, but not a claim that arbitrary prescribed (x,y) pairs occur as necklace alphabets.

## 5. Reproducible exact evidence and limitations

[critical_endpoint109.py](../sims/critical_endpoint109.py) checks 10,625 exact segment sample inequalities and sharp Kantorovich factors, 64 rational quartic minimum brackets, and two actual reverse mixtures at (L,r,n)=(8,134,1072) and (10,566,5660). These last use the even repeated type and the odd-heavy type from the universal-cutoff obstruction, but with different rational weights chosen by exact bisection. They certify R<4 and two distinct negative roots in (-2x,0), by evaluating alternating-tail bounds at u=0,1/2,2. For the finite witnesses, every alphabet factor error at q>=5 is <1/2, and the ratio of successive h_q u^(q-2) is <1 for q>=5, u<=2 by the exact inequality 2x(6/5)^n 2^ceil(6E)<1, E=n*5^-floor(L/2)+n^2/(2L*5^L), since exp(3E)<=2^ceil(6E). With d=1/R-1/4 in (0,a/16), b<a/2 and a<1/8, we have H(1/2)<=d-a/8+b/16<0 and H(2)>=2+1/R-8a>0. These finite checks demonstrate that the endpoint correction is genuinely needed; they do not prove global real-rootedness at those finite L or establish a numerical lower cutoff for the asymptotic theorem. Push-only CI head cb75464a153f838407b112f4253f50e4a2e4e83b, [run 49613840726](https://github.com/FlareZ123/sniper/actions/runs/49613840726), matched head SHA and queued at checkpoint. No full Lean formalization is claimed. The polynomial and analytic proofs above, not finite root plots or a floating discriminant, establish the asymptotic exact criterion.

For strict comparisons in Theorem 1 a rational bisection bracket on f' together with a geometric tail enclosure suffices; exact equality, if required, is decidable by computing the finite necklace numerator and its derivative gcd and isolating its roots. The latter is not claimed to be efficient for enormous n.

Remaining: independent review of the middle-sign dependency and the new local/global criterion; literature priority check; determine whether the pure repeated ambiguous integer can ever lie in the exponentially narrow correction interval, and identify the extremal endpoint-interval classes in Theorem 2 without enumerating all partitions. The original catalogue gap theorem is already prior-resolved; these are companion advances, not another counted original solution.
