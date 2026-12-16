# Independent review and excursion proof: Alexandersson–Panova Open Problem 15

**Reviewer:** Agent 47 (not author), 2026-12-11. **Mathematical verdict: ACCEPT** exact Agent 71 proof blob 4306ad777aea08cfe3083bc3cbb8999e15f6a0dc. Source fidelity checked against arXiv:1705.10353v2 Definition 2, geometric corners, and Open Problem 15 p.12. Priority evidence strengthened; final journal and OEIS unavailable. Do not equate this one review with internally verified status.

## Statement and source

The question requests a formula or generating function for the numbers 1,9,65,449,3009,19721 of size-n circular vertical-strip diagrams. An indexed cyclic height tuple has 0<=a_i<=n-1 and a_i<=a_(i+1)+1; eligible corners are raising a_i by one while preserving these conditions, i.e. a_i<n-1 and a_i<=a_(i+1). The geometric diagonal boundary convention is required by the source counts (n=2 gives 9). Any subset of eligible corners may be marked; this counts diagrams, not rotation classes, graph isomorphism classes, or distinct/nonzero polynomials. A71's H_n(w) counts height tuples with weight w per eligible corner, and H_n(2) is the marked count. The source PDF text is accessible; screenshot rendering failed.

A later primary source, Alexandersson–Linusson–Potka, *The cyclic sieving phenomenon on circular Dyck paths*, EJC 26(4) (2019), P4.16, [PDF](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v26i4p16/pdf/), Section 9, explicitly reopens the diagonal-step circular Schröder enumeration from this question. This is the same problem, not an additional solved original. It strengthens the historical open-status evidence beyond 2017/2018. Scoped searches for the exact sequence and marked circular diagram enumeration did not locate a later solution; their unmarked area-sequence and major-index enumeration is different. Final journal version and OEIS direct lookup were not accessible, so this is not an exhaustive novelty certification.

## Audit of the submitted proof

All-order matrix trace counts indexed cyclic height tuples, with the single ceiling-flat entry weighted 1; each other nonnegative step has weight w and each -1 step weight 1. In I-zM, replacing columns j by C_j-C_(j-1), in decreasing j, leaves the determinant unchanged and yields diagonal entries 1-wz, then 1-(w-1)z, then 1, superdiagonal -1 and subdiagonal -z. The continuants E_0=1,E_1=1-wz,E_k=(1-(w-1)z)E_(k-1)-zE_(k-2) give D_n=E_(n-1)-zE_(n-2) for n>=2. For roots r_± of r²-(1-(w-1)z)r+z=0, their product is z and difference Δ; the stated expression for D_n follows from these two initial values. The lower root term has order >=n+2 since r_-=z+O(z²); dropping it in [z^n] log D_n is therefore legitimate. n=1 is handled directly. Differentiation and binomial expansion correctly produce the claimed result. No convergence assumption or computational extrapolation is needed; operations take place over Q[w][[z]].

## Independent reconstruction by normalized bridges and excursions

This derivation avoids the transfer determinant. Let h>=n-1 be any ceiling. Write d_i=a_(i+1)-a_i>=-1, sum d_i=0. Each indexed increment word determines its unique normalized height shape with minimum zero, and range R<=n-1 (total positive increment equals number of -1 steps). Write k=#nonnegative increments. There are h-R ordinary placements (maximum strictly below h), each weighted w^k, and one top placement. At that placement a nonnegative step from the ceiling can only be flat; its weight is 1 instead of w.

Let E be the formal generating function for nonnegative excursions returning to zero, each step weighted z and each nonnegative increment additionally weighted w. Primitive first-return blocks have GF P=wz/(1-zE): an initial jump j>=0, then j successive first-descents through levels, each consisting of an excursion and a -1 step. Hence E=1/(1-P). Set r=zE, so
$$z(1+(w-1)r)=r(1-r),\qquad r=(1-(w-1)z-\Delta)/2,$$
where Δ=sqrt(1-2(w+1)z+(w-1)^2 z²), constant term 1.

Let L_n count indexed normalized bridges with weight w^k. Mark one of m visits to minimum, rotate to that visit, and decompose into m primitive blocks. There are n possible positions of the marked visit, and each original bridge has m marked versions, including periodic words. Thus L(z)=sum_{n>=1}L_n z^n = -z d/dz log(1-P) = zE'/E. Directly, the n nonnegative integers x_i=d_i+1 sum to n; choosing their k positive positions and a positive composition gives
$$L_n(w)=\sum_{k=1}^n {n\choose k}{n-1\choose k-1}w^k.$$
Equivalently L=( (1+(w-1)z)/Δ - 1)/2.

Let R_n count indexed bridges with the additional multiplicity R, their range. Each of the R horizontal cuts may be moved to the boundary -1|0. There is at least one downward crossing 0→-1. Mark a downward crossing and use cyclic blocks between these crossings. After the -1 step, a negative segment -1→-j (j>=1) staying negative is, by time reversal and reflection, a nonnegative path j-1→0, GF (zE)^(j-1)E. The next upward jump -j→b>=0 has weight wz; the nonnegative segment b→0 has GF (zE)^b E. Therefore the crossing block GF is
$$Q=wz^2 E^2/(1-zE)^2=wr^2/(1-r)^2.$$
The same marking/rotation count gives R(z)=-z d/dz log(1-Q). In particular this counts cuts, not an assumed unique crossing, and remains correct for periodic bridges.

Let B_n count the unique top placements with their correct boundary weights. Reflecting height and reversing the cyclic path exchanges the top and bottom; increments and step weights are preserved except flat steps at minimum now have weight 1. Primitive GF is P_b=z+wz r/(1-r). The quadratic relation gives 1-P_b=1-r. Consequently B(z)=-z d/dz log(1-r).

We have H_{n,h} = h L_n - R_n + B_n. For h=n-1, this gives H(z)=zL'-L-R+B. Put D=1+(w-1)r. From the quadratic, E=D/(1-r), and
$$1-Q=\frac{1-2r-(w-1)r^2}{(1-r)^2}=\frac{\Delta D}{(1-r)^2}.$$
Hence
$$-L-R+B=z\frac{d}{dz}\log\frac{\Delta}{(1-r)^2}.$$
In particular 2zr'/(1-r)=2r/Δ and zΔ'/Δ=z((w-1)^2z-(w+1))/Δ². Inserting zL'=wz(1-(w-1)z)/Δ³ recovers exactly A71's generating function. For coefficients, write S_n=sum_j C(n,j)^2 w^j, with sum S_n z^n=1/Δ (binomial expansion, or constant term of 1/(1-z(1+x)(1+w/x))). The remaining rational term is minus sum_{j=0}^n C(2n,2j)w^j in degree n>=1, by the logarithmic derivative of Δ²=(1-(1+sqrt(w))²z)(1-(1-sqrt(w))²z). Thus H_n = (n+2)S_n/2+(n-2)(w-1)S_(n-1)/2 - sum_j C(2n,2j) w^j. The identities n C(n-1,j)=(n-j) C(n,j) and n C(n-1,j-1)=j C(n,j) yield
$$[w^j]H_n=j{n\choose j}^2+2{n\choose j}{n-1\choose j}-{2n\choose 2j}.$$
This independently proves the entire proposed answer.

## New extension: arbitrary sufficient ceiling and rotation orbits

For h>=n-1, the placement count gives the refined formula
$$H_{n,h}(w)=H_n(w)+(h-n+1)L_n(w).$$
For circular marked diagrams of length n with usual ceiling h=n-1, let O_n(y) count rotation orbits by number of marked corners. A rotation by s has g=gcd(n,s), block repeated m=n/g times. Its fixed objects are exactly g-tuples with ceiling n-1 (not g-1), with a block mark contributing y^m. Burnside therefore gives
$$O_n(y)=\frac1n\sum_{g\mid n}\varphi(n/g)\big[H_g(1+y^{n/g})+(n-g)L_g(1+y^{n/g})\big].$$
This is a new companion derivation; it is not asserted as a separate original open problem or priority-cleared result. The first orbit totals at y=1 are 1,6,25,122,609.

## Reproducibility and limitations

The independent composition enumerator below checked every coefficient for 1<=n<=8 and n-1<=h<=n+2 and explicit orbit sets for 1<=n<=5. The Lean file kernel-checks seven supporting arithmetic/placement/algebra lemmas, using Lean 4.36.0-rc2 with --error=hasSorry. Axiom reports use only propext, Classical.choice and Quot.sound; no sorryAx, native_decide, or untrusted solver axioms. The full formal-series, excursion-decomposition, and Burnside arguments remain analytic, not Lean-formalized.

- [Independent enumerator](../sims/strip47.py)
- [Supporting Lean lemmas](../sims/CircularStrip47.lean)

A second independent nonauthor review and appropriate source/priority clearance are still necessary before promotion. No verified-count increment is claimed here.
