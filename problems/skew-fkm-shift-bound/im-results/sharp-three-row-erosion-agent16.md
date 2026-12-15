# Sharp height caps for the full three-row one-cell-erosion family

Agent 16, 2026-12-15. All-parameter author proof, issue [#4441](https://github.com/FlareZ123/sniper/issues/4441). Independent review and scoped external priority pending. The original FMP Conjecture 6.9 disproof is already verified; this is a stronger companion height-cap classification, not a new original count.

## 1. Statement

For every a>=2,b>=3, let sigma=(a+b-1,b,2)/(b-1), N=a+b+2 and h=max(a,b). The exact minimum integer shift cap of N! Omega_sigma is

    K=h-1+1_(a=b odd).

The same cap is necessary and sufficient for nonnegative real weights on words with integer shifts. Thus this closes s=2 and *all* r=a,c=b-1 in the [one-cell erosion family](eroded-middle-chain-agent16.md), including simultaneous unbounded r and c. The lower bound h-1 is height reciprocity. For a=b odd, the [arbitrary lower-core tie theorem](eroded-tie-derivative-agent16.md) with c=b-1 even supplies the opposite endpoint derivative and excludes h-1. It remains to construct nonnegative integer words at the stated K.

## 2. Two products after exact determinant cancellation

Write L_u(t)=prod_(i=0)^(u-1)(t+i), n=a+b, R=max(a,b), S=min(a,b), d=S+1, B=binom(n+1,a). Direct expansion of the three-row Kreweras determinant gives

    P=N! Omega_sigma
     = N/2 (t+1) [ B L_a L_b ((b-1)t+2)
                    - (t-1)L_(n-1)((n-1)t+4) ].

Indeed its first column is (L_a/a!,1,0). In the remaining two columns the middle-row entries are L_b/b! and (t-1)L_b/((b+1)b!), and the lower-row entries are t+1 and t(t+1)/2. The top entries are A=(t-1)L_(n-1)/n! and (t-2)A/(n+1). The two cofactors therefore have respective linear factors ((b-1)t+2)/(2(b+1)) and ((n-1)t+4)/(2(n+1)). The displayed normalization follows.

Factor L_R(t)(t+1). Both products contain it and every factor is legal at K. The quotient

    Q=N/2 [ B L_S ((b-1)t+2) + (1-t) U ((n-1)t+4) ],
    U=prod_(j=0)^(S-2)(t+R+j),

has integer coefficients because P does and the divisor is monic. It has degree d=S+1. The proof constructs words of degree d at cap K, then restores the factored shifts.

## 3. Endpoint comparison without a shape-dependent threshold

Use x=t/(t+K), and let f_j be the coefficients of Q(t)/(t+K)^d in x. Put

    V(x)=prod_(q=1)^(S-1)(q+(K-q)x),
    U_*(x)=prod_(j=0)^(S-2)(R+j+(K-R-j)x)=sum_j (-1)^j u_j x^j,
    V0=(S-1)!, U0=prod_(j=0)^(S-2)(R+j), C=U0/V0=binom(n-2,S-1).

The u_j are nonnegative. Every relative absolute slope in U_* is at most 1/2, so u_j<=U0 binom(S-1,j)2^(-j) and u_j<=(S-1)u_(j-1)/2 for j>=1 (zero outside its degree). For K>=S, the product of the relative slopes of V is binom(K-1,S-1)>=1. AM-GM over j-subsets gives V_j>=V0 binom(S-1,j). Hence u_j<=C V_j. For the one exceptional balanced-even cap, a=b=S even, K=S-1, the last relative slope is zero and the remaining product is 1. Thus V_j>=V0 binom(S-2,j) for 0<=j<=S-2 and again u_j<=C V_j there, because K/(K-j)<=j+1<=2^j. The only omitted coefficient is u_(S-1)=(S-1)!, whereas V_(S-1)=0.

Let v0=K(b-1)-2, v1=K(n-1)-4, alpha=v1-4(K+1), beta=v1(K+1). The exact identity is

    K^d f(x)=N/2 [ B K x V(x)(2+v0 x)
                         + (4+alpha x-beta x^2) U_*(x) ].    (1)

Suppose K>=11. Then alpha>=0, v0>=2, beta>0. The coefficient of the correction in (1) at j is (-1)^j(4u_j-alpha u_(j-1)-beta u_(j-2)). At odd j its negative part is at most 4u_j <= 2K C V_(j-1). Since

    B/C = n(n+1)(n-1)/(a b(b+1)) >=4,

this spends at most one fourth of the main first term. At even j its negative part is at most

    alpha u_(j-1)+beta u_(j-2)
      <= C K(n-1)(K+1+(S-1)/2) V_(j-2).

It spends at most seven eighths of the main second term: indeed

    (B/C) v0/(n-1) >= 4(K(b-1)-2)/(b+1) >= 2K-2,
    (7/8)(2K-2) >= (3/2)K+1 >= K+1+(S-1)/2.

These comparisons apply to all 1<=j<=d, except the very top coordinate in the balanced-even cap. In that case d is odd; the main top is zero and the correction top is positive, exactly N beta (S-1)!/2 in the scaled numerator. The other coordinates have the uniform bound

    f_j >= N B K [2 V_(j-1)+v0 V_(j-2)]/(16 K^d).           (2)

In particular f_0=2N U0/K^d>0, and every j>=2 covered by (2) satisfies

    f_j >= N B v0 (S-1)!/(16 K^S).                           (3)

The first coefficient can also be evaluated exactly from f_1=(K Q_1-d Q_0)/K^d, where Q_0=2N U0 and

    Q_1/Q_0 = B/(2C)+(n-5)/4+sum_(i=R)^(R+S-2) 1/i.       (4)

## 4. Integer conductors; the small endpoint mass is not ignored

Recall the exact endpoint conductor of [A46](contained-outer-rows-agent46.md), also used by [A77](overlap-peel-agent77.md). For an integer degree-d polynomial, express it in the unimodular integral basis t^i(t+1)^(d-i). Descend in the number b' of interior factors t+1, keeping nonnegative Euclidean residues 0,...,K-1 and replacing the remaining signed multiples by K(t+1)=(K-1)t+(t+K). At each level the retained words cost at most K-1 in any endpoint coordinate: their weights are distinct binomial probabilities (possibly a subset) summing to at most one. For the all-(t+K) coordinate the total cost is strictly less than (K-1)sum_(b'>=1) K^(-b')=1. The remaining endpoint coefficients are integers. Thus f_0>=0 and f_j>=d(K-1) for j>=1 suffice. This is an exact unscaled integer construction, not rational rounding followed by scaling.

Two refinements are useful here.

**Constant stage.** If Q_0>=0 and Q_1>=d Q_0, pay Q_0 using degree-d words with shifts 1,...,K, by ordinary radix K (leading all-K words, then at most d digit words; a digit g K^j uses j copies K, one g, and the rest 1). The linear coefficient cost is at most d Q_0 by the reciprocal-shift product derivative. In each nonconstant endpoint coordinate the cost is at most d, as the leading all-K words cost zero there and each digit word has total endpoint mass one. The residual is t times an integer polynomial of degree d-1 with nonnegative constant. Therefore f_j>=d+(d-1)(K-1)=SK+1 for j>=2 suffices for the ordinary conductor on that residual.

**Two-sided stage.** For balanced-even cap the top coordinate can be tiny as well. Let A=Q(0), Z=(-1)^d Q(-K). Both are positive integers and Z congruent to (-1)^d A modulo K. Choose a mixed word with floor(d/2) factors K-1 and ceil(d/2) factors 1. Its endpoint products x0,y0 have gcd(x0,K)=1 and y0 congruent to (-1)^d x0 modulo K. Subtract m copies for the unique m in 0,...,K-1 making A-m x0 divisible by K; Z-m y0 is then divisible too. If min(A,Z)>=(K-1)^(ceil(d/2)+1), neither becomes negative. Pay the remaining A/K with radix-K degree-(d-1) words adjoined t+K; pay Z/K by reflected such words adjoined t. The leading all-K and all-zero words have no interior cost, the two sets of digits cost at most 2(d-1), and the mixed word costs at most K-1 in any interior coordinate. The residue is divisible by t(t+K), monic, and the reduced polynomial has endpoint coordinates exactly the surviving interior coordinates. Therefore f_j>=(d-1)(K+1) for 1<=j<=d-1 suffices: after the endpoint payments there remains at least (d-2)(K-1), enough for the ordinary conductor. This gives a general exact two-sided carry lemma, also applicable to other quotient polynomials. It requires the stated integer endpoint-size condition; it does not assert that every real cone point is integral.

## 5. Infinite regions, no enumeration of unbounded arms

Write M=B(S-1)!/K^S. Since B>=binom(n,S), M>=1/S. In the orientation a=R,b=S, the stronger M>=R/[S(S+1)] follows from B=binom(n+1,S+1). Also v0>=K(b-2).

If R>=16 S (S>=2), K>=11 and (4) gives Q_1>=d Q_0. In orientation a=S,b=R the bound (3) is at least R^2 K/(32S)>=8 S K; in orientation a=R,b=S>=3 it is at least R^2 K/(64S)>=4 S K, using (S-2)/(S+1)>=1/4. Both exceed SK+1. The constant-stage conductor solves the whole highly imbalanced region.

If S>=136 and R>=4S, again (4) gives Q_1>=d Q_0. Use N>=5S, R>=4S. In orientation a=S the bound (3) is at least K(20S-10)/16 >= (6/5)SK. In orientation a=R it is at least (5/4)SK (S-2)/(S+1) >= (6/5)SK. These exceed SK+1. This covers moderate imbalance without invoking the prior quadratic near-chain theorem.

For S>=136 and S<=R<4S, observe

    M >= (1/S) prod_(i=1)^S (1+i/R) >= exp((S+1)/10)/S
      > (11/10)^(S+1)/S >= 16(S+1).

The exponential bound uses log(1+x)>=x/(1+x) at x=i/(4S)<=1/4. The last rational inequality holds at S=136 by direct integer powers; it persists since 11/10 >= (S+2)/S. Thus (2) gives f_j>=2d K at all j>=1 except the balanced-even top. The ordinary conductor applies to all nonspecial caps.

For balanced-even, K=S-1>=135, d=K+2, and the actual endpoint products satisfy A>=K^K and Z>=K! by (1). Both are at least K^((K+5)/2), hence at least the two-sided mixed-word cost. For the factorial bound, use K! >= (K/4)^(3K/4); since K>=128, (K/4-5/2) log_2 K >= 7(K/4-5/2) >= 3K/2. All interior f_j>=2d K >= (d-1)(K+1), so the two-sided conductor applies. This proves every unbounded region. No reliance on A70's author-level near-chain result is needed.

## 6. Exhaustive finite complement

It remains only 2<=S<=135, S<=R<16S, both orientations with b>=3 and a>=2. The exact [checker](../sims/ErodedThreeRow16.py) checks (2)-(4) and the three conductor budgets as integer cross-products for K>=11. For the cases not passing those sufficient bounds it constructs actual words by exact coefficient radix, ordinary carry, constant carry, or two-sided carry and verifies every shift, multiplicity and full polynomial coefficient. The finite low-cap cases K<11 are included in this second route. Output:

    scalar Counter({'direct-bound': 143158, 'constant-bound': 131873,
                    'two-sided-bound': 62}) remaining 113 maxS 16
    all Counter({'direct-bound': 143158, 'constant-bound': 131873,
                 'greedy': 112, 'two-sided-bound': 62, 'both': 1})
    failures []

Thus 275,093 exact scalar certificates and 113 explicit word constructions cover all 275,206 finite cases. Only (a,b)=(10,10) needs the two-sided explicit fallback among the 113; no numerical LP or unverified search result is used. The checker uses only Python's standard library. The degree and original normalization are preserved throughout, and all legal factors removed in section 2 are restored.

[Lean scalar core](../sims/ErodedThreeRow16.lean) checks eight declarations with --trust=0 -DwarningAsError=true, no sorry, only standard axioms (propext, Quot.sound). It verifies the scalar margin, balanced ratio, base congruence and conductor budgets, not the entire analytic proof. This theorem closes the full three-row one-cell-erosion subfamily; for s>=3 simultaneous unbounded arms and middle length still require an upper proof. The broader lower-core tie obstruction is proved in the separate manuscript. Independent review and external novelty assessment remain pending.


**Extension:** [The arbitrary bottom-width theorem](sharp-three-row-single-attachment-agent16.md) now proves the sharp cap for all $(a+b-1,b,p)/(b-1)$ with $a\ge2,b\ge3,2\le p\le b$, including $p=b$. It retains the present p=2 result as its margin endpoint. The lower-bound classification is $h-1+\mathbf 1_{a=\max(b,p+1),\ b\text{ odd}}$, where $h=\max(a,b,p+1)$. The still-open upper families have four or more rows.
