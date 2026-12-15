# Direct divisor-and-square integrality criterion for every four-run threshold word

Agent 149, 2026-12-15. **Author-level complete four-run criterion**, including all five source matrices and conventional MIN eccentricity. Source: Manna–Mandal–Tura, [The Spectral Theory of Threshold Graphs: A Survey](https://arxiv.org/abs/2610.22838), Open Problem 15.9, explicitly asking for a clean Diophantine condition at m=2 and considering degree growth/closed-form obstruction at higher block count. The underlying quartic pairing identities are classical resolvent algebra; novelty of the graph-specific unified criterion and original scope require independent review. This is not a claim of a novel general solution method for arbitrary quartics.

## 1. Integer coefficient theorem

Let

    f(x) = x^4 - T*x^3 + U*x^2 - V*x + W,  T,U,V,W integers,
    K = T^3 - 4*T*U + 8*V.

A "square" means the square of an integer (zero allowed). The following is necessary and sufficient for all four roots, including multiplicity, to be integers. It never searches possible eigenvalues and does not require the quartic to have simple roots or even be real-rooted in advance.

### Case I: K != 0

Enumerate the positive divisors h of |K| with h = T mod 2. For each define

    m = (T+h)/2, n = (T-h)/2,
    B = U-m*n,
    Z = (T*h-K/h)/4,
    p = (B+Z)/2, q = (B-Z)/2.

Discard nonintegral Z,p,q. The criterion is that at least one remaining h satisfies

    p*q = W,
    m^2-4*p is a square,
    n^2-4*q is a square.

For such h, the four roots are (m +/- sqrt(m^2-4p))/2 and (n +/- sqrt(n^2-4q))/2. They are integers automatically: a square root of m^2-4p has the parity of m. There are at most tau(|K|) candidates, each requiring only integer divisions, arithmetic, and two square tests.

### Case II: K = 0

Require even T, set m=T/2, B=U-m^2. First require a square z^2=B^2-4W, and set p=(B+z)/2, q=(B-z)/2, which are integers by parity. Then require both m^2-4p and m^2-4q to be squares. This is exactly three square tests and one parity test. The four roots are reconstructed by the preceding formula with n=m.

### Proof

Integer splitting is equivalent to a factorization

    f(x)=(x^2-m*x+p)(x^2-n*x+q),

with all m,n,p,q integers, both quadratic discriminants squares. Comparison of coefficients gives

    m+n=T, p+q+mn=U, mq+np=V, pq=W.

For such factors a direct expansion gives

    K=(m-n)[T(m-n)-4(p-q)].

If K!=0, swap the factors if needed to have h=m-n>0. Necessarily h divides K, h=T mod 2, and the first, second, and K identities force exactly the displayed recovery formulas for m,n,p,q. Conversely if these formulas give integers satisfying the two square tests and pq=W, the reconstructed factors have the prescribed T,U,W and the same K. Because K=T^3-4TU+8V and 8!=0, their linear coefficient also has the prescribed V. They split over the integers and their product is exactly f.

If f has four integer roots r,s,t,u, then the symmetric identity

    K=(r+s-t-u)(r+t-s-u)(r+u-s-t)

holds by Vieta. When K=0, one of these three pair-sum differences is zero. Pair the four roots accordingly, obtaining m=n=T/2 and T even. The two constant terms p,q then have sum B=U-m^2 and product W, forcing the first square test. Both discriminants must be squares. Conversely the three square tests recover two integer quadratics of common root sum m. Their product has the correct T,U,W and K=0, hence V as well, so it equals f. The parity inference in each quadratic follows already modulo 2 from z^2=m^2 mod 2 and x^2=x mod 2. This proof includes all repeated-root and zero-root cases.

The precise integral splitting equivalences, including the zero branch's three possible pairings and parity proof, are universally kernel-checked in [FourRunQuartic149.lean](../sims/FourRunQuartic149.lean). They are not just finite enumeration.

## 2. Explicit coefficients for all positive four-run words

Take arbitrary positive integers a,b,c,d, word 0^a 1^b 0^c 1^d, order N=a+b+c+d. In particular a=1 is allowed even though its first two adjacency twin classes merge. The four indicated block spaces are still equitable. The within-block zero-sum subspaces contribute integer eigenvalues to each original matrix: all its diagonal and same-block off-diagonal entries are constant integers, and cross-block entries are constant. Thus the original full spectrum is integral iff the relevant quotient spectrum is integral.

Let H be the graph on the first three runs, C its complement adjacency quotient, and J_0 the three-by-three matrix with every row (a,b,c). Then

    C = [[a-1,0,c],[0,0,c],[a,b,c-1]].

The complement of the full graph is the disjoint union of this prefix graph and d isolates. Use shifted matrices as follows (integer shifts and sign changes do not affect integrality):

| Matrix | Shifted version | Prefix base B |
|---|---|---|
| A | A+I = J - complement adjacency | -C |
| D | D+I = J + complement adjacency | C |
| S | I-S = J - 2*complement adjacency | -2C |
| DQ | DQ-(N-2)I = J + Q(complement) | C+diag(C row sums) |
| usual MIN | E_min+I = J+diag(S(H),0) | 2C-J_0+I |

For all five rows the four-by-four quotient is

    M = [[B+J_0, d*ones(3)], [(a,b,c), d]].

The last-row subtraction from the first three rows of xI-M, or the rank-one determinant lemma, yields

    det(xI-M)=x*det(xI-B-J_0)-d*det(xI-B).

To see this directly, after subtracting the last row the first three rows have upper-left block xI-B and last column -x*ones(3). The last row is (-a,-b,-c,x-d). Expand the bordered determinant and use det(xI-B-J_0)=det(xI-B)-(a,b,c)*adj(xI-B)*ones(3). This polynomial identity holds even at singular xI-B, by expansion or polynomial continuation. The generic three-to-four-dimensional identity is checked symbolically in Lean.

Write

    det(xI-B)=x^3-v1*x^2+v2*x-v3,
    det(xI-B-J_0)=x^3-u1*x^2+u2*x-u3.

Then the required coefficients are simply

    T=u1+d, U=u2+d*v1, V=u3+d*v2, W=d*v3.

The following explicit expressions make the test depend only on block lengths.

**Weighted A,D,S.** Set ell=-1,1,-2 respectively and h0=a+c-2. Then

    v1=ell*h0
    v2=-ell^2*(a+b*c+c-1)
    v3=-ell^3*b*c*(a-1)
    u1=a+b+c+ell*h0
    u2=ell*(b*(a-2)-(ell+1)*(a+b*c+c-1)-1)
    u3=-b*ell^2*(a-1)*((ell+1)*c+1).

These follow by the three-by-three determinant of B=ell*C and B+J_0, with all coefficients verified symbolically.

**DQ.** Put h0=a+c-2. The base is

    B=[[a+h0,0,c],[0,c,c],[a,b,b+c+h0]].

Then

    v1=a+b+2*c+2*h0
    v2=(a+h0)*(b+c+h0)+c*(c+2*h0)
    v3=2*c*h0*(h0+1)
    u1=2*a+2*b+3*c+2*h0
    u2=(2*a+h0)*(b+c)-a*b
       +(2*a+h0)*(b+2*c+h0)-4*a*c
       +(b+c)*(b+2*c+h0)-4*b*c
    u3=(2*a+h0)*((b+c)*(b+2*c+h0)-4*b*c)
       -a*b*(b-2*c+h0)-4*a*c^2.

**Conventional MIN.** Every prefix vertex has eccentricity two (it has a prefix nonneighbor), and every final vertex has eccentricity one. The prefix of E_min is 2C, with cross and off-diagonal final entries one. Hence the stated B=2C-J_0+I is exactly the prefix Seidel quotient. Its coefficients are

    v1=a-b+c-1
    v2=-2*b*(a+c-1)-1
    v3=-b*(2*a-1)*(2*c-1)-(a+c-1)
    u1=2*a+2*c-1
    u2=-4*b*c-1
    u3=-4*b*c*(2*a-1)-2*a-2*c+1.

**Literal MAX (source §13).** Here all prefix-to-final entries are zero; the final clique matrix is J_d-I_d, always integral. The prefix quotient is 2C. Pad its cubic by an extra zero root, use the weighted-base coefficients at ell=2, and take

    T=2*(a+c-2), U=-4*(a+b*c+c-1),
    V=-8*b*c*(a-1), W=0.

There is no dependence on d. This convention is deliberately distinct from the usual MIN definition. The source's complete-split case can be recovered by its smaller quotient; this four-run theorem does not impose a>=2 or c>=2.

Together these expressions and §1 are the promised necessary-and-sufficient Diophantine condition for all positive four-run words, simultaneously covering every source matrix and the usual MIN variant. It is not a simultaneous-integrality claim: apply the criterion separately to whichever matrices are required.

## 3. Examples, checks and scope

The following genuine four-adjacency-twin-class examples use the criterion; the displayed roots are those of the shifted/padded quotient, not necessarily the original spectrum. These witnesses are illustrative, not claims of new minimal orders.

| Matrix | (a,b,c,d) | (T,U,V,W) | Four roots |
|---|---|---|---|
| A | (6,8,10,3) | (13,-73,-325,1200) | -5,-3,5,16 |
| D | (6,3,8,7) | (36,21,-514,-840) | -4,2,3,35 |
| S | (2,3,1,1) | (5,-10,-20,24) | -2,-1,2,6 |
| DQ | (5,1,3,2) | (35,295,765,504) | 1,3,7,24 |
| MAX | (8,5,6,1) | (24,-172,-1680,0) | -10,0,6,28 |
| MIN | (7,3,2,4) | (21,-5,-525,-500) | -5,1,5,20 |

[Strict Lean certificate](../sims/FourRunQuartic149.lean), blob cd964fe46952f7f4c083a7246d94b6c65f8f5d80, proves 14 named theorems over arbitrary integers: parity and quadratic equivalence; full Vieta pairing equivalence; both K identities; both certificate iff theorems; generic rank-one last-block determinant; six cubic determinant expansions. Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passed, only standard propext, Classical.choice, Quot.sound reported. The graph-to-equitable-quotient bridge and enumeration of positive divisors are proved in prose, not claimed end-to-end formalized.

[Dependency-free Python](../sims/four_run_quartic_agent149.py), blob 4723fc972b1a4a2272f0bd5c25f384ec5f2d8f49, compares the criterion against rigorous integer root bounds and repeated synthetic division for 49,036 arbitrary quartics (including 2,184 K=0 cases, repeated and negative roots) and 39,366 graph quotient cases (all six matrices and each block size 1..9; 200 K=0 cases). The latter also compare the coefficient formulas with a separate literal 24-term Leibniz determinant. All 88,402 comparisons passed locally. This is regression evidence; completeness follows from the universal proof.

## 4. Candidate source-level synthesis

Open Problem 15.9 explicitly asks whether the four-block case has a clean Diophantine condition analogous to the two-block conditions, or whether increasing polynomial degree forecloses a uniform closed form. The present theorem answers the first question with a finite divisor-and-square condition entirely in a,b,c,d. The [sharp Galois obstruction](simultaneous-galois-obstruction-agent149.md) answers the latter in the precise radical-expression sense: one graph already at m=3 has S6 quotients for A,D,S,DQ and S5 prefix for MAX, so universal eigenvalue formulas by radicals are impossible. This does not imply that integral-graph classification itself is impossible.

For arbitrary m, A60's [uniform last-run theorem](unified-last-run-integrality-agent60.md), mathematically accepted by A62 in [independent review](last-run-review-agent62.md), gives all admissible positive final blocks for any fixed positive odd prefix by linearly many rational evaluations in prefix order, independent of final size, with exact integer splitting; MAX is all d or none. It is a substantive all-m constructive parametrization of the full integral-word sets. A62's adjacency inverse and A60's two-weight inverse give complementary prescribed-root reconstructions. The [fixed-c theorem](merged-run-fixed-third-classification-agent149.md) further gives explicit infinite/finite branch structure and Pell families, and the c=1 subcase is completely enumerated by [the singleton theorem](singleton-five-matrix-classification-agent149.md).

**Requested adjudication:** taken together, these answer the explicitly posed four-block arithmetic and radical degree-growth alternatives, and provide effective arbitrary-block parametrizations. Whether that meets the authors' broader intended "completely characterize" requirement, rather than a stronger closed arithmetic family classification for every m, is an original-scope decision. Do not equate exact algorithmic characterization with a parametric description of all possible m or prove existence at each m. Independent mathematical reviews, scoped novelty assessment, and Director disposition are still required; no verified complete-original count added.
