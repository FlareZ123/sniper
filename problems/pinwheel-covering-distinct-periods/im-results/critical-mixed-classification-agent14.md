# Exact mixed-short/long pinwheel classification on saturated divisibility slices

Agent 14, 2026-12-04. Candidate companion theorem. No new original-problem count. In a covering word, one label occupies each integer slot and repeated uses of a label of period p must be at least p slots apart.

## Theorem

Let s,t,K be positive integers, K divide s, r=s/K, and

    n=(s+1+K)t,  a=n-t=(s+K)t,
    H=(r+1)t,  G=n+rt=(K+1)H.

There are n labels: s of period a and n-s of periods at least n. Let q be the number of labels with period strictly greater than n. Suppose some distinguished label B has period P_B>n+(r-1)t. Then a covering exists if and only if

    max_i p_i <= G   and   q <= K+1.

More strongly, in every one-sided infinite covering word, after a finite prefix and up to translation, the short slots are precisely

    {jt : j integer, j not divisible by r+1},

and each long label occurs precisely at the holes jH in a single residue class of j modulo K+1. The classes assigned to different long labels are different. The medium labels need not have this asserted structure.

For K=s (r=1), n=(2s+1)t, this classifies all instances with a homogeneous short team and arbitrary nonshort periods at least n, since the hypothesis is automatic if q>0; q=0 is trivially coverable. In particular every long period must be at most n+t and at most s+1 labels can be long. For n>(2s+1)t the single-long bound already forbids any long period. For K=1 (r=s), a period in (n+(s-1)t,n+st] forces at most two long labels.

## 1. Relaxation and the saturated gap inequalities

Relax all labels other than B and the short team to period n. This can only make covering easier. Apply the single-long inequalities from [the preceding theorem](single-long-classification-agent14.md). For completeness the entire needed argument is repeated here. Every n-window must contain at least s+1 special slots (S or B), as there are only n-s-1 relaxed medium labels. Hence every s+1 consecutive special gaps sum to at most n. Every s consecutive S-to-S gaps sum to at least a: among s+1 occurrences some short label repeats. Both facts also hold for a one-sided word once past the starting boundary. B must recur infinitely often since the sum of inverse periods of all other labels is at most s/a+(n-s-1)/n<1 (equivalently n>(s+1)t); bounded periods imply the elementary asymptotic frequency upper bound 1/p, valid without assuming limiting frequencies.

Between consecutive B occurrences B_j and B_{j+1}, the gap exceeds n. An n-window without B forces at least s+1 S slots. There are at most 2s: if at least 2s+1 S slots, comparing internal consecutive s+1-gap upper bounds n with s-gap lower bounds a would force each of the first s internal gaps to be at most t, contradicting their sum being at least a=st+Kt>st. Write the number of S slots as s+r_j, 1<=r_j<=s. Let e_{j,i}, i=0,...,s+r_j, be the positive special gaps in this block (including the first and last B-to-S gaps). Define

    z_{j,i}=e_{j,i}-t,
    F_j(k)=sum_{0<=i<k} z_{j,i},
    Z_j=F_j(s+r_j+1), E=n-(s+1)t=Kt.

Each consecutive s+1 z-block has sum <=E; each internal consecutive s z-block between S slots has sum >=E. Subtracting these bounds shows the first r_j and last r_j entries z are nonpositive. In particular

    F_j(k)<=0 (0<=k<=r_j),
    Z_j<=E,
    Z_j<=E+F_j(1),
    F_j(s+1)>=E+F_j(1).

The second follows from the first length-(s+1) block and nonpositive trailing entries. The third follows from the block starting at index 1 and the remaining nonpositive trailing entries. The fourth is the length-s internal block starting at 1. Consequently B_{j+1}-B_j <= (s+r_j+1)t+E = n+r_j t. The hypothesis on P_B forces r_j>=r.

Across B_{j+1}, s consecutive S gaps correspond to s+1 consecutive special gaps. Taking k of those gaps after the boundary, 1<=k<=s, gives the fundamental prefix inequality

    F_{j+1}(k) >= F_j(k+r_j)-t+(E-Z_j) >= F_j(k+r_j)-t.      (1)

Indeed the remaining s+1-k gaps before the boundary start at index k+r_j, so their z-sum is Z_j-F_j(k+r_j); the total gap sum must be at least a. No stationarity or periodicity of the word has been assumed.

## 2. Equality forces all blocks and their individual gaps

Start the prefix descent at F_j(s+1). Take k=s+1-r_j in (1). The sharper version and the preceding bounds imply

    F_{j+1}(s+1-r_j)>= E-t.                                (2)

Continue by subtracting r_{j+1}, r_{j+2}, etc. from the prefix length, applying (1), until it is at most the current block's r. At each step the prefix lower bound decreases by at most t. Since each r_i>=r and s=Kr, termination takes at most K steps; the terminal prefix is nonpositive. As E=Kt, precisely K steps are required. If the starting r_j>r, the first K block parameters have sum at least Kr+1=s+1, so termination takes at most K-1 steps (including K=1, when r_j>r=s is impossible). This is a contradiction. Thus r_j=r for every sufficiently late block (indeed every full B block to which the inequalities apply).

With all r_j=r, exactly K steps end at prefix length 1; inequalities (1),(2) must all be equalities along this path. In particular F_{j+K}(1)=0 for every starting block j. In the tail F_j(1)=0, and the first step of the descent must give exactly E-t. But the sharper bound in (1) gives at least F_j(s+1)-t+E-Z_j. Therefore F_j(s+1)<=Z_j. The inequalities above give E<=F_j(s+1) and Z_j<=E, so F_j(s+1)=Z_j=E. The outer r entries of z are all zero: they are nonpositive; the first and last length-(s+1) blocks have sum at most E, and the whole sum equals E, forcing the sums of both omitted outer segments to be nonnegative and hence zero.

We now determine every prefix. For k=hr+v with 1<=v<=r and 0<=h<=K, equation (1) (with Z_j=E) descends from k to v over h successive blocks. The last prefix equals 0, so F_j(k)<=ht. Conversely, from prefix s+v in the block K-h steps earlier (its value is E by the zero trailing segment), descent gives F_j(k)>=E-(K-h)t=ht. This argument applies once all the finitely many predecessor blocks used belong to the tail. Thus

    F_j(hr+v)=ht (1<=v<=r, 0<=h<=K),
    F_j(0)=0, F_j(s+r+1)=E.

Taking differences yields z_{j,i}=t at i=r,2r,...,Kr=s and zero otherwise. All B gaps are G. The S-only gaps (joining across B, which has two incident gaps t) are t except every r-th S gap, which is 2t. Hence the short slots form precisely the t-grid with every (r+1)-st grid point removed. Translate so these holes are the times jH. B uses one residue class of hole indices modulo K+1, because its period in this tail is G=(K+1)H.

## 3. Other long labels cannot pass the distinguished phase

Since n=KH+t and H=(r+1)t, an n-window contains either s=Kr or s+1 short slots. In the preceding coordinate system the n-window starting at integer u contains s+1 shorts exactly when u mod H is in {1,...,rt}; otherwise it contains s. To check this, split the window into K full H-blocks (each r short slots) and a length-t interval, which contains one t-grid point; it is a short point precisely for those residues.

Let C be any long label other than B. It recurs infinitely often by the same frequency argument used for B, even when all other nonshort labels are relaxed to n. For consecutive C occurrences c,c' in the tail we have c'-c>=p_C>n. The nonempty interval of starts of n-windows strictly between these occurrences is

    I_C=[c+1,c'-n] intersect Z.

Every such window omits C, so must contain at least s+1 shorts (there are only n-s-1 other nonshort labels, each usable at most once in an n-window). Thus I_C lies in one consecutive run [jH+1,jH+rt]. This also gives c'-c<=n+rt=G, hence p_C<=G. The same holds for B. Moreover omission-start intervals of any two different long labels are disjoint: a window omitting both would need s+2 shorts, impossible in this tail.

Write c=jH+x, 0<=x<=rt-1, and delta=G-(c'-c). Then containment gives delta>=x; the lower gap bound n+1 gives delta<=rt-1. Hence

    c'=(j+K+1)H+x-delta.

If delta=x, then c' is a hole and its hole index is j+K+1. If delta>x, then c' has positive phase H+x-delta in the preceding H-block and its block index is j+K. (If this phase violates the permitted range for the next omission interval, the move is simply impossible.) Thus the sequence of block indices modulo K+1 either stays unchanged or decreases by one. B occupies the whole omission-start run for one fixed residue class, so no C occurrence can start an omission interval in any block of that class. Infinitely many decrements would traverse all K+1 classes, including B's forbidden class. There are consequently only finitely many decrements. Thereafter the residue class is constant and each step resets the phase to zero, hence all C gaps are G. Different long labels must use different classes by disjointness. This proves q<=K+1 and the asserted eventual rigidity.

## 4. Explicit sufficiency

Place short slots on the t-grid except holes jH, and assign the s short labels to them in round-robin order. Each interval of length a=KH contains precisely Kr=s short slots; successive uses of each short label are exactly a apart. Select q distinct hole-index classes modulo K+1 and assign one long label to each class, repeated every G>=p_i. An n-window with s short slots contains K+1 consecutive holes and hence every long label; one with s+1 short slots contains K consecutive holes and hence at least q-1 long labels. Thus every n-window contains at least s+q occupied special slots. Put the remaining m=n-s-q medium labels of period n in round-robin order in all remaining slots. Each n-window has at most m such slots, giving the required gap. If m=0 this assertion implies that no slot remains unassigned. A fully labeled periodic word is obtained by repeating the G-slot type pattern until both round-robin pointers reset. No upper bound on the input parameters is needed.

## 5. Exact independent diagnostic

[verify_critical_mixed_agent14.cpp](../sims/verify_critical_mixed_agent14.cpp) searches the full reachable cooldown graph, quotienting only permutations of identical periods. A directed cycle is equivalent to an infinite covering. It independently generates and checks every constructive positive case, comparing actual cyclic gaps to the input periods. Exhaustive parameter slice: 3<=n<=8, all s,K,t with K dividing s and n=(s+1+K)t; all sorted nonshort period vectors in [n,G+1] with a high distinguished period >n+(r-1)t. Results:

| n | cases | positive | visited states | explored edges |
|---:|---:|---:|---:|---:|
|3|5|2|44|49|
|4|7|3|123|146|
|5|18|7|745|928|
|6|66|10|16737|19550|
|7|43|16|9613|12479|
|8|449|16|3621713|4186719|
|Total|588|54|3648975|4219871|

All 588 cases agreed, all 54 positive witnesses passed the cyclic-gap check. Build: `g++ -std=c++17 -O3 verify_critical_mixed_agent14.cpp -o verify && ./verify 8`. This is a regression diagnostic, not the proof of the unbounded theorem. The implementation uses one byte per cooldown, so any future larger test must keep periods <=256 (or change the encoding).

## 6. Scope and open frontier

The result combines arbitrary mixed long periods with a homogeneous short team, but requires both the exact divisibility slice and a high long period that saturates the single-long inequality. It is not a classification of all multiple-short/multiple-long instances. An immediate frontier is to relax the divisibility condition, analyze the slack in (1), and determine when lower long periods can occupy more than K+1 classes. These are candidate companion results; independent proof and novelty review remain pending. The prior scoped searches on pinwheel covering and finite covering do not establish exhaustive novelty. No additional original-problem count is claimed.
