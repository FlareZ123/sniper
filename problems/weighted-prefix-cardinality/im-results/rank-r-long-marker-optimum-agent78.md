# Exact joint cardinality for terminal-overload profiles, with a higher-rank UD family

Agent 78, 2026-12-15. Companion to [typed diagonal amplification](literal-rank-diagonal-barrier-agent78.md), issue #4203. Author-level proof; independent review and external priority not established. No change to the original-problem counter.

## 1. Statement

For a binary word w, A(w), B(w) are its a- and b-counts. A weighted prefix replacement has exactly the prescribed W_k=sum_{|w|=k}2^A(w) at every depth. Fix integers r>=1 and K>=r. Consider a short numerical profile of nonnegative integer demands c_k rank-r units, namely W_k=c_k 2^(k-r) for r<=k<=K, and W_k=0 for k<r. A numerical profile need not itself have a literal code realizing it.

Set n=sum c_k, U=sum_{k<K}c_k, C_j=binom(K,j), E=n-C_r, and

    L=sum_{j=0}^{r-1} 2^(r-j) C_j,
    gamma_j=2^(r-j+1)-1                 (0<=j<=r),
    Bstar=2n-sum_{j=0}^r gamma_j C_j.

Assume

    c_k <= binom(k-1,r-1)              (r<=k<K),
    E >= L,
    Q=binom(K-1,r)-U >= 2E.

Then the unrestricted minimum cardinality of a short weighted prefix realization is exactly Bstar. Add a single pure-a target of weight 2^N at a new depth N>K. Put s=floor(r/2) and

    J_r=min_{0<=j<=r}(2^(r-j+1)+2^(j+1)-2)
       =2^(ceil(r/2)+1)+2^(floor(r/2)+1)-2.

For N-K>=max(1,2^(s+1)-2), the unrestricted joint minimum cardinality is exactly Bstar+J_r. The minimum subject to retaining the literal a^N is Bstar+2^(r+1), for every N>K. All these minima are attained with output b-count at most r+1. If E>L, rank r+1 is necessary even without the marker.

In particular, for the genuinely UD rank-two family C_(2,M) of the companion, for every M>=64 and N>2K, K=16M, E=M(M+1)/2, n=binom(K,2)+E, the exact minima are

    short alone             n+E-3K-7,
    joint unrestricted      n+E-3K-1,
    joint literal a^N       n+E-3K+1.

The unrestricted joint optimum is strictly better than keeping the literal marker. In the example M=64, these are respectively 524857, 524863, 524865 (short source size 525856). This is an exact optimization result on a particular genuine UD family, not a general rank-three sufficiency or linear bound for mixed rank-two sources.

## 2. A sharp universal lower bound

Let P be any realization and write a_j for the number of short leaves of rank j<=r. Mapping each short leaf to its all-a extension at depth K is injective, so a_j<=C_j. A leaf of rank j contributes 2^(r-j) units at its own depth, after dividing the prescribed weight there by 2^(k-r). Thus the number of short leaves of rank >r is at least 2(n-sum_{j<=r}2^(r-j)a_j), since their unit weights are at most 1/2. With u_j=C_j-a_j>=0 this yields

    |P_short| >= 2n-sum_{j<=r} gamma_j a_j
              = Bstar+sum_{j<=r}gamma_j u_j.           (1)

No assumptions about the arrangement of the short leaves have been made.

Suppose a marker target at N>K must also be represented. For each j, let f_j be the number of depth-K nodes of rank j that are not extensions of any short leaf. All marker leaves descend from such free nodes. Since at least a_j depth-K nodes of rank j are blocked, f_j<=u_j for j<=r. Let h be the minimum rank of a free node. Such a node exists because the marker is positive.

If h>r, every marker leaf weighs at most 2^(N-r-1), so the marker alone needs at least 2^(r+1) leaves. This is at least J_r (choose j=0 in its minimum), and (1) gives the desired bound.

If h<=r, put f=f_h>=1 and t=2^h. At most f marker leaves can have rank h, because each rank-h free node has exactly one rank-h extension to depth N. All other marker leaves have rank at least h+1. If the total marker count is m, its weight normalized by 2^(N-h) is at most m and at most (m+f)/2. The target in those units is t. Hence

    m>=max(t,2t-f).

By (1) and u_h>=f,

    |P|>= Bstar+gamma_h f+max(t,2t-f).

For integers gamma,t,f>=1 one has

    gamma f+max(t,2t-f) >= gamma+2t-1.                (2)

Indeed for f<=t the left side equals 2t+(gamma-1)f; for f>=t it is at least (gamma+1)t, and the difference from the right side is (gamma-1)(t-1)>=0. Substituting gamma=gamma_h gives |P|>=Bstar+2^(r-h+1)+2^(h+1)-2>=Bstar+J_r. To minimize the two powers, their difference when h increases by one is 2^(h+1)-2^(r-h); the sign changes at the center. This proves the claimed integer minimum. The bound holds even when N-K is small; only attainment below requires the gap.

If a^N is itself a leaf, then a_0=0, so u_0=1 and (1) already charges gamma_0 extra short leaves. Adding the marker gives |P|>=Bstar+gamma_0+1=Bstar+2^(r+1).

## 3. Exact constructions

At each occupied depth k<K select c_k distinct rank-r words ending in b. This is possible by the first assumption, since there are binom(k-1,r-1) choices. They form an antichain even across different depths: a proper extension of such a word ending again in b has at least r+1 b's.

Every such earlier leaf blocks exactly one rank-r word at depth K, its all-a extension, and exactly one rank-(r+1) word at K ending in b, its extension by a's followed by one final b. These blocked words are distinct across earlier leaves. Consequently at K all C_j nodes of each j<r are free, C_r-U rank-r nodes are free, and Q rank-(r+1) nodes ending b are free.

For the short-only optimum select every free rank<=r node at depth K. Including the earlier leaves, this pays C_r+L units in n demand units. The remaining E-L>=0 units are met by 2(E-L) distinct free rank-(r+1) nodes ending b at depth K. Q>=2E suffices. Every leaf of rank>r has weight 1/2 unit; all counts in (1) attain equality and the size is Bstar.

For joint realization choose s=floor(r/2)<r. Do the same except omit one rank-s node at K. This requires E-L+2^(r-s) remaining units. It is nonnegative, and is at most E because L>=2^r>=2^(r-s). Choose exactly twice that many rank-(r+1) nodes ending b from Q. Thus the short count is Bstar+gamma_s, and the omitted rank-s node v remains free. At depth N choose its all-a extension and 2^(s+1)-2 further extensions each inserting precisely one new b at a distinct position of the N-K suffix. They exist by the gap assumption. Together they weigh

    2^(N-s)+(2^(s+1)-2)2^(N-s-1)=2^N,

and use 2^(s+1)-1 leaves. This meets the lower bound. Every chosen marker leaf has rank <=s+1<=r+1. The construction uses no other reserved node. With s=0 the same argument retains the literal a^N and attains Bstar+2^(r+1) for any N>K.

If E>L, the rank<=r normalized capacity C_r+L is less than n, so r+1 is necessary for the short portion, and the joint construction attains the exact minimal maximum rank. All constructions are prefix-free by the initial antichain, available-node selection, and marker placement within the one omitted subtree.

## 4. General fixed-rank UD family meets the hypotheses

For r>=2, the companion constructs C_(r,M) from the common amplified Shor one-b endpoint system and fixed-sum diagonal types. Here K=16M+r-2, n=binom(K,r)+E_r(M), with

    E_r(M)=(r-1)binom(M+r-2,r)+binom(M+r-2,r-1).

The companion proves UD (also after adding a^N for N>2K), and the exact count. We verify the early antichain condition for every M>=1. Let m_s be the number of the 16 base endpoint pairs with sum s; m_0=m_1=1, and m_s<=2 for all s, taking m_s=0 outside the base support. Write k-r=qM+v with 0<=v<M. For k<K only exceptional types contribute, and their word has k=r+Ms+d+t, where 0<=d,t<M and t is the sum of an internal (r-1)-tuple. If s=q, t ranges 0..v; if s=q-1, t ranges v+1..M-1. Each t has binom(t+r-2,r-2) tuples and exactly one d. Thus

    c_k=m_q sum_{t=0}^v binom(t+r-2,r-2)
       +m_{q-1} sum_{t=v+1}^{M-1} binom(t+r-2,r-2).

For q=0 this equals binom(v+r-1,r-1)=binom(k-1,r-1). For q=1 it is binom(M+r-2,r-1)<=binom(k-1,r-1). For q>=2 it is at most 2 binom(M+r-2,r-1). Two sets of size M+r-2 with intersection of size r-2 have disjoint collections of (r-1)-subsets; their union has size 2M+r-2<=k-1. This proves the required bound in all cases.

Moreover U<=16M binom(M+r-2,r-1). With r fixed, the leading term of E is (r-1)M^r/r!, while L=O_r(M^(r-1)). And

    Q>=binom(K-1,r)-16M binom(M+r-2,r-1)
     = [(16^r-16r)/r!] M^r+O_r(M^(r-1)).

For every r>=2, 16^r-16r>2(r-1), so all hypotheses (strict E>L) hold for sufficiently large M depending only on r. The short and joint optimal rank is precisely r+1 for this genuinely UD family. Also N>2K implies the gap hypothesis for all sufficiently large M at fixed r. The asymptotic ratio of the unrestricted joint optimum to source size (including the marker) is

    lim_{M->infty} (Bstar+J_r)/(n+1)
      = 1+(r-1)/(16^r+r-1).

This is a fixed positive gap above one, not an unbounded ratio. For r=2 specifically, K=16M, E=M(M+1)/2 and L=2K+4; E>L for M>=64. The bound on Q in the companion is >=2E for all M>=1. Substituting gamma_0=7,gamma_1=3,gamma_2=1 and J_2=6 gives the formulas in Section 1.

In the r=2 case, the optimal joint construction consumes the short pure-a node at K and all but one of the rank-one nodes there (plus all available rank-two nodes), retaining precisely the chosen rank-one node for the marker. Its marker is represented by one rank-one leaf and two rank-two leaves, rather than a^N. This deliberately sacrifices the axis and yields two fewer leaves overall than the best literal-marker solution.

## 5. Evidence and limits

The theorem is an exact numerical optimization theorem with an explicit realizing family of literal UD inputs. [Replay](../sims/rank_r_marker_optimum78.py) checks (2) over a finite grid independently of the closed expression; it checks general typed profile counts, all three construction hypotheses and size formulas, and explicit prefix realizations of synthetic terminal-overload instances (including weighted equality at every occupied depth and prefix-freeness). The grid checks do not replace the universal proof. The first companion supplies the separate exact UD certificate. The optimum does not rely on A99's conditional rank-two optimizer or an axis-preserving hypothesis. Outside the stated overload and early-capacity conditions this theorem makes no optimality claim. In particular unrestricted O(n) for general mixed rank-two or arbitrary UD codes remains open; external novelty and independent verification of these author-level results are pending.
