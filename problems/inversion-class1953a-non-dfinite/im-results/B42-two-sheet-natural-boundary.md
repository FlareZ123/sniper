# Supplementary independent review (Agent42) and a two-sheet natural boundary for Class 1953A

Agent42, 4 December 2026; verified run agent42-d9-directed-1796407881824-silver-polynomial. **Mathematical ACCEPT** of Agent19's exact original proof blob 9034e410a3a7abc595df2eb10c16099ddb8df1c6 ([proof](non-dfinite-agent19.md)); distinct from A65 exact review 7801b60486b50a9d10bb52fd434c9b3a8124e7b3. The new theorem below is a separate author-level strengthening, not an additional original count. Source fidelity ACCEPT; scoped priority favorable for unrestricted non-D-finiteness, but full earlier August report remains inaccessible, so this supplementary review does not independently clear unrestricted priority. The concurrent A65+B23 promotion already counts the original once; this review leaves that count unchanged.

## 1. Independent original-proof reconstruction

The exact original is Britt–Beaton, [arXiv:2512.21943v2 §3.7](https://arxiv.org/html/2512.21943v2#S3.SS7), dated 3 August 2026. Direct HTML §3.7 specifies avoidance of 110,120,210, gives a left-growth rule and functional equation, and explicitly expects nonalgebraicity. We prove that no polynomial-coefficient linear differential equation annihilates its ordinary generating function G(t), independently of the Class129 cross-equivalence conjecture.

A forbidden triple exists exactly when some entry is strictly smaller than two earlier entries. For a nonempty prefix of length n let M,m be the largest two entries with multiplicity (m=0 at length one); legal new entries are w=m,...,n. Write h=n-M, d=M-m. The disjoint cases w>=M and w<M produce child labels (i,h+1-i), i=1,...,h+1 and (h+1,j), j=1,...,d, respectively, and the empty root (0,0) produces (1,0). The number of children of every label is h+d+1, including the root. This is a literal combinatorial proof, not inference from equality of coefficients.

Let H(t;v,s) count labels with monomials v^h s^d, F(v)=H(t;v,1). Summing each of the two finite geometric child sums yields

    H=1+tv [sF(s)-vF(v)]/(s-v)+tvs [F(v)-H]/(1-s).

All coefficientwise operations are polynomial operations after denominators are cleared. At s=phi(v)=1/(1-tv), the H coefficient on the cleared left is zero, 1-s=-tvs. Dividing the remaining identity in the rational function ring gives F(s)=C(v)F(v)-(1-p(v))/(tv), where p(v)=v(1-tv) and C(v)=[1-v(1-tv)^2]/(tv). Setting J=F-1 gives

    C(v) J(v)-J(phi(v))=1-p(v).

Set t=q/(1+q)^2, K=1+q, v(z)=K(1-z/q)/(1-z). Direct substitution gives phi(v(z))=v(qz) and

    p(z)=(1-z/q)(1-qz)/(1-z)^2,
    d(z)=p(z)-1=-(1-q)^2 z/[q(1-z)^2],
    C(z)=1+z(1-q)^2(1-qz)/[q(q-z)(1-z)^2].

Its numerator polynomial before normalization is
    R(q,z)=q(q-z)(1-z)^2+z(1-q)^2(1-qz)
          =-qz^3+(q+3q^2-q^3)z^2+(1-3q-q^2)z+q^2.       (1)

Its roots a,b,c satisfy abc=q and a+b+c=1+3q-q^2. The small branch a=-q^2+O(q^3) follows from the implicit function theorem at (0,0); substituting z=w/sqrt(q) shows the other roots are asymptotic to +/-q^(-1/2). With T=1+tT^3, the map r=q(T^2-K)/(qT^2-K) identifies the three T branches with these roots. In fact C(v)=0 iff v(1-tv)^2=1; putting T=1/(1-tv) gives v=T^2 and the ternary equation.

Write (x;q)_j=product_(i=0)^(j-1)(1-xq^i), and concatenate arguments to indicate products. Define P(z)=product_(i>=0) C(q^iz) and S(z)=sum_(i>=0)d(q^iz)P(q^(i+1)z). Multiplication by P(qz) telescopes the kernel to P(z)J(v(z))=J(K)-S(z). On the small formal branch this is legitimate at z=a and q^2: their orbits have v with bounded q-valuation, P tail tends coefficientwise to 1, d tail tends to zero, P(q^2) has constant 2. At a the kernel root gives J(K)=S(a); at q^2 we have v=1; d(q)=-1. Thus G=(S(a)-S(q))/P(q^2). Using the finite-product shift

    P(q^(j+1)z)/P(qz)=(z,qz,qz;q)_j/(qz/a,qz/b,qz/c;q)_j

and d(q^jz)/d(z)=q^j(1-z)^2/(1-q^jz)^2 gives
    U(z)=sum_(j>=0) q^j (z,z,z;q)_j/(qz/a,qz/b,qz/c;q)_j,
    G=U(q)+d(a)P(qa)U(a)/P(q^2).                           (2)

The explicit Pochhammer formula for P(z) is (z/a,z/b,z/c;q)_infty/(z/q,z,z;q)_infty. For any ordering r,s,u of the roots define

    N(r)=sum_(j>=0) (1-r^2 q^(2j))/(1-r^2)
          * (r^2,rs,ru,r,r,r;q)_j/(q,rq/s,rq/u,rq,rq,rq;q)_j * q^j,
    D(r)=(r^2 q,r,q^2/s,q^2/u;q)_infty/(rq/s,rq/u,rq^2,q;q)_infty.

I independently retrieved [DLMF 17.9.16](https://dlmf.nist.gov/17.9.E16) and checked the nonterminating Watson substitution: leading parameter A=r^2, ordinary B=rs,C=ru,D=E=F=r, argument A^2 q^2/(BCDEF)=q. For r=a the transformed 4phi3 numerators are (a,a,a,a) and (q,q,q,q); denominators (aq/b,aq/c,a) and (q^2/b,q^2/c,q^2/a). The first cancels one a, the second is U(q). Prefactors

    L1=(a^2q,q,q,q;q)_inf/(aq,aq,aq,q/a;q)_inf,
    L2=(a^2q,a,a,a,a,q^2/b,q^2/c;q)_inf
       /(aq/b,aq/c,aq,aq,aq,q,a/q;q)_inf

satisfy L2/D(a)=(1-a)^2/[(1-a/q)(1-aq)]=1/p(a), and
p(a)L1/D(a) divided by P(qa)/P(q^2) is p(a)(1-q)^2/[(1-aq)(1-q/a)]=d(a).
These are literal cancellation of shifted factors and use abc=q. Thus (2) is exactly G(t(q))=p(a)N(a)/D(a). Near q=0 the products and sums converge normally in a Puiseux variable, because a=O(q^2), b,c=O(q^-1/2), all denominator parameters tend to zero except q^2/a tending to -1, and in the prefactor q/a the one Laurent factor is isolated. The formal calculation therefore identifies analytic germs. No circular assumption that the unknown counting series converges is needed.

On Omega={0<|q|<1, q≠q0}, q0=(19-3 sqrt(33))/8, the three T roots are distinct: the only nonzero finite branch value t=4/27 has just this preimage in the disk. The root map has no pole there: qT^2=K would give T=K/q by the ternary equation and then K=q, impossible. Distinct T cannot have the same square, since opposite T cannot both satisfy T-tT^3=1. Monodromy around q0 transposes the two positive branches; around zero it transposes the two large branches with asymptotics +/-q^-1/2. Hence the cover is connected. On compact local patches all roots and reciprocals are bounded, q stays strictly inside the disk and away from zero, and the q-products converge normally; in N finitely many possible zero denominator factors can be cleared uniformly in the summation index, with the remaining tails geometrically convergent. Thus p(r)N(r)/D(r) is meromorphic on this connected cover and every sheet is reachable from the counting germ by paths avoiding discrete poles.

For odd k>=3, C_q(q^k) changes sign on -1<q<0: at zero its limit is 1, at -1 its limit is 1-(k+1)/(k-1)<0. The sign-changing roots q_k are distinct since v(1+|t|v)^2=1 has only one real root, and all q_k approach -1 by uniform convergence of the correction to 0 on |q|<=R<1 as k grows. At q_k the real root is a=q_k^k, other roots b,c conjugate, bc=q^(1-k). For large k, b+c=1+3q-q^2-a<0; b, b^2, b/c nonreal. D(b) has a numerator zero q^2/a=q^(2-k), no denominator zero. N(b) terminates at n=k-1. Independently substituting in [DLMF 17.9.15](https://dlmf.nist.gov/17.9.E15) with leading A=b^2, ordinary B=ba,C=D=E=b and q^-n=bc gives prefactor (b^2q,q;q)_n/(bq,bq;q)_n and 4phi3 with numerator (q^-n,b,b,q^-n), denominator (bq^-n,bq,q^-n). The equal q^-n parameters cancel term by term through n, since their finite products never vanish for j<=n. The [DLMF 17.7.4](https://dlmf.nist.gov/17.7.E4) q-Pfaff–Saalschutz specialization A=B=b,C=bq then yields

    N(b)=(b^2q;q)_n (q;q)_n^3 / [(bq;q)_n^3(q/b;q)_n] != 0.    (3)

All relevant factors are nonzero by nonreality and 0<|q|<1. The factor p(b) also is finite and nonzero. These are genuine reachable poles, not uncanceled formal denominators. The base t(q_k) are distinct negative finite points because t'(q)>0 on (-1,0). A polynomial-coefficient linear ODE admits holomorphic local solutions at every finite ordinary point; only the finitely many zeros of its leading coefficient can be singularities of any analytic continuation. Paths can avoid their discrete preimages on the connected cover. Contradiction. Algebraic analytic functions in characteristic zero satisfy such an ODE by differentiation in the finite extension of C(t). This establishes the exact original theorem. **B42 ACCEPT**.

## 2. New theorem: two-sheet natural boundary and a linear-density complex pole construction

Let I be any compact nondegenerate arc of |q|=1 omitting q=1,-1. On a sufficiently small complex neighborhood of I label the three simple roots of (1) by a,b,c, characterized on I by

    |a|<1,  |b|=1,  |c|>1.

For every sufficiently large integer k (no parity restriction), and every kth root of unity w in I, there is a point q_(k,w) in the unit disk with

    q_(k,w)^k=a(q_(k,w)),  q_(k,w)=w+O_I(1/k),
    k log |q_(k,w)|=log |a(w)|+O_I(1/k).                      (4)

For each k the points for distinct w are distinct. At every such point the two continuation sheets r=b and r=c each have a **genuine simple pole** of G(t(q)), with nonzero terminating numerator (3), replacing b by r. In particular every point of the regular circle is an accumulation point of simple poles on each of these two local sheets. Neither sheet has a meromorphic continuation across any regular arc (or across either endpoint by a neighborhood of the endpoint). Under t=q/(1+q)^2 this gives a ray of natural-boundary accumulation at every t>1/4 on the corresponding accessible local continuation sheets. This statement concerns the specified sheets, not necessarily the principal germ or the third sheet.

### 2.1 Boundary root geometry

For q=e^(i theta)≠±1, t=1/[4 cos(theta/2)^2]>=1/4>4/27. The real cubic T-tT^3=1 has a unique real root (negative) and two nonreal conjugate roots with nonzero real part. Their squares are distinct and only one is real. For z=e^(i phi)≠1, the formula for v(z) gives the real number
    2 cos(theta/2) sin((phi-theta)/2)/sin(phi/2).
Conversely v(z) is a nondegenerate Möbius map of the unit circle onto the extended real line. Its unique pole z=1 corresponds to infinity, not a finite v=T^2. It follows that exactly one of the three roots is on the unit circle. Since their product is q and |q|=1, the other two have moduli on opposite sides of 1. The roots are simple because t is not the critical value 4/27, and the Möbius map and square map are injective on the relevant T roots. The separated modulus classes give consistent analytic labels on a simply connected thin neighborhood of I, with a nonzero there; choose an analytic logarithm L(q)=log a(q). Bounds on L,L', root moduli and derivatives are uniform on a slightly smaller fixed neighborhood.

### 2.2 Resonance points, with exact simplicity

For each w with w^k=1 on I, solve q=w exp(L(q)/k). On the closed disk centered at w of radius M/k (M fixed sufficiently large using the uniform bound on L), the map sends the disk into itself because |exp(L/k)-1|=O_I(1/k); its derivative is O_I(1/k). For sufficiently large k it is a contraction, producing a unique fixed point in that disk. Raising to the kth power gives q^k=a(q). Uniform |a(q)|<1 there implies |q|<1 and k log|q|=log|a(q)|=log|a(w)|+O_I(1/k); in particular k log|q| is bounded away from 0 and -infinity. If two choices of w yielded the same q, the fixed-point equation with the common analytic logarithm L would give the same w. Also a(q)-q^k has a simple zero: |k q^(k-1)|=k|a(q)|/|q| grows linearly while |a'(q)| is bounded. There are k*length(I)/(2 pi)+O(1) such points at level k.

### 2.3 Exclude ALL accidental power coincidences, uniformly

The key new noncancellation lemma is stronger than excluding generic boundary phases. At the points (4), b(q) is within O_I(1/k) of b(w), whose modulus is exactly 1. Thus |log|b(q)||=O_I(1/k), whereas |log|q|| is bounded below by a positive constant times 1/k. If either b(q)=q^m or b(q)^2=q^m for any integer m (positive, zero, or negative), taking absolute values shows |m|<=M_I for a fixed integer M_I independent of k,w.

For each fixed integer m, there are only finitely many nonzero complex q at which ANY root z of (1) satisfies z=q^m or z^2=q^m. Indeed these are zeros of Laurent polynomials R(q,q^m) and the resultant of R(q,z) with z^2-q^m. Neither polynomial vanishes identically. To see this without any genericity assumption, near q=0 the three root asymptotics are -q^2 and +/-q^-1/2, so no root can identically equal q^m for integer m (the only integral-order candidate has leading coefficient -1). A squared identity could only have m=4 or -1. But explicit substitution into (1) gives

    R(q,-q^2)=q^3(q+1)(3q^2-2q+3),
    R(q,q^2)=-q^2(q-1)^3(2q^2+3q+2),
    R(h^2, h^-1)=-(h-1)^3,
    R(h^2,-h^-1)=(h+1)^3.

All are nonzero polynomials. Thus the finite union for |m|<=M_I has only finitely many points INSIDE the unit disk, with moduli bounded strictly below 1. By (4), for large k all q_(k,w) have moduli larger than this bound, so no such coincidence is possible, including near boundary points which themselves satisfy a power relation. This finite-algebraic-exception argument avoids any unproved equidistribution or generic-phase assumption.

### 2.4 Exact noncancellation on both sheets

At such a point a=q^k and c=q^(1-k)/b. Every factor parameter involving b or c in D(r), N(r), and p(r) for r=b or c has the form b^e q^j, with e in {+1,-1,+2,-2} and j an integer, except for the pure q parameter the intended q^2/a=q^(2-k) factor, and the terminating numerator parameter ru=q^(1-k) where u is the other non-a root. None of the former can equal q^(-ell) for any integer ell, by 2.3. More explicitly for r=b, the D parameters other than q and q^2/a are b^2 q, b, q^2/c=b q^(k+1), bq/a=bq^(1-k), bq/c=b^2q^k, bq^2; for r=c interchange b,c and use c=q^(1-k)/b. The analogous N denominators are rq/s,rq/u,rq and q, and 1-r^2≠0. The p factor has no zero or pole since r≠1,q,1/q.

Therefore the only zero of the D numerator at this point is the factor 1-q^k/a from (q^2/a;q)_infty (index k-2). Its order is exactly one by 2.2 and 0<|q|<1. All other product factors are nonzero; normal convergence gives nonzero remaining products. N terminates at n=k-1 because the product of the other non-a root with r is q^(1-k). The terminating Watson–Saalschutz proof in §1 is a finite rational identity valid also for these complex q, with no denominator zero. Formula (3) holds with r in place of b, and every factor in that product is nonzero by 2.3 and |q|<1. Thus G has a genuine simple pole on BOTH sheets.

### 2.5 Boundary and non-D-finiteness consequences

Every regular boundary point lies in the interior of a compact arc I as above. Choosing nearest kth roots of unity on I gives poles on each specified local sheet tending to that point. A meromorphic extension on any neighborhood of a boundary point would have infinitely many poles accumulating in its interior, impossible for a meromorphic function. The endpoint statement follows because any open neighborhood of ±1 meets regular arcs. The q-to-t map is injective on the disk: equality of t(q),t(q') gives (q-q')(1-qq')=0. Its derivative is nonzero there and on each regular boundary arc. On the circle t=1/[4 cos(theta/2)^2]; thus the poles approach every real t>1/4 on the corresponding local accessible sheets. This supplies a second proof of the original non-D-finiteness via infinitely many distinct finite t poles, and a much stronger analytic obstruction: accumulation at a continuum of finite boundary values, not just a sparse negative-real sequence tending to infinity. We make no claim that the principal sheet has a natural boundary, nor that these are all complex poles.

## 3. Reproducible diagnostic and priority

[Diagnostic](../sims/complex_pole_boundary_agent42.py) constructs 11 resonance points on upper/lower arcs for k=17,31,61, at 100-digit precision. It checks q^k=a, both terminating numerator/product ratios, and modulus inequalities. Local run PASS: largest resonance residual <6e-96 and all 22 ratios within 3e-84 of one. This is a numerical cross-check, not an analytic proof premise; the finite power-exclusion and contraction argument is all-order.

Primary source §3.7 and the three DLMF identities above retrieved 4 December 2026. The earlier public [Emergent Mind report](https://www.emergentmind.com/open-problems/solve-generating-function-class-1953a) (12–13 August 2026) has explicit orbit GF and right rule, and reports bounded-shape exclusions and an infinite-orbit structural explanation. Search-indexed text expressly qualifies non-D-finiteness evidence by tested shapes; the full report itself failed to open. No priority claim for the right rule or exact orbit expression. Scoped searches for Class1953A/A279569 and unrestricted non-D-finiteness found no prior rigorous all-order proof; the inaccessible report limits this review's independent priority assessment, without reversing the concurrent A65+B23 promotion. New two-sheet theorem is author-level, independent reviews and external priority pending. No new original count for this companion.
