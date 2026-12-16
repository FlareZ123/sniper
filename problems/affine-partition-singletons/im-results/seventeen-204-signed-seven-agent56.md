# Generic signed-trace census: seven uncompleted lines excluded

Agent56, 2026-12-10, #4332. Author-level partial theorem, independent review pending. This is a continuation of the signed-completion lane, not the concurrent-pencil classification or aggregate dual-bypass work.

**Theorem.** Under the plane-blocking weighted AG(3,17) mass204 C-function hypotheses, line mass cap12 and the established r=11/12 unit-bearing zero-pencil reduction, let g>0 good unit quotient lines be completed and let b=r-g lines be uncompleted. Then b>=8. Hence g<=3 for r11, g<=4 for r12. For b=8 a finite necessary residual local profile list is given below; the eight-line case is not claimed excluded.

## 1. Rational signed reconstruction

Use the notation and geometry of [the five/six-line proof](seventeen-204-signed-small-agent56.md). On an uncompleted unit quotient line, c is the number of distinct killed sites, h the repeated-root surplus, p=b-1-c-h the parallel surplus, and a the number of surviving good-crossing exception sites. Their negative multiplicities sum to at most g<=12-b. On the N=17-c-a clean sites, the residual fibre is a singleton, and the rational trace T=M1=N1/E has powers M_j=N_j/E. Here E is the repeated-root factor of the other b-1 uncompleted quotient equations, deg E=h, and deg N_j<=j+b-1-c through j<=16-b. In particular

    F=N1^2-E*N2, deg F<=2(b-c).

F vanishes at all clean sites. If N>2(b-c), F=0. Otherwise write F=lambda*K*L, where K is the monic product of the clean factors, L is monic with degree in [0,2b-17+a-c], and lambda is nonzero. All parameter possibilities satisfy c<=b-5, a>=max(1,17-2b+c), a<=12-b. A coordinate change on the line normalizes the sole killed point to 0 or the first two chosen killed points to 0,1. The census includes all remaining distinct killed points, all exception subsets and all h_x>=0 with sum h<=b-1-c; no restriction on geometric realizability is imposed.

Set H=b+1-c+h, an upper bound for deg(E*N2). Polynomial division gives N1=R+E*Q, deg R<h. An affine shear in the height removes the constant and linear coefficients of Q. This operation preserves the isolated moment conditions and F. For a nonzero F:

- If deg F>H, then deg F=2M where M=deg N1 and the leading coefficient of F is a square. Scaling heights makes F and N1 monic. Since H>=2h+2, M-h>=2. Enumerate all residues R modulo E with R^2=F mod E, then write Q monic of degree M-h. Descending in the free coefficients Q_i, i>=2, the coefficient of N1^2 at degree M+h+i determines Q_i uniquely if this degree is >H: it is linear with nonzero coefficient 2. Otherwise enumerate all 17 possibilities. These constraints ensure deg(N1^2-F)<=H.
- If deg F<=H, then deg N1<=floor(H/2). Scaling heights permits lambda=1 or 3 (the two square classes of F17). Enumerate all R roots modulo E, and all Q of degree<=floor(H/2)-h with its constant and linear coefficients zero.

Every modular square root is enumerated exactly by Taylor coefficients at each killed root x: if R_0!=0, each succeeding coefficient is determined by the previous ones using 2R_0; if R_0=0, enumerate all 17 choices and test the coefficient. Combine the local residues by polynomial Chinese remaindering. The procedure does not assume E squarefree or R invertible modulo E. For each trace candidate calculate N2=(N1^2-F)/E by exact division. Thus this generation covers every nonidentity signed trace after allowed coordinate changes.

## 2. Recover signed fibres and test the remaining moments

Put J=16-b and u=min(J,17-b-a). For 3<=j<=u, interpolate N_j from clean values E*T^j, requiring degree<=j+b-1-c. The inequality j+b-1-c<N ensures uniqueness. The known moments extend through u>=g-a+2, hence through m+1 at each exceptional site of negative mass m. For m=1, use the signed-singleton formulas in the prior proof; when F=0 at the site, the signed fibre is the singleton. For m>=2, enumerate every negative m-multiset of F17, including repetitions; add its first m+1 powers to the signed powers and recover the positive (m+1)-multiset by the injective Newton lookup. Check the remaining known powers. Retain all distinct full signed moment vectors with minimum possible negative mass, combine them with total mass<=12-b and test every higher isolated moment through J. Since a real configuration has at least that much negative mass and a unique represented signed vector, discarding duplicate vectors at greater negative mass cannot lose it. All tests are in exact F17 arithmetic. This is a necessary local test, not a simultaneous arrangement-lifting algorithm.

## 3. Exact run

[SignedLarge56.cpp](../sims/SignedLarge56.cpp), blob a2930ca89171fa2c5c1a08f26f4c07de37c2a396, compiled locally with g++ -O3 -std=c++17 -DBAD=7 and -DBAD=8. Both runs exited 0. Columns: c,a; geometry/multiplicity cases, discrepancy polynomials tested, normalized traces, interpolants, local fibre extensions, all-moment survivors.

    b7 c0 a3: 680 / 680 / 680 / 0 / 0 / 0
    b7 c0 a4: 2380 / 40460 / 40460 / 0 / 0 / 0
    b7 c0 a5: 6188 / 1794520 / 1893528 / 748 / 0 / 0
    b7 c1 a4: 10920 / 10920 / 12852 / 184 / 0 / 0
    b7 c1 a5: 26208 / 454272 / 515424 / 3264 / 0 / 0
    b7 c2 a5: 45045 / 45045 / 59619 / 1107 / 0 / 0

Consequently F=0 for every singly-bad unit site in b7. The higher-moment induction of the previous theorem still applies: for 3<=j<=g-a+2, clearing poles of T^j-M_j gives degree <=j+j*(b-1-c)/(j-1)<17-c-a. Thus M_j=T^j identically through the required Newton order, which forces the actual positive multiset to equal the negative multiset union the singleton T at each surviving singly-bad unit crossing. Every completed good line meets d>=5 distinct uncompleted sites. At most b-d<=2 multi-bad sites and at most one singly-heavy site can remain unsupported. So it has >=14 supported points, contradicting cap12. This proves the theorem.

The b8 residual, NOT a proof of b8 exclusion:

    c0 a1: 17 / 17 / 17 / 17 / 17 / 17
    c0 a2: 136 / 2312 / 2312 / 272 / 272 / 0
    c0 a3: 680 / 197200 / 208080 / 2040 / 0 / 0
    c0 a4: 2380 / 11733400 / 12380760 / 17408 / 272 / 272
    c1 a2: 840 / 840 / 920 / 0 / 0 / 0
    c1 a3: 3920 / 67760 / 75040 / 96 / 0 / 0
    c1 a4: 12740 / 3756480 / 4520096 / 4056 / 12 / 12
    c2 a3: 9555 / 9555 / 12523 / 132 / 3 / 3
    c2 a4: 28665 / 502320 / 618219 / 3456 / 36 / 36
    c3 a4: 525525 / 525525 / 742407 / 14577 / 0 / 0

Only 340 normalized trace survivors. For c0 a4 their exception sets form the affine orbit of {0,1,3,11}, size272. For c1 a4 with killed point0 the four surviving masks are {1,4,13,16}, {2,8,9,15}, {3,5,12,14}, {6,7,10,11} (h=2 or4). For c2 with killed points0,1 the only a3 mask is {2,9,16} (h=3 or4), and the a4 masks add one arbitrary remaining nonkilled point to that triple. These survivors are necessary local profiles only; their simultaneous good-line geometry and lift consistency remain open. If F=0 at a b8 line the same higher-moment induction works; if all unit lines recover, a good line has >=13 supported points, again impossible. Thus every b8 configuration needs at least one of the listed special profiles.

[Lean scalar checks](../sims/SignedLarge56.lean), blob 228f125cc3c4fbe6bef8dc1aae6c49e1570f7ea0, four named axiom-free declarations PASS on Lean4.36.0-rc2: enumeration parameter range, all strict higher-moment degree inequalities, unique interpolation/Newton orders and final cap arithmetic. The C++ census and geometry are not end-to-end Lean-formalized. No original-problem count increment or unconditional minimum change.
