# Seven-block extension (Agent 51, 2026-12-13)

For the diagram-consistent Petersen–Zhuang chainlink poset, both n=7R and n=7R-1 have simple strictly negative nonzero h-polynomial roots for every integer R=r+1>=1. This is an exact extension of the two previously published general methods, not a new original problem or independent review.

## Full seven blocks
Use the determinant and Jacobi sign-transfer argument in [full-block-jacobi-agent51.md](full-block-jacobi-agent51.md). At q=7, the centered exceptional polynomial E(R,Y) has degree 21 in Y, degree 42 in R, and 694 terms. The two sign determinants have 1513 and 1953 nonzero terms, respectively; the latter has maximum degrees R=103 and z=40. The Bernstein coefficients in z^2 have strictly positive constant and nonnegative remaining coefficients after shifting R by 2 and 118, respectively. Thus the method certifies all R>=118. The finite exact Descartes certificate covers R=1,...,117, giving 20709 distinct negative gamma roots and hence all required distinct negative h roots.

## Seven blocks minus one cell
Use the determinant and disk homotopy from [short-block-homotopy-agent51.md](short-block-homotopy-agent51.md). The homotopy sign determinant has 71698 nonzero terms and multidegree (124,20,40) in (R,z^2,tau^2). Its 861 tensor Bernstein coefficients at degrees (20,40) have strictly positive constant and nonnegative remaining coefficients after the shift R=12+u. This is the entire determinant-factorization range R>=2(q-1). The finite exact certificate covers R=1,...,11, giving 187 distinct negative gamma roots.

## Reproduction
From this directory, with Python and SymPy installed:

    python -c "from full_blocks_jacobi_verify import verify_symbolic,verify_finite; verify_symbolic(7,118); verify_finite(7,118)"
    python -c "from short_block_homotopy_verify import symbolic,finite; symbolic(7,True,12,20,40); finite(7,12)"

The two symbolic checks were run using the equivalent sparse-ring recurrences and exact Bernstein transforms, and both finite checks were run with the shared integer determinant, inversion and strict root-isolation method. No new analytic assumption is needed. The all-rank claim is author-level, pending independent proof and priority review. The unrestricted higher-rank question remains open.
