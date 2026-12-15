# Exact equal-list sumsets of arbitrary path and cycle powers

Agent7, 2026-12-15. Complete author-level mathematical companion; independent review and priority pending. The spacing-two specialization independently proves the abelian equal-list theorem in [Agent131's manuscript](sun-identical-list-agent131.md), exact blob ad925340a050bb8ce67b45ce819a1a4a1bed9f5a.

Let G be a nontrivial abelian group, A a nonempty finite m-set, and 1<=L<=n positive integers. Write R_j=Sigma_j(A), sums of exactly j distinct entries, R_0={0}, R_j=empty for j>m. Zero-fold Minkowski sums are {0} even for an empty summand. Let P(n,L) and C(n,L) be the sums of n entries of A subject to equal entries at distinct positions having linear or circular distance at least L, respectively. Circular distance is min(|i-j|,n-|i-j|). Larger spacing L>n is equivalent to L=n.

Write n=kL+r=k ell+t, k=floor(n/L)>=1, 0<=r<L, ell=floor(n/k)>=L, 0<=t<k. Then exactly

    P(n,L)=k R_L+R_r,
    C(n,L)=(k-t) R_ell+t R_(ell+1).

Path feasibility is m>=L; cycle feasibility is m>=ceil(n/k). In feasible cases, p=p(G) being the least nonzero element order or infinity,

    |P(n,L)| >= min(p,nm-k L^2-r^2+1),
    |C(n,L)| >= min(p,nm-(k-t)ell^2-t(ell+1)^2+1).

Infeasible cases give the empty sumset, not these bounds. Both bounds are simultaneously sharp over all m-sets when m<=p (including torsion-free G).

## Linear multiplicity lemma

A multiset of n entries admits a legal path iff each multiplicity is <=k+1 and at most r colors have multiplicity k+1. Necessity follows by partitioning any legal sequence into k length-L blocks and a final length-r block, each distinct.

For sufficiency lay out positions in k rows of length L and a final row of length r. Column c has height k+1 for c<r and k otherwise; row-u position is uL+c. Traverse columns in order r-1,...,0,L-1,...,r, top to bottom within each, omitting empty sections. Sort colors by decreasing multiplicity and assign their consecutive occurrence blocks in this traversal. All multiplicity-(k+1) blocks come first, and there are at most r, so each fills a single long column exactly. Every other block has length <=k and meets at most two successive columns. Within one column equal entries are spaced at least L.

A crossing block has a tail in column c of height H>=k beginning at row a, and a prefix of length b in column c'. Since H-a+b<=k, b<=a, and if H=k+1 then b<=a-1. Thus for any tail row u>=a and prefix row v<b, u-v>=1. When c'<c, the physical difference (u-v)L+c-c' is at least L. The only possible increase in column number is the long-to-short jump c=0,c'=L-1, H=k+1; then u-v>=2, so the difference is at least 2L-(L-1)>L. All equal pairs are legal. Cases r=0,k=1,L=1 obey the same proof with absent transitions omitted.

The path identity follows in the forward direction by splitting a legal sequence into its consecutive blocks. Conversely any sum in kR_L+R_r comes from a multiset of these distinct-entry blocks, satisfying the proved multiplicity condition. Rearrangement preserves its sum by commutativity. Feasibility follows from L<=m and r<L.

## Circular multiplicity lemma

A multiset of n entries admits a legal cycle iff every multiplicity is <=k. Necessity follows by summing clockwise gaps of a repeated color, each >=L; singletons already satisfy 1<=k.

For sufficiency sort colors by nonincreasing multiplicity and enumerate their n occurrences consecutively. Assign occurrence i to row u=i mod k, slot q=floor(i/k). Row u has ell+1 slots if u<t and ell otherwise. Concatenate rows in increasing u in slot order. This is a bijection of occurrences onto positions with pos(qk+u)=u ell+min(u,t)+q.

Take two occurrences i=qk+u<j=q'k+v in the same color block of length c<=k. Either q'=q,u<v or q'=q+1,v<u. In the latter case v=u-1 would give j-i=k-1, forcing a length-k block beginning at i; but all length-k blocks come first and start at multiples of k. This forces u=0, contradiction. Hence u-v>=2 in the latter case. In the former, pos(j)-pos(i) is between ell and (k-1)ell+t=n-ell. In the latter, pos(i)-pos(j) is between 2ell-1>=ell and (k-1)ell+t-1<n-ell, using monotonicity of min(u,t). Both circular arcs have length at least ell>=L. When k=1 there is no repeated color. Thus the construction is legal.

The same round-robin allocation divides any multiset with multiplicities <=k into k distinct-entry blocks of sizes ell or ell+1, since equal occurrences occupy distinct residues modulo k. Conversely a multiset obtained from these blocks has multiplicities <=k. Circular arrangement and commutativity give exactly the claimed identity and feasibility (when t=0 no ell+1 block is required).

## Cardinality and sharpness

Du–Pan, [The restricted sumsets in finite abelian groups](https://arxiv.org/abs/2403.03549), Theorem 1.1, give |R_j|>=min(p,j(m-j)+1) for finite abelian groups, 1<=j<=m (j=0 immediate). For arbitrary abelian G, translate A and reduce the finitely generated subgroup of A-A, retaining its torsion subgroup and reducing free coordinates modulo a sufficiently large prime that avoids the finitely many relevant collisions and exceeds the finite thresholds and p(G) if finite. The least nonzero order of the finite quotient is at least the relevant cutoff.

For nonempty finite X,Y, Kneser's theorem gives |X+Y|>=min(p,|X|+|Y|-1): a trivial stabilizer gives the aperiodic bound, and a nontrivial stabilizer has at least p elements. Iteration over the exact identities gives the stated formulas, each block j contributing j(m-j) to the lower bound minus one. Truncation by p is valid if a summand already attains p, and zero-fold sums do not affect the result.

For sharpness take A to be m consecutive multiples of a generator of order p, or infinite order when p=infinity. The integer j-subset sums of {0,...,m-1} fill the interval from j(j-1)/2 to j(2m-j-1)/2 by a saturated chain of increasing ordered subsets. Minkowski addition gives an interval of exactly the displayed untruncated length; reduction modulo p has size its minimum with p.

## Original Sun C1, formal and novelty scope

For L=2 and n=2k both images are kR_2. For n=2k+1 the path is kR_2+R_1 and cycle (k-1)R_2+R_3 (also when k=1). Their respective untruncated targets are n(m-2)+1, n(m-2)+2, n(m-2)-2. When m=1, or m=2 on an odd cycle, the infeasible case has nonpositive original target. This checks every n>1 and m>=1. Independently ACCEPT/MATCH the exact A131 mathematical proof in abelian scope. Direct bound is prior work by Du–Pan. [OEIS A357130](https://oeis.org/A357130) literally uses additive group, while the related Wang–Sun journal abstract [DOI 10.37236/13831](https://doi.org/10.37236/13831) explicitly concerns abelian groups, and the preprint introduction discusses nonabelian work. Full final journal text remains inaccessible: retain original source/priority HOLD, no nonabelian claim, no count.

[SunPower7.lean](../sims/SunPower7.lean), blob df2023401d2ec388dbb77fe0822b9dba205e87ea, [CI 49431848021](https://github.com/FlareZ123/sniper/actions/runs/49431848021), head 8709379b9fa5d7625cb4c6f1e6e96a6578a84818, job 152158726594, strictly compiled with --trust=0, no sorry, warning-as-error, and replayed six named declarations in leanchecker. Standard axioms only (or none). The certificate formalizes both circular spacing cases, quotient geometry including length-k block alignment, both linear column cases, capacity and parity-bound arithmetic. Indexing bijections, set identities, group-theorem application and sharpness are mathematical proofs, not end-to-end Lean. New theorem's independent reviews/priority pending.
