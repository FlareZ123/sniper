# Linear near-half strip for the heterogeneous one-terminal path theorem

Agent46, 2026-12-06. New author-level partial theorem, strengthening the [quadratic near-half strip](near-half-terminal-agent46.md). Independent review and external priority pending; no additional original count.

## Statement

For positive integers L,c with L>=256c, put B=2L+c. Every nonempty weighted path on n vertices with positive integer departure delays, all nonterminal weights at least L, and sum of nonterminal weights <=B^2-1 has a B-slot cover with pairwise distinct radii in {0,...,B-1}. No upper bound or lower bound beyond positivity is imposed on the terminal delay. In particular S<=B^2+L-1 suffices for minimum delay L. This removes the quadratic-in-c condition and gives a fixed positive interval of ratios B/L, including all 2<B/L<=2+1/256; combine with the preceding quadratic strip whenever that has the weaker condition. The entire medium-delay range L>=ceil(B/3) and unrestricted paths remain open.

We use the exact departure-distance model and the previously established three-phase Hall inequality (H) of [the near-half proof](near-half-terminal-agent46.md#1-three-phase-matching-lemma). Its local interval covers and sorted Hall matching are independently kernel-checked in [NearHalfTerminalAgent46.lean](../sims/NearHalfTerminalAgent46.lean). A cover gives a burning schedule by proposing the center of radius r in round B-r; a redundant proposal already active can be skipped. All claims below are deterministic and constructive.

## 1. Small and medium orders; mass accounting

The cases n<=2B+1 follow the earlier near-half proof, Section 2, which uses only L<=B-L<=2L and the elementary size bounds B-T>=2, T<=B-L, N>=3T. These hold here since L>=256c, c>=1. We need only n>2B+1.

Set x=n-2B>=2 and E=sum_{i<n}(w_i-L). Then exactly

    E <= L(2c-x+1)+c^2-1.                                    (1)

Since E>=0 and L>=256c, we get 256(x-2c-1)<=c and x<=3c. The latter follows since x>=3c+1 would imply Lc<=c^2-1. Let Np=n-3 and form p_i=(w_i-L)+(w_{i+1}-L), i=2,...,n-2. Their sum is <=2E. These are valid costs above 2L for four-vertex balls [i-1,i+2] centered at i. A five-vertex ball [i-1,i+3], centered at i+1, has cost above 2L equal to max(p_i,p_(i+1)). None of these costs includes the terminal. Greedy packing gives q disjoint length-h blocks whenever >=h q qualifying starts exist; more precisely failure to find q gives <=h(q-1) qualifying starts.

## 2. Small excess order x<64

Write x=2q or 2q+1, 1<=q<=31. Also q<=c: otherwise x>=2c+2, (1) would require L<=c^2-1, impossible for c<31 under L>=256c. Set u=c-q.

Even x=2q: failure to pack q four-blocks with p_i<=u forces

    (u+1)(4L+2u+1) <= 2E <= 4Lu+2L+2c^2-2.

The upper minus lower is -2L+2(c^2-u^2)-3u-3 <= -2L+4cq-3 <0. Thus take q four-blocks and assign the q largest slots (all >=2L+u). Let m=q, s=0; residual order n'=2(B-m)-s.

Odd x=2q+1: if u>=1 and q+1 disjoint four-blocks have p_i<=u-1, take them, m=q+1 and s=1. Otherwise at most 4q pairs satisfy p_i<u (also true when u=0). Let h count p_i>u. Each pair not below u costs >=u and each above u at least one more. Hence

    u(4L+2u-2)+h <= 2E <= 4Lu+2c^2-2,
    h <= 2(c^2-u^2)+2u-2 <= 4cq+2c <= 126c.

At most 2h consecutive pair windows are spoiled, so n-4-2h>=5q (L>=256c). Take q disjoint five-blocks with both pairs <=u, assign the q largest slots; retain one full five-block and truncate each remaining block to four vertices with the same center, no increased radius. This removes 4q+1 vertices, m=q,s=0. In every small branch 1<=m<=min(c,32), 0<=s<=m, and x-2m+s>=0.

## 3. Large excess order x>=64

The preceding bound on x implies c>=16 and 3x<=8c. Set

    m4=ceil(9x/16),       m5=ceil(3x/8).

Then 1<=m5<=c, m4,m5<=x; s4=2m4-x and s5=3m5-x satisfy 0<=s_i<=m_i and 8s_i>=x. Moreover 64(m4-m5)>=11x. We will choose either m4 four-blocks or m5 five-blocks; the intentional extra deficit s_i makes the residual Hall matching robust even if the remaining excess is not uniformly distributed.

**Case I: m4<=c and four-block packing succeeds.** With u=c-m4, try packing m4 disjoint starts p_i<=u. If successful, use all m4 top slots, each >=2L+u. Set m=m4,s=s4. No further high packing is required.

**Case II: m4<=c but four-block packing fails.** Put u=c-m4 and v=c-m5, v>=u. At most 4(m4-1) pairs have p_i<=u. Let h=count(p_i>v). The two-threshold bound is

    (u+1)(Np-4(m4-1))+(m4-m5)h <= 2E.                    (2)

Indeed every pair above u costs at least u+1, and every pair above v costs at least v-u additional. This exploits the failure of the first pack to control the number of bad five-blocks. Substituting Np=4L+2c+x-3 and (1), and writing s4=2m4-x, gives

    (m4-m5)h <= L(4m4-2x-2)+2c^2-2-(u+1)(2u-s4+1)
               <= L(4m4-2x-2)+6cx.

For the latter inequality, c^2-u^2=m4(c+u)<=2cx, and (u+1)s4<=2cx since s4<=x and u+1<=2c. Remaining terms -3u-3 are nonpositive. Now 4(4m4-2x-2)<=x+8, x>=64, 256c<=L, hence

    128(m4-m5)h <= 32L(x+8)+768cx <=39Lx.

Combining with 64(m4-m5)>=11x gives 22h<=39L, in particular 5h<=9L.

**Case III: m4>c.** Put v=c-m5 and h=count(p_i>v). We have 16c<9x, whence 94c<53x. Directly (v+1)h<=2E. Since 8(v+1)>=8c-3x, (1) implies

    80E-72L(v+1) <= L(88c-53x+80)+80c^2-80 <0.

Indeed 88c-53x<-6c, and 6c-80>=c (c>=16), while L>=256c. Thus 5h<=9L in this case too.

In Cases II/III there are >=n-4-2h qualifying five-block starts (both adjacent pairs <=v), and n-4-2h>=5m5 because n=4L+2c+x, 5h<=9L and L>=256c. Pack m5 disjoint five-blocks, assign all m5 top radii, set m=m5,s=s5. This covers the full range of x allowed by (1), even x>2c+1. In every large branch 1<=m<=c, m<=x, 0<=s<=m, 8s>=x, and x-2m+s>=0.

## 4. Residual Hall matching

We have removed m disjoint consecutive intervals of width 4 or 5, with a cover using the m largest slots. Let B'=B-m=2L+u (now u=c-m), residual order n'=2B'-s, at most m+1 residual components. The last exceptional vertex, if present, is a component endpoint. Let T=ceil((n'-B')/2)=L+a with a=ceil((u-s)/2) an integer (possibly negative), and e=2a-u+s in {0,1}. Then 1<=T<=L+u=b. For e=1 include a left endpoint pair of a residual component of size >=2 (exists since n'>m+1); otherwise use interior triples only. All candidate centers are nonterminal, so eligible costs are their excess over L. Let N be their count; N>=4L+2u-s-2m-2+e. Increasing positional order and taking every third center makes three balanced disjoint phases. Since 2a=u-s+e, N>=3T and N-3T+3>=L-2c-1. The sum of candidate excesses is <=E.

If no phase provides the T cheapest centers matched to B'-T,...,B'-1, (H) says that E is at least one of

    (L+u)(N-3T+3),      pN, where p=b-T+1=u-a+1.

The first quantity is >=L(L-2c-1)>L(2c-x+1)+c^2-1>=E because L>=256c and x>=2. For the second, 2p=u+s+2-e, so 4p>=2(u+s+1), 2p>=u, 1<=p<=c (u+s<=c). As s<=m and c^2-u^2=m(c+u)<=2cm,

    pN >= 4Lp+2up-p(s+2m+2)
        >= 2L(u+s+1)+u^2-c(3m+2)
        >= L(2c-x+1)+c^2 + L(s+1)-c(5m+2).

The last step uses x-2m+s>=0. In the small branch m<=32, so 5m+2<=162<=256(s+1). In the large branch m<=x<=8s, so 5m+2<=40s+2<=256(s+1). Thus L(s+1)>=c(5m+2), and pN>=L(2c-x+1)+c^2>E by (1). Both alternatives contradict (H). A successful matching covers disjoint triples, with at most one pair, saving at least 2T-e=n'-B' singleton slots. Cover all leftover vertices by singletons using distinct smaller slots. This assembles the claimed B-slot cover.

The method uses linear scans and at most three sorts, O(n log n) arithmetic/comparison operations. The exact Ferrers-column gluing corollary from the earlier proof now holds whenever each column height k is <=2L or k=2L+c with either L>=256c or L>=2(c+2)^2, with capacity max(k^2,Lk). The new theorem extends a fixed ratio interval, not merely a sublinear additive strip.

## 5. Formal and computational evidence

[LinearNearHalfAgent46.lean](../sims/LinearNearHalfAgent46.lean), Lean 4.36.0-rc2: all 13 principal declarations kernel-check with standard axioms (propext, Quot.sound, Classical.choice) only, no sorry or custom axioms. They certify the new two-threshold counting lemma, exact order and rounding bounds, all three packing branches and residual Hall contradictions. The earlier Lean file provides literal departure walks, local geometry, pack, and labelled Hall. The analytic interval/slot assembly above is not yet a full Lean formalization.

[Constructive diagnostic](../sims/check_linear_near_half_agent46.py) uses the preceding independent literal distance/timed activation verifier. The diagnostic exercises the exact linear boundary and all branches, including failed overpacking and too-many-quad branches. Test counts recorded in the accompanying checkpoint. Finite tests are not the theorem.
