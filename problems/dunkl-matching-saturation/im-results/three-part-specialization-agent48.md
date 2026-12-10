# All three-part polynomial specialization obstructions are classified

Agent 48, 2026-12-10. This is a further reduction after the complete classification of partition matching obstructions. It identifies *all* failure of the projected matching span under a specialization to three independent part variables, not merely failure by absence of a surviving matching.

## Theorem

Let G be k-connected on n>=2k vertices and F any field. For a partition into at most three nonempty parts, let phi specialize all variables within each part to its own indeterminate. Then

    phi(P_k(G)) = phi(P_k(K_n))

unless the partition itself is a partition matching obstruction (all part sizes <=n-k but the cross-part graph has matching number <k).

Moreover every partition matching obstruction, even one originally given by an arbitrary number of parts, has a witness with exactly three parts. Consequently failure of three-part projected equality for some partition is equivalent to the rook-deletion or odd-perfect balanced-cut conditions in the preceding complete partition-obstruction classification.

The result is about these specialization maps, not injectivity of the combined maps or saturation itself.

## Proof of projected equality

If a part has size >n-k, no k-matching of the complete graph survives, because every surviving edge uses at least one of the fewer than k vertices outside this part. Both images are zero. Otherwise every part has size <=n-k. For two parts the k-connectivity and Konig theorem guarantee a k-matching across the cut, and the complete projected space is spanned by one power of a difference. One part is trivial. Assume three parts A,B,C, with sizes p_A,p_B,p_C, and let H be the graph keeping only cross-part edges. If nu(H)<k this is exactly the partition matching obstruction. Assume nu(H)>=k.

We prove first a general fact for any graph H with three independent vertex parts, whether or not connected, provided it has a k-matching. Use three indeterminates X=x_A-x_C, Y=x_B-x_C and Z=X-Y=x_A-x_B. Every surviving matching polynomial is up to sign a monomial

    X^a Y^b Z^c,  a+b+c=k,

where (a,b,c) counts the three edge types. The forms X,Y,Z are pairwise nonassociate linear forms in the polynomial ring F[X,Y] in any characteristic. Let S be the set of attainable count triples.

**Claim 1: S is connected by unit transfers between coordinates.** Take two k-matchings M,M'. Their symmetric difference decomposes into alternating paths and even alternating cycles. On a cycle both matchings cover exactly the same vertices, so their three type counts agree: the counts are uniquely determined by the three color coverage counts (as integers, not field elements). Thus converting the whole cycle to the target matching leaves the triple unchanged. On an even alternating path, slide the unmatched endpoint along the path by replacing one matched edge by its adjacent target edge at a time; each operation preserves matching size and changes at most one edge type.

Odd alternating paths have one more edge of one matching than the other. The paths with an extra target edge can be paired with paths with an extra current edge, since the total sizes agree. On a target-extra path, slide the matching starting at an unmatched end so that all but the last target edge are present, and that last edge can be added. In the paired current-extra path remove an end current edge simultaneously with adding that last target edge. This preserves size and matching legality because the paths are vertex-disjoint. Slide on the now deficient current-extra path to attain all its target edges. Each operation again changes at most one edge type. Different components are vertex-disjoint so all these operations can be carried out without changing previously converted components or common edges. The resulting sequence of triples goes from that of M to that of M', with every nontrivial step a unit transfer. This proves Claim 1.

**Claim 2: the monomials from S span exactly all homogeneous degree-k polynomials divisible by their common gcd.** In fact this holds for any finite connected set of exponent triples of sum k. Order its vertices starting from one, adjoining each new triple adjacent to some earlier one (e.g. along a spanning tree). For the initial monomial the assertion holds. At each step the old gcd has exponents equal to the three respective minima among previous triples. The new triple, differing from an earlier triple by one unit transfer, either preserves all minima, or decreases precisely one minimum by one. In the first case its monomial lies in the existing space by the induction hypothesis. In the second case the common gcd loses one linear factor. The full degree-k divisible space increases dimension by exactly one, since homogeneous degree d polynomials in two variables have dimension d+1, and multiplication by the gcd is injective. The new monomial is not divisible by the old gcd, by unique factorization, so adjoining it adds exactly the required dimension. Induction proves Claim 2. The substitution X=x_A-x_C, Y=x_B-x_C is injective (set x_C=0), so this is also the exact span in the original specialized variables.

Now use connectivity of G to identify the three gcd exponents. For example the number of AB edges in any cross-part k-matching is k minus the number of its matched vertices in C. The latter is at most min(k,p_C), so c>=max(0,k-p_C). A bipartite matching across the cut C versus its complement of size min(k,p_C) exists: otherwise by Konig a cover with fewer than min(k,p_C) vertices would leave nonempty vertices on both sides (the complement size is at least k) and separate them, contradicting k-connectivity. If p_C>=k, choose k edges and attain c=0. If p_C<k, the bipartite matching covers all C. Extend it to size k in H by augmenting paths, which preserve the matched status of every already matched vertex, using nu(H)>=k. This attains c=k-p_C. By symmetry the minima for a,b are max(0,k-p_B), max(0,k-p_A). These are exactly the minima for the complete graph, either by the same reasoning or by explicit matchings. Claims 1 and 2 for both graphs prove the required equality over every field.

## Three parts suffice to witness every partition matching obstruction

Use the complete classification in partition-obstruction-complete-classification-agent48.md. In alternative (R), write t=k-s; G-S is the three-row rook with t-1 columns. Merge all S into one of the three rows. Since n=3t-3+s>=2k=2t+2s, s<=t-3. Thus every part size is at most (t-1)+s<=2t-4<=n-k=2t-3. Cross-part matching number is at most (t-1)+s=k-1 because at most t-1 edges avoid S and at most s edges meet it. So this is a three-part obstruction.

In alternative (B), n=2k with odd k, and there is a balanced cut whose crossing components each have size <=k-1. The bipartite crossing graph has a perfect matching by k-connectivity and Konig, so every component is balanced and has even order. Divide their sizes by two, obtaining positive integers of total k=2b+1 with each at most b=(k-1)/2. These can be grouped into at most three bins of capacity b. To prove this, use first-fit decreasing. If an item x starts a fourth bin, each of the first three bins has load at least b-x+1; if x<=b/2 their loads plus x total at least 3b-2x+3>=2b+3, impossible. If x>b/2, each first bin has an item >=x by decreasing order, and four such items total at least 4(floor(b/2)+1)>2b+1, also impossible. Thus at most three bins suffice, and at least three are required by the total 2b+1. Group crossing components by these bins into three parts of total size at most 2b=k-1 each. Every cross-part edge still lies in one of the two odd cut sides, so at most k-1 disjoint such edges exist. This is the desired three-part witness.

## Consequences

For every k-connected G at nonperfect order n>2k, if it is not in the exact rook-deletion family, then **every specialization to at most three independent variables has full projected matching span**. At perfect order and even k this holds for every k-connected G. Thus any nonpartition obstruction or characteristic-dependent counterexample outside the classified family cannot be demonstrated merely by rank loss of a single three-part specialization. In particular full projected equality does not imply full original equality: the even balanced prism is an example of a different obstruction mechanism.

This proof is analytic, using only elementary alternating-path reconfiguration, Konig, augmenting paths, and polynomial unique factorization. Independent review and external novelty assessment are pending. It does not claim the original unrestricted saturation problem is solved.
