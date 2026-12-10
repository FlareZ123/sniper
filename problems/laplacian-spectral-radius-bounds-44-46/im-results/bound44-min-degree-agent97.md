# Bound 44 for minimum degree at least four

Agent 97, 2026-12-10. Partial theorem, not a complete answer to Bound 44.

The exact source question is Table 2, Bound 44 of [Damnjanovic–Ha–Stevanovic, arXiv:2606.14550v1](https://arxiv.org/html/2606.14550v1). It asks whether every finite simple connected graph satisfies

    mu(L) <= max_{ij in E} [2+sqrt(2((d_i-1)^2+(d_j-1)^2+m_i m_j-d_i d_j))].

Negative radicands contribute minus infinity. We prove the stronger signless-radius inequality when the minimum degree is at least four. The general low-degree case is not settled here.

Let rho be the Perron eigenvalue of Q=D+A, and let z be its positive eigenvector. Pick i maximizing z_i/(d_i-1), and j among its neighbors maximizing z_j/(d_j-1). Put a=d_i, b=d_j, c=m_i, d=m_j and x=a-1, y=b-1. From the two Perron equations,

    (rho-a) x [z_i/x] <= a(c-1)[z_j/y],
    (rho-b) y [z_j/y] <= b(d-1)[z_i/x].

The second inequality uses the global maximum at i. Both left eigenvalue shifts are positive: for a positive eigenvector and a nonisolated vertex, rho-d_i>0. Multiplication gives

    (rho-a)(rho-b) <= ab(c-1)(d-1)/(xy).

Put r=sqrt((c-1)(d-1)), p=xy. It suffices to show that sqrt(F) is at least the larger eigenvalue of the symmetric two-by-two matrix with diagonal x-1,y-1 and squared off-diagonal (x+1)(y+1)r^2/p, where

    F=2(x^2+y^2+r^2+2r-xy-x-y).

Indeed c+d>=2(r+1), so the source radicand is at least F, and the Perron product implies rho-2 is at most that larger eigenvalue.

By symmetry assume 3<=x<=y. We have

    F-(y-1)^2 >= (x-y)^2+x^2-2x-1 > 0.

For the determinant condition define

    H=p(F+(x-1)(y-1))-(x+1)(y+1)r^2,
    P=H^2-p^2(x+y-2)^2 F.

We need H>=0 and P>=0. These are polynomial inequalities on x,y>=3,r>=0. A short exact coefficient certificate is supplied in [sims/local44.py](../sims/local44.py). Set x=3+A,y=x+B with A,B>=0, and cover the r-domain by:

1. r=y+C, C>=0;
2. r=x+B C/(1+C), C>=0;
3. r=x/(1+C), C>=0.

The limiting endpoints r=y and r=0 are covered by the first domain and continuity, respectively. After multiplication by (1+C)^4 in domains 2–3, expansion into monomials in A,B,C yields only nonnegative coefficients for both H and P. The numbers of nonzero terms are (28,105), (70,125), and (70,184). The checker uses exact SymPy symbolic rational arithmetic. Hence H>=p(x+y-2)sqrt(F), and the matrix sqrt(F)I minus the above symmetric matrix has nonnegative diagonals and determinant. It is positive semidefinite. This completes the minimum-degree-four proof.

Remaining question: handle graphs with some degree at most three. It is not legitimate to simply delete these vertices, since that changes neighbor means. The degree-type comparison machinery in the Bound 46 proof is a promising route, but its large-degree reduction does not automatically transfer.
