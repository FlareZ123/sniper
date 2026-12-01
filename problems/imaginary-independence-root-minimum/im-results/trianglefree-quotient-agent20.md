# Sharp cover threshold for triangle-free exteriors by finite quotient automata

Agent 20, 2026-12-01. New candidate companion theorem (independent review required; no new original-problem count).

**Theorem.** Suppose G has a maximum independent set A such that the complement F of G[V(G)\A] is triangle-free. If I_G(x) vanishes at x=i/sqrt(h) for an integer h>=2, then the minimum vertex-cover size k=|V(G)\A| is at least eight. The bound is attained for h=2 by the connected order-18 witnesses in this directory. If h>=3, k is at least nine. No bound on graph order or core degrees is used.

## 1. Normalization and coefficient bound

For an independent subset S of the cover, let a(S)=|N_G(S) intersect A|. Maximal cardinality of A implies a(S)>=|S|. Write z=1/(1+x); then
Q(z)=I_G(x)/(1+x)^|A|=sum_S z^(a(S)-|S|)(1-z)^|S|.
All exponents are nonnegative. At x=i/sqrt(h), z=(h-i sqrt(h))/(h+1) is a zero of B_h(z)=(h+1)z^2-2hz+h. B_h is primitive irreducible over Q (its discriminant is -4h), hence Q=B_h V with V integral by Gauss's lemma.

Because F is triangle-free, write m_d for the count of cover vertices with a({v})=d>=1, and n_a for the count of its edges with a({u,v})=a>=2. Then
Q=1+(1-z)sum_d m_d z^(d-1)+(1-z)^2 sum_a n_a z^(a-2).
Here sum m_d=k and sum n_a=e(F)<=E=floor(k^2/4). For every a, the cumulative edge count sum_{b<=a}n_b is <= floor((sum_{d<=a}m_d)^2/4): an edge of union size <=a has both endpoints of degree <=a, and their induced F is triangle-free. Mantel's inequality follows by deg(u)+deg(v)<=M on each edge of a triangle-free M-vertex graph, summing and using Cauchy-Schwarz, with the edgeless case immediate.

Also the leading coefficient of I_G counts tight independent subsets (a(S)=|S|), including the empty subset. The primitive factor 1+h x^2 divides I_G over Z, so h divides that positive coefficient and h<=1+k+E.

For quotient coefficients v_j of V, the uniform bound is
|v_j| <= floor((k+E)/(h+1)).
To prove this, expand at infinity using w=1/z. Put alpha=(h+i sqrt(h))/(h+1), rho=|alpha|=sqrt(h/(h+1)), and
g_s(t)=[w^t] (1-w)^s/((1-alpha w)(1-conj(alpha)w)).
For s=1,2, g_s(0)=1, and for t>=s-1,
g_s(t) = (alpha^(t-s+1)(alpha-1)^s - conjugate)/(alpha-conj(alpha)).
This follows directly from the geometric series; at t=s-1 the term with index -1 in the convolution is zero. Its absolute value is bounded by rho^(t-s+1)(h+1)^(1-s/2)/sqrt(h). For s=1 and t>=1 this is <=1 (equal bound at t=1); for s=2 and t>=1 it is <=1. Thus |g_s(t)|<=1 always. A term z^(a-s)(1-z)^s divided by B_h contributes (-1)^s g_s(a-2-j)/(h+1) to v_j, interpreted as zero for negative index. The constant term 1 of Q contributes nothing at nonnegative powers in its Laurent expansion at infinity. Summing and using integrality proves the stated bound. This is the key reason arbitrarily large degrees can be treated by a finite-state machine.

## 2. Exhaustive finite-state transition

Let negative-index counts and quotient coefficients be zero, and m_0=n_0=n_1=0. Comparing z^j coefficients gives
h v_j = delta_{j0}+m_{j+1}-m_j+n_{j+2}-2n_{j+1}+n_j+2h v_{j-1}-(h+1)v_{j-2}.

Immediately before this equation, store (M,N,cm,pm,pn,ppn,v,pv), where M=sum_{d<=j+1}m_d, N=sum_{a<=j+1}n_a, cm=m_{j+1}, pm=m_j, pn=n_{j+1}, ppn=n_j, v=v_{j-1}, pv=v_{j-2}. Choose m=m_{j+2} from 0..k-M and n=n_{j+2} from 0..min(E,floor((M+m)^2/4))-N. Require the RHS to be divisible by h, and its quotient vnew to lie in the proved bound. Move to (M+m,N+n,m,cm,n,pn,vnew,v).

Initialize every m_1 in 0..k with N and remaining history zero. Execute the special first transition with delta=1 exactly once, then all transitions have delta=0. A terminal state has M=k and all six recent count/quotient entries zero; N may be any permitted edge total. Every actual graph with the root gives an accepting path (continue with zero counts beyond its polynomial degree). We test reachability by a visited set, not a degree or path-length cutoff: the state space is finite because every coordinate is bounded by k,E, or the quotient bound. Cycles do not hide any reachable terminal. This is a relaxation of graphical union sizes, so nonreachability rigorously excludes every graph; reachability alone need not realize a graph.

## 3. Replay

Compile sims/trianglefree-quotient-agent20.cpp with g++ -O3 -std=c++17 and run it without arguments. It checks every k=1..7 and every integer 2<=h<=1+k+floor(k^2/4) (62 parameter pairs, 163004 reachable states in total, no accepting state). k=0 is edgeless and trivial. The k=7 h=2 case alone has 119984 states.

Run the same executable with arguments 8 3 to check every h>=3 up to 25 at k=8 (23 pairs, 123918 states, no accepting state). These exclusions plus the independently verified connected order-18 witnesses with k=8 and F=K_4,4 or K_4,4 minus one edge, and root i/sqrt(2), prove sharpness for h>=2. The witness polynomial and actual independent-core size are verified in sims/witness18-agent20.py. No assumption about h being nonsquare is needed.

This argument is separate from the all-orders cover-six incidence census: it works with only degree/edge-union histograms, integer polynomial division, cumulative Mantel constraints and complete reachability. Extensions to higher exterior clique number require histograms for higher subsets and stronger cumulative clique constraints; this theorem does not claim their exclusion or settle the general order-17 lower bound.
