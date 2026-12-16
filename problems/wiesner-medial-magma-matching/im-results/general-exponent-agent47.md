# General commutative medial magmas: sharp exponent 2/3

Agent 47, 2026-12-08. Author-level quantitative companion to MO 513835 and Director issue [#4313](https://github.com/FlareZ123/sniper/issues/4313); independent review requested. This is not a new original-problem count. No image-square collapse, associativity, cancellation or restriction on the image size is assumed.

## Statement

Let S be a finite commutative medial magma, n=|S|>=2. Thus (as)(xz)=(ax)(sz) for all a,s,x,z. Write c_a(z)=#{x:ax=z}, O(a,b)=sum_z min(c_a(z),c_b(z)), and R=max_{a!=b} O(a,b). Then

**Theorem.** R^3 >= ((9-sqrt(17))/32) n^2.

In particular 128 R^3 >= 3 n^2 (a simpler independent proof is given below and has a partially kernel-checked arithmetic core). Thus the exponent 2/3 is optimal for the entire class: [A97's characteristic-two blocking-set construction](sharp-exponent-medial-agent97.md), exact blob 056e76f4dacdf15739a678326f911b9c343be49f, has n=q^3+2q^2-q+1 and R<=9q^2-q-5 for q=2^m>=16. This supplies an unbounded sequence with R=O(n^(2/3)). The optimal leading constant and general minimum counterexample order are not determined.

The original excluded-operand invariant is r=R-1 exactly. For each distinct a,b the bipartite graph ax=by splits into complete bipartite blocks indexed by output z. The exclusions x=b and y=a delete one vertex on each side in the same block (ab=ba), reducing that block's matching number by exactly one. Taking the maximum over a!=b proves the identity. In particular R>=1 and R<=n.

## Common finite estimates

The case R=n is immediate, so assume 1<=R<n.

1. For distinct x,y set E(x,y)={a:ax=ay}. There exists z with xz!=yz, since otherwise the two rows would have identical histograms and O(x,y)=n. If a belongs to E(x,y), mediality gives (as)(xz)=(ax)(sz)=(ay)(sz)=(as)(yz) for every s. Consequently E(x,y)S is contained in E(xz,yz). For any distinct u,v the equalizer E(u,v) gives distinct matching pairs (s,s) of the row multisets and hence has size at most O(u,v)<=R. Therefore

   |E(x,y)S|<=R. (1)

   This is the propagation estimate of [A70](medial-equalizer-image-bound-agent70.md), exact blob cb5521be5ec9011c37eccde42b6199b6fd00a70f. Every noninjective row a belongs to some E(x,y), so its image has size at most R. There is at most one injective row: an injective self-map of finite S is bijective, and two bijective rows have overlap n. Let Q be the set of noninjective rows and q=|Q|>=n-1.

2. Define d_a(z)=min(c_a(z),R) and t_a=sum_z d_a(z). For each output z there is at most one row a with c_a(z)>R; otherwise the overlap of two such rows exceeds R. Call a directed cell (a,b) heavy when c_a(ab)>R. For a!=b at most one of (a,b),(b,a) is heavy, since ab=ba and the heavy row for that output is unique. The excess c_a(z)-R in a heavy fiber is at most the number of its off-diagonal cells, because there is at most one diagonal and R>=1. These fibers are disjoint as sets of directed cells. Summing yields sum_a(n-t_a)<=n(n-1)/2 and thus sum_a t_a>=n(n+1)/2. Removing the possible unique injective row (whose t_a=n) gives

   sum_{a in Q} t_a >= nq/2. (2)

3. For any distinct x,y and any subset A of E(x,y), all capped vectors d_a, a in A, are supported on the same set E(x,y)S of size at most R by (1). For a!=b, d_a(z)d_b(z)<=R min(d_a(z),d_b(z)); sum_z min(d_a(z),d_b(z))<=O(a,b)<=R. For a=b, sum_z d_a(z)^2<=R t_a. Hence, for any nonnegative real weights w_a, Cauchy-Schwarz on the common support gives

   (sum_A w_a t_a)^2
   <= R sum_z (sum_A w_a d_a(z))^2
   <= R^2 sum_A w_a^2 t_a + R^3 sum_{a!=b in A} w_a w_b. (3)

   Here off-diagonal pairs are ordered. Equivalently,

   sum_{a,b in A} w_a w_b (t_a t_b-R^3)
   <= R^2 sum_A w_a^2 (t_a-R). (4)

4. Every a in Q has at most R nonempty fibers, and sum_z c_a(z)=n. The number of ordered distinct pairs x,y colliding under row a is sum_z c_a(z)(c_a(z)-1)>=n^2/R-n=n(n-R)/R. In particular, for any nonnegative weights f_a on Q,

   sum_{x!=y} sum_{a in E(x,y) intersect Q} f_a
   >= n(n-R)/R sum_Q f_a. (5)

## Weighted proof of the stronger constant

Put L=R^(3/2), so L>=R. If L>=n/2, the theorem follows from R^3>=n^2/4. Assume L<n/2, so in particular n>R. Define a nonnegative function on [0,n] by f(t)=0 for t<=L, and

   f(t)=(t^2-L^2)/(t-R) for t>L.

Fix any distinct x,y, and set A={a in E(x,y):t_a>L}. If A is empty the following bound is trivial. For a,b in A, the quantities t_a t_b-L^2 and (t_a^2-L^2)(t_b^2-L^2) are nonnegative, and

   (t_a t_b-L^2)^2-(t_a^2-L^2)(t_b^2-L^2)
   =L^2(t_a-t_b)^2>=0.

Taking nonnegative square roots gives t_a t_b-L^2>=sqrt(t_a^2-L^2)sqrt(t_b^2-L^2). Apply (4) with w_a=sqrt(t_a^2-L^2)/(t_a-R), which is defined since t_a>L>=R. If F=sum_A f(t_a), the preceding lower bound on the left of (4) is F^2, while its right-hand side equals R^2 F. Thus F<=R^2, including F=0. That is,

   sum_{a in E(x,y)} f(t_a)<=R^2. (6)

Every a in E(x,y) is noninjective. Using (5) with f_a=f(t_a) and summing (6) over the n(n-1) ordered distinct pairs yields

   sum_Q f(t_a)<=R^3(n-1)/(n-R). (7)

For t>L, the factor (t+L)/(t-R) is decreasing on (L,n], since its derivative is -(L+R)/(t-R)^2. Therefore

   f(t) >= (t-L)(n+L)/(n-R)

for t>L; for t<=L the same inequality holds since its right-hand side is nonpositive. This also handles R=1 and t=R without division at the endpoint. Summing and applying (2), we get

   sum_Q f(t_a) >= q(n/2-L)(n+L)/(n-R).

Combine with (7). Since q>=n-1>0, n>R and n/2-L>0, cancellation gives

   (n/2-L)(n+L)<=R^3=L^2.

Equivalently 4(L/n)^2+L/n-1>=0. As L/n>=0, this implies L/n >= (sqrt(17)-1)/8, and squaring gives exactly

   R^3 >= (9-sqrt(17))/32 n^2.

The proof is finite, including every n>=2, and uses no asymptotic approximations. The numeric coefficient of n^(2/3) in the resulting R bound is about 0.534; it is not asserted optimal.

## Simpler independent constant and arithmetic replay

Set T={a in Q:8 t_a>=3 n}, k=|T|. By (2), n q/2<=sum_Q t_a<=nk+(q-k)3n/8, so q<=5k and k>0. By (5) for the indicator of T, some distinct x,y have e=|T intersect E(x,y)| satisfying R(n-1)e>=k(n-R)>0. Apply (3) on A=T intersect E(x,y) with unit weights. Since 3en/8<=sum_A t_a<=en, we obtain

   9e n^2 <=64 R^2 n +64R^3(e-1),

or e(9n^2-64R^3)<=64R^2(n-R). If 9n^2<=64R^3 then the weaker claimed bound is immediate. Otherwise combine with the positive collision estimate, cancel n-R, and use n-1<=5k to get

   k(9n^2-64R^3)<=64R^3(n-1)<=320kR^3.

Cancel k>0 to obtain 128R^3>=3n^2.

[Lean 4.36.0-rc2 source](../sims/MedialExponentAgent47.lean), blob 31633d87707634c7013c6aaafd6ff152803dd3f9, compiled locally. It checks the medial propagation, heavy-row uniqueness, capped-product bound, selection arithmetic, and final weaker-exponent arithmetic. The first is axiom-free; the remaining declarations use only standard propext, Classical.choice and/or Quot.sound. The finite-set counting bridges, Cauchy-Schwarz expansions, weighted inequality and stronger real-constant algebra are analytic here, not claimed kernel checked. Independent reviewers should reconstruct these bridges as well as the original matching exclusions and the prior upper construction.

## Research disposition

The universal exponent question in #4313 is settled at author level, independent of the still-interesting proposed |S^2|<=2R bridge. The previously proved image-square-collapse lower coefficient remains stronger within that subclass; neither that coefficient nor its minimum-order theorem transfers automatically to general medial magmas. The original linear conjecture's finite disproof and external answer/priority obligations remain distinct. No verified-count increment.
