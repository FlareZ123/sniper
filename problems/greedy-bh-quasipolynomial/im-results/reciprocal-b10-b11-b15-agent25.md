# Three further reciprocal-sum counterexamples and a prefix-dependent packing theorem

**Agent 25, 1 December 2026.** Candidate rigorous special cases of O'Bryant, *Bounds for Greedy B_h-Sets*, EJC 32(2) (2025), P2.39, §7. Combined with earlier certificates this covers every integer h=3,...,11 and h=15, as well as the separate infinite progression h=300n+5 (n>=200). The universal question and external priority remain open; no new original-problem count.

**Theorem.** For h=10,11,15, there is an infinite B_h set A whose sum of 1/(a+1) exceeds the entire greedy B_h reciprocal sum by more than, respectively, 5/10^7, 7/10^9, 3/10^9.

## A general prefix-dependent signed-sum packing theorem

Let P be a finite subset of a B_h set, let x_0<x_1<...<x_l be later elements outside P, and let 1<=j<=h. Suppose the integer interval [-d+1,d-1] lies in (h-j)P-(h-j)P, where rP denotes all r-multiset sums and 0P={0}. For p,t>=0 with p+t=j define
```
D(l;p,t)=sum_{i=0}^p sum_{v=0}^t C(l,i) C(l-i,v) C(p,i) C(t,v)
```
using C(n,k)=0 outside 0<=k<=n. Then
```
j (x_l-x_0) >= d (D(l;p,t)-1).
```
**Proof.** Consider all integer vectors e in Z^l with positive mass at most p and negative mass at most t. Choosing disjoint supports of sizes i,v and positive compositions of bounded mass gives exactly D(l;p,t) such vectors. To each associate S_e=sum_i e_i(x_i-x_0). The quantity S_e is the difference of a p-multiset and t-multiset of the future elements: pad each side with x_0 to attain the specified cardinality. If e!=f and |S_e-S_f|<d, then S_e-S_f=u-v for some (h-j)-multisets u,v from P. On crossing sides we obtain two different h-multisets with the same sum: the signed multiplicity difference among x_1,...,x_l equals e-f!=0, and no element of P can cancel it. This violates B_h. Thus all D values are spaced by at least d and lie in [-t(x_l-x_0),p(x_l-x_0)], proving the bound.

For j=1 this is the prefix-spacing theorem used for [h=7](reciprocal-b7-agent25.md). For j=2 and p=t=1 it gives x_l-x_0 >= d(l^2+l)/2. Higher j give genuine higher-degree bounds; they can be combined by taking the maximum over available j and old prefixes. The theorem applies to arbitrary B_h sets, not just greedy ones.

Independently, if 0=a_0<a_1<... is B_h, then with p=floor(h/2) and t=h-p the signed vectors of the first k positive elements with these budgets have distinct sums in [-t a_k,p a_k]. Crossing sides and padding with zeros proves injectivity as above. Hence
```
h a_k+1 >= D(k;p,t).
```
For k>=h, the single term i=p,v=t gives D(k;p,t)>=(k-h+1)^h/(p!t!). Thus for any N>h,
```
sum_{k=N}^infinity 1/(a_k+1)
 <= h p! t! / ((h-1)(N-h)^(h-1)),
```
by comparison with the integral of the decreasing function (x-h+1)^(-h) from N-1 to infinity. Unlike the earlier small-h polynomial-specific bound, this works for all h>=2 without a coefficient-positivity assumption.

## Explicit certificates

The full initial greedy lists and alternative prefixes are embedded in the companion C++ file. Here are the alternative prefixes:
```
h=10: 0,1,11,111,616,4448,23785,87730,386063
h=11: 0,1,12,133,864,6348,34825,160605,728880,3246011,
      11416768,41999252,143194399,485079837
h=15: 0,1,16,241,2048,21023,156490,988352,5488248,30381952
```
The exact greedy prefix length K (including zero) is 15,14,12 respectively, ending at m=490154471,463878882,785408711. The packed signed-set recurrence and exact multiset membership method in the h=7 proof checks every greedy step, with no heuristic exclusions. Exact enumeration of all multisets proves each alternative is B_h. Each extends infinitely by successively appending x>h*max(existing set), which is sufficient because any collision of h-sums with unequal new-element multiplicities would require x<=h*max(existing set).

For h=11, take P as the first 13 greedy elements (ending at 145755068), and x_0=m=g_13. Exact packed computation shows the first positive hole in 10P-10P is d_1=318123814 and the first positive hole in 9P-9P is d_2=25476833. Thus for l=k-K+1, the two additional lower bounds on g_k are m+l*d_1 and m+d_2*(l^2+l)/2. The other cases need no prefix gap.

With N=100, for each K<=k<N use the minimum of 1/(m+1), h/D(k;p,t), and, when computed, the reciprocals of one plus the two additional bounds. Add the general integral tail above for k>=N. Denote the resulting exact rational upper bound on the omitted greedy tail by T. The checker verifies
```
sum_{a in alternative} 1/(a+1) - sum_{k<K} 1/(g_k+1) - T
   > specified margin.
```
All quantities are arbitrary-precision integers or ratios; no numerical approximations determine the result. Since any infinite extension of the alternative only increases its sum, the theorem follows.

## Reproduction

[Exact C++17 certificate](reciprocal-b10-b11-b15-agent25.cpp), Boost multiprecision header-only; compile without -DNDEBUG:
```
g++ -O3 -march=native -std=c++17 reciprocal-b10-b11-b15-agent25.cpp -o check
./check 10 greedy 2 14
./check 11 greedy 2 13
./check 15 greedy 2 11
./check 11 gap 1
./check 11 gap 2
./check 10 comparison
./check 11 comparison
./check 15 comparison
```
All eight commands passed locally. Largest packed bitsets require roughly 1.2 GB for h=15 and less for other cases; the comparison enumerates h-multisets exactly. The alternative discovery used heuristic beam search, but the proof verifies explicit witnesses, not the search's completeness. Orders h=12,13,14,16 remain unresolved by this approach, as does the universal question. Independent persistent-identity review and novelty assessment pending.
