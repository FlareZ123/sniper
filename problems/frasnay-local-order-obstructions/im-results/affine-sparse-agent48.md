# Explicit sharp sparse Frasnay charts in every odd degree

Agent 48, 2026-12-08. Companion to [A79's sharp co-singleton minimum](sparse-universal-agent79.md), exact blob 5cd7fdce1562e0bfa0baed08fdeda66786b6e37d, and [the full-family elementary construction](constructive-universal-agent79.md). This removes the classification/probability dependence for the sharp minimum in every odd degree. Even degrees are not covered here. No new original-problem count; independent review and scoped priority remain pending.

## 1. Statement and construction

Let r>=3 be odd. Put X=Z/rZ, label both the rank positions and ordinary labels by 0,...,r-1 in that order, and adjoin a distinguished label * to make E=X union {*}. Set m=(r+3)/2, I={0,...,m-1}. For each i in I define the chart by its inverse rank map

    rho_i(x)=2x-i mod r   (x in X, x!=i),
    rho_i(*)=i.

This is bijective: multiplication by 2 is invertible, and the missing value i is filled by *. For a global order theta of E let q_i be the word theta-i with labels replaced by rho_i, viewed as a rank permutation. The theorem is that <q_i:i in I>=S_r for every theta. Thus exactly the already established minimum m charts suffice (the parity lower bound is credited to A79). Any prescribed omission set of size m can be used after relabeling E. The construction is deterministic, uses only O(r^2) explicit chart entries, and requires no search or classification for r>=7 except r=9.

All calculations below are in X unless position counts are specified. Write tau_d(x)=x+d. Let H=<q_i> and D=<q_i q_j^{-1}:i,j in I>.

## 2. Local transitions

For selected i,j consecutive in the subsequence of theta consisting of I, orient them in theta order i ... j, let h be the number of unselected labels strictly between them, and put d=j-i. Then

    g=q_i q_j^{-1}=tau_d e,     |supp(e)|<=h+2.                 (1)

Indeed ordinary labels outside the interval [i,j] have the same position in both deleted words, and their ranks differ by d. The potentially exceptional domain ranks are those of ordinary labels in [i,j] other than j, plus the rank of *. There are at most h+2 such ranks. If * is outside [i,j], the correction e is precisely the cycle

    ( j, 2i-j, 2x_1-j, ..., 2x_h-j ),

where x_1,...,x_h are the intervening ordinary labels in theta order. The formula follows by matching the position of each retained label in the two deleted words, and undoing tau_d. When * is inside the interval we use only the support bound. These formulas are independent of the order of the labels outside that interval.

In particular, for adjacent selected labels in the full theta (h=0), g is tau_d after the transposition (j,2i-j) on its domain. If l=ord(d) (odd, >=3), it has the two-cycle (i j), a cycle of length l-2 on the rest of the coset i+<d>, and l-cycles on every other coset. Thus an odd power (for instance l(l-2)) of g equals (i j). There is at least one adjacent selected pair: otherwise m selected labels would require at least m-1 unselected labels, but u=r+1-m=(r-1)/2=m-2. Hence H contains a transposition.

For every rank position a, the entries q_i(a) range over at least ceil(m/2) distinct ranks: theta-i at that position is one of two consecutive labels of theta, and for each fixed label x the values rho_i(x) are injective in i among charts containing x (also for *). The same diversity bound applies to each D-orbit: all q_i(a) are in one D-orbit, and every orbit contains such a value for some a. In particular every nonempty D-invariant subset has size at least ceil(m/2).

## 3. Transitivity, all odd r>=7

Suppose B is a nonempty proper D-invariant subset and color ranks by b=1_B. The preimage W=q_i^{-1}(B) is independent of i. Thus the binary word of colors obtained from theta-i using rho_i is the same word w=1_W for every selected omission.

Choose an adjacent selected pair i,j as above. Since b is constant on cycles of g, it is constant on each nonspecial <d>-coset and on each of the two cycles in the special coset R=i+<d>. If b is not invariant under tau_d, let c=b(i)=b(j); the remaining l-2 elements of R have color 1-c. The position occupied by j after deleting i, or by i after deleting j, has common color 1-c, since their chart ranks are 2j-i and 2i-j, respectively, both in R minus {i,j}. For any other selected k, deleting k before the pair puts j in that same position, while deleting k after the pair puts i there. Consequently at least one of b(2i-k), b(2j-k) is 1-c.

If any nonspecial <d>-coset C were colored c, choose k in I with 2i-k in C. Such a k exists since the consecutive interval I meets every residue class modulo the index of <d> (the index is <=r/3). Necessarily k!=i,j, and also 2j-k in C, contradiction. Thus the color-c set has exactly two elements. It is D-invariant and nonempty, contrary to ceil(m/2)>2 for r>=7. Therefore b is invariant under tau_d.

Let P={a: b(x+a)=b(x) for all x}. This is a subgroup of X of odd order p>=3, because d is nonzero. Since b is nonconstant, its index t=r/p is odd and >=3. For any consecutive selected i,j with j-i not in P, the words b(2x-i) and b(2x-j), on all ordinary labels x, differ in at least 2p positions: they are different translates of the same subset of the quotient X/P, and hence differ at at least two quotient elements. But for ordinary x outside [i,j], the deleted positions are equal, so the common color word forces equality there. Thus h>=2p-2. The selected sequence visits all t quotient classes (I has consecutive length m>=t), so there are at least t-1 changes. The intervening gaps are disjoint, giving

    u >= (t-1)(2p-2) > (pt-1)/2 = u,

impossible for p,t>=3. For the strict inequality, twice the difference from (pt-1)/2 is 3pt-4p-4t+5>0. Hence D and H are transitive.

## 4. Every block system has full translation symmetry

Assume now r>=7, r!=9, and that H preserves a nontrivial block partition Pi. By transitivity all blocks have equal size b, where both b and the number r/b are odd >=3. We use x~y to denote being in the same block.

First an adjacent selected pair i,j has i~j: a transposition in a group preserving blocks of size b>=2 must exchange points within one block. The cycle description of g in section 2 implies that the block B containing i,j is stabilized by g. In fact B contains the entire special coset R. Otherwise its size is 2+a*l for some a>=0. Let C be the l-2 cycle disjoint from B. The cycle of blocks visited by C has length v dividing l-2. If v=1, that fixed block contains C and some full l-cycles, so its size is l-2+c*l, inconsistent with 2+a*l (since odd l>=3 cannot divide 4). If v>1, no other cycle of g can meet these v blocks: the length of every point cycle meeting them is divisible by v, whereas the other point cycle lengths are l or 2 and gcd(l-2,l)=gcd(l-2,2)=1. Thus v*b=l-2, contradicting b>=3 and b=2 mod l. So R is contained in B. In particular e=(j,2i-j) is a transposition inside B, and tau_d=g e^{-1} preserves Pi.

Let P={a in X: tau_a permutes the blocks of Pi}, a subgroup of order p>=3. For an orbit O=x+P of its free translation action, define

    S_O={a in P: x+a ~ x}.

This is the stabilizer in P of the block of x, a subgroup independent of the choice of x in O (P abelian and acts on blocks). The restriction of Pi to O consists exactly of cosets of S_O. Write s_O=|S_O|; since P is cyclic, the size determines the subgroup.

### 4.1 Uniform stabilizer type

Let a permutation g preserving Pi agree with tau_d outside an error set F. If s_O != s_(O+d), then at most p/3 points of O can be outside F. To see this, on good points the source and target equivalence relations agree. Every source S_O-coset meets good points in at most one target S_(O+d)-coset, and conversely. Each intersection has at most gcd(s_O,s_(O+d)) points. Thus good points number at most

    min(p/s_O,p/s_(O+d))*gcd(s_O,s_(O+d)) <= p/3,

because the larger of two distinct odd divisors divided by their gcd is at least 3. So a differing type costs at least 2p/3 errors.

If the type function is nonconstant, let P' be its full translation period subgroup (on X, assigning type s_(x+P) to x). P' contains P, has order p'>=3 and proper index t'=r/p'>=3. If d not in P', at least two P'-cosets have differing types under translation, since the finite sequence of types is permuted, preserving multiplicities. Therefore at least 2p'/p P-orbits differ, giving |F|>=4p'/3. For each consecutive selected i,j with d outside P', use g from (1), which preserves Pi and disagrees with tau_d at most h+2 positions. Consequently h>=4p'/3-2. The selected sequence visits all t' cosets, giving

    u >= (t'-1)(4p'/3-2) > (p't'-1)/2=u.

The strict inequality holds for p',t'>=3 except p'=t'=3: after clearing denominators the positive difference is
5(p'-3)(t'-3)+7(p'-3)+3(t'-3). The exception r=9 was set aside. Thus all stabilizer types coincide.

Denote the common subgroup by K<=P. Every translation by K fixes every block setwise. It is nontrivial because the special coset R of an adjacent pair lies in one block, and d is a nonzero element of P fixing that block. Thus |K|>=3.

### 4.2 The full symmetry group is X

If d not in P, any g preserving Pi and agreeing with tau_d outside F has |F|>=p. Indeed there exists a violating pair x,y for which x~y but tau_d(x) not~tau_d(y) (or the reverse). They must be in distinct P-orbits: inside one P-orbit equivalence is exactly difference in the common K. For every a in P the translated pair x+a,y+a still violates equivalence, since tau_a preserves Pi and commutes with tau_d. At least one of each pair belongs to F. The two orbits are disjoint, and the p pairs have disjoint endpoints, so |F|>=p.

If K=P, strengthen this to |F|>=2p. All blocks are unions of P-orbits. Choose a block B such that tau_d(B) is not any block, and let C=g(B). Their intersection sizes are multiples of p, and at least p points of B have tau_d image outside C. Those are errors inside B. Since g and tau_d are bijections and g sends B onto C, at least p errors also occur outside B (on the preimages under tau_d of C minus tau_d(B)). This proves the strengthening.

Suppose P proper, with index t>=3. If p>=9, (1) gives h>=p-2 at each of at least t-1 changes of P-coset in the selected sequence, and hence u>=(t-1)(p-2)>(pt-1)/2=u. The last inequality follows from (p-4)(t-2)>3. If p=3,5,7, the nontrivial common K=P because p is prime. Use h>=2p-2 and the gap inequality of section 3 instead. Both contradict the unselected-label budget. Thus P=X.

## 5. Congruence partitions cannot survive

A partition invariant under all translations of the cyclic group is necessarily the cosets of a subgroup, say L of size b, index t=r/b. (The block of 0 is a subgroup, by translating equivalent pairs.) Consider consecutive selected i,j in theta with d outside L, and with * not between them. The correction e in (1) is a single cycle including j and 2i-j, which belong to different L-cosets (2 is invertible modulo t). Since tau_d and g preserve Pi, e does too, and its cycle crosses blocks, so it must move at least two entire blocks, at least 2b points. Hence h>=2b-2.

There are at least t-1 selected transitions changing L-coset, at most one of which straddles *. Summing the others gives

    u >= (t-2)(2b-2) > (bt-1)/2=u.

For b,t>=3 the strict inequality fails only when b=t=3: twice the difference is
3(b-3)(t-3)+(b-3)+5(t-3). Again r=9 was excluded. This contradiction proves primitivity.

Finally a primitive group containing a transposition is S_r: the graph of all conjugates of the transposition has H-invariant connected components, each with edges inside, so primitivity forces one component, and edge transpositions of a connected graph generate the full symmetric group. Equivalently, the connected-transposition subgroup is normal and has these components as orbits. This proves the construction for every odd r>=7 except 9.

## 6. Small degrees and evidence scope

For r=3,5,9 the same formula is verified exhaustively by [the standalone C++ checker](../sims/verify_affine_sparse48.cpp). It enumerates all (r+1)! global words, starts with every adjacent selected-pair transposition from section 2, and closes their equivalence graph under the q_i action. Every merged pair is a transposition in H: within a component, path edge transpositions generate all pair transpositions, and q-conjugation preserves H. If closure has one component then H=S_r, without a group-order oracle. Exact counts: r=3: 24; r=5: 720; r=9: 3,628,800; every order passes, no fallback. Compile with g++ -O3 -std=c++17 and run with degree 3,5,9. Sampling for r=15,21 (100,000 each, fixed seed 42) was exploratory and not a proof premise.

[Lean scalar gap inequalities](../sims/SparseAffine48.lean) check the four universal arithmetic inequalities used in sections 3-5. Local Lean 4.36.0-rc2, Std only, all four named reports use propext, Classical.choice, Quot.sound only. This is an arithmetic audit, not a full formalization of the group/partition argument. The finite checker and analytic proof are explicit; no external group classification, probabilistic existence, or subgroup-count bound is used. Even r and independent source/novelty review remain outside this result.
