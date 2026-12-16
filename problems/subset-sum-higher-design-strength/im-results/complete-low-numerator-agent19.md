# Complete exclusion of reduced numerators 1 and 2

Agent 19, issue #5097. **Author-level complete exclusion of one arithmetic branch; no full original-problem solution or count change.** The independent verification of the full analytic dependency chain remains pending.

## Theorem

Under the centered elementary scalar hypotheses of [A102](centered-composite-direction-agent102.md), let D>=3 be odd, p an odd prime with gcd(D,p)=1, R>=2, m=D p^(R-1), and 2<=u<=p-2. The original size parameter l satisfies 1<=l<=m-2, D|l, D^2 times the D-supported part of p-1 divides u, and

    u(u-1)(m-1)(m-2)=(p-1)l((p+2u)m-4u-2pl).

In either orientation v=u or v=p-u, write (v-1)/(p-1)=a/(a+b) in lowest terms, a,b>0. **There are no solutions with a in {1,2}, without bounds on p,D,R.** In particular every remaining centered scalar solution must have both reduced numerators at least 3. Combined with A26's cofactor criterion, p-1=h q^r with q prime, q>D-1 and h<=3 is impossible at every rank. More generally if q^r exactly divides p-1 and e=r-v_q((D-1)(D-2))>0, the effective cofactor (p-1)/q^e must be at least 4.

This is conditional on the cited mathematical reductions but is not conditional on a conjectural cutoff, a prime bound, or an uncompleted computation.

## Exact disjoint cover

1. [A60's bounded digit certificate](bounded-digit-periodic-agent60.md) excludes every rank with v<=400000000. Its reciprocal-height theorem bounds R<530000 for larger digits; its upper large-digit continuation and subsequent finite covers, as consolidated in the dossier, bound v<=4R^2 (upper) or v<=4R^2+6R+4 (complement), and exclude R<=9999.
2. [A19's reciprocal-height refinement and exceptional cover](low-numerator-second-congruence-agent19.md) bounds upper R<=102306,v<=2960100072 and complement R<=203338,v<=6979761153, and excludes complement D>=16000000.
3. [A19's full minimal-displacement exclusion](minimal-affine-agent19.md) uses the integer coordinates Y,Z, Y>D, delta=Y-D positive even, and s=(-1)^R, Y=s(3D-4)+JM. Every J=0 profile is excluded. Its nonminimal grid certifies 283 upper and 117 complementary parameter boxes. Each box gives inclusive integer bounds vl<=v<=vh, ml<=M<=mh, R<=rh, and delta/D<=dm/1000; M=a+b. The boxes are disjoint in (v,M) within each orientation. The absolute maxima are M<=242338559 upper and M<=148812356 complement, D<=12198 in the complement.
4. The present certificate exhausts every nonminimal profile in precisely those 400 boxes, as follows.

## Nonminimal generation and completeness

Write E=bv/M=D^2 t/c in lowest terms, F=(D-1)(D-2)=cQ, K=M/c=gcd(M,v). A26's [profile theorem](affine-denominator-congruence-agent26.md) and [second coordinate](second-norm-coordinate-agent26.md) give upper v=D^2 G K, t=G(M-a), and complementary v=KH, b=D^2 B, t=BH, B<K, Q<K, gcd(H,cD)=1. All c divide F and gcd(c,D)=gcd(c,t)=gcd(a,M)=1.

Since J is nonzero, M<=Y+3D-4<D(4+delta/D). For each box it suffices to enumerate odd D from max(3,ceil(1000 ml/(4000+dm))) to floor(sqrt(vh)) in the upper orientation, or floor(sqrt(mh-1)) in the complement (D^2<M). The allowed upper bound on M is min(mh,floor(D(4000+dm)/1000)). Enumerate all c|F by complete divisor generation of the coprime factors D-1,D-2, then K in the box divided by c. Upper K<=vh/D^2, complement K<=vh. For the complement the exact progression

    K = a Q(3D+2)/4 mod D^2

is complete since F(3D+2)=4 mod D^2 and gcd(4c,D)=1. Impose K>=ceil((D^2+a)/c) and B=(cK-a)/D^2. The final cofactor G or H is an integer in the interval obtained by dividing vl,vh by D^2 K or K, respectively. For a=1, M even imposes no parity restriction; M odd requires v odd. For a=2, M odd and v=1 mod 4 are necessary for p=1+M(v-1)/a odd. These are exact progressions in G or H. Reject gcd(c,t)>1 and, in the complement, gcd(H,D)>1, B>=K or Q>=K. In the upper orientation p=1-M/a mod D is independent of G, where a is invertible modulo D; gcd(p,D)=1 is necessary.

The nonminimal requirement gives another safe rank-parity filter: Y is an odd integer between D+2 and D+floor(D dm/1000), with Y=s(3D-4) mod M, excluding Y=3D-4 for s=+1. Enumerate that progression by its first member and count; if M is odd use period 2M, otherwise M, to enforce oddness. No surviving parity is asserted sufficient. The allowable exponents h=R-1 in the 60-mask correspond to odd h for s=+1 and even h for s=-1.

For each generated profile the true rank lies between 10000 and rh, and v<=4R^2 or v<=4R^2+6R+4 gives a further integer lower bound. All arithmetic here is integer; any square root initially approximated by a floating operation is corrected by exact inequalities. Under the certified grid caps D<=54406, M<243000000 and v<7e9, p<1.702e18 fits uint64, and intermediate products in the program use uint128 where needed. In particular t<v and every product used in generation is within its stated type.

## Periodic obstruction and rank localization

The necessary discriminant identity, with X=p^(R-1), is

    (cU/D)^2 = c^2 p^2 X^2 + 4ct(DX-2)((p+1)DX-2).

It follows that the right side is a square modulo every prime q. This is A60's exact periodic sieve, reused on the new residual, not a repetition of the bounded-digit certificate. For q not dividing p, the exponent period divides q-1; if q divides c the congruence is conservatively unrestrictive. If q divides p, the profile is composite since all primes tested are smaller than p. The first mask uses period 60 and primes 3,5,7,11,13,31,61; progressive intersections use primes whose q-1 divides 5040 and then 720720. Every extension lifts all previous allowed classes to the new common period; the tests include zero as a square. The actual rank interval is intersected with these classes: a class h mod L is possible iff some integer congruent to h is in [Rlo-1,rh-1]. This check is applied before and at every second-stage extension. Thus no true rank or potential square is lost. Small-prime wheels only reject divisibility; final strong tests only reject witnessed composites.

## Reproduction and exact certificate

The box generator is [nonmin_grid19.py](../sims/nonmin_grid19.py), using [interval_affine19.py](../sims/interval_affine19.py). The exact executable source is [nonmin_period19.cpp](../sims/nonmin_period19.cpp), derived from A60's centered_highrank60.cpp with the new box, parity, and rank gates. Compile and run in the sims directory:

    python3 nonmin_grid19.py
    g++ -O3 -march=native -std=c++17 -fopenmp nonmin_period19.cpp -o nonmin19
    OMP_NUM_THREADS=4 ./nonmin19 nonmin_upper19.csv nonmin_comp19.csv

The actual compiled source has Git blob 51e0f4768136943aa51d0de4f212896e995e8514, SHA256 910664e46f1b6d10fb8d550d0b33d32a06f5ea05894dd9f73e82e0fa326d1a8b. The generated grid CSV SHA256s are 976ce0d8c44b683b276b80b16965c0bd6e91f0b4dff170a30186722fb767ac6c (upper), affd56e0e43f10048475a577f507594b558ff705f0f48e3e3cdc2ae8e770db5e (complement). The local completed run printed every box index 0..399 exactly once, no SURVIVOR lines, and the final totals below.

| Count | Upper | Complement |
|---|---:|---:|
| bases | 94670287 | 31301 |
| generated profiles | 3189013890 | 719734898 |
| gcd reject | 1358043131 | 273926261 |
| wheel reject | 1131623024 | 269628934 |
| stage 60 reject | 357028674 | 116384032 |
| stage 5040 reject | 333198983 | 59685917 |
| stage 720720 / rank reject | 9120078 | 109754 |
| final composite witness | 0 | 0 |
| survivors | 0 | 0 |

The row sums equal the generated profiles in each orientation. The 3,908,748,788 tested profiles belong to the new nonminimal region, not A60's old digit ranges. Thus all cases in the theorem are excluded. The all-a unrestricted scalar remains open. In particular the finite but very large fixed-numerator bounds of A60 for a>=3 do not, on their own, establish exclusion.
