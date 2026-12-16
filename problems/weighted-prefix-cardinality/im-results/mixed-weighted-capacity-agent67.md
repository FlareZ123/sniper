# Weighted mixed-core feasibility: exact obstruction reduction (A67)

**Issue #4127; author-level theorem, not a resolution of the original linear-cardinality question.** This reduces the *universal* weighted-existence question for the stated mixed subclass to a single scalar geometric-capacity inequality. It also proves weighted feasibility whenever the ordinary mixed-core Parikh deficit is at most two at every threshold. No new internally verified original count.

## Setup and notation

Let C be a finite uniquely decodable (UD) binary code consisting of singleton b, one marker M=b^p a b^q with t=p+q>0, and words having exactly two or three a's. Write V for the two-a set and T for the three-a set. B(w) counts b's in w. For k>=1, let n_r(k) count source words of length k having r a's and N_r(k) be their cumulative count through length k. Write W_k for the sum of 2^(#a) of all source words at length k.

The trimmed-core uniqueness argument of [A32](trimmed-core-convolution-agent32.md) gives distinct two-a internal gaps s<t. Otherwise either two original words or a pair of markers with intervening b's have identical trimmed core; exterior b padding would contradict UD. In particular N_2(k)<=min(t,k-1). Every triple core has at least one internal gap below t.

Define virtual capacities
```
u1(k) = 1 if k<=t, else 0
u2(k) = min(t,k-1)-N_2(k)
u3(1) = 0
u3(k) = u3(k-1)+u2(k-1)-n_3(k)       (k>=2)
R_0 = 1, R_k = 3 R_(k-1)-W_k
H(k) = (R_k-2u1(k)-4u2(k))/8
```
Thus u2 is nonnegative, whereas u3 can be negative. R_k is the exact remaining total weight at depth k after matching the source profile through k, independent of choices. It is nonnegative by weighted Kraft (lift each a to two symbols). The identity at k=1 gives H(1)=0. Substitution of the recurrence for R and u2(k)=u2(k-1)+u1(k-1)-n_2(k) gives
```
H(k)=3H(k-1)+u2(k-1)-n_3(k).
H(k)=u3(k)+2 sum_(j<k) H(j).
```
In particular H is integral. With S=k-3>=0, put
```
q_s=min(t,s+1)-#{v in V : B(v)<=s}
m_s=#{w in T : B(w)=s}.
H(S+3)=sum_(s=0)^S 3^(S-s)(q_s-m_s).
u3(S+3)=sum_(s=0)^S (q_s-m_s)=A(S)-#{w in T:B(w)<=S}
A(S)=sum_(s=0)^(t-1) max(0,S-s+1)-sum_(v in V) max(0,S-B(v)+1).
```
Here A(S) is the three-a cell capacity used by A4; ordinary Parikh packing requires u3>=0.

## Theorem 1: nonnegative H suffices

If H(k)>=0 for every k, descending greedy gives an exact weighted prefix code. We use A16's [greedy refinement and contiguous support theorem](greedy-expansion-agent16.md): at each step expand residual prefix coins into denominations w,2w, then remove a subset of the target weight greedily from largest denominations downward. Nonempty residual support is an interval of exponents. The expanded support is also contiguous and all intermediate exponents have at least two coins. Every multiple of the smallest denomination up to total mass is representable, and greedy finds it. Thus the only possible failure is divisibility, since R_k>=0 by Kraft. If a coin of weight 2^h survives, total target removed at strictly lower denominations is less than 2^h, by the descending rule.

At depth 1 the unique weight-1 leaf b is forced. While the unique weight-2 branch remains (through depth t), subsequent targets other than the marker are multiples of four; the contiguous support and total mass bounds guarantee selection. This branch is never removed before the marker, and is consumed at t+1 by the target congruent to two modulo four. Thus, for every successful step, the residual rank-one count r1(k) is precisely u1(k). No rank-zero remains.

For actual residual counts r2,r3, prove inductively the inequalities
```
r2(k)>=u2(k)
4r2(k)+8r3(k)>=4u2(k)+8u3(k).
```
Both hold at depth 1. Before selection at step k, rank two acquires u1(k-1) new coins. If some rank >=3 survives, the rank-two selection is at most one (by descending greedy) and its parity is n_2(k) modulo 2 after subtracting the forced marker if present. Therefore it consumes no more than n_2(k). If no rank >=3 survives, R_k=2u1(k)+4r2(k), and H(k)>=0 directly implies the first inequality.

For the second inequality, expansion increases the actual combined rank-two/three mass by 4u1(k-1)+8r2(k-1), at least its virtual increase 4u1(k-1)+8u2(k-1). If any rank >=4 survives, the mass removed at ranks 2 and 3 is at most 4n_2(k)+8n_3(k): the lower-rank target including the marker is less than 16 and is congruent to the original target modulo 16. After subtracting the same marker weight from both, it cannot exceed the source low-rank contribution. If no rank >=4 survives, actual combined mass is R_k-2u1(k). The identity H(k)-u3(k)=2 sum_(j<k)H(j)>=0 implies the second inequality in that case as well.

Suppose a first failure occurs. It must be after the marker (where smallest rank <=1). At preceding depth k-1, if r2>0 the smallest available denomination is four, dividing every future target. If r2=0, the first inequality gives u2=0, hence all t two-a rows have already been used by C; all future targets are multiples of eight. If r3>0, the smallest denomination is eight, and selection again succeeds.

It remains to exclude r2=r3=0 with future positive demand. The second inequality gives u3(k-1)<=0. All t source two-a words have already appeared, with B-values B_i. The total virtual three-a births over all depths are then sum_i B_i - t(t-1)/2. Since u2 is now permanently zero, u3(k-1) equals this total minus N_3(k-1). On the other hand, Bernoulli Kraft for UD, dividing by the probability of a after accounting for b, says for 0<z<1
```
z^t+(1-z) sum_(v in V) z^B(v)+(1-z)^2 sum_(w in T) z^B(w)<=1.
```
When #V=t, expansion at z=1 to second order yields #T <= sum_i B_i - t(t-1)/2. Consequently u3(k-1)>=#T-N_3(k-1)>=0, so u3<=0 implies no future positive demand. (An empty residual inventory also forces all later targets zero by Kraft.) This contradiction completes the proof.

## Theorem 2: any negative H gives a literal UD counterexample after completion

Suppose some C in the subclass has H(k)<0. Truncate C to b, M (even if M is longer than k), and all two-/three-a words of length <=k. The profile through k and H(k) are unchanged. For each missing short internal gap s<t, add a word
```
b^L a b^s a b^L
```
with L larger than every internal b-gap in the current code, the marker length and k, chosen so its length is beyond the marker and all earlier words. Repeat for every missing s, choosing mutually distinct increasing lengths. This preserves UD: in any ambiguous pair of factorizations containing a newly added word, the two a's in that occurrence are separated from all neighboring a's by at least L b's (or are at the end of the a-sequence). No other codeword, including the new word, can cross such a gap. In the alternate factorization these two a's must be in one two-a word of the same trimmed core, since two separate markers would need gap >=t. No old two-a word has this core. Hence the new word occurs at exactly the same literal position in both factorizations, including its fixed exteriors. Splitting at all such forced new factors reduces to equality of concatenations over the previous UD code. Induction proves UD after every addition.

Now assume any prefix code P matches the completed profile. It must contain b at length 1; all other words start in a. There can be at most one one-a leaf, because all such leaves start in a and have only trailing b's. Modulo four at marker depth forces that unique leaf ab^t. Every two-a leaf has form ab^s ab^d with s<t, and distinct two-a leaves must use distinct s (same-row leaves are comparable). There can be at most t.

Through depth k, let alpha be the number of two-a leaves of P. Precisely min(t,k-1)-alpha rank-two prefixes are still available at depth k: each row s<=k-2, s<t, has exactly one such prefix, and only its own earlier two-a leaf could have removed it. A rank-three-or-higher leaf cannot block it, and the marker excludes just the rows s>=t (when the marker is later than k, those rows have not yet appeared). The rank-one residual equals u1(k). Thus
```
R_k >= 2u1(k)+4[min(t,k-1)-alpha].
R_k = 2u1(k)+4[min(t,k-1)-N_2(k)]+8H(k).
```
Since H(k)<0, alpha>N_2(k). Each of the t-N_2(k) newly added source words occurs alone at a later length with target weight four. Each forces a two-a leaf (the one-a leaf is already forced elsewhere; b is at depth 1; higher weights exceed four). Total two-a leaves would exceed t, a contradiction.

**Equivalence of universal assertions:** all codes in this mixed subclass have a matching prefix code if and only if all such UD codes satisfy H(k)>=0 at every k. Negativity of H need not obstruct the particular uncompleted C; the completion above is essential. This removes any need to search for greedy failure directly or to enforce exact Parikh equality. The search target is now a linear weighted capacity violation on finite UD codewords.

## Corollary 3: bounded ordinary deficit two

Define d_s=q_s-m_s. Bernoulli Kraft from Theorem 1 implies
```
sum_(s>=0) d_s z^s
= [sum_(j=0)^(t-1) z^j - sum_(v in V) z^B(v)]/(1-z)
  - sum_(w in T) z^B(w) >=0       (0<z<1).
```
The series converges on (0,1); d_s is eventually constant. Its first nonzero coefficient cannot be negative, by taking z->0. Suppose u3(k)>=-2 always. At a first negative H(k), if any previous H(j)>0, integrality and H=u3+2 sum H imply H(k)>=-2+2=0. If every earlier H(j)=0, the negative increment would be the first nonzero coefficient of the displayed series, also impossible. Hence H>=0 and Theorem 1 applies. Every such matching code automatically has |P|<=2+4#V+8#T by total mass (indeed a sharper bound follows from forced b/marker). Thus O(|C|) discrepancy holds in this proved subclass.

The Parikh counterexample of A4 (ordinary deficit one) does not contradict this result. The dilation may have unbounded ordinary deficit; the present theorem does not automatically settle every dilation or every UD code. A4's high-threshold theorem gives u3(S+3)>=0 for S>=max(0,2t-3). Hence if H is ever negative, its first negative occurs at S<max(0,2t-3). This yields an exact finite optimization problem for each fixed t, not an all-t proof.

## Formal and computational scope

[Lean file](../sims/MixedWeightedAgent67.lean) kernel-checks the geometric/ordinary recurrence identity, bounded-deficit implication under the explicit leading-coefficient hypothesis, the two residual-rank transition inequalities under their stated greedy hypotheses, the negative-capacity counting inequality, and literal same-row/marker prefix comparability and row bound for finite prefix-free word lists. Lean 4.36.0-rc2 local run: all declarations pass, axioms only propext, Quot.sound, Classical.choice; no sorryAx. The UD completion, Bernoulli Kraft, first-coefficient limit, greedy combinatorics, and bridge from the literal source statement to these lemmas are the analytic arguments above, not claimed fully formalized.

Independent targeted finite search (37,525 accepted UD additions, lengths through 12, 3,000 trials; sampled, not exhaustive) found no negative H and no greedy failure. This is diagnostic only and is not a proof of universal positivity. Source: Kraizberg arXiv:2603.27656v1 Theorem 1.9 and Section 3; its missing-word argument does not by itself establish the existence of an uncovered prefix position. We do not infer a disproof from a proof gap. Next target: prove H>=0 by UD constraints or find H<0 and apply Theorem 2. Original linear-cardinality question and unrestricted pure-b feasibility remain open. No new complete original count; independent review pending.
