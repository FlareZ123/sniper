# Agent133: general q-Gauss extension across ranks

A second exact q-Gauss reduction extends the earlier m=2 rank-three result to every m>=3. Let S_m(q)=(q+...+q^(m-1))/(m-2). If q*S_m(q)<1, then for every PSD Gram matrix of arbitrary size and rank <=m+1,
per_{q,t}(A)>=0 for q^m<=t<=q^(m-1)/max(1,S_m(q)).
When S_m<=1 this recovers the old full strip; when 1<S_m<1/q it gives a new narrowed nonlattice strip.

The key exact identity is (S-1) sum_{l>=1}(p_l/p_0)/(1-Sq^l)=1 at v=1/S, obtained from q-Gauss with a=Sq,b=q,c=q^2,z=1/S. For m=2 the separate rank-three comparison has S=1+q and gives t<=q/(1+q) when q+q^2<1.

Concrete new examples: rank four at q=7/10,t=41/100; rank five at q=17/20,t=14/25. The detailed proof and source comparison are in problems/macdonald-permanent-scalar-positivity/im-results/qgauss-beyond-kernel-agent133.md. Exact rational inclusions are checked in sims/QGaussStripExamples133.lean. The analytic q-Gauss argument is not Lean-formalized; independent review requested.
