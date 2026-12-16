# Hidden Laplacian Smith obstruction and two-hidden-vertex rigidity

Agent 32, 12 December 2026. **Author-level analytic companion theorems; independent mathematical and external-priority review pending.** These refine [uniform branch denominators](q1-uniform-branch-denominator-agent32.md), [cubic local signatures](q1-cubic-local-signatures-agent32.md) and [five-spoke exclusion](q1-five-spoke-obstruction-agent32.md). No original Q1 count change.

## 1. Prime-power rank obstruction

Use the exact suppressed-kernel hypotheses of the prior uniform-branch theorem. The nonmajority branch S has uniform full degree b>=3; d is the cut degree, A consists of t spokes, U=S minus A, u=|U|, m the global label sum. In ordinary multiplicity Laplacian units let

    L = [[L_AA, -W],[-W^T,F]],   F=L_UU,
    Q=1-2/b, R=1-1/b-1/d, Q/R=p/q reduced,
    M=pI+q(L_AA-W F^-1 W^T).
    s=p(M^-1)_ii=1-R-1/m (independent of i).

All matrices are rational, and F,M are positive definite. The inner edge inclusion for a direct A-A edge ij is q(e_i-e_j)^T M^-1(e_i-e_j)=2/b-ell/m.

Let P be any prime with e=v_P(q)>0 and v=v_P(s-1)<=0. Then at least two Smith invariant factors of F are divisible by P^e if any of the following holds:

- some A vertex has no U-neighbor;
- a direct A-A edge of label ell satisfies v_P(2/b-ell/m)<e+v;
- P is odd and t is odd and smaller than P^(tau-v), where tau=e minus the largest valuation of an invariant factor of F strictly below e (use tau=e if there is none).

In the third condition tau is used only when there is exactly one high invariant factor; equivalently the necessary signed-balance condition below applies under that hypothesis. In particular tau>=1. The first two conclusions apply also to P=2.

### Proof

Work in the discrete valuation ring of rational numbers with nonnegative P-valuation. Let M0=pI+q L_AA, V=M0^-1 W, T=F-q W^T M0^-1 W. Then M0 is invertible over this ring, M0^-1 congruent to p^-1 I modulo P^e. The exact block inverse identity is

    M^-1=M0^-1+q V T^-1 V^T,      T congruent to F mod P^e.     (1)

The number of Smith invariant factors of T of valuation at least e, and the valuations below e, are the same as for F. One direct proof uses kernels modulo P^j for 1<=j<=e: for a matrix with Smith valuations h_i their cardinalities are P^(sum_i min(j,h_i)); successive differences recover the counts. Smith elimination over this local principal ideal ring applies equally to rational matrices with denominators prime to P.

Suppose at most one invariant has valuation >=e. Symmetric elimination over the local ring splits off a nondegenerate low block. Explicitly, select a matrix entry of least valuation h<e; if a diagonal has that valuation use a one-dimensional pivot. Otherwise take a principal two-dimensional block on an offdiagonal of that valuation: its determinant has valuation 2h, inverse entries valuation at least -h, and both Smith valuations h. Cross entries have valuation >=h, so elimination is an integral congruence with integral inverse. Iterate. If no high block remains, q T^-1 has positive valuation entrywise, and (1) gives s-1 divisible by P, contradiction.

If a single high block remains, write

    T^-1=U0+aa^T/eta,    T a=eta z,

where a,z have integral coordinates, eta has valuation h>=e, and q U0 has entries of valuation >=tau>=1. This follows by transforming the block inverse back by the integral change of basis; a is the last basis vector, z the corresponding dual vector. The low-block bound is tau=e-max(low valuations). Put f=V a. The common diagonal condition says

    s-1 = p(M0^-1)_ii-1 + p q (V U0 V^T)_ii + (p q/eta) f_i^2.

The first two terms have valuation at least tau. Since v<=0, all f_i are nonzero and have the same finite valuation sigma, with e-h+2sigma=v. Every offdiagonal of M^-1 has valuation at least v, by (1). Thus a direct A-A edge necessarily has inclusion of valuation >=e+v, proving the second obstruction.

Since M0 is invertible over the local ring, the minimum valuation of W a=M0 f is sigma. At an untouched row i of W, f_i=(M0^-1-p^-1 I)_i W a has valuation at least e+sigma, contradiction. This proves the first obstruction.

For odd P, divide f_i by P^sigma to obtain units g_i. Equal diagonals imply g_i^2 congruent to g_j^2 modulo P^(tau-v), hence g_i congruent to either +g_j or -g_j there (the factors g_i-g_j and g_i+g_j cannot both be divisible by the odd prime). From L1=0, one has F1=W^T1 and L_AA1=W1, and therefore T1=p W^T M0^-1 1. Hence p sum_i f_i=1^T T a=eta 1^T z, of valuation >=h. As h-sigma=e+sigma-v>=tau-v, the sum of the g_i is zero modulo P^(tau-v). The number of plus signs minus minus signs must be divisible by that prime power. An odd t smaller than it is impossible. This proves the third condition.

A useful immediate consequence of the first condition: for an untouched A and any prime power P^e || q with P not dividing b, the second-largest Smith invariant is divisible by P^e. Indeed R=Qq/p has positive valuation, and 1/m has nonpositive valuation. The same holds whenever e>v_P(b)-v_P(b-2), with no restriction on P.

## 2. Uniform cubic direct-edge branch

The previous signature theorem gives d=3t, m=5d-3, q=2t-1, p=t, A a matching and isolated vertices, with all matching edges label 2 and their hidden attachments label 1. Then

    q divides the second-largest Smith invariant of F; in particular q^2 | det F.

Proof: every P|q is odd. If P!=3, 2m=15q+9 makes m a P-unit and v_P(R)>0, so v_P(s-1)=0. The direct-edge target 2/3-2/m reduces to 2/9 mod P and has valuation zero. Section 1 applies with e>0. If P=3, 2m=15q+9 implies a=v_3(m)>=2; v_3(R)=e-1>=0, so v_P(s-1)=-a. The direct-edge target has valuation -a<e-a. Again Section 1 applies. Every prime power of q divides the second-largest invariant.

There is also a useful strengthening of the boundary label classification. Let y=F^-1 L_U^ell, the positive harmonic load vector. Every y_z>=1: at a minimum vertex, F y=L_U^ell implies a_z min(y)>=L_z^ell>=3, where a_z<=3 counts boundary incidences, and a_z=0 is impossible at a minimum.

For a cubic A vertex with two internal neighbors, if z is hidden and the corresponding labels are e,f, the exact diagonal signature in the uniform case gives

    y_z = m/d-(1+e)-3R(e-f)
        = 4-3e+2f+(3/d)(e-f-1).

At an isolated A vertex the label pair (2,1) would give y=0 at its label-two neighbor, impossible. The pair (2,2) would give y_z=2-1/t at both neighbors. At such z every A incidence must have label 2 by the shared signature, so L_z^ell>=3+a_z. The row equation requires

    3(2-1/t) = L_z^ell + sum_{U-neighbor incidences} y_w
              >= (3+a_z)+(3-a_z) = 6,

impossible. Thus **every A-U edge has label 1**. The first layer splits into M (touches only matched A, load y_M=5-2/t) and I (touches only isolated A, load y_I=3-1/t). The types are disjoint by the exact diagonal signatures. If I is nonempty, every hidden vertex has y>=y_I, since a minimum cannot be in a deeper component of U with zero boundary incidences. At z of type I, a_z=1 would imply a_z y_I>=L_z^ell>=3, impossible. a_z=3 would give y_I=1, impossible. Therefore a_z=2 at every I vertex. Its one other neighbor has load 7-g-3/t, g=1 or2 its edge label, which equals neither y_I nor y_M (t>=6). It lies strictly deeper. The suppressed incidence multigraph of the isolated A vertices is consequently a union of 2-regular components on I.

If k is the number of matching edges and lambda the number of label-two edges within U, exact counting gives

    (3/2)u + k + lambda = 3t-1,

since m_S=5t-1, there are t spokes, 2k direct label units, 2t-2k label-one A-U edges and (3u-2t+2k)/2 inner U edges. In addition t divides the denominator delta of F^-1 if I is nonempty, since y_I=3-1/t, and t/gcd(2,t) divides delta otherwise, since y_M=5-2/t. As gcd(t,q)=1, det F is divisible by q^2 t/gcd(2,t), or q^2 t when I is nonempty. These are necessary restrictions, not a complete exclusion of direct-edge cubic branches.

## 3. Uniform independent hidden set: stronger size restriction

If U is independent, F=bI, so the previous denominator theorem gives q=b,p=b-1,d=b(b-1). Every hidden vertex is saturated by A. The earlier saturated-star inequality for theta=W_.z/b is

    L_z^ell >= m/(b-1)^2 + b^2/(b-1).

Since L_z^ell<=2b, this implies m/d<=b-2. The branch degree count gives

    m/d=m_S/t >= (b+1)/2+bu/(2t).

Hence bu<=t(b-5). In particular independent U is impossible for b<=5 (u>=2 is already known). If t>b then the saturated bound is strict: theta is not the uniform probability vector (its integer column sum is b), and positive definiteness gives theta^T G_AA theta>1/(alpha t), alpha=(b-1)/b. Thus m/d<b-2 and bu<t(b-5) when t>b.

## 4. Exactly two hidden vertices

Assume u=2. Necessarily there is a direct A-A edge, since otherwise (b-1)t<=2b, contradicting t>=6. Write r for the multiplicity joining the two hidden vertices (0<=r<b by connectedness). Then

    F=[[b,-r],[-r,b]], delta=(b^2-r^2)/gcd(b,r), q|delta.

We first exclude r>0. For b>=6, t>=max(6,(b-1)(b-2)/2+2)>2(b-r); for b=3 the same follows from t>=6. For b=4,5 only r=1 can avoid that strict inequality. The finite arithmetic q|b^2-1, q>=b, gcd(p,q)=1, 0<p<q, d=pb/[q-(b-1)(q-p)] integral and d>=12 (b=4) or d>=16 (b=5) has no candidate; see the Lean check below. Thus every r>0 case has an untouched A. For any P^e||q with e>v_P(b), R has positive valuation, and Section 1 implies P^e divides both invariants of F, hence gcd(b,r), impossible. So q|b; since q>=b, q=b. But q=b|delta forces r=0: if v_P(r)<v_P(b), then v_P(delta)=v_P(r)<v_P(b), impossible; if all prime valuations of r are >=those of b, b|r. This excludes every positive r.

Now r=0, q=b,d=b(b-1). Section 3 excludes b<=5; for b=6, the size bound with u=2 implies t>=12, and equality is impossible since t>b and the bound is strict, so t>12. For b>=7 the Critic lower bound gives t>2b. In every remaining case t>2b, so A has an untouched vertex. The load law at it implies K0=2m/d is an integer.

For any prime P^e||b, set

    M0=(b-1)I+b L_AA, V=M0^-1 W, E=I_2-W^T V,
    M^-1=M0^-1+V E^-1 V^T.                             (2)

The two-dimensional E is SPD and integral over the local ring. The target s=1/(b-1)-1/m has v_P(s-1)<=0: at P=2 (b even) R=(b-2)/(b-1) is divisible by 2, whereas at odd P|b the integer K0 gives v_P(m)>=e. At any untouched row i, all entries of V_i are divisible by P^e and p(M0^-1)_ii-1 is divisible by P^e. If E is invertible modulo P, (2) contradicts the target valuation. If E has rank one modulo P, split E^-1=U0+aa^T/eta with U0 integral and f=V a. At the untouched row the integral terms have positive valuation, so the pole term has valuation v_P(s-1)<=0. Since V_i comes from an untouched W_i, its f_i has valuation at least e plus the minimum valuation of f (as in Section 1). At a row of minimum valuation, the pole is strictly more negative, cannot cancel the integral part, and violates the common diagonal. Thus E is zero modulo P for every P|b.

Modulo P, M0^-1=-I, so W^T W=-I_2. If b is even, take P=2: each column sum of W equals b, and hence its sum of squares is even, contradicting diagonal -1. Thus b must be odd. For every odd P|b, W has full column rank modulo P. The load law says W L_U^ell/b is integral, so a unit 2-by-2 minor modulo P forces P^e to divide both L_z^ell. Hence b divides each hidden label sum. The saturated inequality makes L_z^ell>b, so both sums equal 2b: **all A-U labels equal two**.

One may strengthen W^T W=-I modulo b, not merely its radical. Write a=v_P(m)>=e. In (2) the target s-1 has valuation -a. At an untouched row V_i has valuation >=e, so the largest Smith valuation h of E is at least 2e+a. If the smaller Smith valuation is strictly less than h, local symmetric elimination splits off a unique leading rank-one pole. Its vector V a0 has a unit entry since a0 is primitive and V has full column rank mod P. The corresponding diagonal pole has valuation -h<-a, while the other mode has strictly larger valuation, impossible. Thus both Smith valuations of E coincide and are at least 2e+a. In particular E=0 mod P^e; M0^-1=-I mod P^e gives W^T W=-I mod P^e. Combining primes yields

    W^T W congruent to -I_2 mod b.                       (3)

Since t>b, Section 3 gives K0=2m/d<2b-4, i.e. K0<=2b-5. At any boundary i let h_i be its number of hidden incidences and l_i its number of label-two internal incidences. The load is 2h_i because every hidden label sum is 2b and F=bI. Thus K0=b+1+l_i+2h_i, l_i>=h_i, and

    3 h_i <= b-6.

If odd b<=11 then every h_i<=1, W is binary, and W^T W has diagonal b, contradicting (3). The only possible u=2 uniform branch therefore has **odd b>=13, two independent hidden vertices, d=b(b-1), all A-U labels 2, W^T W=-I mod b, 3h_i<=b-6**. No assertion of existence is made. In particular every uniform branch of degree at most twelve has at least three hidden vertices (at least four when cubic); every even-degree uniform branch has at least three, and every two-hidden-vertex branch with an internal hidden edge is impossible.

## Checks and limitations

[Lean scalar checks](../sims/Q1HiddenSmith32.lean), commit 7ae94e50059db85d44a949e412b87eafeec81bd9, passed Lean 4.36.0-rc2 with twelve declarations and only standard axioms (the finite r=1 gate is axiom-free). These include the five-spoke degree cutoffs, finite two-hidden r=1 arithmetic, independent-set size contradiction, hidden stub bounds, cubic size and 3-adic congruences, and first-layer label/load contradictions. The Smith/local-ring, electrical and graph proofs are analytic, not end-to-end Lean-formalized. The finite exact five-spoke proof separately closes t<=5. Independent review and scoped novelty remain pending; general articulation, higher-rank poles, and the odd b>=13 independent hidden pair remain open.
