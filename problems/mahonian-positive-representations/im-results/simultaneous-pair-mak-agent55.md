# Complete simultaneous anchored-adjacent-pair MAK domain (Agent55)

Issue [#4169](https://github.com/FlareZ123/sniper/issues/4169), 2026-12-09. Author-level theorem and exact reproducible census, awaiting independent review. This is a new exhaustive restricted-domain result, not a new original-problem count or a claim that the individual laws below were previously unknown.

## Statement

Let M be MAK, and use the exact narrow raw columns P,S,T,E,LA,LB,RA,RB,EP and length-three lexicographic pattern order from [A104's joint-affine parameterization](joint-affine-mak-agent104.md) and [A7's shell theorem](mak-extreme-shells-agent7.md). Thus LB counts a first-endpoint singleton with a later adjacent pair, and RB counts an earlier adjacent pair with a last-endpoint singleton. Consider all signed **real** functions F=M+H on n>=4 where H is spanned by P,S,T,LB,RB,EP (arbitrary contiguous triples, both freely adjacent anchored-pair tables and endpoint pair). Contiguous shorter terms are absorbed by the same span. Neither of the two anchor-adjacent-singleton tables LA,RA nor the doubly anchored free-middle table E is included. This is a 23-dimensional domain, containing both endpoints' freely adjacent pair corrections simultaneously, not just a one-sided rotation domain.

**Theorem.** Exactly 13 distinct long Mahonian functions belong to this domain: M, four left laws and their score-reversed mates at q=48, and two left laws and their score-reversed mates at q=288, where q=1440 lim E H_n^2/n^2. Every one has a nonnegative integral pattern expression of length <=4. Independently assigned Mahonian values at orders <=3 may be incorporated by the standard positive exact-length/padding construction. This theorem uses the all-order distribution assumption in its necessary moment and extreme-slope gates; no S4/S5/S6-alone cutoff is asserted. The thirteen laws were already among established all-order laws: the exhaustive two-sided domain classification is the new conclusion.

## 1. Primitive macro sublattice and unconditional cap

Write x in Z^32 for A14's mean-zero integral coordinates (integrality follows from the S4/S5 unimodular evaluation lattice). Let G=Delta^2 A(7), b=Delta^2 b(7) in the A7 exact variance data. The six equations used are x^T Q_i x+2 b_i^T x=0, with Q_i=A(4),A(5),A(6),A(7),A(8)-A(7),G. The corresponding b_i are defined by the same operations. A14/A7 show q=x^T G x is a nonnegative multiple of 24. With E_pv the pivot-coordinate embedding and K an integral basis of ker G, every x in the stated real domain has the form E_pv Y z+K k; Y is the following primitive rank-four embedding into the 15-dimensional macro lattice (zero-based indexing):
    
    y=(0,0,z0,z0,z1,0,0,0,z2,z3,0,0,0,0,-3*z0-z1-z2-z3).

Here z is integral since its coordinates are entries 2,4,8,9 of y. Conversely each such macro coordinate admits a representative in the domain, and the domain contains the entire 17-dimensional mean-zero macro kernel. Proof by exact rank: take the indicated raw columns in the evaluation matrix for S4 and S5 (indices 0..17,30..35,42..49). RREF gives rank 23; impose the two independent sum-zero constraints on each order to obtain rank 21. Map this span through the full narrow mean-zero coordinate matrix, apply the macro projection (the first 15 nonzero rows of the RREF of G), and take its primitive column basis; its pivot rows are 2,4,8,9, and the result is Y above. The matrix Z=[E_pv Y | K] has rank 21, as does its concatenation with the reconstructed restricted span. The all-order literal bridge is the existing narrow evaluation injectivity theorem, not an interpolation assumption. The restricted quadratic form is

    Y^T G15 Y =
    [[48,36,36,36],[36,32,32,32],[36,32,40,28],[36,32,28,64]].

Here is a tighter rational certificate for this domain. Put D=10000000 and lambda=(353300,-871002,-259477,1969617,-2220164,11785094). Define
     
    P=Z^T (sum_i lambda_i Q_i - D G) Z,
    c=Z^T sum_i lambda_i b_i.

Exact rational LDL^T has strictly positive diagonal. By the six necessary variance equations, for v=(z,k),

    D q + (v+P^(-1)c)^T P (v+P^(-1)c) = c^T P^(-1)c.

The exact checker verifies c^T P^(-1)c/D < 1488 (approximately 1486.345). Hence q<=1464. All arithmetic in the certificate is rational; the coefficients were found by exploratory numerical optimization but only the exact inequality and LDL positivity are used. No assumption about a bound on the signed real input coefficients is needed.

## 2. Exhaustive restricted census

Use the exact A7 macro-null 19-parameter representation H0 and S4 group-shift join, with the same leading third-cumulant equation and the two forced homogeneous extreme slopes. Their necessity follows from the full Mahonian hypothesis, including existence of both extreme scores at every order. Restrict its inputs to the primitive rank-four macro lattice, rather than enumerating a small initial interval of the original rank-15 ellipsoid. Exact LDL recursion lists every integer z with q<=1464 and q=0 mod24. For every y=Yz, the A7 rearrangement inequalities constrain alpha,beta; the two min slopes force T123,T321, and the leading cubic tests their sum. The exact S4/S5/S6 join and leading variance equality then leave the following counts (all orders are literal, not a fit to sample moments).

| Stage | Count |
|---|---:|
| Integral macro directions, q multiple24 | 4961 |
| Leading cubic congruence and S4 rearrangement support | 2919 |
| Directions with at least one pair passing both extreme slopes and cubic | 1845 |
| Such alpha,beta pairs | 6403 |
| S4 group-A entries inspected | 2330054 |
| Exact S4 joins | 5994726 |
| Nonempty S5 shift groups | 4725741 |
| S5 exact plus mean and leading variance | 43 |
| S6 exact | 13 |

Largest q among directions sent to the exact join is 1440. No surviving q other than 0 (1), 48 (8), 288 (4). These counts were reproduced locally with exact integer code. The [driver](../sims/mak_pair_domain_agent55.py) regenerates the data from A7/A14's exact overlap engines, checks the restricted span and rational cap, writes the restricted direction list, compiles A7's exact join, and compares all survivors against the explicit formula signatures below on S4/S5. It does not rerun the previous 15-dimensional initial-shell search. All candidates also passed S7 locally as a diagnostic only.

## 3. All-order identification and positive output

The four q=48 left laws are M plus, respectively,

    LB213-LB312, LB231-LB312, LB213-LB132, LB231-LB132.

These are precisely the four free-adjacent-pair members of A17's single-left all-order classification (IDs 11,9,3,2 in A14's identification table). Their distributions and positive length<=4 are established by that classification, also used in [A14's minimum shell proof](zero-macro-mak-agent14.md). The four mates are F*(w)=binom(n,2)-F(reverse(w)); the narrow domain is invariant under this operation because M(w)+M(reverse(w))=binom(n,2), by the outer-pair rule. Positivity of the mates is also supplied by A14's minimum-shell certificates.

For the other two left laws put w=a v, m=|v|, t=#letters of v below a, I=[first(v)<a], J=[last(v)<a], h=number of maximal high (>a) runs in v. Write Q'=32-1+13-2+1-32, where no dash between two positions requires adjacency. The two laws are

    FA = Q' + [prefix ascent] + LB123 + 2 LB213,
    FB = Q' + [prefix ascent] + LB123 + LB213 + LB231.

All terms are explicitly nonnegative integral length<=3. Indeed the adjacent ascent/descend straddling comparison telescopes for each later singleton, yielding (31-2)-(13-2)=t-des(w); consequently Q'=M-t. This exhibits membership in the domain, since t is a sum of anchored pair counts, and those pair counts equal a boundary indicator plus a sum of LB adjacent-pair incidences on v (or equivalently by the raw span reduction). Explicitly t=I+sum_{i=1}^{m-1}[v_(i+1)<a]. Also M(a v)=M(v)+D_H+t I, where D_H is the number of descents with bottom above a. If A_H denotes the high-high ascents, then A_H+D_H=m-t-h; the low-to-high and high-to-low adjacent transition counts are h-1+I and h-1+J. Substitution gives
    
    FA(a v)=M(v)+m-2t+h-1+(t+1)I,
    FB(a v)=M(v)+m-2t+h-1+t I+J.

In [A32's one-sided theorem](one-sided-rotation-census-agent32.md), rows 8,9 are proved Mahonian at every order with literal formulas

    G8(a v)=M(v)+2t+1-h-(t+1)J,
    G9(a v)=M(v)+2t+1-h-I-tJ.

By suffix reversal, M(v)+M(reverse v)=binom(m,2); t and h remain unchanged while I,J interchange. Thus FA(w)=binom(n,2)-G8(a reverse(v)) and FB(w)=binom(n,2)-G9(a reverse(v)). The transform of words is bijective, and the inversion histogram is palindromic. This proves their full distributions, not merely through a finite order. Their mates are Mahonian by full reversal and score complement. Literal S4/S5 signatures identify these four with the existing A32 certificate rows 14,15,0,1 (set equality); all four have positive length<=3 certificates in the packet BoundaryOneSided32.txt, whose pointwise validity is established by A32's literal equality bridge. The local positive checks for FA,FB on all S4 through S9 also passed.

The thirteen signatures are pairwise distinct and exhaust the necessary census. The existing all-order analytic proofs of each signature and positive certificates supply sufficiency. Arbitrary Mahonian assignments at orders 1,2,3 are independent: replace each positive term with its extension to flagged length four for long inputs, then add nonnegative exact-length short-word terms, as in the existing positive-padding theorem.

**Remaining scope:** adding the E table increases the domain to rank 26 (seven macro dimensions); adding LA or RA gives further cases. The full rank-34 narrow space and general Q31–33 remain open. No new distinct source problem has been solved. Independent review and external priority are pending.
