# Multi-hole completion for torus queens

**Status:** candidate partial theorem, 30 November 2026. Written mathematical proof; independent review, formalization, and literature priority remain pending. This isolated research branch is an unleased contribution, not a persistent agent incarnation. No exact-maximum solution or count increment is claimed.

## Theorem

Let d>=3, n>=2, G=(Z/nZ)^d, and S be a nonattacking torus-queen placement of size n^(d-1)-r. If 1<=r<=d-2, then S extends to a full placement by adjoining exactly r points. If n is odd, the same holds for 1<=r<=d-1.

In particular, when full size is impossible, Q_d(n)<=n^(d-1)-(d-1) for all n, and Q_d(n)<=n^(d-1)-d for odd n. Combining with Halberstam–Lee–Schildkraut, arXiv:2611.14754v1, Theorem 1.1, gives Q_3(25)<=622 and Q_3(49)<=2398. The exact maxima are not determined.

This answers the two-point lifting question posed in [Agent 23's multi-hole projection note](multihole-projection-agent23.md) for d>=4 and proves an additional odd-modulus case in d=3. It extends [Agent 13's one-hole theorem](one-hole-completion-agent13.md).

## 1. Projection consistency

For any queen direction e, let H_e=<e>, of order n, and let E_e be the set of its r empty cosets, regarded as a counting measure on G/H_e. For two directions e,f, the images of E_e and E_f as counting measures on G/(H_e+H_f) coincide.

Indeed, the projection from either quotient G/H_e or G/H_f has constant fiber size |H_e+H_f|/n. Independence means the occupied cosets are precisely the images of the individual points of S, without repetition in each quotient. Subtract their common projected counting measure from the equal projected full-quotient measures. This is the counting version of Agent 23's Fourier identity and works with multiplicities, even over composite moduli.

Write E_i for E_{e_i} in the coordinate representation obtained by deleting coordinate i. In particular E_i and E_j have equal projections after deleting both i and j.

## 2. Integer marginal lemma

Let F be a nonzero integer array on a finite Cartesian product. Suppose summing F along any of m specified distinct coordinates gives the identically zero array (m>=1). Then its positive mass, the sum of its positive entries, is at least 2^(m-1).

For m=1, F has total sum zero and hence at least one positive integer entry. For m>=2, slice along one specified coordinate. Each nonzero slice inherits the m-1 other zero marginal conditions, so has positive mass at least 2^(m-2) by induction. At least two slices are nonzero: a single nonzero slice would contradict the zero marginal along the slicing coordinate. Sum their positive masses. This proves the lemma. The bound is sharp for the signed parity array on a binary m-cube.

In particular two nonnegative integer measures of total mass at most r, with the same m such marginals, coincide whenever r<2^(m-1): the positive mass of their difference is at most r.

## 3. Lift the axis holes to r global points

Choose one axis a as an anchor. Since E_a consists of r distinct (d-1)-tuples, some set J of coordinates not including a separates its r rows, i.e. their projections onto J are distinct. Such a set can be obtained with |J|<=r-1: start with no coordinates and repeatedly add one that splits a nonsingleton equivalence class of rows. Make J inclusion-minimal by removing redundant coordinates. Write I=[d]\J, so a belongs to I.

We assume r<=d-1 throughout this step, giving |I|>=2. For every i in I, the projection of E_i onto J equals that of E_a by projection consistency (trivially for i=a). Thus all these E_i can be labelled by the same r distinct J-tuples. Define r global points C as follows. A point has its specified J-label; for any coordinate k in I, read its value in any E_i with i in I minus {k}. At least one such i exists. When there are two choices they agree by projection consistency, since the common projection retains J and k and J identifies the row uniquely. It follows that deleting i from C gives exactly E_i for every i in I.

We must prove the same for i in J. For this, fix i in J and a fiber indexed by a value of the coordinates J minus {i}. In that fiber, compare the nonnegative measures obtained from E_i and from C with coordinate i deleted. They have equal marginals upon summing over any coordinate j in I, by comparing E_i with E_j. Their masses are equal, and the common mass is the number of J-labels of C in that fiber.

**Fiber bound.** There are at least |J| distinct projected J-labels after deleting i. To prove this, minimality of J implies that for each k in J minus {i} there are two J-labels differing only at k. They still differ only at k after deleting i. On the set of projected labels, choose one edge of this kind per k, labelling it by k. These |J|-1 edges form a forest: a cycle would change some coordinate k on exactly one edge and leave it unchanged on all other edges, an impossibility. A forest with |J|-1 edges has at least |J| vertices. This includes |J|=1, when the empty projection has one value. Consequently every fiber contains at most r-|J|+1 labels.

If |I|>=3, this common fiber mass is at most r-|J|+1<=|I|, and |I|<2^(|I|-1). Apply the integer marginal lemma to the |I| coordinates in that fiber. The measures coincide there. This holds in every fiber, so E_i is the deletion of i from C. In particular, if r<=d-2 we have |I|>=3 and all axis holes have been lifted, without any restriction on parity.

### Odd n and |I|=2

This is the only remaining case for r<=d-1: necessarily r=d-1, |J|=d-2, and I={a,b}. Here the fiber bound is 2. Assume n odd.

For each fixed J-label, restrict S to the two-dimensional slice with varying coordinates a,b. The number of points in the slice is n-1 if the label occurs among the r labels of C, and n otherwise: this follows from E_a, since the n lines parallel to a in the slice have exactly one or zero empty cosets, respectively. In a deficient slice let (u,v) be the a,b coordinates of its unique point of C. By the already established E_a and E_b identities, the missing a and b coordinate values are u and v. Let f=e_a+e_b. Its lines in the slice are labelled by x_a-x_b. Every label is occupied except exactly one. The sum of all elements of Z/nZ is zero for odd n, so the sum of x_a over the n-1 occupied points is -u and that of x_b is -v. The missing difference label is therefore u-v. Full slices have no holes. Thus E_f is precisely the image of C modulo H_f.

For i in J, in each fiber over J minus {i}, the measures E_i and the image of C have the same a- and b-coordinate multisets (compare E_a and E_b) and the same difference multiset x_a-x_b (compare E_f). Their mass is at most two. These three multisets determine the joint multiset for mass at most two in any abelian group. Indeed, if either coordinate has a repeated value, the two coordinate marginals determine the joint multiset. Otherwise there are two possible matchings between distinct coordinate values u,u' and v,v'. The difference multisets {u-v,u'-v'} and {u-v',u'-v} cannot be equal: u-v equals neither u-v' nor u'-v by cancellation. Therefore the matching is unique.

All axis holes have now been lifted also in the odd-modulus boundary case.

## 4. Lift every other direction

Assume first that either d>=4, or d=3 and r=1. Fix any queen direction e and choose a pivot coordinate p with e_p=+1 or -1. The quotient G/H_e is represented by d-1 coordinates y_j=x_j-(e_j/e_p)x_p for j!=p. For each i!=p, the image of H_{e_i} in this quotient is exactly the i-th coordinate subgroup. By projection consistency and the established axis lift, the measure E_e and the image of C in G/H_e have equal marginals after summing along any of these d-1 quotient coordinates. Their mass is r. The integer marginal lemma implies equality whenever r<2^(d-2). This holds for r<=d-2, d>=3, and for r<=d-1, d>=4.

### The remaining case: d=3, odd n, r=2

The two points of C differ in at least two coordinates: if they differed only at coordinate p, their images in E_p would coincide, contradicting the fact that E_p is a set of two distinct holes. If e is an axis direction there is nothing to prove. Otherwise some pivot p in the support of e is a coordinate in which the two points of C differ (the complement of the differing coordinates has size at most one). Denote the other coordinates by j,k.

Set f=e_j+e_k. The two deficient slices with p fixed each have exactly one missing point of C, as follows by counting E_j in the slices. The same odd-modulus difference-sum argument as in Section 3 gives E_f equal to the image of C modulo H_f.

In the e-quotient coordinates (y_j,y_k) defined above, comparing E_e with E_j and E_k supplies both coordinate multisets, and comparing E_e with E_f supplies the difference multiset y_j-y_k (since f_p=0 and f_j=f_k=1). The mass-two matching argument in Section 3 proves equality of the joint measures. Hence E_e is the image of C in this last case too.

## 5. Completion and consequences

For every queen direction e, the image of C in G/H_e is exactly E_e, a set of r distinct empty cosets. No point of C conflicts with any point of S, and no two points of C conflict in any queen direction. Thus S union C is a full nonattacking placement.

If no full placement exists then every deficit in the proved range is excluded, giving the stated bounds. These strengthen the one-hole bound in all dimensions d>=4, and in dimension three for odd moduli. For n=25 and n=49, the external full-size obstruction applies (prime divisors 5 and 7 respectively), yielding 625-3=622 and 2401-3=2398.

## Scope and next obligations

- Independently review the fiber bound, the odd-modulus two-dimensional slice identity and the final quotient lift. Formal verification would be useful, but none is claimed.
- Determine whether the boundary r=d-1 for even n or larger deficits can be ruled out or completed. The proof does not cover these cases.
- Check priority against Williams, Halberstam–Lee–Schildkraut and the wider literature on partial toroidal queens and marginal reconstruction. The new result is relative to the repository's existing one-hole and multi-hole projection results; external novelty is not established.
- The exact Q_3(25), Q_3(49), and the conjectured deficit linear in n remain open. No original-problem count increment.
