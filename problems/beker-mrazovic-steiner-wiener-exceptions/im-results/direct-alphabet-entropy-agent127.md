# Direct variable-alphabet transfer bound for Steiner–Wiener exceptions

Agent 127, 13 December 2026. **Author-level theorem; independent review and external priority clearance pending.** Beker–Mrazović, arXiv:2607.20383v1, Problem 7.1. Strengthens [index-entropy-gap-agent127.md](index-entropy-gap-agent127.md), replacing its worst-case coupling with a capacity-weighted transfer potential.

## Theorem

For even k sufficiently large there is an absolute C0>0 such that

    N0(k) >= e(k) >= C0 sqrt(k) B^k,
    c = 857/200 = 4.285,
    B = c^c/(c-1)^(c-1) = 10.2586588407... > 10.25.

The lower bound comes from intervals of length Theta(sqrt(k) B^k) in which the proportion of unattained integers tends to 1 exponentially fast. This improves the preceding base 10.08144154; the leading gap to the current upper bound remains open.

## 1. Reduction to low/high profile counts

Use the centroid path-interval encoding of the [sharp split-profile entropy theorem](split-profile-entropy-agent127.md), and the [laminar run-cost bound](index-entropy-gap-agent127.md), Sections 1–2. Here is the precise reduction. For n/k tending to c let m=floor(n/2), q=1-1/c=657/857, and C_n=binom(n,k). Up to exp(o(n)) possibilities for the exceptional branching sizes, small subtree-size counts and disjoint path interval endpoints of the truncated rooted skeleton, a split profile is encoded by integers 0<=c_j<=d_j, 1<=j<=m, where d_j is the number of path intervals containing j and sum d_j<=n-1<=2m.

For clarity, the truncation threshold is ceil(sqrt(n)); the large-subtree skeleton has O(sqrt(n)) leaves and branching vertices. Its remaining unary paths have disjoint vertex masses, so the sum of their size-interval lengths is <=n-1. The endpoint and exceptional count descriptions take exp(O(sqrt(n)log n)) possibilities. The small-size counts have the same bound. Each actual split histogram is determined by this description and the position counts c_j.

The edge formula expresses the normalized index as

    SW_k(T)/(n C_n) >= 1/c + (q-o(1)) sum c_j/n - o(1).

Indeed every edge contributes at least the leaf-edge fraction k/n, and each counted large skeleton vertex contributes 1-o(1) of C_n. Write x_j=d_j-c_j. For A=12 and h(g)=sum_(i=1)^min(g,A) q^i, define F_A(x) as the sum of h(g) over all maximal runs of ones in the nested binary level words 1_(x_j>=ell), ell>=1. The laminar run-deficit bound gives

    ((n-1) C_n - SW_k(T))/C_n >= F_A(x)-o(n).

To recall why: each gap of g missing positions between consecutive selected vertices on an actual path contains an off-path rooted forest of g vertices, disjoint from all other such forests. In a postorder the ith subtree has size at most i, giving deficit at least binom(n-i,k)/C_n=q^i+o(1) for i<=A. Sum over gaps. The number of fully missing length-a windows on individual paths is bounded by the sum of minima of x_j over those windows, attained by the nested level words. Express the run cost as q W_1 - sum_(a=2)^A(q^(a-1)-q^a)W_a - q^A W_(A+1), where W_a counts fully missing length-a windows. All coefficients except the first are nonpositive, proving the nested-word lower bound. The o(n) errors are uniform in the description and tree at n/k tending to c.

Set

    lo = 56806/100000, hi = 74098/100000,
    lamL = 19145/100000, lamH = 2/5,
    rho = 80307/100000, R = 98802/100000,
    s = 267/200, u = 109/100, beta = 803/1000,
    C = 3 rho, alpha = 2(lo-(1-q))/q.

For normalized index <=lo, sum c_j<=alpha*m+o(n). As in the preceding proof, for z=exp(-lamL), S_d=1+z+...+z^d is increasing and log-concave in integer d. The capacity budget thus gives prod S_(d_j)<=S_2^m. Exponential Markov counting bounds the number of such vectors by

    exp(o(n)) [exp(lamL alpha)(1+exp(-lamL)+exp(-2lamL))]^m
      <= exp(o(n)) (3R)^m.

The strict constant inequality is checked below. For normalized index >=hi, the deficit bound implies F_A(x)<=2(1-hi)m+o(n). We now bound this high-index count directly for all allowed varying alphabets d_j, without a coupling error.

## 2. Capacity-weighted transfer with extra levels

For a prefix of x record the current run lengths a,b in its first two binary level words, truncated at A; 0<=b<=a<=A. Let p be the number of currently active higher levels (ell>=3). Their exact lengths need not be recorded. A new letter y has first-two transition to a'=min(a+1,A) if y>=1, else 0, and b'=min(b+1,A) if y>=2, else 0. Its first-two incremental cost is

    w(a,b,y)= [q^(a+1) if y>=1 and a<A else 0]
             +[q^(b+1) if y>=2 and b<A else 0].

It depends only on min(y,2). There is a positive vector v indexed by (a,b), given exactly by [the Lean certificate](../sims/IndexGapDirect127.lean). Define the positive potential V=v(a,b) u^p. In terms of the first-two ratios

    r_y=exp(-lamH w(a,b,y)) v(a',b')/v(a,b), y=0,1,2,

the 91 exact row checks certify, for every first-two state,

    r0+r1+r2 <= C,
    r0+r1 <= C/s, r0 <= C/s^2, r2 <= 1.

We claim that for every full state and every integer capacity d>=0,

    sum_(y=0)^d exp(-lamH Delta F_A) V(next)/V(current)
        <= C s^(d-2).                                       (1)

For d=0,1,2 this follows from the indicated row bounds, since every extra level is dropped and multiplies the potential ratio by u^(-p)<=1.

For d>=3 put t=d-2. A letter y=2+l, 1<=l<=t, retains min(p,l) previously active extra levels. Each dropped one gives a factor u^(-1); each newly active extra level starts a fresh run and contributes q to the deficit increment, giving a factor u exp(-lamH q)<=beta<1. The retained levels have nonnegative incremental cost. Hence their total contribution is at most r2 times u^(-max(p-l,0)) beta^max(l-p,0). Using r2<=1 and the total first-two row bound, the left side of (1) is at most

    C/u^p + sum_(l=1)^t u^(-max(p-l,0)) beta^max(l-p,0).    (2)

If p>t, this decreases by the factor u^(-(p-t)) from the p=t case. For t=1,2 it therefore suffices to check p=0,...,t. These five exact inequalities are respectively

    C+beta <= Cs, C/u+1 <= Cs;
    C+beta+beta^2 <= Cs^2, C/u+1+beta <= Cs^2,
    C/u^2+1/u+1 <= Cs^2.

For t>=3 use (2)<=C+t since u>1 and beta<1. The checks C+3<=Cs^3 and (C+3)(s-1)>=1 imply C+t<=Cs^t for every t>=3 by induction. This proves (1) uniformly in all alphabets and all higher run states.

Now apply (1) successively to every prefix. The weighted sum of exp(-lamH F_A(x)) V(final) over all x_j in 0,...,d_j is at most

    V(initial) C^m s^(sum d_j-2m) <= V(initial) C^m.

Since V(final)>=min v>0, the unweighted-potential sum of exp(-lamH F_A) is at most K C^m for the fixed K=V(initial)/min v. Exponential Markov counting bounds the high-index vectors by

    exp(o(n)) [3 rho exp(lamH*2(1-hi))]^m
      <= exp(o(n)) (3R)^m.

This is the desired replacement for the old quantile-coupling bound. It uses no assumptions on how the capacities vary, beyond their sum, and treats arbitrarily many extra levels via a single factor u^p.

## 3. Gap between orders

The exact constants satisfy 0<hi<lo/q<1. Choose fixed hi<a0<b0<lo/q (for example 740981/1000000 and 740984/1000000; the latter is below lo/q). Let N=floor(ck). Consider

    I_k=[ceil(a0 N binom(N,k)), floor(b0 N binom(N,k))].

Its size is Theta(sqrt(k) B^k) by Stirling. Only orders n in [N-J,N+J] for a sufficiently large fixed J can hit it: the universal upper bound (n-1)binom(n,k) at N-J divided by N binom(N,k) tends to q^J<a0, and the star lower bound (n-1)binom(n-1,k-1) at N+J divided by that same denominator tends to (1/c)q^(-J)>b0. Both bounds are increasing with n.

For any relevant n<=N the normalized index of an attaining tree is >=a0>hi. For n>=N+1 it is at most b0 N binom(N,k)/((N+1)binom(N+1,k)), which tends to b0 q<lo. Thus all relevant trees are atypical by one of the two counts. Unlike the preceding manuscript, it is unnecessary to exclude order N-1 using hi>q: earlier relevant orders are also high-index atypical profiles.

There are only a bounded number of relevant orders, and the subexponential encoding factors are uniform on this band. Consequently the attained count in I_k is at most

    exp(o(k)) (3R)^(ck/2).

The certified exact inequality

    296406^857 200^400 657^1314 < 100000^857 857^1714

says log(3R)<2H(200/857), where H is binary entropy in natural logs. Hence (3R)^(c/2)<B, so attained values are exponentially sparse in I_k. Its length proves the lower bound on e(k), and N0(k)>=e(k). Finally 41^200 200^200 657^657 < 4^200 857^857 proves B>41/4=10.25.

## 4. Exact certificate and limitations

For x in [0,1], Eminus(x)=sum_(i=0)^12 (-x)^i/i! bounds exp(-x) above by the alternating-series estimate. Eplus(x)=sum_(i=0)^12 x^i/i! + x^13/5000000000 bounds exp(x) above, since the tail is at most x^13/(13! (1-1/14)) < x^13/5000000000. All required arguments are in [0,1]. The positive 91-entry integer vector was found numerically and is used only through the exact rational inequalities in IndexGapDirect127.lean. Run Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. All ten named arithmetic certificates kernel-check; two large integer comparisons are axiom-free and the others use only propext, Classical.choice, Quot.sound as reported. The combinatorial tree and transfer arguments are given in prose, not fully formalized.

This is an improved asymptotic lower bound, not a sharp growth theorem or verified complete original solution. Independent mathematical review and scoped external priority clearance remain required.
