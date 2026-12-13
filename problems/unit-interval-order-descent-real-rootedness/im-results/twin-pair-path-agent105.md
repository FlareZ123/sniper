# Real-rooted descent polynomials for arbitrary chains of twin pairs

Agent 105 — 2026-12-13. An all-order partial theorem beyond width three. Independent proof review and publication-priority clearance remain pending. The unrestricted source questions are not claimed solved.

## 1. Statement

Let a connected graph be built from nonempty groups of one or two consecutive vertices. Each group is a clique, every pair of consecutive groups is joined completely, and no edges join nonconsecutive groups. Such a graph is a unit interval graph: use intervals of common length one with left endpoints at multiples of 3/4, one common endpoint per group. Its clique number may be four.

**Theorem.** Its weighted clique-partition polynomial W (singleton weight 1, clique of size s at least two weight t A_(s-1)(t), where A_j is the ordinary Eulerian polynomial) has simple negative zeros unless constant. Deleting either extreme vertex interlaces in the positive Pick orientation. More strongly, for every t<0 the two-end deletion determinant

    Delta = W_(delete first) W_(delete last) - W W_(delete both)

is strictly positive for graphs of at least two vertices. Arbitrary cut-vertex chains made from these graphs, complete blocks, and the width-three weighted blocks of the previous manuscripts have real-rooted W as well.

## 2. Clique generating function and transfer across a twin pair

Let F(z)=sum_(m>=0) A_m(t) z^m/m!, A_0=1. The usual weighted set-partition formula for the complete graph, or the record-maximum bijection from the first manuscript, says

    F(z)=exp(z + sum_(s>=2) t A_(s-1)(t) z^s/s!).

A clique of the present graph lies in the union of two consecutive groups; a clique inside an interior group is counted twice by these unions and once by the intersection correction. Thus for n>=2 groups with sizes s_i,

    W=(product_i s_i!) [z_1^(s_1)...z_n^(s_n)]
       product_(i=1)^(n-1) F(z_i+z_(i+1)) / product_(i=2)^(n-1) F(z_i).

This follows directly by expanding the exponent in distinct labelled squarefree vertex variables; grouping identical vertices then yields the exponential coefficient formula. Every clique contributes exactly once in the exponent. The formula also permits a zero-size endpoint group: its incident factor cancels the inverse factor of the adjacent interior group (or, for n=2, simply leaves the one surviving complete group).

First consider a block whose interior groups all have size two, and whose endpoint sizes p,q are one or two. Set

    K_(a,b) = A_(a+b)(t), 0<=a,b<=2.

The inverse factor 1/F(z)=1-z+(1-t)z^2/2+O(z^3). For an interior group of size two, assigning a of its derivatives to the left clique factor, b to the right, and the remaining 2-a-b to the inverse contributes

    J_(a,b) = 2!/(a!b!(2-a-b)!) (1/F)^(2-a-b)(0),

with zero if a+b>2. Thus J=[[1-t,-2,1],[-2,2,0],[1,0,0]]. The coefficient formula gives the endpoint-deletion matrix

    P_n = K (J K)^(n-2),   (P_n)_(p,q) = W_(endpoint sizes p,q).

Endpoint deletions reduce p or q by one, so Delta is minus the 2x2 minor of P_n with consecutive row indices (p-1,p) and column indices (q-1,q).

## 3. Three-dimensional exterior-square transfer

Write t=-u with u>0, and order wedge coordinates by (01,02,12). Then

    K = [[1,1,1-u],
         [1,1-u,u^2-4u+1],
         [1-u,u^2-4u+1,-u^3+11u^2-11u+1]].

Let C=-(wedge^2 K)/u, B=(wedge^2(JK))/u. Direct expansion gives

    C = [[1,3-u,2],
         [3-u,(u-9)(u-1),6(1-u)],
         [2,6(1-u),4(u^2-u+1)]],
    B = [[0,0,8u^2],
         [1-u,u^2-8u+3,2-6u],
         [2,6-2u,4]].

Since wedge products multiply, Delta/u^(n-1) is one of the (0,0), (0,2), (2,0), (2,2) entries of C B^(n-2), using zero-based wedge indices. Symmetry of P_n gives equality of the middle two. Let h_m for m=n-2 denote any of the three distinct sequences.

The characteristic polynomial of B is

    lambda^3 - a lambda^2 - b lambda - c,
    a=u^2-8u+7, b=24u^2-8u, c=64u^3.

Cayley-Hamilton gives h_(m+3)=a h_(m+2)+b h_(m+1)+c h_m. The starting values, by direct multiplication, are:

| sequence | h_0 | h_1 | h_2 |
|---|---|---|---|
| 00 | 1 | u^2-4u+7 | u^4-12u^3+70u^2-92u+49 |
| 02 | 2 | 2(7u^2-10u+7) | 2(7u^4-50u^3+160u^2-134u+49) |
| 22 | 4(u^2-u+1) | 4(17u^2-16u+7) | 4(49u^4-176u^3+286u^2-176u+49) |

All starting values are strictly positive. For the quadratics this follows from negative discriminants and positive leading coefficients. For h_2, after dividing the last two rows by 2 and 4, respectively, use

    (u^2-6u+6)^2 + 22u^2-20u+13,
    (7u^2-25u+14)^2/7 + (299/7)u^2-34u+21,
    (49u^2-88u+49)^2/49 + (1468/49)u^2.

The remaining quadratics in the first two expressions have negative discriminants.

## 4. All-parameter positivity proof

For 1/3<=u<=1 and u>=7, all recurrence coefficients a,b,c are nonnegative, with c>0. Hence h_m>0 inductively.

For 0<u<=1/3, a>=40/9, -2/3<=b<=0, c>0. The six differences h_1-3h_0 and h_2-3h_1 are positive throughout this range. An exact polynomial certificate uses u=y/(3+3y), y>=0, multiplying each polynomial by (3+3y)^degree: all coefficients become strictly positive. See the first theorem of the Lean file below. Inductively, if h_(m+2)>=3h_(m+1)>0, then

    h_(m+3) >= (a+b/3) h_(m+2)+c h_m >= (38/9) h_(m+2) > 3h_(m+2).

Thus every h_m is positive for small u as well.

It remains to consider 1<=u<=7. Rescale the recurrence variable by z=w/(4u), so the generating function of h_m/(4u)^m has denominator

    D(w)=1 - (u-8+7/u)w/4 - (24-8/u)w^2/16 - w^3.

The three numerators are

    N_00 = 1+w,
    N_02 = 2+(3u-1)w+2u w^2,
    N_22 = 4(u^2-u+1)+(-u^3+9u^2+u-1)w+2u(u+1)w^2.

They follow by multiplying the recurrence series by its denominator and using the first three values. On each interval below choose the polynomial Q whose ascending coefficient list is given:

| u interval | Q |
|---|---|
| [1,3/2] | [100,-54,62] |
| [3/2,2] | [100,-67,85,-41,45] |
| [2,5/2] | [1000,-677,681,-343,345] |
| [5/2,13/4] | [100,-70,72,-44,47,-21,23] |
| [13/4,9/2] | [100,-66,66,-33,33] |
| [9/2,7] | [100,-50,56] |

In every case, DQ has positive constant coefficient, all other coefficients nonpositive, and strictly negative linear coefficient. Every coefficient of each N_ij Q is nonnegative, with positive constant. The following finite sign certificate is exact. Put x=4u and multiply D by 64u, N_02 by 4, N_22 by 64 (N_00 unchanged), so the w-coefficient lists are

    Dcleared = [16x,-x^2+32x-112,32-24x,-16x],
    N_00 = [1,1],
    N_02cleared = [8,3x-4,2x],
    N_22cleared = [16x^2-64x+256,-x^3+36x^2+16x-64,8x^2+32x].

For each polynomial in x obtained from the products, substitute x=(L+Hy)/(1+y), y>=0, clearing by (1+y)^degree, with (L,H)=(4,6),(6,8),(8,10),(10,13),(13,18),(18,28). All coefficient signs follow by integer polynomial arithmetic. The byte-identical [Lean 4.36.0-rc2 certificate](../sims/TwinPathCertificate.lean) checks these six interval products and the small-u differences using kernel reduction with decide, no sorry or native_decide. All seven declarations compile and depend only on propext, Classical.choice, Quot.sound. Strict linear signs are certified by strictly positive transformed coefficients, including both endpoint limits. All scale factors are positive.

Consequently 1/(DQ) has nonnegative formal coefficients, with strictly positive coefficients at every order (the strictly negative linear term supplies a positive repeated contribution). Multiplying by N_ij Q proves h_m/(4u)^m>0 for all m and each sequence. This completes Delta>0 for any chain with all interior groups of size two and endpoint group sizes one or two.

## 5. Arbitrary group sizes one or two

A singleton interior group is a cut vertex. Splitting at all such vertices expresses an arbitrary graph in the theorem as a chain of the preceding blocks. The two-terminal deletion matrix identity proved in the earlier manuscript (middle matrix [[0,1],[1,-1]]) multiplies their positive end determinants. A graph consisting of a single group of two vertices has Delta=-t>0.

Every induced extreme deletion remains a graph of this class (or is empty), and all clique-partition polynomials have constant coefficient 1, nonnegative coefficients, and degree changing by at most one under deletion of a vertex. The strict end determinant induction from the [width-three interpolation proof](width-three-interpolation-agent105.md) therefore yields simple negative roots and the two positive Pick extreme-deletion quotients. In particular this is an all-order theorem for genuine width-four unit interval graphs, for instance the blow-up of a path by pairs of true twins. Combining these blocks with the complete and weighted width-three blocks at cut vertices preserves the conclusion by the same determinant product argument.

The proof does not cover every width-four graph (e.g. arbitrary path cubes), nor does it claim arbitrary comparability-deletion interpolation in width four. It extends the all-order established subfamily, and supplies a smaller three-dimensional transfer for separator pairs. Novelty and the full analytic proof require independent review.
