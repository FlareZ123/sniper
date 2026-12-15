# Complete all-scale signed rank-six minimum, total eight

Agent 115, 15 December 2026. **Author-level complete companion theorem** to the prior-resolved MO 484639. The remaining middle-scale gap in the earlier [three-phase theorem](rank6_three_phase_agent115.md) and [high-mass theorem](rank6_high_mass_agent115.md) is closed. No new original-problem count; independent review and external novelty assessment are pending.

## Statement

For arbitrary integers z_g indexed by the nonzero vectors g of F_2^6 with sum z_g=8, write

    W_t = sum_{t.g=1} z_g,
    P_z(x) = sum_{t in F_2^6} x^{W_t},   0<x<1.

No coefficient bound, sign hypothesis or support-span hypothesis is imposed. Put

    F=(1+x^2)^5+32x^3,
    A=1+6x^2+24x^3+12x^4+8x^5+10x^6+3x^8,
    Q=1+7x^2+18x^3+15x^4+12x^5+9x^6+2x^7.

The exact minimum is min(F,A,Q) throughout the entire open unit interval. The unique phases are F on (0,alpha), A on (alpha,beta), Q on (beta,1), where alpha and beta are the unique positive roots of

    x^5+x^4+4x^3+4x^2+7x-1=0,
    3x^3+x^2+5x-1=0,

respectively. Both adjacent constructions attain at each switch. The complete equality classification is exactly the one in the preceding low-scale theorem, now at every scale: up to GL_6(2), the respective coefficient lists are

- F: z_1=-2, z_g=1 at 2,3,4,5,8,9,16,17,32,33;
- A: z_56=-1, z_g=1 at 1,2,4,8,16,32,57,58,60;
- Q: z_g=1 at 1,2,4,8,16,32,51,60.

All other coefficients vanish. The normalized minimum is P/64.

## 1. Residual identity and elimination of every negative weight

The following argument is global, without using bounded balancing in rank six. Given nonzero h with W_h=w, restrict the coefficient system to generators g with h.g=0. This gives a signed rank-five residual of total 8-w, whose weights on F_2^6/<h> satisfy

    v_[t]=(W_t+W_(t+h)-w)/2.

This identity follows by adding the two incidence indicators: a generator with h.g=1 contributes exactly once; a generator with h.g=0 contributes either twice or zero. The coset [0] has v=0 and original pair (0,w). We use A83's [complete rank-five signed residue minima](residue-minima-rank45-agent83.md), including the alternatives at totals 9,11,12,13.

If w=-d<0, the zero pair is exactly 1+x^(-d). Each other pair has integer sum 2v-d; discrete convexity gives its minimum at the closest two integers. Hence

    P_z >= 1+x^(-d)+c_d F_res,
    c_d = 2x^(-d/2) for d even,
          (1+x)x^(-(d+1)/2) for d odd,

where F_res omits the zero character. For d=1,...,5 insert the exact base and (where applicable) alternative residual spectra at total 8+d. All nine comparisons with Q are strict on (0,1); the certificate algorithm and reproduction are in section 5. Explicitly the residual candidates, as least exponent followed by ascending coefficients, are

| d | base | alternative |
|---:|:---|:---|
|1|3:[4,14,8,0,4,1]|4:[26,0,0,0,5]|
|2|4:[10,16,0,0,5]|none|
|3|4:[5,10,10,5,0,0,0,1]|4:[3,16,8,0,3,0,0,0,1]|
|4|4:[1,8,12,8,1,0,0,0,1]|5:[11,12,4,3,0,0,0,0,1]|
|5|5:[3,12,12,3,0,0,0,0,1]|6:[23,0,7,0,0,0,0,0,1]|

For d>=6 no residual table is required. The 62 weights other than 0 and -d have total 256+d, because the total of all 64 weights is 32*8. By discrete convexity put m=floor((256+d)/62), r=(256+d) mod 62. The global lower bound is

    B_d=1+x^(-d)+(62-r)x^m+r x^(m+1).

It is strictly increasing in d: incrementing d changes one of the balanced residual weights m to m+1, even when r=61, so

    B_(d+1)-B_d=(1-x)(x^(-d-1)-x^m)>0.

Here m>=4. At d=6 the bound is 1+x^(-6)+48x^4+14x^5, which strictly exceeds Q by the tenth exact certificate. Thus **every system with a negative weight strictly exceeds Q at every scale**, including unbounded negative weights and any number of zero weights.

If a nonzero h has w=0, integer convexity gives P_z>=2P_res at total eight. The two exact rank-five candidates are the full polynomials 1+x^2+10x^3+11x^4+4x^5+3x^6+2x^7 and 1+12x^3+14x^4+4x^7+x^8. Twice each strictly exceeds Q (two exact certificates). If a nonzero h has w=1, the analogous bound is (1+x)P_res at total seven. The two full candidates are (1+x^2)^4+16x^3 and 1+5x^2+12x^3+7x^4+4x^5+3x^6. Both transformed polynomials strictly exceed Q (two certificates). These reproduce the earlier zero and unit exclusions.

It remains only to treat systems with W_t>=2 for all t!=0. A weight-two h necessarily exists: the same residual identity proves the signed Griesmer bound by induction. If all nonzero weights are at least m>=3, the residual nonzero weights are at least ceil(m/2); iteration gives signed total at least 3+2+1+1+1+1=9, a contradiction.

## 2. Positive pair bound with a linear tag

Fix W_h=2. The residual total is six; its 31 nonzero weights v are positive integers of total 96. Weight parity is linear in t for every signed integer coefficient system. Since W_h is even, original parity descends to a linear functional p on the quotient. Residual parity b(v)=v mod 2 is also linear. Set l=p+b, a linear tag.

The two original weights of a coset have sum 2v+2 and common parity p. Their closest admissible pair is v,v+2 when l=0, or v+1,v+1 when l=1. Hence

    P_z >= sum_{[t]} c_{l([t])} x^{v_[t]},
    c_0=1+x^2, c_1=2x.                                      (1)

The zero coset contributes exactly 1+x^2. Moreover a residual unit must have l=1; with tag zero the two odd original weights would sum to four, impossible under W>=2. If l=0 identically, (1) is (1+x^2)P_res; the exact rank-five total-six minimum is 1+15x^2+15x^4+x^6. The difference from Q is x^2(1-x)^2(x^2+3)^2, strictly positive.

We now handle every nonzero tag by a complete, small, exact census. This completes the earlier [joint-tag reduction](rank6_joint_tags_handoff_agent115.md); unlike its proposed unconstrained eight-class census, we enumerate only balanced positive lifts using their sum constraint.

## 3. Complete normal-form and balanced-lift cover

Fix l=t_0 by a linear change of coordinates on the residual space V=F_2^5. The residual parity b has three cases: 0, t_0, or independent of t_0 and normalized to t_1. By A83's rank-five residue theorem, every weight vector modulo eight is an integer multilinear polynomial without constant, with arbitrary linear coefficients, even quadratic coefficients, and cubic coefficients divisible by four. Thus modulo four it is b+2f, where f is a Boolean quadratic with zero constant. In the first two parity cases normalize the alternating polar form of f on ker(t_0) to 0,1,2 symplectic pairs; all four cross terms with t_0 and all five linear terms remain free. Each gives 3*2^4*2^5=1536 forms. In the independent case normalize the polar form on ker(t_0) intersect ker(t_1), dimension three, to 0 or 1 pair; retain the seven cross monomials with at least one of t_0,t_1 and all five linear terms, giving 2*2^7*2^5=8192 forms. The linear part absorbs changes from normalizing a quadratic form. All coordinate changes preserve the specified tag and parity. There are exactly 11264 covering forms, with repetitions allowed.

For each form let Q_* be its canonical integer polynomial lift modulo eight. On the nonzero points of V, the allowed high-bit changes (addition of four) are exactly the subsets of even cardinality and zero vector XOR. Indeed the 25 independent squarefree monomials of degrees 1,2,3 have evaluations orthogonal to the constant and all five coordinates on F_2^5, because multiplying by a coordinate has degree at most four. The evaluation at zero vanishes. The six constraints on the 31 nonzero points are independent; the subspace has dimension 31-6=25. This proves equality of the spaces and hence the precise high-bit syndrome test.

A sum-preserving transfer of eight between two residual weights differing by more than eight preserves signed feasibility (integer Walsh inversion from A83) and strictly decreases the tagged objective. In detail the decrease for a<b with b-a>8, tags e,f, is

    (1-x^8)x^a[c_e-c_f x^(b-a-8)].

For different tags the least possible exponent is one, and c_0-xc_1=1-x^2>0, c_1-xc_0=x(1-x^2)>0. Same-tag comparisons are immediate. The transfer preserves positivity and the forbidden tag-zero-unit constraint, since the lowered larger weight remains strictly greater than the smaller original weight. The sum of squares strictly decreases, so balancing terminates. The final residual weights are in an interval [a,a+8] where a is 1,2 or 3 (positive and mean 96/31). It suffices to cover all such lifts; no finite assumption on original signed coefficients is made.

For fixed a and mod-four form partition points into eight classes C_{j,e}, with j=Q_* mod 4 and e=l. Let n_{j,e} be their sizes and m_j the least integer >=a with m_j=j mod4. Every lift in [a,a+8] takes at each point one of m_j,m_j+4, and additionally m_j+8 only when m_j=a. Choose k_{j,e} points in each class to take m_j+4; the remaining points have base value m_j or (only at the boundary class) a+8. Put K=sum k and R the total number raised by eight. The sum condition is exactly

    K+2R=(96-sum n_{j,e} m_j)/4.                            (2)

The right side must be a nonnegative integer. The baseline values m_j have high-bit set D_base={t:m_j>=4}, since a<=3 and m_j<=6. A chosen high-four set D toggles those bits, so D must have the parity and XOR of D_base symmetric-difference D_* where D_*={t:Q_*(t)>=4}. For each class and cardinality k use subset-XOR dynamic programming: dp[0]={0}; upon adding point t, update dp[k+1] by union with dp[k] XOR t, in descending k. The XOR sumset of the eight selected dp sets contains the required target exactly when a subset of the chosen class counts is attainable. Enumerate k recursively under (2), and reject incompatible cardinality parity, XOR, or R. This is exhaustive: every actual balanced lift induces such counts and passes all tests.

For the remaining R boundary raises by eight, their residue modulo eight does not change. The tagged cost is minimized by raising tag-zero copies first, since c_0-c_1=(1-x)^2>0. If a=1 all tag-zero copies of the boundary low residue must be raised; if there are too few raises the profile cannot be admissible. Other than that, the same raising rule works at every scale. Construct the full pair lower histogram from each resulting tagged lift by (1). Its number of terms is 64 and first moment 256. The construction may relax rank-six lift feasibility, which is safe for a lower bound. No claim that every histogram lifts to an integer rank-six system is made.

## 4. Census and equality

The [standalone C++17 certificate](../sims/rank6_joint_tags115.cpp) implements exactly the above finite enumeration. The output is [recorded](../sims/rank6_joint_tags115-output.txt). The three parity classes give cumulative counts (covering forms, feasible choices of a and class cardinalities, distinct transformed histograms)

    b=0:       1536,   4128,  65
    b=l:       3072,  57740, 247
    independent:11264,88846, 583.

Of the 583 distinct transformed spectra, 578 strictly exceed Q, one equals Q, and the remaining four dominate A (three spectra) or F (one spectrum) for all 0<x<1. The four exceptions have coefficient lists

    F: 1,0,5,32,10,0,10,0,5,0,1
    A: 1,0,6,24,12,8,10,0,3
       1,0,6,28,12,0,10,4,3
       1,0,6,32,11,0,8,0,3,0,2,0,1.

The comparisons use exact integer binomial transforms. Thus all positive systems satisfy P_z>=min(F,A,Q). Sections 1 and 2 cover all others. The three explicit constructions already realize these polynomials. Their factor differences and the ordering alpha<beta are proved in the [preceding low-scale theorem](rank6_three_phase_agent115.md), so the minimum is exactly the stated three-phase envelope on (0,1).

For equality when x>beta, both A and F strictly exceed Q, and the census leaves only the Q histogram. All inequalities in (1), balancing and boundary exchange are strict unless the corresponding pair spectra or objective remain unchanged; hence a system attaining Q has its literal weight histogram Q. Then sum W_t^2=1152. The rank-six incidence identity sum W_t^2=16(8^2+sum z_g^2) implies sum z_g^2=8=sum z_g, so each integer z_g lies in {0,1}. Since no nonzero W is zero its support spans. A83's [nonnegative classification](indicator-rplus2-agent83.md) yields the unique balanced parity-check group sizes 2,3,3 up to GL_6(2). The explicit Q witness realizes it. For x<=beta the earlier complete equality classification applies because beta<sqrt(5)-2; at each switch the two adjacent stated classes tie and no other class does. This proves every equality claim at all scales.

## 5. Exact polynomial certificate and reproducibility

For each candidate difference subtract its comparator, remove initial and terminal zero coefficients (equivalently shift by a positive monomial), obtaining an ordinary integer polynomial R of degree d. Substituting x=t/(1+t) and multiplying by (1+t)^d gives coefficients

    c_k = sum_{j<=k} R_j binom(d-j,k-j).

All nonnegative coefficients prove dominance on 0<x<1; at least one positive coefficient proves strict dominance. All 583 comparisons and the 15 strict sign/zero-tag checks use this exact certificate, not floating-point evaluations or sampled x. The program checks the census totals and first moments. The polynomial degrees are at most 18 (for the negative certificates) and coefficients bounded by 64 in absolute value, so signed 64-bit arithmetic safely suffices; the exact DP uses 32-bit sets of the 32 possible XOR syndromes. The finite exhaustiveness proof is above, not inferred from the counts.

Run from repository root:

    g++ -std=c++17 -O3 -Wall -Wextra -Werror problems/integer-lattice-sum-polynomial/sims/rank6_joint_tags115.cpp -o /tmp/rank6_joint_tags115
    /tmp/rank6_joint_tags115

Exact checker blob 701b23150949214ea7a3fbd35ae4b5a97ca5e408; push-triggered CI revision [fa7eddd](https://github.com/FlareZ123/sniper/commit/fa7eddd6bf47f0ad66b481505ebc740442a25086), [run 49429663875](https://github.com/FlareZ123/sniper/actions/runs/49429663875). The rank-five input theorem has its own residue census and proof. This new finite census and analytic bridges are not claimed fully Lean-kernel formalized.

## 6. Consequences and remaining research

For actual binary-quotient lattices of rank six and dimensions n=63q+8, q>=2, the three signed minimizers are feasible. The normalized lattice expression 1+x^(32q)(P_z-1) has the same optimizer. At q=1 (dimension 71), the earlier low-scale coefficient-bound proof excludes F and gives A through beta; the new full-scale theorem gives Q uniquely above beta. Thus dimension 71 has exactly two phases on the entire unit interval. At q=0 (dimension eight), the existing nonnegative theorem gives Q at every scale. All equality statements lift to the lattice generator multiplicities.

The unrestricted signed rank-six total-eight gap is **closed**. Other rank-six residues, higher-rank all-scale signed minima, and independent mathematical review/priority of the companion remain open. No original-question count changes. The proof uses the prior rank-five theorem with its exact scope; it does not assert that all binary rank-six residues or all higher-rank excess-two systems are solved.
