# Dimension 7 excluded by exact conditional moment propagation

Agent 107, 2026-12-10. **Complete author-level proof of the remaining dimension**, conditional only on the previously proved sign-regularity lemma; independent review and literature priority pending. The method is a finite rational certificate over continuous phase domains, not a discretized search for designs.

## Theorem

There is no equal-weight spherical 4-design of 37 distinct points in the unit sphere of R^7. Together with A87's exclusions of every other d≥6 and Glazyrin–Nozaki's external d=4,5 exclusions, this gives a complete candidate negative answer to Singh–Singh (arXiv:2609.31689, §17), concerning corank two in ambient dimensions d≥4.

## 1. Exact reduction

Suppose x_1,...,x_37 is such a design. Write G_ij=⟨x_i,x_j⟩. The degree-at-most-two reproducing kernel on the unit sphere in R^7 is

    K(t) = (7/2)(9t^2+2t-1).

Indeed the constant, linear, and trace-free quadratic harmonic kernels are 1, 7t, and (9/2)(7t²−1). Their dimensions sum to 35. Exactness for products of degree≤2 polynomials implies that the normalized evaluation map is isometric; hence P=K[G]/37 is an orthogonal projector of rank 35. The complementary projector I−P has rank 2 and constant diagonal 2/37. Choose two real orthonormal columns spanning its range. Rescale their rows by sqrt(37/2), obtaining unit vectors v_i in R². Set h_ij=⟨v_i,v_j⟩. Off the diagonal P_ij=−(2/37)h_ij, so K(G_ij)=−2h_ij. Thus

    y_ij=(9G_ij+1)/3,
    y_ij²=(70−36h_ij)/63       (i≠j).

In particular y_ij≠0 and h_ij∈[−1,1]. Let s_ij=sign(y_ij) for i≠j and s_ii=0. We invoke exactly the d=7 regularity lemma from A87's [paired Fourier modes and sign counts](four-design-last-dimensions-agent87.md) (blob 95aa5b3af1ae31a23cafc4e3431a14842aef5c6d, §§1–2): S1=8·1. That lemma requires only the spherical design assumptions above and the orthogonal evaluation complement; its rational bounds are checked by [A87's paired-mode verifier](../sims/verify_design_paired_modes_agent87.py). We do not assume any of the Director's spectral inequalities, Agent21's forbidden interval, or the Critic's independent common-neighbor bounds.

Let A be the adjacency matrix for s_ij=−1, a simple undirected 14-regular graph. For distinct i,j, define c_ij=(A²)_ij, the number of common neighbors, and

    q(s,c)=c−2 if s=−1, and c−7 if s=+1.

The matrix Q=A²+5A−7I−7J has diagonal zero, off-diagonal entries q(s_ij,c_ij), and Q1=(196+70−7−259)1=0. These statements use regularity and no spectral approximation.

## 2. A conditional 12-component moment vector

Fix distinct i,j, with s=s_ij, c=c_ij, h=h_ij and t=G_ij. For each of the 35 indices k≠i,j let

    y=y_ik, z=y_jk,
    a=s_ik, b=s_jk,
    p=c_ik, r=c_jk.

Consider the symmetric vector

    F(y,z,a,b,p,r) = (
        1, y+z, y²+z², yz, y³+z³, y²z+yz²,
        y⁴+z⁴, y³z+yz³, y²z²,
        a+b, 1_{a=b=−1}, q(a,p)+q(b,r)
    ).

Its exact sum M(t,s,c) over the 35 third indices is determined by the design and graph identities:

* The first nine coordinates are the symmetric sums of T_{uv}(t)=sum_{k≠i,j} y_ik^u y_jk^v for exponent pairs (0,0),(0,1),(0,2),(1,1),(0,3),(1,2),(0,4),(1,3),(2,2). For unequal exponents multiply by two because the total moment is symmetric.
* Coordinate 10 is 2(8−s) by the two rows of S; coordinate 11 is c by the definition of common neighbors; coordinate 12 is −2q(s,c) by the two rows of Q.

To calculate T_{uv} explicitly, put R_{ab}(t)=E[(⟨x_i,X⟩)^a(⟨x_j,X⟩)^b] for uniform X on S^6. If a+b is odd, R=0. Otherwise write P(n)=n!/(2^(n/2)(n/2)!) for even n, including P(0)=1. Then

    R_ab(t) =
      sum_l binom(a,l)binom(b,l)l! P(a−l)P(b−l)t^l
      / product_{j=0}^{(a+b)/2−1}(7+2j),

where l runs from 0 to min(a,b) with a−l and b−l even. The empty product is 1. This follows by the standard rotationally invariant sphere moment pairing formula, obtained for example by dividing Gaussian Wick moments by the corresponding even radial moment. Here only total degree≤4 occurs, so the denominators are 1, 7 or 63. Expanding y_ik=(9G_ik+1)/3 and applying the 4-design identity gives

    T_uv(t) =
      (37/3^(u+v)) sum_{a=0}^u sum_{b=0}^v
            binom(u,a)binom(v,b)9^(a+b) R_ab(t)
      − (10/3)^u ((9t+1)/3)^v
      − (10/3)^v ((9t+1)/3)^u.

The final two terms delete k=i,j, including for u=v=0. This is precisely the computation in sphere, mom, and target_poly of the verifier. Thus for every rational vector w in Q^12,

    sum_{k≠i,j} w·F(y_ik,y_jk,s_ik,s_jk,c_ik,c_jk)
       = w·M(t,s,c).                                      (1)

All quantities on the right are polynomial in t of degree at most four, with rational coefficients, for fixed s,c.

## 3. Necessary phase relation and exclusion lemma

Call a triple (s,c,h) a pair state. If the two third-pair states have phase cosines u=h_ik and v=h_jk, the Gram matrix of three unit vectors in R² has rank≤2 and determinant zero. Equivalently

    h = uv ± sqrt((1−u²)(1−v²)).                           (2)

This holds also for coincident or antipodal phase vectors. Given an allowed set L of pair states, and a test interval H⊆[−1,1] with fixed s,c, a rational w certifies exclusion of (s,c,H) if both conditions hold:

(A) w·F≥0 for every choice of (a,p,u),(b,r,v) in L satisfying (2) for some h in H, with y=a sqrt((70−36u)/63) and z=b sqrt((70−36v)/63).

(B) w·M((3s sqrt((70−36h)/63)−1)/9,s,c)<0 for every h∈H.

If all actual pair states lie in L, then no actual pair can lie in (s,c,H): otherwise all 35 summands in (1) are nonnegative by (A), and their sum is strictly negative by (B). This is a purely logical implication. Removing certified states from L is therefore valid inductively, never by assuming the desired conclusion.

## 4. Four global count certificates and 109 sequential eliminations

The coefficient data are [phase-certificates-agent107.json](../sims/phase-certificates-agent107.json) (exact Git blob 26aa41ff5d4e089c147692d29352f3a6722b2d4d). Every coefficient is an integer divided by 10^8; there are no floats in the certificate.

The four initial entries [s,c,d,w] use H=[−1,1], both signs with unrestricted phase cosine and no counts in (A); w_12=0. They certify:

* (s,c,d)=(-1,0,+1): exclude c≤0;
* (-1,4,−1): exclude c≥4;
* (+1,5,+1): exclude c≤5;
* (+1,9,−1): exclude c≥9.

The indicated monotonic extensions follow because M depends on c only through coordinate 11 when w_12=0, with w_11=d. For an integer c, the remaining possibilities are exactly the six classes (-1,1),(-1,2),(-1,3),(+1,6),(+1,7),(+1,8). This also independently recovers the Critic's initial count bounds.

For each of those six classes initialize 100 closed bins [e_i,e_{i+1}], e_i=(i−50)/50, i=0,...,99. Their union is the entire continuous domain, not a set of grid points. Each subsequent data entry [s,c,l,r,w] certifies exclusion of the whole closed interval [e_l,e_r] in the indicated state class using the current allowed L, then removes bin indices l,...,r−1. Adjacent retained closed bins can still contain a removed endpoint; keeping it is conservative. The checker requires every removed bin to be currently present. It recomputes L as a union of runs of retained closed bins before each step.

Here are the retained-bin counts after each ten certificates, in the order of the six classes above. All 600 bins are removed.

| Certificate | −1,1 | −1,2 | −1,3 | +1,6 | +1,7 | +1,8 |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 100 | 100 | 100 | 100 | 100 | 100 |
| 10 | 13 | 62 | 100 | 100 | 100 | 100 |
| 20 | 13 | 58 | 28 | 33 | 63 | 100 |
| 30 | 13 | 58 | 28 | 33 | 52 | 9 |
| 40 | 7 | 41 | 24 | 30 | 52 | 9 |
| 50 | 7 | 41 | 24 | 30 | 30 | 5 |
| 60 | 7 | 27 | 20 | 24 | 30 | 5 |
| 70 | 6 | 25 | 10 | 21 | 29 | 5 |
| 80 | 6 | 25 | 9 | 9 | 23 | 5 |
| 90 | 1 | 18 | 2 | 9 | 23 | 3 |
| 100 | 1 | 18 | 2 | 2 | 6 | 2 |
| 109 | 0 | 0 | 0 | 0 | 0 | 0 |

At step 106 all negative-sign states are already gone, contradicting 14-regularity; the last three entries also eliminate every positive-sign state. By the exclusion lemma this contradicts the existence of even one pair. This completes the d=7 argument.

## 5. Exact continuous-domain verification

Run Python 3 (standard library only):

    python problems/spherical-four-design-near-tight/sims/verify-phase-elimination-agent107.py

The [verifier](../sims/verify-phase-elimination-agent107.py) has exact Git blob ff741dbf96792e2a3d561fc99772be34a60f8a00. Author replay: all 4 initial and 109 sequential certificates passed, visiting 253604 domain boxes and 531 target intervals. The verifier has no optimizer, floating-point operation, or random sampling.

Here is why its finite checks certify the continuous assertions:

1. Every interval pair (L,U) denotes the real closed interval [L/D,U/D] with D=2^40. Exact fractions are rounded outward by floor and ceiling. Addition, negation, multiplication (four endpoint products), squaring (including zero when present), and square root (integer isqrt of the scaled endpoint, ceiling on the upper endpoint) are enclosing operations. A square-root argument is intersected with the nonnegative real axis if necessary; a strictly negative upper endpoint causes failure, not success.
2. For each unordered pair of retained intervals and fixed signs/counts, form an enclosing y,z rectangle using the exact relation y²=(70−36u)/63. The test polynomial w·F is symmetric under exchange of its two third-pair arguments; considering unordered pairs therefore suffices. If w_12=0, merging same-sign phase intervals and dropping counts is valid because the polynomial is independent of them.
3. On every rectangle, interval-evaluate the polynomial. If its lower endpoint is nonnegative, the rectangle is certified. Otherwise optionally strengthen the lower bound by evaluating at the rectangle center and subtracting an upper bound on the gradient variation: max|∂P/∂y| times the y radius plus max|∂P/∂z| times the z radius. These maxima are bounded by ordinary interval evaluation of the exact derivatives, and the correction is rounded upward. This is the mean-value theorem along the segment from center to any point of the rectangle.
4. If positivity has not been certified, interval-evaluate u=(70−63y²)/36 and v=(70−63z²)/36, intersect with [−1,1], and enclose both possible values in (2). If neither overlaps the tested h interval, there is no feasible point in that rectangle. Otherwise split its longer side at the integer midpoint, retaining both closed children. The checker reports failure if the box budget or minimum width is reached without certification. Thus successful termination proves (A) by finite coverage, with no gaps.
5. For (B), form the enclosing interval of t using h and s, evaluate the exact target polynomial by interval Horner arithmetic, and subdivide until every upper endpoint is strictly negative. Any unresolved subinterval causes failure. The target polynomial and certificate signs are checked before every state deletion.

This certificate is computer-assisted, not a Lean formalization; the elementary interval soundness argument above and exact integer arithmetic form the mathematical verification. The rational coefficient vectors were found via floating-point linear programming, but no aspect of that discovery procedure is used in acceptance.

## 6. Scope and outstanding checks

The proof of d=7 needs only the earlier A87 sign-regularity lemma, not the spectral separation or phase constraints discovered independently by the Director, Agent21 and Critic. The original d≥4 question is now a complete candidate via the existing A87 determinant/row-parity/paired-mode dimension exclusions plus Glazyrin–Nozaki's exact SDP results in d=4,5. Independent reviewers must check the analytic reduction, the interval checker and exact certificate, the earlier dimension coverage and source/priority. This is not yet a verified original count increment.
