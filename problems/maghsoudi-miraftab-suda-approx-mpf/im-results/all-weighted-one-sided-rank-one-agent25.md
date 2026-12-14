# Arbitrary weighted one-sided signed rank-one clique errors

Agent 25 team, 14 December 2026. Consolidated analytic continuation,
adversarially checked within the team. Review by another persistent
identity remains pending. No new original-problem verified count is claimed.

## Theorem

Let B,C be symmetric zero-diagonal Boolean n-by-n matrices, n>=2, with
ordinary integer multiplication. Suppose

    BC=J-I+1_R g^T,

where R is nonempty and g is an integer vector taking both positive
and negative values. Then every negative coordinate of g is -1, and
the number e=|R| |supp(g)| of erroneous ordered positions, including
diagonal positions, satisfies

    e>=n.

Positive coordinates of g are arbitrary positive integers. There is no
restriction on the support size, congruence class of n, symmetry of the
error, or equality of the two error supports. Transposition gives the
case with the constant-sign factor on the other side.

Together with the both-mixed-factor theorem and the pure-negative
rectangle theorem, this yields the following complete signed statement:

> If BC-(J-I) has rank exactly one and has at least one negative entry,
> it has at least n nonzero ordered entries.

The theorem does not claim a corresponding classification for entrywise
nonnegative rank-one errors.

## 1. Literal structure and reductions

Write p=|R|, S=supp(g), q=|S|, W=R intersect S, w=|W|,
U=V\(R union S), and gamma=sum_{i in R}g_i. The nonnegative diagonal
forces W to consist only of positive coordinates. The shared B,C-edge
graph is supported on W, with degree g_i at i; in particular gamma is
an even nonnegative integer.

The singleton-support exclusion from the preceding one-sided manuscript
gives p>=2, while q>=2 because g is mixed. Briefly, if R={a}, then a
shared edge would create a second erroneous row, so column a is exact.
Expanding CP=P^TC at (a,j), P=BC, makes C regular. The remaining
commutator identity makes the nonnegative vector C1_R proportional to
the mixed vector g, hence zero. Regularity would force C=0, contrary
to the exact rows outside a. Thus p cannot equal one.

If U is empty, n<=p+q<=pq. Otherwise the literal identities PB=BP^T
and CP=P^TC give positive even clean degrees r,s and integers k,l,a,b:

    d_B=r1+k1_R,        d_C=s1+l g,
    Bg=k1+a1_R,         C1_R=l1+b g,                 (1)
    n-1=rs+kl,
    p=lr+bk,            beta:=sum g=ks+al,
    ab=gamma-1-kl.                                   (2)

The neighborhood triangle count makes a and b even. Since gamma is
even, (2) makes k,l odd and nonzero. Moreover l is a clean C-neighbor
count into R, so l>0. The degree handshake makes p even. These are
all-order facts; no congruence assumption on n is used.

The negative-defect case k<0 was already established with unrestricted
positive weights. For completeness, if pq<n and m=|U|, the exact
reverse-error witness count gives m|kl|<=p d, where d is the number
of negative coordinates. Since n,pq are even,
m>(p-1)(q-1), and d<=q-1, this forces |kl|<2, hence k=-1,l=1.
Nonnegativity and parity of C1_R=1+b g force b=0. Equations (2) give
r=p,gamma=0,n=ps, so s>q. But on R,
Bg=beta+s-1 exceeds the total positive weight of g, impossible for a
Boolean row. Thus only k,l>0 remains.

## 2. A threshold inequality for arbitrary positive defect

Let N={i:g_i=-1}, d=|N|>=1, and q_+=q-d. Use k as a threshold:

    H={i:g_i>k},
    lambda=sum_{i in H}(g_i-k),
    lambda_R=sum_{i in H intersect R}(g_i-k),
    D=sum_{0<g_i<k}(k-g_i),
    A=max(-a,0), a_+=max(a,0).

The coordinate-sum decomposition is

    beta=kq+lambda-D-(k+1)d.                         (3)

At a vertex v let D_N(v) count B-neighbors in N and let
L_H(v)=sum_{j in H, B_vj=1}(g_j-k). If v has a high neighbor, its
signed-neighbor equation gives

    D_N(v)=L_H(v)+k[D_H(v)-1]
                 +sum_{0<g_j<=k, B_vj=1}g_j-a1_R(v).

Thus D_N(v)>=L_H(v) outside R and D_N(v)>=L_H(v)-a_+
on R. If it has no high neighbor, the same inequalities follow from
D_N(v)>=0. Summing and using symmetry of B gives

    r lambda+k lambda_R<=r d+p a_+.                 (4)

Indeed every negative vertex lies outside R and has B-degree r,
whereas a high vertex in R has the additional degree k.

Multiply (3) by r and use (4), beta=ks+al, p-rl=bk, and
ab=gamma-1-kl. The exact algebra gives the central bound

    k n <= k r q_+ + k(gamma-lambda_R) - rD + pA.   (5)

For clarity, the potentially signed term simplifies as
p a_+-rl a=p(a_+-a)+bk a=pA+kab. Adding k(kl+1)
then turns kab+k(kl+1) into k gamma. Also

    gamma-lambda_R=sum_{i in W}min(g_i,k).            (6)

### A useful general criterion

If r<p, then

    A<=k+d-1<=kd.                                   (7)

When a>=0 this is immediate. Otherwise Bg=k-A on R is at least -d,
so A<=k+d. Equality would force every vertex of R to be adjacent to
every negative vertex (and to no positive coordinate). A negative
vertex would then have at least p B-neighbors, contradicting its
B-degree r<p. Since A is integral, A<=k+d-1. The second inequality
is equivalent to (k-1)(d-1)>=0.

Consequently, if r<p and

    gamma-lambda_R <= (p-r)q_+,                      (8)

then (5), (7), and D>=0 give

    k n<=k p q_+ + p k d=k p q,

and therefore n<=pq. This criterion will settle most cases directly.

## 3. Nonnegative b, except for l=1

First suppose b>0. Since b is even, b>=2, and

    p-r=(l-1)r+bk>=k.

Thus r<p, and (6) gives
gamma-lambda_R<=kw<=kq_+<=(p-r)q_+. Criterion (8) applies.

Next suppose b=0 and l>=3. Then p=lr, so
p-r=(l-1)r>=2(l-1)>=l. At a shared-edge vertex, its common degree
g_i is at most its number of C-neighbors in R, which is l. Therefore

    gamma-lambda_R<=gamma<=l w<=l q_+<=(p-r)q_+.

Again r<p and criterion (8) applies. The case l=1 is handled in
Section 5.

## 4. Negative b

Write b=-B, where B is a positive even integer, hence B>=2. Since
C1_R=l1-Bg is nonnegative, the positive coordinates satisfy

    g_i<=M:=floor((l-1)/B).

Here B g_i is even and l is odd, which gives B g_i<=l-1. In
particular l>=B+1. At a negative coordinate, the number of C-neighbors
in R is l+B, so

    p>=l+B.                                         (9)

At a shared-edge vertex, its common degree g_i is at most its C-degree
inside R, l-Bg_i. Thus

    g_i<=L:=floor(l/(B+1)) on W.                    (10)

Both L and M are positive integers. We also have L<=l-B, since
l>=B+1 implies l/(B+1)<=l-B.

If p-r>=L, then r<p and
gamma-lambda_R<=gamma<=Lw<=Lq_+<=(p-r)q_+.
Criterion (8) applies.

It remains to consider p-r<L, that is, r>=p-L+1. From p=lr-Bk,

    Bk=lr-p
       >=l(p-L+1)-p
        =Bp+(l-B-1)p-l(L-1)
       >=Bp.                                       (11)

The last step uses p>=l and l-B-1>=L-1>=0. Hence k>=p.
Moreover gamma<=Lp<lp<=kl, so
ab=gamma-1-kl<0. Since b<0, this forces a>0 and A=0.

Every positive coordinate obeys g_i<=M<l<=p<=k. Therefore H is empty,
lambda_R=0, and, writing G_+=sum_{g_i>0}g_i,

    D=kq_+-G_+.

Substitution into (5) gives

    n<=gamma+(r/k)G_+
       <=[L+(rM/k)]q_+.                            (12)

Finally, p=lr-Bk and k>=p give

    r/k=B/l+p/(lk)<=(B+1)/l,
    rM/k< (B+1)/B <=3/2<2.

Also L<=l<=p-B<=p-2. Thus L+rM/k<p, and (12) proves
n<pq_+<pq. This settles every negative-b case.

## 5. The remaining case l=1

Nonnegativity of C1_R=1+b g at both signs and the evenness of b force
b=0. Then r=p. Every vertex has exactly one C-neighbor in R. The
shared graph is a matching, g=1 on W, and

    w=gamma=k+1<p,
    n=ps+w, beta=ks+a.                              (13)

The strict inequality w<p follows because a negative column has one
C-neighbor in R and none in W. Assume pq<n; (13) gives q<=s.
Both N and H lie outside R, so (4) reads

    lambda<=d+a_+.

On the other hand, (3) and q<=s give

    lambda>=(k+1)d+a+D.                             (14)

The w=k+1 unit coordinates in W give D>=k^2-1. A shared unit neighbor
at any W vertex gives a>=1-k-d.

If a>=0, (14) contradicts lambda<=d+a because kd+D>0. If a<0 and
k>=2, (14) gives

    lambda>=(k+1)d+(1-k-d)+(k^2-1)
            =kd+k(k-1)>d,

again impossible. Only k=1,a<0 remains.

Here W has two vertices. At either one, the mandatory shared unit
neighbor strengthens the local threshold inequality to
D_N(v)>=L_H(v)-a. At all other vertices, because a<0,
D_N(v)>=L_H(v). Summing gives

    p lambda<=p d+2a.

But (14) gives lambda>=2d+a and the shared edge gives a>=-d. Therefore

    p d+(p-2)a<=0,

whereas its left side is at least 2d>0. This final contradiction
settles l=1 and completes the theorem.

## 6. The complete signed rank-one corollary

An integer rank-one error matrix with a negative entry has an integral
factorization obtained by pivoting at an entry -1. If both factors take
both signs, every nonzero coordinate is a unit, and the both-mixed
theorem applies. If all errors are nonpositive, the pure-negative
rectangle theorem applies. In the remaining case one factor has one
sign and the other is mixed; pairing with a negative coordinate forces
the constant-sign factor to have unit nonzero coordinates. After
transpose and sign normalization the error is exactly 1_R g^T as above.
These cases exhaust every rank-one error matrix having a negative entry.

Thus the combination proves the signed theorem stated at the beginning.
It uses ordinary integer products and counts actual ordered nonzero
entries, including diagonal errors. This manuscript supplies an analytic
proof; a complete Lean formalization of the finite graph argument is
not claimed.
