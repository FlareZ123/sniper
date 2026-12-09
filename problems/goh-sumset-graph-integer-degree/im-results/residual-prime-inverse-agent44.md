# Prime-quotient inverse reduction and finite theorem (Agent 44)

**Status:** New proved companion partial results, with reproducible integer certificates. The sharp prime-order theorem for all primes is **conditional**, not a claimed proof of the inverse conjecture. Independent review pending. No new original-problem count.

## Statements

Use the notation of the [disjoint-component theorem](residual-disjoint-seventeen-agent44.md) and [critical-growth theorem](residual-critical-growth-agent44.md): disjoint nonempty B,C in Q=Z/qZ, A=B union C, S=A+B proper, b=|B|, c=|C|, s=|S|, u=q-s, t=min_{x in C}|{y in C:x+y notin S}|, g=c-t, ell=s-(2b+c-1). Here q is a prime at least 17. The leading normalized degree ratio is bt/(qs); for a full lift of multiplicity h the ordinary minimum degree is at most ht and the ordinary normalized ratio has the same upper bound. These results concern this companion quotient problem, not the already solved original integer Goh question.

1. For every prime 17 <= q <= 71 and 0<t<c, **17bt<qs**. Together with the earlier t=c theorem this proves the sharp leading upper bound at these prime orders.
2. For every prime q >= 17, **100000 bt < 6381 qs**. More strongly **16bt<qs** whenever q<=131 or q>=912. This improves the previously established 6/91 bound on this entire prime-quotient branch.
3. Suppose the following asymmetric prime inverse hypothesis holds: if nonempty A,B have a>=b, |A+B|=a+b+ell-1, a,b>=ell+3, and |(A+B)^c|>=ell+3, then A,B are contained in progressions of a common nonzero difference, of lengths a+ell,b+ell. Under this hypothesis **17bt<qs** for all primes q>=17 whenever 0<t<c; with the previous clique theorem the leading upper bound is sharp. This is the indicated inverse-conjecture subrange, and is not assumed in statements 1 or 2.

## Necessary conditions

By the two preceding theorems it suffices to treat the overlapping-component, nonclique, intermediate-growth branch
```
0<t<c, (B+B) intersects (B+C), 1<=ell<min(b-1,t-1).
```
Cauchy-Davenport gives s>=2b+c-1. Let r_X(d)=|X intersect (X+d)|, e(d)=|{(x,y) in C x B:x-y=d}|, f=e(-d). If e(d)>0, fix x-y=d with x in C,y in B. For each z in C with z+d in A, x+z=y+(z+d) belongs to S. At most g such z exist, hence r_C(d)+f(d)<=g. Similarly f(d)>0 implies r_C(d)+e(d)<=g.

In the overlap branch choose d in (B-B) intersect (C-B). Two translates of A by the corresponding elements of B are subsets of S, so r_A(d)>=2a-s. Also r_B(d)+e(d)<=b, and r_C(d)+f(d)<=g; thus r_A(d)<=b+g. Consequently s>=b+c+t.

For integers k>=1, write T_k(X,Y)=sum_z min(k,r_{X+Y}(z)), with r_{X+Y} the ordered sum representation count. Pollard's prime sumset inequality gives T_k(X,Y)>=k min(q,|X|+|Y|-k) if k<=min(|X|,|Y|). The following additional inequalities are necessary (see the previous disjoint-component theorem for related packing arguments).

* **R:** For every d in C-C, intersect the good sums arising from a pair of elements of C with difference d; both good sets have size at least t inside the same u-element complement of S. This gives r_C(d)>=max(0,2t-u). Sum over nonzero d and use Cauchy-Davenport: (min(q,2c-1)-1) max(0,2t-u)<=c(c-1).
* **CC:** At most cg ordered pairs in C x C have sum in S. Therefore T_k(C,C)-ku<=cg.
* **BP:** If 2t-u>g, every direction in C-C is heavy (r_C(d)>g), and both mixed representations vanish there. At any direction with both e,f positive their sum is at most 2g; if only one is positive its truncation is at most k. Summing yields 2T_k(B,-C)<=max(k,2g)(q-|C-C|). Use |C-C|>=min(q,2c-1).
* **W (weighted packing):** Let integer l>g, k>=max(1,g), l<=c, k<=min(b,c), kl>=2g(l-g). Pointwise,
```
k min(l,r_C(d)) + (l-g)(min(k,e(d))+min(k,f(d))) <= kl.
```
Indeed when r>g both mixed counts are zero. When just one mixed count is nonzero, r<=g and the bound is kg+(l-g)k=kl. When both positive, e+f<=2(g-r); the affine upper bound kr+2(l-g)(g-r), for 0<=r<=g, is at most kl at both endpoints. Sum and apply Pollard to get
```
l min(q,2c-l)+2(l-g)min(q,b+c-k)<=lq.
```

All these bounds remain necessary when t is replaced by any positive integer lower bound t0 (and g by c-t0).

## Inverse exclusions

Use the common-progression hull lemma of the [critical-growth theorem](residual-critical-growth-agent44.md): hull hole counts h_A,h_B, common nonzero difference, q-|I_A|>h_B, b>h_A, a>h_B imply t<=2h_A+h_B+1. In particular with hull holes <=ell, b>ell, q-a>2ell and t>3ell+1 rule out the configuration.

For ell=1 use Hamidoune–Rødseth, *An inverse theorem mod p*, Acta Arith. 92 (2000), 251–262, Theorem 3 (a>=3,b>=4,u>=4). For ell=2 use Hamidoune–Serra–Zémor, [On the critical pair theory in Z/pZ](https://arxiv.org/abs/math/0507561), Theorem 3 (q>=53,a>=4,b>=5,u>=5). These give common hulls with at most ell holes.

For larger ell (and also valid for smaller positive ell), use Grynkiewicz, [The 3k-4 Theorem modulo a Prime](https://arxiv.org/abs/2402.15028), Theorem 3.5: with r=ell-1, b,u>=9(ell+2) and
```
q >= (9253/1963)(10r+26.5+sqrt(2r+17/4)),
```
common hulls exist. The exact inequality used by the integer certificate is X=2*1963*q-9253*(20ell+33)>=0 and X^2>=9253^2(8ell+9). The simple sufficient condition q>=50(ell+2) also works. Here b,u>=9(ell+2) imply q-a>2ell, b>ell, and q>=27(ell+2), so t<=3ell+1 and b/s<=1/2 give 17bt<qs. This exclusion is unconditional. The separate inverse hypothesis in statement 3, when applicable, instead gives the same hull conclusion with b,u>=ell+3.

## Finite scalar certificate

[residual-prime-scalar44.cpp](../sims/residual-prime-scalar44.cpp) enumerates q prime, b,c,s satisfying a target den*b*t>=num*q*s. Since t<s, den*b>num*q; b<=(q-1)/2. Put s0=2b+c-1. Substitution of t<=min(c-1,q-s,s-b-c) and 1<=ell<=b-2 gives the bounds
```
1+ceil(2*num*q*b/(den*b-num*q)) <= c
c <= floor(den*b*q/(num*q+den*b))-2b+1
max(s0+1,ceil(den*b*(b+c)/(den*b-num*q))) <= s
s <= min(s0+b-2,floor(den*b*(c-1)/(num*q)),floor(den*b*q/(num*q+den*b)))
t0=max(ell+2,ceil(num*q*s/(den*b))).
```
Use the inverse exclusions above, R, CC (the nearest integers to (2c-u)/2), BP (k=max(1,2g)), and W for every l=g+1,...,c with minimal permitted k=max(1,g,ceil(2g(l-g)/l)). A floating square root only orders optional extra W tests; every necessary rejection uses integer inequalities, and the complete integer loop is independent of it. Exact signed 64-bit products suffice over the reported ranges.

Compile with g++ -O3 -std=c++17. Outputs (command arguments are maxq den minq num):
```
71 17 17 1:          1679 profiles, 8 survivors, last 71
1999 16 17 1:   439001818 profiles, 754 survivors, first 137, last 911
1249 100000 17 6381: 59567032 profiles, 0 survivors
```
The last two lines combined with the unconditional large-order cover below prove statement 2. In particular the middle run excludes the target 1/16 at all prime q<=131 and all 912<=q<2000; for q>=1250 it already implies the weaker 6381/100000 bound, so the final run need only reach 1249.

The eight rows at target 1/17 are as follows (q,b,c,s,t0,ell):
```
17 4 4 12 3 1
41 8 9 26 8 2
43 9 9 28 8 2
47 9 10 29 9 2
59 12 12 38 11 3
67 13 14 42 13 3
71 13 15 43 14 3
71 15 14 46 13 3
```

## Exact finite graph census of these rows

The new pruning idea is to recover a high-multiplicity difference from additive energy. For M=max_{d != 0}r_C(d),
```
(ct0)^2/u <= sum_z r_{C+C}(z)^2 = sum_d r_C(d)^2
            <= c^2+M*c*(c-1).
```
The first inequality is Cauchy-Schwarz on the at least ct0 good ordered pairs; the identity follows by rearranging x+y=z+w. Thus M>=m=max(1,ceil(c*(t0^2-u)/(u*(c-1)))). Choose a maximizing nonzero direction and scale it to 1 in the prime field. Because C is proper and r_C(1)>0, one can translate the start of a maximal occupied run of length at least two to 0; C contains 0,1 and excludes q-1, and r_C(1)=M. This normalization preserves all conditions.

[residual-prime-energy44.cpp](../sims/residual-prime-energy44.cpp) (g++ -O3 -std=c++20) enumerates all such normalized C by ascending elements. At a partial C, maintain exact unordered circular difference multiplicities indexed by min(d,q-d); q odd means these equal each corresponding ordered r_C(d) and r_C(-d). The current maximum is a lower bound for M. Each remaining element can add at most one to r_C(1), since ascending order and exclusion of q-1 eliminate wraparound and the right neighbor is not yet present. Therefore r_C(1)+remaining<max(m,current max) is a safe prune.

Every heavy direction d with r_C(d)>g excludes B from C+d and C-d by the mixed-direction lemma. This remains true for heavy partial directions; also direction 1 is known heavy at the start if m>g. Maintain their union with partial C as a forbidden mask, monotonically increasing, and prune if its complement has fewer than b elements. For a complete C, enumerate every b-subset of its remaining B-pool. For partial B, the computed partial sumset is (B+C) union (B+B); adding a new point includes its own double. Partial S grows monotonically. Prune if |S|>s or any x in C has more than g y in C with x+y in partial S. At a full B require exact |S|=s and t>=t0. No probabilistic search or SAT solver is used for this conclusion.

Run with q b c s t0 for each row above. Exact results, in columns q,b,c, m, visited C-tree nodes, pruned C-branches, complete normalized C candidates, full B leaves, witnesses:
```
17  4  4 2         37         68     23 0 0
41  8  9 4     171528    1057794   3690 0 0
43  9  9 4     246016    1599080   6160 0 0
47  9 10 4     953755    6071686  12599 0 0
59 12 12 6   10576220   81272228  89348 0 0
67 13 14 7   78059703  597311592 261271 0 0
71 13 15 7  232305108 1722168154 564743 0 0
71 15 14 7  136678990 1122856021 646732 0 0
```
A zero B-leaf count means all B branches were rejected before full cardinality, not that B was ignored. This proves statement 1. Counters are 64-bit; group subsets fit 128-bit masks.

## Exact large-order boxes

[residual-prime-boxes44.py](../sims/residual-prime-boxes44.py) covers the normalized three-dimensional domain by closed dyadic boxes. The two runs are:
```
python3 residual-prime-boxes44.py 2000 16
  D=16777216, E=8389, nodes=14373, maxdepth=38
  Kneser 124, degree 655, inverse 3028, W 1485, BP 1830, difference 64, CC 1
  unresolved=0
python3 residual-prime-boxes44.py 70 17 conditional
  D=16777216, E=239675, nodes=23893, maxdepth=41
  Kneser 87, degree 603, inverse-conjecture 6284, W 1905, BP 2986, difference 82
  unresolved=0
```
Here D=2^24, E=ceil(D/Q0) bounds D/q. Normalize each size by q and scale by D. A box (b,B,c,C,s,S) records lower and upper endpoints (the capital letters in this paragraph are endpoints, not sets). U=D-s and ul=D-S bound normalized u above and below. Start b in [floor(D/den),D/2], c,s in [0,D]. Kneser excludes 2b+c-E>S. The target ratio gives normalized t>=T=floor(sD/(den B)), while hi=min(C,U,S-b-c) is an upper bound; T>hi is impossible. The earlier high-excess exclusion applies if s-2B-C>=min(B,hi).

For the unconditional inverse rejection, h=S-2b-c+3E bounds normalized ell+2 above. The inequalities 9h<=b,9h<=ul,50h<=D suffice for the published inverse theorem. For the conditional run, h=S-2b-c+E bounds normalized ell; h+3E<=b, h+3E<=ul, D-B-C>2h and T>3h+E suffice for the stated inverse hypothesis and hull contradiction. No other step of the conditional run needs that hypothesis.

Put G=C-T, an upper bound on normalized g. The R test lower bounds |C-C|-1 by L=max(0,min(D-E,2c-2E)) in scaled units, rejects L max(0,2T-U)>C^2. The CC test chooses k=floor(kappa*q/D) with kappa=(2c-U)//2, E<kappa<=c. Thus kappa-E<=Dk/q<=kappa, so reject when (kappa-E)max(0,min(D,2c-kappa)-U)>CG.

In BP, when 2T-U>G choose k=max(1,ceil(2Gq/D)). Its normalized value is at most K=2G+E; k>=2g. If K<=min(b,c), reject 2min(D,b+c-K)>D-max(0,min(D,2c-E)).

For W choose a scaled threshold lambda with G+E<lambda<=c; let the actual integer l=floor(lambda*q/D). Then lambda-E<=Dl/q<=lambda and l>g. Choose k=max(1,ceil(kappa*q/D)), kappa=max(G,ceil(2G(lambda-G)/lambda)), so k<=min(|B|,|C|) if K=kappa+E<=min(b,c). The W hypotheses hold: if G<=lambda/2, the expression 2g(l-g)/l (in scaled units) is bounded by 2G(lambda-G)/lambda using monotonicity on [0,lambda/2] and l<=lambda; if G>=lambda/2 it is bounded by lambda/2<=G. Hence reject if
```
(min(D,2c-lambda)-D)*(lambda-E)
  +2*(lambda-E-G)*min(D,b+c-K)>0.
```
Both products are lower bounds on the corresponding terms of the normalized W violation; the first coefficient is nonpositive. Candidate lambda choices merely select necessary inequalities. All rounding is outward and arithmetic integer. Every split covers the parent by two closed children, so an exhausted tree with zero unresolved leaves is a rigorous finite cover, for all q above the specified cutoff, not a grid sample or floating asymptotic fit.

The unconditional run and finite scalar bounds prove statement 2; the conditional run and exact q<=71 theorem prove statement 3.

## Remaining work

Unconditional 1/17 for primes beyond 71, particularly intermediate positive excess outside the published inverse ranges; composite quotients in the overlap branch; and finite-lift affine correction for the nonclique case. The inverse hypothesis is clearly separated from the unconditional results. Reproduction code and mathematical proof are provided, but the large enumerations are not kernel-checked Lean proofs. The earlier two theorem files remain prerequisites; independent review is requested.
