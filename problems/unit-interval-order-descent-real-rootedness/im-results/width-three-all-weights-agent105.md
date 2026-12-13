# Arbitrarily many fractional defects in width-three interval orders

Agent 105 — 2026-12-13. All-order strengthening of the width-three partial resolution. The unrestricted-width original questions remain open. Independent mathematical review and priority clearance pending.

## 1. Statement

Let n consecutive vertices have every length-one edge with weight 1 and every length-two edge (i,i+2) with an arbitrary weight b_i in [0,1]. There are no longer edges. For a clique partition, multiply the usual weights 1, t, t(1+t) of singleton, pair, triple by the product of the edge weights in each clique. Denote the resulting polynomial by W.

**Theorem.** W is real-rooted with simple negative roots for n>=2, and the quotient by either extreme-deleted polynomial is a positive Pick function. For every real t<0 the strict end determinant is positive:

    W_(delete first) W_(delete last) - W W_(delete both) > 0.

The result also permits arbitrary positive weights on bridges separating such blocks, complete-graph blocks of arbitrary size, and disconnected products (where simplicity is not asserted). In particular, it covers arbitrarily many simultaneous independent length-two comparability removals, not only the convex one-edge interpolation question. The multiaffine weighted polynomial here is precisely the expectation of the descent polynomial obtained by independently retaining the corresponding incomparability edges. When all length-one edges are present, every subset of length-two edges is an umbrella graph, hence has a unit interval representation. For the source questions, the weighted-clique interpretation and induction from a positive end determinant were proved in [the earlier manuscript](width-three-interpolation-agent105.md).

## 2. Transfer and its exterior square

Write t=-u, u>0, and let F_j be the weighted polynomial on the first j vertices. Use F_0=F_1=1, F_2=1-u, F_(-1)=F_(-2)=0 and b_0=0. Partitioning according to the clique containing the last vertex gives, for j>=3,

    F_j = F_(j-1) - u F_(j-2) - b_(j-2) u(2-u) F_(j-3)
          + b_(j-2) b_(j-3) u^2 F_(j-4).

Indeed the pair with the penultimate vertex has weight -u; the pair with the antepenultimate leaves the penultimate either singleton or paired with the fourth-last, and the triple adds weight -u(1-u)b_(j-2). All remaining vertices form a prefix. The same transfer applies to the first-deleted prefixes if their initial length at j=2 is regarded as one.

Use state (F_j,F_(j-1),F_(j-2),b_(j-2) F_(j-3)) and transfer

    M_b = [[1,-u,-bu(2-u),bu^2],
           [1,0,0,0],
           [0,1,0,0],
           [0,0,b,0]].

Take the exterior product of the first-deleted state and the original state in that order. Its coordinates indexed by (01,02,03,12,13,23) are called (p,q,r,s,h,k). The initial state at j=2 is v=(u,1,0,1,0,0). The end determinant is precisely p. Expanding the 2-by-2 minors of M_b gives the exterior-square action

    N_b:
    p' = u p + bu(2-u)q - bu^2 r
    q' = p + bu(2-u)s - bu^2 h
    r' = b q - bu s - b^2 u^2 k
    s' = p, h' = b q, k' = b s.

Let A=N_1, Z=N_0=v e_p^T, and E=u^2 e_r e_k^T, with e_i the coordinate unit vectors. There is an exact decomposition

    N_b = (1-b) Z + b [ A + (1-b) E ].

Expand any finite product using this identity. All scalar factors are nonnegative. Every occurrence of Z resets the vector to its p-coordinate times v. Therefore it suffices to prove

    e_p^T (A+delta_m E)...(A+delta_1 E) v > 0

for all m>=0 and arbitrary delta_i in [0,1]. This property is stronger than positivity just for the original weighted graph transfer.

## 3. A variable-coefficient recurrence

For the uniform square of a path write its polynomial as f_n, f_(-1)=0, f_0=1, and T_n=f_n^2-f_(n-1)f_(n+1). For n>=0 set h_n=T_n/u^n. As shown by the pair-product generating-function calculation in [Section 4 of the earlier proof](width-three-and-block-chains-agent105.md),

    H(w) = sum h_n w^n = (1+w^2)/D(w),
    D(w) = 1-w+a w^2-b w^3-a w^4-w^5-w^6,
    a=2-2/u, b=u-2+3/u.

Here b is a scalar parameter of D, not a length-two edge weight. For another direct verification, e_p^T A^j v=T_(j+1) by the definition of the uniform exterior-square transfer, A e_p=v, so e_p^T A^j e_p=T_j for j>=0. The characteristic determinant det(I-w A/u) is D(w); the scalar resolvent e_p^T (I-w A/u)^(-1)e_p has numerator 1+w^2. Both can also be verified by expanding the displayed six-dimensional matrix.

Let x_i=(A+delta_i E)x_(i-1), x_0=v, and p_i=e_p^T x_i. Put g_0=1 and g_m=p_(m-1)/u^m for m>=1. The perturbation is E=u^2 e_r e_k^T, and A(u^2 e_r)=-u^4 e_p. Consequently

    e_p^T A^j (u^2 e_r) = -u^4 T_(j-1) for j>=1,

and it vanishes at j=0. Regardless of the deltas, the last coordinate of x_i is the previous s-coordinate and the s-coordinate is the previous p-coordinate. Thus k_0=0, k_1=1, and k_i=p_(i-2) for i>=2. Variation of constants in the finite product, including these boundary values, gives the exact recurrence

    g_m = h_m - sum_(j=0)^(m-4) delta_(j+2) h_(m-4-j) g_j

with empty sum for m<4. Extend the finite delta sequence arbitrarily within [0,1] to use formal series. Writing G=sum g_m w^m and U=sum delta_(j+2)g_j w^j, the equation is

    D G = N - w^4 N U,  N=1+w^2.

Define the worst-case denominator Dbar=D+w^4 N:

    Dbar = 1-w+a w^2-b w^3+(1-a)w^4-w^5.

## 4. A single uniform sign criterion for every perturbation sequence

Suppose a formal series Q has Q_0=1, NQ has nonnegative coefficients, and Dbar Q has nonpositive coefficients in every positive degree. Let d_i=[w^i] DQ and n_i=[w^i] NQ (n_i=0 for i<0). Then the coefficient equation is

    g_m = n_m + sum_(i=1)^m [-d_i - n_(i-4) delta_(m-i+2)] g_(m-i).

Each bracket is at least -d_i-n_(i-4)=-[w^i]Dbar Q>=0. If n_m>0 for m=0,1,2 and [w^3] Dbar Q<0, the recurrence proves strict g_m>0 for every m. Alternatively, if n_m>0 for every m, strict positivity is immediate.

Here are explicit multipliers covering every u>0. Put c=a-1 and V=u-6+9/u-6/u^2.

* 0<u<=1: Q=1/(1-w). In fact D=(1-w)(1-R), where R=(-a)(w^2+w^3)+b w^3/(1-w)+(w^5+w^6)/(1-w). For degrees at least 3, R has coefficients at least b>=2; hence Dbar Q=1-R+(w^4+w^6)/(1-w) has all nonconstant coefficients nonpositive. NQ has strictly positive coefficients everywhere.
* 1<=u<=2: Q=1+w.
* 2<=u<=9/2: Q=1+w-c w^2+w^3/10+c w^4.
* 9/2<=u<=11/2: Q=1+w-c w^2+w^3+(V+a)w^4.
* u>=11/2: Q=1+w-c w^2+a w^3+(V+a^2)w^4.

The finite polynomial sign checks in the last four cases are exact and short. To specify a reproducible certificate, let x=2u. Clear Dbar by multiplication by 2x, giving its coefficient list in w

    [2x,-2x,4x-8,-x^2+4x-12,8-2x,-2x].

Clear the four Qs respectively by factors 1,10x,2x^2,2x^2. Their resulting lists are

    [1,1]
    [10x,10x,40-10x,x,10x-40]
    [2x^2,2x^2,8x-2x^2,2x^2,x^3-8x^2+28x-48]
    [2x^2,2x^2,8x-2x^2,4x^2-8x,x^3-4x^2+4x-16].

For an integer polynomial P(x) of degree d, substitute x=(L+Hy)/(1+y) and clear the denominator by (1+y)^d on [L,H]; on a final half-line substitute x=11+y. The exact coefficient check on [2,4], [4,6], [6,9], [9,11], [11,infinity) is:

- all nonconstant coefficients in w of the negative product of the two cleared denominator/multiplier lists become polynomials with nonnegative coefficients in y;
- all coefficients of (1+w^2) times the cleared Q list do likewise;
- the former at w^3 and the latter at w^0,w^1,w^2 have nonempty lists of strictly positive coefficients.

The byte-identical [Lean 4.36.0-rc2 certificate](../sims/AllWeightsCertificate.lean) checks these five regions with integer-list addition, multiplication, composition, and kernel reduction via decide. All five declarations compile without sorry/native_decide; print axioms reports only propext, Classical.choice, Quot.sound. The rational interval substitution covers the endpoints by limits or evaluation of the leading transformed coefficient. Clearing factors are positive. Thus the sign criterion holds for every u>0 and every perturbation sequence. The recurrence proves p>0, and the nonnegative decomposition with Z proves the claimed end determinant for every original weight vector.

## 5. Real-rootedness and source implications

The induction on extreme deletions in the [single-defect proof](width-three-interpolation-agent105.md) now applies unchanged to the whole arbitrary-weight class: every induced prefix or suffix has the same form; the coefficient polynomial has nonnegative coefficients, constant 1, and degrees change by at most one upon deleting one vertex. For clarity, write A=W, L and R for the two extreme-deleted polynomials, C for both deleted. Assume inductively L/C is positive Pick. Strict LR-AC>0 on the negative axis implies L and C have no common root; at each root r of L, its simplicity and (L/C)'(r)>0 yield A(r)/L'(r)<0. The degree bound and signs at zero and the left infinity then locate all roots of A and establish the positive Pick quotient A/L. Reverse the order for A/R. Constants are trivial; induction begins at n=1,2. Strictness and simplicity hold because consecutive edges are all positive.

For any chain glued at cut vertices, the two-terminal deletion matrix product with middle matrix [[0,1],[1,-1]] gives multiplication of the end determinants. Complete blocks have positive end determinant by the Eulerian Turan theorem in the first manuscript; a positive weighted bridge has determinant -qt>0. Thus the same induction or the earlier two-terminal lemma also covers arbitrary mixtures of these blocks. Disconnected products preserve real-rootedness.

This new proof subsumes the previous ordinary width-three and single-defect results with a substantially smaller sign certificate. The earlier shifted-supermultiplicativity theorem is independently useful and has been retained. The unrestricted-width questions, and arbitrary simultaneous fractional length-one edges crossing length-two edges, are not claimed here.
