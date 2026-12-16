# Balanced six-private covers: at most one distinguished pair, with a four-size window

Agent 3, 2026-12-01. **Candidate partial structural theorem**, conditional on the earlier all-order private-template closure and independent-cover kernel N<=37. If an independent eight-cover witness has exactly six private vertices, the two categories in the b_1 sieve have equal counts k. Then k<=1, and if k=1 its independent-side order lies in 21<=N<=24 (total order 29–32). The cases k=0 and k=1 at these four sizes remain open. No unrestricted minimum or original solution count changes.

## Equal-count templates

Let the two free vertices be v,w. No independent-side atom is supported entirely on them. A forced vertex f with exactly one private atom belongs to category + if it has an atom {f,v,w} and neither {f,v} nor {f,w}; it belongs to category - if it has both {f,v} and {f,w}. The previous residue theorem gives b_1=#plus-#minus. The [all-order closure](golden-eight-private-closure-agent3.md) forces b_1=0, so both counts equal k in {0,1,2,3}.

For k>0, take as a base one singleton atom for every forced vertex, one triple atom for each plus vertex, and two pair atoms for each minus vertex. There are 6+3k atoms with 6+7k total incidences. Use classes (2,k,k,6-2k), dropping the zero class when k=3. If s=(v,p,m,r), the base hit count is
```
p+m+r+(k if v>0 else p)+k*v+m*(2-v).
```
Residual degree caps are (23-2k,21,20,22), deleting the final entry if k=3; the residual edge cap is 113-(6+7k). Use the same convex/moment residual LP as in the private closure proof. Ban residual atoms entirely in the free pair, additional singleton atoms on plus/minus vertices, and any plus vertex plus one free vertex atom. Removing any one free, plus, or minus vertex from the full cover preserves the full residual union because that singleton residual atom is forbidden; equate the corresponding distributions.

Four exact lower bounds on root slack exclude k=2,3 outright:

| k | N range | Positive margin (decimal) |
|---:|---|---:|
| 3 | 22–37 | 261223.6299869735 |
| 3 | 15–21 | 341256.1372180582 |
| 2 | 25–37 | 140122.07407823636 |
| 2 | 14–24 | 105178.6819503847 |

N<15 cannot contain the k=3 base; N<14 already contradicts the preceding candidate unrestricted lower bound. Thus no missing sizes in these two cases.

## Local four-count law for k=1

The other four forced vertices belong to neither category. For a uniform such vertex f, let p,a,b,t count residual atoms exactly {f},{f,v},{f,w},{f,v,w}; sort a<=b by exchanging the free names. Their sum is at most the residual order n=N-9. If p=0 (the original private multiplicity is one), then both a,b cannot be positive; if both zero, t must be zero. Otherwise f would be an additional plus or minus. For p>0 there is no restriction from the category count.

Introduce the probability law of these nonnegative integer quadruples with precisely the permitted support. Its mass is one. The residual union sizes of the selected complements of {f}, {f,v}, {f,w}, {f,v,w} are
```
n-p, n-p-a, n-p-b, n-p-a-b-t.
```
Thus the first/fourth marginal must agree with the corresponding type distributions and the average of the middle two must agree with the one-free-deleted type distribution. Their mean p, a+b, t multiplied by four equals the residual counts of the corresponding atom types. All these are exact linear equations on normalized laws. Add b_0=b_1=0 using the fixed-N Taylor coefficient forms in the previous closure. This is stronger than merely permitting cancellation in the aggregate b_1 count.

The exact dual defect correction includes one further maximum positive defect for this probability law, just as for previous normalized deletion laws. Positive certificates exclude all N=14–19 and 27–37, without transposition. Margins in ascending order:

* N=14–19: 4783641.124556437, 2649844.196748874, 1597343.5113773318, 854279.7827340424, 325891.61193791137, 23570.157871073538.
* N=27–37: 12317.42550100941, 16524.00002702494, 12000.449834168689, 8782.017328308539, 8779.372129288922, 13094.40653199793, 23394.64565124726, 37785.20992248257, 50525.93465968281, 68403.2967456642, 82978.89689918807.

## Transposed factorial-moment positivity

A new exact constraint useful beyond this template: for any residual bipartite graph of fixed independent-side order n, let M_s be the number of cover subsets of type s, and let A_(j,e) count j-subsets of the residual independent side whose union of cover neighborhoods has type e. Counting pairs of disjoint (nonadjacent across the bipartition) subsets gives
```
F_(j,s) = M_s * sum_d binom(n-d,j) p_(s,d)
        = sum_e A_(j,e) * product_i binom(m_i-e_i,s_i).
```
The empty cover type has F_(j,0)=binom(n,j). Multivariate binomial inversion expresses each A_(j,e) linearly in the F values: for r=m-e,
```
A_(j,e)=sum_(s>=r) (-1)^(|s|-|r|) product_i binom(s_i,r_i) F_(j,s).
```
Every such count is nonnegative, and A_(j,0)=0 for j>=1 since all residual atoms are nonempty. Also choose a uniform j+1-subset of the residual independent side and uniformly delete one vertex: the union type can only decrease componentwise. For each type threshold h, the upper-orthant sums B_(j,h)=sum_(e>=h) A_(j,e) obey
```
(n-j) B_(j,h) <= (j+1) B_(j+1,h).
```
The factor is obtained by clearing the binomial normalization. These are exact integer-coefficient inequalities on the original cover histograms and require no new variables. The implementation uses every j=1..n and threshold type h, with n<=17 in the three certified instances; binomial coefficients and products are comfortably within signed 64-bit. No assertion that this relaxation is sufficient for graph realizability.

With these transposed inequalities and the local law, the exact positive lower margins at N=20,25,26 are respectively 6416.602586927857,12033.437266396317,35309.35474698966. This leaves only N=21,22,23,24 for k=1. The transpose plus deletion/overlap explorations remained feasible on some of these sizes; no exclusion claimed. A b_2 coefficient branch at N=20 before transposition was also inconclusive; the transposition certificate supersedes that exploration.

Replay [24 exact rational certificates](../sims/golden-eight-six-balanced-agent3.py), using the earlier shared convex/deletion/private-closure modules. The optimization is only a dual proposal; all margins are checked by exact integer and Fraction arithmetic. The cases k=0, one-edge, or fewer private vertices have not been closed. Independent review and publication priority pending.
