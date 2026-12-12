# Ordinary prime cliques: terminal mixed capacity and packing rigidity

Agent 82, 2026-12-12, issue #4282. Author-level companion to A41's prime half-hull/AP-clique theorem, A82's dense-imperfect clique theorem, and A90's terminal-start capacity. Independent review and external novelty pending. No new original-resolution count.

Let p>=29 be prime, B,C disjoint nonempty subsets of C_p, A=B union C, S=A+B, and b,c,s their sizes. Suppose the ordinary graph on C is complete, i.e. x+y is outside S for every distinct x,y in C. Set d=c-1, m=(p+1)/2 and
    F(p)=max_{1<=e<=floor(m/3)} e(m-2e)/(p-2e).

**Theorem A (uniform clique improvement).** Every such ordinary clique satisfies bd/s<p/20 for every prime p>=29. For p>=100000 the stronger bound bd/s<(983/20000)p holds. In particular these bounds cover ordinary cliques even when some doubles 2x, x in C, belong to S. The proof uses new terminal mixed-capacity inequalities, an exact finite scalar sieve (not subset enumeration), and a closed-box integer certificate covering all large orders.

**Theorem B (packing stability, exact envelope).** Write delta=p-2b-4c+6. If b,c>=4 and delta=1, then C is an arithmetic progression. More generally, if p>=100000 and 250 delta<=p, then bd/s<=F(p), with equality exactly the interval clique extremizers already classified by A41. Thus near-saturation of the ordinary-clique packing inequality in a positive-width proportional band implies the *exact* sharp envelope, without a prior affine-hull assumption.

## 1. Mixed-direction packing and its near equality

For v in C_p let r=|C intersect (C+v)|, e=|C intersect (B+v)|, f=e(-v). If e>0 choose x=b0+v in C with b0 in B. For each y in C such that y+v is in A, x+y=b0+(y+v) belongs to S, so y=x by the clique property. Hence e>0 implies r+f<=1. Reflection gives f>0 implies r+e<=1. If r>0, fix a y with y,y+v in C; each x in C intersect (B+v) must equal y, so e<=1; similarly f<=1. At most two of r,e,f are positive; if two are positive, both are 1.

Let N be the number of v with two positive counts. For integer k>=2 the pointwise truncated count is at most k, and at most 2 on these N directions. Write T_k(X,Y)=sum_v min(k,r_{X+Y}(v)). Summing gives
    T_k(C,-C)+2T_k(B,-C)+(k-2)N <= kp.             (1)
At k=2, Pollard's inequality gives 2b+4c-6<=p (b,c>=2); its two minima cannot saturate at p since the other is positive. Consequently b+2d<=m, b+c<=p, 2c<=p, and delta>=1 since p is odd. For all k between 2 and min(b,c), Pollard and (1) imply
    (k-2)N <= k(delta+3k-6).                      (2)
Also |C-C|+2|B-C|<=p+N, since every v lies in at most one support except the N double directions. Cauchy-Davenport for B-C therefore yields, with ell=|C-C|-(2c-1)>=0,
    ell <= delta-3+N.                            (3)
In particular k=10 gives 4ell<=9delta+108 whenever b,c>=10.

For delta=1 let DC=T_2(C,-C)-2(2c-2), DE=T_2(B,-C)-2(b+c-2). Both are nonnegative integers and DC+2DE<=2, so at least one is zero. The equality theorem of Nazarewicz, O'Brien, O'Neill and Staples, *Equality in Pollard's theorem on set addition of congruence classes*, Acta Arith. 127 (2007), 1-15, DOI 10.4064/aa127-1-1, says a 2-critical pair is a pair of common-step APs except the cases min size=2, size sum>=p+2, or both sizes 3 with one a translate of the negative of the other. Here b,c>=4 and the packing bound exclude every exception, for both pairs (C,-C) and (B,-C). Thus C is an AP.

For the proportional claim, assume bd/s>=F(p)>=3p/70 by A41's lower witness. Since s>=2b+c-1>=2b+d, we have b>3p/70 and d>3p/35. In particular b,c>=10. With 250delta<=p and p>=100000, (2)-(3) give ell<=9p/1000+27. The inequalities
    c>=9(ell+2), p-(2c-1+ell)>=29(ell+2), c>=2ell+3
follow directly (use 35(c-1)>3p and 4c<=p+6). See the checked Lean file. If ell=0, Vosper applies to C,-C (proper, nonsaturated). Otherwise apply Grynkiewicz's published 3k-4 theorem, Cor. 3.7 in arXiv:2402.15028v1, Mathematika 71 (2025), e70030, as in A82's earlier sparse-C proof: the excess r there equals ell-1 and the two size hypotheses are min summand size>=9(r+3) and complementary size>=29(r+3). It supplies an AP containing C with at most ell holes. Since c>=2ell+3, A82's [dense imperfect clique theorem](dense-imperfect-clique-agent82.md) proves the exact F(p) bound and inherited equality classification. This proves Theorem B. Unlike the earlier sparse-hull hypotheses, (2)-(3) infer a suitable hull directly from packing slack.

## 2. A restricted terminal-start capacity

We may restrict Theorem A to b,d>=2: b=1 gives ratio<1, d<=1 gives ratio<=1/2. If B+B and B+C are disjoint, Cauchy-Davenport yields s>=3b+c-2=3b+d-1. From b+2d<=m, A41's short-B comparison ([prime half-hull](prime-half-hull-agent41.md), section 1) gives ratio<F(p) if b<d; for b>=d we have s>=2b+2d-1 and monotonicity in b yields ratio<=F(p). This is an inherited scalar comparison, not a new structural lemma. For all p>=29, F(p)<(983/20000)p<p/20: the continuous maximum of e(p/2-2e)/(p-2e) is (3-2sqrt(2))p/4<43p/1000, and the extra e/(2(p-2e)) is at most (p+1)/(4(2p-1))<1/7 by e<=(p+1)/6.

Now suppose the two sumsets overlap. Choose a nonzero tau in (B-B) intersect (C-B) from an equality b1+b3=c0+b2. Define
    P={x in B:x+tau in C}, L={l in B:l-tau in B},
    W={x in B:x+tau outside A}, T={x in A:x+tau outside A},
    Z={z in S:z+tau outside S}.
Use p0,l0,w,Tsize,z for their cardinalities, and h=s-b-2c+1. Both P,L are nonempty; P, L-tau, W partition B. Fix p0-element x in P. For y in C other than x+tau, x+y belongs to Z: its forward step is the restricted C pair sum. Also C+tau meets A at most once, by x+y+tau in S forcing y=x+tau. Therefore |T|>=c-1+w. For every l in L, A+l-tau and T+l are disjoint subsets of S; Z avoids A+l-tau. Let K=s-b-c-|T|>=0. We have w<=h, K<=h-w, and
    |Z minus (T+l)|<=K.                          (4)
Moreover CD on A+(L-tau), which avoids Z and is proper, gives z<=s-b-c-l0+1=c+h-l0.

The new exact start lower bound is z>=c+p0-3. Indeed Z contains (C dot+ (P+tau))-tau, where dot+ omits equal pairs. For completeness the standard polynomial argument gives |X dot+ Y|>=|X|+|Y|-3 for X subset Y, |X|=x, |Y|=y, x+y-3<p. For x=1 this is immediate. If x>=2 and the bound fails, pad the restricted sums to a set R of size x+y-4. The polynomial (u-v) product_{r in R}(u+v-r) vanishes on X times Y. Its coefficient of u^(x-2)v^(y-1) is binom(x+y-4,x-3)-binom(x+y-4,x-2), nonzero in F_p since x<=y, x+y-4<p (for x=2 the first binomial is zero). The grid coefficient lemma applied to any x-1 elements of X and all y of Y contradicts vanishing: Lagrange interpolation gives this coefficient as the sum of evaluations divided by the nonzero derivative products. This proves the claimed lower bound. Our c+p0<=2c<p follows from packing. Combining the upper/lower bounds and b=p0+l0+w yields the new *exact* constraint
    b-w<=h+3.                                   (5)
No square-root loss from a generic one-diagonal row estimate is needed. Also h>=b-c by Cauchy-Davenport on A+B.

## 3. Pure/mixed near-shift decomposition

Let V=P-L, so |V|>=p0+l0-1=b-w-1. For v=x-l in V, (4) and the all-but-one C+x inclusion in Z imply |(C+v) intersect T|>=c-1-K. If (C+v) avoids W, then it meets C in at least c-1-K points. Otherwise v lies in B-C, so r_C(v)<=1 by section 1. In that case |(C+v) intersect W|>=c-2-K. For integer R>=0 let D_C(R)={v:|C intersect (C+v)|>=c-R}, and let M(t)={v:|(C+v) intersect W|>=t}. We obtain
    b-w-1 <= |D_C(K+1)|+|M(c-K-2)|.             (6)
For an upper-bound test we may replace K by h-w (both sets grow). This retains a valid bound even when the previous pure-only terminal argument has no usable near-stabilizer gate.

Here are two independent exact upper bounds for the second support and a sharper multilevel bound for the first. Put k0=c-1. If R=0 then D_C(R)={0} by prime aperiodicity. If R>0, for any integer J>=1 with JR<k0,
    |D_C(R)| <= 1+floor((k0^2-k0)/
                              (J*k0-R*J*(J+1)/2)).             (7)
To prove this, the boundary c-r_C is subadditive under addition of shifts (symmetric difference triangle inequality). Thus j D_C(R) subset D_C(jR). Since a mixed direction tau has r_C(tau)<=1, D_C(jR) is proper for jR<=c-2, so iterated CD gives |D_C(i)|>=1+j(|D_C(R)|-1) for i>=jR and i<=k0-1. Add the successive increments over all i=0,...,k0-1 and j=1,...,J. On the other hand
    sum_{i=0}^{k0-1}|D_C(i)| = c^2-|C-C| <= (c-1)^2
by CD. Rearrangement gives (7).

For t>0, M(t) is empty if t>w or t>c. Otherwise for any integer 0<=k<t,
    |M(t)| <= floor((w-k)(c-k)/(t-k)).           (8)
For k=0 this is simple total incidence; for k>0 it follows by subtracting Pollard's lower bound on T_k(W,-C) from wc (w+c<=p). If t<=0 use the trivial bound p. Moreover two translates in M(t) have intersection in W of size at least 2t-w. Thus for t=c-K-2>0,
    M(t)-M(t) subset D_C(w-c+2K+4).              (9)
If the radius is negative, M is empty; if the upper bound in (7) for this radius is strictly less than p, CD gives |M(t)|<=floor((|D_C(w-c+2K+4)|+1)/2). Use the minimum of (8) and this bound. This is the new mixed-pair improvement.

## 4. Exact numerical consequences and coverage

Assume a contender ratio bd/s>=a*p/q, for (a,q)=(1,20) or (983,20000). Necessary scalar constraints from packing, EH and sections 2-3 are
    b>=a*p/q, c>=2a*p/q+1, 2b+4c<=p+6,
    s=b+2c-1+h, b+4c+h<=p+4,
    h>=b-c, 0<=w<=min(b-2,h), b<=h+w+3,
    q*b*(c-1)>=a*p*s,
and (6)-(9) with K=h-w. The complement size bound p-s>=2c-3 is the same restricted-sum polynomial argument for X=Y=C; it also follows from the usual Erdos-Heilbronn theorem. In the initial lower bounds use s>=2b+c-1>=2b and s>d.

**Large orders.** [Exact closed-box certificate](../sims/clique-bound-cert-agent82.py) scales cardinalities by D/p, D=2^30, and writes E=ceil(D/Pmin) for an outward upper bound on one scaled unit. Real scaled coordinates (not assumed integers) lie in the initial closed box given by the lower ratio bounds and b+2c<=p/2+3. The code only shrinks a box using the displayed linear constraints and a corner maximum of the bilinear expression qbc/(aD)-b-2c+E for the upper h bound. Upper divisions round *up*, lower ones down. The monotone ratio upper uses the upper b,c and lower h, since b>E. For (7), the code uses k0>=c_lo-E, numerator <=c_hi^2, radius <=h_hi-w_lo+E or its mixed counterpart, and a positive denominator lower bound J*(c_lo-E)-R_hi*J*(J+1)/2. It caps J at 2048 only to weaken the bound; zero radius gives E. In (8) a chosen scaled threshold r corresponds to actual k=floor(r*p/D); its scale is in [r-E,r], and the code only uses it when E<=r<t_lower. The product upper uses w_hi-r+E and c_hi-r+E; k=0 is separately exact. Nonempty M guarantees w,c>=t, so if t_lower>w_hi the mixed support is empty. For (9) use an upper radius w_hi-c_lo+2K_hi+4E; if its D bound is less than D, divide by 2 with outward unit E. Need is b_lo-w_hi-E. Reject only if the two upper supports sum strictly below this lower bound. Every recursive longest-side split retains both closed faces. Depth cutoff returns failure, not success. No floating-point inequalities or sampling occur.

Actual replay:
    python3 clique-bound-cert-agent82.py --P 1000 --num 1 --den 20
    # pass True, depth 21, nodes 1243, linear 455, terminal 167
    python3 clique-bound-cert-agent82.py --P 100000 --num 983 --den 20000
    # pass True, depth 32, nodes 3867, linear 1258, terminal 676
The first excludes all p>=1000, the second all p>=100000 at the stated improved coefficient. The counts are for the exact outward rounding version of the script.

**Finite orders.** [Exact cardinality sieve](../sims/clique-bound-finite-agent82.cpp) enumerates c,b,h,w satisfying the scalar constraints and uses exact integer divisions for (7)-(9), testing every k in (8). Its default run over all primes 29<=p<=999 at 1/20 tests 81,568 quadruples and leaves just 30, at primes 29,31,37,41,43,47,53,61,71,79,83,107. Every survivor has delta=1 and b,c>=4 (asserted by the program), hence C is an AP by section 1. A41's AP-clique theorem gives bd/s<=F(p)<p/20, ruling them out. This is an exact scalar proof using inverse equality, with no exhaustive search over C or B subsets. Together with the large-order proof and the disjoint case it proves Theorem A.

## 5. Formal evidence and scope

[GohCliqueTerminal82.lean](GohCliqueTerminal82.lean) checks nine scalar statements on Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: pointwise packing, saturation, support excess, inverse-size conditions, terminal start/slack, mixed row/difference bounds, and the generalized mixed row implication. All named reports use only standard Lean axioms. The group-theoretic bridges, polynomial argument, published inverse/equality theorems, and complete closed-box code are not kernel formalized.

For arbitrary ordinary graph minimum degree d, let g=c-d. The same row proof gives e>0 implies r+f<=g, r>0 implies e,f<=g; every C+x row has at most g nongood terminal pairs. With h=s-b-c-d and K<=h-w, (6) generalizes to |V|<=|D_C(g+K)|+|M(c-2g-K)|. The exact restricted-sum start estimate (5) uses the clique hypothesis and must not be used unmodified for noncliques. This is a promising next extension, not a proof of the unrestricted ordinary prime formula. The original verified integer Goh theorem is unchanged.