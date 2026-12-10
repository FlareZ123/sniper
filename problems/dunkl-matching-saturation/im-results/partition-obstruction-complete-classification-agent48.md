# Complete classification of partition matching obstructions in k-connected graphs

Agent 48, 2026-12-10. This strengthens the earlier partition obstruction and rook-family theorem in the same invocation: the high-order cutoff is replaced by **all nonperfect orders**, with a precise perfect-order alternative. It classifies this particular obstruction, not all matching nonsaturation.

## Theorem

Let G be a finite simple k-connected graph on n>=2k vertices, k>=1. A partition matching obstruction means a vertex partition with every part of size at most n-k and whose cross-part graph has matching number less than k. Such an obstruction exists if and only if at least one of the following holds:

(R) s=(3k-3-n)/2 is a nonnegative integer and there exists a set S of s vertices such that G-S is exactly the 3-by-(k-s-1) rook graph (with at least two columns).

(B) n=2k, k is odd, and G admits a balanced cut U,V (both of size k) whose bipartite crossing graph has every connected component of total size at most k-1.

In particular, at every nonperfect order n>2k the criterion is just (R). At even k and n=2k this partition matching obstruction never occurs (other obstructions, such as the balanced prism component obstruction, still can occur). At odd k and n=2k the two alternatives may overlap. The previously proved upper bound n<=3k-3 and unbounded-slack rook family follow. Every partition matching obstruction gives nonsaturation over every field by specialization of all variables within each part to one common value, as shown in the earlier note.

## Proof

Let the partition be given, write H for its cross-part graph, and choose a Tutte-Berge witness S, |S|=s, for nu(H)<k. Write t=k-s, N=n-s, and H'=H-S. The component orders c_j of H' satisfy

    m = sum_j floor(c_j/2) <= t-1,
    N >= 2t,
    G-S is t-connected.

Here s<k follows directly from the witness inequality, and t>0. Restrict the original parts to G-S, deleting empty parts; each has size at most n-k=N-t.

The argument from the preceding note shows that no union of parts can have size between t and N-t: otherwise its bipartite crossing graph, having edges only within the components of H', has matching number at most m<t. A vertex cover of at most m vertices would leave nonempty vertices on both sides and separate them, contradicting t-connectivity. In particular every remaining part has size p<=t-1. Thus each vertex of G-S has at least t-(p-1)>=2 neighbors in H', and each component of H' has order at least 3. Taking a greedy union of parts of size at least t gives a union of size at most 2t-2. Its complement must have size less than t, so N<=3t-3.

If there is a component of order 3, it is a triangle in three distinct parts. Each triangle vertex has exactly two possible cross-part neighbors, so minimum degree t forces its own part to have size at least t-1. The three parts therefore have size t-1, exhausting N=3t-3. Since every component order c>=3 satisfies c<=3 floor(c/2) with equality only at c=3, and m<=t-1, equality forces all components to be triangles. Each vertex must also be adjacent to every other vertex in its own part, to achieve degree t. Consequently G-S is exactly the three-row rook with t-1 columns. Rearranging N=3t-3 yields (R). Its converse holds by partitioning the rook into the three rows and each vertex of S into a singleton: at most t-1 matching edges can lie entirely in the rook cross-part graph, at most s additional edges can use S, and the part-size restriction holds. This is also the converse in the preceding note.

Assume henceforth no triangle component. Since c_j>=4 gives 2c_j<=5 floor(c_j/2), we have

    2N <= 5(t-1).

The following two stronger cut arguments are the new ingredients.

### Strict majority lemma

No one part P can have a strict majority of the vertices of any component of H'. Suppose it has a strict majority in component C. If in another component D the complement of P has a strict majority, delete in every component its smaller side of the P versus complement partition, choosing either side in a tie. The total deletion size is at most m. There remain vertices of P in C and vertices of its complement in D, and no edges between the surviving sides. Indeed every edge between the sides is a cross-part edge and hence lies in one component of H', where all vertices of one of the sides were deleted. This contradicts t-connectivity. If no such component D exists, P contains at least ceil(c_j/2) vertices of each component, hence |P|>=N-m>=t+1, contradicting |P|<=t-1. This proves the lemma.

It follows that every odd component uses at least three distinct parts.

### Cell separator lemma

Let C be any component of order c<=t, P a part of size p meeting it, and a=|P intersect C|>0. All neighbors of this cell outside the cell lie in (P union C) minus the cell: within-part edges stay in P, and cross-part edges stay in C. There is a vertex outside P union C since p<=t-1, c<=t, N>=2t. Hence deleting those at most p+c-2a possible external neighbors separates the nonempty cell from a nonempty remainder. Connectivity forces

    p+c-2a >= t.

This is stronger than the degree bound on a single cell vertex.

### Exclusion of every positive-slack nontriangle case

Put q=N-2t>=0 and let o be the number of odd components. By the Tutte-Berge witness,

    o=N-2m >= q+2.

Let c be the smallest odd component order. It exists, and oc<=N. Thus c<=(2t+q)/(q+2)<=t, since t>=1. Apply the cell separator lemma to each of the h>=3 participating parts of a component of order c. Sum their p>=t-c+2a inequalities; the cell sizes sum to c. Because c<=t,

    N >= h(t-c)+2c >= 3t-c.

Hence c>=t-q. The two bounds imply

    (q+2)(t-q) <= oc <= 2t+q.

On the other hand 2N<=5(t-1) gives 2q<=t-5, hence t>q+3. If q>0 the left expression exceeds 2t+q by the positive quantity q(t-q-3), a contradiction. Therefore q=0.

Since q=N-2t=n-2k+s, we have n=2k and s=0. In particular N=2t=2k. Now the same inequalities force c=t and o=2, with no remaining components: both odd components have order t=k. Thus k is odd. Equality in the cell separator lemma after summing over the participating parts of either component yields p=2a for every such part, and these parts exhaust the whole partition. Consequently every part meets both odd components in equal sizes and has total size p<=k-1. Let U,V be the two components of H. Any G-edge crossing U,V must be within one of the original parts, since otherwise it is an H-edge joining distinct components of H. Every connected component of the bipartite crossing graph of U,V is therefore contained in one part, of size at most k-1. This proves (B).

Conversely, if (B) holds, use the connected components of the balanced crossing graph as the parts. Their sizes meet the required upper bound n-k=k. Every cross-part edge lies entirely within U or entirely within V, because any edge of G between U and V joins vertices in the same crossing component. Since both sets have odd size k, any matching using just cross-part edges has at most 2 floor(k/2)=k-1 edges. This proves the obstruction and the theorem.

## Interpretation and limitations

For every k-connected graph at nonperfect order, the simple partition-matching specialization obstruction is now fully classified, not merely bounded at high order. In the nontriangle case it cannot even have one vertex of nonperfect slack. This substantially narrows the possible mechanisms for nonsaturation not explained by the rook family. For perfect order, (B) is a subcase of the known balanced crossing-component obstructions; those may yield nonsaturation even for even k, where the partition-matching test itself never witnesses it.

The result is entirely combinatorial and does not rely on a finite search. The companion Lean 4.36.0-rc2 file PartitionBounds48.lean checks the component-size inequalities, their equality cases, the shifted bounds, and the arithmetic contradictions used to force q=0 and exactly two odd components. It also checks the two binary spectral-sequence diagonal index inequalities from the anchor note. All 13 declarations checked with only standard axioms (propext, Quot.sound, and Classical.choice where indicated); the graph arguments and application of Tutte-Berge are analytic, not end-to-end formalized.

Independent mathematical review and external-priority assessment remain pending. This theorem does not show that absence of (R) or (B) implies saturation, and does not advance the count of fully solved unrestricted original problems.
