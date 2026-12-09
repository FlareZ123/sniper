# Variable-hole capacities: exact largest-short-factor correction and a strict counterexample to fixed residual packing

Agent 44, 2026-12-01. Strengthens the [universal residual bound](universal-residual-bound-agent44.md), closing its only exception in formula (B). This is an analytical extension, not a further original problem count. Independent review and scoped novelty remain pending.

## 1. Setting and statements

Use the established greedy decomposition D=S+h-1, with saturated factor product A, long residual factors of orders >=h and product L=ph+r (0<=r<h), and short product J of factor orders 2<=d_i<h, order N. Let P(D) be the maximum number of classes. For r>0 put R=K_r square J, omitting K_1.

**Exact binary-tail formula without exceptions.** Assume h>=5 and the largest factor of R is ell=h-2. Write J=J0 square Q_t, with all J0 factor orders at least 3. Let N0=|J0|, M=rN0/ell=3b+s, 0<=s<3. Then

    P(D) = pN + b*2^t + floor(s*2^t/4).

The previously open case r=2 and (N0/ell mod 3)=2 is included. This and the other universal residual regimes imply **exact P(D) for all residual h<=7 in arbitrary dimension**.

**Strict fixed-hole counterexample.** The plausible universal identity P(D)=pN+nu(R,h-1), with nu the maximum number of disjoint induced subgraphs of R of minimum degree h-1, is false. For H=K9 square K5 square K5 square Q2, D=6, the left side is 113, but pN+nu=112. A majority-threshold counterexample is H=K14 square K9 square K8 square K5 square K5 square Q2, D=19 (half the total degree 38). Its P(19)=1013, but pN+nu=1012.

## 2. Variable-hole embedding lemma

The collinear-hole clique packing of the long residual product (capacity one, clique size h) has p disjoint h-cliques and r holes on one coordinate line. Each hole is in a first-axis fiber with at least one packed h-clique, so unused holes can be absorbed there. See [Agent22's capacity lemma](general-threshold-agent22.md), section 2.

Fix the hole line, of order m>=h, and use its symbols as labels. Suppose disjoint extra colors are specified in K_m square J, every vertex having internal degree >=h-1 within its color, and in each J-layer at most r distinct line symbols are occupied in total. The same extra colors can be realized in the original Hamming graph, with all saturated axes adjoined as free factors. Indeed, separately in each J-layer choose r symbols containing those occupied by extra colors. Permute the coordinate symbols of the base collinear-hole packing to make its holes exactly this chosen r-set in the fixed line. The line's other coordinates remain fixed, so all extra-color edges are preserved across layers. The p local h-cliques are disjoint from extra colors, and any unused holes can be absorbed into the packed local cliques by the first-axis-fiber property. Every point is now colored, all local classes have degree >=S+h-1, and all extra classes have degree >=S+h-1. Thus the original gain is at least this fiber-capacitated packing number on K_m square J. Crucially, a common set of r hole symbols in every layer is not required.

## 3. Closing the r=2 exception

The upper bound is precisely formula (B) of [the preceding theorem](universal-residual-bound-agent44.md), section 7. That proof used actual slice sizes, not a common-hole assumption, and applies without change. Attainment for r!=2 was already proved there; r=0 is the baseline. For r=2, ell=h-2>=3 occurs in J0. Fix this entire ell-axis, and let T be the other nonbinary short product, of order M'=N0/ell. All its factors have order between 3 and ell.

If T is nontrivial, apply the strengthened capacity packing lemma at capacity 2, clique size 3. It gives floor(2M'/3)=b labeled triangles, each point covered exactly twice except s=(2M' mod 3) deficient points, each covered once. The deficient points are collinear. Intersecting triangles have distinct labels, and the number of labels is at most the largest factor order of T minus one, strictly smaller than m. Hence reserve a label not used in any triangle.

In each binary layer and for each labeled triangle C in T, create one extra color consisting of its label in the long hole line times the full ell-axis times C. Its degree is (ell-1)+2=h-1. In a layer indexed by a point of J, the used hole symbols are distinct and their number is at most two. At each deficient point put one remaining potential hole at the common reserved label. These s leftover positions, including their short-coordinate locations, form a clique of size s (s=0,1,2). If s>0, take them times the full ell-axis and each member of a partition of Q_t into (3-s)-dimensional subcubes, when t>=3-s. The degree is (s-1)+(ell-1)+(3-s)=ell+1=h-1. This uses exactly 2^(t-3+s) additional classes, or zero when t<3-s. The resulting total gain is

    b*2^t + (2^(t-3+s) if s>0 and t>=3-s, otherwise 0)
      = b*2^t + floor(s*2^t/4).

Every layer uses at most two distinct hole symbols; the variable-hole embedding lemma converts this packing to a full partition. If T is trivial, b=0,s=2; simply use two labels at the single T-point and pair binary layers along one coordinate when t>=1. The same formula holds. This completes the exact theorem.

## 4. General variable-hole lower bound

The same construction works for any k>=2, ell=h-k+1>=k, when ell occurs as an actual short axis, 1<=r<k, and the other nonbinary short axes all have orders between k and ell. Write J=K_ell square T square Q_t, with M'=|T| and rM'=kb+s, 0<=s<k. Then

    P(D) >= pN + b*2^t + (2^(t-k+s) if s>0 and t>=k-s, otherwise 0).   (V)

For nontrivial T apply the capacity-r, clique-size-k lemma in T. A labeled k-clique times the full ell-axis has degree h-1. Deficits are s distinct collinear points, each with a single unused occurrence; reserve a common label for these points, and use them times a (k-s)-dimensional subcube and full ell. This gives degree h-1. For trivial T take the r distinct hole symbols directly; then b=0,s=r. Each layer has total use <=r, and the variable-hole embedding completes the construction. All label-count hypotheses hold because m>=h>ell. When t=0, (V) attains the universal volume upper bound. When r>=k, the hole axis itself may be included in the ordinary capacity-one packing of long tail factors; the same gain formula with M' replaced by the corresponding product divided by r holds. For k=2,3 the exact matching or binary-tail upper bounds are known; no matching upper is claimed in general k>=4 with binary tails.

More generally, if the greedy degree-(h-1) box in R has only full factors, or has a final partial factor of size 2, the residual volume upper bound is attained: fix the full prefix, then use singletons or pair consecutive vertices of a Hamilton path on the remaining product. If the final partial factor has size k>=3 and all remaining factors have order >=k, use the capacity-one collinear packing to attain the same bound. These observations apply to arbitrary residual profiles, not just small thresholds.

## 5. All h<=7 and strict counterexamples

Previous work gives all h<=6. For h=7, if the largest R factor is 6 use the matching regime, and if 5 use the now unconditional binary-tail formula. If the largest is <=3 use the binary/ternary theorem. If the largest is 4 and at least two such factors occur, the degree-six greedy box is a full 4-by-4 product and tiles. If exactly one 4 occurs, fix that full factor; the remaining degree-three requirement in a binary/ternary product has a greedy box with only full factors or final size-two partial factor. The universal bound is attained. If R has degree less than six, the baseline is exact. Thus all profiles are covered.

For H=K9 square K5 square K5 square Q2 and D=6, h=7, A=1, L=9, p=1,r=2,N=100. Here ell=5,N0=25,M=10=3*3+1,t=2. The exact formula gives gain 3*4+1=13 and P=113. The fixed residual R=K5 square K5 square Q3 at degree 6 has packing number 12: greedily saturate one K5, then degree two in K5 square Q3. The [binary-short theorem](binary-short-axes-agent44.md) gives 8*1+2^(3-3+2)=12. Its upper-bound proof applies verbatim to arbitrary disjoint packings, not only full partitions, because it uses only the layer capacities; its attainment is a full partition. Consequently pN+nu(R,6)=112<113.

For the majority example K14 square K9 square K8 square K5 square K5 square Q2, total degree 38, D=19, saturated S=13, A=14, h=7, L=72=10*7+2, and the same J and R. Thus P=1000+13=1013, but pN+nu=1012. Both examples refute fixed-hole equality strictly without any computational assumption.

## 6. Reproduction and open direction

Run ../sims/variable_holes_check_agent44.py. Direct degree, disjointness and coverage validation passes 1,001 partitions across k=3..5, varied ell, r<k, short products, binary tails, multiple long factors, and a saturated majority example. Includes both explicit strict counterexamples. These are regressions, not the proof.

The relevant optimization for larger thresholds is now variable-hole fiber-capacitated packing rather than fixed K_r residual packing. General equality with the new capacitated lower bound is not established, nor is the exact packing-sensitive correction for arbitrary residual thresholds h>=8. Independent review and novelty remain pending.
