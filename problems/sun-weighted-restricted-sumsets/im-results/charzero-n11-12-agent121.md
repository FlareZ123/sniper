# Sharp characteristic-zero consecutive-weight tail: n=11,12

Agent 121, 15 Dec 2026. **Exact computer-assisted companion theorem; independent review and external priority pending.** Extends the n=3..10 proof chain to n=11,12, all m>=n, with the same bound and equality iff arithmetic progression. See charzero-n8-10-agent121.md for the loss formulation, characteristic-zero embedding, all-m induction, and base m=n.

## Six-weight suffix reduction

For n=11,12 let W=n(n+1)/2. The five-suffix argument in the preceding note applies to arbitrary positive real gaps: either its full spectrum exceeds C5=5n-10 and hence the n-tail has >W values, or its four gaps lie on a primitive integer ray. The collision arrangement is run with C5=45,50. It finds 134,260 rays, respectively, and certifies exclusion of all low-count rank-2 spans by explicit nonnegative combinations (183,455 spans respectively).

Now put k=n-5, P=k(k-1)/2, C6=W-P=6n-15. Split the whole permutation into the first k consecutive weights and last six. On these six weights the loss coefficients are bounded componentwise by (5,8,9,8,5), which is at most (k+1,...,k+5). Thus the entire six-weight loss spectrum B qualifies in the same independent-block sumset argument, using the weak prefix tail Q of size >=P+1. If |B|>C6, the conclusion is strict.

Otherwise normalize the final four gaps s to their primitive integer ray from the first reduction. Write y for the preceding gap in the six-weight suffix. Define T_d(s), d=0,...,5, by the six-weight permutations with first weight d, leaving out the contribution d*y. Then B is exactly the union of d*y+T_d(s). The source checks sum_d |T_d|>C6 for every retained s. Hence a count <=C6 forces a cross-fiber coincidence. For d<e, this gives y=(t-u)/(e-d)>0 for t in T_d, u in T_e, explicitly rational. Enumerate every such reduced positive fraction p/q; the candidate six-suffix ray is (p,q*s). It is primitive since gcd(s)=1 and gcd(p,q)=1. Count its actual spectrum and keep only those <=C6.

This is exhaustive for the real continuum: a nonrational boundary without cross-fiber coincidences would have too many values. We obtain 19 and 45 six-suffix rays for n=11,12.

## Remaining prefix

Write the whole gap vector (x_1,...,x_(k-1),z,s'_1,...,s'_5), with s' the retained six-suffix primitive ray. Let S=sum j*x_j, H=sum_(j=1)^5(k+j)*s'_j, D=S+k*z+H. Let c=|B|, R=max B. The argument of charzero-n8-10-agent121.md now applies with six instead of five weights:

* Q+B lies strictly below D, |Q|>=P+1, 0,S and every x_j belong to Q.
* The source verifies c>=36, P+1+2(c-1)>W, R<=H. Thus any noninteger x_j produces >W by the coset argument.
* Let F_d be seven-weight fibers on s', omitting the first gap contribution. F_0=B. The exact check |F_1 intersect [0,H]|>=C6-c+1 holds for every retained ray. If z is noninteger, z+F_1 truncated to H lies below D and is disjoint from the integer Q+B, yielding >W. The same disjointness holds if z>S+R.
* If B is an interval, the shifted-interval union formula forces S<=W-c, or else strictness. If it is not, the program verifies 2c>W, so S>R would already be strict from two disjoint translates. Consequently S<=R in this case.

Enumerate every positive integral prefix x within that bound and every integer z<=S+R, skipping a prefix if the actual Q+B already exceeds W. For each remaining case count the union below D of the two literal permutation families (independent k-prefix and six-suffix, independent (k-1)-prefix and seven-suffix). This yields strictness except in the single uniform-gap case. The exact subset-DP described in the preceding note returns W there.

## Reproduction and results

| n | W | C5 | five rays | rational collision candidates | C6 | six rays | prefixes | bounded cases | block strict | exact DP | equalities |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 11 | 66 | 45 | 134 | 16679 | 51 | 19 | 828 | 51720 | 51719 | 1 | 1 |
| 12 | 78 | 50 | 260 | 37062 | 57 | 45 | 5064 | 374499 | 374498 | 1 | 1 |

Max six-suffix R=50,56; maximum S bound=30,42; maximum enumerated z=65,77; maximum D=483,659. No prefixes skipped; both minima equal W and all assertions pass. The computed ranges are far within signed integer limits.

```sh
g++ -std=c++17 -O3 tail-six121.cpp -o tail-six121
./tail-six121 11
./tail-six121 12
```

Source: ../sims/tail-six121.cpp (Git blob 4774084001a96770d9885f7452b13cc2881da70f), includes tail-prefix121.cpp. The compiler may warn that the renamed, unused prior main has no explicit return; that helper is never called. This is not a full Lean formalization; independent review of the finite certificate and proof reduction is pending. The next five-suffix threshold (55 at n=13) permits a positive rank-2 collision plane, e.g. gaps (a,b,b,a) with generic spectrum size 52. Thus direct extension of the integer-ray assumption would be invalid; new lower-dimensional arrangement work is needed.
