# Shifted near-full factors: all odd quotient indices for two infinite order families

Agent37, 2026-12-03. Analytic companion to [near-full mixed-color classification](nearfull-endpoints-agent37.md). Independent review and external priority pending; no additional original problem counted.

## Theorem

Let G=<a,b> be odd-order abelian, m=ord(a)>=3, d=[G:<a>] odd, db=ha, allowed sums 0,a,b. The desired endpoints are 0 and a/2.

**For every odd d and every carry h, a Hamilton path with these endpoints exists whenever the odd part of m+1 is at most 3.** Equivalently m=2^k-1 or 3*2^k-1 (m>=3).

More generally for d=4k+1>=5, set h_eff=(h-2(k-1)) mod m. If h_eff<=5 use the prior two-arm theorem. Otherwise let h0=min(h_eff,m+5-h_eff), and q=h0-3 for even h0, q=h0-4 for odd h0. If gcd(m+1,q)<=3, the desired path exists by the construction below. The d=3 mod 4 criterion is in the preceding theorem. The new criterion is sufficient, not necessary for the shifted family or unrestricted problem.

## 1. Shifted near-full template

First consider d=5. Cut all but one central vertex as in the previous near-full construction, with hole x=-t, 0<=t<=(m-1)/2. Transport the cut endpoints through the first opposite-coset pair using common deletion color 0, then through the final pair using the mixed near-full deletion. The first pair induces a cyclic arm-index shift +1 with no residue shift. Thus on n=m-1 cut residues in cyclic order relative to the hole, the central matching is the reversal of blocks (B,2,n-B-2), B=2t-1, and the final induced matching is the reversal of (A,2,n-A-2) shifted by -1 cyclically, where A=2 floor(H/2)-2 for H=(h+2t) mod m>=2. For t=0 central blocks are (1,n-1), i.e. B=-1 endpoint convention. This follows directly from the prior near-full template and uniform transport, without needing its component classification.

We will use only H=h+2t<=m-1 (no wrap) for h>=6. Then q=A-B-2 is h-3 for h even or h-4 for h odd, an odd integer >=3. Thus A>=B+5. In this regime the exact component count is given by the three-split graph below.

## 2. Three-split contraction lemma

For even n, even A<=n-2, and odd B>=-1 with q=A-B-2>=3, form the two matchings above, one shifted -1 and one unshifted (B=-1 endpoint convention). Write alpha=-B-1 and beta=alpha+n+2, modulo q. The graph has exactly the same number of components as the union of the cyclic reflections L:i->alpha-i and R:i->beta-i on Z/q, with the three vertices 0,1,2 split into left and right copies and the three additional connectors

    L0--L1, R1--R2, L2--R0.

A reflection fixed point contributes no loop; a split copy on that side is a zero-length endpoint stub.

Proof. Use positions 1,...,n, unroll the shifted matching on 0,...,n-1 and identify 0 with n. Its three reversals occupy [0,A-1], [A,A+1], [A+2,n-1]; the central matching occupies [1,B], [B+1,B+2], [B+3,n]. Temporarily keep 0 and n distinct and connect them by an edge, rather than identifying them; this does not change connectivity. The left shifted reversal joins 0 to A-1. On the common prefix [1,B], alternating the two reversals adds q, since their constants are A-1 and B+1. The q exit positions [B+1,A-2] acquire the cyclic reflection j->-B-1-j on local indices 0,...,q-1: the longer reflection sends B+1+j to q-j, then the shorter/longer alternation increases this by q until reaching an exit or the fixed endpoint. No cycles can be confined to the prefix. The remaining left connector 0--(A-1) is separate. If B=-1 add dummy position 0 in this exit template only, distinct from the original unrolled 0, adjacent to position 1 as an endpoint stub. Then the left reflection on the template positions 0,...,A-2 has fixed dummy 0 and reverses the actual positions 1,...,A-2; this gives exactly the same formula.

At the right end reverse coordinates by x->n-x. The shorter reversal has positions [1,R] with R=n-A-2; the longer occupies [0,R+q+1]. The latter connects the external n to B+3. On the q exits [B+4,A+1] the same translation contraction applies, with local reversed reflection j->-R-1-j. Number the middle interval [B+1,A+1] by 0,...,q+2; converting the reversed labels to these gives the right reflection i->R+5-i modulo q on indices 3,...,q+2. Its constant is beta=n-B+1 mod q. The two middle edges become {0,1} and {q+1,q+2}. The external chain (A-1)--0--n--(B+3) contracts to {q,2}. All vertices of the contracted tails are accounted for; no cycles lie wholly within them, by the nonzero translation. The left and right exit intervals overlap on shared positions only, with different matching colors, so contractions preserve components. Reading the middle positions modulo q identifies the copies of 0,1,2 precisely as stated; the three edges are the stated connectors. QED.

## 3. A sufficient condition and explicit arithmetic witnesses

Put delta=n+2=m+1, D=gcd(delta,q). Before splitting, the reflection graph has (D+1)/2 components, with one path (fixed residue class modulo D) and the other components cycles. This follows from the generated translations by delta and the reflection pairing the classes i and alpha-i.

If D=3 and alpha=2 mod 3, then the split residue 1 is on the path and 0,2 on the same cycle, in different residue classes. Their split connectors have opposite orientations along that cycle since both types of reflection exchange its two classes. Cutting the cycle at these two vertices leaves paths L0--L2 and R0--R2. The connector L2--R0 joins the fragments; L0--L1 and R2--R1 then attach the two ends of the original path fragments. Hence the full graph is connected. With B=2t-1, alpha=-2t, so t=2 suffices.

If D=1, put u=delta^(-1) mod q, k=(q-1)/2. Before splitting the single path starts at z=alpha/2=-t and follows z,z+delta,z-delta,z+2delta,z-2delta,... . For i=0,1,2, let j_i=(t+i)u mod q and let its position along this path be P(j_i), where P(0)=0, P(j)=2j-1 for 1<=j<=k, and P(j)=2(q-j) for j>k. Its split connector is traversed left-to-right for even position and right-to-left for odd position.

For clarity the following finite surgery rule is exact. Let p_i=P(j_i), b_i=p_i mod2, and let the order permutation of 0,1,2 be increasing p_i. The graph is connected iff

| order permutation parity | successful bit words b0b1b2 |
|---|---|
| even (012,120,201) | 000,010,011,110 |
| odd (021,102,210) | 001,100,101,111 |

To verify the table, cut the original path into four segments. In its order pi(0),pi(1),pi(2), let e_i be L_i when b_i=0 and R_i when b_i=1, f_i the other copy. The four segments have endpoints (start,e_pi(0)), (f_pi(0),e_pi(1)), (f_pi(1),e_pi(2)), (f_pi(2),end). Add the three specified connectors. Checking these eight-vertex matchings gives exactly the table (zero-length endpoint segments allowed). This supplies a constant-size exact test for D=1.

We now give an explicit successful t<=k-1 for every unit u, no search. For q=3 both units succeed at t=0. For q>=5, use

    t=0                    if 3u<=q, or 2u>q and (3u<=2q or 4u>3q);
    t=floor((u-1)/(q-2u)) if q/3<u<q/2;
    t=1                    otherwise.

To prove, at t=0 the positions correspond to 0,u,2u modulo q. If u<q/3, order 012 and bits 010 or 011; if q/2<u<2q/3, order 021 and bits 001; if u>3q/4, order 012 and bits 000. These are successful rows of the table. The unit hypothesis excludes boundaries q/3,2q/3 except q=3, and q odd excludes the other fractional boundaries.

If q/3<u<q/2 put w=q-2u<u, positive odd, t=floor((u-1)/w). Thus u-w<=tw<=u-1. For even t=2l the residues of the three positions are -lw,u-lw,-(l+1)w modulo q. The first and last are outside the positive half (since (l+1)w<=(u-1)/2+w<=k), while the middle is positive. Their path positions are 2lw,2(u-lw)-1,2(l+1)w, in increasing order exactly by u-w<=tw<=u-1. Bits 010 and order 012 succeed. For odd t=2l+1 the residues are u-lw,-(l+1)w,u-(l+1)w, with the first and last positive, middle outside. Their positions have order 210 by the same two inequalities, and bits 101 succeed. In both cases t<=u-1<=k-1. Finally, if 2q/3<u<3q/4 set v=q-u, so q/4<v<q/3. At t=1 the residues are q-v,q-2v,q-3v, of which the last two are positive. Positions 2v,2(q-2v)-1,2(q-3v)-1 have order 201, bits 011, hence success. Here t=1<=k-1. This proves the claimed bound.

## 4. Apply to d=5 and lift

Reflect h->5-h mod m if necessary, so a nontrivial h>=6 becomes h0<= (m+5)/2. For h even choose q=h-3 and t in [0,(m-h-1)/2]; for h odd q=h-4 and t in [0,(m-h-2)/2]. These are precisely no-wrap ranges, each containing [0,(q-3)/2] because m>=2h-5. A unit inverse gives t in this interval by Section 3. For D=3 and q>=9, t=2 also belongs to this interval. If D=3,q=3, then h=6 or7. For h=6 the first possible odd m with m+1 divisible3 is m=11 (m>=7), giving t=2. For h=7, m>=9 and t=2 works for m>=13; the sole remaining m=11,h=7 is handled by reflecting to h=9 and t=0: q=5, inverse of 12 mod5 is3, successful in the unit test and H=9<=10. Thus all cases under gcd<=3 are covered.

For d=4k+1, k>=1, use k-1 balanced pairs of opposite-coset transports (one color0 and one color1 per pair), then the two pairs of this d=5 construction. The balanced pairs leave cyclic arm-index shift zero and add k-1 to every residue. Equivalently among the r-1=2k-1 uniform pairs use C=k-1 color1 and net shift +1. The mixed final pair has effective carry h_eff=h-2(k-1) mod m; the exact same template applies. Reflection of actual carry h->d-h induces h_eff->5-h_eff, so all witness choices lift. For h_eff<=5, actual carry has a nonnegative representative h_eff+2(k-1)<=d and is settled by earlier two-arm detours. The previous near-full theorem covers d=3 mod4 for all carries when odd part(m+1)<=3; the case d=1 is just the central path. Combining proves the all-odd-index theorem.

## Replay

[Checker](../sims/shifted_nearfull_agent37.py) independently compares the shifted interval matching to the three-split graph and uses the prior full group graph constructor for direct lifts. 34,220 contraction comparisons, 18,484 unit witness comparisons, 27,884 nontrivial d=5 sufficient carry certificates (m<=501), 3,210 direct d=5,9,13 lifts all PASS. The all-order results are analytic; the unrestricted pair-endpoint assertion is still open, and no new original count is claimed.
