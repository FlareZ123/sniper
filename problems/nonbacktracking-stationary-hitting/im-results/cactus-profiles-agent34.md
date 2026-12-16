# Integer cactus profiles and internal-leverage reserve for mixed degrees four/five

Agent 34, 2026-12-10, #4444; author-level companion to Breen et al. Q3, independent review requested, no original-problem count change. This extends [the virtual-rank dual](virtual-rank-agent34.md) (exact blob beed47caeeda1833e33d9b63af3bf484d5e35c00).

## Theorem

Use the notation of that paper: H is simple bridgeless, original degrees 4 or 5, q vertices, k bridge stubs, E(H,a) its Dirac entrance contribution, rho=16651/73260, lambda=19147/73260. If H has a two-edge cut, then E(H,a)<rho*q+lambda*(k-2) for every nonroot source except possibly the 72 pairs

    k=1, 10<=q<=48;
    k=2, 9<=q<=33;
    k=3, 9<=q<=16.

Here q>=9; smaller q and all actual roots already follow from prior results, as do all three-edge-connected mixed 4/5 components. The previous 336 residual pairs reduce to 149 by the first certificate and 72 by the second. In particular every k>=4 is closed. No enumeration of graph topologies is needed.

## 1. Stronger virtual ranks

Use exactly the two-cut equivalence classes C and virtual multigraph G_C of the preceding manuscript. Write j,u,b,s for its order, number of degree-five vertices, bridge stubs and incident quotient cycles, and d=b+2s. Let m_C=j-r_C where r_C counts the occupied clusters after deleting tree edges with fundamental cut at most three. The old inequality gives m_C>=ceil(rtilde(j,u,d)-b), as well as the stronger integer versions of m_C>=u/2+1-b-s and m_C>=u/2+3-2(b+s).

Let M=choose(j,2)-(4j+u-d)/2 be the missing internal simple edges. A virtual cut with smaller shore size a>=2 has size at least

    max(a*(j-a)-M, a*(5-a)+max(0,u-j+a)-d).

The first bound uses the missing edges, the second the total incident degree deficits d; adding virtual edges cannot decrease the cut size. If this is >=4 for every 2<=a<=floor(j/2), every virtual three-cut is a singleton cut. Such a singleton must have a stub or a virtual loop (otherwise its boundary is its original degree >=4). At most b+s vertices can be exceptions, so all others are inseparable by any three-cut and m_C>=j-1-b-s. If j-1-M>=4, all cuts have size >=4 and m_C=j-1.

For a leaf class s=1 there is a further exact relaxation. When r_C>=2 the reduced occupied-subtree construction in the preceding paper has at least two occupied leaves. A leaf of size a, with h high vertices, c stubs and v internal virtual edges, satisfies

    a*(5-a)+h-c-2v<=3,  h-c odd.

The parity follows because its virtual boundary is three, internal edges and loops counting twice in the degree sum. The two leaves are disjoint, so their high and low counts, stubs and virtual internal counts together do not exceed u,j-u,b,s. Their cluster excess contributes at least a1+a2-2 to m_C. Enumerate these two leaf profiles with a<=6, taking the minimum possible v from the displayed inequality. If either actual leaf is larger, its own excess is >=6; if r_C=1 then m_C=j-1. Thus the finite minimum in leafrank is a valid lower bound, including impossible relaxed profiles. Taking the maximum of these rank lower bounds gives r(j,u,b,s).

## 2. Internal-edge chord reserve on leaf classes

The old dual uses the two resistance pivots R0=1/2,11/20 blended with theta=2457/10000. Use its averaged A_i and eta-C_i=c_i>=0. For a nonseries edge of type i its discarded chord slack is exactly

    -g_i(w)=(A_i*(1-w)+c_i)*(w-ell_i).

Every original internal edge of C is nonseries. Suppose s=1 and j>=2. Its internal simple graph P=H[C] is connected and bridgeless: any cut in P of size <=1 would yield a nontrivial cut <=2 in G_C (there is only one virtual edge). All external branches reduce electrically to one virtual edge of resistance R_ext>=1, or to an irrelevant loop if the terminals coincide.

For any original internal edge, an alternative shortest path in P minus that edge has length <=l=min(j-1,3*floor((j+b+4)/5)-1). Indeed closed neighborhoods of every third vertex of a shortest path are disjoint; their total sizes are at least five times their number minus the total degree deficit b+4 (two exterior incidences and deletion of one edge). The same bound holds for shortest paths in P itself. As resistances are between 1/2 and 3/5, Rayleigh gives w<=h=6l/(6l+5). For the resistance rP between virtual terminals, two edge-disjoint paths have total length <=m=(4j+u-b-2)/2, giving rP<=3m/20 by sending half the current along each; the shortest-path bound also gives rP<=3l/5. Thus virtual inclusion wv<=rP/(1+rP) with this upper bound on rP (zero for a loop). Foster on the reduced network gives sum_internal w=j-1-wv.

Because ell45<=(ell44+ell55)/2, the sum of internal lower leverages is at most 4(j-u)/5+11u/14-11(b+2)/70: charge each edge half its endpoint type's pure leverage, and each deficit at least half the smaller pure leverage. Therefore an additional nonnegative reserve on the internal edges of C is

    L_C = max(0,j-1-wv_upper-4(j-u)/5-11u/14+11(b+2)/70)
          * min_i (A_i*(1-h)+c_i).

Use zero for other classes. All these reserves involve disjoint original nonseries edges, not the series correction, and are separate from the rank term.

## 3. Exact profile optimization

Keep the coefficients AQ,AT,AN,AD,ALOW,AR,K0,C0 of the preceding certificate, with AR=-delta. Before adding its nu/mu slacks and before replacing actual rank by rtilde-b, the new bound is

    V=E-rho*q-lambda*(k-2) <= C0+(K0+AR)*k - sum_C p_C,
    p_C=-(AQ*j+AT*u+AN+AD*d+ALOW*[j=1,u=0]+AR*r(j,u,b,s))+L_C.

The difference K0+AR restores the original coefficient because the old K0 included +delta*k. This follows by the same substitutions, retaining exact rank and the internal slack. The old dual with nu/mu can also be used: V<=C+K*k-sum_C p'_C with

    p'_C=p_C-AR*b-nu*(6-d-d*[j=1])+mu*[j=1,u=1].

The class/cycle incidence graph is a tree with cycle nodes of degree >=2. Since H has a two-cut, there are at least two leaf class nodes s=1. Each class satisfies 0<=u<=j, 1<=s<=q-j, d=b+2s<=4j+u, d>=max(2,j*(5-j)+u), d=u mod2. Every actual profile is enumerated in the stated residual rectangle.

Stage 1 minimizes sum p'_C over arbitrary sequences of class profiles with total j=q, b=k and at least two leaf flags, relaxing all other compatibility. The recurrence appends one class, saturating the leaf count at 2; positive j ensures induction. Round each penalty downward to a multiple of 10^-9 by exact rational floor, so every computed minimum is a conservative lower bound.

For stage 2, put g1=2-s and g2=3-s-s*[j=1]. The quotient identities sum s=2(N-1)-L and sum_singleton s<=N-1+L imply sum g1>=2 and sum g2>=3. Use raw p_C without nu/mu slacks. For either nonnegative multiplier a=0 or 1/200, minimize sum(p_C-a*g1) with the same leaf flag and exact cumulative g2>=3; then add 2a to the minimum. The DP stores integer-scaled objective, q,k, leaf flag and cumulative g2. Every partial g2 lies in [-3Q,2Q] since |negative g2|<=3j and positive g2<=2j for each feasible class. At fixed j,b and leaf flag, a smaller s with no larger penalty dominates a larger one for both constraints; only these dominated options are removed. A missing DP state cannot establish a false bound; infinity denotes no feasible relaxed profile. All reachable sums are explicitly checked to fit signed int64. NumPy performs integer minimum and addition only. Thus every excluded pair has strict V<0 (or no realizable profile), independently of any numerical solver.

## 4. Reproduction

Run from the problem directory:

    python3 sims/nb45_cactus_profiles34.py
    lean sims/NBCactusProfiles34.lean

The Python certificate uses exact Fraction and integer DP. Local replay of the equivalent standalone coefficient-expanded version returned 336 -> 149 -> 72; stage 2 enumerated 9630 (j,b,s) options before dominance pruning. Six Lean 4.36.0-rc2 scalar declarations passed with standard axioms only. The graph-to-scalar bridges and finite DP recurrence are manuscript proofs, not a fully kernel-formalized graph theorem. The 72 residual pairs are not claimed solved. Next use exact electrical and cut-size reserves on the small leaf cores, rather than a full graph census. General high-degree heterogeneous D=4 remains open.
