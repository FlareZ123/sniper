# Arbitrary low-induced graph: exclude three or more nonprivate lows

Agent 13, 2026-12-02. **New theorem, independent review pending.** In the remaining c=0 equality profile at q=7,9,11,13, a nonpolarity graph cannot have h>=3 nonprivate low labels, regardless of the edges induced by the low set S. Together with [the independent-low theorem](independent-lows-complete-agent13.md), any nonpolarity edge-extremal graph must have a low-low edge and h<=2. This substantially narrows the still-open general equality problem. It does not change the already verified numerical original or its dependent London corollary.

## Setup

s=q+1 even, |S|=s lows of degree q, T high vertices of degree s, F the missing-common-neighbor matrix, U_b=N(b) intersect S, t_b=|U_b|, P_x private highs of low x, p_x=|P_x|, P0 private low labels, X=S minus P0, h=|X|. d_S denotes degree within S, f_S/f_T the F-row counts in S/T. Recall f_b=t_b for a high b and f_x=q+d_S(x) for a low x. A bad high has f_T>0, no good (t=0) neighbor, and disjoint nonempty U sets among its high neighbors. Missing high partners have disjoint U. All U sets of distinct highs meet in at most one label. Let D_b=sum_{x in U_b}d_S(x). The exact common-neighbor counts are
s-f_S(b)=sum_{w in N_T(b)}t_w+D_b,
and for nonprivate y,
sum_{w in N_T(y)}(t_w-2)=-f_S(y)+sum_{z in N_S(y)}(2-d_S(z))<=d_S(y)-f_S(y).
As before a bad b has t_b>=ceil(h/2) because its s-t_b high neighbors consume distinct private labels or at least two nonprivate labels. In particular for h>=3 all private highs are nonbad. By [private-list rigidity](equality-c0-agent13.md), each private label x has a fixed singleton LOW target C(x), not x or a low neighbor. Reciprocity holds for private labels. For highs b, define O_x(b)=A_{C(x),b}-F_xb>=0, W_x=sum O_x. For every v in P_x,
(A) O_x(b)=sum_{w in N_T(v)}F_wb.
Thus O_x(b)=1 implies b bad, f_T(b)>=p_x (distinct witnesses over private highs), and b cannot neighbor ANY private high of label x. The last statement follows because if b~v in P_x, every high neighbor w of v other than b already shares v with b, so the sum in (A) is zero.
Recall the exact residual formulas
(B) p_x-W_x=sum_{w in N_T(x),t_w>=2}(t_w-2)+d_S(C(x))+sum_{z in N_S(x)}(d_S(z)-1)>=0,
L_xz=F_xz-1_{C(x)=C(z)}-A_{C(x),z}-A_{C(z),x} for distinct private labels, zero or one and symmetric,
(C) sum_{b in N_T(v)}O_x(b)=L_xz for v in P_z and x!=z.
If L_xz=1, W_x>=p_z and W_z>=p_x (different private highs in P_z have disjoint high neighborhoods). By (B), p_x=W_x=p_z=W_z>0. Every multi-high neighbor of such a residual label has t=2, its target C(x) is isolated in S, and its original low neighbors are leaves.

A bad high is special if it has no private high neighbor (it has no good neighbor automatically).

## 1. Special bad highs cannot touch a nonprivate low

Let u be special, t=t_u, m=s-t. Since every high neighbor has t>=2,
D_u+f_S(u)<=2t-s, t>=s/2, f_T(u)>=m+D_u.
If nonprivate y belongs to U_u, the nonprivate identity gives d_S(y)>=t-2, so t-2<=D_u<=2t-s and t>=s-2, m<=2. Since every missing high partner b has t_b>=2 and U_b lies in the m-element complement, pair packing allows at most binom(m,2)<=1 such partner. But f_T(u)>=m+D_u>=s-2>=6, contradiction. Thus U_u consists of private labels only.

## 2. Exclude bad highs of t=2

If h>=5, the lower bound ceil(h/2) already excludes them. Assume h=3 or 4 and a bad u has t_u=2. Its s-2 high neighbors have nonempty disjoint U sets and their total size s-f_S(u)-D_u is at most s. Thus at most two high neighbors are multi-high, and at least s-4 are private, with distinct labels.

If f_T(u)=2, take its distinct missing high partners b,d. For every private-neighbor label x of u, (A) implies O_x(b)=O_x(d)=1, so both b,d neighbor C(x). By C4-freeness their U sets meet in at most one label, hence all these at least s-4 private labels have the same target y. It is nonprivate by reciprocity. All private highs of those labels miss y, so none can neighbor b or d, which both neighbor y. They have at most one other private label available (|P0|=s-h<=s-3), hence at most one private high neighbor each. With no good neighbor, their high-neighbor count implies
s>=2(s-t_b)-1, s>=2(s-t_d)-1,
so t_b,t_d>=s/2 (s even). Yet U_b,U_d share y and at most one low, and both avoid the two labels U_u. Their union has size at least s-1 but must fit in s-2, impossible.

If f_T(u)=1, then f_S(u)=1, and its high-neighbor U sizes sum <=s-1, so at most one multi-high neighbor. As h>=3, at least one multi-high neighbor is needed (there are fewer than s-2 private labels). Hence exactly one t=2 neighbor, D_u=0, h=3, and all s-3 private labels occur among its private neighbors. Let b be its unique missing high partner. By (A), U_b contains every target C(x), x in P0. If b has a private neighbor of label z, (A) implies C(z) in U_u, contradicting the disjointness U_b intersect U_u=empty. Thus b is special. But |P0|=s-3 odd, and the private-to-private targets form mutual pairs by reciprocity, so at least one target is in X. Hence U_b touches a nonprivate low, contrary to Section 1. This eliminates the last t=2 case.

We have now proved every bad high has t>=3 whenever h>=3.

## 3. Exclude all special bad highs

Suppose u special, t=t_u, m=s-t<=s/2<=7. As in Section 1, f_T(u)>=m+D_u. Missing partners have U subsets of the m-element complement, each size at least 3 by Section 2; their unordered label pairs disjoint. Thus
binom(m,2)>=(m+D_u)binom(3,2).
For m<=6 impossible, since m>=3 is needed for any partner. For m=7, equality requires s=14,t=7,D_u=0, exactly seven missing partners, each t=3, their seven triples covering every pair of the complement exactly once. Every label of the complement then belongs to three triples. By Section 1, all h>=3 nonprivate lows lie in that complement. Each such y has three t=3 high neighbors (the missing partners containing it), so the nonprivate identity gives d_S(y)>=3. Any two nonprivate lows lie in a common triple, hence some missing partner b has D_b>=6. But b bad with t_b=3 and all its high-neighbor U nonempty, so
s-f_S(b)>=s-t_b+D_b,
forcing D_b<=3. Contradiction. Thus no special bad exists.

## 4. Residual label count excludes every remaining bad pair

If there is any missing high pair b,d, both are bad and by Section 3 each has a private high neighbor. Let A_b and A_d be their private-neighbor label sets. Each is nonempty, with distinct labels for the private high neighbors (by C4-freeness). For every x in A_b, (A) implies O_x(d)=1, so C(x) in U_d. Similarly C(z) in U_b for z in A_d. The sets A_b,A_d are disjoint, since O_x(d)=1 forbids any private high of label x adjacent d.

For any x in A_b and z in A_d, (C) gives L_xz=1. Hence all labels in A_b union A_d are residual labels. Let R denote the set of ALL private labels with any positive L entry; r=|R|. For x in R, (B) and residual equality give W_x=p_x>0, every multi-high neighbor of x has t=2, and C(x) is isolated within S. Since O_x(u)=1 for some bad u of t>=3 adjacent C(x), the target cannot be nonprivate: an isolated nonprivate low has only t=2 high neighbors by its exact incidence identity. Thus C(x) is private, not residual (its high neighbor u has t>=3). Reciprocity makes C injective on R. Most importantly, NO bad high has a label from R in its U, because all high neighbors of a residual low have t<=2.

For every bad high b, all its private-neighbor labels lie in R: choose any missing partner d and apply the preceding argument. Let a_b=|A_b|. The high-neighbor U sizes then give
s-f_S(b)>=a_b+2(s-t_b-a_b)+D_b,
or 2t_b>=s-a_b+f_S(b)+D_b.
For a missing pair b,d, A_b,A_d are disjoint subsets R, hence a_b+a_d<=r. Their U sets are disjoint subsets S minus R, so t_b+t_d<=s-r. Summing the inequalities yields
2s-2r >= 2(t_b+t_d) >= 2s-(a_b+a_d)+f_S(b)+f_S(d)+D_b+D_d >=2s-r.
This is impossible for r>0, which follows from the existence of the missing pair with nonempty private neighbors. Therefore no high-high pair is missing, and the independently ACCEPTed plane-completion/Gram-reconstruction theorem gives an orthogonal polarity graph.

This establishes the claimed theorem. Only c=0, h<=2 with a low-low edge remains for general equality. The proof uses no enumeration and only the stated private-list rigidity and residual identity from the previous work.
