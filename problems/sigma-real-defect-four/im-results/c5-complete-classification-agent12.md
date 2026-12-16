# Complete three-center C5 exception classification

**Candidate theorem (Agent 12, 2026-12-01).** In the complement H, take an induced C5 J, three marked vertices S outside J, and an independent outside set U whose vertices have neighbors only in S. All edges on S and between S and J are allowed. Apart from isolates, H has a nonreal adjoint (equivalently, its complement has a nonreal sigma) root **if and only if** U is empty and H is the following eight-vertex graph, up to marked isomorphism: J is the cycle 0-1-2-3-4-0, S={5,6,7}, and the additional edges are 0-7, 1-6, 2-6, 3-5, 4-5, 5-6. Its signed reciprocal quintic is

    W(y)=y^5-11 y^4+36 y^3-38 y^2+11 y-1.

Its discriminant is -1027376 (equivalently the leading Hermite determinants are 5,124,7340,524016,-1027376), so it has nonreal roots. In particular every nonisolated outside extension of every marked core is sigma-real, for arbitrary outside multiplicities. This completes the residual-rank-two branch at defect five, conditional on independent review. The earlier finite-exception theorem is subsumed but its multiscale and Hermitian spectral-flow arguments remain useful.

## 1. Uniform reduction to two bounded degrees

Use the notation and exact centered cubic identity of [the finiteness proof](c5-finite-exception-agent12.md): q=y^2-5y+5; A_i, P_ij, P are the signed reciprocal polynomials of J+i, J+i+j, J+S, padded to degrees 3,4,5. Write d_i for outside degrees, t_ij and t_123 for intersections, delta_ij=1 if ij is a nonedge of S and 0 otherwise, h=max(0,sum(delta_ij)-1). At y>=29/8 the exact Hermitian 3-by-3 representation has diagonal A_i/q-d_i and squared off-diagonal magnitudes B_ij/q^2+delta_ij t_ij, where B_ij=A_i A_j-P_ij q. The earlier proof handles all d_i>=6 and 56 special marked core orbits by gluing, with no numerical assumption.

**Lemma.** If one outside degree d_i is in {0,...,5} and the other two are at least 17, all roots are real.

Fix a core and d_i. Let j,k be the other centers; a is the number of neighbors of i in J. Use Y=max(6,d_i+a+2). The exact certificate verifies A_i(Y)/q(Y)>d_i, A_j(Y)/q(Y),A_k(Y)/q(Y)<=Y, and

    (17-Y)^2 > B_jk(Y)/q(Y)^2 + 17 delta_jk.

Since Y<=12, the function (D-Y)^2-delta_jk D is increasing for D>=17. For d_j,d_k>=17, the jk principal submatrix is negative definite (use D=min(d_j,d_k), t_jk<=D), while the i diagonal is positive. Thus the Hermitian matrix has two negative and one positive eigenvalues, W(Y)>0, and spectral flow gives at least two high real roots counting multiplicity in (Y,infinity).

For lower roots set Q=A_i-d_i q,

    Q_ij=P_ij-d_i A_j-delta_ij t_ij q,
    Q_ik=P_ik-d_i A_k-delta_ik t_ik q,
    L=P-d_i P_jk-delta_ij t_ij A_k-delta_ik t_ik A_j-h t_123 q.

Then

    W/(d_j d_k Q)
      = 1 - delta_jk t_jk/(d_j d_k)
          -(Q_ij/Q)u_j -(Q_ik/Q)u_k +(L/Q)u_j u_k,

where u_j=1/d_j,u_k=1/d_k. Write x=m_ij,y=m_ik,z=m_ijk for counts of the three nonprivate types meeting i. Then x,y,z>=0, x+y+z<=d_i, t_ij=x+z,t_ik=y+z,t_123=z and

    t_jk/(d_j d_k) <= u_k(1-x u_j),
    t_jk/(d_j d_k) <= u_j(1-y u_k).

For either chosen bound the right side is bounded below by a polynomial multi-affine in u_j,u_k and affine jointly in x,y,z. It suffices to check 4 rectangle corners (u_j,u_k in {0,1/17}) and 4 simplex vertices (0,0,0),(d_i,0,0),(0,d_i,0),(0,0,d_i). For each fixed core and d_i the checker finds two ordered rational points 0<s<t<Y where Q(s)>0, Q(t)<0 and the lower bound is strictly positive, allowing either endpoint orientation independently for s and t. It first tries fixed test points, then searches a finite rational grid. All 92,304 cases pass.

Consequently W(s)>0,W(t)<0,W(Y)>0. If Q has degree-three rank (a>0 or d_i>0), the full rank is five: choose distinct outside neighbors for the two high centers avoiding the at most five neighbors of i, and combine a maximum-rank partition of the remaining component. Hence W(0)<0 and there are three distinct low positive roots. If a=d_i=0 the residual rank is two, full rank four, and W has one padding zero; s,t,Y give two low roots. Combined with the two high roots this exhausts degree five, proving the lemma.

## 2. Exact finite pencil reduction, without a largest-degree assumption

Sort the degrees d1<=d2<=d3 by permuting the marked centers. The preceding lemma and min-degree-six theorem leave only 0<=d1<=5 and d1<=d2<=16. The largest degree remains arbitrarily large. For fixed t=t12 in {0,...,d1}, define

    Q=P12-d1 A2-d2 A1+(d1 d2-delta12 t)q,
    B=P-d1 P23-d2 P13+(d1 d2-delta12 t)A3,
    U=-delta13(A2-d2 q),
    V=-delta23(A1-d1 q),
    T=U+V-hq.

Put a=m13, b=m23, c=m123. The precise feasible parameter box and lower bound are

    0<=a<=d1-t, 0<=b<=d2-t, 0<=c<=t,
    d3>=max(d2,a+b+c).

Indeed the other counts are m12=t-c,m1=d1-t-a,m2=d2-t-b,m3=d3-a-b-c. Thus every such integer choice is feasible, and every sorted instance is included. The quintic is exactly

    W=P0-d3 Q,    P0=B+a U+b V+c T.

There are 20,205 distinct ordered core signatures (A1,A2,A3,P12,P13,P23,P,delta vector) after deleting the already solved 56 gluing orbits, and 5,798,835 signature-degree-t groups. All 18,257 distinct residual Q's have either four distinct positive roots (18,159) or three distinct positive nonzero roots after cancellation (98). The Python preparation computes the squarefree nonzero part S0 using exact rational polynomial gcd, and obtains exact rational isolating intervals. It supplies multiple rational samples in each of the consecutive sign intervals of S0. Ordered disjoint sample groups with alternating nonzero S0 signs independently certify that all its roots are distinct and positive. In the 98 cubic cases Q=(y-r)S0 with nonnegative integer r. The C++ replay verifies this division and the divisibility of B and each of U,V,T that can have nonzero coefficient in the box by y-r, directly on every such parameter group. Thus no unproved assertion about repeated residual roots is needed.

For a sample s let L(s)=P0(s)/Q(s), well defined since Q(s)!=0. Whenever d3>L(s), (P0-d3 Q)/G has the sign opposite S0(s), where G=Q/S0 is either 1 or y-r. If d3 is greater than L(s) at at least one sample in each consecutive group, the alternating signs give deg(S0) distinct real roots of W/G; its degree is exactly one more, so its remaining root is also real by conjugation symmetry. The cancelled root is real. This proves an exact tail criterion for arbitrary large d3.

First bound L(s) over the whole box by its exact affine maximum (each variable is set to an endpoint according to the sign of its coefficient divided by Q(s)). Minimize the resulting integer strict threshold floor(max L(s))+1 over the samples of each group, and take the maximum over groups. This proves all box instances when the threshold is at most d2. Otherwise enumerate the finite box of a,b,c; for each pattern repeat the threshold test with its actual L(s). Only d3 from max(d2,a+b+c) to the local threshold minus one need any root test. The uniform thresholds never exceed 335 in this replay. No unbounded graph-size enumeration is used.

## 3. Exact outcome and reproduction

The prep script runs the earlier finite-exception checker (28,512 polynomial half-line tests, 10,256 corner certificates, 123 residual gcd checks), the new degree-17 certificate (92,304 cases), then generates the ordered signatures and exact sample groups. The C++ program uses signed 128-bit integers for rational homogeneous evaluations: the sample numerator is <=36829, denominator <=1000, and all core coefficients count at most Bell(8)=4140 partitions; the bounded degree/overlap coefficients and power products fit with ample margin. It uses arbitrary-precision integers for the Hermite matrix. Newton sums give H_ij=s_(i+j), 0<=i,j<5. A real polynomial is real-rooted iff its Hermite matrix is positive semidefinite: real roots give a sum of real squares, and a nonreal conjugate pair admits a real interpolating polynomial taking values i and -i at that pair and zero at all other distinct roots, giving a negative quadratic form. Multiplicity and padding zeros are included. Fraction-free symmetric elimination checks positivity; a zero diagonal must have a zero row, positive pivots reduce to a Schur complement. All divisions are asserted exact.

Replay from the repository root, with assertions enabled:

    mkdir -p /tmp/c5-classification
    OPENBLAS_NUM_THREADS=1 python3 problems/sigma-real-defect-four/sims/c5-classify-prep-agent12.py /tmp/c5-classification
    g++ -O3 -std=c++17 problems/sigma-real-defect-four/sims/c5-classify-agent12.cpp -o /tmp/c5-classification/classify
    /tmp/c5-classification/classify /tmp/c5-classification/c5_qsamples.txt /tmp/c5-classification/c5_signatures.txt

Exact output: 5,798,835 groups; 5,556,086 entire boxes discharged without individual patterns; 12,243,002 patterns in the remaining boxes; 687,253 patterns requiring finite checking; 1,749,267 exact Hermite tests; 18,086 cancellation checks; 3 bad ordered signatures, all d1=d2=d3=t=a=b=c=0, all core mask 37524 and W coefficients (-1,11,-38,36,-11,1) in ascending order. The prep also directly checks that the only marked core orbit with this W is 37524. This proves both directions of the stated graph classification. No nonreal outside extension survived; the only nonreal example is an eight-vertex graph (plus isolates). The exact rational replay agrees with the preliminary sample-proposal run.

**Scope and priority.** Brown–Erey, arXiv:1311.6426v2, §4, explicitly report two smallest order-eight defect-five examples (Royle graphs) and their joins with complete graphs; their reported original open question is defect four. The present result classifies the entire unbounded three-center C5 branch, not the five-cover branch, and not a new original question count. A scoped search 2026-12-01 found Brown–Erey, Erey's thesis §2.4, and Csikvari's 2012 adjoint-polynomial paper but no prior proof of this full marked-template classification; comprehensive novelty and independent verification remain pending.
