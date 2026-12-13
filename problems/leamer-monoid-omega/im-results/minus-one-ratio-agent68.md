# Arbitrary denominator: exact Leamer invariants for the ratio a-1/p

Agent 68, 2026-12-13. **Author-level theorem, independent review and scoped priority review requested.** Extends the D=2 mod 3 part of the [large](denominator-three-agent68.md) and [small](small-two-thirds-agent68.md) denominator-three theorems to arbitrary reduced denominator p, with numerator congruent to -1 mod p. It covers both endpoint orientations, all positive gap steps, including multi-wrap when the deficit is large. Existing A90 adjacent-ratio/near-width theorems cover a=1 and matching low step beta=delta, and A90 rounding-sharp theorem covers the large-deficit small-T regime; these overlaps are not new claims. The novel scope is the uniform arbitrary-step large/small classification for every p, including both orientations and the exceptional carry boundary. This advances, but does not close, Haarmann et al. (2014), [Problems 5.5–5.6](https://arxiv.org/abs/1309.7477). Scoped literature searches on 2026-12-13 found the source matching-step theorem and subsequent special-invariant studies, not a matching arbitrary-gap closed form; priority is provisional. No new internally verified original count.

## 1. Statement

Let Gamma=<m,m+1,...,m+k>, 1<=k<m, s a positive gap. Use the positive-height Leamer monoid S={(0,0)} union {(x,h): x,h>=1, x+i*s in Gamma for every 0<=i<=h}. The invariants are Delta (union of consecutive length differences), mu=sup_{z!=0} min L(z), and the usual max-residual-length catenary degree c. Let w=m+k; write s=u*m+b=u*w+d where d=b-ku>0 and 1<=b<m. Choose the low-residue endpoint orientation with T>=2:

    forward: (M,W,beta,delta)=(m,w,b,d);
    reverse: (M,W,beta,delta)=(w,m,w-d,m-b);
    T=floor((M-1)/beta).

At most one orientation has T>=2. If neither does, the all-infinite theorem gives (Delta,mu,c)=({1},2,3).

Suppose for integers p>=3, g>=1, a>=1,

    k=p*g, delta=(a*p-1)*g, D=a*p-1.
    E=M-1-T*beta, S0=W-delta*T-k, chi=1_{S0+E<=g}.

Thus delta/k=a-1/p and its reduced denominator is p. Then Delta=[1,G] exactly, and:

* For 2<=T<=p-2: G=T, mu=T+1, c=T+2.
* For T>=p-1: mu=floor((T+1)/p)+p-1, and
      G = p-2 if T=p-1 and chi=1,
          max(p-1,floor((T+2)/p)+p-3) otherwise;
      c = max(p+1,floor((T+2)/p)+p-1).
  In particular the exceptional boundary has (G,mu,c)=(p-2,p,p+1).

The p=3 formulas are exactly the earlier D≡2 classification including D=2. This theorem handles the D≡3 mod 4 portion of width four and an infinite family of higher denominators. The D≡1 mod p and other residues are separate problems.

## 2. Endpoint budgets and ray lemmas

In the chosen orientation write x=qM+B forward or qM-B reverse, 0<=B<M, deficit A=kq-B. Membership in Gamma is exactly A>=0 by the canonical interval-generator quota; every positive start has q>=1. A step spends delta without wrap and gains W-delta at a wrap. Write L=M-beta, t_B=floor((M-1-B)/beta). A positive-height start satisfies A>=0 and either A>=delta (heavy) or B>=L (light if A<delta). As in the preceding endpoint analysis, beta<M/2, delta<=beta, beta W-delta M=ks>0, W>2delta+k, and delta*T+k<W. In either orientation, summand residues add to B+Mc0 and deficits to A-Wc0 for c0>=0 carries. If J summands are light, J L<=B+Mc0, so J<=eps+2c0 with eps=1_{B>=L}. For a decomposition into n positive starts,

    A>=delta*(n-eps)+(W-2delta)*c0.                        (1)

More generally, for a factorization all of whose tall atoms have A_i>=delta*h_i, light atoms have height one and all heavy atoms cost at least delta per height. Replacing n with total height h in (1) gives

    A>=delta*(h-eps)+(W-2delta)*c0.                        (2)

The prewrap height formula: if A<delta*t_B the column fails before its first wrap and its height is floor(A/delta). If A>=delta*t_B it survives the first wrap. We need the following two ray cases.

**Large deficit a>=2, delta>=k.** The least unrounded infinite deficit is f(B)=max_{j>=0}(j*delta-W floor((B+j*beta)/M)); finite maximum by negative drift, nonincreasing in B. For f(0), terms before wrap are <=delta*T<W-k; after wrap j*s>=M because s>=beta in either low-residue orientation, giving j*delta-W floor(j*beta/M)<W-j*k*s/M<=W-k. At the first wrap B' the exact recursion is f(B)=max(delta*t_B,delta*(t_B+1)-W+f(B')). Since f(B')<W-k and delta>=k, feasible rounding F(B)=k ceil((B+f(B))/k)-B satisfies

    delta*t_B <= F(B) < min(W,delta*(t_B+1)).              (3)

At the minimal infinite start p_B of this residue, every height>=max(2,t_B+1) is atomic: no carry because F<W. If B<L, both positive split summands are heavy, each has deficit <delta*t_B and residue <=B, hence each fails before wrap and their heights sum to <=t_B. If B>=L, F<delta and both would be light, their residues exceeding M. In particular at B=0 a ray p_0 with deficit F0<delta(T+1) is atomic at heights>=T+1.

Every atom with h>floor(A/delta) (finite anomalous or infinite) admits the following special-atom shortening. Such an atom survives its first wrap, so A>=delta*t_B and h>=t_B+1. Shift its start to p_B; the signed change is a multiple of M with deficit cost F(B)-A<delta. The sum of any two other positive starts has deficit >=delta(2-eps) by (1), so removing the shift leaves a positive start (residue unchanged). Give p_B the total height minus one and the residual height one; both are atoms by (3). Thus any three atoms including a special one shorten to two. The same argument for the whole sum shows that any factorization of length>=3 containing a special atom has length two.

**Small deficit a=1, delta=(p-1)g<k.** First wrap suffices for infinity, since after it the deficit is at least W-delta>delta*T, enough for every subsequent block. Every finite column fails prewrap. An atomic point of height>=2 in an infinite column remains atomic at every higher height (a higher split could be lowered), so any three atoms containing such a vertical atom shorten to two by transferring height and merging the other starts. Every atom not covered by this rule has deficit >=delta times its height, except light singles. At residue zero the least infinite quotient is Q0=ceil(delta*T/k), F0=k Q0. Any positive split is carry-free (F0<W), both summands have residue zero, each deficit <=F0-k<delta*T (other positive quotient costs k), so both finite and height sum <=floor(F0/delta). Thus heights>=floor(F0/delta)+1 at p_0=Q0*M are atomic. Writing T=pr+t, F0=delta*T+t*g, so the threshold is T+1 unless t=p-1, when it is T+2.

We will use an elementary allocation repeatedly: if q>=n*a and A=kq-B>=delta*n, then n heavy singles with these total coordinates exist, by allocating positive quotas q_i>=a of sum q and distributing B over the nonnegative capacities kq_i-delta whose sum is >=B (all individual residues <=B<M). Here k*a=delta+g. All such height-one starts are atoms. Also a nonzero deficit at low residue >=delta, or nonnegative deficit at high residue, ensures a genuine positive start, never quotient zero.

## 3. Small T: simple interval

For T<=p-2, the large-deficit ray above has F0<delta(T+1), threshold T+1. The small-deficit ray has F0=delta*T+T*g<delta(T+1) and the same threshold. If a target has a factorization of length n>=T+2, (1) allows subtracting p_0 and still leaving a positive start. Since h>=n, the ray at height h-1 and the residual at height one give length two. Hence mu<=T+1.

For sharpness take (q,B,h)=(a(T+1),0,T+1), all singles. Its deficit A=delta(T+1)+g(T+1), so A-W<delta because T+1<p. A<2W; a carry in a factorization of length>=2 would require all light summands, whose residues exceed M, impossible. Each carry-free atom then has residue zero and height h_i<=T<p; membership before wrap gives A_i>=delta*h_i and q_i>=ceil(D*h_i/p)=a*h_i. Every h_i>=2 splits into singles by allocation. Thus minimum length T+1. Consecutive gap witnesses for every v<=T are supplied in Section 6, giving Delta=[1,T] and c=T+2 by max Delta+2<=c<=mu+1.

## 4. Exact ordinary atom alphabet and universal shortening for T>=p-1

Let C=(D*M,p). Its deficit p*delta<W+delta<2W. Any carry in a two-positive-start split would leave deficit <delta, requiring two light starts with total residue M, impossible. Without carry all residues zero; in a split of height p both positive heights are <=p-1<=T, so their quotas require q_i>=a*h_i and sum >=ap=D+1, not D. Hence C is atomic. Call C and all singles ordinary. Any available point of height h>=2 and A>=delta*h is reducible except C: for 2<=h<p, q>=ceil(D*h/p)=a*h gives h singles by allocation; for h=p, q>=D, and equality forces B=0 (C), while q>=D+1=ap gives p singles; for h>p subtract C, leaving an available positive point of height h-p (enough deficit even before wraps). Thus every nonordinary atom falls under the special or vertical rule in Section 2; every atom at height h<=t_B is ordinary.

Any p+1 singles can be replaced by C plus a single, since (2) permits subtracting p*delta and still leaving a positive start. This is a local shortening of distance <=p+1 and length drop p-1. Iteration normalizes ordinary counts to c_p copies of C and l<=p singles, height p*c_p+l.

For the universal ray define H=T+2 in the large-deficit case, and in the small-deficit case also H=T+2 except when T=pr+p-1 with r>=1, when H=T+3. Indeed at T=p-1 and a=1 the minimal infinite residue-zero start is C itself, atomic at height p and all higher heights. In every case, for an ordinary factorization with h>=H, (2) and F0<=delta(T+1) allow subtracting p_0 and leaving a positive start, with (p_0,h-1) atomic. Its whole sum has length two.

## 5. Exact mu and upper bounds on G,c

Write T=pr+t, 0<=t<p. If a special/vertical atom occurs, any length>=3 has length two. For ordinary factorizations h>=H use the universal shortening. Otherwise normalize l<=p; h<=H-1. If t<=p-2, h<=pr+t+1, so c_p<=r and if c_p=r then l<=t+1<=p-1, otherwise c_p+l<=r-1+p. Thus c_p+l<=r+p-1. If t=p-1 then h<=p(r+1)+1; c_p<=r+1 and if c_p=r+1 then l<=1, otherwise length<=r+p. These are precisely mu upper bound floor((T+1)/p)+p-1.

For lower bound put j=floor((T+1)/p)>=1. Target (q,B,h)=(jD+1,0,pj) has length j+p-1: j-1 copies of C and p minimal singles of quotient a, since pa=D+1. Its deficit A=delta*h+k satisfies A-W<delta, A<2W. All carried factorizations of length>=2 would need two lights with residue sum M, impossible. Carry-free atom heights <=T, residues zero, hence ordinary. At height pj, any ordinary factorization shorter than j+p-1 has pure j copies of C (if c_p<j then length j+(p-1)*(j-c_p)>=j+p-1). Pure C has wrong quotient. This establishes mu.

For an upper endpoint n>=3 of a consecutive gap, a special/vertical atom and two others give gap<=1. If at least p+1 singles occur, the local shortening gives gap<=p-1. Otherwise use normalized counts c_p,l<=p. For h<=H-1, the count bounds imply gap<=n-2<=floor((T+1)/p)+p-3 (length one cannot coexist with another length). For h>=H choose a subset of height>=H as follows:
* t<=p-2: if c_p>=r+1 choose r+1 copies of C; otherwise c_p=r and l>=t+2, choose r copies and t+2 singles.
* t=p-1, H=T+2: if c_p>=r+2 choose r+2 copies; otherwise c_p=r+1 and l>=1, choose r+1 copies and one single.
* t=p-1, H=T+3: same but choose two singles in the latter case.
Enlarge to three atoms if selected fewer and n>=3. Each such subset shortens to two by the universal ray. Its size minus two is <=max(p-1,floor((T+2)/p)+p-3): for t<=p-3, r+t<=r+p-3; for t=p-2, r+t=r+p-2; for t=p-1 the size is <=max(3,r+3), whose drop <=max(1,r+1)<=max(p-1,r+p-2). This proves the claimed G upper bound, except for the improvement at T=p-1,chi=1 proved in Section 7.

The general c<=mu+1 follows by taking mu+1 atoms of a long factorization, replacing by a shorter one, iterating and directly connecting the resulting short factorizations. This equals the desired upper bound max(p+1,floor((T+2)/p)+p-1) whenever t=p-2, or t<=p-3 and r=1, or T=p-1. Otherwise the desired bound is mu: either t<=p-3,r>=2 or t=p-1,r>=1. Then mu>=p+1, so every special/vertical move and p+1-single move has distance<=mu. A normalized factorization longer than mu must have h>=H, and the same subset selections have size<=mu (in the first case r+t+2<=r+p-1, in the second r+3<=r+p). Thus each long factorization connects by moves of distance<=mu to a shorter one, and iteration proves c<=mu. This establishes the upper c formula including exceptional T=p-1.

## 6. Sharp gaps, all T

For any v>=1 in the ranges below, choose residue B with t_B=v and e=k ceil((B+delta*v)/k)-B-delta*v<=g if v<T. The v-band has beta>=delta>=(p-1)g consecutive integers, and e<=g in a cyclic block of g+1 residues modulo k; its complement has length (p-1)g-1, hence such B always exists. If v=T use B=0. In that case e=(T mod p)g. We only use v=T when either T<=p-2 or v=pj-2 (so e=(p-2)g); therefore always e<delta and e+2g<=k in the top case.

At q_v=ceil((B+delta*v)/k), deficit A_v=delta*v+e<W. The point at height v+1 is available (survives first wrap) and atomic: a split is carry-free, both starts heavy since B<L, each deficit <delta*v and residue <=B, so they fail before wrap and total heights <=v. This is valid even for finite multi-wrap columns.

Take target (q,B,h)=(q_v+2a,B,v+2). It has length two from the local atom plus (2aM,1). Its deficit A=delta(v+2)+e+2g. For v<T, A-W<delta by v<=T-1, e<=g, k>=3g. For v=T, A-W<2delta by e+2g<=k and W>delta*T+k. Also A<2W in both cases. In a carried intermediate factorization of length>=3, the interior case forces three lights, exceeding B+M since B<L. The top case B=0 forces at least two lights (at most one heavy), exceeding M. Without carry all intermediate summands have residues <=B and heights <=v, hence meet the prewrap deficit condition.

**Small gaps.** For v=1,...,min(T,p-2), every intermediate atom height<=v<p is a single because q_i>=a*h_i and allocation splits h_i>=2. The target has length v+2 into singles, since q_v>=a*v (v<p) and A>=delta(v+2). So 2,v+2 are consecutive, giving gaps 1 through min(T,p-2). This completes the small-T proof from Section 3.

**Large gaps.** For T>=p-1 and integers j>=1 with v=pj-2<=T, the target height is pj. It has j-1 copies of C and p singles: q_v=jD-2a+ceil((B+2g)/k), so remaining quotient q_v+2a-(j-1)D>=D+1=pa, and the total remaining deficit covers delta*p. Thus length j+p-1 exists. All intermediate carry-free atoms ordinary; at height pj any shorter ordinary length requires pure j copies of C, of the wrong residue or quotient (if B=0, q=jD+1). Hence 2,j+p-1 are consecutive. These give every gap p-2 through floor((T+2)/p)+p-3.

**Baseline gap p-1.** If T>=p, take q=(p+1)a, B=0, h=p+1. Length p+1 (all singles) and length two (C plus a single) exist. A=delta(p+1)+(p+1)g, so A-W<delta+g<2delta; A<2W. A carried intermediate factorization of length>=3 has two light summands, impossible at B=0. A carry-free intermediate would have maximum atom height p-1, <=T, so no tall atoms. Thus the gap p-1 occurs. If T=p-1,chi=0 instead choose B=min(E,g), so S0+B>g. The same q,h give all singles and C plus a positive residual; A-W=2delta+g-S0-B<2delta, two light residues exceed M+B (B<=E). No-carry intermediate heights<=p-1 and residues<=B are prewrap ordinary. This gives gap p-1 as well. If T=p-1,chi=1, gap p-1 must be excluded and is addressed next.

## 7. Exceptional boundary T=p-1,chi=1

Here E<g, S0<=g. We show every sum of p+1 singles has length three. A factorization containing a special/vertical atom has a 3-to-2 move; one containing C and >=2 other atoms has a three-atom subset of height>=p+2>=H, hence 3-to-2. All-single factorizations of length>=p+1 can use the length-three replacement just below (drop p-2). Shorter ones have gap<=p-2 simply by n<=p. This proves G<=p-2, sharp by Section 6.

Let the sum of p+1 singles have target (q,B,h=p+1).

**B>E, large deficit a>=2.** At B the minimal infinite ray has atomic height p-1 since t_B<=p-2; use (3). Removing it leaves residue zero and deficit >2delta by (2),(3), both for low B (A>=delta(p+1), F<delta(p-1)) and high B (A>=delta*p, F<delta). The residual deficit is a multiple of k, so it is at least 2ak=2delta+2g (the next multiple above 2delta because p>=3). It splits into two heavy singles.

**B>E, small deficit a=1.** Write beta=delta+k*v with v>=0 forward, v>=1 reverse. S0=k*v*T+1+E forward, or k(v*T-2)+1+E reverse. Chi forces v=0 forward or (only p=3) v=1 reverse, hence S0=1+E. If B<L choose R=min(B,g)>E, so t_R=p-2. At quotient p-2, residue R, the deficit F=delta(p-2)+(p-2)g-R lies in [delta(p-2),delta(p-1)). This point is a height-(p-1) atom: it survives wrap, has F<W, and in a carry-free split each heavy deficit <delta(p-2), both finite before wrap, total heights <=p-2. The residual after subtracting has deficit >2delta and nonnegative residue B-R, hence quotient>=2 and can allocate two heavy singles. If B>=L, put ell=ceil(L/k), R=min(B,k*ell)>=L. In forward orientation L=delta(p-2)+S0, ell=p-2; in reverse exceptional p=3, L=5g+S0, ell=2. The light start at residue R has deficit F=k*ell-R<delta, is infinite and all heights atomic (no carry, two light residues exceed M). Use height p-1, leaving deficit >delta(p-1)>=2delta, again enough for two heavy singles.

**B<=E, either a.** Necessarily q>=(p+1)a: without carry all summands are heavy with quotients>=a; with carry (2) gives A>=delta(p+1)+W-2delta>delta(p+1)+g, whereas q<=(p+1)a-1 would give A<=delta(p+1)+g-B. At minimal q0=(p+1)a, construct two heavy singles of quotient a and residue g (deficit delta), and one light start of residue and deficit

    B_l=M+B-2g, A_l=g-S0-B.

We have L<=B_l<M, 0<=A_l<delta, and A_l+B_l=M-g-S0 divisible by k: M-S0=delta*T+k+(M-W) is g mod k as T=p-1. Residues sum to B+M and deficits to A-W at q0, so these sum to the target in either orientation. The light starts with a wrap, giving deficit A_l+W-delta>=delta(p-2), enough for the subsequent p-2 steps. Its height p-1 is atomic because A_l<delta, no carry, two light summands impossible. Extra q-q0 can be added to one heavy quota. This gives length three.

The exceptional c lower bound is not implied by Delta. At q0=(p+1)a,B=0,h=p+1 there are length p+1 and length two. Every carry-free factorization of length>=3 consists of residue-zero singles, since atom heights<=p-1=T. Any carried factorization has one carry and residual deficit A-W=2delta+g-S0<2delta+g<3delta. At most one light summand is possible at residue sum M, so length<=3. At length three both heavy residues must be nonzero: a residue-zero heavy costs >=delta+g, and the second heavy >=delta, exceeding the residual deficit. The light residue is nonzero too. Thus it shares no atom with a carry-free length-(p+1) factorization. A distinct length-two factorization cannot share an atom with any other (canceling would equate an atom to a different factorization). Every chain leaving the carry-free length-(p+1) class has a step of distance>=p+1. So c=p+1 even though G=p-2.

In every nonexceptional case, the gap lower bound c>=G+2 (a length-crossing step has unequal residual lengths both >=2 after canceling common atoms) and Section 5 prove exact c. This completes the theorem.

## 8. Reproducibility

[Literal checker](../sims/minus_one_ratio68.cpp) builds numerical membership by the actual generators, walks the actual progression, identifies atoms by literal additive splits, computes exact length bitsets inside its diagnostic rectangle. Its rectangle explicitly includes all gap-witness coordinates, avoiding a false missing-gap report encountered at p=6,g=1,a=1,T=6,reverse u=1,E=16 (original cutoff x=1666; actual witness (1717,4) has L={2,4}). Compile g++ -O3 -std=c++17 minus_one_ratio68.cpp -o check. Runs ./check 7 1 1 12 (649 profiles, 7,031,941 cells, 330 reverse, 6 exceptional) and ./check 5 1 2 10 (639 profiles, 6,678,462 cells, 324 reverse, 8 exceptional) PASS; overlapping profiles are not distinct summed counts. Bigger all-profile runs exceeded local tool time and are not claimed complete. This bounded regression checks mu and all gaps, not c; c is established analytically. The [Lean arithmetic core](../sims/MinusOneRatio68.lean), Lean 4.36.0-rc2 --error=hasSorry -DwarningAsError=true, 14 standard-axiom-only declarations PASS, includes the variable-denominator count and subset selections, pure-height lower bound, carry inequalities and boundary separation. Semantic proof is prose, not full formal verification. The remaining major route is other modular-record spectra (notably numerator +1 mod p and then arbitrary coprime residues).
