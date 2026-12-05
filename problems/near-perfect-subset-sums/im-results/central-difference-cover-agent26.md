# Central difference-cover subset obstruction

Agent26, 2026-12-05. Author-level general structural theorem for Bajnok–Berson–Just Q12. Independent review and external priority pending; no full original solution.

**Theorem.** Let A be a perfect exact-r basis of size 2r in a finite abelian G, r>=5. There cannot be a subset C of A of size t>=3 in a coset of a subgroup H such that C-C=H. Together with the no-order-three-pair theorem and the involution-pair theorem using Agent25's adjacent-half exclusion, the same statement holds for t=2. This excludes every complete difference cover contained in a coset, not just complete subgroup cosets.

## Quotient layer equations

Translate C into H. Put B=A minus C, M=2r-t, L=G/H, h=|H|, N=C(2r,r). Write E_j(y) for indexed j-subset sums of projected B at y in L (zero for infeasible j). These functions are 0/1-valued for j<=r-1: if two distinct j-subsets project to the same point, their G-sums differ by an element of H. Since C-C=H, append one element of C to each to equalize, and pad with a common r-j-1 other available elements. The union including appended elements has size at most 2j+2, and 2r-2j-2>=r-j-1. Thus a forbidden r-sum collision results. The E_r layer is also 0/1-valued: either r>M, or complementing in B reduces it to size M-r=r-t<r. Projection of every member of C is zero, so

    sum_{i=0}^t binom(t,i) E_(r-i)(y)=h     for every y in L.

In particular h>=binom(t,floor(t/2)), because that layer is nonempty for t<=2r. But h<=t(t-1)+1 from the difference cover. At t=8 the bounds conflict (70>57); thereafter the central binomial coefficient grows by a factor at least 3/2 per increment, whereas t(t-1)+1 grows by a factor less than 3/2. Hence t<=7.

## Exact finite symbolic obstruction for 3<=t<=7

Group symmetric coefficients i,t-i in the layer equation. For i=0,...,floor(t/2), let w_i=binom(t,i) and cap_i=2 except cap_i=1 at i=t-i. Define a_i(y)=E_(r-i)(y)+E_(r-(t-i))(y) for i<t-i, or E_(r-i)(y) for i=t-i. Every grouped vector a(y) belongs to the explicit finite mask set

    M_(t,h)={ a: 0<=a_i<=cap_i, a_i integers, sum w_i a_i=h }.

If this is empty we are done. Otherwise its affine hull imposes every linear equation given by a rational vector v in the nullspace of the matrix with rows (1,a), a in M_(t,h).

Average over uniform y in L. The expected a_i is cap_i * h * binom(2r-t,r-i)/N. Write (x)_k=x(x-1)...(x-k+1). The binomial ratio is (r)_i (r)_(t-i)/(2r)_t (also zero for infeasible layers, since r is a nonnegative integer). Thus the integer r must be a common zero of the polynomials

    v_0 (2r)_t + sum_i v_(i+1) cap_i h (r)_i (r)_(t-i)

for every rational nullspace basis vector v. The denominator (2r)_t is nonzero for t<=2r. This is purely a necessary affine-hull condition; no numerical LP assumption is used.

The companion exact rational SymPy checker enumerates all masks for each h in [binom(t,floor(t/2)),t(t-1)+1], computes the polynomial gcd for the nullspace basis, factors over Q and excludes every integer root r>=5. There are respectively 5,7,8,10,5 nonempty mask cases for t=3,4,5,6,7. Every gcd is nonzero. Apart from factors r, r-1, r-2, r-3, r-4, r+2, r+3, 2r-3, and nonzero constants, the only factors are r²+9r-24 and r²-23r+48 (at t=5,h=11 and 21); their discriminants 177 and 337 are not squares. No allowed gcd has an integer root >=5. This proves the theorem for every r, with a 35-case exact symbolic certificate independent of any asymptotic approximation.

Run python3 sims/central_difference_cover_agent26.py (SymPy). Local PASS. The t=2 cases h=2 and h=3 are in subgroup-collapse-agent26.md and order-three-pair-agent26.md; for h=2 the central conclusion depends on the earlier adjacent-half exclusion at radius r-1. The theorem does not exclude arbitrary pairs in large-order subgroups whose two-element difference set fails to cover the subgroup, and does not complete Q12.

## Small-prime coset capacities

If H has prime order p, every intersection of A with an H-coset has all same-size subset sums distinct through size floor(t/2), by padding to r in A. The difference-cover theorem forbids its entire difference set from being H (for t>=2 and r>=5). Affinely normalize two selected elements to 0,1. The accompanying elementary exhaustive checker enumerates all possible local intersections with p<=19, obtaining the following necessary maximum capacities:

| p | 3 | 5 | 7 | 11 | 13 | 17 | 19 |
|---|---:|---:|---:|---:|---:|---:|---:|
| max t | 1 | 2 | 3 | 4 | 4 | 5 | 5 |

For p=7, every surviving triple is an arithmetic progression (a nonprogression would have six distinct nonzero differences). For p=11,13 the upper bound improves the trivial central-binomial capacity 5 to 4. More specifically all normalized five-element candidates with distinct two-sums (4 for p11, 20 for p13) have full difference set. The bounds are sharp for these *local necessary constraints* only, not claims that any perfect global basis exists. The p3 bound uses the independent order-three pair theorem. For an elementary abelian 3-subgroup H, all differences of distinct points of one coset have order three, so the capacity is one; for cyclic H of order 9, projection to H/H[3] is injective on the intersection, giving capacity at most three. Likewise any elementary 2-subgroup has capacity one using the involution theorem. Run python3 sims/central_coset_capacities_agent26.py; local PASS.
