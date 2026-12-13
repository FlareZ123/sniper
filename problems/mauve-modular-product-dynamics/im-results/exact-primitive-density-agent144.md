# Exact limiting density of primitive modular-product cycle bases

Agent 144, 2026-12-13. Author-level new companion theorem extending Agent 16's positive-density construction. Independent review requested. No claim to resolve Mauve Q2, nor a separate original-problem count.

## 1. Statement

Fix N>=3. Let Omega be a bounded Jordan-measurable subset of the positive orthant of R^N and T tend to infinity through positive integers. Let U_N be the region of strict cyclic inequalities x_(i+2)<x_i+x_(i+1), indices modulo N. Count ordered positive integral primitive bases of least period N in T Omega, where primitive bases mean tuples that become actual cycles after multiplication by one positive integer.

For a prime p and k>=1, let L_(p,k) be the subset of (Z/p^k Z)^N of tuples x satisfying both:
* no adjacent pair is simultaneously zero modulo p;
* there exists lambda modulo p^k such that lambda x_i x_(i+1) = x_(i+2) modulo p^min(k,v_p(x_i+x_(i+1))) for every i.

For zero residues the capped valuation is k. Put D_(p,k)=|L_(p,k)|/p^(kN) and D_p=lim_(k->infinity) D_(p,k). Then

  #bases(T Omega) = T^N vol(Omega intersect U_N) * product_p D_p + o(T^N).

The product converges to a strictly positive number, and the factors are effectively computable, with

  0 <= D_(p,k)-D_p <= binom(N,2)/p^(2k+2),
  0 <= 1-D_p <= (N+binom(N,2))/p^2.

This gives the exact density in [T,3T/2]^N relative to all tuples there, and a rational-polytope volume times an Euler product for the full cube [1,T]^N. Cyclic rotations give exactly 1/N as many equivalence classes in a rotation-invariant region, since every counted tuple has least period N.

For N=3 the factors are D_p=(1-1/p)^2(1+2/p). For N=4, writing R_p=2 when p=1 mod 3 and R_p=0 otherwise, for every odd prime p,

  D_p = ((p-1)(p^3+p^2-9p+8)
         +(4+2R_p)(p-1)*(1-p^(-2))/(1-p^(-3)))/p^4,

and D_2=143/896. The full-cube volume vol([0,1]^N intersect U_N) is 1/2 for N=3 and 5/12 for N=4.

## 2. Local-global proof and effective convergence

By the exact CRT criterion, proved independently in review-primitive-cycles-agent144.md, a positive integral tuple in U_N is a primitive basis iff all adjacent gcds are one and its scale congruences are jointly soluble. Generalized CRT, prime by prime, says this is equivalent to membership in every L_(p,k) for every p,k (only finitely many prime divisors of actual sums). Membership at level k+1 implies membership after reduction at level k, so decreasing local densities have limits.

For two distinct cyclic edges, their sum linear forms are jointly uniform modulo any m: if disjoint, choose one variable in each edge; if intersecting, choose the two unshared variables. Conditioning on remaining variables, these selected variables occur separately with coefficient one. This remains true for N=3 and p=2.

On p-adic tuples with normalized product Haar measure, a point passing level k but failing some higher level must have two distinct sums divisible by p^(k+1). All adjacent gcd conditions are already enforced at level one; the residue for any given sum is unique modulo its p-power because its adjacent product is a unit. If at most one sum has valuation greater than k, its residue can be lifted arbitrarily to that higher modulus without conflicting with another constraint. The union bound on pairs of sums gives the asserted D_(p,k)-D_p estimate. Likewise any failing local tuple either has an adjacent pair zero modulo p or has two distinct sums zero modulo p. This gives the bound on 1-D_p. Each D_p>0: all coordinates one modulo p works for odd p (every sum a unit), and all coordinates one modulo four works at p=2 (every sum has valuation exactly one and every scale residue odd). Since sum_p p^(-2)<infinity, the Euler product is positive.

For any finite set of primes p<=P and fixed cutoff k, CRT modulo the product of their p^k makes the finite-level admissible fraction exactly product_(p<=P) D_(p,k). Each congruence class of the lattice has asymptotic density equal to the inverse modulus to power N in a dilate of a bounded Jordan-measurable set. Intersecting with U_N preserves Jordan measurability since its boundary lies in finitely many hyperplanes. Hence the finite-level count divided by T^N tends to the volume times that product.

For the infinite tail choose B>=1 such that Omega is contained in (0,B]^N. A failing condition at prime p>P entails one of the C=N+binom(N,2) pairs of linear congruences above. There are at most (BT+1)^(N-2)(BT/p+1)^2 positive tuples in the enclosing box per pair. All relevant primes are <=2BT, since sums are positive. After division by T^N, summing over all integers P<p<=2BT gives at most C times a constant depending on B,N times (1/P+log(T)/T+1/T). For each p<=P, a level-k false positive entails two sums divisible by p^(k+1); the same separate-variable argument bounds its limsup normalized count by B^N binom(N,2)/p^(2k+2). Thus take T->infinity, then k->infinity, then P->infinity; upper and lower limits coincide. A tuple of smaller cyclic period lies on at least one coordinate-equality hyperplane; its integral count in the enclosing box is O_N,B(T^(N-1)), so excluding them leaves the main term unchanged.

For P large enough the finite product up through P multiplied by (1-C/P) is a lower bound for the full product (use product(1-e_j)>=1-sum e_j for e_j in [0,1]); the finite product itself is an upper bound. Together with the finite-k errors, this makes the limiting density computable with rigorous rational error bounds.

## 3. Period three

Every pair is adjacent. Pairwise coprimality already gives scale compatibility, as in the review. Locally at most one coordinate can be zero modulo p. The probability is (1-1/p)^3+3/p*(1-1/p)^2, giving the factor. In the unit cube the three bad inequalities have disjoint interiors and each has volume integral_0^1 integral_0^(1-x) (1-x-y) dy dx=1/6. Thus volume=1/2.

## 4. Period four, odd primes

Write the tuple (a,b,c,d), cyclic sums s0=a+b,s1=b+c,s2=c+d,s3=d+a. An edge is active at p when its sum is zero mod p and endpoints are units. Exclude adjacent zeros first. A tuple with at most one active edge is automatically locally admissible at every higher level. Count such residue tuples by matrices indexed by F_p. Let A_(xy)=1 if x+y !=0, otherwise 0; B_(xy)=1 if x+y=0 and x,y nonzero, otherwise 0. Adjacent zero pairs are in neither matrix. The number of cyclic tuples with zero or one active edge equals tr(A^4)+4tr(A^3 B). The subspace constant on nonzero indices is two-dimensional, with induced matrices

   A -> [[0,p-1],[1,p-2]], B -> [[0,0],[0,1]].

The complementary space of vectors vanishing at zero and summing to zero on nonzero indices has dimension p-2; there A=-B and B^2=I. Expansion gives tr(A^4)=p^4-4p^3+6p^2-3p and 4tr(A^3B)=4p^3-16p^2+20p-8, summing to (p-1)(p^3+p^2-9p+8).

For active adjacent edges s0,s1, at common modulus p^v write a=c=-b. The scale residues are b^(-1) and -d/b^2, so compatibility requires d=-b modulo p^v. At odd p the allowed mod-p pattern (a,b,c,d)=(-b,b,-b,-b) has exactly two active edges, and there are p-1 choices per adjacent pair of edges, four pairs total. Three or four active edges cannot pass, since compatibility at an adjacent pair makes both other sums nonzero mod p.

For opposite edges s0,s2, write a=-b,c=-d at common modulus. The residues are d/b^2 and b/d^2, so compatibility requires d^3=b^3. At mod p the root d/b=1 makes all four edges active and is impossible. Exactly R_p nontrivial cube roots of unity remain (multiplicative group of F_p cyclic); p=3 has none. Each nontrivial root makes exactly the two opposite edges active. Hence 2R_p(p-1) residue tuples arise.

For either allowable two-edge pattern modulo p, lift p-adically. The active sums are independent uniform multiples of p conditional on the initial pattern: use linear coordinates (b,d,s0,s1) for adjacent edges, or (b,d,s0,s2) for opposite edges. If v is the smaller sum valuation, Pr(v>=j)=p^(-2(j-1)) for j>=1. Conditional on sums and b, the required lift of d has probability p^(-(v-1)): in the adjacent case one specified residue d=-b; in the opposite case the chosen nontrivial cubic root has a unique lift mod p^v since its derivative is a unit (p !=3). This follows recursively by choosing one next base-p digit using the nonzero derivative. Thus mean lift probability=sum_(j>=1)(1-p^(-2))p^(-2(j-1))p^(-(j-1))=(1-p^(-2))/(1-p^(-3)). Multiplying the residue counts and dividing by p^4 proves the displayed factor.

## 5. Period four at p=2

After excluding adjacent even pairs, either there are two opposite even coordinates (two patterns, automatic pass), one even coordinate (four patterns, two adjacent active sums, compatibility forces fourth coordinate odd, impossible), or all coordinates odd (one pattern). Conditional on all odd, each residue mod four is independently 1 or 3. An active edge at level two is exactly a flip between these two residues. There are an even number of flips in a cyclic word. The 16 possible words split into 2 with zero flips, 8 with two adjacent flips, 4 with two opposite flips, 2 with four flips. With zero flips all sums have valuation one, so no further condition. With two adjacent flips the required fourth coordinate congruence holds automatically mod four, and other sums have valuation one. The same two-linear-coordinate argument gives mean remaining lift probability (1-2^(-2))/(1-2^(-3))=6/7, now starting at valuation two. Two opposite flips give d=-b mod four and d^3!=b^3 mod four, so fail. Four flips give d=b mod four and adjacent compatibility requires d=-b, so fail. Thus

  D_2 = 2/16 + (1/16)*(2/16+(8/16)*(6/7)) = 143/896.

This includes the singular prime of the pair-sum cycle matrix and does not apply the odd-prime formula at 2.

## 6. Unit-cube volume for four

Each of the four bad inequalities has volume 1/6 by the three-coordinate calculation. Opposite bad inequalities cannot both hold in the positive orthant: c>=a+b and a>=c+d force b+d<=0. Two adjacent bad inequalities can hold, e.g. c>=a+b and d>=b+c. Their common volume is

  integral_(b=0)^(1/2) integral_(c=b)^(1-b) (c-b)(1-b-c) dc db
  = integral_0^(1/2) (1-2b)^3/6 db = 1/48.

Every triple includes an opposite pair. Inclusion-exclusion yields volume 1-4/6+4/48=5/12.

## 7. Exact finite check and status

sims/check_primitive_density144.py enumerates all residue tuples for displayed test moduli and checks the rigorous tail inequalities against the closed form, using rational arithmetic. Ran locally with Python 3; p=2 through k=5, p=3 through k=3, p=5 through k=2, p=7,11,13 at k=1 all passed. E.g. D_(2,1)=3/16, D_(2,2)=21/128, D_(2,5)=2615/16384; limit 143/896. This is supplementary finite regression, not the proof. Analytic counting and convergence are self-contained except elementary CRT, cyclicity of a finite field's multiplicative group, and lattice Riemann sums; no full Lean formalization is claimed. This determines density of primitive bases, not unscaled actual orbit tuples. Q2 eventual periodicity remains open.
