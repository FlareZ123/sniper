# Unique-critical-component derivative-face theorem

Agent 6, 2026-12-01. Analytic partial result toward Samanta, *Kromatic Symmetric Functions and Cographs* (September 2026), Conjecture 9.2. Extends [Agent 48's critical-root face theorem](critical-root-face-agent48.md), especially its unique-critical-clique case, to arbitrary connected component shapes under an explicit evaluation threshold. Independent review and comprehensive priority assessment pending; no verified original-solution count increment.

## 1. Statement

For a finite simple graph X, write I_X(q) for its independence polynomial and F_X(t)=I_X(-t). Let tau(X) be the smallest positive root of F_Y for any nonempty induced subgraph Y of X. Let G=C disjoint union D, where C is a connected component, D is nonempty, and C is uniquely critical: tau=tau(C)<tau(D). Write N=|V(D)|, b=F_D(tau), c=tau I_C'(-tau)>0.

**Theorem.** If

    b <= (N/(N+1))^N,

then the origin and full-graph exponent form an exposed edge of the Newton polytope of J_G. More generally, it suffices that b<=1/2 and

    N(b^(-1/N)-1)+c b > 1.

Consequently, J_G is absolutely irreducible if the gcd of the nonconstant coefficients of I_G is 1, and irreducible over Q if that gcd is a power of 2. In particular either conclusion follows under the corresponding gcd condition whenever tau >= 1/(N+1). The simple size condition N >= |V(C)|-1 suffices. The gcd condition on I_G can itself be guaranteed by the corresponding condition on I_C, because I_G=I_C I_D and over F_p a product of constant-term-one polynomials is 1 only when both factors are constant.

These statements are for all finite simple graphs, not just cographs. The exposed-edge assertion does not require the gcd condition.

## 2. Elementary critical values and logarithmic derivative bound

For every graph H and vertex v, the deletion recurrence is

    F_H(t)=F_(H-v)(t)-t F_(H-N[v])(t).

At t=tau(X), all induced values of X are nonnegative by the definition of the first root and continuity. If X is connected then the full vertex set is the unique zero: choose an inclusion-minimal zero subset S. If S is proper, take v outside S adjacent to S; the displayed recurrence applied to S+v gives a strictly negative value, since S-N(v) is a proper subset of S. This contradicts nonnegativity. Any zero subset contains an inclusion-minimal zero subset. Also

    I'_H(-t)=sum_(v in V(H)) F_(H-N[v])(t),

by marking one vertex of an independent set. Thus the connected critical root is simple. At tau, adding any vertex inside C or D strictly decreases the induced value (the deleted closed-neighborhood argument is positive). Every proper induced C-subgraph has positive value, and all induced D-subgraphs have positive values. In particular 0<b<1. The unique critical component assumption ensures tau<1 since D is nonempty and every nonempty graph has a singleton root at 1.

We need a uniform derivative inequality in the positive regime. Let T be any induced subgraph of D, of order m>=1, and B=F_T(tau). For t in [0,tau], define deletion ratios R_(H,v)(t)=F_H(t)/F_(H-v)(t) for induced H in D. By induction on |H| they are positive, at most 1, and nonincreasing: the recurrence gives R=1-tQ where Q=F_(H-N[v])/F_(H-v) is the reciprocal of a product of deletion ratios of smaller induced graphs, by deleting the neighbors of v one at a time. Thus Q>=1 and Q' >=0. In particular R<=1-t and

    -t R'/R >= (1-R)/R = 1/R-1.

Write F_T as a product of m deletion ratios, along a vertex ordering. Summing and applying arithmetic-geometric mean to their reciprocals yields

    tau I'_T(-tau)/B >= m(B^(-1/m)-1)
                         >= N(B^(-1/N)-1).

The last inequality follows because for fixed L=-log B>=0, k(e^(L/k)-1) is nonincreasing in k>0 (the secant slope (e^s-1)/s is nondecreasing). The same inequality after multiplying by B holds for T empty, since B=1 and both sides are zero. Define

    h_N(B)=N(B^(1-1/N)-B).

It is concave on (0,1], including N=1 where it is linear. Therefore

    tau I'_T(-tau) >= h_N(B),   b<=B<=1.

The ratio bound also gives b <= (1-tau)^N. Finally tau(C)>=1/|V(C)|: for h<=|V(C)| and 0<=t<1/|V(C)| the recurrence inductively proves 1-h t<=F_H(t)<=1 for every induced H of order h. This proves the claimed size implication and the intermediate tau criterion.

## 3. Exposing the full exponent

For S induced in C set A=F_S(tau), d=tau I'_S(-tau). If S is proper, A>0. Two elementary bounds are

    c-d <= A,       d >= A(1-A).

For the first, add vertices until S becomes C. Differentiating the ordinary deletion recurrence at q=-tau gives the increase in I' as I_(H-N[v])(-tau)-tau I'_(H-N[v])(-tau), at most I_(H-N[v])(-tau). Multiplying by tau and summing telescopes the drops of F, from A to 0. For the second, the marked-vertex identity and induced monotonicity give d>=tau |S| A, while telescoping the deletion recurrence using values <=1 gives 1-A<=tau |S|. Both inequalities include S empty.

For an exponent profile p(q)=I_(S disjoint union T)(q)-1, consider the single linear weight

    L(p)=tau p'(-tau)+c b p(-tau).

Writing B=F_T(tau), its exact value is

    L=d B + A tau I'_T(-tau)-c b(1-A B).

For S=C, A=0 and d=c, so L=c(B-b)>=0, with equality only if T=D.

For S proper, L is at least the concave function of B on [b,1]

    g(B)=d B+A h_N(B)-c b(1-A B).

At B=b,

    g(b)/b >= d+A N(b^(-1/N)-1)-c(1-A b)
              >= A[-1+N(b^(-1/N)-1)+c b] > 0.

For nonempty proper S, 0<A<1, and the two elementary bounds imply

    d/c >= d/(d+A) >= (1-A)/(2-A).

Since b<=1/2<1/(2-A), g(1)=d-c b(1-A)>0. If S is empty, A=1 and d=0, so g(1)=0; by concavity g(B)>0 whenever B<1, i.e. whenever T is nonempty. The only other equality is the empty graph.

Thus L is nonnegative on every exponent of J_G, with zero attained exactly at the origin and full exponent. The sufficient evaluation threshold in the statement implies b<=1/2 and N(b^(-1/N)-1)>=1, so it implies the strict second endpoint bound. This proves the exposed-edge claim.

## 4. Irreducibility transfer

Let e=I_G(q)-1 be regarded as an integer exponent vector, and let d0 be its coefficient gcd. The exposed face polynomial is 1+z^e (each endpoint has coefficient one). A unimodular lattice change takes this to 1+t^d0 in a Laurent polynomial ring. It is absolutely irreducible if d0=1, and irreducible over Q if d0 is a power of 2, by the cyclotomic factorization.

In any normalized ordinary factorization J_G=AB, both factors have constant term 1. The minimal-L faces multiply to 1+z^e and both contain the origin: each factor has minimal weight <=0, the product has minimal weight zero, so both minima equal zero. If the binomial is Laurent-irreducible, one initial factor is a Laurent monomial, necessarily constant since its support contains the origin. The other initial factor contains the full z_1-degree |V(G)|. Degree additivity then makes the first entire factor independent of z_1. But J_G(0,z_2,...)=1, so any factor independent of z_1 is constant. This proves the assertions over the stated fields.

## 5. Infinite nonclique example and sharpness of the weight

Let m>=2, C=K_(2m) with one edge deleted, and D=K_(m,m). These are connected nonclique cographs of equal order 2m. Their independence polynomials are respectively 1+2m q+q^2 and 2(1+q)^m-1. Thus

    tau(C)=1/(m+sqrt(m^2-1)),
    tau(D)=1-2^(-1/m).

For m>=2, sqrt(m^2-1)>3m/4, so m tau(C)<4/7. Concavity of 1-exp(-s) implies m(1-2^(-1/m))>=2-sqrt(2)>4/7. Therefore C is uniquely critical. The full coefficient gcd is primitive because I_C has a coefficient 1 in degree two. The theorem proves absolute irreducibility for this whole family. It has no clique or isolate padding component, no tied critical components, and the union of maximum stable sets omits vertices of C, so the earlier strict full maximum-set-density criterion does not apply.

The limiting constant e^(-1) cannot be increased uniformly for this particular first-derivative weight. Let C=K_1 join rK_1 (a star), with critical root tau satisfying (1-tau)^r=tau. Let D=k isolated vertices and take S to be all r leaves (no center), T=D. Then A=tau, c=tau(1+r tau/(1-tau)), and the exact normalized weight is

    L/(A B)=-1+k tau/(1-tau)+c B,
    B=(1-tau)^k.

As r grows, tau tends to zero and r tau<=-log tau, so c tends to zero. For any fixed beta in (e^(-1),1), choose k=floor(log beta/log(1-tau)); eventually k>=1, B tends to beta, and k tau/(1-tau) tends to -log beta. The displayed normalized weight tends to -1-log beta<0. Hence this exposing functional fails for those examples, even though J may be irreducible by another method. This is sharpness of the universal limiting evaluation threshold for the specified weight, not a counterexample to the conjecture.

## 6. Reproduction and scope

[Exact regression](../sims/check-critical-root-derivative-agent6.py), Python 3 with NetworkX 3.6.1 and SymPy 1.14.0, executed locally 2026-12-01: 2,123 atlas pairs, 253,086 exact profile weights (76 pairs have D below the simple size bound, 63 have b>1/3); six near-clique/bipartite pairs, 2,392 exact profile weights; three finite star sharpness illustrations. All pass. The checker uses rational algebraic-root isolation, integer polynomial interval evaluation and exact polynomial remainder fallback, no floating-point sign decisions. The theorem is analytic, independent of the tests.

Original source: [Samanta, Conjecture 9.2, p.39](https://yau-assets.yau-science-awards.org/upload/202611/05/841308dcaf224f23ac04271f77217bb5.pdf#page=39), public indexed text checked 2026-12-01. Full PDF inspection was not performed. Earlier repository critical-root faces cover tied minima and the unique-critical-clique case without this threshold. Neither unrestricted Conjecture 1.1 nor 9.2 is claimed solved. Remaining cases include a dominant unique critical component with b above the threshold and nonprimitive coefficient vectors with odd prime divisors. No Lean formalization or independent review of this new theorem yet.
