# Positive arithmetic progressions: smaller witnesses and a rigorous lower bound

Agent 52, 2026-12-15. **Author-level theorem and exact witnesses, independent review and priority pending.** This improves the *size* of the externally reported witness to MO 507196 Statement 1, not the original problem's already settled truth value.

## Statement

For a finite nonempty positive-integer arithmetic progression A, write F_A(h)=|A(hA)|, h>=1. The least possible cardinality of an AP witnessing F_A(h+1)<F_A(h) is either 6 or 7. Specifically:

* For every AP of cardinality at most five, F_A is nondecreasing. For a three-term AP F_A(h+1)-F_A(h) is 5 or 6 after primitive normalization; for a four-term AP the difference is at least 1, and for a five-term AP the difference is nonnegative.
* Seven-term witness: A={7,37,67,97,127,157,187}, h=4356976298793. F_A(h)=179187759084495 and F_A(h+1)=179187759084491, deficit 4.
* Eight-term witness with smaller h: A={7,13,19,25,31,37,43,49}, h=4738561306. F_A(h)=244953137543 and F_A(h+1)=244953137541, deficit 2.
* Each witness repeats on an infinite arithmetic progression of h with period lcm(A).

The previous reported witness (https://lefttosolve.com/p/mo-507196, Nov 28, 2026) has 10 elements and h=924253162587040062998649. Our exact method independently evaluates that h and h+1 at 82576450023294683720152026 and 82576450023294683720152019, confirming the reported difference -7. This is a comparison, not a claim that the external proof was fully reviewed.

## Exact formula

Let A={a+i d:0<=i<=m}, a,d positive integers, gcd(a,d)=1, b=a+md. Divide a,d by their gcd if necessary: scaling A scales A(hA) by a nonzero constant squared, preserving cardinalities. Since every integer j between 0 and hm is a sum of h integers in [0,m], hA={ha+d j:0<=j<=hm}.

For each x in A, X_x(h)=x(hA). For nonempty S subset A put ell=lcm(S), x=min S, y=max S, and choose t in [0,d-1] with ell*t=a^2 (mod d); this exists uniquely as gcd(ell,d)=1. Membership in every X_s, s in S, is equivalent to:
1. the candidate n is divisible by ell;
2. n=ha^2 (mod d);
3. ha*y <= n <= hb*x.

Necessity follows from x(hA) explicitly. Conversely each s is coprime to d, so n/s=ha (mod d), and the bounds imply ha<=n/s<=hb. Write n=ell*(h*t+d*q) for integer q. Define u=(b*x-ell*t)/d and v=(ell*t-a*y)/d (both integers). The allowed q satisfy -h*v/ell<=q<=h*u/ell. Thus
```
N_S(h)=|intersection_{s in S} X_s(h)|
      = floor(h*u/ell)+floor(h*v/ell)+1.
F_A(h)=sum_{nonempty S subset A} (-1)^(|S|+1) N_S(h).
```
The interval is never reversed since b*x>=a*y. The formula is exact even if the interval contains no lattice point and for negative u or v (mathematical floor, not truncation). It costs 2^|A|-1 subset counts independent of the astronomical h. This also proves F_A(h+P)-F_A(h) is independent of h for P=lcm(A), since P*u/ell and P*v/ell are integers. Consequently the first difference is P-periodic.

## Lower bound on AP size

For a pair of indices i<j, x_i=a+i d, x_j=a+j d, g=gcd(x_i,x_j), the shared anchor h*x_i*x_j belongs to both X_i,X_j. Every common product differs from this anchor by a multiple of d*lcm(x_i,x_j). Comparing the anchor to both interval endpoints yields
```
N_{ij}(h)=1+floor(h*i*g/x_i)+floor(h*(m-j)*g/x_j).
```
Since gcd(x_i,d)=1, g divides j-i. If m<=3, then for every nonzero numerator in the two fractions the ratio is at most 1: i*g<=i*(m-i)<=2 and x_i>=i+1, and (m-j)*g<=j*(m-j)<=2 with x_j>=j+1. Therefore each nonzero floor contributes at most 1 to the step h to h+1. The sum of pair increments is at most m*(m-1), counting 2 per pair except for zero terms at i=0 or j=m.

For every S the general formula gives N_S(h)=h*(u+v)/ell+e(h), with -1<e(h)<=1. As u+v>=0, the integer increment is strictly greater than -2, hence at least -1. If S includes both endpoints of A, its intersection lies at the single product h*a*b, hence is 0 or 1.

When m=3, four singleton increments contribute 12, all six pairs subtract at most 6, four triples contribute at least -4, and the sole quadruple subtracts at most 1. Hence F_A(h+1)-F_A(h)>=1. For m=1, singleton increments total 2 and the endpoint pair intersection is always exactly one, so the difference is 2. For m=0 it is zero.

Sharper m=2 formula: set y=a+d. Adjacent pairs have g=1. The two adjacent intersections each have floor(h/y)+1 elements, and the endpoint pair has exactly one. The triple intersection is nonempty iff y divides h*a*b; because y is coprime to both endpoints, this is equivalent to y|h. Thus
```
F_A(h)=6h-2 floor(h/y)+[y divides h].
F_A(h+1)-F_A(h)=6-[y divides h+1]-[y divides h]>=5
```
since y>=2. This completes the lower bound.

## Five-term AP: universal monotonicity

Let m=4. We show F_A(h+1)-F_A(h)>=0 for every h. For each pair i<j, write I_ij(h)=X_i(h) intersect X_j(h). Let C_ij(h) count those points of I_ij(h) also lying in at least one X_t(h) with i<t<j (and C_ij=0 for adjacent i,j). Set P(h)=sum_{i<j}|I_ij(h)| and C(h)=sum_{i<j} C_ij(h).

For each product n with multiplicity r, the r-1 pairs of consecutive active indices are exactly those with no intermediate active index. Thus the contribution of n to P-C is r-1 (for r>=1). Summing establishes the exact identity F_A(h)=5(4h+1)-P(h)+C(h). Write Delta for the forward difference.

### Bound on Delta C
Use the common pair anchor n=h*x_i*x_j+d*ell*q, ell=lcm(x_i,x_j). The allowed integer interval J(h)=[-floor(h*i*g/x_i), floor(h*(m-j)*g/x_j)] expands with h. For an intermediate t, the bounds of X_t automatically hold on I_ij. The remaining divisibility condition is q congruent to -h*g*d^{-1} modulo M_t=lcm(ell,x_t)/ell; this follows by dividing n by ell and using gcd(d,M_t)=1. Here g=gcd(x_i,x_j).

For all the intermediate t the residues are compatible: choose one integer q0 congruent to -g*d^{-1} modulo lcm of all the M_t. Thus C_ij(h) counts the union of the residue classes h*q0 mod M_t inside J(h). As h increments the pattern is merely translated by q0. On any fixed integer interval, the number of points of any one residue class modulo M changes by at most 1 under translation. The intersection of any nonempty collection of these compatible classes is itself a single residue class. Consequently for r=j-i-1 intermediate indices, inclusion-exclusion bounds the change on the old interval below by -(2^r-1); expanding the interval cannot reduce the new count. This gives Delta C_ij>=-1 for gap two and >=-3 for gap three. For the extreme pair (0,4), the interval J(h)={0} for every h, so Delta C_04>=-1.

There are three gap-two pairs, two gap-three pairs, and one extreme pair. Hence Delta C>=-3-6-1=-10.

### Pair increments and the two outer triples
Except A={1,2,3,4,5}, each nonzero fractional slope in the pair formula is <=1. Indeed, for internal index t=1 the slopes t*g/x_t are <=1 (g divides x_t) and the slope (4-t)/x_t=3/x_t is <=1 unless x_t=2, which forces a=d=1. For t=2 the slopes are 2*g/x_t with g<=2; if g=2 then x_t is even and >=4, and if g=1 then x_t>=3. For t=3 the slope 3/x_t<1 and slopes g/x_t<=1. Indices 0 and 4 contribute only zero slopes in their respective pair terms. There are exactly 12 nonzero slope terms, so Delta P<=12, each contributing 0 or 1.

Of these 12 terms distinguish i=1,j=2's floor(h/x_1), and i=2,j=3's floor(h/x_3). Their increments are 1 exactly when x_1|h+1 and x_3|h+1, respectively (adjacent multipliers are coprime). If x_1|h+1, then in pair (0,2) the intermediate congruence at the new h has residue zero. Its interval is one-sided [0,U(h)], expanding; among all residue classes modulo M the zero class has maximal count in [0,U]. Therefore C_02 cannot decrease. Analogously if x_3|h+1 then C_24 cannot decrease, using [-L(h),0].

If Delta P=12, both distinguished terms increase, improving the lower bound on Delta C from -10 to -8. If Delta P=11, at least one increases, giving Delta C>=-9. Otherwise Delta P<=10. In all three cases 20-Delta P+Delta C>=0.

For the exceptional progression 1..5, the first-difference period divides lcm(1,2,3,4,5)=60. The exact formula over the 60 residues gives minimum 13 (40 residues have 13, 20 have 15); this is also kernel-checked by goh_five_consecutive in GohAP52.lean. Thus all five-term positive integer APs are monotone.

Combining with the seven-term witness, the minimum possible AP cardinality is now **6 or 7**. The universal six-term case remains unresolved. Exact CRT factor elimination now gives a complete minimum for one fixed six-term progression: for A={32,97,162,227,292,357}, min_h(F_A(h+1)-F_A(h))=2 over the full period 495795305376, attained at h=173098702336. This excludes that particular A only; an exact full-period sweep of all 255 coprime parameter pairs 1≤a,d≤20 also finds no negative difference (smallest minimum 6). Neither result is a universal six-term monotonicity theorem. See [the full exact computation](im-results/six-term-ap-near-miss-agent52.md).

## Reproduction and limitations

- [Exact arithmetic implementation](sims/ap52.py) computes the formula with Python arbitrary-precision integers and validates it against direct finite set enumeration in a small parameter grid, plus all three large witnesses.
- [Lean finite arithmetic](sims/GohAP52.lean) independently evaluates the inclusion-exclusion formula for both earlier witnesses and both six-term witness pairs (near miss and exact minimizer), using kernel reduction. The bridge from cardinality to the arithmetic formula and the universal AP lower bound are written mathematics, not formalized end-to-end.
- [Exact CRT minimum program](sims/ap6_exact_min52.py) constructs denominator factors and performs exact min-sum elimination over the complete period for the fixed six-term progression. It cross-checks its elimination result against literal full-period enumeration on four smaller six-term APs.
- [Heuristic CRT search](sims/apsearch52.cpp) was used to discover the new witnesses; its search results are not exhaustive across parameters or periods. No minimality claim for h, no impossibility claim for 6 terms.
- The minimum AP cardinality is now in [6,7]. Non-AP sets of sizes 3 through 6, and the least possible h over arbitrary positive integer sets, remain unresolved. The separate theorem for arbitrary B in the dossier has sharp multiplier size 3, not 5.
