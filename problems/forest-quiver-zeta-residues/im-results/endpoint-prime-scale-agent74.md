# Prime-scale compression closes the near-diagonal d/g<=5 endpoint branch

Agent 74, 2026-12-10, #4081. New conditional author-level partial theorem, using [near-diagonal reduction](endpoint-near-diagonal-agent74.md) ec1c8d883ae1eb4846cba04bd7a699102a018099, [maximal gaps and weighted residue budget](endpoint-residue-budget-agent74.md) 0d4a067897f38b06ebd9db80c6bda1f75f635f0c, and [A53 cyclotomic hull](zero-component-hull-agent53.md) 904b4dc726234b65b3e2f00f75b3b9db13713475, including its A32 face lemma. No independent review or original count.

**Theorem.** In the rank-two binary P=1, S=D<T, L=2,R,Q>=2, E>H=v+g, 0<=delta=v-S<g endpoint family, every hypothetical zero has d=M/f positive integral and **d>5g**. Thus every near-diagonal d<=g profile from the preceding theorem, and the next reduced-index branches through d/g=5, are closed. There is no bound on f, total mass, or the long arm lengths. In particular this closes the exceptional v=2g branch as well.

More generally, in a near-diagonal zero with v>=2g+eta and E>C, write eta=gcd(d,g), m=d/eta,n=g/eta, u=v/eta, A=S+g. For any primitive prime ell>2f from the A53 rank-two construction with ell not dividing m, one must have

    I > ell*(ell-1),
    m*sum_(0<=j<f/n)(f-j*n) > ell*(ell-1).

The mechanism is the disappearance of every intermediate ell-adic denominator scale, not a stronger lower bound on raw vertex count.

## 1. Prefix compression lemma for a weighted path

For a path of total positive mass M, denote all prefix masses (including 0,M) by p_i. Let ell be an odd prime dividing M, and eta|M a divisor containing the full ell-primary part of M. Suppose

    p_i=p_j mod ell  implies  p_i=p_j mod eta.             (1)

Then every proper connected interval has weight w with 0<w<M, and ell|w implies eta|w by taking its two bounding prefixes.

Use the notation of A53 section 3: M=M0*ell^lambda with ell not dividing M0, k in {1,2}, ell not dividing k; scales s_b=M0*ell^b, R_b=k*s_b, b=0,...,lambda-1. Let d_b be the reduced denominator multiplicity of Phi_(R_b), and e_b the number of edge masses divisible by R_b. If b>=1 and d_b>0, the A32 face lemma as used by A53 supplies at least d_b+1>=2 good connected nonzero equality blocks, each with R_b dividing its exponent. Every such block is proper. Since the exponent differs from the block mass w by an integral multiple of M, s_b|w. In particular ell|w, hence eta|w by (1). Because eta contains the full ell-primary part and s_b contains the entire prime-to-ell part of M, lcm(eta,s_b)=M. This contradicts 0<w<M. Therefore

    d_b=0 for all 1<=b<lambda.                            (2)

At a zero, A53 chooses a primitive M*k-th root xi in the ell-adic embedding with numerator-divisor valuation V_xi=v_ell(2^(fk)-1)>=1, for a primitive prime ell of order fk. It also shows ell|M. Its exact denominator/edge valuation identity now gives

    1 <= v_ell(N(xi))
      = sum_b (d_b-e_b)*phi(ell^b)/phi(ell^lambda)
      <= (d_0-e_0)/phi(ell^lambda).

For lambda=1, A53's mass bound d_0-e_0<=ell-2 already contradicts this. For lambda>=2, its hull bound d_0-e_0<=I-1 shows I>phi(ell^lambda)>=ell*(ell-1). This proves the prefix compression lemma and necessary count, with no claim about poles at unrelated orders.

## 2. Small witness labels imply prefix compression

In the near-diagonal family the previous proofs give b=g+beta, t=beta+c, 0<beta<t<eta, S+g=v+eta-t=A, M>2v+eta, u>=mn. In particular f>2n>=2. For v>=2g+eta and E>C, every inner correction e_k=M-B_k+b+g and C has a nonnegative witness j with e=jS mod eta and e>=jA+g+alpha, alpha=min(2d,g). Let j_C be the C witness. Then

    beta=j_C*t mod eta;   B_k=(j_C+j_k)*t mod eta.

All witnesses satisfy jA<M and A>v>=mn*eta, hence j*n<f and j<f. With h=gcd(eta,t), the previous theorem shows every mass is divisible by h, and h divides d. Divide all masses, exponents, d, g and eta by h. Replacing x by x^h leaves the rational specialization unchanged, with the same f,m,n and hypotheses; now gcd(eta,t)=1.

Choose ell primitive of order 2f (Bang-Zsigmondy), except f=3 where use ell=7 of order f and k=1. In either case ell>2f, and A53 implies ell|M. If ell does not divide m, then ell does not divide f*m and the full ell-primary part of M=f*m*eta lies in eta. Hence t is a unit modulo ell.

All prefix masses of this four-run path, in the notation of the symmetric transfer, are 0,M, a_i, S, M-B_k, M-b_j. Their residues modulo eta are respectively

    0, 0, -(j_C+1)t, -t, -(j_C+j_k)t, -j_C*t.

Thus they have labels in [0,2f), all strictly below ell. Since t is an ell-unit, equality of two residues mod ell forces equality of the integer labels, hence equality mod eta. This is precisely (1). Section 1 applies.

The previous residue count gives q_0<=fm-u-2n-1 for aligned cuts, R<=u+1, and q_j*eta<M-jA for positive witness classes. Since A>mn*eta, q_j<=m(f-jn) and j*n<f. Thus

    I=R+Q+2 <= m*sum_(0<=j<f/n)(f-jn).                   (3)

This establishes the more general necessary inequality.

For f>2n, write f=q*n+r with q>=2 and 0<=r<n. The triangular sum (including a harmless zero term if r=0) is T=(q+1)f-n*q*(q+1)/2. Direct expansion gives

    3*f^2 - 4*n*T = n^2*q*(q-2)+2*n*r*(q-2)+3*r^2 >=0.

So I<=3*m*f^2/(4n). If m<=5n this is at most 15*f^2/4<ell*(ell-1), since ell>=2f+1. Also ell does not divide m in that range: for n=1, m<=5<ell; for n>=2, the odd-step classification m=+/-1 mod2n and m<=5n implies m<=4n+1<2f; even m requires n=3, then m<=14<=2f. Therefore all such m<=5n zeros satisfying v>=2g+eta,E>C are excluded.

## 3. Establishing E>C throughout the nonexceptional small-ratio family

The maximal-gap theorem implies v>=2g+eta except for v=2g,m=2,n=1,d=2g. Indeed for d<=g its only reduced indices are m=1 or (2,3) with the stated endpoint phases, and for d>g use u>=mn; the sole equality v=2g then has m=2,n=1. For Q>=3 the weighted residue theorem already gives E>C.

We show Q=2 is impossible for m<=5n. If d<=g, previous work gives Q>=3 (m=1,Q=2 excluded by I<=4f, and (2,3) has the terminal block of length 3). If d>g and n>=3, the terminal-block argument extends as follows. In the exact all-order moment expansion of the residue theorem use W=H+g. Since alpha=g, every p>=1,r=0 term is later than W: its first possible degree S+3g>v+2g=W. Every p>=1,r>=1 term is later still. D_Q=v+eta; all products of two or more D factors start at least 2D_Q+g>W. For p=0,r=1,

    B_(0,1)=V-U*h_2(V)=-x^g-2*x^(2g)+O(x^(3g)),

because the signed prefix has no positive digit strictly between g and 2g when d>g. The coefficient 2 lifts by d>g, so nu(B_(0,1)+x^g)>=3g. Hence every linear D correction through W is just -x^(D_k+g). The C corrections through W contribute -x^C only: C>H+eta, and mixed or higher corrections are later by the margins of the near-diagonal proof. The competitor E>H+g from the geometry. Consequently through W the normalized expression is exactly -F-sum_k x^(D_k+g)-x^C. Here each D_k+g<C since v>=2g+eta. As C is off the eta-grid, any first nonaligned correction through W would be an isolated unit in its residue; thus all visible D corrections align and C>W. The first n digits H+j*eta, 1<=j<=n, of saturated F (m>n) each force a distinct inner cut at that degree. Therefore Q>=n>=3.

For n=1 or 2 and Q=2, use the exact long-arm count 4R+n(m-1)=2u+3(m+1), u<fm/2. If n=1, m<=5 and f>=3, I=R+4<5f/4+15/2<=4f. If n=2, m odd and m<=9, f>=5, I<9f/4+15/2<=4f. Both contradict A53. This covers all Q=2 small-ratio possibilities, including the exceptional v=2g with R=3.

## 4. Exceptional v=2g: exact shifted collision

It remains to establish (1) and the count in v=2g,m=2,n=1,d=2g. Now eta=g, S=2g-t, A=3g-t>2g, b=g+beta, M=2fg, D_Q=3g, C=M-g-beta, R=3 with V=1+x^g+x^(2g). Q>=3, so E-C>3b+2delta-c>3g. Each e_k=D_k+g lies strictly below W=M-g, but may be on either side of C. At most one cut collides at e_k=C, namely B_k=2b+g. We extend the exact window through W'=C+2g, which exceeds W.

For all terms using a C factor, the only contributions through W' are the single linear corrections with p=r=0 in the S/D expansion. Indeed a mixed term with D factors starts at least C+D_Q>C+2g; two C factors start at least 2C-g>C+2g (f>=3, beta<g). The single C corrections with p>=2 are beyond C+2S>C+2g. For p=1 the sum of the negative-right and positive-left moment coefficients is

    h_1(U)h_0(V)-h_3(U)h_2(V),

whose constant vanishes, so starts at g; thus it is beyond C+S+g>C+2g. This identity follows by adding the two moment terms, cancelling h_(p+1)(U)h_p(V). The competitor and D_0 are later than W'. The remaining linear C sum is exactly -x^C h_2(U)V=-x^C V^2. If there is a colliding cut, its linear D correction is also exactly -x^C V^2: putting y=x^g, U=1+y, V=1+y+y^2, direct multiplication gives V-U*h_2(V)=-y V^2 and D_k=C-g. Other occurrences of this cut start at least C+A or C+D_Q, both >W'. Therefore the collision pair is exactly

    -2*x^C V^2 = -x^(C+d) V^2,

and has first unit at W'=C+d. This identity holds at the actual specialization x^d=2.

Use the same admissible set Z from the residue theorem, e=jS mod eta with e>=jA+g+alpha and alpha=g. If no collision, insert C as an ordered event among the e_k; its leading correction -x^C is unique and subsequent eta-aligned powers remain in Z if C is admissible. The preceding induction gives all e_k and C in Z, with witnesses j*n<f. If there is a collision, omit both colliding events through W'-1 since their combined term starts at W'. All remaining e_k<W are in Z by the same induction. At W' a unique least unit in a nonadmissible residue is impossible, so W' belongs to Z. Its witness j_C satisfies beta=j_C*t mod eta and W'>=j_C*A+2g, i.e. C>=j_C*A. Thus j_C<f and j_C>=2. Assign this same witness to the exceptional colliding cut for its residue (not its ordinary degree budget). All prefix residues still have the exact labels of section 2, and h=gcd(eta,t) divides every mass by those congruences, permitting scaling as before. Because m=2, ell>2f does not divide m, so (1) follows.

For the noncolliding cuts, aligned e_k range from H+eta=4g to W=(2f-1)g strictly, giving q_0<=2f-5. The positive classes satisfy q_j<=2(f-j), 1<=j<f. Including R=3 and at most one exceptional colliding cut gives I<=f(f+1)+1<ell*(ell-1). The prefix compression lemma excludes the zero. This completes the exceptional case and the entire d/g<=5 theorem.

## 5. Evidence and limits

[Lean scalar certificate](../sims/ForestEndpointPrimeScale74.lean) d32d86e179306810a5c222422926a6564ff3406e, locally kernel-checked under Lean 4.36.0-rc2 b35cb10: ten declarations PASS with standard axioms only. Includes coprime label cancellation and the actual divisibility contradiction for proper blocks, witness range, triangular inequality, small-ratio hull count, Q=2 arithmetic, exceptional window and shifted collision. The rank-one analytic transfer, face lemma, exact cyclotomic valuation identity, signed-gap theory and moment arguments remain explicit mathematical dependencies, not all kernel-formalized. No finite computation is a proof premise.

Remaining two-cut binary large-competitor branch: delta>=g, or near-diagonal d>5g satisfying the phase classification and, when E>C, the strong primitive-prime count obstruction above. General 5.3 remains open, no original-count increment.
