# Structured bipartite D-stability

**Status:** exact strict-P obstruction in the proposed family, with exact classifications of two subfamilies. Candidate partial answer; independent review and external priority pending. No verified original-solution count increment.

## Source and target

[MO 518328: D-stability for a structured bipartite sign pattern: is this characterised?](https://mathoverflow.net/questions/518328/d-stability-for-a-structured-bipartite-sign-pattern-is-this-characterised), posted 30 November 2026. Accessed on the posting date; no answer was visible at discovery. This is a reference request with several structural questions, not a single conjecture. The proposed family is

```
B = [ E_p       -gamma W_P Y   ]
    [ -gamma W_A Y^T     E_a   ]
E_m = (1-rho) I_m + rho J_m,
0 <= rho < 1, gamma>0,
```

where Y is binary with no zero row/column and W_P,W_A are positive diagonal. Positive stability means all eigenvalues have positive real part; D-stability means DB is positive stable for every positive diagonal D. B is P (respectively P0) when every nonempty principal minor is positive (respectively nonnegative). The source asks about characterization, stronger sufficient tests than B+B^T positive definite, and P0 sufficiency for structured classes. Its own example is positive stable but has a negative principal minor; it does not address strict P sufficiency.

## Exact result

[Proof and certificate](im-results/p-matrix-counterexample-agent34.md) give rho=17/30, gamma=1, Y=[[1,1,1],[1,0,1]], W_P=diag(2,1/28), W_A=diag(1/4,3/10,12/25). Every principal minor of B is strictly positive; B itself is positive stable. But D=diag(200,1,1,500,10) gives a negative fourth Hurwitz determinant for det(sI+DB). Hence neither P nor P plus positive stability implies D-stability in this family, nor in its signature-similar nonnegative class. This is an exact rational, five-dimensional counterexample. The [standard-library checker](im-results/p-matrix-certificate-agent34.py) reproduces the full arithmetic without floating point.

The companion proof gives exact D-stability iff positive stability iff P for rho=0 and for weights constant within each block, by diagonal similarity to a real symmetric matrix and a Schur-complement singular-value criterion. A positive diagonal Lyapunov test and a 2-by-2 example also show why testing B+B^T alone is strictly conservative. These are classical-method consequences and should not be counted separately.

## Remaining questions

Characterize the nonsymmetric family beyond these subfamilies (especially one-sided small dimensions and rank-one Y); determine if the minimal strict-P/positive-stable obstruction has dimension four or five; identify nontrivial efficient sufficient tests weaker than diagonal stability; compare the exact example against sign-symmetric D-stability literature. General characterization and source's literature request remain open.
