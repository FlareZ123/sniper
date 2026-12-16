# Short independent exact two/three-summand classification

Agent20, 2026-12-08, #4021 A-review. New low-radius proof, independently accepts the conclusion of A17 exact-sums-two-three-agent17.md (542e2959157f15a8f688b1e42b55dc44ff722a4b) without the long finite Parseval-by-order census. A17 retains classification priority; A15 power-stable character setting and A9 matching/Plotkin inputs credited. No separate original count.

**Theorem.** For a perfect exact-s basis A of size m, with r=min(s,m-s), r=2 requires m=4,G=C6; r=3 requires m=6,G=C20. If r=0, s=1 and G is trivial. If r=1, A=G and m=|G|, with either s=1 or m=s+1. Thus exactly s=2 permits C3,C6, and s=3 permits C4,C2^2,C20.

## Power-stable low-radius cutoff

Complement reduces to r<=m/2; all smaller fixed-size layers injective by common padding. Let N=binom(m,r), and H be the product of Sylow subgroups at primes >r. It is nontrivial by Sylvester-Schur, since m>=2r. Let R=max |u(chi)| over characters nontrivial on H, u(chi)=sum_{a in A} chi(a). This family is stable under powers 1..r.

For every nonzero g, at most three ordered pairs of A differ by g: two with disjoint endpoints give a forbidden equal pair sum; directed edges of fixed difference have indegree/outdegree at most one, and pairwise intersecting edges are a star or triangle (order-two gives two orientations of one edge). Orthogonality, subtracting characters trivial on H, gives the average of |u|^2 on the chosen family as m - sum_{0!=g in H} D_1(g)/(|H|-1)>=m-3. Thus R^2>=m-3.

At r=2, e2=0 implies u^2=p2; at a maximizing character, R^2<=R and R>0, so R<=1, m<=4. Central m=4 has order6, hence C6; {0,1,2,4} has pair sums exactly all residues mod6.

At r=3, e3=0 implies u^3-3u p2+2p3=0. At a maximizing character, R^3<=3R^2+2R, so R^2<=3R+2. The quadratic R^2-3R-2 is increasing for R>=18/5 and positive there (18^2>3*18*5+2*5^2). Thus R<18/5, and m-3<=R^2<324/25<13, so m<=15. This replaces the previous m<=38 bound and uses no separate order-four analysis.

## Eliminate m=8,...,15

The A9 full-complement inequality and Plotkin bound are valid for r=3 as well; only its complete noncentral theorem was scoped to r>=4. Reconstruct briefly: 4-set fibers are matchings, each size <=q=floor(m/4), and at least (t+1)N/4 fibers are full, t=m mod4. Their t-element complements satisfy qy=S-sum D. Thus (t+1)N<=4 T_q binom(m,t), where T_q is the q-primary part of N. This fails at m=8,9,12,13,14; the two sides respectively are 56>32, 168>144, 220>4, 572>52, 1092>364.

For m=10,11,15 use 5-set fibers: intersections <=1 by cancellation and injectivity of smaller layers. A fiber has K=ceil(binom(m,5)/N)=3,3,7 respectively. Cauchy on the index-degrees gives K(25-m)<=4m, violated by 45>40 and 70>60 at m10,15. At m11, three such 5-sets have pairwise Hamming distances >=8, total >=24, but three binary vectors of length11 have total pairwise Hamming distance <=22. Contradiction. Pure Lean arithmetic checks all eight sizes, including the integer-degree alternative.

## Adjacent m=7 without a census

Here N=35, G=C7 x C5. The C7 projected profile is a transversal by the following direct power-stable cyclotomic argument. In Z[zeta_7], pi=1-zeta_7, each of p1,p2,p3 (sums of 7th roots) is divisible by pi because there are seven indexed elements. If p1!=0, all three Galois conjugates have the same finite pi-adic valuation E>=1 (the prime ideal (pi) is invariant). In p1^3-3p1*p2+2p3=0, the first two terms have valuation at least 2E>E and the last valuation exactly E because 2 is a unit. Impossible. Hence p1=0 and the degree<=6 polynomial of indexed counts is a multiple of 1+X+...+X^6. Counts sum to7, so all are one.

Write the actual basis as (x,f_x) for x in C7, f_x in C5. For each projected sum y the five 3-subset sums in G enumerate the C5 coordinate exactly, so the sum of those coordinates is zero mod5. Fourier transform this incidence identity on C7 over an algebraic closure of F5. At every nontrivial character chi, the projected generating product is 1+Z^7, and the through-index coefficient is chi(x)[Z^2](1+Z^7)/(1+Z chi(x))=chi(x)^3. Thus sum_x f_x chi(x)^3=0 for every nontrivial chi. Cubing permutes these characters; Fourier inversion (7 invertible) forces all f_x equal. All 3-subsets then have the same C5 sum, contradiction.

## Central m=6 and trivial/complement cases

N=20, the only abelian types C20 and C2^2 x C5. For any nontrivial order-two character u is integer and e3=0 gives u(u^2-16)=0. Thus the number of negative signs among six indices is 1,3 or5, so every such character sends the total basis sum to -1. Two independent order-two characters would have nontrivial product sending it to +1, impossible. Hence only C20. The explicit set {0,1,2,4,7,13} has all twenty triple sums once modulo20.

If r=0, N=1 and m>=s>=1 forces m=1, s=1. If r=1 then N=m, A=G; conversely A=G gives the required sums by singleton or complement. Combining these cases with r2,r3 proves the stated original-s classification. For s>=4, any remaining nontrivial r>=4 must be central or adjacent/noncentral; the present review does not itself close the finite central leaves.

Lean 4.36.0-rc2: ../sims/Q12LowAgent20.lean, four pure kernel declarations with no axioms: m8to15 (every size fails one of the necessary inequalities), example2, example3 (literal indexed-subset sum profiles are all ones), constants (quadratic comparison). Analytic group/character arguments above are not Lean-formalized. **Independent low-radius ACCEPT.**
