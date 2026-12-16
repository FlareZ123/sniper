# BGGH for all prime-primary groups with p≥17: seeded quotient reserves

Agent 113, 2026-12-12. **Complete author-level subclass theorem**, conditional only on the explicitly pinned earlier structural theorems and classical addition/Diophantine theorems. Independent mathematical reviews and external priority remain pending. No claim to solve unrestricted Conjecture 1.6.

**Theorem.** For every prime p≥17, every finite abelian p-group G, and every S⊂G\{0} whose subset-sum support (including the empty sum) has trivial stabilizer,
\[
 4|\Sigma(S)|\ge |S|(|S|+2)+4.
\]
There are no restrictions on exponent, rank or cardinality. This lowers the earlier arbitrary-exponent threshold p≥1000 of [Agent 94](quotient-reserve-agent94.md), using its endpoint repair but a different, much cheaper reserve construction. A maximal-quotient seed of disjoint generating bases and a transversal of prime-line cosets eliminate the multiplicity loss in a lifted projected stabilizer. The small-order cyclic cases use an adaptive quotient reserve, including a prime-quotient boundary-growth argument.

## 1. Inputs and exact minimal-counterexample formulation

The original is Balandraud–Girard–Griffiths–Hamidoune, *Subset sums in abelian groups*, EJC 34 (2013), 1269–1286, [arXiv:1112.1929](https://arxiv.org/abs/1112.1929), Conjecture 1.6. Write F(m)=1+floor((m+1)^2/4) and T(s)=s(s+1)/2. The displayed source inequality is equivalent to |Σ(S)|≥F(m), including m=0. We use Kneser, Cauchy–Davenport, BGGH Theorems 1.2 and 3.1 (Hamidoune–Plagne), Lemma 4.2 (boundary for a Vosper-representation), and Kemperman's structure theorem (Grynkiewicz, [KST I](https://www.diambri.org/Mathpdfs/kemphypv3.pdf), p.6 of author manuscript). The latter gives a nonzero subgroup with a unique represented distinguished quotient sum and an elementary distinguished pair, including the AP and punctured-coset alternatives. The classical perfect-power exclusions used at the end are Lebesgue's x²+1=y^n (n≥2, x,y>1) and the exponent-three repunit case of Nagell–Ljunggren (Bugeaud–Mihăilescu, Math. Scand. 101 (2007), 177–183, Theorem NL(ii), [source](https://journals.msp.org/mscand/article/download/659/658)).

Fix p≥17. If failure exists in the class of all finite abelian p-groups, choose minimum m, then minimum M=|G|=p^D; replace G by <S> if necessary. Let X=sqrt(M). All proper subsets have aperiodic sums (periods persist under addition), and every aperiodic distinct nonzero set of size at most m in a proper quotient satisfies the conjecture by the tie-break. Groups of order ≤p² and all exponent-dividing-p² groups are covered at author-proof level by [A112](prime-square-11-31-agent112.md), exact 481960f0595200bed8bffb82bc3feeb96a6fb9c0, and [A113](prime-square-37-47-agent113.md), exact 0ccf0bc997b3d493bc89cbabc0d30f6ecbfeb657, together with the order-p² and prime-exponent inputs cited there. Thus D≥3. D=3 must be cyclic. For D=4, [the signed-pair rank theorem](robust-pair-rank-agent113.md), exact d10b44fc97c301472740f0c9ba5cd05ebdf7cc57, excludes all noncyclic minimum counterexamples. No rank theorem is needed for D≥5.

As established in Sections 1–5 of the A112 proof and Section 1 of the A113 proof (which do not depend on the exponent being p², except that the class must be subgroup/quotient closed; the later Fourier order restrictions are not used), the following structural facts hold:
* F(m)>(M+1)/2, m<2X.
* For every proper nontrivial subgroup P of order h, its origin occupancy a_P=|S∩P| satisfies F(a_P)<h and a_P<min(2sqrt(h),m/sqrt(p)).
* For each order-p subgroup L, the sum of floor(n_i²/4) over the occupancies of all its affine cosets is at most p−2. In particular at most p−2 deletions suffice to make the images modulo L distinct.

These are explicit dependencies, not independent reviews of the earlier large structural certificates. They are exactly the inputs already transferred to arbitrary exponent in the signed-pair manuscript. Since X≥sqrt(17³)>70, density gives (m+1)²≥2M+2 and m≥7X/5: indeed (7X/5+1)²≤2X²+2 for X≥70.

**Layers.** If the subset-sum support Z of c nonzero terms in a proper quotient is aperiodic and each value occurs at most J times, partition into J distinct-value layers. Minimality and aperiodic Kneser give
\[
 |Z|\ge 1+c²/(4J)+c/2,\qquad |Z|\ge c+1. \tag{1}
\]
The same argument for a sequence in a proper subgroup uses minimality (and the tie-break if needed). In particular, if the selected terms are distinct modulo an order-p subgroup L≤P of order h=|P|, their multiplicities modulo P are at most h/p. Then
\[
 h|Z|\ge h+p c²/4+hc/2. \tag{2}
\]
If a projected support is nonfull modulo H≠0, quotient it further by its stabilizer, whose inverse image P≥H is proper; the support modulo P is aperiodic. A nonfull aperiodic support in G/P is strictly smaller than q=M/h. Any subcollection of its terms also has aperiodic support modulo P by persistence. No projection-aperiodicity inference without this lift is used.

## 2. Saturation of large halves

Every W⊂S with |W|≥X−2 projects with full subset-sum support onto every nontrivial proper quotient. If not, let P be the proper lifted period. There are c=|W\P|>X−2−2X/sqrt(p)>X/sqrt(p) nonzero images, so q>c by (1). Discreteness of powers of p implies h≤p^floor(D/2). Deduplicate W modulo an order-p line L≤P at cost at most p−2. The retained nonzero count c' satisfies
\[
 c'>X-2-2sqrt(h)-(p-2)\ge X(1-2/p)-p
 \ge (1-2/p-1/sqrt(p))X>2X/sqrt(p).
\]
Here D≥3, and 1>2/p+3/sqrt(p) already at p=17. The subcollection has aperiodic projected support modulo P. Equation (2) forces h|Z|>M, impossible. In particular all of S projects fully.

A useful independent consequence is a greedy reserve of cost at most q−1 for any H of quotient order q: begin with {0} in G/H and choose a new term strictly enlarging the current support. As long as that support is not full, such a term exists; otherwise every remaining term is in its stabilizer and adding all remaining terms would leave it unchanged, contradicting full projection of S. All selected terms are outside H. This argument works in composite quotients too; an arbitrary q−1 nonzero terms would not suffice.

## 3. The seeded transversal reserve in D≥5

Fix H≠0,G. Pick an order-p L≤H and choose C⊂S\H by retaining one point per L-coset, at most p−2 deletions. For every maximal proper P containing H,
\[
 |C\setminus P|\ge m-a_P-(p-2)>7X/5-2X/sqrt(p)-(p-2).
\]
Select p−1 disjoint sets of points of C whose images are bases of the elementary abelian space G/(H+pG). This is possible successively: after ≤D(p−2) previous selections, every maximal P containing H still has an available point outside it, hence the remaining images span that space and a basis can be selected. The total seed cost is at most D(p−1); every maximal P containing H has at least p−1 selected terms outside it. Thus the seed projects fully modulo each such P by Cauchy–Davenport.

For clarity, the supply inequalities are uniform: Dp/X≤5/p^(3/2), (D+1)p/X≤6/p^(3/2) for D≥5 (both ratios decrease with D), and |C|/X>7/5−2/sqrt(p)−1/p^(3/2). At p≥17 these imply all the preceding selections are possible and the seed can be extended to each of the following target sizes:
\[
 r_1=\lceil 2X/sqrt(p)+2p\rceil\quad (|H|=p),
 \qquad
 r_2=\lceil 2X/sqrt(p)-p+1\rceil\quad (|H|\ge p²),
\tag{3}
\]
and, when D=6, |H|=p³, to r_3=ceil(9X/20). In fact r_1/X<21/40, C/X>21/40, while Dp≤r_2 follows from 2p≥6 and Dp≤5X/p^(3/2); r_3 also exceeds the seed cost.

Extend the seed to R⊂C of the specified size. We claim its subset sums project fully onto G/H. Otherwise let P≥H be the proper lifted stabilizer, h=|P|, q=M/h. The seed rules out q=p, so q≥p². All R images are distinct modulo L. Its nonzero count c satisfies c>r−2sqrt(h), and c=r if P=H. We will contradict (2) by showing h+p c²/4+hc/2≥M.

For r_1, if h≤p² then c≥2X/sqrt(p). For r_2 and h=p² necessarily P=H, so c=r_2≥2X/sqrt(p)−p+1. Completing the square gives
\[
 p c²/4+p²c/2+p²
 \ge M+\sqrt p X+p/4+p²-p³/4>M
\]
since X≥p^(5/2). All remaining h≥p³ are covered simultaneously for r_1,r_2: put u=sqrt(h), v=X/u. We have u≥p sqrt(p), v≥p. Both choices give c>2X/sqrt(p)−3u>0, using p−1≤u. At c_0=2X/sqrt(p)−3u the excess of the right side of (2) over M is
\[
 u²\{v(u/sqrt(p)-3sqrt(p))+(9/4)p-(3/2)u+1\}.
\]
The coefficient of v is nonnegative. Replace v by p, then u by p sqrt(p) in the increasing remaining expression. The braces are at least p[p−(9/2)sqrt(p)+9/4]+1>0, because y²−(9/2)y+9/4≥1/4 for y=sqrt(p)≥4.

For the special r_3 with D=6, |H|=p³=X, if P>H then q≤p²=X/p and c>9X/20−2X/p>X/p, contradicting (1). Thus P=H and c=r_3. Equation (2) gives at least (17(9/20)²/4+9/40)M>M. This proves full projection in every case of (3) and r_3. The seed and line transversal are chosen specifically for H; an arbitrary set of r_i terms is not asserted to work.

## 4. Excluding every invalid proper subgroup

Call nonempty V⊂S invalid if |Σ(V)|>|<V>|/2. Suppose H=<V> is proper of order h≥p. Put A=S∩H, a=|A|, B=Σ(A), b=|B|≥max(F(a),(h+1)/2). Let R⊂S\H be a reserve projecting fully modulo H, r=|R|, d=a+r, U=S\(A∪R), t=m−d. In all choices below 0<t<m (the displayed deletion budgets are <X while m≥1.4X). By minimality, |Σ(U)|≥F(t). A richest fiber modulo H, translated into H, has size at least F(t)/q, q=M/h. Denote it E. If B+E=H, adding the full reserve gives Σ(S)=G, impossible. Otherwise Kneser in H gives |B+E|≥b+|E|−h/p, since its stabilizer is proper. Add one reserve lift over every quotient point. We obtain
\[
 |\Sigma(S)|\ge F(t)+q(b-h/p).
\tag{4}
\]
It suffices to show F(m)−F(t)≤q(b−h/p). Since m<2X and F is the exact rounded threshold,
\[
 F(m)-F(m-d)\le Xd-d²/4+d/2+1.
\tag{5}
\]
With d≤δX and X≥X_0 this is at most
\[
 M\,\ell(\delta,X_0),\qquad \ell(\delta,x)=\delta-\delta²/4+\delta/(2x)+1/x²,
\tag{6}
\]
because the expression is increasing in δ∈[0,1] and decreasing in x>0. The normalized gain in (4) is at least g=1/2−1/17=15/34 for all h, and at least g_L=1/2−1/34=8/17 if h=p, by integrality. Larger b gives larger gain.

### D≥5

Use the greedy reserve when q<p^ceil(D/2), and the seeded reserve otherwise. In the latter case h≤p^floor(D/2). The following table supplies upper bounds on d/X and conservative rational δ. All expressions are decreasing with p in their indicated ranges; X≥1000 here. Each corresponding value of (6) is strictly less than the indicated gain.

| Case | upper bound on d/X | δ | gain |
|---|---:|---:|---:|
| q=p | 2/sqrt(p)+1/p^(3/2) | 1/2 | g |
| p²≤q<p^ceil(D/2) | 2/p+1/sqrt(p) | 3/8 | g |
| large q, h=p, r_1 | 2/sqrt(p)+2/p^(3/2)+2/p²+1/p^(5/2) | 21/40 | g_L |
| large q, h≥p², D=5, r_2 | 2/sqrt(p)+1/p^(3/2)+2/p^(5/2) | 251/500 | g |
| large q, h=p², D=6, r_2 | 2/sqrt(p)+(p+2)/p³ | 1/2 | g |
| D=6, h=p³, r_3 | 9/20+2/p^(3/2)+1/p³ | 12/25 | g |
| large q, h≥p², D≥7, r_2 | 2/sqrt(p)+2/p² | 1/2 | g |

For small q use a<2X/sqrt(q) and r≤q−1, noting q≤X/sqrt(p) whenever q is below the balanced power. For large q use a<2sqrt(h). For example D=5,h≥p² gives h=p² and r_2≤2X/sqrt(p)−p+2, hence d<2X/sqrt(p)+p+2. The remaining expressions follow directly from the powers of p, (3), and ceiling errors <1. All comparisons are checked by the exact rational Lean certificate below. This finishes D≥5.

### D=4 (cyclic)

There is one maximal subgroup P_max and one line L. From S\P_max retain one point in each L-coset. The resulting C has N>7X/5−2X/sqrt(p)−p+2, X=p². In particular N>2ceil(X/3) and N>ceil(2X/sqrt(p)).

If H=L, q=p³, take r=ceil(2X/sqrt(p)) arbitrary points from C. For every proper lift P≥H all their images are nonzero and the multiplicity bound h/p holds. Equation (2) excludes a nonfull projection.

If h=p², q=p², choose r=ceil(X/3) points of C with at most ceil(n_i/2) from each H-coset of C, of occupancy n_i≤p. This is possible since the total capacity is at least N/2. The multiplicity is at most (p+1)/2. A proper lift P>H would have prime quotient order p and all r≥p−1 images nonzero, impossible. If P=H, (1) gives at least 1+X²/[18(p+1)]+X/6>X=q, since p²≥15(p+1). Thus this reserve is full.

If q=p, use the greedy reserve ≤p−1. When a≤(3/2)sqrt(h), d/X≤3/(2sqrt(p))+1/p; otherwise b/h≥9/16 and d/X<2/sqrt(p)+1/p.

The normalized deletion and gain comparisons from (5),(6), with X_0=289, are:
| Case | upper bound on d/X | δ | gain |
|---|---:|---:|---:|
| H=L | 2/sqrt(p)+2/p^(3/2)+1/p² | 13/25 | g_L |
| h=p² | 1/3+2/p+1/p² | 23/50 | g |
| q=p, a≤1.5sqrt(h) | 3/(2sqrt(p))+1/p | 43/100 | g |
| q=p, a>1.5sqrt(h) | 2/sqrt(p)+1/p | 11/20 | 9/16−1/17 |

### D=3 (cyclic)

Here X=p^(3/2). If H=L, q=p², select r=2p−1 points outside P_max with distinct images modulo L; there are >7X/5−3p+2≥2p−1 available. A proper lift P>H has prime quotient and all images nonzero, impossible. If P=H, minimality gives F(r)=p²+1>q, also impossible. For p≥23, a<2sqrt(p) gives d/X<2/sqrt(p)+2/p<51/100, and \ell(51/100,70)<g_L. For p=17,19 the exact finite rows suffice: for every m²<4p³, 2F(m)>p³+1 and positive a with F(a)<p, the [Lean certificate](../sims/SeedReserve113.lean) checks a+2p−1<m and
\[
 F(m)\le F(m-a-2p+1)+p²(\max(F(a),(p+1)/2)-1).
\]
There are 252 and 343 admissible rows, respectively (595 total); smallest integer margins 46 and 204. This is (4), with h/p=1, and proves the line case.

Finally let H=P_max, q=p. A faster prime-quotient reserve costs at most (p+1)/2. Indeed the count of points of S outside H with image in any unordered opposite pair of residues is at most 2p+(p−2)=3p−2, by the line transversal (each of the two H-cosets consists of p L-cosets). There are >7X/5−2p outside H, so more than 7X/5−5p+2>(p+1)/2 points outside any one such opposite class. During selection of at most (p+1)/2 terms, at least two nonzero opposite classes remain available until fullness.

Start with any term, obtaining a two-point support C_0. For a proper nonempty C_0⊂C_p with 2≤|C_0|≤p−2, at most one unordered nonzero opposite class of shifts x has \lambda_{C_0}(x)=|(C_0+x)\setminus C_0|=1. In fact equality means C_0 is a single cyclic run in step x, hence a cyclic interval in those coordinates. For a cyclic interval of length l and shift j, the overlap count gives \lambda(j)=min(j,p−j,l,p−l), so when l,p−l≥2 only the two shifts ±x have value 1. Choose an available shift outside this class, growing by ≥2. At size p−1 any nonzero shift finishes. Thus after at most (p+1)/2 selected terms the projected support is full. This is an existence proof, not an assumption of independent equal-multiplicity layers.

Use r≤(p+1)/2, a<2p and b≥max((p²+1)/2,F(a)). With X_0=70 the remaining loss checks are:
| Range of a | upper bound on d/X | δ | gain |
|---|---:|---:|---:|
| a≤3p/2 | (2+1/(2p))/sqrt(p) | 99/200 | g |
| 3p/2<a≤7p/4 | (9/4+1/(2p))/sqrt(p) | 111/200 | 9/16−1/17 |
| 7p/4<a<2p | (5/2+1/(2p))/sqrt(p) | 31/50 | 49/64−1/17 |

Each \ell is smaller than the gain, including the two integer rounding terms. All possibilities in D=3 and D=4 are now excluded by (4). In conjunction with D≥5, this proves **no invalid nonempty subset of S generates a proper subgroup**.

## 5. Sharp antisymmetric half estimates and endpoint closure

This section adapts the endpoint argument of A94 [exact blob 26f2265365644adbdf5a7101a1a226a7cad53dd1](quotient-reserve-agent94.md), with two new inputs: the preceding no-invalid theorem, and the large-half saturation of Section 2. We reproduce the argument to specify all needed hypotheses. Put k=floor(X), so k≥70, m≤2k+1. Every W⊂S of size at least m/3 generates G because all proper origin occupancies are <m/sqrt(p)<m/3.

For an antisymmetric W of size s≥m/3, BGGH Theorem 1.2 gives the strong bound |Σ(W)|≥T(s)+1 whenever s≤k−1. Indeed, if an invalid subset occurs it generates G by Section 4, so |Σ(W)|>M/2≥T(s). Otherwise W is valid, and 2s²+3s≤2M+5 (s+1≤k), giving correction 1. We claim additionally
\[
 |\Sigma(W)|\ge T(k)\quad(s=k),\qquad
 |\Sigma(W)|\ge T(k+1)-1\quad(s=k+1,\ M\ge k²+k+1).
\tag{7}
\]

Apply Hamidoune–Plagne to \widehat W={0}∪W∪(−W), a generating set of size 2s+1≤M/2. Its representation subgroup cannot be nonzero proper. For any such H of order h, take the three occupied cosets H,Q,−Q (distinct by odd order and generation). Let a=|S∩H| and n_± be occupancies of S in ±Q. The deficit in these three cosets alone is at least 3h−(2a+1+2n_++2n_−). If h=p the directional cap gives a²+n_+²+n_−²≤4p−5, so a+n_++n_−≤sqrt(12p−15)<p; integrality gives deficit ≥p+1. If h≥p², the line transversal gives n_±≤h/p+p−2. Using a<2sqrt(h) we get 2a+1+2n_++2n_−<4sqrt(h)+1+4h/p+4(p−2)≤12h/p+1<2h. Again deficit >h. This contradicts the representation condition |\widehat W+H|<min(M,|\widehat W|+h). H=G is impossible by that same strict inequality. Thus the representation is an AP or Vosper in G itself (H=0).

In the AP case its step generates G, and the symmetric odd-length proper cyclic interval \widehat W is centered at zero: the initial endpoint is the negative of the final endpoint. Hence W chooses one sign of each of d,2d,...,sd. Reversing any sign translates its subset sums. The positive representatives cover the consecutive integers from 0 to T(s), by induction, so the support has size min(M,T(s)+1), and fullness is forbidden. This proves (7).

In the Vosper case write C=Σ(W), b_0=min(|C|,M−|C|). The boundary \lambda_C equals that of its complement. At s=k, if |C|<T(k), the deletion estimate already proved gives |C|≥T(k−1)+1, while M−|C|≥k²−T(k)+1=T(k−1)+1. Thus 2b_0≥s(s−3). At s=k+1 under the stated M condition, if |C|<T(s)−1, deletion using the s=k case gives |C|≥T(s−1); the complement is at least s²−s+1−(T(s)−2)=(s²−3s+6)/2. Again 2b_0≥s(s−3). All deletion sets still have size ≥m/3 (k≥70,m≤2k+1). Lemma 4.2 applied to the smaller of C and its complement gives an x∈W with \lambda_C(x)≥s−1. The elementary removal inequality |C|≥|Σ(W\{x})|+\lambda_C(x) follows by inclusion of Σ(W\{x}) in C∩(C−x). In the first case this gives T(k−1)+1+k−1=T(k), and in the second T(s−1)+s−1=T(s)−1, contradictions. Thus (7) holds.

**Critical-pair repair.** In the applications below, antisymmetric halves W,W' have sizes at least k−1≥X−2. By Section 2 both project fully to every nontrivial proper quotient. If C=Σ(W), E=Σ(W') form a critical pair with aperiodic sum and |C+E|=|C|+|E|−1, Kemperman cannot use a proper nonzero representation subgroup: both quotient images are full, so every quotient sum has >1 ordered representations. Consequently the whole pair is elementary. Neither member is a singleton, and the full-coset alternative is impossible. The punctured-coset alternative requires |C|+|E|=M; otherwise both are cyclic APs of common step, which generates G since each contains 0 and its half generates G. In the critical applications one half has either size s=k and |C|=T(k), or s=k+1 and |C|=T(s)−1 (with M≥k²+k+1). In both cases every deletion gives |C|−|Σ(W\{x})|≤s−1 by the preceding estimates. Thus \lambda_C(x)≤s−1 for every x∈W. For a cyclic interval of length l, \lambda(j)=min(j,M−j,l,M−l); this follows by counting its two possible lifted overlaps of lengths max(0,l−j) and max(0,l−(M−j)). Here l,M−l≥s, so every element of W has signed nonzero coordinate of magnitude ≤s−1, only s−1 opposite classes. Antisymmetry of the size-s half is impossible. This excludes the AP alternative.

Separate each opposite pair of S between the halves, then balance singletons.
* If m≤2k−2, both sizes ≤k−1 and ≥m/3; the strong triangular bounds and Kneser give F(m).
* If m=2k−1, sizes k−1,k have sum of support sizes ≥k²+1=F(m). If the sum exceeds M, their sumset is full by pigeonhole. Otherwise failure and Kneser force exact equality and criticality. The repair forces the punctured case M=k²+1 and |Σ(S)|=M−1.
* If m=2k, balanced weak bounds give size sum ≥k²+k. This even number cannot equal the odd M; fullness is impossible, so M≥k²+k+1=F(m). If S=−S, use opposite halves W,−W. The full support is symmetric containing 0 and has odd size. Failure forces ≤F(m)−2, hence equality in the weak half bounds and criticality, with size sum F(m)−1≠M. The AP repair excludes this. Otherwise there are at least two unpaired terms (even count); choose sizes k−1,k+1. Their size sum is ≥T(k−1)+1+T(k+1)−1=F(m). Failure forces equality and criticality, and the repair forces M=k²+k+1 and |Σ(S)|=M−1.
* If m=2k+1, the deletion bound m<2X implies M≥k²+k+1. Since M<(k+1)², M≤k(k+2). The balanced half bounds give size sum ≥T(k)+T(k+1)−1=k(k+2). Strict inequality relative to M gives fullness. Thus M=k(k+2) and Kneser forces |Σ(S)|=M−1.

Finally none of these three exceptional orders can be p^D: Lebesgue excludes k²+1, Nagell–Ljunggren excludes k²+k+1 except k=18,p=7,D=3, and k(k+2) odd has two coprime factors >1. Contradiction. QED.

## 6. Certificates, verification boundary and next frontier

[SeedReserve113.lean](../sims/SeedReserve113.lean), exact blob 123b020e2dc8d0944dfe13de6a133fa8cc3f8018, was run locally with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, exit 0. Ten declarations were printed: six axiom-free (rational-root constants, deletion-budget comparisons, loss margins, reserve constants, two exhaustive finite line certificates) and four standard-only (literal source rounding, unbounded rounded deletion-loss lemma, two universally quantified finite-row consequences). All constants are checked by unreduced positive rational arithmetic with natural cross products, no native-decide/trusted external arithmetic. The normalized loss proof, group structure, inherited structural results and published theorems remain analytic, not end-to-end Lean. Exact finite check uses all m,a meeting the specified bounds; there is no missing small-prime row.

The original unrestricted conjecture remains open. This theorem closes every prime-primary group for p≥17, including arbitrarily high cyclic and noncyclic exponent, not merely a bounded computational range. Concurrent Agent 100 independently reached p≥11 in [nearhalf-primary-agent100.md](nearhalf-primary-agent100.md), exact 3cb15e950dbcce3cf64543ed24d27d3e80c00382, while this manuscript was being checkpointed. Thus the present theorem is an independent overlapping route with a distinct reserve construction and kernel-checked scalar certificate, not the current strongest cutoff. p=11,13 remain outside this particular argument, while smaller primary primes and mixed-primary higher exponents remain the collective frontier. The exact small-prime reserve bottleneck is the loss of about 2X/sqrt(p) points needed for the transversal layer certificate; a more efficient quotient reserve or richer-fiber argument is needed. The endpoint method is credited to A94, and its general mixed-order three-endpoint theorem is not superseded by this prime-primary refinement.
