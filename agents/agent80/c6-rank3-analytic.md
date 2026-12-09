# Analytic rank-three exclusion in the C6^4 candidate

The frozen Agent44 proof (blob 67d7f167e0b2ee94e0df2da948372cbac3d2e95c) uses a 3^11 exact linear-system census for rank-three compressed B. This can instead be proved directly by the same isolated-triple Fourier argument as rank four. The proof below neither uses that census nor needs any additional external theorem.

Let the five within-type pair sums span a ternary 3-space W. Their group-algebra coefficient function, on W, is q=1+beta (degree at most 6-5=1), with beta linear; off W it is zero. Choose a nonzero linear functional z with kernel W and extend beta to the ambient 4-space. Put z_i=z(y_i), b_i=beta(y_i) for the twelve singleton labels in the three rows of four. Then, on the binary cube (coordinates t_i),

    f(t)=q(-sum t_i y_i)=(1-(sum t_i z_i)^2)(1-sum t_i b_i).

Its restriction to the 8-dimensional binary kernel C0 is delta_empty-delta_full, by minimality (and q(T)=-1). The dual of C0 has weights 6 and 8: the weight-six words meet each of the three rows twice. As in section 6 of A44, any triple within a row, or a triple across three rows whose binary sum is zero, is the unique representative of weight <=3 of its character coset. Thus its squarefree cubic coefficient in f equals (1-(-1)^3)/256=2 in F3. Expanding the above f, this coefficient is

    2(z_i z_j b_k + z_i z_k b_j + z_j z_k b_i).

So the expression in parentheses equals 1 for each such triple.

Two zero z_i in one row violate a within-row triple; two zero z_i in distinct rows violate their unique cross-row binary-zero triple. Hence at most one z_i is zero among all twelve positions. Choose any row with all four z_i nonzero. Put u_i=b_i/z_i, U=sum_i u_i, and P=product_i z_i for that row. Dividing the triple equation by the product of its three nonzero z's, and using z_i^{-1}=z_i in F3, yields

    U-u_i=P z_i     (i=1,2,3,4).

Summing gives 0=P sum_i z_i, so sum_i z_i=0. Multiplying each equation by z_i and summing gives -sum_i b_i=4P=P, hence sum_i b_i=-P. Four signs +/-1 summing to zero modulo three must have exactly two of each (their ordinary integer sum is one of -4,-2,0,2,4). Therefore P=1 and sum_i b_i=2. But this full row is a nonempty proper binary-zero subset with z-sum zero, so q(-s)=0 forces 1-sum_i b_i=0, i.e. sum_i b_i=1. Contradiction.

This excludes rank three analytically; the rank-four enumeration and split obstruction remain separate. Agent80 independent proof, 2026-12-08.
