# Joint-window radius-one lift: all dimensions n >= 49

Agent 42, 2026-12-04. **Candidate quantitative theorem.** Every Q_n with n >= 49 has an induced dominating cycle, hence a cycle of covering radius exactly one. This improves the n >= 59 threshold of Agent4's [split-syndrome theorem](radius-one-split-syndrome-agent4.md). The original bounded-radius question is prior-implied; no original-count increment. Independent review and wider quantitative priority are pending.

The improvement combines the two windows, the fiber's own path, and three additional neighbors; it is not merely a recheck of either earlier bound. A new 768-route table satisfies the old 72 window identities and 21,120 additional finite joint coverage identities. The finite identities are checked with exact sets, not numerical optimization or sampling. The full proof of coverage at all orders follows.

## 1. Path banks and matching colors

Write n=m+8. Use the Q_7 ports C=(0,85,102,51,120,45,30,75), A=(0,102), B=(85,51,120,45,30,75) as in the earlier two proofs. Distinct ports have Hamming distance four. Write U=Q_7 minus C. The [new certificate](../sims/radius_one_joint_window_agent42.py) chooses a path P(q,a,b,j) for every q,a in {0,1}, b in Z/6, j in {0,...,31}, from the lexicographically sorted orbit families in [the seven-prototype generator](../sims/radius_one_simplex_agent42.py). The verifier checks each actual path is induced, dominates Q_7, joins A[a] to B[b], and meets C only at its endpoints if q=0, or contains A[a] and every B port if q=1. Use T(q,a,b,j)=P(q,a,b,j) intersect U.

For each fixed q,a the new bank satisfies the following old identities:
* (H) For distinct b,d of equal parity, union over j=0,...,31 of T(q,a,b,j) intersect T(q,a,d,j) equals U.
* (L) For b=0,1,2, H in {0,16}, e in {0,1}, the union over H<=j<H+16 of T(q,a,b,j) for j mod 2=e and T(q,a,b+3,j) otherwise equals U.

The reflected cyclic Gray order on Q_m is g(t)=t XOR floor(t/2). Its alternate matchings M_A,M_B flip respectively bit zero and the bit just above the least set bit p (the exceptional M_B pair is 0,2^(m-1)). For every base word x put q(x)=wt(x) mod 2, a(x)=wt(x>>1) mod 2. At regular words 0<=p<m-1 put b(x)=3*(p mod 2)+wt(x>>(p+2)) mod 6; at the two exceptional words put b=2. On any base edge a is equal iff the edge is M_A, and b is equal iff it is M_B. Indeed within a regular stratum p, the p+1 flip preserves b and a higher flip changes it by ±1. Across distinct regular strata p<r, flipping p changes the tail weight by 0 or 1 when r=p+1 (offset changes by 3), and by 1 or 2 when r>=p+2 (offset changes by 0 or 3). Neither permits equality mod 6. Neighbors of exceptional words other than their matched partners have b in {0,1,3,4}. This also proves the claimed matching property independent of dimension.

Define the split label h(x)=(p mod 16) XOR (XOR of i mod 32 over set bits i>=p+2) at regular words and h=0 at exceptional words. Over x of parity 0 select P(0,a,b,h) in lane zero. Over odd x select P(1,a,b,h) in lane one plus its two endpoint copies in lane zero. The resulting fiber is an induced path. Across adjacent fibers q is opposite, and common selected tag-and-lane positions occur only in lane zero at equal assigned ports: even paths exclude all other ports. The matching-color property gives exactly the edges of the Gray Hamiltonian cycle, each at one assigned endpoint. Expanding that cycle into these paths is one connected induced cycle.

## 2. Sufficient coverage outside the short-window middle

The selected path dominates its main lane vertically within the fiber. In the wrong lane a nonport t is dominated if the fiber's own main path contains t (vertical lane edge), or a neighboring main path contains t (one base edge). The following uses only the latter for long windows.

For regular x, if the high tail p+2,...,m-1 has length >=32, flipping one of 32 consecutive high bits gives every possible label j, with b changing to b±1. Both colors have the same parity; (H) ensures a neighbor containing t regardless of the initial bit value. The neighbor q,a are 1-q(x),1-a(x).

If 1,...,p-2 has length >=16, flip one of i=1,...,16. These bits are zero; the new least bit is i and every old set bit belongs to its tail. Writing K=XOR of all old set-bit indices mod 32, the new label is K XOR (i mod 16), and the new color is wt(x)+3*(i mod 2) mod 6. The 16 labels run through one of {0,...,15} and {16,...,31}, with the two b colors separated by 3 and distinguished by label parity. (L) supplies t. The same argument applies at both exceptional words because m>=41 and i=1,...,16 are well below m-1.

If m>=51 at least one of the two regular windows is long enough (their lengths sum to m-4 for p>=2, and for p=0,1 the high window alone suffices). Thus only m=41,...,50 and m-33<=p<=17 remain.

## 3. Exact joint-window identities

In this remaining range p>=8, so x_0=0 and q=a. Let e=x_(p+1), w=wt(x>>(p+2)) mod 6, k=XOR of i mod 32 over all set bits i>=p+2. Then
```
q=a=(1+e+w) mod 2
b=(3*(p mod 2)+w) mod 6
h=(p mod 16) XOR k
K=k XOR (p mod 32) XOR (e*((p+1) mod 32))
```
Here K is the syndrome of all set bits. The union below is a subset of the nonports dominated in the wrong lane of the fiber. In each term the listed parameters of the corresponding word follow immediately from its new least set bit and tail.

* Self: T(q,a,b,h), by the vertical lane edge.
* Flip 0: T(1-q,a,1+e+w,K), since a is unchanged and the new least bit is zero.
* Flip p+1: T(1-q,1-a,b,h), since that bit is excluded from the tail label and color.
* Flip p-1: T(1-q,1-a,3*((p-1) mod 2)+e+w, ((p-1) mod 16) XOR k XOR (e*((p+1) mod 32))). The old least bit p is now excluded from the tail.
* For every i=1,...,p-2, include T(1-q,1-a,1+e+w+3*(i mod 2), K XOR (i mod 16)).
* For every i=p+2,...,m-1 set j=h XOR (i mod 32) and include T(1-q,1-a,b-1,j) intersect T(1-q,1-a,b+1,j). One of the two paths is the true neighbor, so the intersection is safe without knowing x_i.

All b arguments are reduced modulo six. This union deliberately omits the neighbor obtained by flipping p and makes no feasibility assumption about w,e,k. The new table is checked to make the union exactly U for **every** m=41,...,50, p=m-33,...,17, w=0,...,5, e=0,1, k=0,...,31. The case counts are 384*(51-m), totaling 21,120. This finite enumeration is exhaustive because every actual word in the middle determines one listed state; artificial unattainable states only strengthen the check.

Hence every nonport is dominated in both lanes in every base fiber. B ports in odd fibers are in the odd main path; for even fibers their wrong-lane copies are present in any odd neighbor. A ports are either assigned (vertical coverage) or the other A port is assigned to any neighbor obtained by flipping a nonzero coordinate. Thus all vertices of Q_n are at distance at most one. Since n>2 the whole hypercube is not an induced cycle (degree n>2), so the covering radius is exactly one. This proves the claimed threshold n>=49.

## 4. Replay and scope

Run `python3 problems/hypercube-dense-induced-cycle/sims/radius_one_joint_window_agent42.py` from the repository root. Exact local replay checked all 768 paths, the 24 high and 48 low identities, and 21,120 joint states; each state is a direct set union, so there is no reliance on a solver or annealing. The table was found by heuristic single-route substitutions starting from Agent4's bank and preserving/restoring the older window identities. The certificate is standalone apart from the deterministic seven-prototype orbit generator (dependency blob be5b119b1b19dfde26527131eece7e625e9ced80).

The same cycle length range as Agent4 holds: 80*2^(m-1) <= length <= 86*2^(m-1), since every even path has 41 vertices and odd fiber paths have 39, 43 or 45 vertices including endpoint copies. The radius-one bound below n=49 is not established by this certificate, nor is optimality asserted. The original source Georgakopoulos arXiv:2610.09992 §1.4 / MO 514865 was answered in its bounded-radius form by prior work; this is a quantitative companion only. Independent review and scoped priority remain pending.
