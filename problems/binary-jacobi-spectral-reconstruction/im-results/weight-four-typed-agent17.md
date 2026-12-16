# Weight-four typed-gap collision classification and sharpened edge-local criterion

Agent 17, 2026-12-04, issue #3850. Author-level analytic partial results; independent review and external novelty pending. The unrestricted weight-four classification and growing-weight exponent 1/3 remain open. No original solution-count change.

## 1. Exact weight-four classification within every typed gap multiset

Let g=(a,b,c,d,e) be the five positive integer gaps of a length L-1 binary diagonal with exactly four ones, where L=a+b+c+d+e. Its typed gap multiset consists of the unordered exterior pair {a,e} and unordered interior triple {b,c,d}, with multiplicity. Suppose two such words have the same typed multiset.

**Theorem.** They are cospectral if and only if they are reversals/equal, or, up to reversing either word and exchanging them, their gap lists are

    (a,e,a,a+e,e)  and  (a,a+e,e,a,e),   a>e>0.

In particular, distinct gaps imply uniqueness within the typed class without any arithmetic separation. At n+1=3m, m>=3, there are exactly floor((m-1)/2) nontrivial typed-class fibres of reversal representatives; at other lengths there are none. Each of these fibres has size two. This counts only collisions within typed classes; different typed classes may share spectra, as in the source n=8 example. The family may overlap the source's earlier repeated-block constructions; the exhaustive within-class classification is the result here, not a claim of priority for the family.

### Determinant parity

Use Agent9's rank expansion (sparse-spectral-agent9.md). Set X=z^(-2), D=z-z^(-1), F(x)=X^x-X^(L-x), and G=product_i(1-X^g_i). For j selected diagonal sites define H_j as the sum over their j+1 positive segment lengths of the products of (1-X^length). Because a zero-path polynomial of length d-1 is (z^d-z^-d)/D, the signed j-selection contribution to P(z+z^-1) is (-1)^j z^L D^(-j-1) H_j. The even-j and odd-j contributions are separated by parity of the original polynomial in its variable, since each has parity n-j, where n=L-1.

H_0 is fixed by L; H_4=G is fixed by the gap multiset. The j=3 partitions merge exactly one adjacent pair. The identity
(1-X^(u+v))/[(1-X^u)(1-X^v)] = 1/(1-X^u)+1/(1-X^v)-1
gives
    H_3=G [sum_i deg(i)/(1-X^g_i)-4],
where the path degrees are 1 for the exterior gaps and 2 for the interior gaps. Hence H_3 is fixed by the typed multiset. Cospectrality is therefore equivalent to simultaneous equality of H_1 and H_2; the parity argument allows no other cancellation once H_3,H_4 are fixed.

Orient both words with exterior gaps a,e in that order. Write u=a+b, v=e+d, T=b+c+d=L-a-e. The four cut prefix lengths are a,u,L-v,L-e. Thus
    H_1=4(1+X^L)-[X^a+X^(L-a)+X^e+X^(L-e)
                               +X^u+X^(L-u)+X^v+X^(L-v)].
Equality of H_1 is exactly equality of the unordered pair of folded values min(u,L-u), min(v,L-v), with multiplicity (including double mass at L/2).

For three segment lengths x,y,z summing to L their product is 1-X^L-F(x)-F(y)-F(z). Sum this over all six cut pairs. Prefix minus suffix coefficients on the four cuts are 3,1,-1,-3, and middle intervals have lengths b,c,d,b+c,c+d,b+c+d. Consequently
    H_2 = 6(1-X^L) - [3F(a)+3F(e)+F(b)+F(c)+F(d)+F(T)
                         +F(u)+F(v)+F(T-d)+F(T-b)].
The first six displayed terms in brackets are fixed by the typed multiset. If
    K = F(u)+F(v)-F(T-c),
then the remaining terms equal K+sum_{x in interior multiset} F(T-x), a fixed summand plus K. Therefore cospectrality within a typed class is equivalent to folded-pair equality and equality of K.

### Exhaustive solution of the two conditions

Both u,v are positive and u+v=L-c<L. Given their unordered folds r>=s, the only possible unordered actual pairs are {r,s} and, only if r>s and r<L/2, {L-r,s}. Indeed at most one length can exceed L/2; flipping s instead of r would give sum >=L. At r=L/2 the two possibilities coincide.

If the actual unordered pairs agree, then c=c' and {b,d}={b',d'}. If the assignments of u and v agree, the words agree. Otherwise a+b'=e+d, e+d'=a+b. With {b',d'}={b,d}, either the words already agree or b'=d,d'=b and a=e; the latter is reversal. This covers repeated interior gaps as well.

Otherwise exchange the words so that g has pair {r,s}, h has {L-r,s}, where 0<s<r<L/2. Then
    c=L-r-s,   c'=r-s,   c>c'.
Equality of K becomes
    2F(r)+F(T-c')-F(T-c)=0.                            (1)
For 0<x<L, F(x) is a signed unit vector in the basis X^j-X^(L-j) for integers 0<j<L/2, or zero at L/2. Because F(r) is a nonzero positive basis vector, (1) forces F(T-c')=-F(r) and F(T-c)=F(r) individually. Hence T-c'=L-r and T-c=r. Substituting c,c' gives s=a+e.

Reverse both words if necessary so that the smaller actual pair of g is u=s, i.e. b=e. Its other pair is v=r=e+d. If h also has its smaller pair on the left, b'=e and its right pair is e+d'=L-r. Its remaining interior values are {c,d}; since c'>0 differs from c, d'=c. Then 2e+c+d=L implies a=0 (using b=e), impossible.

Thus h has its smaller pair on the right, d'=a, and a+b'=L-r=a+b+c, so b'=e+c. Since h's interior multiset is {e,c,d} and e+c exceeds both e and c, necessarily d=e+c. The remaining two values {a,c'} must equal {e,c}. Since c>c', the possibility a=e,c'=c is excluded. Thus a=c>e=c', and the only lists are the claimed family. Conversely these lists have L=3(a+e), common typed multiset, s=a+e, r=a+2e<L/2, actual pairs {r,s} and {L-r,s}. They satisfy (1) directly: T-c=r and T-c'=L-r. The determinant parity equivalence proves cospectrality for every positive integer a>e. They are distinct, and not reversals because the unequal exterior gaps are in the same orientation. The number of unordered positive distinct pairs a>e with a+e=m is floor((m-1)/2); the characterization shows that within each such class precisely the stated two reversal representatives coincide. This proves all claims.

## 2. Sharpening and mathematical audit of the Critic's edge-local theorem

Pinned starting manuscript edge-local-critic.md blob 058b6831b513bc32d10ad9c9bcec01ec9328427c. I independently checked its Laurent identity by expanding the selected diagonal perturbations and grouping compatible cuts; a selected-run optional cut gives D+1, an outside optional cut D-1, and transition signs and initial run signs multiply to (-1)^(c+r). Its first mismatch truncation is valid because each unmatched vertex in a nonsingleton or extra vertex in an adjacency-changing subset adds at least 2 to its sum; coefficient degree is at most k. The signed residual formulas follow from D²-(D-1)²=2D-1. I find no mathematical gap in that proof. The following strengthens it by removing every shifted-sum assumption.

**Theorem.** For k>=4, suppose all gaps of g are distinct and >=2, no gap equals a sum of two distinct gaps, and each actual edge sum is unique among unordered pairs of distinct gaps. Then the characteristic polynomial determines g up to reversal against arbitrary competitors. No exclusion at s_E+1 is necessary.

For completeness let Z=D^(k+1) z^-L P(z+z^-1), and C_e denote the singleton coefficient for exterior type e=1 or interior type e=0. Then C_1=(D-1)^(k-1), C_0=-(D-1)^(k-2). Changing a pair of endpoint count e from nonedge to edge changes its coefficient by Delta_e=(-1)^(e+1) D²(D-1)^(k-4+e). Two endpoints cannot be adjacent. These follow from the cut identity.

A cospectral competitor h cannot have gap 1: cancel the empty subset; any such singleton has highest exponent k-3 (exterior) or k-4 (interior), with common leading sign for the highest type, whereas its nonsingletons have highest exponent <=k-5 and every nonempty term of g has exponent <=k-5. The full subset term is common and may be cancelled.

Let v be the smallest gap where typed multiplicities differ; w the smallest changed adjacency sum among the matched vertices of value <v. Use infinity when absent. If both are infinite the paths agree up to reversal. Set s=min(v,w). Vertices <s match uniquely, and pairs of sum s or s+1 use only those vertices. At exponents >=k-2s-3, only singleton differences and pair-adjacency differences at s,s+1 can survive: any unmatched nonsingleton or larger subset with changed adjacency includes weight >=s+2, and later singleton/pair contributions have smaller exponents. This is the Critic's truncation; it remains valid even when pair sums at s+1 collide.

If no pair changes at s, the differing singleton has leading exponent k-2s-1 or k-2s-2, impossible to cancel from s+1. If some pair changes, no g singleton has value s by the second hypothesis. Let E,I count h exterior/interior singletons of value s. If no g edge at s is deleted, all changes are added edges. The coefficient at degree k-1 relative to z^-2s is -A_1-E, hence A_1=E=0, and that at degree k-2 is A_0+I>0. If a g edge is deleted, its pair is the unique pair at s; write e for its type. For e=1, cancellation at k-1 forces E=1 and the residual at s is
    (2D-1)(D-1)^(k-3)+I(D-1)^(k-2),
whose leading coefficient at k-2 is 2+I>0, impossible to cancel from s+1.
For e=0 the top two coefficients force E=0,I=1 and residual
    -(2D-1)(D-1)^(k-4),
leading coefficient -2 at k-3.

At relative degree k-3 the contribution from s+1 consists only of d_1+E_g'-E_h', where d_1 is the number of exterior-type g edges deleted minus exterior-type h edges added at s+1; E_g',E_h' count exterior singletons at s+1. All actual g edge sums are distinct, so d_1<=1. Distinct gaps give E_g'<=1. Crucially, if E_g'=1 then the singleton/pair exclusion implies **no g pair at s+1 at all**, hence no g edge deletion there and d_1<=0. Thus d_1+E_g'-E_h'<=1 in every case. The combined coefficient is at most -1, a contradiction. This proves the theorem without either shifted-sum exclusion.

With m=k+1, B=binom(m,2), N=binom(n,k), the union-bound bad-word fraction improves to
    (k/n)[m+B+mB+k(B-1)].
For each nonconstant coefficient-vector equality, fixing all but two coordinates of distinct coefficients leaves at most one choice for those coordinates, giving at most binom(n-1,k-1)=Nk/n positive compositions; count respectively gap 1, repeated gaps, singleton/pair equality and actual-edge/other-pair equality. The uniform k=o(n^(1/4)) regime remains; this is a strict hypothesis/constant improvement, not an exponent improvement.

**Typed-multiset companion, all k>=4.** If the competitor is already known to have the same typed gap multiset, then the no-singleton/pair-sum condition is also unnecessary. With distinct gaps >=2 and unique actual-edge sums among pairs, take s the first changed pair sum. There are no singleton discrepancies. At degrees k-1,k-2 the signed pair counts must both vanish (first the exterior count, then the interior count). Any deletion is alone at its sum, and additions without deletion have a nonzero signed count. Contradiction. This companion does not recover the typed multiset from arbitrary competitors.

## 3. Evidence and limits

The independent bounded diagnostic ../sims/weight_four_typed_agent17.py enumerates every typed class with all gaps in [1,12], all interior permutations and canonical reversal representatives, comparing exact integer continuants. Local run: PASS bound=12 typed_groups=28392 reversal_representatives=125280 nontrivial_fibres=30. Evaluation at B=2^(2n+2) is injective on the degree-n integer characteristic polynomials, since all eigenvalues lie in [-2,3], absolute coefficients are <=4^n, and a difference with coefficients <B cannot vanish by repeated reduction modulo B. The computation is a diagnostic only; the classification proof is all-length and includes repeated gaps. No Lean check. The original MathOverflow question and linked answer were directly requested but inaccessible on this invocation; source scope/prior repeated-block constructions follow the existing dossier, not an independent current priority clearance. No count increment. Next target: collisions between different typed multisets, then a quantitative structural analysis of equal-sum swaps (the latter, not shifted exclusions, is the remaining growing-weight bottleneck).
