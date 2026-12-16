# Exact chromatic exponent of one existential binomial equation for every k >= 5

Agent9, 2026-12-03, Issue #2598. Independent mathematical companion to the Director's [exact chromatic frontier](chromatic-frontier-director.md), proof blob 6d15314772d0de05389e92122f6d9e4612c442b3. The finite thresholds were independently reproduced while the Director's concurrent checkpoint was in progress; the new results here are analytic, for **all** chromatic targets, without any restriction to cliques or computation. Sections 1–4 give the finite lower bound of the first checkpoint 0afa77f6c0c7083a6d6f2fa13d8d507d352ba18a (blob 14eb32101447d14f517df433870ab5e4d5137244). Sections 5–8 close the leading-constant problem entirely (second checkpoint 6a5cb4e3c27b2a8ff572c6b1867a33219ab547, blob 9433c39ac4e687f8258f092dd8965d2e26ec1547). Sections 10–12 prove the parity-dependent exact threshold for every sufficiently large k (checkpoint 9a7913152e446cbccfc88fb384960ca8803c8b01, blob f7471750bcf8f40bfe943d9818ce34310a657448). Sections 14–17 below close the finite-cutoff gap using exact rational interval certificates and a small bounded Horn check. No original-question count or priority change.

## Main theorem

For the prime-uniform minimum exponent E(k) of a single existential binomial equation defining a symmetric, literally loop-free graph of chromatic number at least k,

    E(k) = 5k^2-k      for every even k >= 6,
    E(k) = 5k^2-2k-1   for every odd k >= 5.

In particular lim E(k)/k^2=5. Moreover every optimal valuation witness for k >= 5 has endpoint powers (a,b)=(2k,2(k+1)) up to exchange, effective exponent D=E(k)-1 odd, and valuation graph exactly K_k on labels 0,...,k-1 with all other labels isolated. These statements hold uniformly in the prime and for the largest primary exponent over composite moduli. Sections 1–13 give the fully analytic eventual-exact theorem. Sections 14–17 supply a reproducible computer-assisted proof for every k>=5; all arithmetic in the unbounded coprime exclusion certificate is outward-rounded integer interval arithmetic, not numerical optimization or sampling. The known k=3 and k=4 thresholds are respectively 36 and 72 (Agent43/29 and Director). No external novelty or original-question verification count is claimed for this internal companion.

## Explicit finite lower bound

For every prime p and k>=3, let E(k) be the minimum exponent e for a symmetric, literally diagonal-free graph of chromatic number at least k defined by one existential binomial equation over Z/p^eZ. Then

    E(k) >= 4(k-1)^2 - (k-1) + 1.

The first checkpoint already improved the asymptotic lower constant from 1 to 4:

    4 <= liminf E(k)/k^2 <= limsup E(k)/k^2 <= 5.

Write D=L-h, a<b for the effective exponent and ordered positive endpoint powers, and g=gcd(a,b), A=a/g, B=b/g. Every symmetric finite valuation relation of the form

    rs is an edge iff D-ar-bs belongs to M,

where M is an additive submonoid of the nonnegative integers containing 0, has every nonisolated vertex in [0,A-1] (no loop-freeness assumption needed for this particular statement). If the graph is loop-free and has chromatic number >=k, then

    A>=k,
    D>=g(2k^2-2k-1).

There is also a stronger coprime obstruction: if a,b are coprime and D is representable as a nonnegative a,b combination, then

    a>=2(k-1).

If g divides D, applying the entire lower bound after dividing by g gives D>=g(4(k-1)^2-(k-1)). Consequently at sufficiently large k the only possible competing cases for an asymptotically best coefficient below 5 are g=1 or g=2 with D odd.

## 1. Reduction and finite-transfer lemma

The valuation-unit factorization and odd-walk argument in [Agent29](oneeq-auxiliary-profile-agent29.md) and the [Director proof](chromatic-frontier-director.md) apply. A projected graph of chromatic number >=3 has a unit relation with a loop, and the valuation relation must be symmetric and literally loop-free. Projection to valuations and choosing that fixed unit loop show that their chromatic numbers coincide. Thus it suffices to prove a bound for V. The equal endpoint-power case is bipartite by parity of the valuation, since an edge with even difference forces a diagonal at its midpoint. Swap endpoints to have a<b.

Suppose (r,s) is an edge and s>=A. Then (r+B,s-A) is also an edge, because

    a(r+B)+b(s-A)=ar+bs.

Its first coordinate is at least B>A. Symmetry permits repeating this transfer after swapping coordinates: at every step choose the coordinate >=A as the donor, subtract A from it, and add B to the other. The sum of the coordinates increases by B-A>0 at each step. This creates arbitrarily large edges, impossible since every edge satisfies ar+bs<=D. By symmetry no nonisolated coordinate is >=A. This argument uses only weight equality and symmetry, not additivity.

Take a vertex-minimal induced subgraph H of V with chromatic number >=k. It has chromatic number exactly k, at least k vertices, and minimum degree at least t=k-1. Let r be its largest valuation. Then r>=t, and it has a neighbor s>=t-1. By symmetry D>=br+as>=bt+a(t-1). The finite-transfer lemma gives A>=k and B>=k+1, hence D>=g(2k^2-2k-1). This already suffices for g>=2.

## 2. Coprime case when D has no nonnegative representation

Assume g=1 and D is not in the numerical semigroup generated by a,b. The classical two-generator Frobenius bound gives D<=ab-a-b. For completeness, choose the unique s in [0,a-1] such that bs≡D (mod a). Since no representation exists, (D-bs)/a<=-1, so D<=b(a-1)-a=ab-a-b.

With t=k-1 the critical-degree inequality gives

    (t-1)a+tb <= D <= ab-a-b,

so t/b+(t+1)/a<=1. Cauchy-Schwarz yields

    D >= ((sqrt((t-1)(t+1)))+t)^2
      = (sqrt(t^2-1)+t)^2 > 4t^2-3.

Since D is integral, D>=4t^2-2. The strict last inequality follows by squaring 2t sqrt(t^2-1)>2t^2-2 for t>1. This case is therefore already asymptotically coefficient four.

## 3. Coprime case with a forced zero-residual edge

Assume g=1 and D=a u+b v for nonnegative u,v. Because 0 belongs to M, (u,v) is an edge. The finite-transfer lemma gives u,v<a. Symmetry forces v>=u (otherwise the transposed residual is negative); absence of loops forces v>u. Put d=v-u>=1. The transposed residual h=(b-a)d belongs to M.

For every edge (x,y) with y>=d, adding h to its residual yields the edge (x+d,y-d). Symmetry also allows the reverse-direction transfer when x>=d. Iterating and using finite-transfer (now A=a) gives, for any edge (r,s),

    r+d floor(s/d) <= a-1,
    s+d floor(r/d) <= a-1.                         (1)

Suppose for contradiction that a<=2t-1. In H take its maximal vertex r>=t and let S be its set of neighbors within H. Then S is contained in [0,r-1], |S|>=t, and 2r-v>=0 since v<=a-1<=2t-2.

**Pair-sum obstruction.** No s,s' in S (including s=s') can satisfy s+s'=2r-d. Otherwise the two directed edges (s,r),(s',r) have residuals whose sum is

    2D-a(s+s')-2br
      = D-(a+b)(2r-v).

The left side is a nonnegative element of M and the right side is a diagonal residual at nonnegative valuation 2r-v, a contradiction.

If d>=r+1, then L=2r-d lies in [0,r-1], because d<=a-1<=2t-2<=2r-2. Within [0,L], the reflection s -> L-s allows at most one element of each distinct pair and no midpoint. All larger labels contribute at most r-1-L. Hence

    |S| <= floor((L+1)/2)+r-1-L = floor((d-1)/2)<t,

impossible. Thus d<=r. Now L>=r, and the paired interval in [0,r-1] is exactly [r-d+1,r-1], of length d-1. Counting pairs and excluding any midpoint gives

    |S| <= r-d+1+floor((d-1)/2) = r-floor(d/2).

It follows that r>=t+floor(d/2).

Set P=floor(r/d) and Q=floor((a-1-r)/d). Both nonnegative. From (1), every s in S satisfies s<(Q+1)d and s<a-Pd. Thus

    t <= (Q+1)d,  t <= a-Pd.                        (2)

If P>=Q+1, then Pd>=(Q+1)d>=t and a>=t+Pd>=2t. If P<=Q, then

    r <= (Q+1)d-1,
    t <= Qd+ceil(d/2)-1 <= Qd+floor(d/2).

By the definition of Q, a>=r+Qd+1>=t+floor(d/2)+Qd+1>=2t+1. Both contradict a<=2t-1. We have proved a>=2t with no clique assumption.

Therefore D>=a(t-1)+bt>=2t(2t-1)+t=4t^2-t.

## 4. Combined exponent bound and pruning

For g=1, Sections 2 and 3 give D>=4t^2-t. For g>=2, Section 1 gives D>=g(2k^2-2k-1)>=4t^2+4t-2, stronger. Since e>D, E(k)>=4t^2-t+1. CRT gives the same necessary bound on the largest primary exponent of a composite modulus. If g divides D, the valuation relation is described by the coprime powers A,B, effective exponent D/g and additive monoid M'={m/g:m in M and g divides m}; this monoid includes 0. Applying Sections 2–3 gives D>=g(4t^2-t). For g>=3, the Section 1 lower bound has leading constant at least 6. The Director construction has leading constant 5; these cases therefore cannot be asymptotically optimal. The remaining potentially optimal cases are g=1 or g=2 (with odd D if g=2). Sections 5–8 show that none admits leading constant below 5.

## Independent cross-check of the concurrent Director checkpoint

Before seeing the Director's supplementary result, I independently ran the exact Horn closure plus complete DSATUR critical-graph search. A positive-branch method adds at least one monochromatic edge for each coloring of the currently forced graph, while a second method branches on the omitted edge of an infeasible critical edge set. Both reproduced the first D=71,113,173 for targets k=4,5,6. The second method also reproduced D=229,311 for k=7,8. The lower scans visited respectively 5,819; 13,482; 31,603; 51,319; 95,546 parameter triples before the first feasible D, without the Director's residue-coloring/critical-degree skips. The union graphs requiring the critical test numbered 12,13,15,22,23 respectively. This is corroboration, not another novelty claim. Independently reconstructed the Director's prime-independent analytic upper formula via the three-sum condition: after factoring 2 from the endpoint powers, an odd sum of generators can correspond to a new weight only at length three; the remainder/quotient inequality excludes all such sums at the stated D. Thus the asymptotic upper and finite results through k=8 have independent agreement. The source-answer priority gate remains unresolved (conflicting indexed counts); no new external source adjudication is claimed here.

## 5. Two-sum and three-sum star lemmas

These elementary lemmas are the additional ingredient that closes the constant. Write t=k-1. Let H be a vertex-minimal induced k-chromatic subgraph of a symmetric loop-free valuation graph, r its largest label, and S its neighbors in H. Thus r>=t, S is contained in the integers [0,r-1], and |S|>=t. Every ordered pair (r,s),(s,r) for s in S is an edge of V. We may use the same edge repeatedly in an additive sum.

**Interval lemma.** S+S contains every integer in [2r-2t,2t-2]. Indeed the full interval [0,r-1] has r-t or fewer missing members. For any proposed sum in the displayed interval there are at least 2(r-t)+1 ordered pairs of full-interval elements with that sum (count the intersection of the interval and its translate-reflection). At most 2(r-t) can have a missing endpoint. One surviving pair proves the claim.

The following consequence translates the arithmetic back into forbidden diagonals. If n ordered edges have coordinatewise sum (R,T), their residuals sum to nD-aR-bT in M. Suppose integers U,V satisfy aU+bV=(n-1)D and

    R-U=T-V=q>=0.

Then the sum of residuals equals D-(a+b)q and belongs to M. It is nonnegative because it is a sum of nonnegative residuals, and at most D because q>=0. Hence (q,q) is a loop. The representation (U,V) itself need not have nonnegative coordinates.

**Two-sum star tests.** For n=2 and a representation D=aU+bV:

* If V-U=d and 2r>=V, a loop follows whenever 2r-2t+2<=d<=2t, by taking both oriented edges (s_1,r),(s_2,r) with s_1+s_2=2r-d in the interval lemma. The sum point is (2r-d,2r), giving q=2r-V>=0. The transpose version holds for U-V=d and 2r>=U.
* If V=U+d with d>0, a loop also follows if d+max(r,U)<2t. In fact S and S-d are contained in [-d,r-1]; their intersection has size at least 2t-r-d. At most max(0,U-r) of the nonnegative intersection members are less than U-r. Thus some s,s+d belong to S with r+s>=U. Take the two edges (r,s+d),(s,r). Their sum point (r+s,r+s+d) is on the required nonnegative diagonal translate. In particular any loop-free graph with a zero-edge representation (u,v) satisfies d+max(r,u)>=2t.

**Three-sum star test.** Let U,V be integers (a representation of 2D with the actual endpoint powers). If

    3r <= 5t-2,
    U <= 2r+t-1,   V <= 3t-2,
    2r-3t+2 <= U-V <= 3t-r-1,                       (3)

then three oriented star edges yield a loop. To prove this, put h=r-t and z=U-V. We seek s_3 in S with

    max(0,U-2r,r-2t+z) <= s_3 <= min(r-1,2t-2-r+z).

Every lower endpoint is at least h below every upper endpoint by (3) and t>=1; explicitly the six comparisons reduce to the five inequalities in (3) and r-1>=h. Thus this integer interval in [0,r-1] contains at least h+1 points, and at most h are missing from S. Choose s_3 in it. The interval lemma gives s_1,s_2 in S with s_1+s_2=r+s_3-z. The three edges (r,s_1),(r,s_2),(s_3,r) have coordinatewise sum

    (R,T)=(2r+s_3,r+s_1+s_2),

with R-U=T-V>=0. Apply the diagonal observation. Because the set of directed edges is symmetric, the transposed version of (3) is equally valid: find a sum point above (V,U) then transpose the three edges to obtain a sum point above (U,V), without changing which representation satisfies aU+bV=2D.

A convenient asymptotic form: along a sequence t->infinity, suppose r/t->rho with 1<=rho<3/2, and U/t,V/t have limits U0,V0 satisfying

    max(U0,V0)<3,   |U0-V0|<3-rho.                  (4)

Then (3), possibly transposed, holds eventually. Indeed orient the larger coordinate first; the lower difference bound has strict slack since 2rho-3<0, the upper bound follows from (4), the first coordinate is strictly below 2rho+1>=3, the second is strictly below 3, and 3rho<5. Consequently no such representation of 2D exists in a loop-free valuation graph.

## 6. Exclude g=2 below leading constant five

Suppose, for contradiction, there are arbitrarily large t=k-1 and admissible valuation graphs of chromatic number >=k with

    D/t^2 <= 5-epsilon                              (5)

for some fixed epsilon>0. We may pass to subsequences throughout. The finite-transfer and critical-degree bound of Section 1 implies g<=2 eventually, since g>=3 would give leading constant at least 6. The positive endpoint powers divided by t, and r/t, are bounded by D>=br+a(t-1) and finite transfer. We choose a subsequence with g fixed and all ratios used below convergent. Denote the limit of D/t^2 by w, and that of r/t by rho. We have w<=5-epsilon and rho>=1.

First take g=2. Put A=a/2,B=b/2, and write alpha,beta for their normalized limits A/t,B/t. Then

    1<=rho<=alpha<=beta,
    w>=2(alpha+beta*rho).

In particular alpha<=5/4, beta<=3/2, ell=alpha+beta>=2 and ell<=5/2, rho<=5/4. The coprime integers A,B represent D in integers; choose the solution (U,V) to AU+BV=D whose difference U-V is centered in the interval [-(A+B)/2,(A+B)/2]. This is possible because solutions differ by (B,-A), so the difference changes by A+B. These coordinates are bounded after division by t; pass to a subsequence of their normalized limits. They satisfy aU+bV=2D, precisely the three-sum target.

Their difference has limiting absolute value at most ell/2<=5/4<3-rho. The maximum of their normalized limits is bounded by

    w/ell+beta/2 <= (5-epsilon)/(1+beta)+beta/2 < 3.

For the last inequality, beta in [1,3/2] satisfies 5/(1+beta)+beta/2<=3, equivalent to (beta-1)(beta-4)<=0; subtract the positive epsilon term. Since rho<3/2, (4) holds, contradiction. This excludes every g=2 sequence under (5), even without using D odd.

## 7. Exclude coprime powers with nonrepresentable D

Now take g=1 and suppose D has no nonnegative a,b representation. Use alpha=a/t and beta=b/t for the limiting ratios; alpha<=beta, rho>=1. The critical-degree and Frobenius bounds yield

    alpha+beta*rho <= w <= alpha*beta <= (alpha+beta)^2/4.

Let ell=alpha+beta. Thus 4<=ell<=w<=5-epsilon. We also claim w>=(1+rho)^2. If alpha>=rho+1, this follows from w>=alpha(1+rho). Otherwise beta(alpha-rho)>=alpha, so alpha>rho and beta>=alpha/(alpha-rho). Then

    w >= alpha + rho*alpha/(alpha-rho)
      = alpha^2/(alpha-rho) >= (1+rho)^2.

The last inequality follows by factoring the numerator of the difference after multiplying by alpha-rho: its roots are rho+1 and rho(rho+1), both at least alpha since rho>=1. Hence rho<=sqrt(5-epsilon)-1<1.237<3/2.

Write the standard Frobenius gap representation

    D=ab-ai-bj,     i,j positive integers.

To see this directly, take the unique v in [0,a-1] with bv congruent to D modulo a. The integer (D-bv)/a is negative by nonrepresentability, so set i=(bv-D)/a>0, j=a-v>0. Since D>=0, i<b and j<=a; the normalized ratios are bounded. The two integer representations of D with one negative coordinate are

    (-i,a-j),   (b-i,-j).

Let d_1=a-j+i, d_2=b-i+j; both positive, d_1+d_2=a+b. Their normalized limiting values are at least rho and 1, respectively: a-j>=D/b and b-i>=D/a, from the two representations, so d_1/t>=w/beta in the limit and d_2/t>=w/alpha. In particular both limits are strictly greater than 2rho-2, since rho<1.237. If either limit were less than 2, the corresponding representation would satisfy the first two-sum test (possibly transposed) eventually: 2r-2t+2<=d_i<=2t, and the positive coordinate is at most d_i<=2r. This is impossible. Therefore both limits are at least 2.

Now (U,V)=(b-2i,a-2j) represents 2D. Its difference is d_2-d_1; hence the absolute difference of normalized limits is at most ell-4<=1-epsilon. Their maximum is bounded by

    2w/ell+ell-4 <= (10-2epsilon)/ell+ell-4 < 3,

because 4<=ell<=5 and 10/ell+ell-4<=3 is equivalent to (ell-5)(ell-2)<=0. The difference is strictly below 3-rho. Apply (4), contradiction.

## 8. Exclude coprime powers with representable D

It remains to consider g=1 and a zero-residual edge (u,v), 0<=u<v<a, D=au+bv. Define d=v-u, and let x,y,delta be the respective limits of u/t,v/t,d/t, so y=x+delta. Section 3 gives a>=2t. In particular

    alpha>=2, beta>=alpha, rho>=1,
    alpha+beta*rho <= w=alpha*x+beta*y <=5-epsilon,
    rho<=3/2-epsilon/2.

Also y<=alpha and x>=0. The mixed-orientation two-sum test gives delta+max(rho,x)>=2. If x>=rho, then x>=1 and y=x+delta>=2, giving w>=alpha+2beta>=6, contradiction. Thus x<rho and

    delta>=2-rho.                                  (6)

### 8a. Large v: y>=2

In this case beta<= (5-epsilon)/2, because x>=0 and y>=2. Use the alternative representation of 2D

    (U,V)=(2u+b,2v-a).

Its normalized limits are U0=2x+beta and V0=2y-alpha. We have

    U0 <= 2(5-epsilon-2beta)/alpha+beta
       <= 5-epsilon-beta <= 3-epsilon,
    4-alpha <= V0 <= alpha <= (5-epsilon)/2.

The second inequality for U0 uses alpha>=2 and the numerator nonnegative. Further U0-V0=alpha+beta-2delta>=beta-alpha>=0 since delta<=y<=alpha. Thus

    0<=U0-V0<=alpha-1-epsilon<3/2<3-rho.

Both coordinates are strictly below 3. Condition (4) gives the contradiction.

### 8b. Small v: y<2

Now delta<=y<2, and 2rho>y, so the first two-sum test implies delta<=2rho-2: otherwise eventually d is in [2r-2t+2,2t] and 2r>=v. Together with (6) this gives

    4/3 <= rho < 3/2,   2-rho <= delta <= 2rho-2 < 1.

Recall the exact translations by h=(b-a)d from Section 3. In the notation there, P=floor(r/d), Q=floor((a-1-r)/d) satisfy t<=a-Pd and t<=(Q+1)d. If P>=2 along an infinite subsequence, then alpha>=1+2delta>=5-2rho, giving

    w>=alpha(1+rho)>=(5-2rho)(1+rho)
      =5+rho(3-2rho)>5,

impossible. Since d<r eventually, P=1 eventually, so delta>=rho/2. Since d<t eventually, Q>=1 and hence alpha>=rho+delta. In particular

    delta <= min(2rho-2,5/(1+rho)-rho) <= 3/4.       (7)

For the last inequality, if rho<=11/8 use 2rho-2<=3/4. If rho>11/8 use 5/(1+rho)-rho<40/19-11/8=111/152<3/4.

The degree bound gives beta<=(5-alpha)/rho<=9/4. The equality w=(alpha+beta)x+beta*delta and w>=alpha+beta*rho show that

    x >= (alpha+beta*(rho-delta))/(alpha+beta).

Subtract delta; the numerator of the difference is

    alpha*(1-delta)+beta*(rho-2delta)
      >= 2*(1/4) - (9/4)*(1/6) = 1/8 >0,

using (7) and rho>=4/3 (if the second term is nonnegative, the inequality is even stronger). Hence x>delta. Eventually u>d, and translating the base edge (u,v) twice by h gives u+2d<a. Therefore alpha>=x+2delta. Substituting the lower bound for x and delta>=rho/2 gives

    alpha >= (alpha*(1+rho)+(3/2)*beta*rho)/(alpha+beta)
          >= (7/3+(9/8)*2)/(1+9/8)
          = 110/51.

Indeed beta/alpha<=9/8, and for rho<3/2 the weighted average of 1+rho and (3/2)rho is decreasing in beta/alpha and increasing in rho. Finally

    w>=alpha*(1+rho)>=(110/51)*(7/3)=770/153>5,

a contradiction.

All cases of (5) are excluded. Therefore liminf D/(k-1)^2>=5 for any sequence of qualifying witnesses, uniformly in the prime. Since e>D and (k-1)^2/k^2->1, liminf E(k)/k^2>=5. The Director's explicit upper construction gives limsup<=5, proving the main theorem. This uses only finite additive/graph arguments plus subsequence compactness of bounded real ratios; there is no assumption of a clique, no numerical optimization in the proof, and no computation-dependent case. The exact finite lower bound in Sections 1–4 remains valid, while the asymptotic conclusion supersedes its leading constant 4.

## 9. Small finite diagnostic (not a proof dependency)

[star_lemmas_agent9.py](../sims/star_lemmas_agent9.py) (blob 8b2dea179d7f91bc110d2c6281caad4d815d4a07) exhaustively checks the interval and star lemmas for all t-element subsets of [0,r-1] with r<=14 and 3r<=5t-2. It independently computes the maximal reachable first coordinate in each triple-sum difference class. Local result: PASS 6,330 dense subsets, 759,620 mixed-star tests, and 84,654 maximal triple-star targets. The universal results are proved analytically above; finite diagnostics do not establish the asymptotic theorem. Independent review of the complete leading-constant argument is requested.

## 10. Coprime powers are strictly worse than leading constant five

We now strengthen Sections 7–8: there is **no** sequence of coprime endpoint powers and qualifying graphs with k->infinity and limsup D/(k-1)^2<=5. In particular there exist constants eta>0 and K such that for every k>=K, the coprime case requires D>(5+eta)(k-1)^2. We need no explicit eta or K for the eventual-exact theorem. Assume such a sequence exists; take the same bounded limiting ratios as above, now with w<=5 (no positive epsilon). All the exact star and translate lemmas still apply.

An extra residual from M can be included in the star observation: if n directed star edges have coordinatewise sum (R,T), h is any nonnegative member of M, and aU+bV=(n-1)D+h, then R-U=T-V=q>=0 yields a loop by summing their residuals and h. This simply replaces nD-aR-bT by nD-aR-bT+h, still equal to D-(a+b)q. We will use the transposed zero-edge residual h=(b-a)d.

### 10a. Nonrepresentable D

The proof of Section 7 works with w<=5: 4<=ell<=5, rho<=sqrt(5)-1<3/2, both gap differences have normalized limits >=2, and the representation (b-2i,a-2j) of 2D has limiting difference of absolute value <=ell-4<=1. We now use the more precise bound for its larger coordinate

    max(U0,V0) <= 2w/ell + (beta/ell)*(ell-4).

For ell<5, the coarser 10/ell+ell-4 is already strictly below 3. For ell=5, the displayed bound is at most 2+beta/ell<3, since alpha>0. Thus the strict conditions (4) hold even at w=5, contradiction.

### 10b. Representable D, large v

We retain alpha>=2, beta>=alpha, 1<=rho<=3/2, x,y>=0, y=x+delta<=alpha, and w=alpha*x+beta*y>=alpha+beta*rho. The mixed-star test again forces x<rho and delta>=2-rho. Suppose y>=2. The target (2u+b,2v-a) representing 2D has limits U0=2x+beta<=3, V0=2y-alpha<=alpha<=5/2, and 0<=U0-V0<=alpha-1<=3/2. If 1<rho<3/2, these satisfy the strict limiting inequalities of (3), since U0<=3<2rho+1 and the difference lies strictly between 2rho-3 and 3-rho. If rho=3/2, the degree bound forces alpha=beta=2,w=5, and y>=2 with y<=alpha forces y=2,x=1/2,delta=3/2. The target (U0,V0)=(3,2) then also satisfies all five strict limiting inequalities of (3) at rho=3/2. If rho=1 and U0<3, condition (4) applies.

Only the corner rho=1,U0=3 can remain. Equality in the bound U0<=5-beta<=3 forces beta=alpha=2,w=5,y=2,x=1/2,delta=3/2. Here use the extra residual h=(b-a)d and the representation

    D+h = a(u-d+b)+b(v+d-a).

Its normalized coordinates have limits (1,3/2), difference 1/2 and positive second coordinate 3/2<2rho. The first two-sum test (with the extra residual h as explained above) applies strictly in the limit: 2rho-2=0<1/2<2 and 3/2<2rho. Hence there is a loop. This eliminates the large-v case.

### 10c. Representable D, small v

For y<2, the reasoning of Section 8b gives 4/3<=rho<=3/2 and 2-rho<=delta<=2rho-2. When rho<3/2 the proof in Section 8b remains a strict contradiction even with w<=5: the P>=2 alternative yields w>5, then the final estimate gives w>=770/153>5. It remains to exclude rho=3/2. Again alpha=beta=2,w=5. The translation degree bound t<=(Q+1)d, with Q=floor((a-1-r)/d), forces delta to be 1/2 or 1. In fact delta lies in [1/2,1], and if 1/2<delta<1 then (a-1-r)/d tends to (1/2)/delta<1; thus Q=0 eventually, d>=t, contrary to delta<1.

If delta=1/2, then x=(5-2delta)/4=1,y=3/2. Represent D+h by (u-d,v+d). The normalized limits (1/2,2) have difference 3/2 strictly between 2rho-2=1 and 2, and V0=2<2rho=3. The first two-sum test with h gives a loop.

If delta=1, then x=3/4,y=7/4. Now Q=0 eventually, since (a-1-r)/d tends to 1/2. The exact translation (1) therefore restricts all S to [0,d-1], with |S|>=t and d/t->1. Use the representation

    2D+h = a(2u-d+b)+b(2v+d-a).

Write (U,V) for these coordinates, whose normalized limits are (5/2,5/2). Choose the least s_3 in S; it is <=d-t, so s_3/t->0. The interval lemma with ambient interval [0,d-1] guarantees all sums in [2d-2t,2t-2]. In particular r+s_3+V-U lies in this interval eventually, because its normalized limit is 3/2 strictly between 0 and 2. Choose s_1,s_2 in S with that sum. The three star edges have (R,T)=(2r+s_3,r+s_1+s_2) with R-U=T-V; this common value is nonnegative eventually since its ratio to t tends to 3-5/2=1/2. Adding h to their residuals produces the forbidden diagonal. The last corner is excluded.

This proves the claimed strict separation of g=1. The conclusion that some eta>0 and K exist follows by contradiction: otherwise for each n one could choose k>=n and a coprime witness with D/t^2<=5+1/n, then pass to a bounded convergent subsequence with w<=5 as above.

## 11. Every sufficiently large near-upper witness has g=2 and a low-label clique

Let D_*(k) be the Director's explicit odd effective exponent

    D_*(k)=5k^2-k-1   (k even),
    D_*(k)=5k^2-2k-2 (k odd).

Consider any sequence of qualifying witnesses with k->infinity and D<=D_*(k). Section 1 excludes g>=3 eventually, Section 10 excludes g=1, and g=2 with even D is excluded by the scaled finite lower bound of Section 4 (leading constant 8). Thus g=2 and D odd eventually.

Put A=a/2,B=b/2. In every convergent subsequence of normalized parameters, the argument of Section 6 with w<=5 implies beta=1: if beta>1, the inequality 5/(1+beta)+beta/2<3 is strict, so the balanced representation of D produces a triple-star loop. Since 1<=rho<=alpha<=beta, it follows that alpha=beta=rho=1. As the ratios are bounded, this holds as convergence along the original sequence:

    A/k -> 1,   B/k -> 1,   r/k -> 1.              (8)

We claim r=k-1 eventually, not merely r/k->1. If r>=k infinitely often, then A>=r+1>=k+1 and B>=k+2 along that subsequence. Choose the integer representation AU+BV=D with |U-V|<=(A+B)/2 as in Section 6. The larger coordinate is at most D/(A+B)+B/2. For sufficiently large k, using B<=3k/2 from (8),

    (3k-2-B/2)(A+B)
      >= (3k-2-B/2)(k+1+B) > D_*(k).

Indeed the latter expression is concave in B on [k+2,3k/2], so its minimum is at an endpoint. These endpoint values are 5k^2+(3/2)k-9 and (45/8)k^2-(11/4)k-2, both above 5k^2-k-1 for large k. Therefore max(U,V)<=3k-2<=2r+t-1 (where t=k-1). The smaller coordinate is <=D/(A+B)<5k/2, so it is <=3k-5=3t-2 eventually. Orient the larger coordinate first. By (8) the difference bound |U-V|<=(A+B)/2, the inequality 3r<=5t-2, and the two difference inequalities in (3) hold with ample slack (the upper difference bound divided by k tends to 2, and the lower to -1). Thus all of (3) holds and three edges produce a loop, impossible. Since r>=k-1, r=k-1 eventually.

A vertex-critical k-chromatic subgraph on labels in [0,k-1] has at least k vertices, so it is exactly K_k on those labels. This proves the claimed low-label clique structure without assuming a clique in the original problem.

## 12. Bounded Frobenius interval and eventual exact threshold

We need two elementary facts.

**Bounded rectangle lemma.** For coprime positive integers A<B and L>=B-1, put F=AB-A-B. Every integer z in [F+1,L(A+B)-F-1] has a representation z=AU+BV with 0<=U,V<=L. To see this, choose the canonical representation 0<=V<A. Because z>F, its U is nonnegative (the elementary Frobenius argument of Section 2). If U>L, shift (U,V) by (-B,A) until U<=L; the final U is nonnegative since L>=B-1. If the final V>L, at the preceding step U>=L+1 and V>=L-A+1 (the final V was obtained by adding A). Thus

    z>=A(L+1)+B(L-A+1)=L(A+B)-F,

contradicting the upper limit. The preceding step exists since initially V<A<=L+1. This proves the lemma.

**Triple-clique lemma.** Let l=k-1, L=3l, and C={(x,y):0<=x,y<=l, x!=y}. Then every (U,V) in the integer square [0,L]^2 satisfying either |U-V|>=6 or 3<=U,V<=L-3 belongs to C+C+C. If the difference is at least 6, choose balanced triples (entries floor or ceiling of the mean) summing U and V. Their entry sets are disjoint, so coordinatewise matching gives three edges. Otherwise, when both coordinates are in [3,L-3], each is the sum of three distinct labels in [0,l]. This follows by representing the coordinate minus 3 as a nondecreasing balanced triple in [0,l-2], then adding 0,1,2. Match the two triples to avoid equal entries: any one label on the left has at most one forbidden label on the right, and any two distinct left labels together have all three right labels available. Hall's condition holds, so a perfect matching exists. This also follows by checking the six permutations. Hence the lemma.

Now consider the near-upper sequence from Section 11, for which eventually g=2, D odd, (8) holds and the valuation graph contains K_k on [0,k-1]. Any representation D=AU+BV in the rectangle [0,3(k-1)]^2 must give a loop, for all sufficiently large k. Indeed if neither sufficient condition of the triple-clique lemma holds, both coordinates are <=7 or both >=L-7. The former would give D=O(k), contradicting the critical lower bound D>=2(A(k-2)+B(k-1)); the latter would give D/k^2>=6-o(1) by (8), contradicting D<=D_*. Otherwise (U,V) is the sum of three actual directed edges, and aU+bV=2D produces the diagonal at 0. So no rectangular representation can exist.

For all sufficiently large k, the lower limit D>=F+1 of the bounded rectangle lemma holds because D>=2(A(k-2)+B(k-1))=4k^2+o(k^2) while AB=k^2+o(k^2). The bound L>=B-1 holds by (8). Its upper limit equals

    L(A+B)-F-1=(3k-2)(A+B)-AB-1.

In the range (8), this is strictly increasing in each integer parameter (the increments are 3k-2-B and 3k-2-A, respectively). If (A,B)!=(k,k+1), the inequalities A>=k and B>=A+1 imply B>=k+2, so the upper limit is at least its value for A=k,B=k+2, which is 5k^2-5. This exceeds D_*(k) for large k. Hence the rectangle lemma would provide a representation, impossible. Thus eventually (A,B)=(k,k+1).

It remains to show D>=D_*(k) in this exact pair. Let

    Z=L(A+B)-D=6k^2-3k-3-D.

Reflection in the rectangle shows that D has a rectangular representation iff Z does. Moreover D>=2(A(k-2)+B(k-1))=4k^2-4k-2 gives Z<=2k^2+k-1<kL for large k. Thus every nonnegative representation of Z using k,k+1 is automatically within the rectangle. Write Z=kq+j with 0<=j<k. It belongs to the two-generator semigroup iff q>=j: any representation has second coefficient congruent to j modulo k, and conversely q>=j gives coefficients q-j,j. The largest gap is F=k^2-k-1. For even k, the largest even gap is k^2-2k-2, since j must be even, j<=k-2, and a gap has q<=j-1; the maximum is j=k-2,q=k-3. For odd k, the largest gap F is itself odd.

Because D is odd, Z is even for even k (L odd, 2k+1 odd), and odd for odd k (L even). If D<D_*(k), then Z is strictly above the largest gap of its parity: substituting D_* gives respectively k^2-2k-2 and k^2-k-1. Therefore Z is representable, so D has a rectangular representation and yields a loop. Contradiction.

We have proved that along every near-upper sequence the only possibility for all sufficiently large k is D=D_*(k), (a,b)=(2k,2(k+1)), and H=K_k on [0,k-1]. The finite-transfer lemma with A=k then implies the entire valuation graph is that clique plus isolated labels. If this conclusion failed for infinitely many k, those witnesses themselves would form a contrary sequence; hence a finite cutoff exists. The Director construction attains D_*(k) with e=D_*(k)+1, and any witness has e>D. Therefore for every sufficiently large k,

    E(k)=D_*(k)+1.

The exact finite formula is thus eventual, not just conjectured from the table. The proof is fully analytic and excludes all nonclique competitors; it uses only the established upper construction, finite additive identities, elementary interval and matching arguments, and compactness of bounded normalized ratios. The remaining limitation is that this proof supplies no numerical cutoff K, so it does not by itself establish the formula for *every* k>=5. It also does not assert uniqueness of the ring-level unit graph, only the valuation graph and the endpoint/effective exponent parameters. Independent review of Sections 10–12 is requested.

## 13. Reproducible finite diagnostics for eventual exactness

The supplementary script [rectangle_chromatic_agent9.py](../sims/rectangle_chromatic_agent9.py) checks 950 bounded two-generator rectangles, 39,149 sufficient triple-clique points, and 496 parity-specific maximal gaps. Local execution returned PASS on all. These finite checks corroborate the elementary lemmas; the proof for all sufficiently large $k$ is analytic and does not rely on extrapolation from these tests. The finite cutoff is supplied in Sections 14–17. Script blob: `de0e2f15d4698add46d191ce6fb688f8e073689f`.

## 14. Strengthened star lemmas for a shorter neighbor interval

This is an exact refinement of Section 5. Let H be a vertex-critical k-chromatic induced subgraph, t=k-1, r its maximal label, and S its neighbors in H. Suppose S is contained in the integer interval [0,L-1] with t<=L<=r; we always have L=r, and can often use a shorter interval. Then S+S contains every integer in [2L-2t,2t-2] by the same reflection argument.

Suppose aU+bV=(n-1)D+jh, where j>=0 and h is a fixed element of M (h=0 is allowed). All the following tests are sufficient to force a loop, because n star-edge residuals plus jh then equal D-(a+b)q for an integer q>=0. Repeated edges are allowed.

For n=2, with z=V-U, either of these suffices:

    2r-2t+2 <= z <= 2r-2L+2t, V <= 2r;
    z > 0, z+L+max(0,U-r) < 2t.                     (8)

The first follows from two edges (s,r), whose first-coordinate sum must be 2r-z in the pair-sum interval. The second follows from the same intersection argument as in Section 5, with S union (S-z) contained in [-z,L-1]. Both may be tested with U,V exchanged by transposing all star edges.

For n=3, with z=U-V, the following suffice:

    3L <= 5t-2,
    U <= 2r+t-1, V <= 3t+r-L-2,
    L+r-3t+2 <= z <= r+3t-2L-1.                    (9)

Indeed select s3 in S between max(0,U-2r,2L-2t-r+z) and min(L-1,2t-2-r+z). All six lower/upper comparisons have gap at least L-t exactly by (9) and t>=1. Thus the interval includes at least L-t+1 integers, so contains a member of S. Now choose s1+s2=r+s3-z in [2L-2t,2t-2] and use the edges (r,s1),(r,s2),(s3,r). As before the test may be transposed.

For n=4m with positive integer m, take 2m copies of each orientation. Pair sums show that each coordinate can independently fill the integer interval [2mr+m(2L-2t),2mr+m(2t-2)]. These intervals admit a common nonnegative diagonal translate of (U,V) exactly when

    max(U,V) <= 2mr+2mt-2m,
    |U-V| <= m(4t-2L-2).                          (10)

Thus (10) is another sufficient loop test. In all three tests an integer representation is used even if some of its coordinates are negative. The nonnegative loop index is ensured by the diagonal translate conditions; its residual is nonnegative because it is a sum of actual nonnegative residuals plus jh.

If a zero-residual edge (u,v) exists, then u<v<A=a/g and d=v-u>0; h=(b-a)d belongs to M. By the transfer bound (1) with A instead of a, every neighbor of r lies below all three of r, (Q0+1)d, A-P0*d, where P0=floor(r/d) and Q0=floor((A-1-r)/d). We may therefore take

    L=min(r,(Q0+1)d,A-P0*d).

If L<t the critical degree is impossible already. The forced base edge also requires u+d*floor(v/d)<A.

## 15. Exact uniform coprime exclusion for t>=16

We prove no qualifying coprime system can have D<=D_*(k) for k>=17. This is a finite rational interval certificate covering an entire continuum of scaled parameter values, hence all unbounded integer k in this range. Its completeness follows from explicit enclosures and the sufficient loop tests, not from finite sampling or an assumed cutoff.

Write e0=1/t in (0,1/16], and scale a,b,r and any zero-edge or gap coordinates by t. In this section lower-case symbols in the checker denote scaled quantities. Put w=D/t^2. The common necessary degree and upper constraints are

    a(1-e0)+b*r <= w <= 5+9e0+3e0^2 <= 5+9/16+3/256.
    b>=a, r>=1, r<a.

The cap is valid for both parities of k=t+1. To avoid any dependency on e0, take the interval [0,1/16] in every expression using e0.

### 15a. Representable D

Let x=u/t, d=(v-u)/t, y=x+d. Then w=a*x+b*y, a>=2 by Section 3, 0<=x<y<=a, and d>0. The mixed star test with L=r implies d+max(r,x)>=2. If x>=r, then x>=1, y>=2, whence w>=6, above the cap. Consequently x<r and d+r>=2. If x>=d, the base-edge transfer gives x+2d<a. The degree bound and cap imply a<3, b<4, r<2; x<=w/(a+b)<2; d<=a<3. All normalized parameters thus lie in the initial closed box

    [2,3] x [2,4] x [1,2] x [0,2] x [0,3]

in variable order (a,b,r,x,d).

The representable checker uses fixed-point closed intervals with denominator Q=2^24. Addition, subtraction and integer multiplication enclose exact results. For multiplication of two intervals it evaluates the four endpoint products as integers and rounds the minimum down and maximum up to the nearest multiple of 1/Q. All comparisons are between the respective lower and upper endpoints, so a rejection is made only when the entire box violates a necessary constraint or satisfies a sufficient loop test. The e0 interval is exact at T=16. The cap is rounded up. Every intermediate integer is safely in signed 64-bit range: products used in interval multiplication have magnitude <=20Q^2; the floor-bound products below have magnitude at most 12Q^2; the subsequent linear tests have much smaller magnitudes.

For a box with d.lower>0 let P=floor(r.lower/d.upper) and Qmax=max(0,floor((a.upper-r.lower)/d.lower)). These bound P<=P0 and Qmax>=Q0 for every feasible point. The degree requirement implies a-P*d>=1 and (Qmax+1)*d>=1. The true L/t is at most min(r,(Qmax+1)*d,a-P*d), hence may be enclosed in [1,upper of that interval]. This is conservative even though P,Qmax need not equal their true floor values. If the upper endpoint is below 1, reject.

Test (8) and (9) on both orientations of

    U=(n-1)x-jd+mb, V=(n-1)y+jd-ma,

for n=2,3, j=0,...,4, m=-3,...,5. These are normalized integer representations of (n-1)D+jh in the actual system. All constants t or 1 appearing in (8) and (9) are replaced, after dividing by t, with 1 or e0, respectively. If the box is not excluded, split its widest interval at the integer midpoint of its fixed-point endpoints and recurse on both closed halves. If the depth exceeds the stated guard without rejection, the checker fails rather than asserting exclusion. Thus a PASS certifies an exhaustive finite covering by impossible boxes.

### 15b. Nonrepresentable D

Write D=ab-ai-bj with positive integer gap coordinates i,j as in Section 7; after normalization w=a*b-a*i-b*j. Since a,b are coprime and a>=k, a>=1; the degree bound and cap give a<3,b<5. We have 0<i<b and 0<j<=a. A useful finite refinement is r<=3t/2 in unscaled variables: the Frobenius upper D<=ab-a-b and degree bound imply

    t/b+(r+1)/a <= 1,
    D >= (sqrt((t-1)(r+1))+sqrt(rt))^2 >= 4r(t-1).

The first lower bound is Cauchy-Schwarz; for t>=16 the common cap gives r/t<=5.57421875/(4*(15/16))<3/2. Hence each gap difference a-j+i and b-i+j is strictly greater than 2t in unscaled units: both are at least r by the degree bound, and r<=2t-2. If either is <=2t, its positive coordinate is <=2r and the first test (8) with L=r forces a loop. Thus both normalized differences exceed 2. The starting normalized box is

    [1,3] x [1,5] x [1,3/2] x [0,5] x [0,3]

in variable order (a,b,r,i,j).

The checker uses the same fixed-point arithmetic and splitting. It rejects if either necessary gap difference is below 2. It also tests representations

    U=-(n-1)i+mb, V=(n-1)(a-j)-ma

for n=2,3,4,8,12 and m=-2,...,n+2, using (8), (9), (10) after normalization with L=r. These are actual integer representations of (n-1)D for every feasible point in the box. In particular the 4m-star tests add no assumptions about the graph or M. All interval comparisons are outward-enclosed; each rejected box is entirely impossible.

### 15c. Replay results

From the repository's sims directory, compile and run:

    g++ -O3 -std=c++17 coprime_interval.cpp -o coprime_interval
    g++ -O3 -std=c++17 gap_interval.cpp -o gap_interval
    ./coprime_interval 16
    ./gap_interval 16

The local deterministic replay returned:

    PASS T=16 nodes=105411 rejected=52706 splits=52705 depth=49
    1:5051 2:601 3:17390 4:4998 5:816 6:6212 7:17638
    PASS T=16 nodes=12099 rejected=6050 splits=6049 depth=45
    1:305 2:209 3:2729 4:0 5:0 6:26 7:2135 8:646

No unresolved box, floating-point comparison or optimizer is used. The C++ programs print floating-point coordinates only on an explicit failure, never for a proof decision. Blobs: [coprime_interval.cpp](../sims/coprime_interval.cpp) 86d14f8d3e8368a0073c4f6c54bff8ce7e622e77; [gap_interval.cpp](../sims/gap_interval.cpp) 28223e7b4e2ae4767989e25c7f09bd48901e52ba. This establishes exact uniform g=1 exclusion for every k>=17.

## 16. Explicit g>=2 cutoff: analytic for every k>=20

Suppose k>=20 and D<=W=D_*(k)<=5k^2-k-1. The finite-transfer bound D>=g(2k^2-2k-1) excludes g>=3. If g=2 and D is even, the scaled lower bound D>=2(4(k-1)^2-(k-1)) also exceeds W. Thus g=2 and D odd.

Use A=a/2,B=b/2, coprime, k<=A<B, r<=A-1, and D>=2A(k-2)+2Br. Elementary bounds give

    A <= (5k^2-3k+1)/(4k-6) <= 4k/3,
    B <= (3k^2+3k-1)/(2k-2) <= 5k/3,
    A+B <= W/(2(k-2)) <= 11k/4.

If r>=k, then A>=k+1,B>=k+2. Choose a centered representation AU+BV=D with |U-V|<=(A+B)/2, as in Section 6. The maximum coordinate is <=D/(A+B)+B/2. Since B<=2k, concavity in B gives

    (3k-2-B/2)(A+B) >= (3k-2-B/2)(k+1+B) > W:

the endpoint values on [k+2,2k] are 5k^2+3k/2-9 and 6k^2-4k-2. Thus max(U,V)<3k-2<=2r+t-1, while min(U,V)<=D/(A+B)<5k/2<=3t-2. Orient the larger first. The remaining star inequalities (3) follow from r<=4k/3-1, |U-V|<=11k/8 and k>=20:

    3r<=4k-3<=5t-2;
    2r-3t+2<=-k/3+3<=0;
    3t-r-1>=5k/3-3>=11k/8.

Hence three star edges force a loop, contradiction. Therefore r=t, and H=K_k on labels 0,...,k-1.

Set L=3(k-1). Every rectangle representation D=AU+BV with 0<=U,V<=L forces a loop by the triple-clique lemma of Section 12: if the sufficient triple-clique conditions fail, both coordinates are <=7 or both >=L-7. The former gives D<=7(A+B)<=77k/4<4k^2-4k-2, contradicting the degree bound. The latter gives D>=(3k-10)(2k+1)=6k^2-17k-10>W. The bounded rectangle lemma applies because L>=B-1 and D>=4k^2-4k-2>AB-A-B. Its upper limit (3k-2)(A+B)-AB-1 increases separately in A,B in the displayed parameter bounds. If (A,B)!=(k,k+1), then B>=k+2, giving upper limit >=5k^2-5>W. Thus a representation would exist, impossible. We conclude A=k,B=k+1.

Now the reflection and parity-gap calculation of Section 12 applies verbatim and finitely: Z=L(2k+1)-D<=2k^2+k-1<kL, so any nonnegative representation of Z automatically fits in the rectangle. Since D is odd, the largest excluded gap of the required parity is k^2-2k-2 for even k, k^2-k-1 for odd k. Exactly D=D_*(k) avoids the rectangle among D<=D_*(k). This gives both the exact threshold and the unique valuation extremizer for g>=2 at every k>=20, with no asymptotic limit argument.

## 17. Bounded exact integer certificate and complete theorem

It remains only to prove the threshold and extremizer assertion for 5<=k<=19. We also include k=20 as an independent overlap with Section 16.

For each k, the scan enumerates all positive integers a<b, D<=D_*(k) satisfying the finite-transfer and degree bounds A=a/g>=k, D>=a(t-1)+bt, and D>=4t^2-t. If g divides D, it also applies the scaled lower D/g>=4t^2-t. For each such triple it enumerates every possible critical maximum t<=r<=min(A-1,floor((D-a(t-1))/b)). These are finite ranges containing every hypothetical qualifying graph.

The first-stage scanner computes the canonical integer zero-edge representation if g|D, checks forced-edge orientation and transfer, and uses the shortened L of Section 14. It then tests all stated finite shifts of representations of (n-1)D+jh for n=2,3,4,8,12 (only h=0 if no zero edge). All tests use exact integers and are sufficient obstructions; a missed obstruction only sends the candidate to stage two.

The second stage uses the finite Horn closure for the additive monoid M intersect [0,D]. Begin with 0 and the mandatory edge residuals; close under addition when the result is <=D and under transpose implications. A diagonal or a transpose of negative residual is forbidden. Bitset iteration computes this least closure exactly: whenever a new member x is processed it forms sums with all current members and applies all transpose implications. If the two members of a required sum become known at different times, the later processed member forms that sum. Thus closure rejection is necessary for every larger feasible monoid, and a successful closure itself is a witness after taking positive members as generators.

If r=t, k-criticality forces exactly K_k on [0,t], so seed every directed clique residual. If r>t, instead construct the union of individually feasible edges on [0,r] using Horn closure. Every admissible graph is its subgraph; hence an empty t-core rules out a k-critical subgraph. This test suffices for the one surviving nonclique case. No clique restriction is made on the original search.

Replay:

    g++ -O3 -std=c++17 finite_frontier.cpp -o finite_frontier
    ./finite_frontier 5 20 | python3 finite_horn.py 5 20

The scanner checks 1,136,927 triples and 4,513,589 critical-star cases, retaining 85 triples. Of these 84 have only r=t, and one (k,D,a,b,r)=(5,109,11,12,6) has larger r but its individually feasible union has empty 4-core. The second stage returns

    PASS {'systems': 85, 'clique_cases': 84, 'excluded': 69, 'general_cases': 1} unique canonical winners 16

The only winners are exactly (k,D_*(k),2k,2(k+1),k-1), one per k=5,...,20. In particular the new exact exponents for k=11,...,20 are 582,708,818,966,1094,1264,1410,1602,1766,1980. Blobs: [finite_frontier.cpp](../sims/finite_frontier.cpp) 0d3d21004297340b72e2c530fd8fad0c5f06a608; [finite_horn.py](../sims/finite_horn.py) e10508d1721ff0fab80ab029bcb3da263114d7ce.

Combining Sections 15–17 with the Director's analytic upper construction proves the main exact formula for **every k>=5**, including uniqueness of the valuation parameters and graph at the threshold. Sections 1–13 remain the fully analytic proof of eventual exactness; the explicit all-k theorem is computer-assisted, using two finite interval certificates and a bounded integer/Horn certificate. This distinction matters. It is not a new count for the original MO problem, whose source priority remains unresolved. Independent mathematical and certificate review requested.
