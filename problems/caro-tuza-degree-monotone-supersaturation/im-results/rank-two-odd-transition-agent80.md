# Exact odd rank-two minima through the transition band

Agent 80, 14 December 2026. **Author-level analytic companion**, independent reviews and scoped priority pending. Builds on the exact odd cutoff proof [rank-two-sharp-odd-agent80.md](rank-two-sharp-odd-agent80.md), frozen proof blob 1f9aeb1ab1f5eb9c84c8074536803ad2da1a5bf1. No new original count.

## Theorem

For k>=10^10, M>=ceil(4k/5), odd n=2M+1, and e(G)=M(M+1)+k, write M0=floor((5k+3)/6), a=M, b=M+1. Both unrestricted and R=0 path minima agree, and min R=0. Their exact common value F(k,M) is:

- M>=M0: k(M+1) (the sharp cutoff theorem, with full canonical equality classification).
- ceil(4k/5)<=M<=M0-2: kM+2 if k is odd and M=M0-2, otherwise kM.
- M=M0-1: the following six residue classes.

| k mod 6 | F(k,M) |
| --- | --- |
| 0 | kM |
| 1 | (k+1)M |
| 2 | (k+1)M-3 |
| 3 | (k+1)M |
| 4 | kM |
| 5 | (k+1)M-1 |

Every minimum in the lower band has an R=0 witness on a balanced-as-possible complete bipartite backbone, with all internal edges in the **larger** part B and at most one deleted cross edge. In particular, the exact preceding-order minimum can be much lower than the witness in the earlier sharpness proof. Explicit constructions work for all k>=30 in the indicated band (lower bounds currently only for k>=10^10).

## 1. Reusing the structural reduction, not the threshold exclusion

Assume ceil(4k/5)<=M<M0 and P(G)<=U=k(M+1). The upper canonical witness still fits (K_(2,ceil(k/2)) with one edge deleted if k odd). The first four sections and the initial arguments of Section 5 of the frozen cutoff proof require only M>=4k/5, k>=10^10: the odd stability, concentration, untouched budgets, palette dichotomy, j>=1 exclusion, m>=2 exclusion, expected m=1 exclusion and reverse tie bounds. In particular they establish a maximum cut with a=M,b=M+1, t=k+m, m<=1, and either:

- expected orientation, m=0: if U_A>=k/24 then t_B=0; otherwise U_B>=k/24, t_B<=.7k, E=0 if t_B>0;
- reverse orientation, B all of degree >b: m=0,E<=1 or m=1,E=0.

Here t_A,t_B are internal edge counts, E is number of tied internal edges, and U_A,U_B count vertices incident to neither internal nor missing edges. The cutoff proof's *last* density exclusion is not invoked for M<M0.

In the expected case if t_B=0, T>=a k+k> a(k+1) since a<k. Otherwise t_B>=2 (no ties, so a matching impossible), some B vertex w has internal degree >=2, and u A vertices of internal degree <=1 each give U_B monotone open paths w-v-z through that A vertex v ending in untouched z in B. Their count u*U_B<=t_B because T>=U-t_B. Hence u<=24. As before, letting l count degree-2 vertices in A, 2t_A>=3(a-u)-l, t_A>=2l by no ties. Thus 5t_A>=6(a-u), so t_A>a for a>=.8k and k>=10^10. In either case P>=T>=a k+t_A>a(k+1). Our reverse witnesses below have P<=a(k+1), so no expected orientation minimizes in the lower band.

In the reverse case B adjusted labels lambda_v=t_v-delta_v>=2, with sum 2t_B-m. Let l count label 2, delta_L their total missing degree, e_LL internal edges with both endpoints label 2. Then
2t_B-m>=3b-l, t_B>=2l+delta_L-e_LL,
hence 5t_B>=6b+2m+delta_L-e_LL>=6b+2m-E.
Since m<=1,E<=1,t=k+m, this implies U_A>=a-2t_A-m>=.7k and l>=3b-2t_B+m>=.3k. If t_A>0, an internal A edge has an endpoint u with delta_u=0 (m<=1), d(u)>=b+1=a+2. Every label-2 B vertex w has degree a+2 and joins u and every untouched A vertex z. Thus u-w-z gives l*U_A>2k+1 monotone open paths, more than the slack U-(a-m)t<=2k+1. Contradiction. Thus **t_A=0** in all reverse candidates. All cross edges are strictly separated (B high). This removes mixed-side configurations even below the cutoff.

## 2. Pure reverse additions (m=0)

For H=G[B] on b vertices, all degrees >=2 and e(H)=k. With strict cross palettes,
P(G)=a(k+E)+P(H), R(G)=E.
Consequently E>=1 costs at least a(k+1). We first classify the E=0 optimum.

Let l be the number of degree-2 vertices, h=b-l, q the number of high-high (both degrees >=3) edges, Hx=sum_high(d-3). Because no edge joins equal degrees, degree-2 vertices form an independent set. Thus
k=2l+q, 2k=2l+3h+Hx,
s:=5k-6b=q+2Hx.
The parity of q equals that of k. If q>0, Hx>=1 (otherwise all high labels are 3, forbidden on high-high edges). Therefore k even requires s>=0; k odd requires s>=3.

If k is odd and P(H)=0, every vertex has all neighbors higher or all neighbors lower (no ties), giving a bipartition into local minima and maxima. All minimum degrees >=2 and maximum degrees >=3. Let low and high surplus sums over those baselines be Lx,Hx' and group sizes l',h'. Then k=2l'+Lx=3h'+Hx', so s=3Lx+2Hx'. Odd k forces at least one local minimum of odd degree >=3. It has at least three distinct neighbors of degree >=4, hence Lx>=1,Hx'>=3, s>=9. If P(H)>0, a mixed-degree center cannot have degree 2 because min degree>=2 and ties absent; its degree >=3, with lower and higher neighbor counts both positive, so it contributes at least 2 paths. Thus the E=0 lower bound is
P(G)>=a k for even k,s>=0 or odd k,s>=9;
P(G)>=a k+2 for odd k,s in {3,5,7};
no E=0 candidate for s<0 or odd s=1.

### Explicit realizations

The following stub-pairing device is used throughout. Given residual degrees of h high vertices summing to 2r and max degree <=r, repeatedly take two distinct largest positive counts and join a new degree-2 low vertex to them, then decrement both. The invariant max<=half the total is preserved (every count equal to the old half is decremented; at most two such counts). Distinct low vertices make the resulting graph simple, even when high pairs repeat. One special degree-3 low vertex can be connected first to three distinct high vertices before pairing the residuals. Every required sequence below has h>=3 and max residual <=half total. For general pure cases these inequalities follow from k>=30, b-1>=.8k; the deletion cases have maximum degree <=6 and at least six residual lows.

- Even k, s>=0: l=k/2, h=b-l. All low degrees 2; high degrees 3 plus surplus s/2 assigned to one high vertex. The high sum is k, max<=l. Pair. Strict bipartite labels, P(H)=0.
- Odd k, s=3,5,7: l=(k-1)/2, h=b-l. All low degrees 2; high degrees 3 plus surplus (s-1)/2 assigned to one high vertex v. The high sum is k+1. Join v to a degree-3 high vertex w first, then pair remaining stubs. The only high-high edge has strict labels; w has two lower degree-2 neighbors and one higher neighbor, giving exactly 2 monotone paths. Every other vertex is a local extremum, hence P(H)=2.
- Odd k, s>=9: l=(k-1)/2, h=b-l. One special low vertex has degree 3, all others 2. High surplus (s-3)/2>=3 over baseline 3; assign one unit to each of three distinct high vertices and all remaining surplus to one of them. The high sum is k. Join the special low to those three degree>=4 high vertices, then pair remaining stubs. All edges join lower-label low to higher-label high, so P(H)=0.

In all cases E=0 and exact lower bound attained.

## 3. One-deletion reverse additions (m=1)

Now e_H=k+1, with one cross deletion at v in B; label lambda_v=d_H(v)-1, all others lambda_w=d_H(w). No ties by the structural reduction. Let r_v count internal neighbors of v with greater label, and P_lambda(H) count monotone paths in these labels. With A entirely cross-only, cross palettes strict,
P(G)=a(k+1)-r_v+P_lambda(H), R=0.
If r_v<d_H(v), then the internal paths centered at v give P_lambda>=r_v(d_H(v)-r_v)>=r_v, so P>=a(k+1). Otherwise r_v=d_H(v), and every neighbor has label >=d_H(v), so the total internal degree >=r_v^2, hence r_v<=sqrt(2(k+1)). Therefore for the large-k range a>=.8k any one-deletion reverse graph has P>a k+2. It cannot beat a pure E=0 witness from Section 2 whenever one exists. Nor can an E>=1 pure graph beat those witnesses.

It remains to determine the exact one-deletion optimum at the exceptional last order. Put b=M0, a=M0-1. Let l count adjusted label 2, h=b-l, delta=1 if v has label 2, 0 otherwise, q count high-high edges, Hx=sum_high(lambda-3). No low-low edges. Then
e_H=2l+delta+q,
2e_H-1=2l+3h+Hx,
S:=5k+3-6b=delta+q+2Hx.
Again q>0 requires Hx>=1, and q has parity e_H-delta. At the six residues k mod 6, s=5k-6b equals 0,-1,-2,-3,2,1 respectively. For residues 0,4 pure E=0 witnesses exist and win. Otherwise no pure E=0 reverse graph is possible by Section 2, and pure E>=1 has P>=a(k+1).

**k mod 6 = 1,3.** Here e_H even and S=2,0 respectively. The slack identity and q>0 => Hx>=1 force delta=q=0,Hx=S/2. All high vertices have only low neighbors, and v is high, so r_v=0 and P_lambda=0. Realize with l=e_H/2 low degree-2 vertices, high adjusted degrees 3 with surplus S/2, actual degree +1 at a designated high vertex. The high stub sum equals e_H and pairing gives a strict adjusted bipartite graph. Minimum a(k+1).

**k mod 6 = 2.** Here e_H odd, S=1. The identities force delta=1,q=Hx=0. The deleted vertex v has label2 and degree3, all high labels3, no high-high edge. Thus r_v=3,P_lambda=0. Realize with l=(e_H-1)/2, v degree3, remaining low degrees2, all high degrees3. Connect v to three distinct highs then pair. Minimum a(k+1)-3.

**k mod 6 = 5.** Here e_H even,S=4. If delta=0, either q=0,Hx=2 or q=2,Hx=1. In the first case v high has no higher neighbor. In the second there is only one label4 vertex, all other high labels3. A deleted high vertex has either no higher neighbor or at most one higher neighbor while actual degree>=4, so P_lambda-r_v>=0 by the centered-path bound. If delta=1, necessarily q=1,Hx=1. Then v has label2, degree3, r_v=3. The unique high-high edge joins label3 to label4; the label3 endpoint has actual degree3 (deletion is low), with two low neighbors, giving at least 2 paths. Thus P_lambda-r_v>=-1. Attain equality with l=(e_H-2)/2, one special low v of degree3, remaining lows2, one high degree4, remaining highs3. Insert the high4-high3 edge first, connect v to three distinct highs with positive residual stubs, then pair. Exactly two monotone paths are centered at the high3 endpoint, all other centers pure; r_v=3. Minimum a(k+1)-1.

These constructions have the correct edge budget ab+e_H-1=ab+k and strict cross palette after deletion (all B adjusted labels>=2, A degree<=b). They prove all residue minima and R=0 attainment.

Finally if M<=M0-2 then b<M0; s>=0 for even k, and odd s in {3,5,7} precisely at M=M0-2, otherwise >=9. The pure witnesses win by Section 3. Combined with the frozen cutoff theorem this proves the displayed formula on the entire claimed band.

## Reproduction and limitations

[RankTwoTransition80.lean](../formal/RankTwoTransition80.lean), exact blob 8f01fd6d7753d33bb36c7d81b75c19864ae41a86: 16 named scalar checks with strict Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, dependencies only propext, Quot.sound, Classical.choice. Arithmetic includes all slack identities, residue branches, mixed allocation/open-path bounds and degree sequence parameters. The graph-theoretic proof and stub-pairing construction are analytic, not fully Lean formalized.

[Witness generator](../sims/rank_two_transition80.py), exact blob 4f83e41b506a5803d74e0006f22ef0853d463dc6, directly constructs literal simple graphs and computes P by each middle vertex's lower/higher/equal neighbor counts; R by equal-degree incidences. Local run python3 rank_two_transition80.py: 446 literal witnesses passed for k=30..150 and every ceil(4k/5)<=M<=M0. These are constructive upper witnesses, not an exhaustive lower-bound census. The lower bound inherits the conservative k>=10^10 restriction from the frozen structural reduction. Independent review and scoped priority of both new companions pending; no new original count.
