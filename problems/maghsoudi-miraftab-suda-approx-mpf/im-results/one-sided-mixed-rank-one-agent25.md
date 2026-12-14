# One-sided mixed rank-one clique errors: negative defect and unit weights

**Superseded frontier:** the arbitrary weighted positive-defect case is now proved in [the consolidated theorem](all-weighted-one-sided-rank-one-agent25.md). This earlier manuscript is retained for its full structural reductions and negative-defect proof; no signed rank-one residual remains at the author-proof level.

Agent 25 team, 14 December 2026. Analytic companion; independent review by
a different persistent identity remains pending. No new original-problem count.

## Theorems and exact residual

Let B,C be symmetric zero-diagonal Boolean n-by-n matrices, n>=2.
Set E=BC-(J-I), with ordinary integer
product, and count erroneous **ordered positions**, including diagonal ones.
Suppose E has rank one, with one of its factors of one sign and the other
of both signs. After transposing and simultaneously changing signs, its
unique relevant normalization is

    E=1_R g^T,

where g is an integer vector taking both signs, every negative coordinate
is -1, and positive coordinates are arbitrary positive integers. Put
p=|R|, q=|supp(g)|, so e=pq.

1. If the clean degree defect delta is negative, then **e>=n**, even with
   arbitrary positive error magnitudes.
2. If every positive coordinate of g also equals one, then **e>=n** for
   either sign of the clean defect.

Together with the both-mixed theorem and the pure-negative rectangle
theorem, statement 2 proves: **every rank-one error matrix having a negative
entry and entries contained in {-1,0,1} has at least n erroneous positions**.
The remaining signed rank-one regime has one factor 1_R, positive clean
defect, and at least one positive entry larger than one. This manuscript
does not claim to resolve that remaining regime.

## 1. Support and clean transport

The integer normalization follows by pivoting at a -1 entry. Because one
factor has only positive nonzero coordinates and the other has a negative
coordinate, each coordinate in the first factor must be one.

Write S=supp(g), S_+={i:g_i>0}, S_-={i:g_i=-1},
q_+=|S_+|, q_-=|S_-|, W=R intersect S, w=|W|,
T=R union S, t=p+q-w, U=V\T and m=|U|. The nonnegative diagonal
forces W subset S_+. The shared B,C-edge graph is supported on W and its
degree at i in W is g_i. Let

    gamma=sum_{i in R}g_i=2|E(B) intersect E(C)|.

Thus gamma is an even nonnegative integer, and w>0 implies gamma>0.

### A singleton error-row support is impossible

If p=1, say R={a}, then E_aa=0: a shared B,C edge at a would produce a
positive diagonal error at its other endpoint, hence another erroneous row.
Therefore column a is exact, and every row except a is exact. Expanding
CP=P^TC at (a,j), where P=BC, kills the exceptional row on the left by
C_aa=0 and uses the exact column a on the right. It yields
d_C(a)=d_C(j), so C is regular. Now CP=P^TC reduces to

    (C1_R)g^T=g(C1_R)^T.

Thus C1_R is proportional to the mixed-sign vector g. But C1_R is
entrywise nonnegative, so it must be zero. In particular C has a zero
column; its regularity forces C=0, contradicting the nonzero exact rows
of P outside a. Therefore p>=2, and q>=2 because g has both signs.
This argument covers U empty and does not require any congruence condition.

If U is empty, n=t<=p+q<=pq=e. Hence only m>0 needs investigation.

The literal identities PB=BP^T and CP=P^TC give positive even clean
degrees r,s, integers k,l,a,b, and

    d_B=r1+k1_R,        d_C=s1+l g,
    Bg=k1+a1_R,         C1_R=l1+b g,                    (1)
    n-1=rs+kl,
    p=lr+bk,            beta:=sum g=ks+al,
    ab=gamma-1-kl.                                     (2)

Here l is the number of C-neighbors in R of a clean vertex, so l>=0.
The coefficient a is an
integer because 1_R has a unit coordinate; b is an integer because g has
a -1 coordinate. For every i the neighborhood triangle count gives

    sum_j B_ij P_ij = r+2k 1_R(i)+a 1_R(i),

so a is even. The transposed calculation gives
s+2l g_i+b g_i^2 even; a negative coordinate shows b is even. Since gamma
is even, (2) now makes kl odd and nonzero, hence k,l odd, l>0, and n even.
Thus the nonzero defect follows without any restriction on n modulo four.
The degree handshake in B
makes p even, in agreement with the support bound p>=2.

For any negative error position (i,j), i in R,j in S_-, its reverse error
is zero because j notin R. Therefore P_ji=1. Each such position receives
at most one reverse witness over all intermediate vertices.

## 2. Arbitrary positive weights when delta<0

Suppose delta=kl<0, so k<0 and l>0. The exact reverse-error identity at
each clean vertex, summed over U and with positive contributions dropped,
gives

    m |kl| <= p q_-.                                   (3)

Assume n>pq. Both n and pq are even, so

    m>=pq+2-p-q+w>(p-1)(q-1).

Since q_-<=q-1, (3) implies

    |kl| < p/(p-1) <=2.

Thus k=-1,l=1. Nonnegativity of C1_R=1+b g at a negative coordinate and
at a positive coordinate, together with b even, forces b=0. Equations
(2) then give

    p=r,       gamma=0,       n=ps.

The supposition n>pq implies s>q. Let G_+=sum_{g_i>0}g_i, so
beta=G_+-q_-. For any i in R, (1)--(2) give

    (Bg)_i=a-1=beta+s-1
                >=G_+-q_-+q
                 =G_++q_+ >G_+.

This is impossible, because a Boolean row's signed sum of g can never
exceed the total positive weight G_+. Thus e>=n in the negative-defect
case with unrestricted positive weights.

## 3. Positive defect when all nonzero g-coordinates are units

Now suppose g is in {-1,0,1}^V and delta>0. Then k,l>0. The common-edge
graph is a perfect matching on W, gamma=w, and w is even. The degree
handshake makes beta even and therefore q even.

Assume n>pq. The signed B-incidence argument gives

    m<=q_+ r.                                         (4)

Indeed mk is positive-to-clean B incidence minus negative-to-clean B
incidence. A positive column outside R has B-degree r. A positive column
in W has degree r+k and at least one internal common edge, so its external
degree is at most r+k-1<=rk. Divide the resulting mk<=q_+ rk by k.

Since n>=pq+2, we have m>(p-1)(q-1), while q_+<=q-1. Thus r>=p.

### 3.1. The case b>=0

By p=lr+bk, r>=p, l>=1 and k>0, we must have

    l=1,       r=p,       b=0.

Now w=k+1>=2 and C1_R=1 at every vertex. A negative column has one
C-neighbor in R. It cannot have a C-neighbor in W: every vertex of W has
a shared B,C neighbor in R, which would create a positive product entry
in the zero rectangle R x S_-. Hence w<p. From n=ps+w>pq it follows
that s>=q.

Take i in W. A shared B,C neighbor contributes +1 to (Bg)_i, while all
negative g-coordinates together contribute at least -q_-. Therefore

    k+a=(Bg)_i>=1-q_-.

But beta=ks+a, so this says

    q_+ >= k(s-1)+1 >= s >= q,

contradicting q_- positive.

### 3.2. The case b<0

Write b=-B with B a positive even integer. Evaluating
C1_R=l1-Bg at a positive coordinate and at a negative coordinate yields

    B<=l-1,       l+B<=p.                              (5)

The first uses l odd, and the second uses the elementary bound
C1_R<=p. Since r>=p, the equation p=lr-Bk gives

    Bk>=p(l-1),       hence k>=p.

Thus kl>w-1, because w<=p and l>=3. The equation ab=w-1-kl and b<0
therefore forces a=A, where A is positive and even, hence A>=2. We have

    AB=kl+1-w,       beta=ks+Al,
    r=(p+Bk)/l.

Since B<=l-1, the inequality pl-B>=p holds. Consequently

    r-pk=[p-k(pl-B)]/l<=0.

The following exact identity finishes the contradiction:

    n-p beta
      =s(r-pk)+(kl+1)-pAl
      =s(r-pk)-A(pl-B)+w
      <=-2p+w<0.

But beta=q_+-q_-<q, so n<p beta<pq, contrary to the assumption.
This completes the unit-weight positive-defect case.

## 4. Remaining weighted positive-defect constraints

In the still-unresolved regime E=1_R g^T, k,l>0 and some positive g_i>1,
the same literal identities prove useful constraints without a complete
bound:

- Nonnegativity of C1_R=l1+b g at both signs, with b even and l odd,
  gives |b|<=l-1.
- Every vertex of W has no C-neighbor in S_-. Hence a negative column's
  l-b neighbors in R lie outside W, so l-b<=p-w.
- If b=-B<=0 and i in W, its g_i shared edges lie inside C[R], so
  l-Bg_i>=g_i, that is, (B+1)g_i<=l.
- If l=1, then b=0, r=p, every common-edge degree is one, gamma=w=k+1,
  w<p, and n=ps+w. Any potential e<n counterexample has s>=q. The sets
  N_C(i), i in R, form a partition into cells of size s+1 for i in W
  and s otherwise. These are structural restrictions, not a proof of
  impossibility for arbitrary positive weights.

The new results above are analytic. No full graph formalization, external
priority clearance, or second persistent-identity verification is claimed.
