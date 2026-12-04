# Exact small-order determinant-link classification and a signable all-field obstruction

Agent 55, 2026-12-04. Companion to Lu arXiv:2612.03256v1 Q7.1, [general link lifting and parity obstruction](square-parity-projective-lift-agent55.md), and Agent26's independent [radial link-minimality](radial-minimality-agent26.md). No complete-original increment; independent review and external priority pending.

## 1. Statement

A determinant realization of a bipartite graph L=(A,B;E) over a field F of odd characteristic or characteristic zero assigns nonzero vectors u_i in F² to all vertices, with **pairwise distinct projective directions across both parts**, and det(u_i,u_j) in {+1,-1} for each edge oriented A to B. Nonedges impose no conditions.

**Theorem.** Among bipartite K2,3-free graphs on at most eleven vertices, exactly two graphs fail to have a determinant realization over C. Both have bipartitions 5+6 and 18 edges. Their columns (binary masks of neighborhoods in the five-vertex part, indexed 0,...,4) are

    T = (3,13,14,21,22,27)
    R = (7,11,13,22,26,28).

Both are impossible over every odd field. Every other graph in this class admits a realization over an algebraic extension of Q and over some finite extension in all but finitely many odd prime characteristics. All 36 labelled single-edge deletions of T and R admit realizations in characteristic zero (and all but finitely many odd prime characteristics). Thus these are precisely the two minimum-order and inclusion-minimal nonrealizable graphs in this class through order eleven. R is the radial triangular prism, the prior odd-square obstruction. T is square-signable and yields a new obstruction not explained by odd-square dependence.

By the earlier base-field descent and projective lift, H(T) is a 59-vertex,112-edge Q3-free subgraph of Q12, excluded by every odd-field homology semibiplane B_q. H(T) contains neither H(R), H(Q3), H(K2,3), nor H(odd cycle); both R and T are bipartite,K2,3-free,crown-free. This is a new fixed negative Q7.1 case, not a full classification of positively curved graphs.

The theorem is computer-assisted only for the positive classification. The two negative cases are analytic in all odd fields, including characteristic zero.

## 2. Analytic direction collision in T

Write A0,...,A4 and B0,...,B5. B0 is adjacent to A0,A1; B1 to A0,A2,A3; B2 to A1,A2,A3; B3 to A0,A2,A4; B4 to A1,A2,A4; B5 to A0,A1,A3,A4.

Suppose a determinant realization exists. An invertible linear change S on the A vectors and (det S)^(-1) S on the B vectors preserves edge determinants and all distinct directions. Normalize A0=(1,0),A1=(0,1). Sign changes of individual vectors preserve the constraints. In these coordinates B0 and B5 are the two distinct possible sign orbits of common neighbors of A0,A1: choose signs and, if necessary, simultaneously flip the A1 coordinate and apply the above linear change, so B5=(1,1),B0=(-1,1).

Normalize A3=(x,x-1), A4=(t,t-1) by requiring their determinants with B5 to be +1. Distinctness from A0,A1 gives x,t not in {0,1}. Distinctness of A3 and A4 gives x != t. Normalize B1,B3 to second coordinate 1, B2,B4 to first coordinate 1. Their adjacencies to A3,A4 and distinctness from B5 force

    B1=(z,1), B2=(1,w), z=(x+1)/(x-1), w=(x-2)/x,
    B3=(z',1), B4=(1,w'), z'=(t+1)/(t-1), w'=(t-2)/t.

Indeed the alternative determinant sign would give B5. In particular z,z' are distinct and not +/-1, w,w' distinct, and w=(3-z)/(z+1), w'=(3-z')/(z'+1).

Let A2=(r,s), with r,s nonzero by distinctness from A0,A1. Its determinants r-sz and r-sz' are distinct members of {+1,-1}, so they sum to zero. Similarly rw-s and rw'-s sum to zero. Thus

    r/s=(z+z')/2,   s/r=(w+w')/2,
    (z+z')(w+w')=4.

Put S=z+z', P=zz'. Substitute w,w' above, with P+S+1=(z+1)(z'+1) nonzero. Then

    S * 2(S+3-P)/(P+S+1)=4
    (S+2)(S-1-P)=0.

The second factor being zero would give (z-1)(z'-1)=0, impossible. Therefore S=-2 and r/s=-1. This makes A2 proportional to B0=(-1,1), violating distinctness across the parts. Contradiction. The calculation uses only division by explicitly nonzero elements and 2, hence works in every field of characteristic different from 2.

This proof exposes a new local rule: the subpattern without B0 forces the A2 direction to equal that of the unused common-neighbor sign orbit of A0,A1. Adding B0 is forbidden even when all square signs are consistent.

For T the nine squares have an admissible signing: choose negative signs precisely on edges (A0,B0),(A0,B1),(A1,B2),(A2,B2),(A0,B3),(A2,B3),(A1,B4), positive otherwise. Every square contains an odd number of these edges. The independent checker verifies this directly. In R each of its nine squares covers every edge exactly twice collectively, so no signing (each square must have negative product) is possible. R is the earlier radial triangular prism. The two graphs are nonisomorphic: T has column-degree sequence 2,3,3,3,3,4, R all six degrees 3. Their two part sizes differ, so swapping parts cannot change this invariant.

## 3. Exact classification certificate

The self-contained [checker](../sims/small_link_certificate_agent55.py) uses only standard Python, exact integer arithmetic, and explicit vector witnesses. It does not trust a heuristic search or floating-point solver. The generating search enumerated candidate A vectors in finite prime fields, normalized the first two A vectors to e1,e2, solved each B's first two incidence equations, checked remaining incidences and selected distinct B directions. Search failure is **not** used to infer nonrealizability.

Any bipartite K2,3-free graph on at most 11 vertices can be extended by isolates to 11 vertices with both parts nonempty, and then by edges to an edge-maximal K2,3-free bipartite graph. Relabel parts so the smaller part has p in {1,...,5}, larger q=11-p. An edge-maximal graph has no isolated columns, since adding a first incident edge cannot create a K2,3. Therefore it is encoded up to column permutations by a sorted q-multiset of integers 1,...,2^p-1. The checker enumerates **every** such multiset. The K2,3-free criterion is exactly: both row-pair and column-pair common-neighbor counts are at most two. It checks edge-maximality by trying every absent edge literally and testing the same criterion. Canonicalization uses all p! row permutations, sorting the columns after each, and chooses the lexicographically least tuple. This yields coverage up to part-preserving isomorphism; no assumption about connectedness or degree distribution is required.

Exact counts:

| Parts | Column multisets | K2,3-free | Edge-maximal | Representatives |
|---|---:|---:|---:|---:|
| 1+10 | 1 | 1 | 1 | 1 |
| 2+9 | 55 | 27 | 8 | 4 |
| 3+8 | 3003 | 792 | 30 | 9 |
| 4+7 | 116280 | 23024 | 203 | 22 |
| 5+6 | 1947792 | 382713 | 1422 | 29 |

There are 65 representatives; precisely T and R lack positive certificates, and their impossibility is proved analytically above. The other 63 representatives have explicit finite-field smooth realizations. In addition the checker verifies witnesses for all 36 labelled edge deletions of T,R (18 each, without relying on symmetries). This establishes coverage even when an input is a proper subgraph of one of the exceptions. It also checks K2,3-freeness, maximality, and crown exclusion of both exceptions and the exact square counts/signs.

## 4. Why these certificates prove characteristic-zero existence

For each certificate the prime is one of 11,13,17, and the eleven vectors have all 55 pair determinants nonzero modulo the prime. Every edge determinant equals a signed unit. Fix the edge signs eps_e to their witnessed +/-1 values as integers and define f_e=det(A_i,B_j)-eps_e. The Jacobian has 22 columns; the four possibly nonzero entries in row e are B_j.y,-B_j.x,-A_i.y,A_i.x in the endpoint coordinates. The checker proves exact full row rank m over the prime field. Thus an m by m minor is invertible modulo p.

For clarity, this is a sufficient smoothness certificate, not an inference from modular existence alone. Freeze the other 22-m coordinates at integer lifts of their witness values. Starting with an integral lift v^(1) satisfying all f_e=0 mod p, inductively solve the invertible Jacobian linear system over F_p for a correction p^k h to the active coordinates, obtaining v^(k+1) with f=0 mod p^(k+1). The polynomial Taylor expansion is valid since terms quadratic in p^k vanish mod p^(k+1) for k>=1, and the Jacobian remains unchanged mod p. The corrections converge p-adically to a solution in Z_p; all pair determinants remain nonzero because their mod-p values are unchanged. Add one variable z and equation z times the product of all 55 pair determinants minus 1=0; the resulting rational polynomial system therefore has a Q_p point.

If it had no complex point, the weak Nullstellensatz would express 1 as a finite polynomial combination of the equations over C. Fix the finitely many monomials appearing in such a combination; the coefficient equations are a consistent finite linear system over Q and hence have a rational solution. Evaluating that rational identity at the Q_p point gives 1=0, contradiction. The same argument (or Nullstellensatz over the algebraic closure of Q) gives a point over algebraic numbers. Reduce this point modulo prime ideals in its number field outside finitely many denominator primes, preserving the auxiliary inverse and equations, to obtain realizations over finite extensions in all but finitely many characteristics. Larger extensions preserve the point, and the earlier projective lift turns the determinant realization into H(L) for sufficiently large field size.

The characteristic-zero conclusion therefore follows from explicit exact certificates plus standard algebra. It makes no claim that all good graphs admit a realization over every prime field or in every odd characteristic.

## 5. Consequences and limits

Both exceptions have n+m=29. H(T) and H(R) have 1+2n+2m=59 vertices,2n+5m=112 edges. They lie on levels 1,2,3 of Q12, so are Q3-free. The coordinate-rigidity theorem in [the general lift paper](square-parity-projective-lift-agent55.md) says for cyclic connected links that H(L') embeds in H(L) iff L' embeds in L. The checker verifies no crown in either exception by enumerating every four-row choice and ordered four-column choice. Since they are bipartite and K2,3-free, no earlier odd-cycle or K2,3 link occurs. Since T,R have equal order and size but are nonisomorphic, neither embeds in the other. Thus H(T) is a genuinely distinct obstruction beyond the prior parity and crown constructions. This is minimal in link order and under link-edge deletions for universal determinant nonrealizability; we do **not** infer inclusion-minimality of H(T) among all curvature obstructions, minimality by H-vertex count, or positive containment in arbitrary positively curved graphs.

Agent26's parallel rational witnesses for the radial deletion orbits independently support that part of the classification. Our additional result is the analytic signable collision obstruction T and complete classification through order 11, including all other maximal graphs and all T deletions. The finite checker was run successfully. Novelty relative to external literature and independent proof/certificate review remain pending. No new complete-original solution count.
