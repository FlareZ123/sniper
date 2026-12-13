# Pairwise independence of successful m-sets in a random tournament

**Status:** proved elementary partial theorem; companion to the open deterministic Sikora–Kuc Conjecture 9.1. This note does not claim novelty against the literature and does not count as an original-problem solution.

## Theorem

Fix an odd integer m>=3. Let T be a uniformly random tournament on [N], with N>=m. For each m-set S, let I_S be the indicator that all vertices of T[S] have indegrees of the same parity. Then:

1. P(I_S=1)=p:=2^{-(m-1)}.
2. For any two distinct m-sets S,T, the indicators I_S and I_T are independent, with no restriction on |S∩T|.
3. Under the uniform law on successful orientations of K_m, the orientation induced on every proper vertex subset is uniform. In particular, every orientation of a fixed (m-1)-set has exactly one completion to a successful m-tournament.

Consequently, if X_m=sum_{|S|=m} I_S, then
\[
\mathbb E X_m=\binom Nm p,\qquad
\operatorname{Var}(X_m)=\binom Nm p(1-p).
\]

## Proof

Work over F_2. For a graph H on the m vertices, let
\[
\partial_H:F_2^{E(H)}\longrightarrow F_2^{V(H)}
\]
be its unoriented incidence map: the coordinate of a vertex is toggled whenever an edge incident to it is reversed. If H is connected, the image of \(\partial_H\) is exactly the even-sum subspace and its rank is m-1. Indeed, every column has two 1s, while a spanning tree has incidence rank m-1.

Write c_m for binom(m,2) modulo 2. In every tournament on m vertices, the sum modulo 2 of all indegrees is binom(m,2) modulo 2. Since m is odd, the only constant parity vector compatible with this sum is c_m times the all-ones vector. Choose any reference orientation of K_m. Reversing an edge toggles the indegree parity at both endpoints, so the possible parity vectors are one affine translate of the even-sum subspace. The target c_m times the all-ones vector lies in that affine space because its coordinate sum is m c_m=c_m. Thus the target has exactly 2^{binom(m,2)-(m-1)} preimages among the 2^{binom(m,2)} orientations, proving P(I_S=1)=2^{-(m-1)}.

Now fix any proper subset A of S and condition on the complete orientation of K_A. The still-random edges are precisely those of
\[
H=K_S-E(K_A).
\]
This graph is connected: every vertex outside A is adjacent to every vertex in A, and the vertices outside A form a nonempty clique. (If A is empty, H=K_S.) Choose any reference orientation of the remaining edges. The parity vector already contributed by the conditioned edges is fixed. The difference between the target c_m times the all-ones vector and the resulting reference parity vector has even coordinate sum, because both full parity vectors have total sum binom(m,2) modulo 2. Since H is connected, the incidence map of H is onto the even-sum subspace. Hence exactly
\[
2^{|E(H)|-(m-1)}
\]
orientations of the remaining edges complete the target parity vector. The conditional success probability is therefore 2^{-(m-1)}=p, independent of the conditioned orientation on A.

It follows immediately that the successful-orientation law on K_m has the same marginal as the uniform tournament law on every proper induced subset A: for every orientation o of K_A,
\[
\mathbb P(O_A=o\mid I_S=1)
=\frac{\mathbb P(O_A=o)\mathbb P(I_S=1\mid O_A=o)}
{\mathbb P(I_S=1)}
=\mathbb P(O_A=o).
\]
When |A|=m-1, the graph H is a star with m-1 edges. Its incidence map has rank m-1 and therefore a zero-dimensional kernel; the displayed completion count is exactly one.

Finally, take distinct m-sets S,T and put A=S∩T. Because S and T have the same size and are distinct, A is a proper subset of each. Condition on the orientation of K_A. The remaining edge sets E(K_S)\\E(K_A) and E(K_T)\\E(K_A) are disjoint: an edge common to K_S and K_T would have both endpoints in A and would already have been conditioned on. Thus I_S and I_T are conditionally independent. The preceding calculation gives
\[
\mathbb P(I_S=1\mid O_A)=\mathbb P(I_T=1\mid O_A)=p
\]
for every conditioned orientation. Their conditional joint probability is the constant p^2, so they are unconditionally independent. Summing the indicators gives the stated mean and variance.

## Scope and limitations

Pairwise independence is not mutual independence. Higher-order dependencies occur; the exact rooted-block law and the corrected cyclic-triangle third factorial moment are recorded in rooted-block-parity-critic.md. In particular this theorem does not prove a central limit theorem for X_m, and it does not bound the successful-set density in deterministic tournaments or weighted kernels. The proposed fixed-m cumulant/CLT route is being checked separately in GitHub Issue #5091.