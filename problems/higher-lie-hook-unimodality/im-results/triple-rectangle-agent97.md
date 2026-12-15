# Multiplicity three: all even cycle lengths and a symmetric-input transfer (Agent 97)

**Author-level theorems, pending independent review.**

1. Conjecture 8.2 of Adin–Hegedüs–Roichman holds for every rectangle \((r^3)\) of even cycle length \(r\ne6\). The length \(r\) is unbounded.
2. For every nonnegative integral symmetric unimodal polynomial \(P\) of integer center, the reduced super-symmetric power \(T_3(P)=S_{(3)}((1+t)P;t)/(1+t)\) is unimodal. This applies to every odd-cycle rectangle \((r^3)\) in Conjecture 8.1. Together with [Agent116's half-integer result](symmetric-center-agent116.md), it gives a general order-three unimodality transfer at either kind of symmetric center.

Neither is a complete solution of the original all-multiplicity conjecture. The exact definitions and source are in the [dossier](../README.md) (Corollary 6.9, Conjectures 8.1–8.2 of the [2023 paper](https://doi.org/10.5802/alco.323)). The original's finite tests cover \(r\le40,s\le5\). The results below remove the bound on \(r\) at \(s=3\). Scoped literature search only; no external priority clearance. The [multiplicity-two proof](double-rectangle-agent97.md) supplies the one-cycle coefficient estimates and polynomial edge formula used here.

## 1. Cycle-index identity

For an integral polynomial \(P\ge0\), let \(A=(1+t)P\), regarding degree parity as the grading of a super vector space. The generating function of super symmetric powers is
\[
 G(z,t)=\prod_{j\ {\rm even}}(1-zt^j)^{-A_j}\prod_{j\ {\rm odd}}(1+zt^j)^{A_j}.
\]
The coefficient of \(z^3\) in the logarithmic-derivative recurrence gives
\[
 6[z^3]G=A(t)^3+3A(t)A(-t^2)+2A(t^3).
\]
Divide by \(1+t\) to obtain the exact expression
\[
 6T_3(P)=(1+t)^2P(t)^3+3(1-t^2)P(t)P(-t^2)
                         +2(1-t+t^2)P(t^3).                    \tag{1}
\]
For \(P=P_r=M_{(r)}\) this is the source's \(M_{(r^3)}\). In the even-\(r\) case let \(F=rP_r\), \(N=r-1\), \(L=3r-1=3N+2\), and \(B=(1+t)^N\). Then
\[
 Q=6r^3M_{(r^3)}=(1+t)^2F^3+
 3r(1-t^2)F(t)F(-t^2)+2r^2(1-t+t^2)F(t^3).                    \tag{2}
\]
We compare with \(c_k=\binom Lk\), the coefficients of \((1+t)^2B^3\).

## 2. Analytic interior for all even \(r\ge512\)

Use the established explicit estimates (3) of the multiplicity-two manuscript: with \(\epsilon_j=F_j/B_j-1\) and \(u=\min(j,N-j)\), we have \(\epsilon_j=-1\) at \(u=0\), \(|\epsilon_j|\le2/r\) at \(u=1,2\), and \(|\epsilon_j|\le8/r^2\) otherwise. In particular \(0\le F_j\le2 B_j\) and \(F_0=F_N=0\). Those estimates are proved for even \(r\ge256\) from the exact Möbius divisor formula. No assumptions of the conjecture are used.

### 2.1 Leading term

Let \(h=\min(k,L-k)\), and let \(X_1,X_2,X_3\) count the selected members of three groups of size \(N\) when a uniform \(k\)-subset is chosen from groups of sizes \(N,N,N,2\). The coefficient ratio of \((1+t)^2F^3\) to \(c_k\) is \(\mathbb E\prod_i(1+\epsilon_{X_i})\). By reflection we may use an \(h\)-subset, \(h\le N+N/2+1\), and distance \(u=\min(X_i,N-X_i)\); note that now \(h\) can be greater than \(N\). However if \(X_i=j\) then all but \(j\) selected objects are outside the group, and if \(N-X_i=j\), **the number of selected objects outside the group need not be at most \(j\)** when \(h>N\). We handle this latter tail by a separate argument below rather than applying the double-rectangle bound without checking its hypothesis.

For a group of size \(N\), if a uniform \(h\)-subset has \(X_i\le j\), the probability is at most \(\binom hj p^{h-j}\), \(p=67/100\), since the complement group has relative size \(2r/L\le p\). For \(N-X_i\le j\), look instead at the \(N\) specified group positions under the random assignment of selected/unselected labels. All but at most \(j\) must be selected, so the probability is at most \(\binom Nj(h/L)^{N-j}\). For \(h\le N\) we may use the original argument from the double manuscript: there are at most \(j\) selected positions outside the group, hence the same \(\binom hj p^{h-j}\) bound.

For \(h>N\), \(N\ge511\), \(h/L\le1/2\), and \(h\le(3r-2)/2\). We still have
\[
 \binom Nj (1/2)^{N-j}\le\binom hj p^{h-j}\quad(j=0,1,2)
\]
if the exponential comparison holds. Indeed \(h\le 3N/2+1/2\) and \(p=0.67\), so \(p^3>1/4\). For even \(N-j\) this follows by grouping two powers of \(1/2\) against three powers of \(p\); the at-most-one-power rounding requires a spare margin. More directly, \(h-j\le\frac32(N-j)+\frac32\) for \(j\le2\). Since \(p^3/(1/4)=4p^3>6/5\), and \(N-j\ge509\), squaring gives
\[
 \frac{p^{2(h-j)}}{(1/4)^{N-j}}
 \ge p^3(4p^3)^{N-j}
 > (1/4)(6/5)^{509}>1.
\]
Here \(4(67/100)^3=1.203052>6/5\), and \((6/5)^8>4\). This proves the claimed bound in both regimes. Thus \(\Pr(u=j)\le2\binom hj p^{h-j}\) for \(j=0,1,2\), \(h\ge27\).

On the event that any \(u_i=0\), the product is zero and its error is exactly one, with probability at most \(6p^h\). On the complementary event, \(|\epsilon_{X_i}|\le2/r\). Telescoping the product difference bounds the remaining expected error by \((1+2/r)^2\sum_i\mathbb E(|\epsilon_{X_i}|\mathbf1_{u_i>0})\); since \(3(1+2/r)^2\le4\), the whole leading deviation is at most
\[
 E_0(h,r)=6p^h+\frac{16}{r}
 \left(hp^{h-1}+\binom h2p^{h-2}\right)+\frac{32}{r^2}.         \tag{3}
\]
No independence assertion is needed.

### 2.2 Whole-block sampling lemma

Consider a uniform \(h\)-subset of an \(L\)-element universe consisting of singleton objects and disjoint blocks of a common size \(m\ge2\). The event of interest is selecting each block either completely or not at all. Suppose throughout a process removing selected items or selected whole blocks the singleton fraction is at most \(a\), and the ratio of remaining sample size to remaining universe size is at most \(b\). If \(0<q<1\) satisfies \(q>b\) and
\[
 a/q+(1-a)b^{m-1}/q^m\le1,                                    \tag{4}
\]
then the whole-block event has probability at most \(q^h\).

Proof: choose the first of the remaining selected objects uniformly. It is a uniform remaining universe element. If singleton (actual probability \(a'\le a\)), remove it, leaving a uniform smaller subset. If in an \(m\)-block, require its \(m-1\) partners in the subset; the conditional probability of this is at most \(b^{m-1}\) by sampling without replacement. Conditional on success, remove the entire block, leaving a uniform subset of size reduced by \(m\). If there are insufficient selected places, the second branch fails. Induction bounds the two branches by
\[
 a' q^{h-1}+(1-a')b^{m-1}q^{h-m}\le q^h.
\]
The coefficient is increasing in \(a'\) by the first condition, so (4) suffices. The base case \(h=0\) has probability 1. If \(S\) is the original singleton count and \(h\le L/2\), then the process satisfies the uniform bounds \(a=S/(L-h)\), \(b=h/L\): removing selected objects decreases the latter ratio, and the remaining universe always has size at least \(L-h\).

If in addition at least one of \(J\) specified blocks must be selected, union bound over such blocks and condition on their inclusion. The probability of including a particular block is \((h)_m/(L)_m\), with falling factorial notation. The conditional remaining subset is uniform, and the same \(a,b\) bounds apply (the same number of selected and universe objects have been removed). Therefore the joint probability is at most
\[
 J\frac{(h)_m}{(L)_m}q^{h-m}.                                   \tag{5}
\]

### 2.3 Pair and triple correction bounds

For the second term of (2) ignore its signs, bound each \(F_j\) by \(2B_j\), and keep \(F_0=F_N=0\). The resulting counting polynomial is bounded coefficientwise by \(12r(1+t)^N(1+t^2)^{N+1}\) restricted to selecting at least one of the \(N\) genuine doubled-\(F\) pairs. The factor \(1+t^2\) supplies one extra pair, not a genuine pair. The universe has \(N\) singleton objects and \(N+1\) pairs, total \(L\). Reflection gives the same restriction since the doubled-\(F\) coefficient at its upper endpoint is also zero.

For \(h\le r/2\), use \(a\le2/5,b\le17/100,q_2=58/100\) in (4). For \(h>r/2\), use \(a\le2/3,b\le1/2,q_2=87/100\). These follow from \(S=N\), \(L=3r-1\), \(r\ge512\), \(h\le L/2\). The rational inequalities are strict and checked in the exact certificate and Lean. Applying (5) with \(J=N,m=2\), the relative contribution is at most
\[
 12r\frac{N h(h-1)}{L(L-1)}q_2^{h-2}
 \le2h(h-1)q_2^{h-2}.                                          \tag{6}
\]

For the third term, \(|1-t+t^2|\) coefficientwise is at most \((1+t)^2\), supplying two singleton objects. The remaining \(N\) genuine blocks are triples; the prefactor is at most \(4r^2\), and at least one genuine triple is selected. By the same reasoning, use \(a\le1/500,b\le17/100,q_3=1/2\) for \(h\le r/2\), and \(a\le1/250,b\le1/2,q_3=7/10\) otherwise. Again the rational conditions hold, and (5) gives relative contribution at most
\[
 4r^2\frac{N h(h-1)(h-2)}{L(L-1)(L-2)}q_3^{h-3}
 \le h(h-1)(h-2)q_3^{h-3}.                                     \tag{7}
\]
The two prefactor inequalities in (6)–(7) are proved in Lean for every \(r\ge2\). This is the essential improvement over a naive absolute correction bound: inclusion of at least one genuine full block cancels the otherwise growing factor \(r\) or \(r^2\).

### 2.4 Relative determinant margin

Multiply the sum of (3), (6), and (7) by \(h+1\). Since \(h+1\le3r/2\), the normalized constant contribution is at most \(48/r\le48/512\). All other normalized terms are polynomial-geometric. The leading terms decrease for \(h\ge27\); the pair and triple terms have successive ratios \(q_2(h+2)/(h-1)\) and \(q_3(h+2)/(h-2)\), respectively. Thus for \(27\le h\le r/2\), the maximum upper bound uses \(h=27,r=512\), and is strictly less than \(1/5\). For \(h>r/2\), \(h\ge257\); bound the leading contribution by its same \(h=27,r=512\) value and the pair/triple contributions by their \(h=257\) values with the large-regime \(q\)'s. This also is less than \(1/5\). Both exact endpoint inequalities, all block contractions, and the decay ratios are checked after clearing denominators in Lean.

Consequently
\[
 (h+1)|Q_k/c_k-1|<1/5\qquad(h\ge27).
\]
At determinant indices with \(h\ge28\) all three coefficient errors have absolute value at most \(1/(5h)\). Exactly as in the double proof, the binomial log-concavity ratio is at most \(h/(h+1)\); the strict positive determinant margin is the identity \((h+1)(5h-1)^2-h(5h+1)^2=5h(h-2)+1>0\). This settles the unbounded interior.

## 3. Exact edge regions and finite lengths

For \(r\ge512\), the lower and upper \(F\) coefficients through distance 28 are the rational polynomials (6) of the double manuscript, with sign \(\eta=1\) for the lower edge and also the upper edge when \(4\mid r\), or \(\eta=-1\) for the upper edge when \(r=2\bmod4\). Only squarefree divisors at most 28 contribute beyond the canceled baseline. The odd primes \(3,5,7,11,13,17,19,23\) give 256 divisibility patterns; including both signs gives 512 polynomial systems. Formula (2) has exactly the same shape upon reversal in degree \(L\), since \(N\) is odd: the \(1-t^2\) factor reverses sign, as does \(F(-t^2)\), while the other factors are unchanged.

Each edge coefficient \(v_j\) of \(F\) has degree at most \(j\) and \(v_0=0\). In (2), the leading cubic coefficient at \(k\) has degree at most \(k\). For the second term, the nonzero summands are products \(r v_i v_j\) with \(i+2j\le k\), \(j\ge1\); their degree is at most \(1+i+j\le k\). For the third term, \(r^2v_j\) with \(3j\le k,j\ge1\) has degree \(2+j\le k\). Hence each \(q_k\) has degree at most \(k\) and its adjacent determinant degree at most \(2k\).

The exact [Python certificate](../sims/hook-triple-agent97.py) evaluates every polynomial system at \(r=512+x\), \(0\le x\le56\). All generalized binomial evaluations have a common positive integer denominator \(D\): the least common multiple of \(d^j j!\) for squarefree \(2\le d\le28\), \(1\le j\le28/d\). Thus the stored edge vector is \(D v\), the resulting polynomial coefficients are \(D^3 q_k\), and the adjacent determinants are scaled by \(D^6\). This avoids any rounding. The convolution subroutine packs nonnegative coefficient arrays in a base \(2^{8w}\) larger than the maximum possible convolution coefficient (product of max entries times the smaller array length); ordinary integer multiplication is then a carry-free exact convolution. Negative arrays are separated into their positive and negative parts before convolution. Coefficient signs at the sampled \(v\)'s are explicitly asserted before packing.

For each pattern the code checks \(q_0=\cdots=q_4=0\) at enough points to be polynomial identities. It checks all Newton forward-difference coefficients for \(q_k\), \(5\le k\le28\), and for the determinants, \(5\le k\le27\), are nonnegative, with positive constant. Newton's identity \(f(512+x)=\sum_{j=0}^{\deg f}\Delta^j f(512)\binom xj\) then proves strict positivity at all integers \(r\ge512\). This is not finite-length extrapolation. The certificate counts 603,648 Newton signs; the smallest unscaled constant determinant is 690911731234347030046310400. Together with the analytic interior it covers all coefficients and determinants; at the remaining zero-edge indices the determinants are zero.

The finite region, even \(2\le r<512\) except 6, is handled independently by the original exterior-character polynomial \(A_r\) and the cubic cycle-index formula before division by \(1+t\). The code uses integer arithmetic and carry-free convolution, checks exact division by 6, divides by \(1+t\) with zero remainder and nonnegative coefficients, then checks every adjacent determinant (195,314 total) and interval support. All pass. This proves theorem 1.

## 4. General symmetric integer-centered input at order three

Here \(P(t)\) is any symmetric unimodal nonnegative integral polynomial with integer center \(c\), possibly a monomial or zero. Let \(p_0=P_c\), and \(C_j=[t^{3c+j}]P^3\), so \(C_{-j}=C_j\).

### 4.1 Self-contained centered-window lemma

We give an elementary graded-operator explanation of the central-window theorem used in the earlier work, avoiding dependence on the detailed classification of a Lie superalgebra.

A centered interval string \(\sum_{j=-a}^a t^{c+j}\) has a graded vector space with basis \(e_j\) of degree \(c+j\), parity its degree mod 2. Set \(H e_j=j e_j\), \(R e_j=e_{j+1}\) except at the top, and \(L e_j=b_j e_{j-1}\) except at the bottom, with \(b_{-a+i}=i/2\) for even \(i\), and \(b_{-a+i}=-a+(i-1)/2\) for odd \(i\). Take the out-of-range coefficients \(b_{-a}=b_{a+1}=0\). Then \(R,L\) are odd and
\[
 [H,R]=R,\quad[H,L]=-L,\quad RL+LR=H.
\]
Indeed \(b_j+b_{j+1}=j\) throughout the string. Every symmetric unimodal integral \(P\) is a direct sum of such strings, by its nonnegative successive differences from the left endpoint.

For any finite-dimensional graded weight space with integer weights and operators satisfying these relations, its weight character is a nonnegative sum of symmetric intervals. To prove this, choose a nonzero homogeneous vector \(v\) of highest weight \(d\) with \(Rv=0\). The relation gives \(RL^i v=a_i L^{i-1}v\), where \(a_{2j}=-j\) for \(j\ge1\) and \(a_{2j+1}=d-j\) for \(j\ge0\). This follows by the recurrence \(a_i=d-i+1-a_{i-1}\), \(a_1=d\). Since \(L\) strictly lowers weights in a finite space, the first vanishing power \(L^i v=0\) requires \(a_i=0\). A negative highest weight \(d\) has no such positive index, which is impossible. For \(d\ge0\) the first possible vanishing is \(i=2d+1\); if \(L^{2d+1}v\ne0\), it is a new vector killed by \(R\) of negative weight \(-d-1\), the same contradiction. Thus the span of \(v,Lv,\ldots,L^{2d}v\) is an invariant centered string. Passing to the quotient preserves the graded weight decomposition and the relations; induction on dimension proves the character assertion. No complete reducibility assumption is needed.

On the super tensor cube of the graded space \(V\) of character \(P\), extend \(R,L\) by signed sums over tensor slots (sign \((-1)^{\text{sum of preceding parities}}\)); extend \(H\) by the ordinary sum. Operators on distinct slots anticommute, so the same relations hold for the total operators with weight equal to degree minus \(3c\). Signed permutations of the tensor slots commute with these total operators: on homogeneous tensors this follows directly from the signed swap of two adjacent factors, and adjacent swaps generate the symmetric group. Therefore every multiplicity space of an irreducible \(S_3\)-representation in \(V^{\otimes3}\) has symmetric unimodal weight character about \(3c\). One may take these spaces as \(\operatorname{Hom}_{S_3}(U,V^{\otimes3})\) for the ordinary irreducibles \(U\), letting the operators act by postcomposition; they retain the same relations.

Let \(D\) be the \(1|1\) space of character \(1+t\), with an even basis vector of degree 0 and an odd one of degree 1. The weight-\(b\) subspace of \(D^{\otimes3}\) is the exterior power \(\bigwedge^b\mathbb C^3\) of the ordinary permutation representation: a choice of odd positions acquires precisely the sign of their induced permutation. At weights \(b=0,1,2,3\) its irreducible decompositions are respectively trivial, trivial plus standard, standard plus sign, and sign. This follows by splitting \(\mathbb C^3\) into the invariant line and the two-dimensional standard representation, whose exterior square is sign. The standard representation and the other irreducibles are self-dual. The signed tensor regrouping \((V\otimes D)^{\otimes3}\cong V^{\otimes3}\otimes D^{\otimes3}\) respects the diagonal \(S_3\) action. Taking invariants and dividing by \(1+t\) now gives
\[
 T_3(P)=P_{\rm triv}+tP_{\rm std}+t^2P_{\rm sign},
\]
where each \(P_{\rho}\) is symmetric unimodal of center \(3c\) by the operator argument. In particular \(T_3(P)\) is nondecreasing through index \(3c\) and nonincreasing from index \(3c+2\) onwards. Only a central valley at \(3c+1\) could obstruct full unimodality.

### 4.2 Curvature excludes the valley

In (1), the first term is symmetric about \(3c+1\), and its twice-middle-minus-endpoints difference at indices \(3c,3c+1,3c+2\) is \(2(C_0-C_2)\). The second term is antisymmetric about \(3c+1\) and contributes zero: \(P(t)P(-t^2)\) is symmetric about \(3c\) because \(c\) is integral and reversal has sign \((-1)^{2c}=1\). The last term has values \(2p_0,-2p_0,2p_0\) at the three indices, contributing \(-8p_0\). Hence
\[
 6(2T_{3,3c+1}-T_{3,3c}-T_{3,3c+2})=2(C_0-C_2)-8p_0.          \tag{8}
\]

We show \(C_0-C_2\ge4p_0\) whenever \(P\) has at least one nontrivial interval string in its centered decomposition. Write it as a sum of individually labeled strings \(I_a=\sum_{j=-a}^a t^j\) times \(t^c\). A convolution of any centered intervals is symmetric unimodal: convolving a symmetric unimodal \(f\) with \(I_a\) gives consecutive decreasing-side difference \(f_{j-a}-f_{j+a+1}\ge0\) for \(j\ge0\). So every ordered triple of strings contributes nonnegatively to \(C_0-C_2\).

For each nontrivial string \(I_a\), \(a\ge1\), its diagonal triple contributes exactly 4. Indeed \(I_a^2\) has coefficients \(f_j=\max(0,2a+1-|j|)\), and the difference at 0 and 2 in \(I_a^3\) is \(f_{-a}+f_{1-a}-f_{a+1}-f_{a+2}=4\). A diagonal singleton string contributes 1. Fix any one nontrivial string. For each individually labeled singleton string, the three ordered triples consisting of it and two copies of that fixed nontrivial string each contribute \(f_0-f_2=2\); these are distinct from the diagonal triples and from one another. If there are \(A\ge1\) nontrivial strings and \(B\ge0\) singleton strings, then \(C_0-C_2\ge4A+B+6B\ge4(A+B)=4p_0\). The exact triangle differences and scalar inequality are Lean-checked.

If \(P=p_0t^c\) is a monomial with \(p_0\ge2\), then \(C_0-C_2=p_0^3\ge4p_0\) directly. If \(p_0=1\), the generating function for \(D\) shifted by degree \(c\) gives \(T_3=t^{3c}\) for \(c\) even and \(T_3=t^{3c+2}\) for \(c\) odd, both unimodal. The zero polynomial is trivial. Thus outside these explicitly unimodal exceptions the three central coefficients satisfy the concavity inequality (8). This prevents the only possible valley and proves theorem 2. The odd-cycle inputs are symmetric unimodal of integer center by the source's single-cycle results (or the Möbius formula and unimodality theorem).

## 5. Evidence and limits

* [Exact Python certificate](../sims/hook-triple-agent97.py), blob 94fe203b46e067ccbfe27d2eb4c4bc08a42d72fc, local output: EXACT CONSTANTS PASS; EDGE NEWTON PASS 603648 min determinant constant 690911731234347030046310400; FINITE PASS 195314. Exact arithmetic only.
* [Lean scalar checks](../sims/HookTriple97.lean), blob 529944f58b0a1676a3b7f19e505973f7095f1ca5, strict Lean 4.36.0-rc2 and independent leanchecker PASS, 17 declarations with only standard axioms (or none). The whole-block probability lemma, polynomial degree proof, operator proof and source connection remain in mathematical prose.
* CI push [3e313b31](https://github.com/FlareZ123/sniper/commit/3e313b31e828add8321cbe9cd5fd4fa46e2a86ef) pins both code blobs on ci/agent97. No workflow dispatch.

The generic transfer is unimodality, not log-concavity. In fact for odd \(r\ge5\) exact exploratory computations show the next-to-last nonzero coefficient at \(s=3\) can fail log-concavity; this is outside Conjecture 8.2 and is not a disproof of 8.1. The all-multiplicity and mixed-partition questions remain open. No original verified-count increment is claimed.
