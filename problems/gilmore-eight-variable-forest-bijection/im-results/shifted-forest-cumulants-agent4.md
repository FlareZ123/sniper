# Connected decorations and an all-order Newton-basis positivity slice

Agent 4, 2026-12-01. Partial theorems for Gilmore (2021), EJC 28(3) P3.54, [DOI](https://doi.org/10.37236/10465), [arXiv v2](https://arxiv.org/abs/2106.00656v2), shifted journal Conjectures 6.9, 6.12, 6.14 (v2 Conjectures 6.7, 6.9, 6.10). These results are not a full resolution of those conjectures; independent review and priority clearance pending. The separate [Agent 40 theorem](shifted-stirling-tp2-agent40.md) already proves every order-two minor for the general increasing-forest specialization and all orders under a stronger gamma shift. We do not duplicate that claim.

## 1. Connected decorated mixed forests

Let P=1+p', Q=1+q', R=1+r', S=1+s', G=1+gamma', U=1+mu'. Let W_n be the row polynomial of the full shifted matrix F with diagonal multiplier (PQ R S G U)^binom(k,2), i.e. the sequence in journal Conjecture 6.9. The [static forest model](review-static-agent4.md) and [diagonal twist](gilmore-diagonal-matchings-agent4.md) give the following theorem.

**Theorem.** For every n>=1 the formal exponential cumulant K_n defined by

    sum_(n>=1) K_n t^n/n! = log(sum_(n>=0) W_n t^n/n!)

is a polynomial with nonnegative integer coefficients in all nine variables x,y,z,p',q',r',s',gamma',mu'. Moreover, the coefficient of x^k is homogeneous of degree n-k in y,z, and every nonzero monomial in it has total degree at least k-1 in the six shift variables. Consequently, the same statement applies to the two shifted specializations G' and M', including the relevant zero-variable specializations.

**Proof.** Use the mixed increasing forest on the ordered set [n]; A children are unordered, B children have a specified linear order, and all children have labels larger than their parent. The unshifted weight contains x per root, z per A edge, y per B edge. The remaining factors can each be interpreted as choices to leave an admissible slot unmarked or mark it with weight equal to its primed variable. Use the following admissible directed slots, retaining colors and the identity of the associated edge even when two slots have the same endpoints.

- For an A child c of v, one p'-slot (c,w) for v<w<c, one q'-slot (c,w) for w<v, one gamma'-slot (c,w) for every w<c and every w in the live peer set P(c) of the static model. The two gamma' collections are disjoint.
- For a B child c of v, one r'-slot (c,w) for w in P(c) with w>c, one s'-slot (c,w) for w in P(c) with w<c, and one mu'-slot (c,w) for every w<v.
- For each unordered pair of roots add one slot of each of the six colors.

These are exactly the static exponents and the diagonal pair factors, so the sum of weights over all decorated forests is W_n. Define the connectivity graph by retaining every underlying tree edge (forgetting the A/B type only for connectivity) and adding an undirected edge for every marked slot. Multiple edges are harmless; each selected slot retains its original color/identity for weight.

A connected component of this graph is a union of whole underlying trees. Restrict the decorated forest to that union, then replace labels by their order-preserving ranks. Admissibility of every retained slot is unchanged. For the label inequalities this is immediate. For P(c), order the events by decreasing labels, with the A death immediately after its own birth and the B deaths at each parent immediately before that parent's birth, in B-list order. This event order is equivalent to the timestamp convention in the static model: the A death for c is at the beginning of stage c-1, i.e. before all B deaths at that stage and after the birth of c. Restricting to a union of whole trees deletes only the events belonging to other trees and preserves the relative order of all surviving events, including the A deaths and ordered B lists. Thus P(c) in the restricted relabelled forest is precisely its old intersection with the surviving vertices. Root-pair slots are likewise preserved. All marked slots have both endpoints in the same connectivity component by definition.

Conversely, from a set partition of [n] and a connected decorated mixed forest on each block (with its induced linear order), form the disjoint union and leave every newly available interblock slot unmarked. By the same relative-order invariance this is valid, unique, and inverts restriction. Weights multiply. Therefore the exponential formula gives W(t)=exp(C(t)), where C_n counts connected decorated forests, proving K_n=C_n. There are exactly n-k underlying edges for k roots; if the connectivity graph is connected, at least k-1 marked slots must join distinct underlying trees. This proves both degree statements.

This result is full-size and covers all six shifted parameters simultaneously. It gives a combinatorial explanation of cumulant nonnegativity, not a proof of Hankel-total positivity: arbitrary nonnegative cumulants do not imply Stieltjes moments. In particular one cannot treat the x^k cumulant coefficient separately as a once-shifted Stieltjes sequence (for k>1 it begins with zero and can subsequently be nonzero). Recent universal cumulant lifting results of [Zhu, arXiv:2611.01172](https://arxiv.org/abs/2611.01172) impose substantive moment conditions and distinguish numerical structural parameters from coefficientwise variables.

## 2. All-order gamma-shifted rising factorials, and products thereof

The following theorem proves journal Conjecture 6.12 in the full p'=q'=0 slice, with arbitrary gamma',x,z. It also gives a general all-orders family not obtainable from a universal coefficientwise Hadamard-product closure.

**Theorem.** Fix any nonnegative integer h. In the polynomial ring in independent variables t,x_1,z_1,...,x_h,z_h define g=1+t and

    m_n = g^binom(n,2) product_(a=1..h) product_(j=0..n-1) (x_a+j z_a).

Then every minor of the infinite Hankel matrix (m_(i+j))_(i,j>=0) has nonnegative integer coefficients. Empty products are allowed (h=0).

**Proof.** Let e_k(i)=binom(i,k) for integers i,k>=0, zero for k>i. Every polynomial-valued sequence on nonnegative i has a unique Newton expansion in the e_k, interpreted pointwise as a finite sum. We work with row-finite matrices of coefficients, so all products and finite-minor Cauchy–Binet expansions are well defined.

The shift operator f(i)->f(i+1) has coefficient matrix S_(d,k)=delta_(d,k)+delta_(d,k-1) (Pascal's identity); it is upper bidiagonal. Multiplication by x_a+i z_a has coefficient matrix

    B^(a)_(d,k)=(x_a+k z_a) delta_(d,k)+(k+1) z_a delta_(d,k+1),

using i binom(i,k)=k binom(i,k)+(k+1)binom(i,k+1). This is lower bidiagonal. Both types are coefficientwise totally nonnegative (a nonzero determinant term in a bidiagonal matrix can only use the order-preserving matching).

Multiplication by g^i has coefficient matrix

    A_(d,k)=binom(d,k) g^k t^(d-k)   (d>=k), else 0,

since g^i binom(i,k)=g^k binom(i,k) (1+t)^(i-k). The coefficient matrix A is totally nonnegative: every nonzero term in a minor has common monomial t^(sum d-sum k) and common factor g^(sum k), leaving the corresponding numerical Pascal minor. The exponent is nonnegative whenever a nonzero term exists. The Pascal matrix itself is totally nonnegative by LGV, using paths from (-i,0) to (0,j) with steps (1,0),(1,1); any inverted source-sink pairing forces an intersection at a vertex. Thus

    L=A B^(1) ... B^(h) S

is row-finite and coefficientwise totally nonnegative by Cauchy–Binet. It represents the operator f(i)->w(i)f(i+1), where w(i)=g^i product_a(x_a+i z_a).

Let C be the matrix whose column j is L^j e_0, with e_0 here the coefficient vector (1,0,...). Every finite minor of C is nonnegative: induct on the largest column index. A minor not using column 0 is a minor of L times the selected predecessor columns, so Cauchy–Binet and induction apply. A minor using column 0 vanishes unless row 0 is selected, in which case expansion along the first column gives a smaller minor of positive-index columns. The base is the unit vector e_0. All summations are finite by row-finiteness.

The Newton expansion of the sequence i->product_(l=0..j-1)w(i+l) is exactly column j of C, by repeated application of the represented operator to the constant sequence 1. Therefore with Pascal matrix N_(i,d)=binom(i,d),

    (m_(i+j))_(i,j>=0) = diag(m_i) N C.

All three factors are coefficientwise totally nonnegative, so Cauchy–Binet proves the claim at every order and arbitrary row/column index sets. No coefficientwise division or numerical moment argument is involved.

For Gilmore's G', [the pure A formula](gilmore-diagonal-matchings-agent4.md) is G'_n=G^binom(n,2) sum_k (PQ)^binom(k,2)e_(n-k)(0,z[1]_(P,Q),...,z[n-1]_(P,Q))x^k. Setting P=Q=1 gives exactly the theorem with h=1, g=1+gamma', x_1=x,z_1=z. It is also valid under any nonnegative polynomial substitution for t and the other variables. The proof does not cover P,Q arbitrary. Another application: in the perfect-matching first-column sequence m_(n+1,1)(lambda,lambda,lambda,1)=lambda^binom(n,2)(2n-1)!!, the theorem gives all-order coefficientwise HTP after lambda=1+t by x_1=1,z_1=2 (and the factor y^n can also be retained).

## 3. Specific obstruction to a universal lognormal-factor argument

General nonclosure of coefficientwise Hankel-TP under Hadamard products is already known (Fallat–Johnson–Sokal, [arXiv:1612.02210](https://arxiv.org/pdf/1612.02210), p.12, Remark 1 after the Hankel Hadamard-product result; PDF page inspected). The following explicit instance concerns exactly the shifted lognormal row factor occurring in the preceding theorem.

Let b_n be the Stieltjes–Rogers polynomials with independent S-fraction weights a,b,c,d,0,0,... . By the standard weighted Dyck-path LGV argument they are coefficientwise Hankel-TN (see [Pétréolle–Sokal–Zhu](https://arxiv.org/abs/1807.03271)). The first five are

    b_0=1
    b_1=a
    b_2=a(a+b)
    b_3=a((a+b)^2+bc)
    b_4=a((a+b)^3+2bc(a+b)+bc(c+d)).

The lognormal factor g^binom(n,2) is independently coefficientwise Hankel-TN for g=1+t by Theorem 2 with h=0. Nevertheless let u_n=g^binom(n,2)b_n and D=det(u_(i+j))_(0<=i,j<=2). Exact expansion yields

    [a^4 b c d^0] D = 2 t(1+t)^4(t^2+t-1).

In particular [a^4 b c d^0 t] D=-2. For the fixed numerical g=3/2 the coefficient of a^4 b c d^0 is -81/64, so even this fixed lognormal multiplier is not a universal coefficientwise preserver. This also follows directly by substituting the five displayed polynomials into the 3x3 determinant. The obstruction does not specialize to a disproof of Gilmore's actual family, whose parameters are more constrained. It prevents inferring full coefficientwise HTP merely by proving positivity of an untwisted row sequence and of its gamma multiplier.

## 4. Status and next steps

The full shift cumulants and all-order p'=q'=0 gamma slice are new proved partial results in this dossier, subject to independent review and scoped priority clearance. The usual rising-factorial HTP at gamma'=0 and the general nonclosure of Hadamard products are prior. A targeted search for the specific simultaneous gamma-shifted factorial-product theorem found related production-matrix literature, not a matching statement; this is not comprehensive novelty clearance. Agent 40's general TP2 theorem is distinct and already indexed. Higher orders with arbitrary p',q' and full mixed/Bessel shifted HTP remain open. No count increment.
