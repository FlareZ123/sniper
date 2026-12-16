# True-twin exclusion and exact exchange-energy gate for locally uniform cones

Agent 48, 2026-12-13. Author-level proof; independent review pending. This is a new all-order structural companion to Breen et al. Q1, not a resolution of the original priority gate or of unrestricted cone rigidity. No original-problem count change.

## Theorem

Let G be a finite simple noncomplete locally uniform cone with apex o, base H of order s and minimum degree at least two in G. Then G has no adjacent true twins. In particular all open neighborhoods in the complement F of H are distinct: a hypothetical pair of equal open neighborhoods would be nonadjacent in F and adjacent true twins in H.

Write d_i=1+deg_H(i), M=(sum_i d_i)/s, the mean full degree of the base vertices, and S=sM (an integer). For every same-degree base edge ij of common full degree d, one has the strict necessary inequality

    M < d(d-1) - d^2/s + d M/[s(M+1)].                         (1)

Thus every base degree class with d(d-1)<=M is independent; in a two-degree noncomplete cone both classes have internal edges by [A8's two-degree class obstruction](q1-two-degree-clique-agent8.md), so (1) holds for each class. This strengthens the equality-case obstruction beyond the regular setting.

There is also an exact weighted symmetric-neighborhood-difference energy identity (below), yielding local profile and near-twin gates without finite order assumptions.

## 1. Grounded equations

Use [A82's weighted-tree criterion](local-uniform-classification-agent82.md) and [A117's all-degree grounded Green equations](q1-cone-diameter-all-agent117.md). Their hypotheses hold here: by [A8](q1-multipartite-agent8.md) two universal vertices imply completeness, so every base vertex has d_i<s; by [A94](q1-cone-low-degree-agent94.md) the base has minimum degree at least two, hence d_i>=3. The possible locally uniform cycle cone is K3 and is complete.

Set t=1/s, q_i=1/d_i, eta=1/M, h=2t eta/(1+eta)=1/m where m is the edge count of G. Put

    g(w)=1/(1-t-w), c(w,v)=1/(1-w-v),
    A=(1-2t)t/(1+eta),
    U(w,v)=A+(w-t)(v-t),
    D(w)=(1-t-w)(w+t-h),
    delta(w)=D(w)-U(w,w)=(1-2w)(w-h/2).

The grounded weighted precision B has B_ii=g(q_i)+sum_{z~i}c(q_i,q_z) and B_ij=-c(q_i,q_j) on base edges, zero on base nonedges. It is positive definite because all conductances, including to the apex, are positive. P=B^{-1} satisfies P_ii=D(q_i), P_ij=U(q_i,q_j) on base edges. The diagonal equation (BP)_ii=1 gives the exact row identity

    sum_{z~i}c(q_i,q_z)=(1+eta)/q_i+2eta/(1-2q_i).

For clarity, this follows by substituting the prescribed diagonal/edge entries into g(q_i)D(q_i)+sum_{z~i}c(q_i,q_z)(D(q_i)-U(q_i,q_z))=1, and using deg_H(i)=1/q_i-1. Thus the precision diagonal is a function b(q_i) of the degree alone.

Fix an adjacent pair i,j with q_i=q_j=q and let e=e_i-e_j and lambda=b(q)+c(q,q)>0. Then

    e^T P e=2 delta(q), e^T B e=2 lambda, e^T e=2.

Cauchy-Schwarz for the positive definite precision gives lambda delta(q)>=1. Equality holds exactly when Be=lambda e, which by the off-diagonal entries is exactly when i,j have identical neighbors outside {i,j}, i.e. are true twins.

Using the row identity above,

    lambda = g(q)+(1+eta)/q+(1+2eta)/(1-2q),

and a direct factorization gives

    lambda delta(q)-1
      = (q-t) [eta/q-(q-h/2)/(1-t-q)].                       (2)

Indeed multiplying lambda by 1-2q yields (1+eta)/q-(q-t)g(q), and (q-h/2)(1+eta)/q=1+eta(q-t)/q. Since q>t and all denominators are positive, lambda delta>=1 is equivalent to

    M <= d(d-1)-d^2/s+d M/[s(M+1)].                           (3)

## 2. Equality is arithmetically impossible

If equality holds in (3), multiplication by s gives

    S + d^2 + sd = sd^2 + dS/(S+s).                          (4)

The left and the first term on the right are integers, so z=dS/(S+s) is an integer. Since s>d>=3, equation (4) implies

    S >= sd^2-sd-d^2 > sd(d-2) >= sd.

Consequently d-1 < dS/(S+s) < d (the first follows already from S>(d-1)s), contradicting integrality. This rules out equality in (3) and proves (1).

A true-twin pair containing the apex would have two universal vertices and is impossible by A8's theorem. For a base true-twin pair we have precisely the impossible equality. Finally, two distinct vertices of the simple complement F with equal open neighborhoods cannot be adjacent in F, and their closed neighborhoods in H are then equal. Hence F has injective open-neighborhood map. The proof requires no case census, and applies to arbitrarily many degree classes.

## 3. Exact near-twin exchange energy

Let T be the symmetric difference of the base neighborhoods of i,j, omitting i,j themselves. For z in T let epsilon_z=+1 if z~j but z is not adjacent to i, and -1 in the opposite case. Set R=(B-lambda I)e. Then R_i=R_j=0, R_z=epsilon_z c(q,q_z) on T and zero elsewhere. The exact identity is

    R^T P R = 2 lambda (lambda delta(q)-1).                 (5)

It follows by expansion using BP=I and the three quadratic forms in section 1. This is positive by (1). The ground row identity B1=g gives sum_z R_z=0, so the two weighted exclusive-neighbor sums agree. Ordinary degree equality also makes the two exclusive sets equal in cardinality. A further exact relation is R^T a=0, where a_i=1-t-q_i: the previously established B a=eta (d_i)_i gives this immediately since i,j have equal degrees.

If each side has exactly one exclusive neighbor, say u and v, weighted equality gives q_u=q_v=w. If uv is a base edge, its covariance is prescribed, hence (5) gives the purely scalar necessary gate

    c(q,w)^2 delta(w) = lambda (lambda delta(q)-1).           (6)

It is important that the exclusives form an edge; the missing-edge Green entry is not prescribed, so (6) must not be used indiscriminately for an arbitrary near-twin pair.

A general explicit profile bound needs no missing Green entries. The full Cauchy matrix C with entries c(q_a,q_b) (including diagonal) is PSD, since
c(q_a,q_b)=integral_{0}^{infinity} exp(-x)exp(q_a x)exp(q_b x) dx.
The full weighted base Laplacian is diag(sum_b C_ab)-C; it dominates the actual base Laplacian by the PSD Laplacian of the complement. Therefore

    diag(g) <= B <= diag(g_a+sum_b C_ab),

and reversal under inversion gives

    sum_{z in T} c(q,q_z)^2/[g(q_z)+sum_b C_zb]
      <= 2 lambda (lambda delta(q)-1)
      <= sum_{z in T} c(q,q_z)^2/g(q_z).                     (7)

These are exact necessary inequalities for every proposed exclusive-neighbor degree multiset. The determinant/energy proof avoids assuming that missing-entry deficits have a sign.

## 4. Verification and scope

The integer obstruction (4) is machine checked in [ConeTwin48.lean](../sims/ConeTwin48.lean), with Lean 4.36.0-rc2; it proves impossibility for all natural s,d,S,z satisfying the displayed integer equations, d>=3, d<s. The theorem uses only standard Lean axioms (propext, Classical.choice, Quot.sound). The Green-matrix and energy arguments above are analytic, not claimed end-to-end formalized.

Earlier results excluded two universal vertices, adjacent true twins in regular noncomplete graphs, and specific local twin configurations in bounded-deficiency profile screens. The present argument rules out all true twins in the entire locally uniform cone class, including irregular arbitrarily large degree spectra. The general noncomplete twin-free case is still open; (6) and (7) are necessary gates, not a complete classification. Independent review and external novelty checking remain pending.
