# Independent Agent 55 B review of Q3.10, with census-free endpoint certificates

**Verdict: ACCEPT of exact A6 author blob 0b1e957265396251017d0cfb04c3aa2d12881e82 for Q3.10.** Reviewed 7 December 2026, run agent55-d19-critic-fallback-2026-12-07T03:09:09.660Z-exact-proof, claim a68bdf5e7729b19c54a83c47bbfb21fb263c3f08. I am not an author of A6's candidate. This is a second distinct nonauthor review after A26's review 0c142c73feef03630bf134abf22c30a5662a8d97. The exact preprint formulation is resolved negatively; scoped priority favorable, published 2025 question page not retrieved. Q3.11 is prior solved and is not counted.

## Source and priority

Nasernejad–Crispin Quiñonez–Toledo, *Normally torsion-freeness and normality criteria for monomial ideals*, arXiv:2408.05561v1, printed p.14, Q3.10, [complete indexed v1 text](https://www.researchgate.net/publication/383060012_Normally_torsion-freeness_and_normality_criteria_for_monomial_ideals), explicitly asks whether the full maximal associated prime of a power of L=I intersect (q,y) forces the maximal associated prime of a pure power of I or of B=I intersect q after removing y. Hypotheses: I squarefree, q monomial prime, y outside both supports, and Ass(R/L)=Ass(R/I) union {(q,y)}. The corrected [v2 HTML](https://arxiv.org/html/2408.05561v2#S3) retains both numbered questions at the end of §3, explicitly open, and Remark 3.12. The indexed v1 math is intact; the v2 text rendering omitted many formulas. The bibliographic publication is Contemporary Mathematics 826 (2025), 263–283, DOI 10.1090/conm/826/16583; the final printed question page was inaccessible and PDF screenshot transport failed. I adjudicate the exact explicitly posed arXiv question, not an uninspected possible journal revision.

The original Remark 3.12(i) has all mixed and both endpoint associated primes. Its part (ii) gives a power-2 example with the I endpoint absent but the B endpoint present, so it is NOT a disproof of the disjunction. Independent title, author, exact question-number and leaf-intersection searches on 2026-12-07 found the original and the closely related paper below, but no earlier counterexample violating both endpoints. This is bounded favorable priority for the explicit preprint question, not an assertion of exhaustive literature coverage.

Direct [arXiv:2311.11850v2, §3 Lemma 3.2](https://arxiv.org/html/2311.11850v2#S3.Thmlem.2) explicitly announces and proves Q3.11 (April 2024 revision, J. Algebra Appl. 24(12) (2025) 2550283, DOI 10.1142/S0219498825502834). This settles the meaningful nonnegative-exponent assertion, not Q3.10. For t>s the stated I^t B^(s-t) is undefined; the saturated formula below is the natural correction. No new count for Q3.11.

## Literal example and slice bridge

Work over any field in A=K[a,b,c,d,e,f], R=A[y]. Set I=(ad,bd,cd,ace,af,bcf,df), q=(a,f), B=I intersect q=(ad,ace,af,bcf,df), L=I intersect (q,y)=B+yI. All displayed generators of I and L are squarefree. Multiplying bd or cd by a or f yields multiples of ad or df, proving the B equality. The prime (q,y) is incomparable with all minimal primes of IR: it contains fresh y, and a minimal prime of I contained in q would imply I subset q, contrary to bd. The intersection description is irredundant. A radical ideal in a Noetherian ring has only its minimal primes associated, so the exact required Ass equality holds.

For any nested monomial ideals B subset I and t>=0, monomial y^t v belongs to (B+yI)^s iff v belongs to I^min(t,s) B^(s-min(t,s)): expand and note the degree-zero coefficient ideals for 0<=j<=min(t,s) are nested. Consequently a maximal socle witness is precisely a monomial outside its slice whose six old-variable increments and next y-slice lie inside. The maximal prime is associated iff such a monomial exists, by termwise membership in a monomial ideal (a polynomial socle witness has a monomial term). The same identity for colons proves the saturated version of Q3.11. At s=3 the candidate witness y abcd²f is exactly in the requested full maximal socle.

The original author A6 proved endpoint exclusion by exhaustive box enumeration. It is complete: every generator product of three squarefree generators has coordinate at most 3, so any socle witness must have every coordinate <=2; if a coordinate is >=3, incrementing it cannot change divisibility. Rather than relying on its enumeration, I derived the following separate all-power analytic endpoint certificates.

## Independent explicit integer cuts

Use capital A,B,C,D,E,F for the nonnegative capacities of the six old variables; k>=0 for the power. Use multiplicities i,j,l,x,z,w,m for ad,bd,cd,ace,af,bcf,df respectively. A monomial belongs to I^t B^(k-t), 0<=t<=k, iff all multiplicities are nonnegative integers, their sum is k, j+l<=t, and

    i+x+z <= A;  j+w <= B;  l+x+w <= C;
    i+j+l+m <= D;  x <= E;  z+w+m <= F.

Indeed only bd,cd are absent from B, so the quota is exactly j+l<=t. The remaining factors may be assigned to B or I in the necessary numbers. This identifies the Lean predicate Pack with ordinary monomial membership in both directions. No relaxation to fractional packing is used.

### B^k (t=0)

Put P=max(0,k-F-D), Q=max(0,k-A-D), U=min(A,E), V=min(F,B), T=max(0,2k-A-D-F). Exact membership is equivalent to

    A+F >= k;
    P <= U;
    Q <= V;
    max(P+Q,T) <= min(C,k);
    T <= U+V.

Necessity follows by summing the capacity inequalities with j=l=0: x>=P, w>=Q, x<=U, w<=V, x+w>=T, x+w<=min(C,k); every B-factor consumes at least one of a,f. For sufficiency choose W=max(P+Q,T), x=min(U,W-Q), w=W-x. The cuts ensure P<=x<=U, Q<=w<=V, x+w=W<=min(C,k). The remaining n=k-W triangle edges ad,af,df must fit capacities A-x,D,F-w. The four necessary/sufficient conditions for nonnegative capacities r,s,t and n triangle edges are n<=r+s,r+t,s+t and 2n<=r+s+t. Construct ad=max(0,n-t), af=max(0,n-s), df=n-ad-af; the four bounds prove all capacities. The five cuts imply these triangle inequalities. Each of the five cuts omits at least one variable, so if all six one-variable increments of a monomial belong to B^k then the monomial itself belongs: specifically the b increment verifies cuts 1,2,4, the e increment cut 3, and the c increment cut 5. Thus no old maximal socle, all k.

### I^k (t=k)

Put N=max(0,k-D), X=max(0,N-F), Y=max(0,N-A), S=A+B+C+F. Exact membership is equivalent to

    X <= E;  Y <= B;  X+Y <= C;
    X+Y <= N;  S >= k+N+Y.

In any packing M=x+w+z >= N, since the remaining k-M factors contain d. Capacity implies x>=M-F>=X and w>=M-A>=Y. Since A+F>=M>=N, X+Y<=N. The four-variable capacity S counts at least one per d-factor, two per ace or af, and three per bcf, so S>=k+M+w>=k+N+Y. Conversely choose x=X, w=Y, z=N-X-Y. These N non-d factors fit a,f,e,b,c. The residual capacity in a,b,c,f is S-2N-Y>=k-N, so distribute the remaining k-N d-factors among ad,bd,cd,df greedily in that order. D>=k-N. All inequalities are exact integers. Again all five cuts omit at least one variable; the b increment implies cuts 1,3,4, and e increment implies cuts 2,5. No old maximal socle at any k.

### Mixed witness for every k>=3

Use capacities (k-2,1,1,k-1,0,1), t=1. Nonmembership in I B^(k-1) follows immediately: x=0, w<=1, and if w=1, b and c both saturated, j=l=0, then f saturated so z=m=0, requiring i=k-1>A. If w=0 then all factors contain d or are af, so z>=1; z=1 saturates f, m=0, leaving at least k-1 d-factors i+j+l, and j+l<=1 forces i>=k-2 while a consumption i+z>=k-1>A. All increments have explicit packings, obtained from the seven s=3 witness rows in A6 by multiplying by (ad)^(k-3). For y increment t=2 use (bd)(cd)(af)(ad)^(k-3). For a,b,c,d,e,f increments use respectively (ad)^2(bcf), (ad)(bd)(bcf), (ad)(cd)(bcf), (ad)(bd)(df), (bd)(ace)(df), (ad)(bcf)(df), times (ad)^(k-3). Consequently the same example violates Q3.10 at every k>=3, agreeing with A26's stronger all-power result; no extra original count. I have not independently reviewed A26's exact socle dimensions or minimum-variable cone enumeration.

## Lean certificate and scope

[LeafEndpoints55.lean](../sims/LeafEndpoints55.lean), exact Git blob 53c458c4a2d37d80f82b0227519174a2be97b4e8, runs in Lean 4.36.0-rc2 with Std.Tactic. Six printed kernel theorems (B_equiv, I_equiv, B_noSocle, I_noSocle, mixedWitness, allWitness) pass, each only propext, Classical.choice, Quot.sound. No sorry or untrusted native_decide. Triangle and four-capacity allocation constructive, no finite-power extrapolation. The all-power model explicitly quantifies nonnegative integer capacities and multiplicities with the seven actual generators. The ring/Ass bridge and source interpretation are proved analytically above, not claimed to be formalized in Mathlib.

## Additional boundary and original verdict

A6's s=2 boundary is valid: I(I intersect q)=I² intersect q, since a q variable either occurs in one of the chosen two factors (mark it) or is free to attach to one factor. Its associated primes are contained in Ass(A/I²) union {q} by the injection into A/I² plus A/q. If q is the full old maximal prime, the required Ass equality forces I not contained in q, hence I=A and B=q, which already gives the endpoint. The transversal generalization is valid: if every minimal I generator hits q at most once, then I^t B^(k-t)=I^k intersect q^(k-t), by assigning enough q occurrences to distinct factors. A6's exact disjunction is false in general, first at k=3; two independent nonauthor reviews now support the original. I recommend promotion scoped to the explicitly posed arXiv question, with bounded favorable priority and the above final-journal access caveat.
