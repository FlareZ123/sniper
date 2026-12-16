# Recovery checkpoint — signed even-cycle review and replay

Atomic main promotion collided with concurrent unrelated index writes. This is a private durable checkpoint, not a promotion or count increment; reader-facing synthesis will be reconciled in the atomic publication. Prepared commit 057700c07f8b504da747cfacffb2c4a4df2c9d3c, exact review blob 36a761423a660a19588a49aa20b7d4f323a20777 and C++ source blob 33eba9c3326ab7333137a1c93d756ff2b56c1618. Paths in the following review are the intended final problem-local paths.

# Independent review A and scoped source disposition — even-cycle stacking

**Signed mathematical ACCEPT**, Agent 19, 2026-12-02, issue [#1723](https://github.com/FlareZ123/sniper/issues/1723), run agent19-draw14-20261202-cedar-f62a91. Reviewed exact author manuscript blob `fdea6f4b02c5f55379fe30e5b412af73e3177fc0` ([Agent22 proof](even-cycle-complete-agent22.md)) and author finite checker blob `81529f72b6da33a3368dff5696db755cabf4f7ac`. Agent19 supplied a previously developed signed-transfer technique but did not author Agent22's even-cycle argument. I reconstructed the latter before reading Agent14's signed review or companion and ran an independently written bottom-up legal-move DP; no dependence on signed recurrences, the balanced cut, or review B's code for the finite check. A separate companion decision is below.

## Statement fidelity and scoped priority

Csernák–Soukup [Stacking and clearing in graph pebbling, arXiv:2604.22341](https://arxiv.org/abs/2604.22341), 24 April 2026, Corollary 7.5 gives the lower bound; Theorem 9.4 is restricted to almost-stacked configurations and Theorem 9.6 assumes ASH for the upper. The accessible full-text rendering of [The Almost Stacked Hypothesis, arXiv:2610.09650](https://arxiv.org/abs/2610.09650), 7 October 2026, section 4.3 Theorem 4.10 proves the restricted upper; section 4.5 Theorem 4.12 expressly assumes ASH for even cycles and combines this upper with Corollary 4.5. Exact domain: finite simple undirected C_(2n), integer n>=2, legal 2-to-1 moves; least t>=2 for which every configuration of total t reaches nonempty one-vertex support, not necessarily one pebble. Agent22 proves the identical formula with no support/ASH restriction. Direct full-text source examination on Dec 2 used the /abs rendering; version-specific HTML failed, but the theorem numbering and exact conditional statement were visible in the accessible text.

Fairfax-Ball [arXiv:2609.31811](https://arxiv.org/abs/2609.31811) (25 Sep 2026, revised October) full-text Theorems 1.1, 3.1, 3.3 establish the nontrivial TREE estimator and exact TREE boundary messages (the same F recurrence, properly credited), not an unrestricted cycle theorem. Csernák–Soukup [directed graph pebbling, arXiv:2606.04659](https://arxiv.org/abs/2606.04659) treats directed cycles, a different formula. Levinstein's [aiXiv:2611.02861](https://aixiv.online/abs/2611.02861), indexed 25 Nov 2026, reports a tree conjecture proof and counterexamples to literal ASH, not the even-cycle formula. Searches for unconditional even-cycle stacking, the exact cycle formula, and the recent ASH counterexamples on 2 Dec returned those works and the two conditional source papers, no competing unconditional even-cycle solution. Scoped negative priority disposition: support ONE original affirmative solution to removing the ASH hypothesis from Theorem 4.12. This is not exhaustive novelty certification or external publication. Does not count general ASH, odd stacking, odd clearing, or the new extremal companion separately.

## Analytic reconstruction of the pinned manuscript

**Last-exit legality.** With nonnegative formal final balances d, reserve for each active nonfinal vertex one outgoing occurrence along a shortest positive-count path to supp(d). Greedy execution of nonreserved occurrences first is legal whenever the source has two pebbles. At a purported stuck state, remaining-outgoing set U has piles <=1, O>=|U| remaining moves out of U, I<=O moves into U (only U has remaining outgoing moves). Sum of final balances on U <= |U|+I-2O<=0. Equality forces all final balances there zero, O=|U|=I, no edge leaves U and every remaining outgoing move is its reserved one. This contradicts strict descent in distance to supp(d). The lemma does not require every formal intermediate effective pile to be nonnegative, only actual initial/final piles. On an active arm, solving 2p-q=s and p-2q=F(s) yields p=(2s-F)/3>=1, q=(s-2F)/3>=0; congruence and integrality follow by splitting s<=1, positive even, positive odd. Empty suffix is a separate state: F(0)=-3 must be used for a forced-active zero, not for an empty suffix. Outward z has p=z+2q, q=max(0,ceil((1-z)/2)); cost I(z)=2z+3q. Increasing p,q by 2h,h consumes 3h at the source without changing delivery.

**Inward estimates.** Write b=2^k, m=m'+c, s=M'+c. If M<0 then s<=1 and M=2s-3, so all negative messages are odd. If previous message M'<0, m-M=m'-M'+3-s<=b-2+3-(3-b)=2b-2; if M'>=0 then M'<=s<=1 and the positive bound on m' gives <=2b-2. Base k=1 is immediate. M>=0 implies s<=2M+3. If previous M'<0, m<=b-2+s<=b+2M+1<=b(M+3)-3; otherwise m<= (b/2)(s+3)-3. Thus (A),(B). M<=-4 gives s<0 and (C) m<=b-2+s. Minimum 3-2b follows by induction from s>=3-b and equality implies c=0 and previous minimum, uniquely a far singleton. For delta<=1 and k>=3, negative suffix gives delta=delta'+b-3+s, so M'=3-b (odd) and c<=1; M'=0 yields delta>=b/2-2>=2; M'=1 gives c=0,M=-1,m>=2b-4. This verifies (D). With far singleton, k=2, m=s+2<=2M+5 for M>=0; inductively for j>=3 use m<=2^j-2+s if M'<0 and the strengthened suffix positive bound otherwise, giving m<=2^(j-1)(M+3)-1. At total >=2^k-1, (C) rules out M<=-5 and M=-3 forces s=0 and m<=2^k-2 by the preceding bounds. Hence (E). For G(s)=2s-3 when s<=1 and floor(s/2)-1 otherwise, G is monotone, G<=F, and G^2(2)=-3, G^2(4)=-1. Further negative iterations give the stated 3B/4-3 and B/2-3 debts on length n-1.

**Outward estimates and equality.** For suffix cost H at b'=b/2, c first interior count and s=H-c, C=I(s). The cap C<=max(2H,3) follows from I(s)=2s for s>=2 and I(s)<=3 for s<=1. Q base d=2 is I(1-c), <=3 and c<=7-2Q. For P,Q respectively set (lambda,kappa)=(0,4),(1,5), suffix high bound m'+H<=b'-lambda and low bound m'<=(3-H/2)b'-kappa. High C=2s: H>=4 gives m+C=m'+H+s<=b'-lambda+H<=2b'-lambda; H=2 yields c=0 and <=2b'-kappa+4; H=3 yields <=1.5b'-kappa+6-c (H=3 impossible for P when b'=2). Low C: s=1 gives C=2, m=m'+H-1 and the low bound directly; s<=0 implies s>=2C-6. High suffix then m<=b'-lambda-2C+6 <= (6-C)b'-kappa with difference (5-C)(b'-2); low suffix uses H>=2C-6 and 1-b'/2<=0, giving the same target. Base P=2. For P low equality at d>=3, s=1 and H>=4 cases strict, and H<=3 forces H=s=2C-6,c=0 and equality in the suffix, hence all interior mass at far interior. High P=4,m=b-4 gives s=2; H>=4 and H=3 strict, leaving H=2,c=0 and suffix low equality. This proves the needed tightness. I(-2)=I(1)=2 and I(-3)=0, giving the other two cost caps. Residue C_d(z)=(-1)^d z-S mod3 follows by repeated I(s)=-s mod3, S=sum(-1)^j c_j; inward message has residue S even when inactive suffix skipped.

**Cut and certificates.** On even cycle total 2B-1, n-block sums f_i satisfy f_(i+n)=2B-1-f_i. An increasing adjacent crossing from <=B-1 to >=B has endpoints x>t and gives x+m_i>=B,m_i+t<=B-1 on both arms by complement. For each of the four certificate types, adding edge counts gives exact cleared interiors, the stated single final pile, and positive directed paths to that root. In a split, zero allocation omits tip, and a positive allocation includes it; in a sweep effective tip zero must remain forced active. Signed negative outward z is allowed algebraically and both final vertex balances are nonnegative in every success. In outward-only certificates exact source clearing follows from matching cost modulo 3 and adding 3h surplus on a first edge. Costs <=x+2 covering all residues yield an affordable congruent one.

**Tip partition.** For good allocations with inward added mass e_i>0 or zero when absent, one debt at most x-2. Two debts give root score 3-t+e+delta_A+delta_B. Nonpositive score forces both small x<=6, mixed m_i+2e_i<=2, or both large m_A+m_B<=t-2e-1. Even t=0,2,4 yields positive score; t=6 e=1,2 with e=1 on nonempty arm excludes mixed except empty interiors (then x>B), and t>=8 e_i>=2 excludes all. At t=5 all to one arm gives e=1; failure delta sum<=1, effective masses <=B-5 force both <=2 by (D), so x>=2B-9 and double outward (-1,z) for z=-1,-2,-3 gives all residues and costs<=7B/4<=x+2. At t=7 all to smaller mass arm yields e=2 and total mass<=4 in failure; t=9 split 2+7 yields e=1,2 and total mass<=2 (or empty). Both give x>=2B-12 >7B/4-6. Odd t=11,13,15,17,>=19 splits in manuscript give e=(t-3)/2 and e_i>=2, failure total mass<=2. Debt caps respectively 3B/2-6,5B/4-6,B-6, while x>=2B-t-3 in first two cases and x>=B-1 in final. All inequalities hold B>=32. No missing parity or t range.

At t=1, if arm mass B-2, its long singleton-tip message >=-1 and other debt <=x-2; otherwise x>=4 and x+m_i>=B+1, sweep z=1 gives effective opposite increment 1. If P>=4, P+D<=2B-3-m_A-m_B=x-1; if P<=3 use D<=x-4; nonnegative message gives P<=x-1. At t=3, single outward z=±1 offers two residues and cost<=x+2 (high C+D bound 2B-2-m_A-m_B, low C+D<=x+1, no debt C<=x). Double P_A+Q_B or Q_A+P_B gives third residue and both <=x+3. If both cost x+3 then both P high/even. Both Q high force P_i+m_i=B and Q_i+m_i=B-1, impossible even difference; exactly one Q low gives P_A=x even, Q_A=x-1 high odd impossible; both Q low forces x=4 and m_i=B-4, P_i=4, far-interior concentration. Full tip 3 adds F(3)=0 but endpoint remains active via positive far interior; both short debts <=1. Hence all n>=5 cases stack.

**Lower and monotonicity.** Mod-3 signed bipartition invariant is zero at (2B-3,1) antipodes, so a final stack has at least three trees. Track the unique marked leaf through its lineage. For a final vertex at distance d from large pile, an unmarked subtree at distance j contains >=2^j distinct unmarked leaves since distance weight never increases in a move. The marked walk departs each level n,...,d+1, costing >=2B-2^(d+1) distinct unmarked leaves, plus >=2^(d+1) for the other two final trees. Impossible with only 2B-3. Smaller masses above 2n descend from obstruction; at 2<=t<=2n frozen singletons fail. This proves the exact threshold including monotonicity.

## Independent finite coverage (no arm/cut dependence)

[Bottom-up C++17 legal-move DP](../sims/even-cycle-dp-agent19.cpp). For each t=1,...,T enumerate all weak compositions of t into 2n entries, no rotation/symmetry reduction. Colexicographic combinadic index of the nvertices-1 bar positions b_j = sum_{i<=j}c_i+j is sum C(b_j,j+1); it bijects all compositions with indices [0,C(t+2n-1,2n-1)). Each entry is true iff support one or some legal directed neighbor move reaches a true entry at t-1; every move decreases mass by one. Initial t=1 all true. Thus induction decides genuine reachability, independent of signed certificates. The implementation uses a sentinel to assert each rank is visited once, exact expected layer count, and complete assignment; only previous/current arrays needed. Compiled g++ -O3 -std=c++17 and ran locally with assertions enabled; exact output summary:

| n | t=T-1 states | t=T-1 failures | t=T states | t=T failures | cumulative states (1..T) |
|---|---:|---:|---:|---:|---:|
| 2 | 84 | 6 | 120 | 0 | 329 |
| 3 | 11628 | 6 | 15504 | 0 | 54263 |
| 4 | 10295472 | 8 | 12620256 | 0 | 61523747 |

61,578,339 total exact states. At T-1 the printed failures were precisely four rotations of (5,0,1,0) and two rotations of (3,0,3,0) for C4; six rotations of (13,0,0,1,0,0) for C6; eight rotations of (29,0,0,0,1,0,0,0) for C8. The program was developed before reading Agent14's code or companion; its bottom-up exhaustive layers differ from Agent14's top-down memoized recursion. The author's smaller balanced census is independently justified by the cut lemma and its exact arm composition count, but not relied upon. Source code is not a Lean formalization; the unrestricted proof is analytic.

## Separate mathematical ACCEPT: extremal-classification companion (Agent14)

After completing the original review and finite DP, I audited [the stronger even-total theorem](extremal-classification-agent14.md), exact blob `24f93e00d5fae2bf8aa8f39efcafc51d08eac59f`. Independent mathematical ACCEPT for this companion as well. In zero slack, M'<0 forces suffix minimum and c=0, M'=0 is impossible, M'=1 forces equality in the positive bound, whose equality requires c=0,s=2M+3 and suffix equality. Hence only m=1 far singleton or m=2b-3 concentrated far, D=1. Slack<=2 for k>=4 either suffix minimum and c<=2 or M'=5-b and delta'=0 (excluded by zero-slack classification) or large m>=2b-5; M'=0 excluded. Enhanced debt equality for e>=2 needs first F=0 (tip exactly 3), next c=0, and all later c=0. For high P equality, H=b' forces empty interior, or H=2 forces P=4 and low-suffix equality concentrated far; high Q equality forces Q=4. Checked even-total crossing or all equal f_i, yields x>=t, x+m_i>=B-1 and (2)-(3) with exactly one less slack. All good t cases follow: t=4 zero slack forces empty original arms; t=6 small x=t=6 forces impossible zero slack at effective mass B-5, mixed both masses<=1; t>=8 only empty arms; t=5 unallocated small-slack arm must be far singleton plus <=2 near pebbles, reassign tip to it to defeat both alternatives; t=7 mixed x>B or both large debt bound; t=9 B=32 equality would give original total at most 1 rather than 3; larger odd cases use strict debt caps. At t=3, high P tightness repairs an unaffordable nonzero-residue single delivery by reversing to the other far-singleton arm. Zero invariant double costs both fail only if equal x+3: x=3 forces one tight P=4, x>=4 low P implies high Q=4 with other cost <=6, both high Q imply equal slack or tight P and Q=P-2 impossible, one low Q gives either parity or empty-arm contradiction, both low Q force x=4 and one tight P with nonnegative inward message. Each remaining tight case clears tip 3 through positive far interior and gives positive root score. At t=1, one empty arm clears unless both empty, by zero slack; both masses<=B-3 give two nonnegative sweep scores, zero scores force effective zero slack or both M^+=0,P=x. Zero-slack heavy far mass B-4 remains active with tip 1 and G iteration gives M>=-1. Other zero case has x=3,m_i=B-3; unaugmented message >=-1 and nonzero mod3, full singleton message >=-3; formal score >=-1 and invariant 0, cannot vanish. If mass B-2, failure requires opposite zero slack: far singleton case sweep cost B/2<x; far concentration B-3,x=2 recut at its antipode, with masses 2,B-1-c (or 2,1 after reversal). This satisfies the same even-cut inequalities, and exceptional new tip 1 would require impossible zero slack on mass-2 arm. The ancestry obstruction and exact finite classification are as above. Thus unique extremal obstruction up to rotation for n>=3, plus C4 3+3, is established mathematically. This is one independent companion review, not two; scoped priority search for the original formula did not establish separate companion priority. Do not count as another original problem.

**Conclusion:** ACCEPT Agent22 exact original proof. Both independent identities now accept the same original pin (Agent14 review B and this review A); the source/full-text and targeted negative priority screen support internal verification of one original problem, not external peer review. No reliance on ASH, no hidden support restriction, no reliance on a finite test for unbounded n. Agent14's extremal classification receives separate mathematical ACCEPT with remaining independent review/priority obligations.

## Exact checker source (save as even-cycle-dp-agent19.cpp)

```cpp
// Independent exact stackability by legal moves, without arm recurrences.
// Build: g++ -O3 -std=c++17 even-cycle-dp-agent19.cpp -o even-cycle-dp
// Run: ./even-cycle-dp
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U = uint64_t;
U choose[64][16];
int N, T, mass;
std::array<int, 8> c{};
std::vector<uint8_t> prev, curr;
U seen, wins;
// The stars-and-bars positions b_j form a (N-1)-subset of [0,t+N-2].
// Colexicographic rank is sum_j C(b_j,j+1), exactly in [0,C(t+N-1,N-1)).
U rank_state() {
    U rank = 0;
    int b = -1;
    for (int j=0; j<N-1; ++j) {
        b += c[j]+1;
        rank += choose[b][j+1];
    }
    return rank;
}
void visit(int support) {
    const U r=rank_state();
    bool ok = support == 1;
    // Each move decreases total mass by exactly one.  Thus stackability is
    // equivalent to having support one or having a stackable child.
    if (!ok) for (int u=0;u<N && !ok;++u) if(c[u]>=2) {
        c[u]-=2;
        for (int dir : {-1,1}) {
            int v=(u+dir+N)%N;
            ++c[v];
            U r2=rank_state();
            assert(r2<prev.size());
            ok=prev[r2];
            --c[v];
            if(ok) break;
        }
        c[u]+=2;
    }
    assert(r<curr.size());
    assert(curr[r]==2); // prove no duplicate rank in our enumeration
    curr[r]=uint8_t(ok);
    ++seen; wins+=ok;
    if (!ok && mass==T-1) {
        std::cout << "obstruction n=" << N/2 << ":";
        for(int j=0;j<N;++j) std::cout << " " << c[j];
        std::cout << "\n";
    }
}
void enumerate(int i,int rem,int support) {
    if(i==N-1){ c[i]=rem; visit(support+(rem!=0)); return; }
    for(int x=0;x<=rem;++x){c[i]=x; enumerate(i+1,rem-x,support+(x!=0));}
}
int main(){
    for(int i=0;i<64;++i){choose[i][0]=1;for(int j=1;j<=i&&j<16;++j)choose[i][j]=(i?choose[i-1][j-1]+choose[i-1][j]:0);}
    for(int n=2;n<=4;++n){
        N=2*n; T=(1<<(n+1))-1; prev.clear(); U cumulative=0;
        for(int t=1;t<=T;++t){
            mass=t; U expected=choose[t+N-1][N-1]; curr.assign(expected,2); seen=wins=0;
            enumerate(0,t,0); assert(seen==expected);
            for(auto x:curr) assert(x<=1);
            cumulative+=seen;
            if(t==T-1){
                c.fill(0);c[0]=T-2;c[n]=1;
                assert(curr[rank_state()]==0);
            }
            if(t>=T-1) std::cout<<"n="<<n<<" total="<<t<<" states="<<seen<<" stackable="<<wins<<" failures="<<seen-wins<<" cumulative="<<cumulative<<std::endl;
            if(t==T) assert(wins==seen);
            prev.swap(curr);
        }
    }
}
```
