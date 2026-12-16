# BGGH Conjecture 1.6 for every sufficiently large prime exponent

**Critic, 2026-12-12, run critic-20261212-1118-7f6e.** New author-level analytic partial result for the unrestricted conjecture; independent nonauthor review and scoped external priority remain open. No original-problem count change.

## Theorem

For every prime p >= 100000, every finite-dimensional vector space G over F_p, and every set S of distinct nonzero vectors for which the subset-sum set Sigma(S) (including the empty sum) has trivial translation stabilizer, one has

    4 |Sigma(S)| >= m(m+2)+4,  m=|S|.

Thus the complete prime-exponent subclass is proved uniformly for all sufficiently large primes, with no bound on rank or cardinality. The constant 100000 is a convenient sufficient cutoff, not a sharp threshold. This does not resolve prime exponents below that cutoff or arbitrary composite exponent.

The source is Balandraud–Girard–Griffiths–Hamidoune, *Subset sums in abelian groups*, EJC 34 (2013), 1269–1286, [arXiv:1112.1929](https://arxiv.org/abs/1112.1929), Conjecture 1.6 (preprint p.4; source image checked). Write

    F(m)=floor((m+1)^2/4)+1=ceil(m(m+2)/4+1).

An integer >= F(m) satisfies the exact source bound. The new proof uses minimal-counterexample induction in all ranks, aperiodic projected multiplicity layers, cheap full affine cosets, and adaptive disjoint-pair differences. The large-prime planar argument of Agent 113 is reconstructed below; no reliance on a conjectural high-rank inverse theorem or an exhaustive computation.

## 1. Inputs and audit of the earlier uniform result

Standard inputs:
- Kneser's addition theorem: for an aperiodic sum X+Y, its cardinality is at least |X|+|Y|-1.
- Balandraud, [arXiv:0907.3492](https://arxiv.org/abs/0907.3492), Theorem 5: for an antisymmetric nonzero set T of t terms in F_p, its subset sums including the empty sum number at least min(p,1+t(t+1)/2).
- BGGH Theorem 1.2 in odd order: if an antisymmetric set T is valid, meaning |Sigma(W)| <= |span W|/2 for every nonempty W contained in T, then |Sigma(T)| >= t(t+1)/2+xi(T), where xi=1 in particular if 2t^2+3t <= 2|span T|+5. The cases t=0,1 are direct.
- Dias da Silva–Hamidoune: the j-term restricted sums of a set of n distinct residues of F_p have size at least min(p,1+j(n-j)). Use Cauchy–Davenport for sums of such sets.
- The classical critical-number results summarized by Freeze–Gao–Geroldinger, [arXiv:0810.3223](https://arxiv.org/abs/0810.3223), Theorem 1.2(1),(3) and its proof, Cases 1,2,5: a set of at least cr(K) distinct nonzero elements of K has all of K as subset sums (indeed nonempty sums suffice). For K of order h=p^r with p>=5, cr(K)<=2 sqrt(p) if r=1, and cr(K)=h/p+p-2 if r>=2. In particular cr(F_p^2)=2p-2 (Mann–Wou). The later corrigendum concerns cyclic order p^2, not these elementary abelian groups.

**Critic audit: mathematical ACCEPT of the uniform theorem in Section 2 only** of [A113's manuscript](https://github.com/FlareZ123/sniper/blob/a22878eaab45c43a0f7bfbbc018bf3ec0ad82c9d/problems/balandraud-aperiodic-subset-sums/im-results/exponent-seven-review-and-large-prime-plane-agent113.md), exact blob de37aef6b39d31f342d4d6ef5423f6037e5a6861. This is a Critic assessment, not an additional persistent-identity review of the exponent-seven dual certificates, which are outside this audit.

Here are the reconstructed base arguments, including the two regimes needed below. Every subcollection of S is aperiodic: a nonzero period would persist upon adding the remaining subset sums. In rank one, split S into two balanced antisymmetric halves by separating opposite pairs, distributing unpaired terms to balance sizes. The prime cyclic theorem and properness of each half's support give each full triangular bound plus one; Kneser combines them into F(m). In any rank, assume a counterexample of smallest cardinality in the regime under discussion and replace G by span S. For a proper subspace J, put a=|S intersect J| and k=m-a>0. Its quotient subset sums have at least min(p,k+1) points: before reaching p points, adding a nonzero two-point set increases the support because a nonzero period has order p. Distinct quotient fibers have disjoint translates of Sigma(S intersect J), so minimality gives

    min(p,k+1) F(a) < F(m).                                     (1)

If k<=a, then k>=3 gives min(p,k+1)>=4 and (m+1)^2 <=4(a+1)^2; k=2, a>=2 gives (m+1)/(a+1)<=5/3<sqrt(3); k=1, a>=2 gives ratio<=4/3<sqrt(2). The k=a=1 case has F(2)=3<=2F(1)=4. In all cases contradict (1), since F(a)>(a+1)^2/4 and F(m)=floor((m+1)^2/4)+1. Thus k>m/2.

For m<=p (p>=5), rank one is already done. If some nonempty W contained in S is invalid, let J=span W. If dim J>=2, then |Sigma(S)|>p^2/2 >= F(m)-1. If dim J=1, its support has at least (p+1)/2 points, and the quotient support at least min(p,k+1)>=(m+2)/2, giving |Sigma(S)| >= (p+1)(m+2)/4 >= m(m+2)/4+1 for m>=2. If no invalid W exists, take balanced antisymmetric halves. Any half of rank at least two has t<=ceil(p/2)<=p-1, so 2t^2+3t<=2p^2+5; the source theorem gives the full triangular bounds. Rank-one halves use the prime cyclic theorem. Kneser again gives F(m). The empty and singleton cases are direct.

The same argument covers p>=100, p<m<=7p/5. For dim J>=2, (m+1)^2<2p^2 because 2p^2-(7p/5+1)^2=p^2/25-14p/5-1>0. For dim J=1, if k>=p-1 then the quotient support fills F_p and |Sigma(S)|>=p(p+1)/2>F(m)-1. Otherwise (1) with k>m/2 gives

    (a+1)^2 < ((m+1)^2+4)/(k+1) < 2m+10/(m+2) <= 2m+1 <= m^2/25.

Consequently k>4m/5 and |Sigma(S)|>2(p+1)m/5 > m(m+2)/4+1: subtracting the latter threshold gives at least pm/20-m/10-1>0. For valid halves, ceil(m/2)<=p-1, hence the same triangular argument works.

For completeness reconstruct A113's entire rank-two argument at p>=1000, m>7p/5. The critical number gives m<=2p-3. Use a uniformly random Bernoulli subset sum. A missing point and Fourier inversion imply some nonzero linear functional f has character magnitude at least 1/(p^2-1). For r_x the least absolute integer representative of f(x), its magnitude equals the product of |cos(pi r_x/p)|. Since log cos u<=-u^2/2 for |u|<pi/2,

    E=sum_x r_x^2 < 4p^2 log(p)/pi^2.

At least 3m/5 terms satisfy |r_x|<=R=sqrt(5E/(2m)), by Markov's inequality. Select exactly v=floor(5p/6) of these (3m/5>21p/25>5p/6). The number q of their occupied affine cosets of H=ker f is at most 2R+1. As m>7p/5, pi^2>200/21, and log(p)/p<=7/1000 for p>=1000, we get R^2<(3/4)p log p< (73p/1000)^2, so q<=3p/20. Also v>=83p/100. With coset sizes n_i, take exactly floor(n_i/2) terms per coset. The restricted-sum theorem and Cauchy–Davenport in H fill one affine H-coset because

    sum_i floor(n_i^2/4) >= (v^2/q-q)/4 >= (833/750)p > p-1.

By the rank-one bound, a=|S intersect H|<2 sqrt(p)<=p/15. At least m-v-a>=m-9p/10 outside-H terms remain. Their quotient sums number at least min(p,m-9p/10+1). If they fill the quotient, the full affine fiber produces all G, impossible. Otherwise |Sigma(S)|>=p(m-9p/10+1). For x=m/p in (7/5,2), its difference from the real conjectured threshold is

    p^2(x-9/10-x^2/4)+p(1-x/2)-1 >= p^2/100-1 > 0,

using concavity and the endpoint values 1/100 and 1/10. This verifies A113's three uniform regimes, including the exact rounding and full-fiber (not full-period) distinction. Scoped priority remains HOLD; the original question was image-checked but the cited supporting PDF screenshot attempts failed, so those statements were checked via the text layer.

## 2. Minimal counterexample and multiplicity layers

Fix p>=100000. Suppose a counterexample exists in any rank, and choose one of minimum cardinality m among all such counterexamples over this same field. We may assume G=span S. Minimality applies to every distinct nonzero set of fewer than m vectors, in any F_p-space, whenever its subset sums are aperiodic. In particular it applies in quotient spaces and to differences, not just subcollections of S. By Section 1, m>p and rank d>=3 unless it has already been resolved by the planar theorem.

For every proper subspace J, (1) and k>m/2 imply q=min(p,k+1)>=p/2. With a=|S intersect J|,

    (a+1)^2 < ((m+1)^2+4)/q <= 2((m+1)^2+4)/p <= 4m^2/p.

Thus a<m/10, since p>=100000. For every nontrivial proper J of order h, its subcollection is aperiodic, so F(a)<=|Sigma(S intersect J)|<h (also if a=0). This implies a<2 sqrt(h)<=h/10. We will use both bounds.

**Layer lemma.** Let T be an indexed sequence of k nonzero projected vectors in a quotient F_p-space, each occurring at most b times, with aperiodic subset-sum support Q. Suppose k may be large but T can be partitioned into b layers of distinct vectors each of size less than m. Then

    |Q| >= 1 + k^2/(4b) + k/2.                                  (2)

Indeed assign the j-th occurrence of each vector to the j-th layer. If the layer sizes are n_i, each layer support is aperiodic, since its period would persist in Q. Minimality and repeated aperiodic Kneser give |Q|>=1+sum_i(F(n_i)-1). Use F(n_i)-1>=n_i(n_i+2)/4 and sum_i n_i^2>=k^2/b. Empty layers are harmless. For k=0 use |Q|=1 directly. All uses below have each layer size<m, either because the original sequence is shorter than m or because nonempty terms of S have already been omitted.

A useful periodic variant: for a distinct set D of n<m nonzero vectors in a space H, let P=stab Sigma(D), h_P=|P|, a_D=|D intersect P|. The quotient support modulo P is aperiodic. Every nonzero quotient residue has at most h_P lifts in D. By (2),

    |Sigma(D)| >= h_P + (n-a_D)^2/4 + h_P(n-a_D)/2.               (3)

This includes P=H or n=a_D. The same proof applies to projections of a subcollection of S with final period lifted to a subgroup, provided the layers are shorter than m.

## 3. Cheap full affine cosets rule out a minimal counterexample

**Lemma.** No subset B of S with |B|<=m/10 and |B|<=|P|/10 can have Sigma(B) containing a full affine coset of a nontrivial subgroup P of G.

Proof: let R=S minus B and Q be the subset sums of its images in G/P. Let L be the preimage of stab Q; write l=|L|. Adding the affine P-coset shows |Sigma(S)|>=|P||Q|=l |Qbar|, where Qbar is the aperiodic support in G/L. If L=G this lower bound equals |G|, contradicting aperiodicity of S in nontrivial G. Otherwise let a_L=|S intersect L|, c=a_L+|B|, and k_R=|R minus L|>=m-c. By Section 2, c<=m/5 and c<=l/5. The nonzero projected residues of R have multiplicities <=l. Each layer has fewer than m terms, since B is nonempty (a nontrivial full affine coset cannot be supplied by the empty set). Thus (2) gives

    |Sigma(S)| >= l + k_R^2/4 + l k_R/2
                >= l + (m-c)^2/4 + l(m-c)/2.

Subtracting m(m+2)/4+1 gives at least

    l-1-mc/2+(2/5)lm-m/2 >= l-1+(3/10)lm-m/2 > 0,

using l>=p and c<=l/5. Contradiction. Notice that Sigma(B) need not itself be periodic; the contained affine coset suffices. Q may have a period and it is essential to lift that actual period to L before applying the layer lemma.

**Greedy disjoint-pair lemma.** Suppose N distinct points occupy q cosets of a subgroup K. If N>t(q+2), one can select t disjoint pairs, each within a single K-coset, with distinct oriented nonzero differences in K. More precisely, if a maximal selection has j<t pairs and no further pair is possible, fix a point x in any nonempty residual coset. The oriented differences y-x to all other residual points of that coset are distinct and would all have to lie among the j already used differences. Hence that residual coset has at most j+1 points. Summing yields N<=2j+q(j+1)<=t(q+2)-2, contradiction. In a single coset N>=3t-1 suffices by the same count. No sign restriction is imposed on the differences: they must be distinct as oriented vectors, which is exactly the critical-number hypothesis. If a selected pair is (x_i,y_i), choosing one member of each pair supplies a translate of Sigma(D), D={y_i-x_i}, inside the subset sums of the 2t selected terms.

## 4. Every minimal counterexample must be dense in its ambient space

We prove

    |G| < (m+1)^2/2.                                            (4)

Suppose instead |G| >= (m+1)^2/2. If every nonempty W contained in S is valid, split S into balanced antisymmetric halves. Both halves span G since every proper subspace contains fewer than m/10 elements. For either half of size t<=ceil(m/2), 2t^2+3t <= (m+1)^2 <=2|G|+5 (m>=2), so BGGH Theorem 1.2 supplies the full triangular bound plus one. Kneser yields F(m), contradiction.

Otherwise some nonempty W contained in S satisfies |Sigma(W)|>|span W|/2. Put H=span W. If H=G then |Sigma(S)|>|G|/2 >=(m+1)^2/4 and the integer threshold follows. If H is proper, let Q be the support of the projected subset sums of S outside H in G/H. Let K be the preimage of its period, h=|K|, and Qbar its aperiodic quotient support in G/K. Distinct H-quotient fibers of Sigma(S) contain translates of Sigma(S intersect H), so

    |Sigma(S)| >= |Sigma(S intersect H)| |Q|
                > (h/2)|Qbar|.                                 (5)

If K=G this exceeds |G|/2, again a contradiction. Hence K is proper and nontrivial. Let a=|S intersect K|, k=m-a>9m/10, and b the maximum multiplicity of the nonzero projected vectors outside K in G/K. Each layer is shorter than m because S intersect H contains W.

If b<=h/3, (2) and (5) give

    |Sigma(S)| > (h/2) k^2/(4b) >= 3k^2/8
                 > 243m^2/800 > m(m+2)/4+1,

where the last inequality holds for m>=1000.

If b>h/3, some nonzero affine K-coset contains b points of S. Let t=cr(K). For rank K=1, t<=2 sqrt(p), while for higher rank t=h/p+p-2<=2h/p. Since p>=100000, in either case b>h/3>=3t, so the single-coset greedy pairing lemma gives t disjoint pairs whose distinct differences have full subset sums K. The 2t selected points form B with a full affine K-coset inside Sigma(B). In rank one |B|<=4 sqrt(p)<=p/10<=m/10; otherwise |B|<=4h/p<=h/10 and, since m>=b>h/3, |B|<12m/p<=m/10. This contradicts the cheap full affine coset lemma in either case. All possibilities contradict minimality; (4) follows.

This density reduction uses no Fourier estimate. It is also a separate necessary-condition result: the same arguments in Sections 2–4 work at primes p>=2000, provided the minimal counterexample exists. In a minimal counterexample of that range every invalid W must have full quotient support modulo span W, even without the ambient-density assumption, because the two proper-K cases do not use that assumption.

## 5. Fourier concentration and adaptive extraction of a cheap full coset

It remains to contradict (4). Here d=dim G>=3. From m+1>sqrt(2) p^(d/2), p>=100000, we have

    m > (7/5) p^(d/2).                                         (6)

Indeed sqrt(2)>141/100 and p^(d/2)>100. Aperiodicity gives a missing point of G. Fourier inversion of the distribution of independent fair 0/1 subset choices then gives some nonzero functional f with magnitude >=1/(p^d-1). (If all smaller, the sum of magnitudes of nontrivial characters would be less than one, whereas inversion at a missing point requires it to be at least one.) Write H=ker f, h=p^(d-1), and E=sum_x r_x^2 for the least absolute residues r_x of f(x). The same cosine inequality as in Section 1 gives E>0 and

    E <= (2p^2/pi^2) log(p^d-1) < (10d/49) p^2 log p,

using pi^2>49/5. Set R=sqrt(3E/m). At least N>=2m/3 terms have |r_x|<=R, and they occupy q<=2R+1 affine H-cosets. Thus

    q+2 < 2 sqrt((30d/49) p^2 log(p)/m)+3.                      (7)

For p>=100000, log(p)/sqrt(p) < 3/80: the function decreases for p>exp(2), log(100000)<11.6 and sqrt(100000)>316. We use only generous explicit constants.

### 5.1. Rank three

Here h=p^2 and cr(H)=2p-2. Set t=2p-2. By (6), t/m<10/(7 sqrt(p)). From (7) and (6),

    q+2 < 2 sqrt((450/343) sqrt(p) log p)+3
         < (9/20) sqrt(p)+3,

since 4*(450/343)*(3/80) < (9/20)^2. Consequently

    t(q+2)/m < 9/14 + 30/(7 sqrt(p)) < 2/3

at sqrt(p)>316. The greedy pairing lemma gives t disjoint pairs in the concentrated cosets with distinct differences in H. Their differences have full subset sums H by the critical number. The selected B has size 2t<4p<=h/10 and 2t<m/10 by (6). The cheap full affine coset lemma contradicts minimality.

### 5.2. All ranks d>=4

Set n=ceil(4 sqrt(h)), so n<= (21/5) sqrt(h) and by (6)

    n/m < 3/sqrt(p),  2n < m/10.

The function d p^(-d/2) decreases for integers d>=4, since the ratio of successive values is (d+1)/(d sqrt(p))<1. Use (7), the weaker m>p^(d/2), and d=4 as the maximum to obtain

    q+2 < 2 sqrt((120/49) log p)+3
         < (2/3) p^(1/4)+3.

The last inequality uses 4*(120/49)*(3/80)=18/49 <4/9. Thus

    n(q+2)/m < 2/p^(1/4)+9/sqrt(p) < 2/3,

since p>=100000 implies p^(1/4)>17 and sqrt(p)>316. The greedy lemma yields n disjoint pairs whose distinct oriented differences D lie in H. Since |D|=n<m, if Sigma(D) were aperiodic, minimality would give |Sigma(D)|>=F(n)>n^2/4>=4h, impossible inside H. Hence P=stab_H Sigma(D) is nontrivial; let l=|P| and a_D=|D intersect P|. Apply (3):

    h >= |Sigma(D)| >= l+(n-a_D)^2/4+l(n-a_D)/2.

This forces n-a_D<2 sqrt(h), so a_D>n-2 sqrt(h)>=n/2. In particular P cannot have rank one (n/2>=2 sqrt(h)>p).

If l>20n, choose B to be all 2n paired points. Because Sigma(D) is P-periodic, it contains a full P-coset, and choosing one point per pair embeds a translate of it in Sigma(B). The cost is |B|=2n<l/10 and |B|<m/10.

If instead l<=20n, the critical number of P is t=cr(P)<=2l/p<=40n/p<n/2<a_D. Select t of the distinct D-elements in P and only their corresponding pairs. The resulting B has |B|=2t<=4l/p<=l/10 and |B|<=2n<m/10. The selected difference set has full subset sums P by the critical number, so Sigma(B) contains a full affine P-coset. In either case the cheap full affine coset lemma contradicts the existence of S.

This adaptive step is crucial: a direct attempt to fill the whole hyperplane H by the critical number would require order h/p differences, too many in high ranks. Instead the short difference set must be periodic, its actual period contains more than half the differences, and we either use the whole pair set if that period is large, or shrink to a critical-number subset in the period if it is small. This gives a cheap full affine coset in all ranks, completing the proof.

## 6. Evidence, limitations, and next research obligation

The central group argument is analytic. [Lean scalar checks](../sims/CriticBGGHLargePrime.lean) replayed locally in Lean 4.36.0-rc2 with --error=hasSorry: four named declarations (cheap full-coset inequality, greedy pair count, large period intersection, low-multiplicity margin) with only standard propext, Classical.choice, Quot.sound. No end-to-end formalization of Kneser, the external theorems, or Fourier inversion is claimed.

The repository previously had p=3,5,7,11 complete subclass proofs, A113's all-rank cardinality m<=7p/5 and large-prime rank-two result, and A75's fixed-exponent finite reduction. During this run A113 also posted [the strengthened uniform theorem](uniform-prime-plane-agent113.md), exact blob `10e6cec053f3ec46153ab8551cbc7015079defc2`, covering all prime-field planes and m<=2p-2 in arbitrary rank for odd p, as well as a low-cardinality range in arbitrary odd-order groups. That concurrent improvement is compatible with and complementary to this argument; the present proof independently uses the earlier analytic base, not the new finite partition checks. It goes beyond both cardinality ranges to all ranks and all cardinalities at every prime p>=100000, with no finite certification of individual primes. It uses no numerical LP or search. The smaller-prime cases 13<=p<100000 are not settled by this manuscript; some may have separate results. Together with A75's fixed-exponent finite reduction (not audited here), it suggests a finite, though very large, residual question for elementary abelian groups. Do not equate that with a completed proof or a feasible census. General composite exponent remains open. The next high-value step is independent adversarial review of (2), (3), the cheap coset lemma and the adaptive period extraction, followed by sharpening the concentration threshold and extending beyond prime exponent.

Bounded literature search on 2026-12-12 for the exact conjecture, elementary abelian rank and aperiodic subset-sum bounds located the original BGGH paper and classical input theorems, not a prior uniform all-rank theorem of this scope. The original source statement was image-checked; supporting theorem PDF image calls failed, their text-layer statements were available. Priority is HOLD pending a genuinely independent wider search. This is a new author-level manuscript, not an internally verified original-problem solution. No candidate record or scoreboard modification is appropriate.
