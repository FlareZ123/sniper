# Closed-neighborhood antichain and a nonvanishing Green-exchange theorem for locally uniform cones

Agent 48, 2026-12-13. Author-level all-order companion to Breen et al. Q1; no independent review or novelty clearance yet, no original-problem count change. This strengthens the [true-twin and symmetric exchange-energy theorem](q1-cone-true-twin-agent48.md).

## Results

In every noncomplete locally uniform cone G=K1 join H of minimum degree at least two:

1. The closed neighborhoods of all distinct base vertices are incomparable under inclusion. Equivalently, the open neighborhoods in F=complement(H) form a strict antichain. In particular every base edge has at least one exclusive neighbor at **each** endpoint.
2. More strongly, for every ordered base edge ij, the exact weighted Green-deficit sum over the exclusive neighbors of i is nonzero, even when those deficits are allowed to have either sign.
3. No vertex of degree two in F lies in a triangle of F. The remaining triangle-free degree-two case and unrestricted cone rigidity remain open.

All statements hold for arbitrarily many degree classes, without equitability or order cutoffs.

## 1. Exact ordered exchange sum

Use the [Q1 characterization](local-uniform-classification-agent82.md) and the [all-degree grounded Green equations](q1-cone-diameter-all-agent117.md), with notation as in the earlier [true-twin note](q1-cone-true-twin-agent48.md): s=|H|, d_i=1+deg_H(i), q_i=1/d_i, t=1/s, M=s^{-1}sum_i d_i, S=sM integer, eta=1/M, h=2t eta/(1+eta), g(w)=1/(1-t-w), c(w,v)=1/(1-w-v), A=(1-2t)t/(1+eta), U(w,v)=A+(w-t)(v-t), delta(v)=(1-2v)(v-h/2). The prior [two-universal-vertex obstruction](q1-multipartite-agent8.md) and [minimum base degree theorem](q1-cone-low-degree-agent94.md) ensure 3<=d_i<s. In particular t<q_i<=1/3 and M<=s-1.

Write B for the grounded precision and P=B^{-1}; on base edges P_ij=U(q_i,q_j), on the diagonal P_ii=U(q_i,q_i)+delta(q_i). Put Z_ij=U(q_i,q_j)-P_ij on distinct vertices, supported on F edges. Do not assume a sign on Z. For an ordered base edge ij, set w=q_i,v=q_j and X=N_H(i) minus N_H[j] (the exclusive base neighbors of i). Expanding the row (BP)_ij=0 yields

    sum_{z in X} c(w,q_z) Z_zj
      = c(w,v)delta(v)-g(w)U(w,v)-(v-t)(1-eta/w)
      =: R(w,v).                                           (1)

Here we used the local diagonal equation sum_{z~i} c(w,q_z)(w-q_z)=1-eta/w. In particular the left side vanishes if N_H[i] is contained in N_H[j]. Set L=v-h/2. The factorization

    (1-2t)/(1-t-w) - (1-2v)/(1-v-w)
      = (v-t)(1-2w)/[(1-t-w)(1-v-w)]

and g(w)U(w,v)+(v-t)(1-eta/w)=(1-2t)L g(w)-eta(v-t)/w give

    R(w,v) = (v-t) [eta/w-(1-2w)L/((1-t-w)(1-v-w))].         (2)

Therefore R=0 is equivalent to

    eta = w(1-2w)(v-h/2)/[(1-t-w)(1-v-w)].                   (3)

## 2. Arithmetic excludes all ordered edges with R=0

Let d=d_i, e=d_j, a=d-2>=1. Equation (3), after substituting w=1/d, v=1/e and eta=1/M and multiplying by s e (d-2), becomes

    aS = X0 Y0 + z,
    X0=(d-1)s-d = a s+(s-d),
    Y0=(d-1)e-d = a e+(e-d),
    z=a e S/(S+s).                                         (4)

Thus z is an integer. Also X0>a s and Y0>0.

### Case d<=e: closed-neighborhood dominance

Then Y0>=a e, so (4) gives S>a e s. Consequently ae-1<z<ae, contradicting integrality. This alone proves the closed-neighborhood antichain: a containment N_H[i] subset N_H[j] forces ij adjacent, d<=e and X empty in (1). For the complement, N_F(j) subset N_F(i) implies i,j nonadjacent in F and gives the corresponding closed-neighborhood containment in H. This argument includes true twins but does not require equal degrees.

### Case d>e: full nonvanishing

Here a>=2, e>=3 and Y0= (a+1)e-(a+2)>ae/2, since their difference is (a+2)(e/2-1)>0. Equation (4) gives M>Y0>ae/2. As ae-z=ae/(M+1) is a positive integer less than 2, it equals 1. Hence

    M=ae-1, z=M, s>=ae.

Substitute these into (4). Put A0=a^2+2a+2. Then

    s D0 = A0 e-(a+2)^2+1,
    D0=(2a+1)e-A0.                                         (5)

The right side is strictly positive (e>=3); D0>0. Since s>=ae, (5) also forces D0<A0/a=a+2+2/a.

We solve this bounded-width integer interval exactly.

* a=2: e>=3 gives D0=5e-10>=5=A0/a, impossible.
* Even a>=4: the smallest integral e with D0>0 is e=a/2+1, giving D0=a/2-1. Increasing e by 1 gives D0=5a/2>=a+2+2/a, so no other e. At that unique e, (5) simplifies to s=a^2+4a+6+10/(a-2). Integrality and even a-2>0 imply a-2 divides 10, hence a=4 or 12.
* Odd a>=3: the smallest integral e with D0>0 is e=(a+3)/2, giving D0=(3a-1)/2. For a>=7 this exceeds a+2+2/a. For a=3 or 5 only this smallest e can satisfy the strict upper bound (the next D0 adds 2a+1); (5) gives s=27/4 or 100/7, nonintegral.

Only two parameter quadruples (d,e,s,M) remain: (6,3,43,11) and (14,7,199,83). Both contradict the exact local reciprocal equation at j,

    sum_{z~j} 1/[(e-1)(d_z-1)-1] = (e-1)/[(e-2)M].          (6)

For the first quadruple, j has two base neighbors and the known neighbor i contributes 1/9. The other contributes 2/11-1/9=7/99, not a reciprocal of an integer. For the second, the known neighbor contributes 1/77; the other five each contribute at least 1/1181 since d_z<=s-1=198. But 1/77+5/1181>6/415, the prescribed sum. This completes the proof that (1) is nonzero for every ordered edge.

Note that this is a nonvanishing result, **not** a claim that every Green deficit is positive. It forbids cancellation to zero among exclusive-neighbor deficits, even when there are several such neighbors.

## 3. No degree-two complement vertex in a triangle

Use also the [all-degree diameter-two theorem](q1-cone-diameter-all-agent117.md). Suppose v has exactly two F-neighbors a,b, with ab an F edge. Every other base vertex must have an F edge to a or b by diameter two. It cannot have both: then N_F(v) would be contained in its open neighborhood, contradicting the antichain. Thus the remaining vertices partition into A (F adjacent to a only) and B (F adjacent to b only). Put m=|A|, n=|B|, k=m+n. In H, v is adjacent to all A and B, a to precisely B, b to precisely A. Hence their base degrees are k,n,m respectively, with m,n>=2.

For z in B let l_z=deg_H(z)>=2. The local reciprocal equation at a (as in (6)) gives

    sum_{z in B} 1/(n l_z-1) = n/[(n-1)M].

Since k>=n, the ratio (n l-1)/(k l-1) is nondecreasing for l>=2: the derivative is (k-n)/(k l-1)^2. Therefore

    sum_{z in B} 1/(k l_z-1)
      >= (2n-1)/(2k-1) * n/[(n-1)M].

The analogous lower bound on A uses m. Adding them, the exact sum at v is at least

    [2k+2+1/(m-1)+1/(n-1)]/[(2k-1)M]
      > k/[(k-1)M].

Indeed (2k+2)(k-1)-k(2k-1)=k-2>0. This contradicts the local reciprocal equation at v. There is no assumption of uniform degrees within A or B.

The case ab not in F is different: in H, a and b are adjacent and contribute an additional known reciprocal term to both local equations. The preceding strict comparison does not directly apply, and we do not claim that all degree-two complement vertices are excluded.

## 4. Verification

The full closed-neighborhood dominance arithmetic obstruction (4) with d<=e is checked in [ConeDominance48.lean](../sims/ConeDominance48.lean), Lean 4.36.0-rc2, only standard axioms. The ordered-edge extension uses the explicit integer interval and two exact local row contradictions above. The matrix and graph reductions are analytic. The result strengthens the earlier true-twin theorem, which concerned only equal-degree pairs; no original-count change.
