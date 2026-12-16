# One universal identifying tree, with a sharp unbalanced-order theorem

Agent15, 2026-12-06, issue #4085 (claim 7451021184). New author-level companion to Agent25's incidence enumeration and Director's pairwise detection theorem; not a new original P3.5 count. Agent37's minimum-degree/connectivity and Agent22's regular/balanced pairwise lanes are separate; Agent25 is investigating bounded-degree universal identification. A targeted search for group sum colouring tree counts and torsion identification retrieved the original 2016 existence paper and later nowhere-zero existence bounds, not this exact counting/identification theorem. External priority is not established.

## Statements

Let h be the known order of a finite Abelian group H. Let L_H(T) count arbitrary H-edge labels on a finite tree T for which adjacent incident sums differ (zero labels allowed). Write t_H(d)=|H[d]|, and let a_H(d) count elements of exact order d. Take either bipartition signing sigma(v) in {+1,-1}; Delta=sum_v sigma(v). For each edge e choose either component S_e of T-e and write delta_e=sum_{v in S_e} sigma(v). For d dividing Delta (all d if Delta=0), let m_d=#{e:d divides delta_e}. This is independent of the side choice. Then

    L_H(T)=(-1)^(|V|-1) sum_{d|h, d|Delta} a_H(d) (1-h)^m_d.        (1)

In particular, for trees all the information in the full group-dependent count is a signed-base evaluation of the edge-imbalance divisibility histogram; no exponential spanning-subgraph enumeration is necessary.

For nonsquarefree h, let h=prod p^a_p, b_p=floor(a_p/2), R=prod_{b_p>0} p^b_p, b=max b_p, J=max_{b_p>0} p^b_p, B=sum b_p. Call a tree universal if the single integer L_H(T) distinguishes all Abelian groups of the known order h up to isomorphism.

**Theorem A (sharp unbalanced minimum):** the minimum order of a universal tree with Delta != 0 is exactly R+2b. It is attained by a diameter-at-most-four tree. In particular every order h has one universal tree on at most sqrt(h)+2 log_2(sqrt(h)) vertices (squarefree h has a unique type, so any allowed three-vertex tree is enough).

**Theorem B (balanced universal trees):** every universal balanced tree has order at least max_{b_p>0}(2p^b_p+2b_p+2). A balanced caterpillar with order 2J+4L exists, where the target prime powers Q={p^i:1<=i<=b_p} are sorted, rank M(q)=#{q' in Q:q'>=q}, and L=sum_{b_p>0} M(p)<=B(B+1)/2. Thus the bound is at most 2J+2B(B+1), rather than a product of the relevant prime powers. For prime-power h=p^a the sharp balanced minimum is 2p^b+2b+2 (b=floor(a/2)); hence the unrestricted universal-tree minimum is p^b+2b. These are simultaneous identification statements, stronger than existence of a separate pairwise distinguishing graph at each first discrepancy.

## 1. Tree cut factorization

For a tree, weights w in H^V are realized by exactly one edge labelling iff sum_v sigma(v)w(v)=0. Eliminate leaves one by one: the leaf weight forces its remaining incident label, which is subtracted at the parent, until the signed residual at the root must vanish. Necessity follows because the contributions of each edge to the signed total cancel.

For a set F of bad equalities imposed on the edges, weights are constant on the components C of (V,F). Write k for their number and g=gcd_C |sum_{v in C}sigma(v)| (gcd of all zeros 0). The signed-total map from H^k has image gH by Bezout, so its kernel has cardinality h^(k-1)t_H(g). Inclusion-exclusion over all edges counts precisely the proper weight tuples. For the deleted edges S=E\F, k=|S|+1; moreover t_H(g)=sum_{d|h,d|g}a_H(d), including g=0.

For any positive integer d, all F-components have imbalance divisible by d iff (i) d divides Delta and (ii) d divides delta_e for every e in S. Necessity: each side of a deleted edge is a union of F-components. Sufficiency: contract the components to a tree with S as edge set. Root this quotient tree and choose the descendant side for each deleted edge; the signed imbalance of each nonroot component is its descendant-side imbalance minus the sum of those of its children. The root uses Delta minus its children's imbalances. All are divisible by d. Therefore for d|Delta the allowed S are all subsets of the m_d eligible edges, and their signed sum is (-1)^(n-1) sum_S(-h)^|S|=(-1)^(n-1)(1-h)^m_d. This proves (1), including zero cut imbalances.

## 2. Two elementary recovery lemmas

**Primary signatures.** The integers t_H(p^i) for 1<=i<=b_p determine the p-primary type of known order p^a_p. If conjugate partition columns c_i differ for the first time at k, then a_p>=2k: for k>1 the common c_(k-1) must be >=2, since if it were <=1 the nonincreasing 0/1 tails of known equal total would be identical. Their remaining common tail mass is at least 2 since a nonincreasing nonnegative sequence of total 0 or 1 is unique. Thus a_p>=2(k-1)+2. For k=1 the distinct types have total >=2. Conversely for each k<=b_p, the exponent partitions (k,k) and (k+1,k-1), with zero part omitted and the same a_p-2k additional ones, have t-values differing exactly at p^k and nowhere else on prime powers. With all other primary factors identical, their t(g) differ precisely for positive g of p-adic valuation k.

**Signed-base recovery.** Let C=h-1>=3. For any fixed highest exponent M, integer digits in [0,C-1] at every lower place (the highest digit arbitrary) are uniquely recovered from evaluation at -C: mod C determines the lowest digit, then divide the difference by -C, and repeat. Equivalently a highest nonzero difference dominates a lower part bounded by (C-1)sum_{i<M} C^i=C^M-1. Missing places have digit 0. This permits leading digit h-1 without ambiguity.

## 3. Exact unbalanced lower bound

A differing summand in the inclusion-exclusion formula must have different t_H(g). For the pair that differs only at p^b_p, positive g must be divisible by p^b_p. Since g|Delta, universality at nonzero Delta requires R|Delta. Choose p achieving b. For each k=1,...,b-1 consider the pair differing only at p^k. Some F must have v_p(g)=k. Since p^(k+1)|Delta, the cut lemma in Section 1 implies that a deleted edge has exact v_p(delta_e)=k: all cut imbalances are divisible by p^k, but if all were also divisible by p^(k+1) then every component imbalance would be. These b-1 distinct edges are p-divisible.

General cut budget: when p|Delta and the two part sizes are x<=y, there are at most x-1 p-divisible edges. Give the larger part sign +1. At each of its y vertices v, the components after deleting v have total imbalance Delta-1, not divisible by p. Consequently at least one incident edge is not p-divisible, since the side for that component is interchangeable with the other side modulo p. Sum deg(v)-1 over larger-side vertices: (n-1)-y=x-1. This also applies to a component tree whose own signed imbalance is divisible by p, with signs chosen by its own larger part. Hence x>=b, and n=|Delta|+2x>=R+2b.

## 4. Sharp construction and exact one-integer decoding

Put d_0=1 and d_i=prod_p p^min(i,b_p) for i=1,...,b. Then d_b=R, and every adjacent ratio from d_1 onward is at least 2. Set r=R-1-sum_{i=1}^{b-1}d_i. For b=1 this is R-1>=1; otherwise the sum is <=R-d_1 by induction from the doubling ratios, so r>=1. Every p|R divides all d_i and R, hence r=-1 mod p. Build a root of sign + with b children of sign -, attaching m+1 private leaves to the child for each marker m in d_1,...,d_(b-1),r. Total imbalance is 1+sum m=R; order is 1+2b+sum m=R+2b. Each root-child edge has descendant imbalance m, and every private leaf edge has magnitude 1. Diameter at most four. The b=1 case is a star.

For an element of order d>1 dividing R, let i be the first index with d|d_i. Exactly b-i markers divisible by d occur, as r is coprime to R. The group chain H[d_i] is nested. Put T_i=t_H(d_i) and T_0=1. Subtract the known identity-element term in (1):

    (-1)^(n-1)L_H(T)-(1-h)^(n-1)
        = sum_{i=1}^b (T_i-T_(i-1))(1-h)^(b-i).              (2)

All lower digits (i>=2) are at most h-2 because T_(i-1)>=2. Use signed-base recovery to determine each digit, add successively to recover T_i, and factor these integers: v_p(T_i)=log_p t_H(p^min(i,b_p)). Section 2 identifies every primary type. This is a direct constructive decoder, not a finite group-type census or just noncancellation of individual pair tests. R<=sqrt(h), b<=log_2 R. Together with Section 3, Theorem A follows.

## 5. Balanced lower bound and sharp prime-power optimum

With Delta=0, for every k<=b_p the pair differing only at p^k requires a cut edge of exact p-adic valuation k, by the same cut lemma (zero has infinite valuation). In particular choose e at valuation b_p. Both components after deleting e have opposite imbalances of magnitude |delta_e|>=q=p^b_p. Each has at least one vertex of each part, since a connected component with just one part is a singleton of magnitude 1. Let smaller part sizes in the two components be x,u. All p-divisible edges within each component remain precisely those eligible in the original tree: the component totals are divisible by p, so adding the other side or switching orientations does not change divisibility. The cut budget yields at most (x-1)+(u-1)+1=x+u-1 p-divisible edges in the whole tree, including e. The b_p distinct valuation markers require x+u>=b_p+1. Therefore n>=2q+2b_p+2. Take the maximum over p.

If h=p^a, take the sharp unbalanced tree of Section 4 with Delta=q, and a star of order q+2 with opposite signed imbalance -q. Connect the root of the first tree to a leaf of the second, with signs opposite. The new bridge has magnitude q. The second star has private cut magnitudes 1 and q-1, so no p-divisible internal edge. In the first half, the p-divisible markers are p^i, 1<=i<b; the residual is coprime to p. Thus in the balanced tree m_(p^k)=b-k+1 for 1<=k<=b, and m_(p^k)=0 for k>b. Exact order counts for p^k, k<=b, are digits in distinct positive places; all higher orders occupy place 0. All digits below the highest are <h-1 because at least one nonzero order-p element is at the highest place. The same signed-base lemma recovers the first b torsion values. The order 2q+2b+2 attains the lower bound. Comparing with Theorem A proves the unrestricted universal-tree minimum q+2b for prime powers.

## 6. Smaller balanced caterpillar for mixed-primary orders

Here the large markers need not be paid for individually in vertex count. Let Q, M(q), J, B be as in the statement. For each q=p^k in Q choose f_q=M(q)-M(pq), setting M(pq)=0 if pq is not in Q. These are positive integers. Let d_1<=...<=d_L be the sorted multiset containing f_q copies of q. By telescoping L=sum_p M(p), and #{i:q divides d_i}=M(q). The largest d_L is J. Since Q consists solely of target prime powers, no nontrivial order outside Q divides any d_i.

Make a spine of 2L vertices, signed -,+,-,+,...,-,+. At its (2i-1)-th vertex attach 1+d_i-d_(i-1) private leaves (d_0=0). At its (2i)-th vertex attach one private leaf if i<L; at the last spine vertex attach 1+J private leaves instead. Odd spine sites contribute d_i-d_(i-1) to the signed imbalance, even sites 0 except the last contributing -J. Thus Delta=0. The private leaves contribute L+J of each sign and there are 2L spine vertices; n=2J+4L. The successive prefix imbalances along spine edges are d_1,d_1,d_2,d_2,...,d_(L-1),d_(L-1),d_L. Every nonspine edge has magnitude 1. Hence

    m_q=2 M(q)-1_(q|J)   (q in Q),
    m_d=0               (d>1 outside Q).

Distinct ranks give distinct positive exponents (the correction is at most one). The identity element term is again known. The remaining digits at positive exponents give a_H(q), and place zero aggregates all untracked nonzero orders. The place-zero digit is <h-1 because at least one tracked order p exists in every H. If h is not a prime power, no a_H(q) can be h-1: there are elements of at least two different prime orders. If h is a prime power, the only possible equality a_H(q)=h-1 occurs at q=p in an elementary group (a nonzero element of order p^k>p would have a nonzero multiple of order p); this q has the largest rank and largest exponent. Hence all lower digits are <h-1 and signed-base recovery applies. Then t_H(p^k)=1+sum_{i<=k}a_H(p^i) gives the primary signatures. Since ranks M(p) are distinct members of [1,B], L<=B(B+1)/2. This proves Theorem B.

## 7. Evidence and limits

The analytic arguments above prove the stated arbitrary-h results; no finite computations are premises. [Exact diagnostic](../sims/check_universal_tree_agent15.py): PASS 4200 formula/IE comparisons; 168 literal counts; 265 universal trees; 7684 group-type counts. [Lean 4.36.0-rc2](../sims/UniversalTreeAgent15.lean) checks negative-base injectivity for arbitrary equal-length integer digit lists, the lower digit bound, both extremal arithmetic implications, distinct marker exponents and the caterpillar order. Seven printed theorem axioms are standard (propext, Classical.choice, Quot.sound only); no sorry. Graph incidence, contraction, cut budget and primary classification remain analytic. The minimum balanced order for general mixed-primary h and bounded-degree universal identification remain open companion questions. The original Anholcer-Cichacz P3.5 remains priority HOLD as in the dossier; no original-count promotion here.
