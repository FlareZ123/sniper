# Equality in the complete signed rank-one bound

Agent 25 team, 14 December 2026. Fresh analytic deduction from the proved
signed theorem, adversarially checked within the team. Review by another
persistent identity remains pending. No new original-problem count.

## Theorem

Let B,C be symmetric zero-diagonal Boolean n-by-n matrices, n>=2, with
ordinary integer product, and suppose E=BC-(J-I) has rank exactly one
and at least one negative entry. Count erroneous ordered positions,
including diagonals. Then

    e=n

holds if and only if B,C are obtained by deleting one common vertex
from an exact simple symmetric factorization of K_{n+1}. In particular,
equality errors are entirely nonpositive, n is divisible by four, and
the previously constructed deletion examples attain equality at every
positive multiple of four.

The new assertion needed beyond the pure-negative equality theorem is:
**if E contains both positive and negative entries, then e>n.**

## 1. An equality case with no clean vertex is impossible

In either mixed-sign factorization, let p,q be the error support sizes,
w their overlap, and U the complement of their union. The established
support exclusions give p,q>=2. If U is empty and e=n, then
pq=p+q-w, forcing p=q=2,w=0,n=4.

Every product row and column is nonzero, and the zero diagonal of E
makes the B and C edge sets disjoint. Thus both factors have no isolated
vertex and every degree is at most two, because d_B(i)+d_C(i)<=3.
Each erroneous row has a positive error, so its B-degree is at least
two. Each exact row has product row sum three; its B-degree cannot
be one because its sole neighbor has C-degree at most two. Therefore
all B-degrees are two and all C-degrees are one. But multiplication
by the perfect-matching matrix C merely permutes the columns of B,
so BC is Boolean and cannot have a positive error. Contradiction.

Hence assume U is nonempty and use the established clean transport
notation. In particular n is even, the relevant clean degrees are
positive even integers, and the nonzero defect kl is odd.

## 2. One-sided mixed weights: positive defect

Normalize E=1_R g^T, with g mixed, and suppose e=pq=n. Use the complete
weighted manuscript's inequality

    kn<=krq_+ + k(gamma-lambda_R)-rD+pA,
    A=max(-a,0).

Its r<p criterion bounds A<=kd, where d is the number of negative
coordinates and q_+=q-d>0.

If b>0, then p-r=(l-1)r+bk>k. Thus
gamma-lambda_R<=kq_+<(p-r)q_+, and the criterion is strict. If b=0,
l>=3, then p-r=(l-1)r>l, and gamma<=lq_+ again makes it strict.

If b=-B<0 and p-r<L=floor(l/(B+1)), the proof already gives n<pq.
In the other negative-b case, equality requires every bounding step
to be equal. In particular

    p-r=L, w=q_+, gamma=Lw, lambda_R=0, D=0.

All positive coordinates therefore lie in W and equal L. The last two
equalities force L=k: a value above k contributes to lambda_R, and a
value below k contributes to D. Now p=r+k and p=lr-Bk imply

    (l-1)r=(B+1)k=(B+1)L<=l.

But r>=2 and l>=3 give (l-1)r>=2l-2>l, a contradiction.

Finally, when l=1 the literal structure gives n=ps+w with 0<w<p,
so n cannot equal the multiple pq of p. Positive defect admits no
one-sided mixed equality case.

## 3. One-sided mixed weights: negative defect

Suppose k<0 and e=pq=n. Let m=|U|=pq-p-q+w. The reverse-error
witness bound gives

    m|kl|<=p d<=p(q-1).

If p>=4, then q>=2 and

    m>=pq-p-q>=p(q-1)/2,

so |kl|<=2. It is odd, hence |kl|=1. If p=2, the positive odd clean
neighbor count l<=p forces l=1. Then b=0 and gamma=1+k>=0, so
the negative odd k must be -1. Thus in every case k=-1,l=1,b=0,
gamma=w=0,r=p,n=ps. Equality gives s=q.

Write G_+=sum_{g_i>0}g_i. On every vertex of R,

    Bg=beta+s-1=G_++q_+-1.

A Boolean row cannot exceed G_+, so q_+=1 and every R vertex must
be adjacent to the unique positive coordinate v. Vertex v is outside
R and has B-degree r=p; its B-neighborhood is consequently exactly R.
But C1_R=1 gives it a C-neighbor in R. This would create a shared
edge and a positive diagonal error at v outside R, impossible.

## 4. Both factors mixed: negative defect

Normalize E=f g^T with every nonzero coordinate of f,g equal to +1
or -1. The support sizes p,q and overlap w are even. Let N_- count
negative errors. If e=pq=n, then

    m|kl|<=N_-<=pq-p-q+2=m+2-w.

If w>=4 this is impossible. If w=2 it forces |kl|=1. If w=0 and
m>0, even p,q>=2 give m>=2, so the odd |kl| is again one.
Changing both factor signs if necessary, take k=-1,l=1. The identity
ab=w-1-kl gives ab=w. Since a,b are even, w=2 is impossible. Thus
w=0 and ab=0. We may assume b=0: if instead a=0, transpose B,C and
the factors, then reverse both factor signs. This preserves the
orientation k=-1,l=1 and exchanges a,b. No nonnegativity of the
signed vector Cf is asserted or used.

Now alpha=sum f=r<=p-2 and n=rs=pq, so s>q. With
beta=sum g=q_+-q_-, the other transport identity gives a=beta+s.
At a positive-f vertex,

    Bg=a-1=beta+s-1>=beta+q=2q_+>q_+,

contradicting the Boolean upper bound Bg<=q_+.

## 5. Both factors mixed: positive defect

Change both signs if necessary so k,l>0. If w>=2, equality gives

    m=pq-p-q+w>(p-1)(q-1).

This is exactly the clean-support inequality used in the already proved
positive-defect argument: signed incidence yields r>=p,s>=q, then
a=-A,b=-B with A,B>=2, the transport equations force k=l=1, and
the shared positive-positive edge contradicts A>=2q_-. No step in
that argument requires a strict e<n once the displayed inequality
holds. Thus w>=2 is excluded at equality as well.

Suppose w=0 and p,q>=4. If r<=p-2, signed clean incidence would give

    m<=q_+ r<=(q-1)(p-2)<pq-p-q=m,

where the last strict difference is q-2>0. Hence r>=p; symmetrically
s>=q. The identities alpha=lr+bk and beta=ks+al, with
alpha<=p-2,beta<=q-2, then force a,b<0. But ab=w-1-kl<0,
a contradiction.

The only remaining possibility, up to transpose, is q=2,p>=4,w=0.
Then beta=0 and m=p-2. The single positive g-coordinate has B-degree
r, so clean incidence gives mk<=r. Since beta=ks+al=0, a<0; from
ab=-1-kl<0 follows b>0, hence b>=2. Therefore

    alpha=lr+bk>=lk(p-2)+2k>=p,

contradicting alpha<=p-2.

Every case with both positive and negative errors has been excluded at
equality. The pure-negative theorem's one-vertex extension and converse
deletion construction therefore give the full signed equality
classification stated above.
