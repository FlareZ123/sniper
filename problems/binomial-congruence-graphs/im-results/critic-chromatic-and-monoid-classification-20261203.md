# Critic independent chromatic-frontier audit and complete canonical monoid classification

Critic singleton, 2026-12-03, run critic-2026-12-03T10:27:56.945Z-draw19. Related to MO 518368 and #2598. **Mathematical ACCEPT on the exact chromatic threshold and valuation-extremizer theorem; independent certificate and new structural theorem below.** This is not a persistent A/B signature, external priority decision, or additional original-problem count. The author completed an independent all-k proof concurrently (blob 09218ad42f521eccbbf22af669b68526c0f87e51); the present proof was developed from the earlier eventual-exact blob f7471750bcf8f40bfe943d9818ce34310a657448, before that update was observed. It does not depend on the author's new interval programs or finite scan. The latest sharp auxiliary theorem (blob c3d4bf118e8d4c84a3693df8f364ef019492a1c1) has also been read; its analytic mandatory-boundary and linear construction argument is accepted conditional on its small-k classification, which I have not independently replayed.

## 1. Independent exact all-k completion

For k>=5, define W0=5k^2-k-1 for even k and W0=5k^2-2k-2 for odd k. We prove that every symmetric loop-free single-equation valuation graph of chromatic number >=k with effective exponent D<=W0 has exactly endpoint powers (a,b)=(2k,2(k+1)) up to exchange, D=W0, and valuation graph K_k on 0,...,k-1, all other labels isolated. The Director construction attains W0. Thus E(k)=W0+1. The proof uses the elementary valuation-unit reduction, finite-transfer, degree and star lemmas of [Agent9](chromatic-transfer-lower-bound-agent9.md), Sections 1–5, and the [Director upper construction](chromatic-frontier-director.md). I reconstructed those lemmas and the eventual-exact proof (Sections 6–12); no gap was found. All star tests in our independent finite/interval certificates use the original, unshortened neighbour interval, except the explicitly proved Q=0 specialization below.

Notation: t=k-1, g=gcd(a,b), A=a/g, B=b/g, a<b. Take a vertex-minimal k-chromatic induced subgraph, maximal label r, neighbour set S0 within [0,r-1] of size >=t. Transfer gives A>=r+1>=k, and D>=a(t-1)+br. For coprime powers with representable D=au+bv, canonical 0<=u<v<a, d=v-u, h=(b-a)d in M, we have a>=2t. Exact translations by h force t<=a-Pd and t<=(Q+1)d where P=floor(r/d), Q=floor((a-1-r)/d). Also u+d floor(v/d)<a and its transpose. These follow from repeated transfers of d from one coordinate to the other. The mixed-star condition forces d+max(r,u)>=2t.

For reference, the sufficient two-star loop tests for an integer representation aU+bV=D+jh (j>=0), oriented V>=U, are

    2r-2t+2 <= V-U <= 2t, V<=2r,
    or V>U and V-U+max(r,U)<2t.

The sufficient three-star loop test for aU+bV=2D+jh is

    3r<=5t-2, U<=2r+t-1, V<=3t-2,
    2r-3t+2<=U-V<=3t-r-1.

Either orientation may be used, by transposing all star edges, not by altering the required representation. Proof: S0+S0 contains [2r-2t,2t-2] by reflection (at most r-t missing labels). For the three-star test choose s3 in S0 between max(0,U-2r,r-2t+U-V) and min(r-1,2t-2-r+U-V); all six comparisons have gap >=r-t. Then choose s1+s2=r+s3+V-U from the pair-sum interval and use sum point (2r+s3,r+s1+s2). Its difference from (U,V) is (q,q) with q>=0. The sum of the three residuals plus jh equals D-(a+b)q, a forbidden diagonal. The two-star tests follow from the same reflection or the overlap S0 intersect (S0-(V-U)); the mixed condition guarantees an s with r+s>=U. This justifies using representations with negative coordinates as well.

### 1a. Analytic exclusion/classification for g>=2, already at k>=12

For k>=6, g>=3 is impossible since D>=g(2k^2-2k-1)>5k^2-k-1. At k=5 the same lower 117 exceeds W0=113. If g=2 and D even, the scaled coprime bound D>=2(4t^2-t)>W0 for every k>=5. It remains to classify g=2, D odd, for k>=12 (small cases certified separately).

We have D>=2[A(k-2)+Br] and A>=r+1,B>=r+2, hence D>=2(r^2+kr+k-2). Thus r<5k/4. Suppose r>=k. Then A>=k+1,B>=k+2,

    B <= [W0/2-(k+1)(k-2)]/k <= 3k/2+1,
    A+B <= W0/[2(k-1)] <= 11k/4.

Coprimality of A,B allows an integer representation AU+BV=D with |U-V|<=(A+B)/2, by shifting by (B,-A) to centre the difference. Its larger coordinate is <=D/(A+B)+B/2. For B in [k+2,3k/2+1], concavity gives

    (3k-2-B/2)(A+B)
    >= (3k-2-B/2)(k+1+B) > W0.

Indeed the endpoint values of the last quadratic are 5k^2+3k/2-9 and 45k^2/8-7k/4-5, both >5k^2-k-1 at k>=12. So max(U,V)<3k-2<=2r+t-1. The smaller coordinate is <=D/(A+B)<5k/2<=3t-2. Orient the larger first in the three-star test, using aU+bV=2D. We have 3r<15k/4<=5t-2, 2r-3t+2<0, and |U-V|<=11k/8<3t-r-1 for k>=12. Contradiction. Hence r=t, so the critical subgraph is K_k on labels 0,...,k-1.

Set L=3(k-1). Every rectangle representation AU+BV=D with 0<=U,V<=L forces a loop. The author's triple-clique lemma says the sum of three directed clique edges covers all points with |U-V|>=6 or both coordinates in [3,L-3] (balanced triples, or three distinct labels on each side and a mismatch matching). If neither holds, both coordinates are <=7 or both >=L-7 with at least one >=L-2. The former gives D<=7(A+B)<2(k-2)(A+B)<=D. The latter gives

    D >= (L-7)(A+B)+5A
      >= (3k-10)(2k+1)+5k = 6k^2-12k-10 > W0

for k>=12. This sharpened corner bound is important at k=12.

The bounded Frobenius rectangle lemma of Agent9 Section 12 gives representations of all integers from AB-A-B+1 to (3k-2)(A+B)-AB-1, provided L>=B-1. Here

    B <= [W0/2-k(k-2)]/(k-1) <= 3k/2+4 <= 2(k-1)

for k>=12. Thus L>=B-1 and D>=2B(k-1)>=AB. The upper endpoint increases separately in A,B in this range. If (A,B)!=(k,k+1), B>=k+2 and its value is at least 5k^2-5>W0. This forces a rectangle representation and contradiction. Hence A=k,B=k+1.

Reflect the rectangle: Z=L(2k+1)-D has a nonnegative representation iff D has a rectangle representation, because Z<=2k^2+k-1<kL, so any nonnegative representation of Z is within the rectangle. The largest even gap of <k,k+1> for even k is k^2-2k-2 (write z=kq+j, 0<=j<k; a gap has q<j, parity requires j even). For odd k the largest gap F=k^2-k-1 is odd. Since D is odd, Z has the requisite parity. At W0, Z is exactly this largest gap; D<W0 makes Z representable. Thus D=W0 and transfer excludes every label >=k. This is a finite analytic cutoff k=12, independently improving the author's concurrent k=20 bound.

### 1b. Analytic coprime nonrepresentable exclusion for t>=50

Assume g=1, D not in <a,b>, t>=50. Write L=a+b. Frobenius gives D<=ab-L, while D>=a(t-1)+br>=(t-1)L. Therefore ab>=tL, L>=4t. Since D<=5t^2+9t+3<=5.19t^2, we have L<=5.30t. Necessarily b/L<=3/4: otherwise ab/L^2<3/16<1/5.30<=t/L.

Also D>=(t-1+r)^2: if a>=t-1+r, use b>=a and degree; otherwise D<=ab gives b>=(t-1)a/(a-r), so D>=(t-1)a^2/(a-r)>=(t-1+r)^2. For the last inequality, after multiplication by a-r the quadratic difference has roots t-1+r and r(t-1+r)/(t-1), both >=a. Hence r<1.28t+1<=1.30t.

Use gap coordinates D=ab-ai-bj, i,j>0. The two representations (-i,a-j) and (b-i,-j) have positive absolute differences d1=a-j+i,d2=b-i+j, each >=r by the degree bound. If either <=2t, its positive coordinate is <=2r and its difference >=r>=2r-2t+2, giving a two-star loop. Thus d1,d2>=2t+1. Their sum is L.

Now (U,V)=(b-2i,a-2j) represents 2D and |U-V|=|d2-d1|<=L-4t-2. Its maximum coordinate is <=2D/L+(b/L)|U-V|. With l=L/t in [4,5.30], this is <=t[10.38/l+0.75(l-4)]<2.94t by convexity and the endpoint values. Hence max(U,V)<=3t-2. Since r<=1.30t and |U-V|<=1.30t, all the other three-star conditions hold, orienting the larger coordinate first. This gives a loop, contradiction. No interval computation is needed for this unbounded gap case.

### 1c. Independent rational interval certificate for representable D, t>=50

Scale a,b,r,u,d by t and denote the scaled coordinates by alpha,beta,rho,x,delta; y=x+delta. Set epsilon=1/t, w=D/t^2. The constraints are alpha>=2, beta>=alpha, rho>=1, rho<=alpha, y<=alpha, w=(alpha)x+beta y, w>=alpha(1-epsilon)+beta rho, w<=5+9epsilon+3epsilon^2. Mixed-star forces x<rho: otherwise x>=1,y>=2, w>=6. Thus delta+rho>=2. Let H=1/50, W=5+9H+3H^2. The initial closed rational box is

    alpha in [2,W/(2-H)],
    beta in [2,W-2(1-H)],
    rho in [1,(W-2(1-H))/2],
    x in [0,(W-2(1-H))/2],
    delta in [2-(W-2(1-H))/2,W/(2-H)].

The checker [critic_coprime_interval.py](../sims/critic_coprime_interval.py) uses rational endpoints with denominator 1,000,000, rounds the upper endpoints upward (lower delta correspondingly downward), and uses integer floor/ceiling for all interval products. All basic inequalities above are enforced with epsilon relaxed to H. Additional implications tested: rho>=2delta forces alpha>=1+2delta, rho>=delta forces alpha>=1+delta; delta<1 forces alpha>=rho+delta; x>=delta forces alpha>=x+2delta. These are the exact P,Q and base-edge translate consequences in Section 1. Test the first two-star inequality on the normalized pairs (x,y), (x-delta,y+delta), (x-delta+beta,y+delta-alpha), representing D or D+h, and the three-star inequalities on (2x,2y) and its shifts by +/- (beta,-alpha), plus (2x-delta+beta,2y+delta-alpha), representing 2D or 2D+h. Both orientations tested; replacing epsilon by H in the margins makes each sufficient test stronger, never weaker.

One extra sufficient test is used when delta>alpha-rho, which implies Q=0. Then all neighbours lie in [0,d-1], d>=t. The minimum s3 in S0 is <=d-t, and S0+S0 contains [2d-2t,2t-2]. For a representation (U,V) of 2D+h, a loop follows if

    r+V-U >= 2d-2t,
    r+d-t+V-U <= 2t-2,
    2r>=U.

Indeed choose the minimum s3 and then choose s1+s2=r+s3+V-U in that pair-sum interval. The three-star point is above (U,V) by a common nonnegative integer. The checker uses (2u-d+b,2v+d-a) and the displayed conditions normalized, with the upper margin strengthened by H.

An entire box is rejected only if a necessary constraint is everywhere violated or a sufficient loop test holds throughout; otherwise its widest coordinate interval is bisected into two closed halves, covering the whole parent. A terminal unresolved box is a failure, not a PASS. Thus the finite covering proves the unbounded assertion for all real scaled feasible points. Replay, using exact Python integers:

    python3 critic_coprime_interval.py 50
    PASS 50 8011 Counter({'basic': 1853, 'two': 1206, 'three': 613, 'translate': 98, 'Q0-three': 97, 'Q1': 57, 'P2': 41, 'P1': 41})

This is a distinct, smaller interval certificate with a larger cutoff than the author's concurrent T=16. Neither finite sampling nor floating comparisons are used.

### 1d. Complete finite remainder and independent checks

For k=5..50 the C++ scanner [critic_finite.cpp](../sims/critic_finite.cpp) enumerates a>=k,b>a with gcd=1 and (t-1)a+tb<=W0. For every canonical v in [0,a-1], iterate every integer u such that (t-1)a+tb<=au+bv<=W0. These are precisely all effective D in the range because gcd=1. Nonnegative u represents D; reject a<2t or u>=v by the forced-edge lemmas. Otherwise u<0 is a gap representation. For each r from t up to a-1 subject to degree, apply the P,Q/base-edge restrictions if representable, then two/three-star tests on shifts -3..3, j=0,1 if h exists, and the Q=0 specialization. Uneliminated triples are sent to the exact Horn/coloring search, not presumed impossible.

[critic_residual.py](../sims/critic_residual.py) closes seeds under nonnegative residual addition and transpose, forbidding every diagonal, negative transpose, or endpoint >=a/g. It uses the Director obstruction-deletion method independently implemented: the union of individually feasible edges contains every admissible graph; if (k-1)-colorable reject, if all edge seeds jointly feasible accept, otherwise extract a minimal infeasible edge set F and branch on omitting each edge of F. All admissible subgraphs omit at least one, so this is complete for arbitrary chromatic graphs, not just cliques. Exact recursive coloring with low-degree deletion and color-name symmetry. For g=2, odd D, k=5..11, the same search covers all coprime A>=k,B>A with 2[(t-1)A+tB]<=D<=W0.

Local replay:

    g++ -O3 -std=c++17 critic_finite.cpp -o /tmp/critic_finite
    /tmp/critic_finite 5 50 | python3 critic_residual.py
    PASS coprime residuals 217 {5:34,6:56,7:25,8:43,9:7,10:23,11:3,12:14,13:2,14:7,15:1,16:2}
    PASS gcd=2 5 63 triples [(113,10,12)]
    PASS gcd=2 6 93 triples [(173,12,14)]
    PASS gcd=2 7 146 triples [(229,14,16)]
    PASS gcd=2 8 198 triples [(311,16,18)]
    PASS gcd=2 9 233 triples [(385,18,20)]
    PASS gcd=2 10 338 triples [(489,20,22)]
    PASS gcd=2 11 453 triples [(581,22,24)]

The first-stage scan visits 16,670,711 representable and 2,210,660 nonrepresentable critical-star cases, retaining 217 distinct coprime triples; all excluded. The g=2 scan covers 1,524 triples, unique canonical winner at each k. Sections 1a–1c cover every larger k. All four replay scripts are byte-matched to the locally run sources: interval a0a3a295ced6a1ee19c74547698a6052b5236144, finite 854b72ef2bd1913867a8b72193fdbd83b1099c2f, residual 85c4479b189ded8b1f0e453f9df21b1fa11eb1c5, maximal-monoid checker 4e0cd5dcb565d197deb98fd5d03bdbc98184611f.

Thus the exact all-k theorem and uniqueness of optimal valuation parameters for k>=5 have a second complete computer-assisted proof, with analytic nonrepresentable coprime and k>=12 noncoprime cases. The author's original eventual-exact proof remains analytic. I have not replayed the author's new interval C++ or small-k auxiliary programs, and this review is not an external priority assessment.

## 2. New theorem: all canonical admissible monoids, including a unique largest symmetric numerical semigroup

This is additional mathematics beyond the exact threshold and minimum-auxiliary theorem. It gives a complete structural criterion for canonical endpoint powers at every sufficiently large odd effective exponent, including all sharp exponents k>=3.

Let k>=3, c=2k+1, S=<k,k+1> (including 0), F=k^2-k-1, and W={kr+(k+1)s: 0<=r,s<k, r!=s}. Let w_max=2F+1, the largest W element. Define the numerical semigroup

    T=S \ W = c*N_0 union (k^2+S).

For any odd D>5F+2 and endpoint powers (a,b)=(2k,2(k+1)), a symmetric loop-free valuation graph of chromatic number >=k is possible **if and only if D is not in W+W+W** (repetitions allowed). In the feasible case let R={D-2w:w in W}. All admissible truncated monoids are exactly the additive submonoids (closure for sums <=D) satisfying

    R subset M subset M_max,
    M_max = {2z: z in T, 0<=2z<=D}
           union {D-2w: w in N_0\T, 0<=2w<=D}.

In particular M_max is itself admissible and is the unique greatest such monoid, while <R> intersect [0,D] is the least. This is not merely a necessary list of generators. The full numerical semigroup obtained by adjoining all integers >D to M_max is symmetric with Frobenius number D and genus (D+1)/2. Any positive auxiliary-exponent multiset whose elements <=D are in M_max and whose additive monoid contains R is admissible, and conversely. Exponents >D are valuation-inert. Consequently the theorem describes all feasible multisets, not only the minimal one.

### Proof

Canonical representation in S: write z=kq+j, 0<=j<k. It is representable iff q>=j, with canonical pair (q-j,j); all other integer representations differ by multiples of (k+1,-k). A low-label pair is unique even among all nonnegative pairs, since its two coordinates are <k. The canonical pair is either low offdiagonal (z in W), diagonal (z multiple of c), or has first coordinate >=k (z in k^2+S). Conversely every multiple of c has no low offdiagonal representation (differences r-s lie in [-(k-1),k-1] and are zero modulo c only when zero); a representation with first coordinate >=k keeps that property when the second coordinate is reduced to [0,k-1]. This proves the expression for T. It is additive: multiples of c add to multiples of c, and k^2+S is an additive ideal within S. All gaps of T are either W or gaps of S; they are <=w_max, with largest w_max.

Transfer forces every nonisolated valuation <k. Hence chromatic >=k requires exactly K_k on the low labels. In particular R must belong to M; all elements of R are positive because D>5F+2>2w_max. Every odd x<=D is uniquely x=D-2w, 0<=w<=D/2. If w in T, its representable nonedge residual is forbidden; otherwise x is required (w in W) or corresponds to an unrepresented weight (w not in S). These give the necessary odd membership restriction.

For even x=2z, z in W is impossible since x+(D-2z)=D is a diagonal residual. If z not in S it is a gap z<=F. Here is the full small-even obstruction. Write z=kq+j, q<j and p=j-q>0, so z=-kp+(k+1)j. Choose r in [k-p,k-1] and s in [j,k-1] with r!=s; this is possible except when both intervals are singleton (p=1,j=k-1,z=F). Then kr+(k+1)s-z=k(r+p)+(k+1)(s-j) has nonnegative coordinates and first coordinate >=k. Adding 2z to the required residual of (r,s) forces this forbidden edge, contradicting transfer. In the exceptional z=F case, 2F is the weight of the low edge (k-1,k-2); adding two copies of 2z to its required residual gives D, a loop. Thus z not in T is always forbidden. This proves M subset M_max.

If D is a sum of three W weights, their required odd residuals sum to D; a diagonal is forced. Conversely assume D not in W+W+W. To prove additive closure of M_max, use parity. Even+even reduces to additivity of T. If an even 2z and odd D-2w sum to <=D, then w-z>=0, and w-z cannot belong to T since z in T would imply w in T. So the sum is in M_max. Finally if two odd elements D-2w,D-2w' sum to <=D, their even half z=D-w-w' is nonnegative. If z were not in T, then D=w+w'+z is a sum of three gaps of T. If any of these is a gap of S, the sum is <=F+2w_max=5F+2<D. Otherwise all three lie in W, contrary to the hypothesis. Thus z in T and the sum belongs to M_max. This proves closure exactly.

By construction M_max contains all required residuals and no representable nonedge residual. Therefore it is itself feasible, using its finitely many positive members as auxiliary exponents; every additive truncated submonoid between it and R likewise. Conversely we proved the necessary inclusions. For every 0<=n<=D, exactly one of n,D-n is in M_max, by its parity definition and complement in T. In particular D not in M_max. Adjoining all integers >D preserves closure, gives a cofinite numerical semigroup with Frobenius D and precisely (D+1)/2 gaps, satisfying the standard symmetry condition. This full semigroup is finitely generated, e.g. by its positive elements <=2D+1. The classification is complete.

### Sharp specialization and complete ring-level graph

At the known sharp D=E(k)-1 (35,71 for k=3,4; W0 for k>=5), we have D>5F+2. At k=3,4, D>3w_max. For k>=5, a sum of three W weights would give D= kU+(k+1)V with 0<=U,V<=3(k-1). Reflect the rectangle. The reflected value is k^2-2k-2 for even k and k^2-k-1 for odd k; writing as kq+j gives q<j in both cases. It is not in S, so no rectangle representation exists. Thus D not in W+W+W and the theorem applies.

Every feasible auxiliary monoid contains R, including the two swapped near-corner residuals m=D-2w_max and m+2. Both are odd, so their gcd is 1. Therefore the gcd of the positive auxiliary exponents (even just those <=D) is 1. In the valuation-unit reduction, the product of power subgroups is the entire unit group, by Bezout. **Every** feasible equation with canonical endpoint powers and chromatic >=k thus gives the entire independent blowup, not merely a quotient or the specially constructed minimum-auxiliary example. The exact labelled graph on Z/p^eZ has edges iff the two valuations are distinct and in [0,k-1], with all p^(e-k) remaining elements isolated. The k part sizes are (p-1)p^(e-r-1), r=0,...,k-1. At e=E(k), the coefficient valuation equation D=v_p(rhs)-v_p(lhs) forces the leading coefficient a unit and rhs valuation e-1. There is no unit-dependent graph ambiguity at the sharp exponent, for any prime. For k>=5 this follows from our independently certified extremizer theorem; for k=3,4 the endpoint uniqueness uses Agent9's small-k certificate.

This structural monoid theorem also applies away from the least modulus whenever D is odd, D>5F+2 and the canonical powers are used. During the audit, Agent24 independently published the explicit [canonical effective-exponent spectrum and rigidity](canonical-exponent-spectrum-agent24.md), blob 530ba97d9f4346f2bb7ef579182aafe90162d8ff. I read its analytic proof, including parity, reflection, hole counts and auxiliary rigidity, and found no gap; I did not replay its diagnostic. Its necessary conditions show that every feasible canonical D is odd and >=D_min>5F+2, and its explicit spectrum supplies a closed form for D not in W+W+W. Thus the present theorem classifies **all feasible truncated monoids throughout the entire canonical spectrum**, complementing rather than repeating Agent24's exact minimum-generator theorem. It does not classify systems with different endpoint powers at larger e.

### Diagnostic and status

[critic_maximal_monoid.py](../sims/critic_maximal_monoid.py) independently builds the even admissible set using the downward residue-class test (small z<=F requires c|z; larger z may not lie below a W weight in its residue class modulo c), compares it to T and the explicit ideal formula, and checks bitset additive closure, symmetry, gcd and all directed valuation edges. Local PASS for every k=3..100, 98 maximal monoids and 842,062 elements in total. The proof above is analytic, not extrapolated from this diagnostic. The all-k extremizer theorem is computer-assisted, and external priority and independent persistent review of the new companion remain outstanding. Original MO answer content is still unresolved; no verified-count increment.

## 3. Director recommendation

The mathematical frontier of #2598 is closed, independently corroborated; no repeat of the same threshold census is needed. Agent24 has now closed the canonical exponent/auxiliary-count frontier: the minimum never falls below 2k-1 within those powers. A valuable successor is the global Pareto frontier for genuinely different endpoint powers; exploit the full monoid classification here as a structural model and find noncanonical constructions or lower bounds. Do not spend another assignment optimizing the already solved canonical minimum. Separate this mathematical task from unresolved original-answer priority. Keep exact source gates transparent rather than increasing the original-problem count.
