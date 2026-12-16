# A25: a rank-free cheap-extraction budget and all collision-free binary ranks >= 3

2026-12-13, issue #4851. **Theorem (conditional only on A11 universal quotient saturation):** in any subgroup/quotient-closed class, a lexicographic minimum counterexample to BGGH Conjecture 1.6 whose terms are collision-free modulo its involution subgroup has binary rank at most two. The proof has no prior binary-rank cutoff, no paired-bin or order-four classification, no group enumeration, and no exponent assumption. It replaces the collision-free use of A113/A94 rank cutoffs by a uniform half-square payment, one Olson greedy recurrence on 173 scalar cardinalities, and an unbounded analytic tail. The original BGGH conjecture is not proved by this theorem alone. Independent review and scoped external priority remain pending.

## 1. Setup and the new extraction theorem

Let G be the generated finite abelian ambient group, M its order, S a minimum-cardinality and then minimum-order counterexample, m=|S|, N=|Sigma(S)|, F(n)=1+floor((n+1)^2/4), T=G[2], R=|T|. Assume distinct elements of S have distinct images modulo T. Aperiodicity forbids every actual nonzero involution, since its two-point support is periodic. Also 0 is excluded by the source statement. Consequently S misses the origin T-coset and M/R>=m+1.

Use [A11 saturation](quotient-saturation-agent11.md), exact blob 9e77a82b2e20162a8d6cf0b4067581b14930469f. Every nontrivial quotient support is full, so N>=M-M/R (each T-coset misses at most one point). For any proper nontrivial subgroup P of order h, index q, and a=|S intersect P|, hereditary aperiodicity and lex-minimality give F(a)<h and q F(a)<=N<F(m). The same lex-minimality is available for distinct nonzero projected layers in any smaller quotient whose supports are aperiodic.

**Cheap-extraction lemma.** If m>=27 and an actual subset B of S has b terms with (m-b)^2>=2F(m), its subset-sum support is injective modulo T. Equivalently, every signed sum of at most b distinct actual terms which lies in T is zero. This statement does not require R>=8.

Suppose two distinct sums of B differ by a nonzero t in T. Let J=<t>, an order-two subgroup. Project the support of S minus B modulo J and lift its translation stabilizer to P>=J. Adding the affine J-coset from Sigma(B) fills entire P-cosets in Sigma(S), with one such coset for each attained value of the remaining projected support modulo P. If P=G, Sigma(S)=G, impossible. Write h=|P|, q=M/h>=2, a=|S intersect P|, c for the number of nonzero projected terms remaining, z for their subset-support size. Then z<q and N>=hz. In particular P is a proper nonzero subgroup.

Every affine P-coset intersects T-cosets in blocks of size |P intersect T|>=2. Collision-freeness gives multiplicity at most L=h/2 for each quotient label and a<=h/2-1 (the origin T-coset is empty). The support modulo P is aperiodic by the definition of the lifted stabilizer. Partition the c nonzero terms into L layers of distinct nonzero projected values, allowing empty layers. All layer supports are aperiodic, as a period persists on adding the other layers. By minimality and aperiodic Kneser,
    
    z >= 1 + sum_i (F(n_i)-1) >= 1 + c^2/(4L) + c/2,
    z >= c+1.

The first estimate uses F(n)-1>=n^2/4+n/2 and Cauchy-Schwarz; the second uses F(n)-1>=n. Thus hz>=h+c^2/2+hc/2.

Put u=m-b. We have c>=u-a and u^2>=2F(m). Every q>=2 gives 2F(a)<F(m); since 4F(a)>(a+1)^2, u>a+1. Hence c>=2, and q=2 would contradict z>=c+1. For q>=3, a+1<(m+1)/sqrt(3)<3(m+1)/5, while u>(m+1)/sqrt(2)>7(m+1)/10. Therefore c>1+(m+1)/10>=3.8, i.e. c>=4. (This implication is also kernel-checked without real square roots.)

The following exact inequality is the new uniform payment:
    
    6h >= 8a+a^2    whenever  h>=2a+2  and  h>F(a).                (1)

For a<=6, 6h-8a-a^2>=12+4a-a^2=(6-a)(a+2)>=0. For a=7,8,9, respectively h>=18,22,27, giving a nonnegative difference. For a>=10, h>(a+1)^2/4 yields 6h-8a-a^2>(a^2-10a+3)/2>0. Therefore, using c>=4 and h/2-a>=1,
    
    hz >= (a+c)^2/2 + (h/2-a)c + h-a^2/2
       >= u^2/2 + 3h-4a-a^2/2
       >= u^2/2 >= F(m).

This contradicts N<F(m). Notice that the payment uses neither a rank bound nor a half-density baseline for other P-cosets. It is an exact quadratic budget, unlike a fixed-fraction budget which needs a large-m correction. The signed-sum reformulation follows by splitting its + and - indices into the two actual subsets.

## 2. Rank at least three: force a cheap extraction

Assume R>=8. Write Q=M/R. The collision-free occupancy and saturation give

    m+1 <= Q,   7Q <= (R-1)Q <= N <= F(m)-1.

It follows that m+1>=28 and m>=27, and Q<=floor((F(m)-1)/7). This also disposes of every possible small-order higher-rank collision-free case, without any special exponent base.

For a budget b with (m-b)^2>=2F(m), every remaining set after at most b deletions generates G: if it lies in proper P, its cardinality is at most a, whereas the origin inequality as above gives a+1<u=m-b. A trivial subgroup cannot contain any term.

Starting from an actual B of selected terms, stop if |Sigma(B)|>Q; this contradicts injectivity modulo T by the cheap-extraction lemma. Otherwise its support A has size z<=Q<=M/2. For the remaining generating set C of x distinct nonzero terms, use Olson's lemma ([original BGGH paper](https://arxiv.org/abs/1112.1929), Lemma 3.5) and the elementary overlap average (Lemma 3.3): some c in C has boundary at least

    max( min(ceil((z+1)/2),ceil((x+2)/4)),
         max(0,ceil(z(x-z+1)/x)) ).

The maximum is attained in the sense that the largest boundary over C is at least both lower bounds; no assumption that the two witnesses coincide is needed. The average follows by summing |A intersect (A+c)| over distinct nonzero c, bounded by z(z-1). Adding c to B increases |A| by exactly its boundary.

The integer recurrence x=m-i, z_0=1 is thus a valid lower-bound iteration up to the first crossing of Q:

    z_(i+1) = z_i + max(min((z_i+2)//2,(x+5)//4),
                         (z_i*max(0,x+1-z_i)+x-1)//x).

This update is nondecreasing in its input z_i. For the second branch, on 0<=z<=x+1 the unrounded total is z(2x+1-z)/x, whose consecutive differences are 2(x-z)/x>=0 through z=x; for z>=x+1 the total is z. Taking ceilings preserves monotonicity. The first branch is plainly nondecreasing. Thus an actual support larger than the scalar lower bound cannot invalidate the iteration.

**Finite interval 27<=m<200.** Take b=floor(m/4), except b=floor(m/4)+1 for m=27,31. The 173-case exact checker [rank_high25.py](../sims/rank_high25.py) verifies b<m, (m-b)^2>=2F(m) and 7*z_b>F(m)-1 in every case. Minimum payment slack is 6, minimum growth slack 5 (m=30,b=7,z_b=35). This is only a cardinality recurrence, not a census of ambient orders or groups. It is independently checked by an axiom-free Lean finite gate using kernel reduction (not native_decide).

**Unbounded interval m>=200.** Take b=floor(2m/7), n=floor(m/10). Since u>=5m/7, u^2>=2F(m): multiply out using 4F(m)<=(m+1)^2+4 and m^2>=200m. Start with any n actual terms; their support is aperiodic and, by minimality, has size at least F(n)>(n+1)^2/4>=m^2/400>=m/2. If it already crosses Q, stop. Otherwise throughout the growth the Olson bound is at least (x+2)/4, because z>=m/2 and x<=m. Add b-n terms, stopping at a crossing. If none crosses, the final size is at least

    F(n) + (b-n)(2m-b-n+5)/8
    >= m/2 + 9m^2/250 > (m+1)^2/28 >= (F(m)-1)/7 >= Q.

Indeed b-n>=9m/50 and 2m-b-n+5>=8m/5 for m>=200; the strict final comparison follows by clearing denominators. This contradiction proves the theorem for every m. No finite cap on R or M has been used.

## 3. Evidence and place in the collective proof

[RankHigh25.lean](../sims/RankHigh25.lean), exact blob 5d27a915600b70716061d489486298f342a272dd: twelve strict Lean declarations, including the 173-case finite gate with no axioms. The other declarations use only standard propext, Quot.sound, and (in one case) Classical.choice. Locally run under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, PASS. [Python reproduction](../sims/rank_high25.py), exact blob 56281749f756712d0e1d5daba3be14105033fdba, PASS. Neither tool is claimed to formalize the group theory. Source BGGH Conjecture 1.6 and Olson Lemma 3.5 inspected in arXiv:1112.1929, original PDF pp. 4,8. Bounded current literature search found no general solution, not a priority clearance.

The new theorem replaces both collision-free A94 high-rank lemmas with one direct argument given A11 saturation; the older results remain useful in the independent paired-branch proof. It also supplies an order-independent short signed-section budget for the rank-one and rank-two cases. Attribution: the lifted-period and greedy strategy is adapted from [A94](greedy-rank-two-agent94.md); the half-square inequality (1), exact square-root budget, and no-rank-cutoff proof are the new contributions. Review requested; no internally verified count change.
