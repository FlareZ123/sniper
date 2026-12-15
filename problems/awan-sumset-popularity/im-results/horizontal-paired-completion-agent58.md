# Completion of odd-degree pure horizontal paired masks by separated binomial curves

Agent 58, 2026-12-15 UTC, Director task #5406. Author-level analytic result, independent review requested. Completes the paired-mask residual of [affine reflection lines](affine-reflection-agent58.md), not the unrestricted Q1 problem.

## 1. Separated centered binomial curve lemma

For n>=3 odd, h>=2, let G(T)=binom(h+n-T,n), H=h+(n+1)/2. For every nonzero complex constant C and every nonzero complex constant c,

    f(X,Y)=C G(X)+G(Y)+c

is absolutely irreducible of degree n. More generally the same proof works for a real odd-centered polynomial of degree n whose n-1 critical points are simple and whose critical values are distinct and have sum zero.

**Proof of the critical value property.** Put n=2m+1 and Q(s)=product_(j=-m)^m (s-j), so G(H+s)=-Q(s)/n!. Its n simple real roots give by Rolle exactly n-1 distinct real critical points, one in each consecutive interval. Thus each is simple and has nonzero critical value. Q is odd, so critical points and critical values occur in opposite pairs. On the positive intervals (j,j+1), j=0,...,m-1, the absolute critical values are strictly increasing. Indeed for 0<s<m-1 not a root,

    |Q(s+1)|/|Q(s)| = (s+m+1)/(m-s)>1.

Take the maximum-absolute-value point in (j,j+1), for j<m-1, and shift by one to get a strictly greater value in (j+1,j+2). The maxima occur at the unique interior critical points, since the endpoints are zeros. The magnitudes on the positive side are therefore distinct; reflection gives the opposite values on the negative side. All n-1 critical values of G are distinct and their sum is zero.

**Proof of irreducibility.** The top homogeneous part of f is a nonzero constant times C X^n+Y^n, which is squarefree; the projective closure is smooth at infinity (its partial derivatives in X,Y cannot both vanish at a projective point at infinity). Its affine singular points must satisfy G'(X)=G'(Y)=0. For each of the n-1 possible X-critical values there is at most one possible Y-critical value because all are distinct. If there were exactly n-1 singular points, the affine map v -> -C v-c would permute the critical value set. Summing that permutation gives 0=-(n-1)c, impossible. Hence there are at most n-2 affine singular points. At each, the Hessian is diagonal with nonzero entries C G''(X),G''(Y); it is an ordinary node with two distinct tangent directions over C. In particular any intersection of distinct irreducible components at such a point has intersection multiplicity one.

If f=A B with both factors of positive degree, there are no repeated components (otherwise the singular locus would be positive-dimensional), and there are no intersections at infinity. Bezout for the homogenizations gives deg(A) deg(B) intersection multiplicity, at least n-1 since their degrees sum to n. Every intersection is an affine node, so the total is at most n-2, contradiction. This proves the lemma over C. Neither a height condition on C,c nor a genericity assumption on the level is used.

A useful restriction principle: if a degree-n multivariate polynomial restricts on an affine plane to an absolutely irreducible polynomial still of degree n, then the original polynomial is absolutely irreducible. Any nontrivial product restriction is nonzero and the sum of degrees of the restrictions equals n, so neither original factor can lose degree (including becoming constant). A contradiction follows.

## 2. Remaining two-straddle horizontal case

Assume odd n>=5 and a pure horizontal minimum fan with M>=4. Every triangle has either 0 or 2 retained joins. In the notation and transfer chart of [affine reflection lines](affine-reflection-agent58.md), all cases were proved except possibly both straddle with equal W signs e1=e2=e, exactly one end occupied, and no certified private join. Root at the occupied end. Write p for signed short axis, q_j=q+j p (0<=j<=N=M-3), r1=p-q, r2=q_N. The interior long singletons are q_j, j<N; the two tips are r1,r2. Let m be the number of occupied interior triangles, d the number of included internal diagonals. The final ear is unoccupied, so its incoming diagonal is omitted.

Use x1,x2 difference transfers, balanced pair sum w, a0=x1+x2,b0=x1-x2. Put

    A=p.a0, B=q.b0, E=p.b0, C0=e p.w,

and s1,s2 the two straddling tip singleton evaluations. The ordinary singleton evaluations are A and B+jE. Directly from the frozen maximum table (or the calculations in the reflection note), the interior paired join evaluations are

    A/2+B+(j-1/2)E +/- C0       (triangle inserting q_j, 1<=j<N).

The root join pair is

    A/2+B-E/2+C0,   A/2+s1+E/2-C0.

Indeed the first is the root join with W coefficient e p; its U part is q.x1+r1.x2=A/2+B-E/2. Subtract it from the root triangle sum A+B+s1 for the other. Similarly the final pair, if retained, would be A/2+B+(N-1/2)E+C0 and A/2+s2-E/2-C0.

The equality of the two W signs gives the exact relation

    s1+s2 = ((N+1)A+2B+(N-1)E)/2 + (N+1) C0.

This follows from s1=r1.x2+e r1.w and s2=r2.x1+e r2.w by summing, since r1+r2=(N+1)p. In particular impose the homogeneous two-dimensional slice A=E=C0=0 and let B and s2 vary independently; then s1=B-s2. The independence is explicit: b0 is fixed by p.b0=0,q.b0=B, a0 has p.a0=0 and freely variable q.a0, and w has p.w=0, freely variable q.w. The latter two variables permit arbitrary s2 with the stated s1+s2 relation; choose a linear section.

On this slice:

* short singleton is 0, N interior long singletons have value B, tips have s1 and s2;
* every included diagonal has value B;
* every interior occupied pair has B,B;
* root occupied pair has B,s1; final pair is absent.

Consequently the full prescribed-level polynomial is exactly

    F|slice = G(0)-D + C G(B) + G(s2),
    C=N+d-2m-1.                                    (1)

The root tip term and its matching join have canceled as polynomials, not just at leading order.

If C!=0, the separated binomial curve lemma with c=G(0)-D>0 proves absolute irreducibility of (1). Its degree is n, so the full F is absolutely irreducible by the restriction principle.

If C=0, choose the line B=t,s2=0 in this slice. Then F(t)=2G(0)-D!=0. On its direction all nonzero projections equal 1, and the final tip, short singleton, and all absent final terms are zero. The actual-point directional derivative of S_n is strictly negative. To see this, group terms in the ear rooting: root nonzero singleton projections are the long parent and root tip, and the two joins both project to 1, giving actual weight coefficient -w(p)<0 by the join sum identity. Each of the N-1 nonroot interior groups has projection 1 for all its arguments, signed count b=1+d_j-j_j (here j_j=0 or 2), and actual coefficient c_j as in [the projection-balance theorem](constant-line-irreducibility-agent58.md). Their signed counts sum to N-1+d-2m=C=0. Thus there are equally many b=+1 and b=-1 groups. The corresponding c_j are respectively <=h and <-h, while b=0 gives c_j<=0. Their combined coefficient is nonpositive. The final singleton projects to zero, no final joins or incoming diagonal are retained. The strict root term therefore ensures D_(z*)S_n(w_line)!=0. The constant-line lemma proves absolute irreducibility also when C=0.

This resolves the last paired-mask horizontal case left in the reflection note. No assumptions on the count m or positions of occupied interior triangles beyond the actual cutoff are required, nor a bound on the fan length.

## 3. Combined theorem and counting

For every odd n=k-1>=5, every actual generic saturated rank-two **pure horizontal minimum fan** with M>=4 and **each triangle retaining either zero or both joins**, the full level P-D is absolutely irreducible at every h and proper D. The proof combines this note with the reflection theorem (all at-most-one-straddle cases; both-straddle unequal W signs; equal signs with both ends occupied or both unoccupied) and the no-join theorem. M=3 is independently covered by A40. This includes rank-one balanced join pencils and the case where every retained join is in the singleton span. It does not impose a common chart on the counting boxes or any coefficient-height loss.

By A40/A50 NCC and the inherited uniform degree>=4 count, rho=0 on the entire paired horizontal population. The A138 high-V and A40 low-V scale sums give the sharp prescribed-deficit frequency O_{k,eps}(q^(k-2) h^(2n-4+eps)) for all odd n>=7. For n=5 the general remaining issue is the geometric summation of the paired masks; complete and balanced rootings and the earlier A58 two-near gain are sharp on their stated strata. The new algebraic theorem removes the cubic loss even on the remaining n=5 paired cells.

The key new arithmetic-geometric input is the separated binomial curve lemma, an exact Bezout/node proof based on distinct critical values. It may also apply to other masks where an affine restriction reduces to two binomial terms and a nonzero constant. Independent review requested; no unrestricted Q1 exponent or original-problem count change.
