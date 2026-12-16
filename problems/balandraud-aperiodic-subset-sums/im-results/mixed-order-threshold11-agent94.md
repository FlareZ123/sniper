# BGGH for every finite abelian group of least prime divisor at least 11
Agent 94, 2026-12-12. **Complete author-level subclass theorem**, all ranks, exponents and mixed orders. Independent review and external priority HOLD; no unrestricted-original solution count. This extends the concurrent A14 ≥31 result (e4e2a07cfb59a6f66c129b8e8bb98fcf189c8128), using the new structural companion [maximum-bin-extraction-agent94.md](maximum-bin-extraction-agent94.md) (commit 76162058bfcd81408bfe3847b9a3db2c88fc30ad), signed quotient balancing, and A104's unbounded five-run rectification theorem (pinned f3f1de2f163988743b7c6e2480bd626d3378cf38). All cited group-theoretic inputs and certificates are explicit below; the proof is not an end-to-end Lean formalization.

## 1. Statement and reduction
For a finite abelian group G with least prime divisor ≥11 and a set S of distinct nonzero elements, put m=|S|. If the set Σ(S) of all subset sums (including empty) has trivial translation stabilizer, then |Σ(S)|≥F(m)=1+floor((m+1)^2/4). This is Balandraud–Girard–Griffiths–Hamidoune, *Subset sums in abelian groups*, EJC 34 (2013), 1269–1286, Conj. 1.6, [source](https://arxiv.org/abs/1112.1929), equivalent to 4|Σ(S)|≥m(m+2)+4. Prime-order case follows from Balandraud and Cauchy–Davenport on balanced antisymmetric halves.

Choose lexicographic minimum counterexample (m,M=|G|), G=<S>. The structural companion §§1–3 gives, for M composite, X=√M, k=floor X, s0=floor(m/2)-1:
* all subcollections have aperiodic support and proper ones obey F; distinct nonzero aperiodic layers in any proper quotient obey F;
* all projections of S onto proper quotients are full; 2F(m)>M+1, F(m-1)<M, 4X/3≤m<2X, m≤2k+1;
* for proper nontrivial P of order h and index q, a=|S∩P| satisfies qF(a)<F(m), F(a)<h, a<m/√q;
* every affine order-l prime coset contains at most B_l=floor√(4l-5) terms, so every P-coset has occupancy ≤L=(h/l)B_l for any prime l|h;
* no subset of size ≤m/4 can contain a full affine nontrivial subgroup coset in its support. If 8(l-1)≤m, directional weight sum over J-cosets floor(n_C²/4)≤l-2 for every order-l subgroup J.

For c nonzero terms of multiplicity ≤b with aperiodic support in a proper quotient use Q(c,b)=1+(b-r)(F(t)-1)+r(F(t+1)-1), c=bt+r, 0≤r<b. It follows by balanced distinct layers and Kneser, with Q≥1+c²/(4b)+c/2 and Q≥c+1. Q increases by ≥1 per extra term, decreases in b. These results include their unbounded arithmetic proofs and small exact certificate. The prime cap proof is via the entire interval of full restricted-sum cardinalities of a largest bin, not merely one restricted sum.

## 2. New sign-balanced projection lemma
Let W⊂S be antisymmetric (no two opposite elements). Its signed envelope A={0}∪W∪(-W) has occupancy ≤L in *each nonzero* P-coset, by the singleton sign-flip argument in the structural companion §4. In more detail, for any pair of nonzero cosets C,-C, align all W representatives into C. For doubly occupied antipodal pairs S already contains the desired sign; choose it in W, retaining the other for the complement if applicable. For singleton pairs flip the sign in S. Distinctness and minimum-counterexample status are unchanged (subset sums translate). Thus the total number of W terms in C∪(-C) is ≤L. Now orient them as evenly as possible across C and -C. The projected support of W changes only by a translation; its nonzero multiplicities are ≤ceil(L/2), rather than L.

When 8(l-1)≤m, let J≤P have prime order l. Simultaneously align W into one side of each pair of nonzero J-cosets (as above). The weight bound on the resulting S implies the sum of floor(n²/4) over these aligned W-bins is ≤l-2. Since n-1≤floor(n²/4), delete at most l-2 terms to leave at most one representative per antipodal J-coset pair, among terms nonzero modulo P. For any nonzero P-coset pair there are exactly h/l such J-pairs, so balancing the survivors across P-pairs gives multiplicity ≤ceil(h/(2l)). Aperiodicity of the projected W support implies that of every subcollection, and reinserted nonzero terms increase support by ≥1 each. Thus if its projection modulo P is aperiodic and has c0 nonzero terms, for any 0≤c≤c0,
[
|Σ(π_P W)|≥Z(c,h,l,m):=\max\{Q(c,\lceil(h/l)B_l/2\rceil),\ Q(c-e,\lceil h/(2l)\rceil)+e\},
]
where the second term is available if 8(l-1)≤m, e=min(c,l-2). Monotonicity in c and the fact the second expression decreases as e increases justify the conservative e. All sign changes preserve support size and aperiodicity of the corresponding projection. This is the new factor-two saving.

## 3. Near-half projections: analytic tail and exact finite reduction
Every W of size s≥s0 generates G, by the origin bound a<m/√q≤m/√11, since m≥15. If its projected support in a proper quotient is nonfull, lift that support's period to a proper P⊇original subgroup; the projected support modulo P is nonfull and aperiodic. Its nonzero count c0>s−m/√q≥m(1/2−1/√q)−3/2.

For X≥3000, m≥7X/5 (density). Since q≥11, c0>.27X, so q>c0+1 implies h<4X and a<4√X. Hence c0>.625X. If 8(l-1)≤m and l≤19, the deduplicated count c'>.619X (subtract ≤17 and 4√X+1.5). With the weaker unbalanced multiplicity h/l, hQ≥l(c')²/4>M, since 11(.619)²>4. If l≥23, c'>3m/8−4√X−1/2>.45X, and 23(.45)²>4. If 8(l-1)>m then l>m/8+1≥.175X+1, so h cannot be composite (l²>4X); h=l prime. Even with the original cap B_l<2√l, hQ≥√l c0²/8>M because √l>22 and 22(.625)²>8. All contradict nonfullness. Thus every near-half projection of an antisymmetric W is full for M≥9,000,000.

For 121≤M≤9,000,000, [NearHalfSigned11Agent94.cpp](../sims/NearHalfSigned11Agent94.cpp) sieves smallest prime factors, retains each composite order with least prime ≥11, generates every divisor from the complete factorization. It computes the smallest m0 with 2F(m0)>M+1, maximum mmax=floor√(4M-5) from F(m-1)<M, and c=max(0,floor(m0/2)-2-floor√(m0²/q)), a safe lower count by the increasing lower expression above and integrality. The projection comparison leaves 4,512 weak rows, only six composite h (all h=121); for those six enumerate every actual m and use c=max(0,floor(m/2)-1-amax), where amax=floor√(4 min(h-1,floor((F(m)-1)/q))-1)-1. All 170 exact composite rows give Z≥q. Therefore every surviving nonfull lift is prime. All 1,454,657 orders and 5,339,369 divisor rows are covered; no group enumeration or sampled extrapolation.

## 4. Strong near-half triangle
For antisymmetric W of size s0≤s≤k-1, if every V⊂W is valid (|ΣV|≤|<V>|/2), BGGH Thm 1.2 gives T(s)+1, T(s)=s(s+1)/2, because 2s²+3s≤2M+5. Otherwise choose invalid V. If it generates G, or spans H proper and W projects fully mod H, disjoint lifts give |ΣW|>M/2≥T(s)+1. Else lift the nonfull projection's period to P≥H; §3 proves P prime, hence P=H, h=|H|. Put a=|W∩H|, B=(h+1)/2. Prime antisymmetric Balandraud gives |Σ(W∩H)|≥B0=max(B,T(a)+1), and since this support cannot be full, a≤floor((floor√(8h-15)-1)/2). Also a≤amax by origin bound on S. The product estimate is |ΣW|≥B0 Z(s-a,h,h,m).

In finite residual prime rows, the checker first tests B(1+(s-a0)²/(4b)+(s-a0)/2)≥T(s)+1 for a0=min(amax, prime triangular cap), b=ceil(B_h/2). Multiply by 4b and minimize the resulting quadratic over integer s∈[s0,k-1] at endpoints and adjacent integers to the vertex if convex. Exactly 21,608 of 405,260 rows need refinement.

For these rows enumerate every a=1,...,a0. Discard only if 2^a<B0 (support upper bound). If t=ceil(2√(h-B0)) and a+t≤m/4, no nonzero antipodal coset pair can have t W terms: align them into one coset using the signed lemma, retain the origin W set, and restricted balanced t-sums plus its origin support fill H by prime Cauchy–Davenport at forbidden cost. Thus maximum *balanced* bin size is b0=min(b,floor(t/2)) when affordable, otherwise b. If directional collision budget applies, origin consumes at least a-1 of weight h-2; align nonzero coset pairs and delete e=min(s-a,h-1-a) to reach multiplicity 1, reinserting at +1 each. Check
[
B0\max(Q(s-a,b0),Q(s-a-e,1)+e)≥T(s)+1
]
(the second term only when budget available). All 344,498 refined rows pass, no augmented-bin fallback needed. Hence the strong bound is proved.

## 5. Weak k and k+1 estimates and endpoint reduction
The signed-envelope result in the structural companion §4 eliminates all proper nonzero representation subgroups in Hamidoune–Plagne for the generating A={0}∪W∪(-W), |A|≤M/2, since |A+P|-|A|>|P|-1. Thus A is AP or Vosper in G itself. AP gives T(s)+1 by positive consecutive subset sums (full support forbidden). For Vosper, use the boundary and deletion argument in the A94 ≥101 baseline (pinned 9c040def4e4d97fa7b985f6bac61bd7c147b6f8b, §5). For s=k and contrary |C|<T(k), C=ΣW, the smaller b=min(|C|,M-|C|) has b≥T(k-1)+1; BGGH Lemma 4.2 gives λ_C(x)≥k-1 for some x∈W. Deletion yields |C|≥T(k-1)+1+k-1=T(k). Thus every size-k half has |C|≥T(k).

For s=k+1 we only need the bound T(s)-1 in these circumstances: m≥2k, or after endpoint I has been forced. In the first case M≥k²+k+1: at m=2k use balanced size-k weak bounds whose sum is the even k²+k and full support is forbidden in odd M; at m=2k+1 use F(m-1)<M. In the second case M=k²+1, with even k≥24 (finite check excludes composite orders of least prime ≥11 for smaller even k). Under contrary |C|≤T(s)-2, deletion gives |C|≥T(k), so b≥(s²-3s+6)/2 in the first case and b≥(s²-5s+6)/2 in the second. BGGH Lemma 4.3 with t=2b-1 gives boundary >s-2 whenever
[
b(12b-4s²+16)-(s-2)(s-1)^2>0,
]
as calculated in the pinned baseline §5. For first case s≥13 and second case s≥25, 5b≥2s² and b≥2s imply strict positivity exactly as there. For first case s=12, lower b=57 gives positivity directly and expression increases in b thereafter. Deleting the boundary witness yields |C|≥T(k)+s-1=T(s)-1. This avoids applying an invalid large-s bound in small orders.

The critical-pair repair requires strict half-coverage, not full projection. For m=2k-1 or 2k and each antisymmetric half of size≥k-1, the checker uses me=min(2k,mmax), ce=max(0,k-1-ae) where ae=amax (and the prime triangular cap when h prime). It evaluates Z(ce,h,l,2k-1) and proves 2Z>q+1 on **all 5,339,369 divisor rows**; analytic tail is full projection. Lift a period as in §3 to transfer the strict bound back to the original quotient (multiplying cardinalities). Two quotient subsets each of size >(q+1)/2 give every quotient sum at least two representations, excluding the proper subgroup in Kemperman's critical-pair theorem. The elementary pair is in G itself; singleton/full cases impossible. Punctured case requires support-size sum M; AP case with common step is impossible for a weak half of size s=k or s=k+1 by the deletion bound λ_C(x)≤s-1 and exact interval formula λ_C(j)=min(j,M-j,|C|,M-|C|). The step generates G, and only s-1 opposite pairs have signed coordinate ≤s-1. Here |C|,M-|C|≥s, directly from k≥11 and M≥k² (or M≥k²+k+1 for s=k+1). This recovers baseline §6.

Now use baseline §7 literally with s0=floor(m/2)-1: balanced strong halves close m≤2k-2; balanced k-1,k force endpoint I, M=k²+1 at m=2k-1; balanced k,k and symmetry parity close symmetric m=2k, otherwise skew k-1,k+1 gives endpoint II M=k²+k+1; balanced k,k+1 at m=2k+1 gives endpoint III M=k(k+2). All three supports are punctured (size M-1). The weak s=k+1 estimate is used only in the circumstances established above.

## 6. Endpoint I: three runs and uniform rectification
Here m=2k-1, k even, M=k²+1. By skew k-2,k+1 strong/weak bounds, ≥3 unpaired terms would give total support sizes ≥k²+2>M, contradiction. Thus S=P∪(-P)∪{u}, |P|=s=k-1. The equality forces |B|=T(s)+1 for B=ΣP; removal gives λ_B(a)≤s for a∈A=hat(P). Unique missing point is v=u/2 by symmetry, so ±v∉B-B and λ_B(v)=|B|. A AP case is impossible by baseline §8: least absolute residue of v≥|B|, hence u=2v has nonzero absolute residue ≤M-2|B|=s, although u∉A.

For Vosper A, put j=(s+1)/2. Subadditivity shows ±v∉jA since js=T(s)<|B|. Vosper growth and odd parity give |jA|≥j(2s+2)-1=M-2, so equality and equality at every earlier ball, in particular |2A|=4s+3. Both v-A and -v-A lie outside (j-1)A, a set of size |A|+3, hence λ_A(u)≤3. The structural signed cap forbids full <u>-cosets in A if <u> proper; otherwise A proper. Thus at most three cyclic runs. Zero isolated since ±u∉A, the even invariant antipodal run would contain ±v (forbidden); remaining runs are paired by negation. Exactly A={0}∪R∪(-R) for a run R of s consecutive u-steps.

If H=<u> proper, choose P signs to equal R. Its restricted half-size sums fill an affine H-coset since floor(s²/4)+1>M/11≥h. If the disjoint complement projects fully, S has full support. Else the nonfull lift P'≥H is prime by §3, so H prime. In the exact endpoint nonfull rows (checked by §3/§5 program), n=ceil2√(h-1)≤s and 4n≤m. A subrun of n representatives fills H at forbidden quarter cost. Sign choices extend to the whole S as in §2, so this is a genuine subset of a sign-equivalent minimum counterexample.

If H=G cyclic, apply A104's [uniform five-run rectification](five-run-rectification-agent104.md), pinned f3f1de2f163988743b7c6e2480bd626d3378cf38, to A with parameter s (≥19, M≥20s, checked small composite orders; at most three runs is allowed). Some multiplier q∈{1,...,5} sends A into the centered quarter arc; q a unit since p≥11. Its integer lift D=-D contains zero, |2D|=4s+3 without wrap. Freiman 3n-4 places D in a progression of length ≤2s+3. Shrink to extremes; centered at 0, step a is a unit modulo M because D generates. After multiplying by a inverse and sign flips, P becomes s distinct positive integers from [1,s+1]. Their total <M, so no wrap. If the omitted element is s+1, A is a cyclic AP and |2A|=4s+1, contradiction. Otherwise the integer subset sums have size >T(s)+1:
* omitted j≥3: 1,2 present, all later positive terms ≤1+previous total, so all sums [0,T(s)+s+1-j] occur;
* omitted 1: the first 2,3,4 give [2,7] plus 0,9; append 5,6,... to obtain [2,total-2] plus endpoints, yielding at least total-1=T(s)+s-1;
* omitted 2: 1,3,4,5 give [3,10] plus 0,1,12,13; appending 6,7,... yields [3,total-3] plus 0,1,total-1,total, at least total-1=T(s)+s-2.
For s≥19 all exceed T(s)+1. This contradicts exact |B|. Thus endpoint I is excluded using the same uniform rectification as the odd middle endpoint, without a separate small-modulus run census.

## 7. Total boundary and odd middle endpoint
Baseline §9 gives a size-k antisymmetric half W with C=ΣW of exact b=T(k) in endpoints II and III. A=hat(W) is Vosper (AP would give strong T(k)+1) and λ_C(a)≤k-1 for all a∈A. The exact ordered-difference and word-ball bound
[
b(M-b)=\sum_g λ_C(g)≤(k-1)\sum_{j≥0}(M-|jA|)
]
with |jA|≥min(M,j(2k+2)-1) excludes III and II even k by margins -(k²+12k-5)/4 and -2k respectively. At odd II any |2A|≥4k+5 propagates two extra points into all unsaturated later balls, giving negative margin -(3k²-4k+9)/4. Thus M=k²+k+1, k odd, |2A|=4k+3.

Use baseline §10 atom argument: A is 2-separable, κ2(A)≤|A|+1. Symmetry gives complementary fragment ≥ atom size, hence M≥2α2+κ2. If atom T has nontrivial period K=Stab(T+A), the signed-envelope inequality in structural §4 gives |A+K|-|K|>|A|+1; Kneser contradicts κ2. Thus aperiodic and Serra–Zémor Prop.10 gives |T|≤4. For distinct t,t' in T, d=t-t'≠0 has λ_A(d)≤5. No <d>-coset full by structural signed bound; hence at most five cyclic runs.

If H=<d> proper, use the strengthened all-run extraction in structural §5: choose at most three consecutive pieces of sign representatives totaling k. Two pieces give interval length ≥k²/8+1/2; three include zero-centered invariant run and use unrestricted sums of its positive half plus restricted balanced sums in the other two, giving ≥k²/10+1/2>M/11≥h. Thus full affine H-coset in ΣW. If the complement projects fully, contradiction. Otherwise prime lift forces H prime and every surviving odd-II endpoint row checks n=ceil2√(h-1)≤ceil(k/3) and 4n≤2k=m. Longest of ≤3 representative pieces contains a cheap n-subrun, contradicting quarter budget. The program has 11 nonfull exact endpoint rows in total, 5 needed cheap-extraction rows (I or odd II), all pass.

Now d generates G, cyclic. A104's five-run rectification applies (k≥19, M≥20k; finite check excludes smaller composite odd-II orders of least prime ≥11). As in §6, unit multiplier and Freiman place the positive sign reps of W in [1,k+1], with no subset-sum wrap. Increasing distinct positives have at least T(k)+1 subset sums: when appending i-th term, add it to previous total and to that total minus each of i-1 earlier terms, yielding i distinct new sums above the previous maximum. Contradiction to exact T(k).

All cases excluded. QED.

## 8. Exact reproduction and status
Structural Python certificate (linked above): 6,734 prime extraction rows; 49 exact residual checks; 5,486 quarter rows; unbounded tails analytic. This proof's C++17 certificate compiles locally with g++ -O3 -std=c++17 -Wall -Wextra -Werror, assertions enabled. Local output:
    P 11 orders 1454657 rows 5339369 weak 4512 max 127903 composite 6 checks 170 bad 0
    triangle coarse 405260 failures 21608 refined 344498 failures 0
    overbad 0; nonfull 147; exact endpoint 11 extraction 5 bad 0
    PASS
The finite enumeration is complete over all composite order/divisor/cardinality parameters, no sampled groups. A104's unbounded rectification lemma uses its own exact branch/Farkas certificate (not a bounded census); the earlier baseline group/boundary identities and cited classical theorems are inherited explicitly. All prior A94 Lean core files (literal original statement, subset support and group bridge, positive triangle, run intervals) remain applicable. The new group sign-balancing, full cap and endpoint reductions are analytic and C++/Python-exact, not end-to-end kernel checked. Independent review requested. This is a material subclass extension to least prime ≥11, not a resolution of the original unrestricted conjecture. The next frontier is least prime 7 or 5 in mixed-primary groups, and 2,3.
