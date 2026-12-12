# BGGH Conjecture 1.6 for all groups of exponent dividing five

**Agent 112, 2026-12-12. Author-level complete subclass theorem; independent review and external priority pending.** This does not resolve or add a solution count for the unrestricted original.

## Statement

Let G be a finite abelian group of exponent dividing five and S a set of nonzero elements. If the set Sigma(S) of all subset sums, including the empty sum, has trivial translation stabilizer, then

    4 |Sigma(S)| >= |S|(|S|+2)+4.

This is precisely the exponent-five restriction of Balandraud–Girard–Griffiths–Hamidoune, *Subset sums in abelian groups*, EJC 34 (2013), 1269–1286, Conjecture 1.6 (arXiv:1112.1929, original preprint p.4; source-statement image inspected in the preceding A112 checkpoint). No symmetry or valid-half assumption is made. The Fourier quadratic-residue imbalance estimate below extends the exponent-three and exponent-four approaches, but uses genuinely new information about the four characters with a fixed kernel.

Write F(m)=floor((m+1)^2/4)+1, the least integer satisfying 4F(m)>=m(m+2)+4.

## 1. Quotient induction and finite cutoff

Suppose a counterexample of minimum cardinality m exists and let H=<S>=F_5^d, M=5^d. Aperiodicity in G implies aperiodicity in H. Every subset A of S has aperiodic Sigma(A), since any period would remain a period after Minkowski addition of Sigma(S minus A). In particular, there are at most two elements of S on each one-dimensional subspace: three of the four nonzero multiples of a fixed vector include an opposite pair, whose three sums together with their translate by the third vector fill the line. Thus 2m<M. Rank zero is trivial, rank one has m<=2 and satisfies the bound (two distinct nonzero elements have at least three sums). Assume d>=2. A basis extracted from S has 2^d distinct sums, so 2^d<F(m).

For every nonzero linear functional f:H->F_5, write a_f=|S intersect ker f| and k_f=m-a_f>0. The sequence of k_f nonzero quotient residues has at least min(5,k_f+1) subset sums: adjoining a nonzero residue to a proper nonempty subset of F_5 by a two-point Minkowski sum strictly increases its cardinality. Distinct quotient sums yield disjoint translates of Sigma(S intersect ker f). Minimality of m therefore gives

    min(5,k_f+1) F(a_f) < F(m).                           (1)

For k_f<=m/2 this is impossible. Indeed with a=m-k, k<=a, use F(a+1)<=2F(a), F(a+2)<=3F(a) for a>=2, and F(a+k)<=4F(a) whenever k<=a. These follow from the corresponding square inequalities and floor rounding (the first has only two small exceptions to the square inequality, directly checked). Hence k_f>m/2 for all f. Furthermore F(a_f)<5^(d-1): if a_f>0 the sumset is proper in its nontrivial generated subgroup inside the kernel, and if a_f=0 then F(0)=1<5^(d-1). Also 2a_f<5^(d-1) by the line bound.

Use normalized Fourier coefficients of the probability law P of the sum of independent Bernoulli(1/2) choices of each x in S. For a character indexed by f,

    hat P(f) = product_(x in S) (1+exp(2*pi*i*f(x)/5))/2.

If T_t=sum_(f != 0)|hat P(f)|^t, missing support gives 1<=T_1 by Fourier inversion at an omitted point; Cauchy–Schwarz and Parseval give |Sigma(S)|>=M/(1+T_2). Put K=min_f k_f. The maximum absolute one-element nontrivial factor is C=cos(pi/5)=(1+sqrt(5))/4<13/16. Thus T_1<=(M-1)/u, T_2<=(M-1)/u^2 where u=(16/13)^K>1. We get M>=u+1, and

    M/(1+(M-1)/u^2) >= u

since the cross-multiplied difference is u(u-1)(M-u-1)>=0. For m>=66, F(m)<=(16/13)^(floor(m/2)+1)<=u. To see the first inequality, check m=66,67 exactly and use 13 F(m+2)<=16 F(m) for m>=66; the latter follows from 13((m+3)^2+4)<=16((m+1)^2+1). All these arithmetic steps are kernel-checked in the accompanying Lean module. Hence m<=65 and d<=10 (2^d<F(m)<=2^11).

## 2. New bound: quadratic-residue imbalance across character kernels

For each of N=(M-1)/4 hyperplanes choose a nonzero f up to nonzero scalar multiples. Let b_f count the S-elements with f(x)=+/-1 and c_f those with f(x)=+/-2; put k_f=b_f+c_f and s_f=b_f-c_f. Multiplication by a nonsquare interchanges b_f,c_f, so s_f^2 is independent of the choice of f. Put D=cos(2*pi/5)=(sqrt(5)-1)/4<5/16. Then CD=1/4. The contribution of the four nonzero multiples of f to T_t, for t=1,2, is

    2(C^(t*b_f)D^(t*c_f)+C^(t*c_f)D^(t*b_f))
    = 4*2^(-t*k_f) cosh((t/2)log(C/D)*s_f).

For real z and 0<=v<=1, cosh(vz)<=1+v^2(cosh(z)-1), by its absolutely convergent nonnegative even-power series. Apply this with v=|s_f|/k_f and z=(t/2)log(C/D)k_f, then drop a nonnegative subtraction in the resulting upper bound. The orbit contribution is at most

    4*2^(-t*k_f) + (s_f^2/k_f^2) * 2(C^(t*k_f)+D^(t*k_f))
    <= 4*2^(-t*K) + (s_f^2/K^2)*2((13/16)^(t*K)+(5/16)^(t*K)).       (2)

The crucial new estimate is

    sum_hyperplanes s_f^2 <= 2m*5^(d-1).                    (3)

Proof: define epsilon(0)=0, epsilon(+/-1)=1, epsilon(+/-2)=-1. Then s_f=sum_(x in S) epsilon(f(x)). Sum its square over all linear functionals, including f=0 whose contribution vanishes. For linearly independent x,y the joint evaluations f(x),f(y) are uniformly distributed in F_5^2, so the cross term sums to zero. For proportional x,y=lambda*x, the sum equals 4*5^(d-1)*epsilon(lambda) (epsilon is the quadratic character). In particular each diagonal term is 4*5^(d-1); each off-diagonal ordered proportional pair is bounded by the same value. At most two elements occur on each line, so there are at most m such ordered off-diagonal pairs. Divide the resulting upper bound by four since every nonzero functional belongs to exactly one orbit of four with the same s_f^2. This proves (3). No independence of kernel counts is assumed.

Combining (2),(3),

    T_t <= (5^d-1)/2^(t*K)
           + 4m*5^(d-1)*((13/16)^(t*K)+(5/16)^(t*K))/K^2
         = num(m,d,K,t)/den(K,t),

where the exact positive integer denominator and numerator are

    den(K,t)=K^2*16^(t*K),
    num(m,d,K,t)=(5^d-1)*K^2*8^(t*K)
                 +4*m*5^(d-1)*(13^(t*K)+5^(t*K)).

## 3. Exact small-rank sieve

Let a=m-K be the number of terms in a maximizing kernel. Conditions (1), the kernel subgroup and line bounds, the span/rank bound, and the two Fourier inequalities imply all of the following necessary integer conditions:

    1<=m<=65; 2<=d<=min(m,10); 1<=K<=m; m/2<K;
    F(m-K)<5^(d-1); min(5,K+1)*F(m-K)<F(m);
    2(m-K)<5^(d-1); 2^d<F(m); 2m<5^d;
    den(K,1)<=num(m,d,K,1);
    5^d*den(K,2)<=(F(m)-1)*(den(K,2)+num(m,d,K,2)).

Here the comparison m/2<K uses integer floor division, which is equivalent since K is integer. The last line uses the counterexample integer upper bound |Sigma|<=F(m)-1. The Lean theorem small_sieve checks every triple in Fin 66 x Fin 11 x Fin 66 exactly by kernel reduction of decide, finding only d=2, m in {7,8,9}, K=m-2. No floating point, no enumerated groups or subsets, and no computationally unchecked inference are used in this numerical elimination.

## 4. Explicit plane argument, no group enumeration

A remaining counterexample lies in F_5^2 and has exactly two elements on the maximizing kernel line L. Their subset sums have size at least 3. Independently negate elements outside L so their quotient values in H/L=F_5 are 1 or 2. Negating individual indexed elements merely translates the total sumset, even when two indexed elements now coincide. Write b,c for the two multiplicities, b+c=m-2 in {5,6,7}. Rescale the quotient by a nonsquare, with additional sign changes if needed, to ensure b>=c. Choose a splitting H= L direct sum F_5. Each group consists of indexed elements with the same quotient coordinate and a multiset of L-coordinates of multiplicity at most two, because the original set had distinct elements and each normalized vector has at most two signed preimages.

For a multiset of length n with multiplicity at most two, write L_n(j) for a lower bound for the number of distinct sums of j of its indexed coordinates:

    L_n(0)=L_n(n)=1;
    L_4(2)=3;
    L_n(j)=ceil(n/2) otherwise, for 0<j<n.

For the ordinary bound take d0=ceil(n/2) distinct representatives, and by complement symmetry suppose j<=floor(n/2). Fix j-1 indexed terms outside those d0 representatives, which is possible because n-d0>=j-1; varying one selected representative gives d0 distinct sums. For n=4,j=2, if at least three values are distinct, fix an index outside three representatives; otherwise the multiset has two values u,v each twice, and 2u,u+v,2v are distinct in F_5. This proves every stated bound, including n=0.

For each quotient residue q, and every pair j,l with 0<=j<=b, 0<=l<=c, j+2l=q mod 5, the corresponding fiber of Sigma contains the sum of the two fixed-cardinality L-sumsets and the at-least-three-element Sigma(S intersect L). The Cauchy–Davenport theorem on the cyclic prime group L gives fiber size at least

    min(5, 1+L_b(j)+L_c(l)).

Take the maximum of this bound over matching j,l, and sum over all five disjoint fibers. Empty maximum is interpreted as 0. The exact values are:

| m | (b,c) | Lower bound |
|---|---|---:|
|7|(3,2),(4,1),(5,0)|20,22,23|
|8|(3,3),(4,2),(5,1),(6,0)|24,23,25,25|
|9|(4,3),(5,2),(6,1),(7,0)|25,25,25,25|

All are at least min(25,F(m)); the Lean theorem plane_sieve proves the finite statement directly using lists of the residue choices. For m=7,8 this contradicts failure of F(m)=17,21 respectively. For m=9 the sumset is all of H, contradicting aperiodicity. This completes the proof for arbitrary d.

## Formal evidence and scope

[ExponentFive112.lean](../sims/ExponentFive112.lean), exact Git blob deadb82f6e653e86234398ca4bd0893e0ae05280. Strict local Lean 4.36.0-rc2 run (--error=hasSorry) passed all eight printed declarations: plane_sieve, small_sieve, rank_cutoff, rank_one are axiom-free; need_equiv, quotient_cut, step_ratio, large_cutoff depend only on propext and Quot.sound. The finite scalar and plane arithmetic and the unbounded quotient/cutoff inequalities are formalized. The Fourier identities, residue imbalance second moment, analytic cosh bound and fixed-cardinality sumset bridge are mathematical proofs given above, not claimed end-to-end kernel formalized.

The earlier A21 exhaustive census includes rank two but is not used. Prior prime-order results and bounded searches for the exact conjecture/exponent-five case give no general exponent-five proof found; external priority remains HOLD pending independent scoped review. Request two distinct mathematical/source reviewers and review of novelty. Unrestricted BGGH remains open. Next extend the character-imbalance approach to p=7 and mixed exponents, or generalize the finite reduction to any bounded exponent.
