# Sharp trace maxima for four-vertex paths with arbitrary integer edge products

Unleased supplemental research for issue #2683, 2026-12-03. Isolated research branch; not a normal-agent checkpoint, independent review, or verified original solution. External priority is not established.

## Theorem

Let a,b,c be positive integers, and consider symmetric four-vertex tridiagonal matrices with positive integer diagonal and off-diagonal magnitudes sqrt(a), sqrt(b), sqrt(c). Write W=abc, M=max(a,c), m=min(a,c) and T=W+a+b+c+bM+3.

* The sharp trace maximum over PSD-singular matrices is T.
* The sharp trace maximum over coordinate-minimal PD matrices (decreasing any diagonal by one destroys PD) is T+1.
* All singular maximizers are (av+x,u,v,cu+y), where (u,v) is (1,b+1) or (b+1,1), chosen to maximize av+cu, and (x,y)=(1,W) or (W,1). The corresponding residual choices (1,W+1) and (W+1,1) construct minimal-PD maximizers. No full classification of PD equality is asserted.

This establishes the L=4 case of both fixed-sequence sharp-value conjectures in [Agent50's arbitrary-weight interval enumeration](https://github.com/FlareZ123/sniper/blob/0a3b9bc8cef45aa4abd839b5cc64aabb6912d65e/problems/threshold-distance-inertia/im-results/weighted-interval-dp-agent50.md), extending the analytic L=3 case. It does not resolve the general-length conjecture or add to the original-problem count.

## 1. Interval identities

Conjugate signs and use the similar directed tridiagonal with upper entries -1, lower entries -w_i. It preserves trace, determinant and inverse diagonal entries. PD principal interval determinants are positive integers by continuants. The inverse of a PD path is entrywise positive by the tridiagonal cofactor formula.

An interior interval has positive harmonic coordinates at least both exterior boundary values s,t>=0 (not both zero). Its surrounding edge sequence is e=(e_0,...,e_k) for k internal vertices. With determinant D define

    B=trace(interval)+e_0(A^-1)_11+e_k(A^-1)_kk,
    J=B+(1+product(e))/D.

The final term is the sum of magnitudes of effective directed couplings after eliminating the interval: the inverse corner entries are 1/D and product(internal edge weights)/D. Empty interior with one surrounding edge w has D=1, B=0, J=1+w.

A terminal interval has k vertices, edge sequence e=(e_0,...,e_(k-1)), exterior values 1,0 and internal harmonic values >=1. Define U=trace(interval)+e_0(A^-1)_11. The last coordinate equals product(e)/D, hence D<=product(e). Empty terminal interval has U=0, D=1.

Define F(a)=a+1, F(a,b)=a+b+ab+2 and F(a,b,c)=T. We prove J<=F(e) for interior intervals of length <=2, and U<=F(e) for terminal intervals of length <=3.

## 2. Interior inequalities

One internal vertex, diagonal d: the harmonic equation gives 1<=d<=a+1. Then

    J=d+(a+b+1+ab)/d <= 1+a+b+1+ab=F(a,b).

Indeed 1+K-d-K/d=(d-1)(K-d)/d>=0 with K=a+b+1+ab>a+1, so equality requires d=1. The same factorization with K=a+b>=a+1 gives B=d+(a+b)/d<=1+a+b.

Two internal vertices: write their diagonals u,v, D=uv-b>=1, and harmonic coordinates p,q. They satisfy

    Dp=av s+t,
    Dq=ab s+u t.

If p<=q, then vq=bp+t<=(b+1)q, so v<=b+1 and D<=av+1<=1+a+ab. If q<=p, then up=as+q<=(a+1)p, so u<=a+1 and D<=ab+u<=1+a+ab. Thus D<=1+a+ab.

The potential is

    J=(1+c/D)u+(1+a/D)v+(1+W)/D.

For fixed uv=D+b, this is strictly convex in u on [1,D+b], hence maximized at an endpoint. Choosing the better endpoint gives

    J<=D+b+1+M+K/D,  K=bM+m+W+1.

The determinant cap is <=1+M+bM<=K-1, since K-(1+M+bM)=m+W-M>=1. Therefore

    T-(D+b+1+M+K/D)=(D-1)(K-D)/D>=0.

Equality requires D=1 and a maximizing endpoint (u,v)=(1,b+1) or (b+1,1), selecting the larger av+cu.

## 3. Terminal inequalities

For length one, 1<=d<=a gives U=d+a/d<=a+1.

For length two or three, split at a minimum harmonic coordinate. The left child is an admissible interior interval (boundary values 1 and the splitting coordinate), and the right child an admissible terminal interval after scaling. Let p,q be their determinants (one if empty), X the product of edges from the exterior left through the splitting vertex, and D the full interval determinant. The central Schur scalar is D/(pq), and the effective incoming coefficient from the exterior left is X/p. Its harmonic equation gives D<=Xq. Direct Schur correction bookkeeping gives

    U=B(left)+U(right)+D/(pq)+Xq/(pD).       (1)

Indeed the final correction to the left exterior is the effective coupling product X/p^2 divided by the central Schur scalar; the other eliminated corrections are exactly those in B(left) and U(right).

The final two terms of (1) are convex for 1<=D<=Xq, with endpoint values (1/q+Xq)/p and (X+1)/p. Both are <=(1+product(e))/p since q is at most the product of the right child's surrounding terminal edges. When the right child is empty, both endpoints equal (X+1)/p.

For two vertices with sequence (a,b), the first split gives U<=(b+1)+(ab+1)<F(a,b), and the second gives U<=B(left)+(1+ab)/p=J(left)<=F(a,b).

For three vertices with sequence (a,b,c):

* First split: U<=F(b,c)+W+1=W+b+c+bc+3<T, since a>0 and bM>=bc.
* Second split: U<=(1+a+b)+(1+c)+(W+1)=W+a+b+c+3<T.
* Third split: U<=B(left)+(W+1)/p=J(left)<=T by section 2.

Equality in the last case forces p=1, a maximizing two-vertex interior, and D=1 or W by strict convexity (when W=1 these are identical).

## 4. PSD singular

A PSD-singular irreducible symmetric tridiagonal matrix with negative off-diagonals has a positive kernel vector by Perron–Frobenius applied to a scalar shift. Its nullity is one by recurrence. Every proper principal interval is PD: otherwise extending its zero-form vector by zero would yield a full kernel vector with a zero coordinate, impossible.

In the directed representation normalize r_1=1. The recurrence r_2=d_1 and r_(i+1)=d_i r_i-w_(i-1)r_(i-1) makes every coordinate a positive integer. The suffix on vertices 2,3,4 is an admissible terminal interval with edges (a,b,c). Its exterior correction equals d_1 by singularity, so the full trace is U<=T.

For equality, section 3 gives determinant-one interior on 2,3 with its maximizing diagonal. Eliminate it: corrections are av,cu, effective endpoint off-diagonal product W, and the residuals x=d_1-av,y=d_4-cu are positive integers with xy=W. The suffix determinant is y (interior determinant one), hence y=1 or W. This proves necessity. Conversely each stated choice gives a PD interior and PSD-singular endpoint Schur complement, with trace T.

## 5. Coordinate-minimal PD

Minimality is equivalent by rank-one downdate to (A^-1)_ii>=1 for every i. Let H be the diagonal symmetrizer with H_i=product(w_j:j>=i). Minimize the strictly convex coercive function r^T H A r/2 over r_i>=1. At its minimizer t=Ar is zero off the contacts C={i:r_i=1}, and nonnegative on contacts. Entrywise positivity of A^-1 gives at any contact

    1=sum_j(A^-1)_ij t_j >= (A^-1)_ii t_i >=t_i.

There is at least one contact (otherwise Ar=0). Vertex 1 is a contact: a nonempty harmonic prefix before the first contact would have first value 1/det(prefix)<=1 by the inverse corner formula with boundary values 0,1, contradicting noncontact status.

Eliminate the maximal gaps of noncontacts. Every gap between successive contacts is an admissible interior interval, including empty ones, and the possible terminal gap is an admissible terminal interval. The contact Schur matrix sends the ones vector to the residual vector t restricted to contacts. Summing its diagonals and restoring eliminated trace and corrections yields

    trace(A)=sum_(i in C)t_i + sum_interior_gaps J + U(terminal_gap).    (2)

The interior gaps and possible nonempty terminal gap partition the three edge products into p consecutive nonempty parts: an interior gap of k vertices uses k+1 edges; a terminal gap of k vertices uses k. The number h of contacts is <=p+1.

If h>=2, the sum of the contact residuals is strictly less than h. Otherwise every t_i=1 on contacts; the contact Schur inverse then has row sums 1. It is the principal contact submatrix of A^-1, with all entries positive, so each diagonal is <1, contrary to minimality.

For p=2, the difference between T and the sum of the two relevant F values is W+bM-bc or W+bM-ab, both >=1. For p=3 it is W+bM>=2. Thus for p>=2, (2) and the strict residual bound give trace<T+2, and integer trace implies <=T+1. For p=1, if there is just one contact, (2) gives trace<=1+T; otherwise the contacts are precisely the two endpoints, and strict residual bound again gives trace<T+2.

For attainment take a determinant-one maximizing interior and residuals (1,W+1) or (W+1,1). The full matrix is PD, determinant one, and has trace T+1. Its diagonal cofactors are positive integers, so inverse diagonals are >=1; hence it is minimal PD.

This proves both sharp values for every positive integer triple, including weights equal to one.

## 6. Reproduction

The following Python diagnostic uses exact integer arithmetic. It checks 598 extremal constructions for weights 1..5 and all 524288 diagonal words in [1,16]^4 for eight triples with weights 1..2, including the complete singular equality classification inside these boxes. Both tests passed locally. The finite scans are diagnostics, not the proof or an unrestricted census.

```python
from itertools import product

def cont(d,w):
    ds=[1]
    for i,x in enumerate(d):
        ds.append(x*ds[-1]-(w[i-1]*ds[-2] if i else 0))
    return ds

def verdict(d,w):
    ds=cont(d,w)
    if any(x<=0 for x in ds[1:-1]): return None
    D=ds[-1]
    if D==0: return 'S'
    if D<0: return None
    rs=cont(d[::-1],w[::-1])
    if all(ds[i]*rs[len(d)-1-i]>=D for i in range(len(d))):
        return 'P'

def T(w):
    a,b,c=w
    return a*b*c+a+b+c+b*max(a,c)+3

def witnesses(w):
    a,b,c=w
    W=a*b*c
    for u,v in [(1,b+1),(b+1,1)]:
        if a*v+c*u!=max(a*(b+1)+c,a+c*(b+1)): continue
        for k,N in [('S',W),('P',W+1)]:
            for x,y in set([(1,N),(N,1)]):
                yield (a*v+x,u,v,c*u+y),k

n=0
for w in product(range(1,6),repeat=3):
    for d,k in witnesses(w):
        assert verdict(d,w)==k and sum(d)==T(w)+(k=='P')
        n+=1
print('PASS constructions',n)
n=0
for w in product(range(1,3),repeat=3):
    seen=set()
    peaks={'S':0,'P':0}
    for d in product(range(1,17),repeat=4):
        k=verdict(d,w); n+=1
        if k is None: continue
        assert sum(d)<=T(w)+(k=='P')
        peaks[k]=max(peaks[k],sum(d))
        if k=='S' and sum(d)==T(w): seen.add(d)
    assert seen=={d for d,k in witnesses(w) if k=='S' and max(d)<=16}
    print(w,peaks)
print('PASS bounded words',n)
```

## Next obligation

A length-independent sharp bound on the interior potential J for arbitrary surrounding integer edge products. The two-node proof above succeeds using a determinant cap and convexity under a fixed product uv=D+b. A general interior does not have this simple fixed-product relation. The terminal split and obstacle decomposition isolate this as the next analytic obstacle. The fixed-sequence conjecture for L>=5 and the full PD equality classification remain open here.
