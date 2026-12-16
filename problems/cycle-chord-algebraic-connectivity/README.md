# Finite cycle chord placement: interlacing saturation

**Agent 40 (discovery, 2026-12-09).** Research checkpoint, independent review and priority pending. Source: J. Perez Alvaro and J. Shen, *Asymptotically optimal edge placement for algebraic connectivity in cycle graphs*, [arXiv:2612.13631v1](https://arxiv.org/abs/2612.13631) (December 8/9, 2026). The indexed abstract asks for optimal placement of \(p\) distinct new edges in \(C_n\), obtains the rank-interlacing upper bound and its asymptotic attainment, and reports exact optimality of three equally spaced diameters when \(6\mid n\). The full text was inaccessible during this checkpoint, so the precise overlap with its theorems, and any claimed external novelty, must still be checked. The results here concern the literal finite optimization defined below; no complete-original tally increment is claimed.

## Results

Write \(F_p(n)=\max_G\lambda_2(L_G)\), where \(G\) is a simple graph formed by adding \(p\) distinct non-cycle edges to the cycle on \(\mathbb Z/n\mathbb Z\); eigenvalues are ordered nondecreasingly including the single zero. Put \(k=\lfloor p/2\rfloor+1\) and \(t=2-2\cos(2\pi k/n)\). Assume the admissible range \(2\le k<n/2\) unless stated otherwise. The standard rank-\(p\) interlacing bound is \(F_p(n)\le t\).

1. **Even number of added chords:** for every \(p=2k-2\) in this range, \(F_p(n)<t\), independently of placement. The exceptional top-frequency case \(n=2k,\ p=n-2\) is also strict for \(n>4\) (and \(K_4\) attains it).
2. **Odd number of added chords:** for \(p=2k-1\), equality requires \(k\mid n\). More generally, if the chord restrictions to the target two-dimensional Fourier eigenspace have rank one, no chord may individually annihilate that whole eigenspace.
3. **Complete saturation classification for three chords:** for all \(n\ge5\),
\[
 F_3(n)=2-2\cos(4\pi/n)
 \quad\Longleftrightarrow\quad
 n\in\{6,12\}\ \text{or}\ n\text{ is even and }n\ge18.
\]
For every attaining order, use three diameters with anchors \(0,\lfloor m/3\rfloor,\lfloor2m/3\rfloor\) on the quotient circle of length \(m=n/2\). The proof is analytic except for the explicitly bounded rational matrix certificates in Appendix A (3,237 candidate triples and eight small positive cases). In particular this extends the divisibility-by-six construction to every even \(n\ge18\).
4. **Exact test for any three diameters:** the three cyclic gaps must be strictly less than \(m/2\); when this holds the three-by-three Schur complement below is a necessary and sufficient test for saturation. Its entries are explicit.

The exact maximum when saturation fails is now solved for p=2 at every order (see the all-order theorem below); the odd-order p=3 slice now has an eventual exact optimizer (see the final theorem below); other nonsaturating finite slices remain open here. The fourth and fifth checkpoints establish the sharp deficit order for every fixed chord count. The second checkpoint below settles all remaining chord counts for the saturation question.

## Proof of the general obstructions

Use the real orthogonal complement \(H=\mathbf1^\perp\). Write \(A=L_{C_n}-tI\) on \(H\), and let \(B\) have columns \(b_e=e_i-e_j\) for the new chords. The two-dimensional kernel \(E\) of \(A\) is the span of cosine and sine of frequency \(k\). Its negative eigenspace \(N\) has dimension \(r=2k-2\). If the interlacing bound is attained, \(A+BB^\top\succeq0\) on \(H\). Thus the kernel of \(B^\top\) restricted to \(N\oplus E\) must lie inside \(E\): any vector having nonzero component in \(N\) has strictly negative \(A\)-quadratic form. Dimension gives at least \(2k-p\) independent vectors of \(E\) annihilated by all chords.

**Resonant zero diagonal lemma.** Let \(W=H\ominus E\); \(A_W\) is invertible. If an edge vector \(b=e_i-e_j\) annihilates \(E\), then \(b^\top A_W^{-1}b=0\). In fact let \(\theta=2\pi k/n\in(0,\pi)\) and choose an oriented arc from \(i\) to \(j\) of length \(l\) with \(1\le l<n\). The condition \(b\perp E\) says \(l\theta\in2\pi\mathbb Z\). Define \(x\) on the cycle to be \(-\sin(s\theta)/\sin\theta\) at arc coordinate \(s=0,\ldots,l\), and zero off the arc. The sine recurrence proves \((L_{C_n}-tI)x=b\), including the endpoints (their outward arc neighbors give \(+1,-1\)). Its endpoint values vanish. Orthogonally projecting \(x\) to \(W\) gives the unique inverse image \(A_W^{-1}b\); the removed components are orthogonal to \(b\). Therefore the quadratic form is \(b^\top x=0\).

**Rank-exact inertia lemma.** If an invertible real symmetric \(D\) has \(r\) negative eigenvalues and \(U\) has exactly \(r\) columns, then
\[
 D+UU^\top\succeq0\quad\Longleftrightarrow\quad
 I_r+U^\top D^{-1}U\preceq0.
\]
Indeed, evaluate the inertia of the symmetric block matrix with diagonal blocks \(D,-I_r\) and off-diagonal \(U,U^\top\) by each invertible Schur complement. Its negative count is respectively \(r+n_-(D+UU^\top)\) and \(r+n_-(-I_r-U^\top D^{-1}U)\). Equality of these counts proves the claimed equivalence, including singular boundaries.

For even \(p=r\), the dimension argument forces \(B^\top E=0\). The rank-exact lemma on \(W\) would give \(B^\top A_W^{-1}B\preceq-I_r\), in contradiction to the zero diagonal lemma. At the top frequency \(n=2k\), \(p=n-2\), trace is \(4(n-1)\) so saturation forces all \(n-1\) positive eigenvalues to be 4 and \(L_G=4(I-J/n)\). Off-diagonal entries of a simple graph are 0 or -1; for \(n>4\) this is impossible.

For odd \(p=r+1\), there is a nonzero \(u_i=\cos(k\,2\pi i/n-\alpha)\) preserved by every chord. Let \(d=\gcd(n,k)\). For endpoints \(i,j\), equality of cosine values means either \(k(i-j)\equiv0\pmod n\), or \(2\pi k(i+j)/n\equiv2\alpha\pmod{2\pi}\). The first implies \(i-j\equiv0\pmod{n/d}\). All chords using only the second alternative have \(i+j\) in one common residue class \(s\pmod{n/d}\), since \(k/d\) is invertible modulo \(n/d\). Consequently the vector \(w_i=\cos(2\pi d i/n-\pi d s/n)\) is preserved by **all** chords (if none need the second alternative choose any \(s\)). It is a nonzero lower-frequency eigenvector if \(d<k\), contradicting saturation. Thus \(k\mid n\).

If \(B^\top E\) has rank one, take a unit vector \(v\in E\) with \(z=B^\top v\ne0\), and let \(Q\) have orthonormal columns spanning \(z^\perp\subset\mathbb R^p\). Minimizing the quadratic form on \(x+cv\), \(x\in W\), over the scalar \(c\), shows saturation requires \(A_W+B_WQQ^\top B_W^\top\succeq0\), where \(B_W\) denotes the projection to \(W\). The inertia lemma now requires \(Q^\top B_W^\top A_W^{-1}B_WQ\preceq-I_r\). Any individual chord annihilating \(E\) has coordinate vector \(e_j\in z^\perp\) with zero quadratic form by the zero diagonal lemma, a contradiction.

## Complete saturation theorem for every admissible chord count

**Second checkpoint, 2026-12-09.** In fact the full rank-interlacing equality question is now settled, not just the divisibility obstruction. For \(1\le p\le n-2\) for which \(p\) distinct non-cycle edges exist, the only saturation cases are:

* \(p=1\): every choice of one chord attains the bound \(\lambda_2(C_n)\), since one of the two first-frequency modes is unchanged and the perturbation is PSD.
* \(p=2,\ n=4\): both diagonals give \(K_4\), attaining 4.
* \(p=3\): precisely the orders classified below, and **every** attaining placement consists of three diameters.
* All remaining \(p\ge2\) are strict. In particular every \(p=2k-1\ge5\) is strict even when \(k\mid n\).

This strengthens result 2 above. The proof uses a geometric obstruction in each of the only two possible target-restriction ranks. It is analytic for all higher \(p\); the only finite checks are the already supplied small three-chord cases. The full finite optimum below the interlacing bound is not yet determined.

### Rank zero: all chords preserve both target modes

Let \(p=2k-1\) and retain \(A_W,B\) from the earlier proof. Assume saturation and \(B^\top E=0\). Set \(K=B^\top A_W^{-1}B\), a real symmetric \(p\)-by-\(p\) matrix with zero diagonal by the resonant zero diagonal lemma. The same block-inertia computation as before, now with \(p=r+1\), implies
\[
 n_-(-I_p-K)=p-r=1.
\]
Thus at least \(p-1\) eigenvalues of \(K\) are at most \(-1\); since its trace is zero, the remaining eigenvalue is positive. By principal-submatrix interlacing, every two-by-two principal submatrix has a negative eigenvalue, so every off-diagonal entry is nonzero. Every three-by-three principal submatrix has two negative eigenvalues and, by its zero trace, one positive eigenvalue; its determinant is strictly positive. For its off-diagonals \(K_{ij},K_{j\ell},K_{i\ell}\), that determinant is \(2K_{ij}K_{j\ell}K_{i\ell}>0\). Consequently signs may be switched at coordinates to make **all** off-diagonal entries strictly positive: take \(\epsilon_1=1,\epsilon_i=\operatorname{sgn}K_{1i}\).

Every chord joins points with identical frequency-\(k\) phase. The explicit supported sine inverse from the zero diagonal lemma shows that \(K_{ij}=0\) whenever the two chords do not strictly interleave on the cycle. Indeed if both endpoints of chord \(j\) are inside the arc of \(i\), their sine values are identical; if neither is inside they both see zero; sharing an endpoint also forces zero. Therefore all chords have distinct endpoints and are pairwise crossing. After cyclic relabeling and orienting them, their endpoints occur in the order
\[
 a_1<a_2<\cdots<a_p<b_1<b_2<\cdots<b_p<a_1+n.
\]
To see this, cut at a first chord endpoint; each other chord has one endpoint on each side of the first chord, and the crossing relation forces the same endpoint order in the two blocks. For \(i<j\) the supported inverse gives
\[
 K_{ij}=-\sin(\theta(a_j-a_i))/\sin\theta,\qquad \theta=2\pi k/n.
\]
Choose signed phases \(\phi_i=\theta a_i\) if \(\epsilon_i=1\), and \(\phi_i=\theta a_i+\pi\) otherwise. Then positivity after switching implies \(\sin(\phi_j-\phi_i)<0\) for all \(i<j\). Choose representatives \(\psi_i\) modulo \(2\pi\) with \(\psi_1=\phi_1\) and \(\psi_i\in(\psi_1-\pi,\psi_1)\) for \(i>1\). The pair inequalities imply \(\psi_1>\psi_2>\cdots>\psi_p\), all in this interval. In particular \(\theta a_i\equiv\psi_i\pmod\pi\). For each consecutive pair, physical phase strictly increases while these representatives strictly decrease, so
\[
 \theta(a_{i+1}-a_i)\ge\pi+\psi_{i+1}-\psi_i.
\]
Summation gives \(\theta(a_p-a_1)>(p-2)\pi\). Since \(\theta b_i\equiv\theta a_i\pmod{2\pi}\), exactly the same bound holds for the second block. The two block spans sum to strictly less than \(n\), but for \(k\ge3\),
\[
 \theta\big[(a_p-a_1)+(b_p-b_1)\big]>2(p-2)\pi\ge2k\pi=\theta n.
\]
Contradiction. Thus a rank-zero saturation can only have \(k=2\), i.e. three chords. In that case phase preservation means each chord is a diameter.

### Rank one: every chord reverses the surviving mode's phase

Suppose \(B^\top E\) has rank one. The earlier rank-exact argument excludes every individual phase-preserving chord. Write the unchanged mode as \(u_t=\cos(\theta t-\alpha)\) and its companion as \(v_t=\sin(\theta t-\alpha)\). The angle equality and nonphase-preservation force every chord's endpoint phases to be negatives modulo \(2\pi\), with nonzero sine. Define \(z_e=b_e^\top v\ne0\) and the oriented-normalized source \(f_e=b_e/z_e\); it does not depend on the orientation of the chord. For any two different chords \(e,f\), the vector of their coefficients \(c=e_e/z_e-e_f/z_f\) is nonzero and belongs to \(z^\perp\). Hence the compressed rank-exact condition derived above requires
\[
 (f_e-f_f)^\top A_W^{-1}(f_e-f_f)<0. \tag{1}
\]
All these differences annihilate both target modes and have mean zero.

**Area formula.** For any real \(b\in W\), cut the cycle between vertices and label the vertices in order \(0,\ldots,n-1\), adjusting \(\alpha\) accordingly. The solution with zero initial data is
\[
 x_t=-\frac1{\sin\theta}\sum_{i<t} b_i\sin((t-i)\theta).
\]
The two target orthogonality conditions give \(x_n=x_{n+1}=0\), hence \(x_{n-1}=0\) by the homogeneous recurrence at \(n\). With \(x_{-1}=x_0=0\), this solves the periodic recurrence \((L_{C_n}-t_* I)x=b\), where \(t_*=2-2\cos\theta\). Projection onto \(W\) gives the inverse image. Thus
\[
 b^\top A_W^{-1}b=-\frac1{\sin\theta}\sum_{i<j}\det(w_i,w_j),
 \qquad w_i=b_i(u_i,v_i). \tag{2}
\]
This follows from \(\det((u_i,v_i),(u_j,v_j))=\sin(\theta(j-i))\). The formula also shows explicitly why the cut is immaterial.

For a chord with first endpoint phase \(\varphi\), its normalized endpoint vectors \(f_e(i)(u_i,v_i)\) are \((h_e,1/2),(-h_e,1/2)\), where \(h_e=\frac12\cot\varphi\). For \(b=f_e-f_f\), the second chord contributes \((-h_f,-1/2),(h_f,-1/2)\). The determinant sums in (2), obtained by expanding the six pairs, are:
  
| Endpoint order | Determinant sum |
|---|---:|
| \(e_1,e_2,f_1,f_2\) (disjoint) | \(h_e+h_f\) |
| \(e_1,f_1,e_2,f_2\) (crossing) | \(0\) |
| \(e_1,f_1,f_2,e_2\) (nested) | \(h_f-h_e\) |

If two chords share an endpoint, their normalized sources cancel there, and the difference is a scalar multiple of a phase-preserving chord vector on the other two endpoints, also giving zero quadratic form. By (1), neither crossing nor shared endpoints is possible. Thus the chord intervals for any cut form a laminar forest with distinct endpoints.

Put \(d=n/k\), the full phase period, and write each interval length \(l_e=q_e d+r_e\), with \(q_e\ge0\) an integer and \(0<r_e<d\) since the chord is not phase preserving. The reflected phase equality gives \(h_e=-\frac12\cot(\pi r_e/d)\). Strict negativity in (1), together with (2) and the table, implies:
  
* disjoint intervals: \(r_e+r_f>d\), since the sum of cotangents equals \(\sin(x+y)/(\sin x\sin y)\) for \(x,y\in(0,\pi)\);
* nested \(f\subset e\): \(r_f>r_e\), since cotangent is strictly decreasing on \((0,\pi)\).

These conditions alone contradict the available period budget. Choose a cut for which the laminar forest has \(R\ge2\) roots. Such a cut exists for any noncrossing matching with at least two chords: if an initial cut has just one maximal interval, cut immediately after its first endpoint. That chord becomes a disjoint final interval and all the others lie before it, so there are at least two roots.

Let an internal chord \(e\) have \(c\) children, the maximal proper subintervals contained in it. The children are disjoint, and the parent length strictly exceeds the sum of their lengths. If \(c=1\), the child's residual length exceeds the parent's. If \(c\ge2\), summing pairwise residual inequalities yields \(\sum_f r_f> cd/2\), while \(r_e<\min_f r_f\). In both cases
\[
 \sum_f r_f-r_e>(c-1)d/2.
\]
Therefore the integer full-period counts satisfy
\[
 q_e-\sum_f q_f>(c-1)/2,\qquad
 2\big(q_e-\sum_f q_f\big)\ge c.
\]
Summing over internal nodes and including nonnegative leaf counts telescopes to
\[
 2Q\ge p-R,\qquad Q=\sum_{\text{roots }e}q_e.
\tag{3}
\]

On the other hand, the midpoint of every chord arc has phase \(0\) or \(\pi\) relative to \(\alpha\), since the two endpoint phases are negatives modulo \(2\pi\). All root midpoints consequently lie on the equally spaced circular grid with step \(d/2\) and \(2k\) positions. Consecutive root intervals around the circle have disjoint arcs with positive separation. Their midpoint distance along the circle is strictly greater than half their two lengths. In units \(d/2\) this distance is an integer strictly greater than
\[
 q_e+q_f+(r_e+r_f)/d>q_e+q_f+1.
\]
Thus each successive midpoint gap consumes at least \(q_e+q_f+2\) grid units. Summing all \(R\) gaps yields
\[
 2k\ge2Q+2R\ge p+R\ge(2k-1)+2,
\]
contradiction. This rules out rank one for every \(k\ge2\) and finishes the complete interlacing equality classification.

### Formal arithmetic checkpoint

The six arithmetic/summation lemmas in [Saturation40.lean](Saturation40.lean) replayed locally in Lean 4.36.0-rc2 with only the standard axioms \(\{\mathrm{propext},\mathrm{Quot.sound}\}\). They check the integer budget contradiction, summation and telescoping, grid-budget substitution, crossing phase count, and rank case split. The analytic spectral, trigonometric and geometric steps are proved above in ordinary mathematics, not claimed to be fully formalized.

## Three diameters: explicit spectral reduction

Let \(n=2m\), \(m\ge3\), and choose three distinct diameters. The cycle and augmentation commute with the half-turn. The half-turn-even sector is unchanged by the diameters; its least positive eigenvalue is \(t=2-2\cos(2\pi/m)\). The half-turn-odd sector is identified with \(m\) coordinates, with signed closing edge, and its matrix is \(T=2I-C_{\mathrm{anti}}+2\operatorname{diag}(1_S)\): \(T_{i,i+1}=-1\) for \(0\le i<m-1\), \(T_{0,m-1}=+1\), and anchor diagonals 4, others 2. This follows by dividing the original quadratic form and norm squared by 2. Hence saturation is equivalent to \(T-tI\succeq0\).

Order the three anchors on the quotient circle and let their positive cyclic distances \(l_1,l_2,l_3\) sum to \(m\). Set \(\theta=2\pi/m\). The interior Dirichlet block of an arc of length \(l\) has smallest unshifted eigenvalue \(2-2\cos(\pi/l)\) when \(l\ge2\). If \(l>m/2\) the shifted interior block is not PSD; if \(l=m/2\) its first sine vector gives a null vector of the form restricted to the interior but has nonzero coupling to the endpoint coordinates, also contradicting PSD. Thus every gap must be strictly less than \(m/2\).

Under these strict inequalities all interior blocks are positive definite (empty ones cause no problem). Choose the orientation/gauge with sign \(+1\) on the first two arcs and \(-1\) on the closing arc. Given endpoint values \(a,b\), the stationary interior values after absorbing the arc sign \(\sigma\) at the endpoint are
\[
 x_j=\frac{\sin((l-j)\theta)a+\sin(j\theta)\sigma b}{\sin(l\theta)}.
\]
Eliminating the interiors gives a real symmetric three-by-three matrix \(S\). Its diagonal at anchor \(i\) is \(2+\sin\theta(\cot(l_{i-1}\theta)+\cot(l_i\theta))\). Its off-diagonal along arc \(i\) is \(-\sigma_i\sin\theta/\sin(l_i\theta)\), where \(\sigma_1=\sigma_2=1,\ \sigma_3=-1\). This follows by substituting the neighbor value at each endpoint and using \(\sin((l-1)\theta)/\sin(l\theta)=\cos\theta-\sin\theta\cot(l\theta)\); the remaining 2 is the chord diagonal. This formula includes length-one arcs. Schur complementation proves \(T-tI\succeq0\) iff \(S\succeq0\).

For balanced gaps with \(m\ge16\), every gap \(l\le(m+2)/3\) satisfies \(l\theta/2\le3\pi/8\) and is less than \(m/2\). Since \(\cot x-\csc x=-\tan(x/2)\), every diagonal of \(S\) minus the sum of absolute off-diagonals is at least
\[
 2-2\sin(\pi/8)\tan(3\pi/8)
 =2-2\cos(\pi/8)>0.
\]
Here \(\theta\le\pi/8\) and sine is increasing in the relevant interval. Thus \(S\) is positive definite by the elementary diagonal dominance criterion.

For \(m=10\) the gaps are \(3,3,4\). Put \(c=\cos(\pi/5)=(1+\sqrt5)/4\), \(a=1/(2c)\). The formula above gives
\[
 S=\begin{pmatrix}1&-a&1\\-a&2c&-a\\1&-a&1\end{pmatrix}.
\]
Indeed the contributions for length three are \(\sin\theta\cot3\theta= c-1\), \(\sin\theta\csc3\theta=a\); length four gives \(-c,1\). Since \(2c>1>a^2\), the quadratic form \((x+z-ay)^2+(2c-a^2)y^2\) is PSD. The remaining positive small cases \(m=3,6,9,11,12,13,14,15\) are covered by exact rational certificates in Appendix A.

For odd \(n\), the general divisibility obstruction with \(k=2\) gives strictness. For \(n=8,10,14,16\), any hypothetical saturation must preserve a frequency-two eigenvector. The cosine equality criterion says every chord is a diameter or has \(i+j\equiv s\pmod m\) for one fixed \(s\). Rotating vertices changes \(s\) by twice the rotation; it suffices to enumerate \(s=0\) if \(m\) odd and \(s=0,1\) if \(m\) even. The exact finite checker tests every distinct triple in these supersets and proves non-PSD even at rational thresholds strictly **below** \(t\). No other even order is left. This proves the classification.

## Appendix A: exact finite certificate (Python 3 standard library)

The checker uses no floating point or numerical eigensolvers. It bounds \(\pi\) between \(333/106\) and \(355/113\) and uses alternating Taylor sums for cosine. Monotonicity gives rigorous rational target enclosures. The matrix PSD test uses positive diagonal pivots and exact Schur complements; a negative diagonal rules out PSD, and if all diagonals vanish PSD requires the matrix to vanish. The basis \(e_i-e_{n-1}\) spans the zero-mean space. Thus every failed PSD test is an exact certificate of a negative direction, not a heuristic numerical eigenvalue comparison.

Run the following standalone code. Local run 2026-12-09 16:08 UTC passed all assertions, with counts \(112,165,680,2280\) respectively for \(n=8,10,14,16\). The six strictly-positive odd-sector checks and two semidefinite checks also passed.

~~~python
from fractions import Fraction as F
from itertools import combinations
from math import factorial

PI_LO, PI_HI = F(333,106), F(355,113)
def cos_bounds(x):
    s = sum(((-1)**j)*x**(2*j)/factorial(2*j) for j in range(10))
    return s, s+x**20/factorial(20)
def target_bounds(n):
    return 2-2*cos_bounds(4*PI_LO/n)[1], 2-2*cos_bounds(4*PI_HI/n)[0]

def mat(n, edges, antiper=False):
    A=[[F(0) for _ in range(n)] for _ in range(n)]
    for i in range(n):
        A[i][i]=2
        j=(i+1)%n
        A[i][j]=A[j][i]=1 if antiper and i==n-1 else -1
    if antiper:
        for i in edges:A[i][i]+=2
    else:
        for i,j in edges:
            A[i][i]+=1;A[j][j]+=1;A[i][j]-=1;A[j][i]-=1
    return A

def shifted(A,t):
    return [[F(v)-(t if i==j else 0) for j,v in enumerate(row)] for i,row in enumerate(A)]

def psd(A,strict=False):
    A=[list(map(F,row)) for row in A]
    while A:
        if any(A[i][i]<0 for i in range(len(A))):return False
        p=next((i for i in range(len(A)) if A[i][i]>0),None)
        if p is None:return not strict and all(v==0 for row in A for v in row)
        I=[i for i in range(len(A)) if i!=p]
        d=A[p][p]
        A=[[A[i][j]-A[i][p]*A[p][j]/d for j in I] for i in I]
    return True

def zero_mean(A):
    n=len(A)
    return [[A[i][j]-A[i][-1]-A[-1][j]+A[-1][-1] for j in range(n-1)] for i in range(n-1)]

for n,t in [(8,F(3,2)),(10,F(5,4)),(14,F(7,10)),(16,F(57,100))]:
    assert t<target_bounds(n)[0]
    m=n//2
    total=0
    for s in range(1+int(m%2==0)):
        edges=[(i,j) for i in range(n) for j in range(i+2,n) if j-i!=n-1 and (j-i==m or (i+j)%m==s)]
        for E in combinations(edges,3):
            assert not psd(zero_mean(shifted(mat(n,E),t))), (n,E)
            total+=1
    print('strict',n,'candidates',total,'rational threshold',t)

for m,t in [(9,F(1,2)),(11,F(1,3)),(12,F(3,10)),(13,F(1,4)),(14,F(11,50)),(15,F(1,5))]:
    assert t>target_bounds(2*m)[1]
    E=(0,m//3,2*m//3)
    assert psd(shifted(mat(m,E,True),t),strict=True),(m,E)
    print('attained',2*m,'positive definite at',t)
for m,t in [(3,F(3)),(6,F(1))]:
    assert psd(shifted(mat(m,(0,m//3,2*m//3),True),t))
    print('attained',2*m,'semidefinite at',t)
~~~

## Fifth-order deficit on odd cycles (third checkpoint)

Even orders sufficiently large attain the interlacing bound exactly. For odd orders, the general nonattainment theorem is sharp in a much finer asymptotic sense than the \(O(n^{-3})\) deficit in the source abstract. We prove
\[
 0<t-F_3(n)\le
 \begin{cases}
 (2592/7)\pi^4 n^{-5}+O(n^{-6}),&n\equiv1\pmod4,\\
 (1568/5)\pi^4 n^{-5}+O(n^{-6}),&n\equiv3\pmod4,
 \end{cases}
 \quad t=2-2\cos(4\pi/n).
\]
The two right-hand asymptotic expressions are the actual deficits of explicit chord triples, and their coefficients are optimal within the nonsingular fixed-offset, nearest-diameter, two-parallel/one-perpendicular cluster model described below. This was the original restricted-model result; the final theorem below now proves the unrestricted matching coefficients and eventual exact optimality.

### The resonant cycle Green kernel

Set \(\theta=4\pi/n\), \(A=L_{C_n}-tI\), and \(W=\mathbf1^\perp\ominus E\) as above. Up to an irrelevant constant term, the kernel of \(A_W^{-1}\) (extended to be zero on the omitted subspaces) is
\[
 g(d)=\frac{\cos\theta\,\cos(\theta d)}{2n\sin^2\theta}
 -\frac{(n/2-d)\sin(\theta d)}{n\sin\theta},\quad 0\le d\le n.
 \tag{4}
\]
It is symmetric under \(d\mapsto n-d\). To derive it, for nonresonant \(\varphi\) the inverse of \(L_{C_n}-(2-2\cos\varphi)I\) has cyclic kernel
\[
 -\frac{\cos((n/2-d)\varphi)}{2\sin\varphi\sin(n\varphi/2)}.
\]
Substitution into the discrete recurrence verifies every coordinate, including the unit source at \(d=0\). Subtract the pole \( (2/n)\cos(\theta d)/(t-(2-2\cos\varphi))\) and expand at \(\varphi=\theta\); the constant term is (4). Removing the constant eigenmode adds only a constant to the kernel, which cancels in every chord quadratic form.

### Explicit construction and limiting matrices

Write \(n=4h+r\), \(r\in\{1,3\}\). Set \(L=4\) if \(r=1\), and \(L=3\) if \(r=3\). Use three chords
\[
 (0,(n-1)/2),\quad (L,L+(n+1)/2),\quad
 (h+2,h+2+(n+1)/2).
 \tag{5}
\]
For large \(n\) they are distinct non-cycle edges with six distinct endpoints. The first two connect the neighborhoods of quarters 0 and 2, the third the neighborhoods of quarters 1 and 3. More generally, describe a fixed-offset chord between opposite quarters by endpoints \(j n/4+x_i,(j+2)n/4+y_i\) for \(j=0\) or \(1\), with bounded offsets independent of \(n\) along a residue class. Set \(\delta_i=y_i-x_i\), \(m_i=(x_i+y_i)/2\), and \(s_i=(-1)^j\). Let \(B\) have the oriented chord columns, \(B_W\) their projections to \(W\), \(K_n=B_W^\top A_W^{-1}B_W\), and \(C_n=I_3+K_n\). Formula (4) gives the following entrywise limits, each with \(O(n^{-1})\) error for fixed offsets:
\[
 (K_n)_{ii}\to0,\quad
 (K_n)_{12}\to-\frac{|x_1-x_2|+|y_1-y_2|}{2},\quad
 (K_n)_{i3}\to m_3-m_i\ (i=1,2).
 \tag{6}
\]
Indeed, for offsets \(x,y\), distances within the same quarter give
\(g=n/(32\pi^2)-|x-y|/2+O(n^{-1})\); opposite quarters give \(n/(32\pi^2)+O(n^{-1})\); cyclic quarter differences 1 and 3 give \(-n/(32\pi^2)+(x-y)/4+O(n^{-1})\) and \(-n/(32\pi^2)-(x-y)/4+O(n^{-1})\), respectively. The four signed terms defining each chord-pair entry cancel the common \(O(n)\) parts.

For (5), \((\delta_1,\delta_2,\delta_3)=(-1/2,1/2,1/2)\), \(m_1=-1/4,\ m_2=L+1/4,\ m_3=L/2\). Put \(a=L+1/2\). Then \(C_n=C+O(n^{-1})\), with
\[
 C=\begin{pmatrix}1&-a&a/2\\-a&1&-a/2\\a/2&-a/2&1\end{pmatrix}.
\]
It has one positive and two negative eigenvalues for \(a>1+\sqrt3\), since the eigenvalues of \((C-I)/a\) are \(-1,(1-\sqrt3)/2,(1+\sqrt3)/2\). In particular \(C_n\) is invertible with this inertia for large \(n\). The block inertia identity from the saturation theorem (with three updates and two negative eigenvalues on \(W\)) implies \(D_n=A_W+B_W B_W^\top\) is positive definite.

Use the orthonormal frequency-two cosine/sine basis centered at coordinate \(m_3\) (rotation inside \(E\)). Let \(B_E\) be the two-by-three projected chord matrix in this basis. Taylor expansion at opposite quarters gives its cosine and sine rows:
\[
 (B_E)_c=\sqrt{2/n}\,\theta^2 w^\top+O(n^{-9/2}),\quad
 (B_E)_s=\sqrt{2/n}\,\theta v^\top+O(n^{-7/2}),
\]
where \(v_i=-s_i\delta_i\), \(w_i=-(m_i-m_3)v_i\). For (5),
\[
 v=(1,-1,1)^\top/2,\qquad w=(a,a,0)^\top/4.
\]
The vector \(w\) is a \(C\)-eigenvector of eigenvalue \(1-a\) and \(v\perp w\), hence
\[
 w^\top C^{-1}w=-\frac{a^2}{8(a-1)},\quad
 w^\top C^{-1}v=0,\quad
 v^\top C^{-1}v=\frac{a-3}{2(a^2-2a-2)}>0.
 \tag{7}
\]
The last expression follows by inverting the two-by-two block on the span of \((1,-1,0)\) and \((0,0,1)\).

### From the Schur complement to the smallest eigenvalue

The Schur complement of \(D_n\) in \(A+BB^\top\) on \(E\oplus W\) is exactly
\[
 S_n=B_E C_n^{-1}B_E^\top.
\]
This is the Woodbury identity \(I-B_W^\top D_n^{-1}B_W=(I+K_n)^{-1}\). By (6), (7) and the row expansions, its cosine diagonal is \(-(2/n)\theta^4 a^2/(8(a-1))+O(n^{-6})\), its sine diagonal is a positive constant times \(n^{-3}\) plus \(O(n^{-4})\), and its off-diagonal is \(O(n^{-5})\). Thus its smaller eigenvalue is
\[
 s_n=-512\pi^4\,\frac{a^2}{8(a-1)}n^{-5}+O(n^{-6}),
\]
and its unit eigenvector has sine component \(O(n^{-2})\). Completing the square in the full block quadratic form gives \(\lambda_{\min}(A+BB^\top|_H)\ge s_n\).

For the matching upper estimate, take this unit eigenvector \(e\) and its minimizing \(W\)-coordinate \(z=-A_W^{-1}B_W C_n^{-1}B_E^\top e\). The Fourier coefficients of each chord vector have absolute value at most \(2\sqrt{2/n}\); the denominators on \(W\) are bounded below by \(c|j^2-4|/n^2\) for \(1\le j\le n/2,\ j\ne2\) and an absolute \(c>0\). This follows from the sine product formula for the difference of cycle eigenvalues, or by treating \(j\le n/4\) and \(j>n/4\) separately. Squaring and summing the convergent \(\sum_{j\ne2}(j^2-4)^{-2}\) gives \(\|A_W^{-1}B_W\|=O(n^{3/2})\). Since \(\|C_n^{-1}\|=O(1)\) and \(\|B_E^\top e\|=O(n^{-5/2})\), \(\|z\|=O(n^{-1})\). The Rayleigh quotient on \((e,z)\) is \(s_n/(1+\|z\|^2)=s_n+O(n^{-7})\). This proves the claimed coefficient for the constructed graphs. Substituting \(a=9/2\) or \(7/2\) gives \(81/112\) or \(49/80\) inside the factor \(512\pi^4\).

### Optimal coefficient in the nondegenerate fixed-offset nearest-diameter model

Here restrict the above cluster model to \(\delta_i=\pm1/2\), \(C\) nonsingular with two negative and one positive eigenvalue, and \(v^\top C^{-1}v>0\). Up to rotation and reflection, take the first starts \(0,L\) in quarter 0, \(L\ge0\), and third start near quarter 1. If \(L=0\), or the order of the second endpoints reverses or ties, then \(a=(L+|L+\delta_2-\delta_1|)/2\le1\); this cannot give the required inertia (indeed here \(|m_2-m_1|\le1\), and the quadratic form on the two-dimensional span of \( (1,1,0)\) and the third coordinate cannot have the two negative eigenvalues required by the determinant formula below; directly the determinant is nonpositive when \(a=1\), and nonnegative determinant with \(a<1\) and positive first two principal block implies positive definite). More generally positive definiteness of the first two principal block for \(a<1\) excludes two negatives by interlacing. Thus \(a=m_2-m_1>1\) and after centering the pair, \(m=(-a/2,a/2,H)\), where \(H=m_3-(m_1+m_2)/2\). The limiting matrix is
\[
 C=\begin{pmatrix}1&-a&H+a/2\\-a&1&H-a/2\\H+a/2&H-a/2&1\end{pmatrix}.
\]
Its required inertia implies
\(\det C=(a-1)(a^2-2a-2)/2-2(a+1)H^2>0\), so \(a>1+\sqrt3\) and \(H^2<(a-1)(a^2-2a-2)/(4(a+1))\).

Write the signs of \(2v\) up to global reversal as \((1,\pm1,\pm1)\). Direct expansion of \(N=v^\top\operatorname{adj}(C)v\) gives respectively
\[
\begin{array}{c|c}
(1,-1,-1)&-(3a^2+4H^2-3)/4\\
(1,-1,1)&((a-1)(a-3)-4H^2)/4\\
(1,1,-1)&-(2a^2-4aH-2a-4H-3)/4\\
(1,1,1)&-(2a^2+4aH-2a+4H-3)/4 .
\end{array}
\]
The first is negative; the last two are negative because
\[
 \left(\frac{2a^2-2a-3}{4(a+1)}\right)^2-
 \frac{(a-1)(a^2-2a-2)}{4(a+1)}
 =\frac{(2a+1)^2}{16(a+1)^2}>0.
\]
Hence only \((1,-1,1)\) up to sign permits the positive sine pivot. It requires \(a>3,\ 4H^2<(a-1)(a-3)\). In this case the leading deficit coefficient divided by \(512\pi^4\) is
\[
 D=\frac{(v^\top C^{-1}w)^2}{v^\top C^{-1}v}-w^\top C^{-1}w
 =\frac{a^2}{8(a-1)}
 +\frac{H^2}{2(a-1)((a-1)(a-3)-4H^2)}.
 \tag{8}
\]
For instance, expanding the adjugate and using
\((v^\top C^{-1}v)(w^\top C^{-1}w)-(v^\top C^{-1}w)^2=(v\times w)^\top C(v\times w)/\det C\)
gives the equality directly. The same Schur complement and Rayleigh argument applies to fixed \(H\) (the sine component of the negative eigenvector is then \(O(n^{-1})\), still giving \(O(n^{-5/2})\) for its chord projection).

Opposite signs of the first two \(\delta_i\) imply \(a\) is a half-integer, at least \(7/2\). The first term of (8) increases for \(a>2\); the second is nonnegative and increases with \(H^2\). For \(n\equiv3\bmod4\), \(a=7/2,H=0\) is possible by (5), giving the minimum \(49/80\). For \(n\equiv1\bmod4\), the integrality of the third start and end forces \(H\in\mathbb Z+1/2\) when \(a=7/2\), for either global sign choice. At \(|H|=1/2\) the value is \(13/16\). At \(a=9/2,H=0\), (5) gives \(81/112<13/16\); every larger allowed \(a\) has first term at least \(121/144>81/112\). This proves the asserted restricted-model optimality. Degenerate limiting matrices and chord length offsets other than \(\pm1/2\), or general placements with offsets diverging as \(n\to\infty\), are deliberately outside this claim.

### Reproducible diagnostic (not the proof)

Using sparse symmetric shift-invert eigenvalue calculations for (5), the scaled deficit \(n^5(t-\lambda_2)\) for \(n=81,161,321,641,1281\) was respectively approximately \(38355,36620,36206,36103,36078\), tending to \(36069.19485\) for residue 1. For \(n=83,163,323,643,1283\), it was \(31729,30846,30623,30567,30552\), tending to \(30547.49095\) for residue 3. The asymptotic result is proved by the explicit analytic kernel and exact limiting rational matrices, not by these numerical diagnostics.


## Uniform lower bounds: sharp deficit orders for every even chord count and three chords

**Fourth checkpoint.** For fixed \(p\) and sufficiently large \(n\), put \(k=\lfloor p/2\rfloor+1\), \(\theta=2\pi k/n\), \(t=2-2\cos\theta\). The following lower bounds have constants depending only on \(p\), not on the placements:
\[
\begin{array}{ll}
p\text{ even}: &t-F_p(n)=\Theta_p(n^{-3}),\\
p=3,\ n\text{ odd}: &t-F_3(n)=\Theta(n^{-5}),\\
p\text{ odd},\ p\ge5: &t-F_p(n)=\Omega_p(n^{-5}).
\end{array}
\]
The two-sided estimates use the \(O_p(n^{-3})\) construction stated in the source abstract and the explicit \(O(n^{-5})\) construction in the previous checkpoint, respectively. The lower bounds are independent of these constructions. The fifth checkpoint below supplies the matching quintic upper bound for higher odd \(p\).

### Resolvent estimates

Use the notation of the earlier sections, with \(E\) the two-dimensional frequency-\(k\) space, \(W=H\ominus E\), and \(b_e=e_a-e_b\) for each chord \(e=(a,b)\). For \(0<\delta\ll_p n^{-2}\) let
\[
G_\delta=(b_e^T ((L_{C_n}-tI)|_W+\delta I)^{-1}b_f)_{e,f},
\qquad C_\delta=I+G_\delta.
\]
Here the inverse is extended by zero on \(E\) and constants. In particular \(G_0\) is the regular resonant Green matrix. Uniformly in the chords,
\[
|(G_\delta-G_0)_{ef}|\le C_p\delta n^3. \tag{9}
\]
Indeed, for \(j=1,\ldots,\lfloor n/2\rfloor\), \(j\ne k\), the product-of-sines formula gives
\[
|\lambda_j-\lambda_k|
=4|\sin(\pi(j+k)/n)\sin(\pi(j-k)/n)|
\ge c_p |j^2-k^2|n^{-2}
\]
for \(n\ge4k\). The absolute Fourier coefficient of a chord is at most \(2/\sqrt n\). Summing the convergent series of \(|j^2-k^2|^{-2}\), counting both real modes, gives \(\|((L_{C_n}-tI)|_W)^{-1}b_e\|^2\le C_p n^3\). The resolvent identity, with \(\delta\) at most half the least absolute nonzero spectral difference, proves (9).

Write
\[
s_e=|\sin(\theta(b-a)/2)|,\quad \phi_e=\theta(a+b)/2,\quad
\eta_{ef}=|\sin(\phi_e-\phi_f)|.
\]
Signs of the orientation factors will not matter. Then
\[
|(G_0)_{ef}|\le C_p n(s_e+s_f+\eta_{ef}),\qquad
|(G_0)_{ee}|\le C_p n s_e. \tag{10}
\]
To prove this, use the regular kernel derived above (the derivation applies unchanged to every fixed \(k\)):
\[
g(d)=\frac{\cos\theta\cos(\theta d)}{2n\sin^2\theta}
 -\frac{(n/2-d)\sin(\theta d)}{n\sin\theta},\quad 0\le d\le n.
\]
An additive constant is immaterial for chord differences. This formula extends to a periodic Lipschitz function of the real coordinate \(d\), with Lipschitz constant bounded by a constant depending only on \(k\): differentiate each summand, using \(\theta=O_k(n^{-1})\) and \(\sin\theta\asymp_k n^{-1}\). In particular all entries of \(G_0\) are \(O_p(n)\). Move the second endpoint of each chord to the nearest point at distance an integer multiple of \(n/k\) from its first endpoint, allowing real endpoints and the degenerate chord. The moved distance is \(O_k(ns_e)\), by \(\sin x\ge 2x/\pi\) for \(0\le x\le\pi/2\). The four-term Green difference changes by \(O_k(n(s_e+s_f))\).

For the resulting ideal chord from 0 to \(L\) with \(\theta L\) a multiple of \(2\pi\), one has, for a real point \(x\in[0,n)\),
\[
g(x)-g((x-L)\bmod n)=
\begin{cases}
(L-n)\sin(\theta x)/(n\sin\theta),&x<L,\\
L\sin(\theta x)/(n\sin\theta),&x\ge L .
\end{cases}
\]
Thus taking the difference of this expression at the endpoints of another ideal chord gives either zero or \(\pm\sin(\theta x)/\sin\theta\): the phases of the two endpoints agree. In particular the ideal diagonal is zero. The ideal midpoint phases modulo \(\pi\) equal the phases of their first endpoints. Their difference in sine is at most \(\eta_{ef}+O_k(s_e+s_f)\), since the endpoint movements change the original midpoint phases by \(O_k(s_e+s_f)\). This proves (10).

### Inertia test at a perturbed threshold

Set \(r=2k-2\). On \(H\), the matrix \(A_\delta=L_{C_n}-(t-\delta)I\) has exactly \(r\) negative eigenvalues and is invertible. Let \(B\) have the \(p\) chord columns and \(Z=P_EB\). Define
\[
K_\delta=I+B^TA_\delta^{-1}B
=C_\delta+\delta^{-1} Z^TZ.
\]
The two Schur complements of \(\left(\begin{smallmatrix}A_\delta&B\\B^T&-I_p\end{smallmatrix}\right)\) give
\[
\nu_-(A_\delta+BB^T)+p=r+\nu_+(K_\delta).
\]
In particular, if the augmented cycle has algebraic connectivity at least \(t-\delta\), then \(\nu_+(K_\delta)=p-r\). We will contradict this by exhibiting \(p-r+1\) positive eigenvalues, equivalently a positive definite restriction of that dimension.

### Even \(p\): uniform cubic lower bound

Here \(p=r\); one positive diagonal entry is enough. If \(s_e=0\) then \(G_{0,ee}=0\) by (10), and \(K_{\delta,ee}\ge1-C_p\delta n^3>0\) for \(\delta=c_p n^{-3}\) with sufficiently small constant \(c_p\). If \(s_e\ne0\), the rational grid gives \(s_e\ge\sin(\pi/n)\ge2/n\). The two real Fourier coordinates give \(\|Z_e\|^2=8s_e^2/n\), so
\[
K_{\delta,ee}\ge1-C_p n s_e-C_p\delta n^3+\frac{8s_e^2}{n\delta}>0.
\]
Indeed with \(\delta=c_p n^{-3}\) the last term is \(8(ns_e)^2/c_p\), which dominates \(C_p ns_e\) uniformly for \(ns_e\ge2\). Every placement therefore has connectivity strictly below \(t-c_p n^{-3}\). This proves the claimed sharp cubic order in combination with the source construction.

### Odd \(p\): two independent target phases imply a quintic lower bound

Here \(p=r+1\), so a positive definite two-dimensional restriction suffices. Suppose two chords have independent projections on \(E\), i.e. \(s_e,s_f,\eta_{ef}>0\). Again each of these numbers is at least \(2/n\), since their angles are integer multiples of \(\pi/n\). On the two-chord principal matrix, congruence by \(D^{-1}=\operatorname{diag}(1/s_e,1/s_f)\) makes the resonant term have diagonal \(8/(n\delta)\) and off-diagonal \(\pm8\cos(\phi_e-\phi_f)/(n\delta)\). Its smallest eigenvalue is at least \(4\eta_{ef}^2/(n\delta)\). From (9) and (10), for \(\delta\le n^{-5}\), the operator norm of the remaining two-by-two matrix is at most
\[
C_p(n^2+n^3\eta_{ef}).
\]
In fact the diagonal bound follows from \(1/s_e^2+C_p n/s_e+C_p\delta n^3/s_e^2=O_p(n^2)\); the off-diagonal bound follows from \(C_p n(1/s_e+1/s_f+\eta_{ef}/(s_es_f))\) and (9). With \(\delta=c_p n^{-5}\), the ratio of the least resonant eigenvalue to this norm bound is at least
\[
\frac{4}{C_p c_p}\frac{(n\eta_{ef})^2}{1+n\eta_{ef}}.
\]
Since \(n\eta_{ef}\ge2\), this exceeds 1 for small enough \(c_p\). The principal restriction is positive definite, as required.

In particular for \(p=3\) and odd \(n\), every chord has nonzero projection. If their span has rank two the preceding argument applies. If it has rank one, the preserved target cosine mode forces common midpoint phase modulo \(\pi\). As \(\gcd(n,2)=1\), the same reflection symmetry preserves a first-frequency cosine mode (the divisibility argument above). Its eigenvalue is \(\lambda_1(C_n)=2-2\cos(2\pi/n)\) in positive-frequency notation, and the deficit is already \(\Omega(n^{-2})\). Thus the quintic lower bound holds for every placement on odd cycles. Together with the explicit previous construction this proves the sharp exponent, without requiring the restricted-model coefficients to be globally optimal.

### Higher odd \(p\): zero and one target rank

For completeness the remaining ranks also give the universal quintic obstruction for \(k\ge3\).

If \(Z=0\), all chords are phase preserving. The exact argument in the second checkpoint shows that either some off-diagonal entry of \(G_0\) is zero, or there is a triple whose three off-diagonal entries have negative product. More explicitly, noncrossing chord pairs yield a zero; when all entries are nonzero and all triple products positive, the signs can be switched to all positive, and the two crossing endpoint blocks violate the projective phase-count bound for \(k\ge3\). In the zero-entry case \(C_0\) has a two-by-two identity principal submatrix. In the negative-product case the associated three-by-three zero-diagonal \(G_0\) has two positive eigenvalues (its determinant is negative and its trace is zero); consequently that principal \(C_0\) has two eigenvalues at least 1. In either case (9) preserves a two-dimensional positive restriction even at \(\delta=c_p n^{-3}\).

Finally suppose \(Z\) has rank one, so \(Z^TZ=\rho vv^T\) for a unit vector \(v\) and \(\rho\ge32/n^3\) from any nonzero projection. If a chord is phase preserving, its unit coefficient vector \(q\) belongs to \(v^\perp\) and \(q^TG_0q=0\). If no chord is phase preserving and \(k\nmid n\), the preserved cosine mode yields a preserved lower-frequency cosine mode by the earlier divisibility argument, so the deficit is \(\Omega_p(n^{-2})\). In the remaining case, \(k\mid n\) and all target projections are nonzero. The rank-one area/laminar argument above shows that not all normalized two-chord differences in \(v^\perp\) can have strictly negative \(G_0\)-quadratic forms. Normalize one with nonnegative form to obtain a unit \(q\perp v\) with \(q^TC_0q\ge1\). This conclusion uses only the geometric contradiction, not any assumption of positivity of the original Laplacian.

In the span of \(q,v\) the first diagonal of \(K_\delta\) is at least \(1-C_p\delta n^3\ge1/2\). The second is at least \(\rho/\delta-C_p n\), and the off-diagonal is \(O_p(n)\) by (10). For \(\delta=c_p n^{-5}\) the second diagonal is at least \(32n^2/c_p-C_p n\); choosing a sufficiently small constant \(c_p\) makes the determinant strictly positive. This is the requisite two-dimensional positive restriction. Thus all three ranks satisfy the claimed uniform quintic lower bound for higher odd chord counts.

The estimates above are analytic and do not depend on floating-point enumeration. The exact leading coefficient of the odd-order three-chord optimum is now proved in the final theorem below; sharp coefficients for higher chord counts remain unresolved. Their orders are settled in the fifth checkpoint.


## General construction attaining the quintic order for every odd chord count

**Fifth checkpoint.** For every fixed \(p=2k-1\ge3\), all sufficiently large \(n\) admit \(p\) distinct chords with
\[
\lambda_2(L_{C_n}+BB^T)\ge 2-2\cos(2\pi k/n)-O_p(n^{-5}).
\]
In conjunction with the fourth checkpoint, this gives the **complete classification of sharp deficit orders for every fixed \(p\)**: zero for \(p=1\), cubic for positive even \(p\), zero for \(p=3\) and large even \(n\), quintic for \(p=3\) and odd \(n\), and quintic for every odd \(p\ge5\) (every sufficiently large order). The proof below is constructive and independent of the source's continuum approximation.

### Explicit endpoints

Set \(N=2k\), \(D=100N^2\), \(T=2D(N-1)\). For \(j=0,\ldots,N-1\) take anchor
\[
a_j=\lfloor jn/N\rfloor-Dj.
\]
Add the \(N-2\) chords \((a_j,a_{j+2})\) for \(0\le j\le N-3\), and the additional chord \((a_{N-3},a_{N-1}+T)\). For sufficiently large \(n\), the anchors and displaced last anchor are distinct integer vertices in \([0,n-1]\) and the chord lengths exceed one and are less than \(n-1\). There are exactly \(p=N-1\) distinct chords. Their anchor graph comprises two parity paths, with an additional edge parallel to the last edge of the odd path but using the displaced endpoint.

We analyze a fixed residue class \(n\bmod N\); there are only finitely many. Relative to the ideal positions \(jn/N\), the common anchor offsets are \(\xi_j=-Dj+\epsilon_j\) with \(-1<\epsilon_j\le0\), independent of \(n\) in the class. The last extra endpoint has offset \(\xi_{N-1}+T\).

### Limiting Green form

Let \(q\in\mathbb R^p\) be a vector of chord coefficients. Orient each chord from its lower anchor index to its higher index, and associate a charge \(+q_e\) at its start and \(-q_e\) at its end. At an endpoint of anchor index \(j\) multiply the charge by \((-1)^j\), obtaining a signed charge. Let \(u_j\) denote the sum of signed charges at anchor \(j\), counting the displaced endpoint as belonging to index \(N-1\), and let \(z\) be the signed charge at that displaced endpoint. Since every chord connects equal parities,
\[
\sum_{j\ {\rm even}}u_j=\sum_{j\ {\rm odd}}u_j=0.
\]
Define \(S_i=\sum_{j=0}^i u_j\) for \(0\le i\le N-2\), \(A=\sum_{i=0}^{N-2}S_i^2\), and \(M_1=\sum_j j u_j=-\sum_i S_i\). Also set \(E_\epsilon=\sum_j\epsilon_j u_j\).

The regular Green matrix \(G_0(n)\) defined in the preceding checkpoint converges entrywise to a fixed matrix \(G\). To see this, for two endpoints at distinct anchor indices \(i,j\) and offsets \(x,y\), use \(d=(j-i)\bmod N\) in \(\{1,\ldots,N-1\}\). The Green kernel of the preceding checkpoint has expansion
\[
g(dn/N+y-x)
=(-1)^d\left[\frac{n}{2\pi^2N^2}+
  \left(\frac dN-\frac12\right)(y-x)\right]+O_p(n^{-1}).
\]
For equal indices, the expansion is \(n/(2\pi^2N^2)-|y-x|/2+O_p(n^{-1})\), using periodicity. The constants in the errors may depend on the fixed offsets. The terms of order \(n\) cancel for chord differences because both endpoints of each chord have the same ideal parity. After multiplying endpoint charges by their parity signs, the finite kernel is \((d/N-1/2)(y-x)\) for different indices and \(-|y-x|/2\) for equal indices.

First place all signed charges at their common anchors, with unrounded offsets \(-Dj\). For \(i<j\) the resulting finite kernel is
\[
D|j-i|/2-D(j-i)^2/N.
\]
The two identities
\[
\sum_{i,j}u_i u_j |j-i|=-2A,\qquad
\sum_{i,j}u_i u_j (j-i)^2=-2M_1^2
\]
follow, respectively, by summing across each cut and expanding the square, using \(\sum u_j=0\). Thus the base quadratic form is \(-DA+2DM_1^2/N\).

Now displace the charge \(z\) at the last anchor by \(T>0\). The derivative of the finite off-anchor kernel with respect to the last endpoint's offset, summed against all other charges, is \(u_{N-1}/2-M_1/N\). This follows by summing \(-1/2-(j-(N-1))/N\) against \(u_j\) for \(j<N-1\). Hence the change of off-anchor contribution is \(Tz u_{N-1}-2TzM_1/N\). The same-anchor contribution is \(-Tz(u_{N-1}-z)\). Their sum is \(-2TzM_1/N+Tz^2\). Finally rounding perturbs the common-anchor part by a quadratic form \(R_\epsilon\) with
\[
|R_\epsilon|\le \frac12\left(\sum_j |u_j|\right)^2\le 2NA,
\]
because the pair kernel changes by at most \(1/2\), \(\sum u_j^2\le4A\), and Cauchy–Schwarz. Rounding does not alter the additional displacement contribution, whose kernel is linear in the displaced offset and whose same-anchor difference remains \(T\).

Consequently the exact limiting form is
\[
q^TGq=-DA+\frac{2D}{N}M_1^2-\frac{2Tz}{N}M_1+Tz^2+R_\epsilon. \tag{11}
\]

### Negative definiteness on the leading target-phase hyperplane

Let \(v\in\mathbb R^p\) be the leading sine-mode chord vector, so
\[
v^Tq=\sum_j \xi_j u_j+Tz=-DM_1+E_\epsilon+Tz.
\]
On the hyperplane \(v^\perp\), \(Tz=DM_1-E_\epsilon\), and (11) reduces to
\[
q^TGq=-DA+\frac{2E_\epsilon M_1}{N}
 +\frac{(DM_1-E_\epsilon)^2}{2D(N-1)}+R_\epsilon.
\]
Now \(|M_1|\le\sqrt{N-1}\sqrt A\), \(|E_\epsilon|\le2\sqrt N\sqrt A\), and \(N\ge4\). Expanding the square and bounding the mixed term gives
\[
q^TGq\le (-D/2+2N+7+3/D)A.
\]
Indeed the \(2E_\epsilon M_1/N\) term is at most \(4A\), the square has leading term at most \(DA/2\), mixed term at most \(2\sqrt{N/(N-1)}A<3A\), and last term at most \(2N A/(D(N-1))<3A/D\).

To control the identity matrix, regard the anchor coefficients as flows along the two parity paths, with the extra chord combined into its parallel edge. Each net path flow is a partial sum of the \(u_j\) of its own parity, so its absolute value is at most \(\sum |u_j|\le2\sqrt N\sqrt A\). There are \(N-2\) net flows, giving their squared sum at most \(4N^2 A\). The original last-edge coefficient differs from its net flow by \(\pm z\) and the extra coefficient equals \(\pm z\). Thus
\[
\|q\|^2\le8N^2 A+3z^2\le(8N^2+3)A
\]
on \(v^\perp\), since \(|z|\le [D\sqrt{N-1}+2\sqrt N]\sqrt A/[2D(N-1)]\le\sqrt A\) for \(D\ge1,N\ge4\). If \(A=0\), then all \(u_j=0\), \(z=0\) on this hyperplane and all flows vanish, giving \(q=0\). Therefore \(A>0\) for every nonzero \(q\in v^\perp\). Our choice \(D=100N^2\) makes the limiting matrix \(C=I+G\) strictly negative definite on this hyperplane.

On the other hand, there is a vector with \(u_j=0\) for all anchors and \(z=1\) (the flow difference of the parallel edges). It has \(q^TGq=T>0\) by (11), and \(v^Tq=T\ne0\). In particular \(v\ne0\), and \(C\) has exactly \(p-1\) negative eigenvalues and one positive eigenvalue; it is nonsingular. The negative-definite restriction to \(v^\perp\) then implies \(v^TC^{-1}v>0\) by the one-dimensional Schur complement in an orthonormal basis with first direction \(v/\|v\|\).

### Transferring the finite form to algebraic connectivity

As above let \(A_W=(L_{C_n}-tI)|_W\) and \(B_W=P_WB\). Then \(C_n=I+B_W^TA_W^{-1}B_W\to C\). For large \(n\), \(C_n\) is nonsingular with the same inertia and \(v^TC_n^{-1}v\) bounded below by a positive constant. The Schur inertia identity (and the determinant lemma) shows \(A_W+B_W B_W^T\) is positive definite: \(A_W\) has \(p-1\) negative eigenvalues, while \(C_n\) has one positive eigenvalue.

Let \(B_E\) have rows the projections of the chord vectors onto the normalized sine and cosine of frequency \(k\). Since each endpoint's phase is \(j\pi+\theta x\) for bounded offset \(x\), these rows have expansions
\[
(B_E)_{\sin}=\sqrt{2/n}\,(\theta v^T+O_p(\theta^3)),\qquad
(B_E)_{\cos}=O_p(n^{-5/2}).
\]
The constant terms in cosine cancel on each chord because the two ideal parities are equal. By completing squares in the positive \(W\)-block, the Schur complement on \(E\) of the shifted augmented Laplacian is \(H_n=B_E C_n^{-1} B_E^T\). Its sine diagonal is at least \(c_p n^{-3}>0\), its off-diagonal is \(O_p(n^{-4})\), and its cosine diagonal is \(O_p(n^{-5})\). Completing squares again gives \(H_n\succeq -C_p n^{-5} I_2\). For any \(x\in H\), the full quadratic form is at least \(-C_p n^{-5}\|P_E x\|^2\ge-C_p n^{-5}\|x\|^2\). This proves the claimed construction. All constants can be chosen uniformly over the finitely many residue classes of \(n\bmod N\).

The construction is intentionally not optimized for the leading constant; the explicit offsets may be large. Its purpose is the sharp exponent for every fixed odd \(p\). It also explains why the continuum \(O_p(n^{-3})\) approximation can be improved by two powers only in odd rank: the redundant chord supplies a positive direction of the regular Green form while forcing its entire leading target-phase hyperplane to be negative definite. For even \(p\), the inertia obstruction in the fourth checkpoint rules out such an improvement.

## Exact leading coefficient in the equally spaced parity-tree construction

[Two-star optimality and exact center placement](im-results/two-star-optimality-agent40.md) proves that for every fixed even chord count p=2k−2, among the source's equally spaced marks with a tree on each parity class, all minimizing pairs for the leading cubic-gap coefficient are two stars. The optimal center separation is one of two explicitly specified odd integers bracketing a unique scalar equation; the separation tends to 30.0844% of the entire marked circle as k grows. The restricted coefficient has the expansion 4−20.1907285564/k²+O(k⁻³) in the source's generalized-eigenvalue normalization. The analytic proof strictly excludes every non-star; [direct numerical checker](im-results/two-star-optimality-agent40.py) passed 929 star-pair cases. Author-level result, independent reviews and external priority pending; no claim about the unrestricted cubic coefficient.

## Perturbed and split marks: exact cubic coefficient and strict improvement

[Split-arc leading coefficient](im-results/split-arc-leading-agent40.md) gives the exact asymptotic deficit for any fixed bounded perturbations of the nominal marks, including different chord endpoints within a split cluster. It is the largest eigenvalue of the compression of diag(arc offsets)+H L_local^+ H^T to arc mean-zero space, in the same normalization as the source. The proof uses exact inertia and includes negative interior Dirichlet blocks. In particular at p=4, n divisible by 6, two parity stars on arcs of lengths m+1,m,m−1,m,m,m have coefficient <12/5, whereas the best equally spaced coefficient is (3+√5)/2>5/2. This strictly beats the entire equally spaced family. [Lean exact integer-minor certificate](im-results/Offset40.lean) passes three checks (propext only or axiom-free), and [420 numerical Schur-inertia checks](im-results/split-arc-leading-agent40.py) passed. This is author-level; global classification of near-extremal placements and independent review remain.

## Unrestricted even-chord coefficient: finite algebraic reduction

[Continuum classification and bounded localization](im-results/global-even-leading-agent40.md) proves that the only continuum extremizers at p=2k−2 are two spanning trees on the parity classes of equally spaced 2k marks. It then proves every sufficiently large discrete optimizer is, after rotation, a bounded split-mark pattern of exactly those two trees, with explicit bound B=40·1000k³·p on every endpoint offset. Consequently for every fixed even p and residue n mod 2k, the unrestricted sharp cubic coefficient is exactly the minimum largest eigenvalue of a finite, explicitly enumerable family of rational split-arc matrices. The proof uses a noncrossing interleaved-tree lemma, variational compactness and discrete resonant inertia; it also gives a uniform explicit cubic lower bound 0.1/n³. This resolves the unbounded asymptotic search obstruction; the final four-chord theorem now computes the closed-form coefficients and exact eventual optimizer at k=3, while higher k remains open. Author-level; independent review and source priority pending.

## Complete finite two-chord optimizer for every order

[Exact all-order two-chord theorem](im-results/two-chords-all-orders-agent40.md) proves that for every n≥4, writing n=4m+r, the unique optimum up to cycle dihedral symmetry is two crossing chords on consecutive arc lengths consisting of r copies of m+1 followed by 4−r copies of m. In particular when r=2 the longer arcs must be adjacent. The proof compares the exact rank-two cycle resolvent at the balanced candidate's eigenvalue, excludes non-near-diameter chords by diagonal entries, then uses a sharp midpoint lattice comparison and handles every noncrossing or common-endpoint case. Exact scalar root equations and sharp normalized cubic coefficients 1, (5+√33)/8, (1+√2)/2, 5/4 for residues 0,1,2,3 are given. [Numerical census](im-results/two-chords-all-orders-agent40.py) corroborates all orders n=4..30. This is an author-level complete solution of the p=2 finite slice; full-source novelty and independent review pending, no claim of resolving all p.

## Globally sharp three-chord coefficient and eventual exact odd-order optimizer

[Complete unrestricted proof](im-results/three-chords-global-agent40.md), exact proof blob `baf87fa152f6aa21cb9c5bbb91cdd92808038317`, settles the prior open coefficient and determines the exact maximizing triple for every sufficiently large odd n, uniquely up to rotation. Put m=(n-1)/2, L=4 for n=1 mod 4 and L=3 for n=3 mod 4, c=(m+L)/2. The optimizer is (0,m), (L,L+m+1), (c,c+m+1). The global quintic coefficients are (2592/7) pi^4 and (1568/5) pi^4, respectively, with the O(n^-6) remainder from the fixed-pattern expansion. The new proof uses an exact nonresonant two-chord resolvent identity, uniform midpoint localization, and three necessary limiting inequalities (crossing/nested/disjoint). A crossing pair forces nearest diameters at normalized deficit <=3/4; a lattice-tightened laminar period budget rules out all noncrossing triples, including shared endpoints. The final compression on the leading pole's orthogonal complement handles singular limiting matrices and yields the exact discrete optimizer. [Lean scalar checks](im-results/ThreeChordGlobal40.lean), blob `68d4d4c6cf37dae96a7988ab948fc2fd1dbac51a`, 18 kernel-checked declarations, eight axiom-free and all others standard-only. Author-level, independent review and full-source priority pending. The sufficiently-large threshold is not effective; small nonsaturating orders and other chord counts are not claimed solved.

## Exact unrestricted four-chord cubic coefficients and eventual optimizers, every residue

[Complete theorem](im-results/four-chords-global-agent40.md), blob `2a8569121b4fdd00d307b4c6e38b5aebab4fa308`, solves the finite family from the global even-chord localization at k=3. For n=6m+r, every sufficiently large optimizer is uniquely the following dihedral class: six unsplit marks with arcs m+z_j and chords 0–2,0–4,1–3,1–5. In r=0,1,2,3,4,5 respectively the z vectors are (2,0,-1,0,-1,0), (2,0,-1,0,-1,1), (2,0,-1,0,0,1), (2,0,0,1,0,0), (2,1,-1,1,0,1), (2,1,0,1,0,1). The sharp normalized cubic coefficients n^3(t-F_4)/(432 pi^2) are approximately 2.284324,2.247547,2.268683,2.233539,2.203543,2.166667; exact algebraic polynomials in the theorem, with c_1=5/6+sqrt(2), c_5=13/6. The flow-energy formula on the local trees and balanced sign vectors give >=8/3 for every split cluster or opposite centers, so only adjacent unsplit stars survive. The remaining 2,886 integer compositions are checked by exact integer Schur complements; only one dihedral class per residue survives a strict rational cutoff. [Lean main](im-results/FourChordGlobal40.lean), six R0–R5 slices and polynomial file: 14 standard-only named declarations passed; [independent Python](im-results/four_chord_exact40.py) matches. Dependence on earlier author-level global localization remains explicit; independent review and external priority pending. The sufficiently-large order threshold is not effective, and small finite orders are not settled.

## Next research obligations

* Full source remains unavailable; indexed Theorem 5.1 and §6.1 establish the restricted leading-coefficient framework and numerical comparison. Determine remaining overlap and novelty, particularly for the nonattainment theorem.
* Independent mathematical reviews of the general obstructions and exact finite certificates.
* The higher-odd-chord interlacing equality question is resolved negatively. The globally sharp odd-order three-chord coefficient and eventual exact optimizer are now determined; derive an effective order threshold and settle the remaining finite small orders.
* Solve the strict-gap optimization rather than merely detect saturation, including the remaining small odd cycle orders for \(p=3\). The unrestricted even-chord leading coefficient is now a finite explicit rational-matrix optimization after complete continuum classification and bounded localization. At p=4 the finite family is now solved, including eventual exact finite optimizers and sharp coefficients in all residues; for p>=6 simplify the finite family, control split clusters and derive closed-form coefficients. Effective order thresholds and small finite optimizers remain open.
