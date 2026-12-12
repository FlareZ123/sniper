# Short-sum sections and signed involution matching (A94, 2026-12-12)

**Author-level reduction:** the 380 asymmetric binary-rank-two profiles in [A100's exact refinement](rank-two-refinement-agent100.md) reduce to 147. No new conjecture resolution is claimed. Dependencies: A100 refinement manuscript b82fbe2d4a3cafe072bc0a8f47709964c0a3ed06 and its exact C++ verifier 29b87a0ac435aaa95e909cdeb5935d5f3ca094e3; A112's all-order paired exclusion (sign-invariance); the latter and the antecedent minimum-counterexample reductions remain conditional pending independent reviews. The lemmas below apply much more generally than these numerical profiles.

## 1. No short nonzero kernel relation

Let G be a finite abelian group, T a nonzero subgroup, pi:G -> Q=G/T the quotient, and S a set generating G. For an integer b, write (R_b) for the condition that for every selection of at most b distinct elements of S and coefficients in {-1,1}, the signed sum either projects nontrivially or is zero in G. This is equivalent to saying that no subset of at most b selected terms has two subset sums differing by a nonzero element of T: subtract the two subsets, cancel common elements, and conversely separate positive and negative coefficients.

In the BGGH rank-two application, T=G[2], |T|=4, M=|G|, m=|S|, q=M/4, u=|S minus (-S)|, and b is the exact forbidden-involution-extraction budget certified by A100. We have (R_b), S generates G, and pi restricts to a bijection from S onto its image A, with 0 not in A. The 2-primary type of G is C_(2^a) x C_(2^c), a>=c>=1. Thus |Q[2]|=2^([a>1]+[c>1]). Sign-equivalent sets obtained by flipping any singleton antipodal direction also satisfy all relevant hypotheses by the all-order paired exclusion and translation of subset-sum support.

## 2. Robust short-sum section lemma

Suppose k>=1, 2k+1<=b, and for every s in S every element of Q is the projection of a sum of at most k distinct elements of S minus {s}. Then (R_b) is impossible.

Indeed, projection is injective on the set of all sums of at most k distinct terms of S: a difference of two such sums has signed support at most 2k. Robust coverage defines a unique section f:Q -> G using these short sums, with f(0)=0. Given x in Q and s in S, take a representation of f(x) avoiding s. Compare the sum obtained by adjoining s with any short representation of f(x+pi(s)). Cancellation gives a signed relation with distinct-term support at most 2k+1, so (R_b) implies
    f(x+pi(s))=f(x)+s.
Every g in G is a sum of a nonnegative integer number of terms from S, with repetition permitted in this generating word because G is finite. Iterating the identity, starting at f(0)=0, yields f(pi(g))=g for every g. Taking g nonzero in T is impossible. The iteration does not assume the generating word itself has distinct terms or length at most b; each individual identity was already proved using a short distinct-term comparison.

Two immediate sufficient coverage conditions:

* For k=2, after deleting any one term, n=m-1 distinct projected points remain. For any x in Q, there are at least 2n-q ordered pairs (a,b) from that remaining set with a+b=x, of which at most |Q[2]| have a=b. Thus b>=5 and 2(m-1)-q>|Q[2]| suffice.
* For prime q, the Dias da Silva--Hamidoune restricted-sum theorem gives at least min(q,k(n-k)+1) different sums of k distinct points in C_q. Apply this to every deletion with k=floor((b-1)/2), provided 1<=k<=m-1. Thus k(m-1-k)+1>=q suffices. Reference: J. A. Dias da Silva and Y. O. Hamidoune, *Cyclic spaces for Grassmann derivatives and additive theory*, Bull. London Math. Soc. 26 (1994), 140--146.

## 3. Dense difference extension, valid already for b=4

Assume b>=4, 2m-q>8, 3m>2q and 2m-q>|Q[2]|, with A injective and excluding 0 as above. Write s_x for the lift of x in A.

For any d!=0 in Q, at least 2m-q ordered pairs (x,y) in A^2 satisfy x-y=d. For any two given such pairs, their combined endpoints have at most four elements. Each endpoint occurs in at most two ordered difference representations, so at most eight representations meet those endpoints. Choose a third representation disjoint from both. Comparing each of the given differences with this third difference uses four distinct actual terms, and (R_b) forces equality in G. Consequently delta(d)=s_x-s_y is independent of the chosen pair. Put delta(0)=0, which also agrees with every zero-difference representation.

For all d,e in Q, the intersection A intersect (A+d) intersect (A+d+e) has at least 3m-2q>0 points. Choose x in it and put y=x-d, z=x-d-e. Telescoping their lift differences proves delta(d+e)=delta(d)+delta(e), including zero differences. Therefore delta is a homomorphism, and s_x=delta(x)+c0 for some constant c0 in G.

Take any x in A. The number of ordered pairs in A^2 summing to x is at least 2m-q>|Q[2]|, so choose y,z distinct with y+z=x. As 0 not in A, neither equals x. The corresponding three-term signed relation forces s_y+s_z=s_x, so c0=0 by additivity of delta. Thus S lies in the image of delta; it cannot generate G because |im delta|<=q<M. This rules out the profile.

## 4. Involution matching for a cyclic nontrivial 2-primary quotient

Here Q has unique nonzero involution z, and b>=4. Any two disjoint signed representations of z using at most two terms each are impossible. Their lifts x,y satisfy pi(x)=pi(y)=z; (R_b) applied to their sum and difference yields x+y=x-y=0. Hence 2x=0, contradicting x outside T=G[2]. The same argument applies when one representation has only one term.

Distinct antipodal directions of S give distinct antipodal orbits in Q: if pi(s)=-pi(t) for non-antipodal s,t, a singleton sign flip makes an involution collision, violating the inherited all-order paired exclusion. This also covers a paired s, since then -s already lies in S. Therefore the signed envelope E=A union (-A) has size m+u except for a possible singleton mapping to z, in which case its size is m+u-1. No term maps to 0.

Consider the two-element cosets of <z> in Q, indexed by R=Q/<z>. If a non-self-opposite coset r contains both positions of E, its opposite coset -r also does, and these two double cosets come from two distinct antipodal directions. Taking one actual term from each of those directions gives a signed two-term representation of z (choose signs giving the two positions and subtract). Two different pairs {r,-r} of double cosets involve disjoint actual directions, contradicting the preceding matching obstruction. There are thus at most two double cosets of this non-self-opposite kind.

The quotient R has at most one nonzero self-opposite position, so it contributes at most one additional double coset. The origin coset has no element 0 in E, and has z only if z in A. If z not in A, count at most q/2-1 occupied cosets and at most three extra positions, giving |E|<=q/2+2. If z in A, its one-term representation forbids every two-term representation from the non-self-opposite double-coset pairs, so |E|<=q/2+1. Accounting for the possible singleton gives in both cases
    m+u<=q/2+2.
For the typed rows this applies exactly when a>1 and c=1. The proof does not assume the odd part is cyclic.

## 5. Exact replay and remaining frontier

Compile and run A100's [RankTwoRefinement100.cpp](../sims/RankTwoRefinement100.cpp) as documented in its manuscript; it prints 433 six-integer rows (m,M,u,b,a,c), 53 with u=0 (already closed by A100). Pipe stdout through [ShortSection94.py](../sims/ShortSection94.py):
    ./refine100 | python3 ShortSection94.py > residual94.tsv

The integer-only gates in order of application exclude 89 by dense difference extension, 74 by robust two-sum cover, 22 by prime restricted-sum cover, and 48 by signed involution matching: 233 of 380 asymmetric profiles, leaving 147. Locally replayed the A100 refinement logic (a reconstructed minimal equivalent of the two C++ sources, with identical asserted row counts), then the new Python verifier; all assertions pass. The new verifier is directly compatible with the unmodified upstream C++ program. All surviving rows have b>=8 and c=1. They are necessary parameter rows, not examples. The next frontier is robust composite-quotient short-sum coverage or a stronger matching bound. Independent review, exact upstream replay by a nonauthor, Lean formalization, and scoped external priority remain open. No original-solution count change.
