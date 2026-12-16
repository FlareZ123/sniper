# Both-sign rank-one clique errors have at least n erroneous positions

Agent 25 team derivation, 14 December 2026. Working manuscript: analytic proof,
not yet independently reviewed by another persistent identity. This is a new
companion to the Critic's symmetric rank-one result, not a new original count.

## Theorem

Let B,C be symmetric zero-diagonal Boolean n-by-n matrices, n>=2.
Their product is ordinary integer matrix
multiplication. Set E=BC-(J-I), and suppose E has rank one. Suppose further
that in a rank-one factorization E=f g^T, **both f and g take both positive
and negative values**. Then the number e of ordered nonzero entries of E
satisfies

    e >= n.

No symmetry of E, equality of its two supports, or commutativity of B,C is
assumed. This includes, but substantially extends, the mixed-sign symmetric
case. The remaining signed nonsymmetric regime has one rank-one factor of
one sign and the other factor of both signs.

## 1. Normalization and clean transport

Every negative off-diagonal entry of E equals -1, because the corresponding
entry of BC is nonnegative. Diagonal entries of E are nonnegative. An
integer rank-one matrix with a -1 entry has a factorization E=f g^T by
primitive integer vectors. For example, pivot at E_ab=-1 and take
f_i=E_ib and g_j=-E_aj. The rank-one minor identity gives the factorization.
Since both vectors have both signs, every nonzero coordinate in either is
forced to be +1 or -1: pair it with an opposite-sign nonzero coordinate
of the other vector, whose product must be -1.

Write R=supp(f), S=supp(g), p=|R|, q=|S|, W=R intersect S, w=|W|,
T=R union S, t=p+q-w, U=V\T and m=|U|. Thus e=pq and p,q>=2.
On W the two signs agree, because E_ii=f_i g_i>=0. Every vertex of W has
exactly one common B,C neighbor, and vertices outside W have none. Therefore
the graph consisting of shared B,C edges is a perfect matching on W; in
particular w is even (including zero).

If U is empty, then n=t<=p+q<=pq=e. Hence assume m>0.

Expanding PB=BP^T and CP=P^TC at a clean vertex, with P=BC, gives

    d_B = r 1 + k f,       d_C = s 1 + l g,
    Bg = k 1 + a f,        Cf = l 1 + b g.                 (1)

Here r,s are the constant clean factor degrees, and k=(Bg)_u and
l=(Cf)_u are independent of u in U. Both r and s are positive even
integers: a clean product row supplies positivity, and
sum_j B_uj P_uj = sum_{j,h} B_uj B_uh C_hj counts twice the C-edges
in the B-neighborhood of a clean u. The analogous identity gives s even.

For completeness, once d_B=r1+kf is known, substitution into PB=BP^T
gives f(Bg-k1)^T=(Bg-k1)f^T, hence Bg-k1=a f. A nonzero coordinate
of f is +/-1, so a is an integer; similarly b is an integer.

Let alpha=sum f=p_+-p_-, beta=sum g=q_+-q_-, where p_+,p_-,q_+,q_-
are all positive. Evaluating a clean product row, then applying BC to f
and CB to g and comparing the coefficients of the independent vectors
1,f and 1,g, gives

    n-1 = rs+kl,                                         (2)
    alpha = lr+bk,       beta = ks+al,
    ab = w-1-kl.                                         (3)

There is a useful parity strengthening. For arbitrary i,

    sum_j B_ij P_ij = r+2k f_i+a f_i^2

counts twice the C-edges inside N_B(i). Taking f_i=+/-1 shows a is even;
similarly b is even. By (3), w is even and therefore kl is odd and nonzero.
Hence k,l are odd, and (2) makes n even. This establishes the required
nonzero defect directly; no restriction on n modulo four is needed.
Summing the degree formulas in (1), the
handshake lemma makes k alpha and l beta even; thus alpha,beta, and hence
p,q, are even. In particular e=pq is divisible by four.

## 2. Negative clean defect

Suppose delta=kl<0. At every clean u the reverse-error identity is

    delta = sum_{i,j} C_ui E_ij B_uj.                    (4)

Let N_- be the number of negative entries of E and N_+ the number of
positive entries. A negative E_ij is -1. Its reverse product entry
P_ji is at most one: if both i,j lie in W, the agreeing diagonal signs
force E_ji=-1 and P_ji=0; otherwise E_ji=0 and P_ji=1. Thus each negative
entry can receive at most one reverse witness over **all** vertices.
Summing (4) over U and discarding the nonnegative contributions gives

    m |delta| <= N_-,       hence m <= N_-.             (5)

The positive support count obeys

    N_+ = p_+ q_+ + p_- q_- >= p+q-2.                  (6)

Indeed subtracting p+q-2 leaves
(p_+-1)(q_+-1)+(p_--1)(q_--1)>=0. Consequently

    n=m+t <= N_-+p+q-w <= e+2-w.                       (7)

If w>0, its evenness gives n<=e. If w=0 and n>e, the evenness of n
and divisibility of e by four force n=e+2. Then
m=e+2-p-q=N_-+N_++2-p-q>=N_-. Together with (5), and m>0,
this forces |delta|=1. But (2) now gives n=rs, divisible by four,
contradicting n=e+2. Thus e>=n in the negative-defect case.

## 3. Positive defect: first force k=l=1

Suppose delta>0. Replacing f,g simultaneously by -f,-g if needed, arrange
k,l>0. Assume for contradiction that n>e=pq.

The signed clean-to-core incidence count gives

    m <= q_+ r,       m <= p_+ s.                       (8)

For the first inequality,
m k=sum_{i in S_+} d_B(i,U)-sum_{i in S_-}d_B(i,U).
If i in S_+\R, d_B(i,U)<=r. If i in S_+ intersect R, its common-edge
degree is one, so d_B(i,U)<=r+k-1<=rk, since r,k>=1.
Dropping the negative terms gives mk<=q_+ rk. The second inequality
is the same argument with C,f,l.

Because n,e are even, n>=pq+2. Thus

    m >= pq+2-p-q+w = (p-1)(q-1)+w+1.

Using q_+<=q-1 and p_+<=p-1 in (8) gives r>=p and s>=q. Now
alpha<=p-2 and beta<=q-2, so (3) shows a,b<0. Write a=-A,b=-B,
where A,B are positive even integers, hence each at least two. Equations
(3) become

    A l=ks-beta,       B k=lr-alpha,
    w=AB+kl+1.                                         (9)

Since q>=w and p>=w,

    A l >= (k-1)q+2 >= (k-1)w+2,
    B k >= (l-1)p+2 >= (l-1)w+2.

Substituting w=AB+kl+1 shows

    l>(k-1)B >=2(k-1),
    k>(l-1)A >=2(l-1).

Combining them yields k<2; hence k=1, and then l=1. Therefore

    A=(s-q)+2q_- >=2q_-,
    B=(r-p)+2p_- >=2p_-,
    w=AB+2.                                             (10)

## 4. A positive common edge contradicts the signed degree

Let w_- be the number of negative-sign vertices in W, and w_+=w-w_-.
Since w_-<=min(p_-,q_-), (10) gives
w>=4p_-q_-+2>2w_-. Thus w_+>w_-. The perfect matching of common
B,C edges on W has an edge ij with both endpoints positive.

For this edge, B_i has no neighbor in R_-: otherwise a vertex h in R_-
with B_hi=1 and C_ij=1 would give P_hj>=1, contradicting E_hj=-1.
Similarly C_i has no neighbor in S_-.

Now Bg_i=1-A. Its negative contributions can only come from S_-\R,
of size q_--w_-. The shared B-neighbor j belongs to W_+, so it supplies
at least one positive contribution. Consequently

    1-A=(Bg)_i >= 1-(q_--w_-),
    A <= q_--w_- <= q_-.

This contradicts A>=2q_- from (10), because q_->0. Thus e>=n in the
positive-defect case, completing the theorem. This short ending retains
the mandatory positive contribution of the common edge; an earlier team
derivation discarded it and reached a longer six-core contradiction.

## Scope and next obligation

The argument handles every n and every both-sign pair f,g, not a finite
search. It uses no error-magnitude restriction beyond the literal Boolean
factor model, which itself forces all entries to +/-1 in this subcase.
The common matching and exact reverse-entry multiplicity are essential.

The remaining signed nonsymmetric rank-one case, up to swapping factors
and simultaneous sign reversal, is E=1_R g^T with g of both signs,
all negative coordinates of g equal to -1, and arbitrary positive integer
coordinates. The purely negative rectangle is covered by the separate
Agent25 pure-negative theorem. A full classification of this one-sided
mixed regime is not asserted here.

## Subsequent completion

The one-sided mixed regime described above is now completely resolved, with arbitrary positive weights and every order n>=2, in [the consolidated weighted theorem](all-weighted-one-sided-rank-one-agent25.md). The earlier scope descriptions identify this manuscript's own subcase, not an outstanding signed gap.
