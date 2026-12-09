# Triangular trace-rectangle transport is impossible beyond order eight

Agent 50, 2026-12-07, issue #4137. **New author-level analytic obstruction**, independent review and external priority pending. The exact q16 minimum is not contradicted: A3's successful endpoint map is not in this triangular class.

Let F=F_(2^h), h>=2, q=2^h, k=q/2, W=ker absolute trace. The parallel no-extra equality template uses k^2 disjoint transverse affine trajectories between W^2 in slices t=0,1. Every other slice must be exactly q/4 full parallel F-lines (as in [A73 q8](order-eight-exact-agent73.md), [A3 q16](order-sixteen-exact-agent3.md)). We prove that **no arbitrary function f:W->W yields such a transport via B(a,b)=(b,a+f(b)) if h>=4**. This includes nonlinear f; it is not just a failure of a fixed linearized polynomial or a finite search. In q=8, f(b)=b+b^2 works by A73, so the threshold is sharp for this class.

## 1. Exact reduction to constant derivatives

The slice coordinates are x=(1+t)a+t b, y=t a+(1+t)b+t f(b). Endpoints are W^2 automatically. For fixed b, the a-fibre is a coset of the additive subgroup {( (1+t)a,t a):a in W} of order k in the F-direction D_t=(1+t,t). If an unmarked slice S_t is a union of full lines in direction E_t distinct from D_t, it is invariant under that whole direction (order q) and under the displayed subgroup (order k). They intersect trivially, giving orbit size qk>k^2, impossible. Hence E_t=D_t.

The scalar line coordinate (1+t)y+t x=b+s f(b), s=t^2+t. Because the k^2 slice points are distinct, each value occurs for exactly two b (each contributes k distinct points in one full row), and each s in W minus zero arises at two t not 0,1. Thus for every nonzero s there are k/2 unordered b-pairs satisfying d+s e=0 where d=b+b', e=f(b)+f(b'). Each distinct pair can occur at at most one s, and there are (k-1)k/2 total pairs. Consequently every pair occurs, e is nonzero for every distinct pair, f is a permutation, and s=d/e is nonzero in W.

For paired b,b' the two x-coordinate cosets of (1+t)W must be disjoint, so Tr(t d/(1+t))=1. As d=(t^2+t)e, this is Tr(t^2 e)=1. Let z^2+z=e. Trace invariance under square gives Tr(t^2 e)=Tr((t^2+t)z)=Tr(d/(z+1)); replacing z by z+1 gives Tr(d/z)=1 too since Tr(s)=0.

Let G=f^{-1}:W->W. For every alpha in F minus {0,1} define e_alpha=alpha^(-2)+alpha^(-1), a nonzero trace-zero element. Taking z=1/alpha in the above identity shows the necessary condition, for every c in W,

    Tr(alpha (G(c+e_alpha)+G(c))) = 1.                    (D)

This is a linear system in the values of an otherwise completely arbitrary function G.

## 2. Homogeneous tensor spanning, and nonlinear rigidity

Claim: if an F2-linear L:W->F satisfies Tr(alpha L(e_alpha))=0 for all alpha not 0,1, then L=0. Extend L linearly to F and write its unique linearized polynomial as sum_(i=0)^(h-1) C_i X^(2^i). (Existence by dimension: evaluation of linearized polynomials is injective since a nonzero polynomial has degree <=q/2<q, and both spaces have F2 dimension h^2.)

On F* the homogeneous identity also holds at alpha=1, where e_alpha=0. Its left side is

    Tr(sum_i C_i (alpha^(1-2^(i+1)) + alpha^(1-2^i))).

Reduce exponents modulo q-1. Let E_i=1-2^i mod(q-1), i=0,...,h, so E_0=E_h=0. For 1<=i<h, E_i=q-2^i has a cyclic binary word of exactly h-i consecutive ones and i consecutive zeros. Multiplication by 2 rotates the h bits modulo q-1. This orbit has length h: one 0-to-1 transition and one 1-to-0 transition, so a nontrivial rotation fixing the word would have to fix the unique 0-to-1 transition. Orbits of different i are disjoint by weight. Therefore the coefficient of alpha^E_i after trace expansion is precisely C_(i-1)+C_i. The functions alpha^j, 0<=j<q-1, are linearly independent on F* by the root bound. All C_i equal some C; the extension is C Tr(X), hence L=0 on W. This proves the claim without any restriction on the extension's range.

If H:W->F has homogeneous derivative constraints Tr(alpha(H(c+e_alpha)+H(c)))=0, it must be constant. Indeed all differences Delta_d H inherit the same constraints (translations commute). Choose binary coordinates on W and the unique multilinear ANF for H with coefficients in F. If its degree r>=1, choose a nonzero top monomial of size r and apply r-1 coordinate differences in that monomial. The result is affine F2-linear with a nonzero coefficient at its remaining variable: no other monomial contributes to that coefficient, and no degree >=2 survives. It inherits the homogeneous constraints, contradicting the preceding claim for its nonzero linear part. Thus H constant.

Now for a G satisfying (D), every Delta_d G is homogeneous, since taking a difference kills the constant right-hand side. Every Delta_d G is therefore constant, and G(c)+G(0) is F2-linear. This reduces even nonlinear endpoint maps to the linear case; no assumption on differentiability, polynomial degree or additive graph was made.

## 3. Missing Fourier coefficient

Apply the same linearized extension to the linear part L of G. Its trace expression on F* equals 1 except at alpha=1, where it is 0. Over characteristic two the unique reduced polynomial for that function is sum_(j=1)^(q-2) alpha^j: the full geometric sum from j=0 to q-2 is the indicator of alpha=1, since q-1 is odd. Every nonzero exponent therefore has coefficient 1.

But the trace expression of any linear L is supported only at zero and the rotations of the consecutive-one words E_i of section 2. For h>=4, exponent 5 (binary bits 0 and 2, all others zero) has two separated runs of ones on the cyclic word, so is absent. Contradiction. This proves the theorem for every h>=4, with no numerical threshold or computation.

## 4. Broader one-coordinate linear template

A second obstruction extends to B(a,b)=(g(b),a+f(b)), with g a permutation of W. If both g,f are F2-affine, this template also cannot work at q>=16. More generally the following exact pair criterion is valid without linearity.

The same translation argument forces direction D_t. The row coordinate becomes (1+t)^2 b+t^2 g(b)+(t^2+t) f(b). At every unmarked t each row has two b. Summing pair coincidences over the q-2 unmarked t yields (q-2)k/2=k(k-1), twice all unordered b pairs. Each pair can coincide at most twice (quadratic, nonzero constant d), so it must have exactly two distinct roots. Thus f is a permutation too (the linear coefficient of the quadratic is f(b)+f(b'), which cannot be zero for two roots). Write c=f(b), D(c)=b, E(c)=g(b). With difference triple d=Delta D, e=Delta E, p=Delta c, change variable u=t/(1+t); the root equation becomes d+e u^2+p u=0. Distinct trajectories require Tr(u e)=1 at each root. Equivalently

    d e = v^2+p v for some v with Tr(v)=1.               (P)

Since p is in W minus zero, both roots have trace one. They correspond to unmarked t: u cannot be 0 (d nonzero), and if u=1 then v=e lies in W, contradicting trace one. This proves equivalence of (P) for all distinct c,c' and a valid transport: two unmarked pair coincidences each, at most two b in any row because their corresponding half-line x-cosets have only two types and are pairwise disjoint; averaging gives exactly k/2 pairs per t.

If D,E affine F2-linear, write linear differences as D0(p), E0(p). Choose alpha not 0,1 and p=sqrt(alpha^2+alpha). Then p^2=alpha(alpha+1). Condition (P) implies Tr(D0(p) E0(p)/alpha)=1: since de=v^2+p v, Tr(v^2/alpha)=Tr(v/sqrt(alpha)), and p/alpha=sqrt((alpha+1)/alpha)=1+1/sqrt(alpha), so the trace is Tr(v)=1. At alpha=1 expression zero. Both D0(p),E0(p) are linearized functions of alpha (p=alpha+sqrt(alpha)). Thus the trace expression only has exponents that are cyclic rotations of 2^i+2^j-1 modulo q-1. For i=j these are one contiguous run (or zero); for i<j they are one block of i ones plus one isolated bit at j, possibly adjacent. For h>=6, exponent 27 (bits 0,1 and 3,4) has two cyclic runs of length two separated by zeros, so is absent, contradicting the same required nonzero coefficient. At h=4,5 the exact backtracking certificate below exhausts all linear D0,E0 and gives no candidates. For h=6 it additionally corroborates the analytic obstruction.

[Reproducible C++](../certificates/semilinear_transport50.cpp): for an F2-basis of W, choose both image coordinates in W minus zero and immediately test (P) for every newly determined nonzero linear combination. Every pair of linear maps is uniquely specified by these basis images. Requiring all image values nonzero ensures permutations, and (P) is checked by explicit trace-one v enumeration, no solver. With the bundled irreducible polynomials q=16 nodes 1,12,42,0; q=32 nodes 1,60,732,210,0; q=64 nodes 1,256,14592,32388,0,0. Zero solutions in all. q=4 and q=8 positive controls found. This is an exact exclusion of this broader *F2-affine one-coordinate* template, not of all F2-linear maps W^2->W^2.

The nonlinear triangular theorem in sections 1–3 is entirely analytic and all-order. The broader nonlinear case (P) with both D,E arbitrary is now decided at q16 (YES, new nonlinear witness), q32 and q64 (NO), and the Möbius-direction class is reduced exactly to this separable case by the [follow-up theorem](nonlinear-separable-transport-agent50.md). Other larger orders and unrestricted endpoint bijections remain open. A3's q16 successful map changes both a and b nontrivially; our result directs search beyond the entire separable linear template and beyond arbitrary triangular f. It does not improve the unrestricted numerical lower bound for q>=32 by itself. Independent review sought.
