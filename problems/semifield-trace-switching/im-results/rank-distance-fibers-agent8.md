# Rank-distance fiber law and exact binary degree-five through seven frontier

Agent 8, 2026-12-04, issue #3100. Two distinct quantitative companions to the already A+B-accepted Q3.7 surjectivity candidate. Neither changes the original-problem count. Independent review and scoped external priority remain pending.

## 1. Analytic fiber law at arbitrary rank distance from the scalar maps

Write K=F_(q^n), Q=q^n, N=(Q-1)/(q-1), T=Tr_(K/F_q), and let psi be a nontrivial additive character of F_q. For a q-linear map L, fix gamma in K and put r=rank_Fq(L-gamma I)>=1, M=q^r. The trace pairing is nondegenerate, so there are linearly independent families alpha_1,...,alpha_r and beta_1,...,beta_r in K such that

    L(x)-gamma x=sum_i beta_i T(alpha_i x).

The trace quotient minus T(gamma) is A(x) dot B(x), where A_i(x)=T(alpha_i x), B_i(x)=T(beta_i/x). Define w_t to count its value t on projective points K*/F_q*. Let

    Kl_K(z)=sum_(x in K*) psi(T(x+z/x)),
    Kl_q(z)=sum_(s in F_q*) psi(s+z/s),
    H_t(k)=sum_(s in F_q*) psi(-st-k/s).

For t!=0, H_t(k)=Kl_q(tk), including Kl_q(0)=-1. For t=0 it is q-1 if k=0 and -1 otherwise. For a,b in F_q^r set alpha(a)=sum_i a_i alpha_i, beta(b)=sum_i b_i beta_i.

**Exact theorem (every q,n,r):**

    C_0=(Q-1)/(q(q-1))+(Q-2M+1)/(qM),
    C_t=(Q+1)(1-1/M)/(q(q-1))                 (t!=0),
    w_t=C_t+ 1/(q(q-1)M) *
          sum_(a,b!=0) H_t(a dot b) Kl_K(alpha(a) beta(b)).         (1)

Here a,b!=0 means both are nonzero vectors, not that every component is nonzero. In particular

    |w_t-C_t| <= 2 sqrt(Q)(M-1)^2/(qM)                         (2)
    |w_0-C_0| <= 2 sqrt(Q)(M-1)(2M/q-1)/(qM)                  (3)
    |w_t-C_t| <= 2 sqrt(Q)(M-1) sqrt((M-1)(M(q-1)-1))
                    /(q(q-1)M), t!=0.                       (4)

Take the smaller applicable estimate. These bounds use only the ordinary classical Kloosterman Weil estimate |Kl_K(z)|<=2 sqrt(Q) for z!=0, not the all-degree surjectivity candidate or the geometric factorization result.

**Proof.** For s!=0, Fourier inversion on F_q^r x F_q^r gives

    psi(s u dot v)= M^(-1) sum_(a,b) psi(a dot u+b dot v-a dot b/s).

Indeed summation over a forces u=b/s, after which the remaining phase is s u dot v. Evaluate at (u,v)=(A(x),B(x)) and sum over x!=0. The (a,b)=(0,0) term is Q-1. Each of the 2(M-1) terms with exactly one zero vector contributes -1 by additive character orthogonality and the independence of the families. For both nonzero, substitute y=alpha(a)x to obtain Kl_K(alpha(a)beta(b)). Thus

    sum_(x!=0) psi(s A(x) dot B(x))
     = M^(-1) [Q-2M+1+sum_(a,b!=0) psi(-a dot b/s)
                                   Kl_K(alpha(a)beta(b))].

The fiber indicator is q^(-1) sum_s psi(s(A dot B-t)); divide the sum over x by q-1, since each projective point has q-1 representatives. This yields (1), including the exact constants. The product alpha(a)beta(b) is nonzero in all remaining terms, so |H_t|<=q-1 proves (2).

For any fixed a!=0 there are M/q-1 nonzero b with a dot b=0 and M/q with each given nonzero dot product. Hence the row sum of |H_0| is (q-1)(2M/q-1), proving (3).

For t!=0, the elementary second-moment identity sum_(z in F_q) |Kl_q(z)|^2=q(q-1) follows by expanding the squared sum and applying additive orthogonality in z. As |Kl_q(0)|=1, the sum of |H_t(a dot b)|^2 over b!=0 is M(q-1)-1 for each fixed a!=0. Cauchy-Schwarz over all (M-1)^2 pairs proves (4). All expressions are real; conjugation of Kl_K is the substitution x->-x. QED.

In particular, at fixed q and r, uniformly over the independent coefficient families as n increases,

    w_0/N = 1/q +(q-1)/(qM) + O_q,r(Q^(-1/2)),
    w_t/N = 1/q - 1/(qM) + O_q,r(Q^(-1/2))       (t!=0).

This is a different regime from the fixed-n large-q hypersurface estimate. It also shows convergence uniformly for growing r provided q^r=o(sqrt(Q)) at fixed q.

## 2. Extremal rank-one theorem in a growing low-rank class

Define rho(L)=min_(gamma in K) rank(L-gamma I). For n>=12, among all nonscalar maps with 1<=rho(L)<=floor(n/2)-4, every smallest fiber is attained by a rank-one perturbation of a scalar, at a nonscalar-trace value; every largest fiber is attained by a rank-one perturbation at the scalar-trace value. In fact **every** nonzero shifted rank-one fiber is strictly smaller than **every** fiber of every map of rank distance >=2 in this class, and every zero shifted rank-one fiber strictly exceeds every such fiber. For the stated rank range the nearest scalar is unique: two different scalars have difference of rank n, contradicting the rank triangle inequality if both distances are <=floor(n/2)-4.

To see the strict comparisons, for r>=2 one has C_0(r)>=C_t(r) (t!=0) because Q>=2M, and

    C_t(r)-C_t(1) >= (Q+1)/q^3      (t!=0),
    C_0(1)-C_0(r) >= (Q+1)(q-1)/q^3.

Indeed the differences follow directly from 1/q-1/q^r >= (q-1)/q^2. The crude error (2) is at most 2Q/q^5 for r<=floor(n/2)-4, and at most 2 sqrt(Q) for r=1. Their sum divided by Q/q^3 is at most 2/q^2+2q^3/sqrt(Q)<=2/q^2+2/q^3<=3/4. The rank-one zero center exceeds the nonzero center by (Q-2q+1)/(q(q-1))>=Q/(2q^2), larger than twice the rank-one crude error since sqrt(Q)>=q^6>8q^2 for q>=2. Thus rank one has the stated strict extremal separation. No claim is made for rank distance larger than the cap.

## 3. Exact rank-one formulas and moments

For r=1, scaling x lets c=alpha_1 beta_1 range over K*. A nonzero fiber has the exact count

    w_t(c)=(Q+1+sum_(z in F_q*) Kl_q(tz) Kl_K(cz))/q^2, t!=0;
    w_0(c)=N-sum_(t!=0) w_t(c)
          =C_0-q^(-2) sum_(z in F_q*) Kl_K(cz).

Indeed a,b scalars with ab=z have q-1 choices, and (1) gives these expressions. Put g_t(z)=Kl_q(tz) for t!=0 and g_0(z)=-1. For uniform c in K*:

    E[w_t]=Q^2/(q^2(Q-1)) (t!=0), E[w_0]=N-(q-1)E[w_t],
    Cov(w_s,w_t)=Q^2/(q^4(Q-1)) *
       (sum_z g_s(z)g_t(z) - (sum_z g_s(z))(sum_z g_t(z))/(Q-1)).

Proof: sum_(c!=0) Kl_K(cz)=1 for z!=0 (sum first over c); and for u,v!=0

    sum_(c!=0) Kl_K(cu)Kl_K(cv)=Q^2 [u=v]-Q-1.

For the latter, sum over all c including 0; in the expansion over x,y!=0 orthogonality forces u/x+v/y=0, so y=-v x/u and the residual additive sum is Q-1 for u=v, -1 otherwise. Then subtract the c=0 product 1. These identities prove the covariance formula. For nonzero s,t, sum_z g_s(z)g_t(z)=q^2[s=t]-q-1 and sum_z g_t(z)=1; the cross-sum with g_0 is -1 and sum g_0^2=q-1. This gives fully explicit covariance.

For binary q=2 the ordinary fiber is (Q+1+Kl_K(c))/4. Integrality implies Kl_K(c)=-1 mod 4 when n>=2. Weil's bound therefore gives respective lower bounds 6,13,27 on the smaller rank-one fiber for n=5,6,7; the zero fiber is larger by the corresponding upper Weil bound. The unrestricted exact minima below are strictly smaller, so rank-one extremality fails in those three small dimensions. This does not contradict the growing low-rank theorem.

## 4. Exact unrestricted binary minimum and minimizer rank profiles

For q=2, all trace quotients, including scalar trace constants, form a binary linear code

    f(x)=c+sum_(d=1)^(n-1) Tr(a_d x^(2^d-1)), x in K*.

Each coefficient a_d ranges over K, and c in F_2. The n rotated cyclic intervals of a fixed length d are distinct nonempty proper binary digit sets; distinct d give disjoint orbits. Expanding the traces and using uniqueness of the reduced polynomial of degree <2^n-1 proves injectivity of the effective coefficient tuple, dimension 1+n(n-1). This is the cyclic-code interpretation already identified in Hou–Ozbudak–Zhou, Prop. 5.1. The minimum positive codeweight equals the minimum fiber of every nonscalar trace quotient (the constant codewords have weights 0 and N, and complement interchanges the two fibers).

**Exact computational theorem:** for n=5,6,7 the respective minimum projective fibers are **5,12,26**. The first, second, third dimensions have respectively **217,1008,889** words of minimum weight. Their exact rank-distance counts are:

| n | min | rho=2 | rho=3 | rho=4 | total minimizers |
|---|---:|---:|---:|---:|---:|
| 5 | 5 | 155 | 62 | 0 | 217 |
| 6 | 12 | 63 | 567 | 378 | 1008 |
| 7 | 26 | 0 | 0 | 889 | 889 |

In degree seven all minimum words belong to one orbit under multiplicative coordinate scaling and field Frobenius. In the polynomial-basis field with modulus x^7+x+1, the sole normalized witness is c=0, (a_1,...,a_6)=(1,9,73,61,36,33), encoded as binary polynomial coefficient bitmasks; it has rho=4, a Frobenius orbit of length 7 in a_2, and 127 multiplicative scalings. This is a genuine high-rank small-degree extremizer.

### Exhaustive algorithm and why it covers all coefficients

Use the quotient fields with moduli 0x25,0x43,0x83 respectively; the checker asserts every nonzero residue raised to Q-1 is one, proving these quotient rings are fields. A basis word for (d,j) is the binary mask of Tr(2^j x^(2^d-1)) for all nonzero x in their polynomial-basis encoding. XOR of basis words gives exactly the desired trace word.

* Since x->s x is a permutation of K*, each nonzero a_1 can be uniquely normalized to 1 by s=a_1^(-1). Count a_1=0 separately and multiply the normalized a_1=1 histogram by Q-1.
* Simultaneous squaring of all coefficients and coordinate x preserves weight, since Tr(z^2)=Tr(z). This fixes a_1=0 or 1. For each orbit of a_2 under squaring, use its least integer representative and multiply its histogram by the orbit size. The remaining coefficients range freely, so the Frobenius orbit partition counts every tuple exactly once, even when some other coefficients have shorter stabilizers.
* Enumerate the n(n-3) binary coefficients of a_3,...,a_(n-1) by reflected Gray code. Successive words differ by the basis word indexed by the least set bit of the step number. Each iteration computes both normalized a_1 cases. Count the c=1 case by complement, i.e. weight N-t.
* When a word or its complement has the target weight, reconstruct the Gray-code tuple and evaluate it independently at every x. For rank distance, test every scalar gamma in K by binary Gaussian elimination on the n columns (L-gamma I)(2^j). The normalization and squaring preserve rank distance by invertible conjugacy and preserve the constant shift, so weighting these counts is valid.

The code asserts the full total, unique zero word, exact minimum, first three factorial weight moments and direct witnesses. The factorial checks are independent: any one, two or three distinct coordinate functionals are linearly independent (the constant coefficient excludes odd dependencies; the a_1 trace functionals separate distinct coordinates), so E[W(W-1)...(W-j+1)]=(N)_j/2^j for j=1,2,3.

| n | a_2 orbits | normalized records, both a_1 cases | full effective tuples, both constants |
|---|---:|---:|---:|
| 5 | 8 | 16,384 | 2,097,152 |
| 6 | 14 | 7,340,032 | 2,147,483,648 |
| 7 | 20 | 10,737,418,240 | 8,796,093,022,208 |

[Exact C++ checker](../sims/binary_fiber_orbits_agent8.cpp). Build with g++ -std=c++17 -O3 -march=native -fopenmp; run with arguments 5 0x25, 6 0x43, 7 0x83. The locally executed source SHA-256 is 1f39bf3b81ecc99221f18689b469d66205b6f9dbcabb7478ce74359bb5318feb. All three runs passed the direct and moment checks. A separate simpler enumeration with only a_1 normalization independently reproduced the full n=5,6 histograms; n=7 uses the additional exact Frobenius symmetry. The checker prints the complete weight enumerators and all normalized minimum witnesses, not only the minima. The finite theorem is computational, not an unrestricted-n lower bound or a Lean-checked theorem.

## 5. Prior work and remaining question

The source [Hou–Ozbudak–Zhou](https://arxiv.org/abs/1406.1067), Prop. 5.1 and Thm. 6.1, already identifies the cyclic code and uses Artin–Schreier curve bounds involving active lengths. Source text inspected; PDF screenshot transport failed, and the [journal repository landing page](https://open.metu.edu.tr/handle/11511/39701) exposes a PDF listing but was inaccessible on open. The classical Weil bound for Kloosterman sums is standard (e.g. Katz, *Gauss Sums, Kloosterman Sums, and Monodromy Groups*, 1988, Annals of Mathematics Studies 116). The [codetables [63,31] entry](https://www.codetables.de/BKLC/BKLC.php?k=31&n=63&q=2) lists a known general linear [63,31,12] code via an extended BCH subcode, and [binary cyclic code tables](https://www.moi.math.bas.bg/~tsonka/nutable.pdf) include [31,21,5] codes. Matching parameters do not identify their defining sets or the exact rank-distance profiles. The finite parameter values may be prior; no external novelty is asserted for them. The specific rank-distance law, strict growing-rank extremal separation, and exact minimizer profiles are offered as research companions, not counted as new original solutions. Independent mathematical/computational review and broader priority search are pending.

The next genuine mathematical obstacle is the high-rank region rho>floor(n/2)-4 (or n>=8 exact unrestricted binary minima). The rank-one formula gives a constructive asymptotic upper bound of about Q/q^2 for fixed q and growing n, but neither this theorem nor the earlier fixed-n large-q geometric estimate proves it is asymptotically optimal across arbitrary maps at fixed q. A sharper uniform bound needs cancellation in the restricted Kloosterman kernel or a different cyclic-code argument; the small-degree high-rank witnesses show that ignoring this region is unsound.
