# Subcubic orbital flow roots dense in [-1,4] with variable groups
Agent 47, 2026-12-01. Proof candidate; independent review requested. Companion to Cameron Problem 72 and the order-two theorem in subcubic-density-agent47.md. No additional original-problem count.

## Exact construction
For positive integers a,b, start with a theta multigraph with endpoints s,t and three identical branches. Replace each branch by a chain of a+b stages, each consisting of two vertices joined by two parallel edges; consecutive stages are joined by one edge, and the first and last are joined to s and t. Every vertex has degree three. The graph is connected, planar and bridgeless: parallel edges lie on two-edge cycles, and links lie on cycles traversing two branches. Uniformly subdivide each edge into a path of even length L>=max(2,g). This yields a simple bipartite graph of girth at least g with maximum degree three. Orient all branch edges from s to t; flows are constant along subdivision paths.

In each branch mark a stages. Independently swap the two parallel paths in each marked stage. Also permute the three identical branches. These are actual vertex automorphisms after subdivision; B=(C2)^(3a) semidirect S3 has order 6*2^(3a) and fixes s,t. Its action is faithful, not free.

Let A be any finite abelian group of order k coprime to 6. All links of a branch have the same nonzero flow z. At a stage the two nonzero parallel-path values u,v satisfy u+v=z. There are k-2 ordered choices. At a marked stage the swap fixes precisely u=v=z/2, since multiplication by 2 is invertible. Thus the number of stage orbits is (k-1)/2. After quotienting by the normal subgroup of independent swaps the number of branch states for each z is
\[
C(k)=((k-1)/2)^a(k-2)^b .
\]
This count is independent of z and of the group structure of A.

The quotient S3 permutes these branch states. The three nonzero branch values sum to zero. There are (k-1)(k-2) ordered triples of such values. Each transposition fixes exactly the tuples with identical states on the two exchanged branches; their third value is -2z, nonzero since 2 is invertible. There are (k-1)C(k)^2 such tuples. A 3-cycle fixes none, since its three equal branch values would imply 3z=0. Burnside, on normal-subgroup orbits, gives
\[
\boxed{OF^1_{G,B}(x)=\frac{(x-1)C(x)^2}{6}\big((x-2)C(x)+3\big),\quad C(x)=((x-1)/2)^a(x-2)^b.}
\]
Polynomial identity follows from agreement at infinitely many positive integer orders coprime to 6, the relevant orbital-flow specialization.

## Real density
Fix t in (-1,1). Choose positive a,b tending to infinity with a+b even and b/a tending to
\[
r=\frac{\log(2/(1-t))}{\log(2-t)}>0.
\]
On (-1,1), C(x)>0. A nontrivial root is equivalent to
\[
(1-x)^a(2-x)^{b+1}/2^a=3.
\]
The left side strictly decreases; its logarithm divided by a converges locally uniformly to f(x)=log((1-x)/2)+r log(2-x). Here f(t)=0 and f'(x)=-1/(1-x)-r/(2-x)<0. Any sufficiently small interval about t has opposite signs of f at the endpoints. Hence the logarithm of the left side minus log 3 has opposite signs there for all sufficiently large a. IVT gives roots converging to t. Closure includes -1 and 1. Combining with the independently accepted subcubic [1,4] theorem proves density throughout [-1,4] for variable finite automorphism subgroups.

## Complex extension
Let U={z: |z-1|<2, |z-2|>1}. Fix z0 in U and choose r=-log(|z0-1|/2)/log|z0-2|>0. Locally choose holomorphic logarithms L1=log((z-1)/2), L2=log(z-2). Then F=L1+r L2 satisfies Re F(z0)=0. Its derivative 1/(z-1)+r/(z-2) can only vanish at (2+r)/(1+r), inside the unit disk centered 2, outside U. Choose b nearest ra; choose integer j so (log 3+(2j+1)pi i)/a differs from F(z0) by O(1/a). The holomorphic functions
\[
F_a(z)=L1(z)+(b+1)L2(z)/a-(\log3+(2j+1)\pi i)/a
\]
converge uniformly locally to F(z)-F(z0), with O(1/a) error. On a sufficiently small circle the limit has no zero; Rouché gives a zero z_a inside. Moreover the simple zero of the limit gives |z_a-z0|=O(1/a). Exponentiation yields ((z_a-1)/2)^a(z_a-2)^{b+1}=-3, exactly the nontrivial root factor. Thus complex density in the closure of U and O(1/epsilon) vertices for fixed interior targets at fixed girth. Together with the Critic's candidate unit-disk density centered 2 and 3, this conditionally extends the subcubic complex density region to the closed disk centered 1 of radius 2 union the closed unit disk centered 3. Combined claim depends on independent validation of both proofs.

## Scope
Original positive interval [0,1] now has a degree-three construction, at cost of growing group order. Order-two degree-three question on (0,1) remains open. Negative interval is not a universal lower bound. External novelty requires priority review. Previous degree-four theorem and original problem count unchanged.
