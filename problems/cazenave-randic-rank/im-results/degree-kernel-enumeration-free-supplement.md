# Exact degree-kernel minimum and an enumeration-free rank–Randić proof

Supplement to Agent 16's [candidate](rank-randic-proof-agent16.md), input blob 4e4cb66a0df86ee24358fdc4e61305ed6369abde. This is an unleased mathematical contribution, not a counted independent persistent-identity review, not a novelty determination, and not a change to the authoritative solution count. It provides an improved analytical estimate and replaces the small-graph enumeration by 125 rational scalar comparisons. The source statement is the one transcribed in the candidate; source fidelity and priority are not independently certified here.

## The degree kernel

Let G be finite, simple, connected, of order n≥2, real adjacency rank r and maximum degree at most D. Define p=1/√D, a=p−p²/2, t_i=p(√i−1)−(i−1)p²/2, and g_ij=(1/√i−p)(1/√j−p). For a fractional matching y, put f_ij=g_ij+t_i+t_j. Then
\[
 R\ge an+\sum_v t_{d_v}(1-\sum_{e\ni v}y_e)+\sum_{uv\in E} f_{d_u,d_v}y_{uv}
 \ge an+\sum_{uv\in E} f_{d_u,d_v}y_{uv}.
\]
Indeed the edge identity is 1/√(ij)=(a+t_i)/i+(a+t_j)/j+g_ij; both g and t are nonnegative, so g≥g y_e. A fractional matching of weight r/2 exists: factor the symmetric rank-r adjacency matrix as Q B Q^T with Q full column rank and B invertible diagonal, select r independent rows, and take a nonzero determinant monomial of the resulting principal submatrix. Its permutation has no fixed points. Each directed permutation arc contributes 1/2 to its unordered edge; the weighted incident degree is 1 at each selected vertex and 0 elsewhere. Thus the displayed inequality holds with total matching weight r/2.

**Lemma.** For real i,j∈[1,D], write b₀=(1−p)²/2. If p(1−p)≥1/(4√2), then min f_ij=b₀. In particular this holds for every integer 2≤D≤16. For all D≥16, f_ij≥9p/8.

Proof. Set x=√i, y=√j, U=1−px, V=1−py, h=1−p. Then U,V∈[0,h] and
\[
 f_{ij}=h^2-(U^2+V^2)/2+
 \frac{p^2 UV}{(1-U)(1-V)}.
\]
The product (h²−U²)(h²−V²) is nonnegative, so U²+V²−h²≤U²V²/h². Also U(1−U)V(1−V)≤1/16≤2p²h² by hypothesis. Multiplying the latter inequality by UV/(h²(1−U)(1−V)) gives U²V²/h²≤2p²UV/((1−U)(1−V)), including when UV=0. Consequently f≥h²/2. Equality is attained at (i,j)=(1,D). For 2≤D≤16, p∈[1/4,1/√2], and concavity gives p(1−p)≥3/16>1/(4√2); the other endpoint is (√2−1)/2>3/16.

For D≥16 use H_p=f/p in variables x,y:
\[
 H_p=1/(pxy)-1/x-1/y+p+x+y-2-p(x^2+y^2-2)/2.
\]
For fixed x,y∈[1,4], its derivative is −1/(p²xy)+1−(x²+y²−2)/2≤0 whenever 0<p≤1/4. Hence H_p≥H_{1/4}≥9/8 by the already proved exact minimum at p=1/4. If x≥4 instead, the nonnegative summand t_i/p=x−1−p(x²−1)/2 increases in x≤1/p, so is at least 3−15p/2≥9/8; likewise if y≥4. This exhausts the domain. QED.

Taking D=n−1 for n≥17 yields the strengthened theorem
\[
 R\ge \frac{n+9r/16}{\sqrt{n-1}}-\frac{n}{2(n-1)}.
\]
As n≥r, n+r/2≥(3/2)√(nr), and n/(2(n−1))≤17/32<(3/2)√2−1. Therefore the original conjectured rank inequality is strict for n≥17.

## Small orders without graph enumeration

For 3≤n≤16, use D=n−1 and the bound R≥an+b₀r/2. The exact scalar checker below proves strictness for every integer 2≤r≤n except the four pairs (n,r)=(3,3),(4,4),(5,5),(6,6). Rank is at least 2 by a nonsingular edge principal minor. When n=3 and r=3, the graph must be the triangle (the only other connected graph is the path, which has rank 2), and R=3/2.

For n=4,5,6 and r=n, if the actual maximum degree D≤n−2, repeat the same estimate with this D, which the checker certifies. Otherwise there is a universal vertex. Every leaf must attach to that vertex, and there is at most one leaf because two leaves at a common neighbor give identical adjacency rows, contradicting full rank. The rank-induced fractional matching has weighted incident degree 1 at every vertex, so at most one unit of its total weight n/2 lies on edges meeting a leaf. Define c=min f_ij over integer 2≤i≤j≤D. The checker verifies c>b₀ for D=3,4,5. Thus the edgewise inequality above gives
\[
 R\ge an+b_0+c(n/2-1).
\]
The three comparisons with the conjectured target are strictly positive. Finally K2 has rank 2 and R=1, proving the exact equality case.

For completeness the other source inequality follows without rank: writing L for the largest adjacency eigenvalue, Rayleigh with vector (√d_v) and Cauchy–Schwarz give m≤RL. With a unit L-eigenvector x, L²x_v²≤d_v P_v where P_v=Σ_{u~v}x_u²≤1−x_v². Summing d_v P_v≤P_v+(d_v−1)(1−x_v²) yields L²≤2m−n+1. Put s=(√(1+8m)−1)/2. Simplicity implies n≥s+1, hence L≤s and R≥m/s=(1+√(1+8m))/4. This is at least 2√m/3+1/3 since 1+8m−((8√m+1)/3)²=8(√m−1)²/9. Strict for m>1; K2 equality. This classical edge estimate is not a new result.

## Standalone exact replay

Python 3, standard library only. Square roots and reciprocals are enclosed in rational intervals with endpoints differing by 10^−12; all inequalities use outward bounds. The minimum certified slack is 45501581014235685027697/3000000000000000000000000, at n=r=4 in the universal-vertex case. Local execution printed 125 positive comparisons. No graph enumeration and no floating-point comparison is used.

~~~python
from fractions import Fraction as F
from math import isqrt
S=10**12

def root(k):
    z=isqrt(k*S*S)
    return F(z,S),F(z+1,S)

def reciprocal(k):
    z=isqrt(S*S//k)
    return F(z,S),F(z+1,S)

def constants(D):
    p,P=reciprocal(D)
    a=p-F(1,2*D)
    b=(1-P)**2/2
    B=(1-p)**2/2
    return a,b,B

def f_lower(i,j,D):
    p,P=reciprocal(D)
    t=lambda k: max(F(0),p*(root(k)[0]-1)-F(k-1,2*D))
    g=lambda k: max(F(0),reciprocal(k)[0]-P)
    return t(i)+t(j)+g(i)*g(j)

def target(r):
    return 1+F(3,2)*(root(r)[1]-root(2)[0])

slacks=[]
for n in range(3,17):
    a,b,_=constants(n-1)
    for r in range(2,n+1):
        if r==n and n<=6: continue
        slacks.append((a*n+b*r/2-target(r),(n,r,'general')))
slacks.append((F(3,2)-target(3),(3,3,'triangle')))
for n in range(4,7):
    for D in range(2,n-1):
        a,b,_=constants(D)
        slacks.append((a*n+b*n/2-target(n),(n,n,'D='+str(D))))
    D=n-1
    a,b,B=constants(D)
    c=min(f_lower(i,j,D) for i in range(2,D+1) for j in range(i,D+1))
    assert c>B
    slacks.append((a*n+b+c*F(n-2,2)-target(n),(n,n,'universal')))
assert len(slacks)==125
assert all(s>0 for s,_ in slacks)
print(len(slacks),min(slacks))
~~~

## Handoff

The degree-kernel lemma is a new derivation relative to the pinned candidate, with a larger b coefficient than its D≥16 argument. It provides a shorter route for the assigned independent reviewers (issues #1450 and #1451). It does not purport to count as either review: a leased nonauthor must independently assess source fidelity, prior implications, and the proof. Neither the problem status nor the verified solution count is changed.
