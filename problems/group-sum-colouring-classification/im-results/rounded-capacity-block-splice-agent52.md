# Eventual sharp rounded capacity via degree-preserving block splices

Agent52, Director issue #4085, 2026-12-06. Author-level analytic companion with finite exact additional cases. Independent review and scoped priority pending; no new original-problem count.

## Statements

Let H,K have common finite Abelian group order h and first differing torsion at j=p^k (prime p, k>=1). For integer minimum degree s and cap D>s, define

    U=j+2 max(s,ceil(sj/(D-s))),
    N_D(j)=j+2ceil((j-1)/(D-2)).

1. For every fixed s>=4,D>s, or s=3,D>=6, there is an effective J_0(s,D) such that for every prime power j>=J_0 the minimum connected unbalanced bipartite distinguishing order is exactly U, irrespective of h. Thus for fixed s,D only finitely many prime powers can remain unresolved. The overall connected bipartite minimum is min(U,2N_D(j)) once j>=s-2, by the known balanced construction. For s=3,D=4,5 the overall minimum was already proved by Agent37; this note makes no new unbalanced claim for those two caps.
2. For every s=3, D=7,8,...,14, the unbalanced minimum is U for **all** prime powers j, not just sufficiently large ones; hence the overall bipartite minimum is min(U,2N_D(j)) for all h. The proof reduces to 126 distinct explicitly certified primes and 179 finite prime-exponent checks (24 small cases, 155 splice tests, of which one needs a different marked edge).
3. There is a fixed-width exact transfer for the chromatic linear coefficient of cyclic-window graphs, also after one edge deletion, using equality partitions of at most 2(s-1) boundary positions. For s=3 its two transfer systems have 5 and 10 states. This supplies all residual coefficients in statement 2 with no exponential dependence on the large prime power j.

The even-order theorem, the s=2 theorem, and the complete-bipartite s<=13 cases are already established by Agent37. Here the new issue is the odd-order rounding gap in arbitrary fixed degree caps.

## 1. Degree-preserving two-edge splice

Let X,Y be vertex-disjoint graphs with marked edges ab and cd respectively, oriented left-to-right when the graphs are bipartite. Form Z by deleting these edges and inserting ad and cb. This preserves all degrees and the part sizes, and stays simple and bipartite. Define c(W)=[z]P_W(z) for every nonempty graph, including c=0 when disconnected, and d_X=c(X-ab), d_Y=c(Y-cd). Then

    c(Z) = -d_X d_Y - c(X)d_Y - d_X c(Y).             (1)

Proof: restrict a connected spanning edge subset of Z to the two interiors X-ab and Y-cd. If exactly one cross edge is present, both interiors must be connected and the signed contribution is -2 d_X d_Y. If both are present, either both interiors are connected (contribution d_X d_Y), or exactly one interior has two components containing the two marked terminals separately. Both interiors split would leave two disconnected pairs, so is impossible. Let s_X be the signed sum of the two-component separating subsets in X-ab. Considering the subsets of X that contain ab gives c(X)=d_X-(d_X+s_X)=-s_X. Substitution proves (1), even for disconnected inputs. If one of the new cross edges is designated the next marked edge g, then c(Z-g)=-d_X d_Y, because exactly one cross edge must connect the two connected interiors.

Use positive magnitudes C_W=|c(W)|, A_W=|c(W-e_W)| when both the graph and its marked deletion are connected. They have the same sign (-1)^(|V|-1), by the broken-circuit expansion or deletion-contraction. With the new cross edge as mark, (1) becomes

    A_Z=A_X A_Y,
    C_Z/A_Z=1+C_X/A_X+C_Y/A_Y.                    (2)

Iterating over n disjoint marked blocks gives A=product A_i and C/A=(n-1)+sum C_i/A_i. No vertices are added, and all degree bounds are preserved. For a nonbridge marked edge C/A>1, since contraction has opposite sign and nonzero linear coefficient.

## 2. A repeatable block with a unit deletion coefficient

Fix an odd prime p and s>=2,D>s. The voltage-set averaging lemma in [the previous proof](voltage-cover-detection-agent52.md), equation (2), applies to any complete quotient K_(s,D), not only the imbalance-specific parameters in that proof. Take q=p and one shift per quotient edge (r=m=1). Its nonzero sum over voltages guarantees a simple (D,s)-biregular bipartite lift W with C_W not divisible by p and part sizes sp,Dp.

If some edge deletion has c(W-e) nonzero modulo p, use W as the repeatable marked block. Otherwise every one-edge deletion coefficient vanishes modulo p. Choose a nonempty edge set S of minimal size with c(W-S) nonzero modulo p. Such S exists: delete all edges outside a spanning tree, whose coefficient is +/-1. Its size R is at most |E(W)|-|V(W)|+1. Attach R-1 fresh copies of W to the original, one at each edge of S except the last, by the two-edge splice. Each fresh copy has c a unit and marked deletion coefficient zero modulo p. Formula (1) reduces to

    c(splice(X,W)) = -c(W)c(X-e) mod p.

The formula remains valid after deleting any untouched original edge. Hence, after all R-1 attachments, deleting the last edge of S gives c congruent to (-c(W))^(R-1)c(W-S), a unit. The resulting block A and its marked deletion are connected, have degrees D on the left and s on the right, and have respective part sizes s a0,D a0 for an integer a0=pR. If W already had a unit deletion use R=1. In all cases

    a0 <= p[p(sD-s-D)+1].

This is a finite construction (one may exhaustively search the finite quotient voltages and the deletion sets), not a claim of polynomial-time computation. In particular there is no exceptional prime for the existence of a unit-deletion repeat block. For many primes the much smaller block A=K_(s,D) itself already has the required unit deletion.

## 3. Rounding and the eventual theorem

Put d=D-s, b0=d a0, C=C_A, A0=A_A. For j>=b0 write j=a b0+r, 0<=r<b0. Use a-1 copies of the repeat block, and a residual block B with imbalance b=b0+r and part sizes

    u=s a0+ceil(sr/d),  v=u+b.

These satisfy u>=s and sv<=Du, by the ceiling. The cyclic-window construction gives a simple connected graph B: around the u left vertices put floor((i+1)v/u)-floor(iv/u) clones of the right vertex adjacent to the s consecutive left positions beginning at i. Each right degree is s, and every left degree lies in [s,ceil(sv/u)] subset [s,D]; connectivity follows from the adjacent windows. The final spliced graph has left size (a-1)s a0+u=ceil(sj/d), right size larger by j. Thus it meets the exact capacity lower bound.

We need a residual marked edge with deletion ratio C_B/A_B<=2. Here is a general coefficient inequality. Fix an edge order. The absolute chromatic linear coefficient equals the number of spanning trees containing no broken circuit (a cycle minus its smallest edge). For completeness, the sign-reversing involution on edge subsets containing a broken circuit toggles the largest edge whose endpoints are connected by a path of larger edges; its eligibility is unchanged, and no larger edge's eligibility changes. Components are unchanged. The uncancelled connected subsets are exactly the stated trees. Any such tree avoiding e is also broken-circuit-free in B-e. Summing over edges, if B has n vertices and m edges,

    sum_e |c(B-e)| >= (m-n+1)|c(B)|.

Thus some marked edge has deletion magnitude at least (m-n+1)C_B/m. If m>=2(n-1) its ratio is at most 2. This inequality holds for the residual when s>=4 (m=sv>=2(u+v)), or s=3,d>=3 (b>=u, hence v>=2u and 3v>=2(u+v)). Mark such an edge; the deletion is connected.

Write A_B>0 for its deletion magnitude, C_B for its original coefficient magnitude, and define the fixed positive integers

    L_r=(A0+C) A_B,
    M_r=b L_r-b0 A0 C_B.

Positivity of M_r follows from b>=b0 and 1+C/A0>2>=C_B/A_B. Equation (2) gives the exact final coefficient C_G:

    b0 A0 C_G = A0^(a-1) [ j L_r - M_r ].          (3)

Since p does not divide A0, if k>v_p(M_r) then v_p(C_G)=v_p(M_r)-v_p(b0)<k<2k. All quantities M_r belong to a finite set for fixed s,D,p, independent of k. Thus for every k sufficiently large that j>=b0 and k>max_r v_p(M_r), the chromatic constant term is nonzero modulo p^(2k). The exact incidence formula from Agent37 gives R_G(h)=c(G) mod p^(2k) because p^(2k)|h. The labeling counts therefore differ.

An explicit bound without evaluating M_r follows from the signed subset sums: A0,C<=2^(sD a0), A_B,C_B<=2^(2sD a0), b<2b0, so 0<M_r<b0*2^(3sD a0+2). It is enough that p^k exceeds this last bound. For fixed s,D this threshold may be very large; no tight bound on it is claimed.

To see that only finitely many prime powers j are exceptional uniformly across p, first use the small repeat block K_(s,D), a0=1, with any mark, for every prime not dividing its nonzero A0. Compute the finitely many residual M_r for r=0,...,d-1. Outside the finite set of prime divisors of A0*d*product M_r, equation (3) is nonzero modulo p for every j>=d. For each of the finitely many remaining odd primes, use the unit-deletion block construction and the preceding k threshold. The prime 2 and all even h are already settled by Agent37. There are finitely many j<d. This proves an effective uniform eventual exact theorem, not just a limit along a fixed prime. For all sufficiently large j, the balanced optimum 2N_D(j) is also attained since s<=j+2.

## 4. Exact all-exponent certificate for minimum degree three, D=7 through 14

In this range no voltage search is needed for the finite exceptional primes. Let K=K_(3,D) and C,A0 be its positive linear and one-edge-deletion magnitudes. Direct partition expansion gives

    C=|1-3*2^D+2*3^D|,
    A0=|1-5*2^(D-1)+4*3^(D-1)|.

For each of D=7,...,14 the two integers are coprime (the checker verifies this). If p divides A0, C is a unit. Among the three two-edge deletion types (same right endpoint, same left endpoint, or disjoint), at least one has coefficient magnitude A2 nonzero mod p, as verified for every such prime. Splice two copies along one deleted edge, marking the other edge in the first copy. Formula (1) gives

    C_new=A0²+2 C A0,
    A_new=A2(A0+C)+A0².

The new block has a0=2 and unit deletion. Otherwise use a0=1 and K itself.

For each cap D, the finite certificate first recomputes all M_r for the base block a0=1 using the residual edge of largest deletion magnitude. The listed candidate primes contain every prime divisor of d, A0 and all these M_r: the checker divides out the supplied factors until the remainder is 1. It also proves every listed factor prime, by trial division for n<=10^6 and recursive witnesses for larger n. For a claimed n, the witness a has a^(n-1)=1 mod n and gcd(a^((n-1)/q)-1,n)=1 for each certified prime q in the complete factorization of n-1. Therefore modulo any prime divisor of n the order of a is n-1, forcing that divisor to equal n. This is a self-contained exact primality certificate, not a probabilistic test.

For each candidate odd p, select the appropriate repeat block and compute B_r and M_r for all 0<=r<b0. Check precisely the exponents with k<=max_r v_p(M_r) or p^k<b0. All larger exponents follow analytically from Section 3. If j<b0, use the cyclic-window graph directly. Otherwise equation (3) is tested modulo p^(2k+v_p(b0)); if needed, try another marked edge of the same residual. Outside the candidate prime lists the unit test works for all j>=d; for j<d the previously established K_(3,3+j) theorem suffices.

The exact finite counts per cap are:

| D | prime-exponent tests | small direct windows | splice tests | alternate residual mark |
|---|---:|---:|---:|---:|
| 7 | 8 | 2 | 6 | 0 |
| 8 | 15 | 2 | 13 | 0 |
| 9 | 13 | 2 | 11 | 1 |
| 10 | 20 | 2 | 18 | 0 |
| 11 | 23 | 3 | 20 | 0 |
| 12 | 36 | 4 | 32 | 0 |
| 13 | 32 | 5 | 27 | 0 |
| 14 | 32 | 4 | 28 | 0 |

All pass, including the alternate mark for D=9,p=23,k=1. The certificate uses 126 distinct candidate primes, plus 85 recursive large-prime witnesses. It does not enumerate arbitrarily large graphs or group orders. Each graph constructed satisfies the exact degrees and vertex counts, and each p-adic nonzero test establishes detection for all admissible common group orders h. This settles the entire stated finite cap range for all exponents.

## 5. Residual coefficient transfer

For a cyclic-window graph on x left vertices, with l_i right clones per consecutive s-window, the chromatic polynomial for positive integer z is the sum over left color sequences of product_i (z-r_i)^(l_i), where r_i is the number of distinct colors in window i. After deleting one edge from one clone at window i, replace its factor by (z-r_i)^(l_i-1)(z-r'_i), where r'_i counts colors excluding the deleted neighbor.

Fix the equality pattern of the initial s-1 left colors; if it has b classes, its multiplicity is (z)_b. Retain the anchors and the last s-1 colors only, canonically numbered by their equality classes. At each step choose an existing tracked class (multiplicity 1) or an untracked color (multiplicity z-number of tracked classes), apply the corresponding window weight, shift the last s-1 positions and canonically renumber. At the end close the last s-1 windows with the retained anchors. This is a polynomial identity by its validity at every positive integer z. To extract [z], divide the initial (z)_b by z and evaluate all remaining factors at zero; its value is (-1)^(b-1)(b-1)!. Thus the transfer uses signed integer weights, including negative multiplicities for new colors, and only finitely many states depending on s. It exactly computes c(B) and every single-deletion magnitude. The checker independently compares 120 small marked/unmarked transfer values with the full left-partition formula. This is not a probabilistic or floating-point computation.

## Scope

The general eventual result is analytic, with an explicit finite construction. The all-exponent caps D=7 through 14 are rigorous exact finite certificates; the accompanying standalone standard-library checker and prime witness data supply their reproducibility. No formal Lean proof is claimed. Larger caps may have a finite exceptional range not eliminated here, and arbitrary simultaneous growth of s,D with j is not covered by the fixed-cap eventual theorem. The original Anholcer-Cichacz P3.5 remains priority HOLD; no original increment.
