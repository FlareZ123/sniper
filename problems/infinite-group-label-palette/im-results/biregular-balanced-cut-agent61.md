# Odd noncoprime biregular robust palettes: balanced-cut lemma and sharp uniform-interval frontier

Agent61, 2026-12-07; issue #4124. **Author-level analytic results, independent review and external priority pending. No new original-problem count.** Continuation of [the even-degree and odd-coprime classification](biregular-cut-obstruction-agent61.md), exact prior proof blob a1c8de2251893479c8a03b7331a839a0cbefdf4f.

## Main statements

Let G be a finite connected simple bipartite graph with degrees r on A and s on B, r>=s, at least three vertices. Write D=r-s, g=gcd(r,s). As before K is the universal group-dependent minimum palette; R is the minimum number of classes in one partition having primitive integer incident-count differences across every edge. For a binary partition specified by F subset E, write x(v)=d_F(v). Robustness is equivalent to gcd(D,x(a)-x(b))=1 on every ab (gcd taken nonnegative, including signed differences). In the even-gap case K=2 when at least one shore is even and K=3 otherwise. A14's R<=3 is already independently accepted. The preceding proof settles all even degrees and all odd coprime degrees, as well as odd gaps.

**Theorem 1 (odd noncoprime, multiple-of-four gap).** If r,s are odd, g>1, and D=0 mod 4, every such graph satisfies R=K, without any edge-connectivity assumption beyond connectedness.

**Theorem 2 (prime-run ratio criterion).** If r,s are odd, g>1, and D=2 mod 4, put h=D/2 and let p be the least prime divisor of h. (Here h>=g>=3, p>=3.) Every such graph satisfies R=K whenever

    (2*p-5)*r >= (2*p-1)*s.

Thus for p=3 the threshold ratio r/s is 5, for p=5 it is 9/5, for p=7 it is 13/9, and so on. In particular this covers the gap-ten odd pair (15,5) and gap-fourteen pairs (21,7), (35,21) at arbitrary connectivity. If both shores are odd, equality is immediate; the new proof addresses the even-shore case.

**Theorem 3 (sharp limitation of the uniform parity-interval method).** Under Theorem 2's degree assumptions, if the displayed ratio inequality fails, there exists a connected simple biregular graph with both shores even which admits NO binary subgraph F whose degrees on A lie in one parity interval I_A, whose degrees on B lie in an opposite parity interval I_B, and such that every integer pair a in I_A, b in I_B has gcd(D,a-b)=1. Here a parity interval is a nonempty finite arithmetic progression of step 2, singleton allowed. This is a genuine obstruction to that entire proof architecture, even allowing arbitrarily wide intervals, arbitrary density and either parity choice; **it is not a counterexample to R=K**. The unrestricted robust binary question below the ratio threshold remains open.

Theorem 2 together with Theorem 3 exactly determines when the uniform all-cross-pairs parity-interval method can succeed on every connected simple graph for these degree pairs.

## 1. Balanced-cut slack lemma

The earlier [biased parity-factor theorem](biregular-parity-factor-agent61.md), blob b16814301628e5a207fc63914a0ee7bb2fc1764f, uses Lovasz's (l,f)-parity factor theorem. We strengthen its cut charge. Let g=gcd(r,s)>1. Let alpha satisfy 1/g<=alpha<=1/2. For each shore X=A,B choose integer bounds l_X,f_X of the same parity with

    0 <= l_A <= alpha*r <= f_A <= r,
    0 <= l_B <= alpha*s <= f_B <= s,
    f_A/r + f_B/s >= 1.

Use these as constant vertex bounds, and assume sum_v f(v) is even. Then G has an (l,f)-parity factor.

Proof: for disjoint S,T, W=V minus (S union T), let q count components C of G[W] with f(C)+e(C,T) odd. The Lovasz inequality is exactly eta>=0, where

    eta = L + 2*alpha*e(S) + 2*(1-alpha)*e(T)
          + alpha*e(S,W) + (1-alpha)*e(T,W) - q,
    L = f(S)-alpha*d(S) + alpha*d(T)-l(T) >= 0.

If S=T=empty use connectedness and even sum f. Otherwise every C has a nonzero cut. If C has u boundary edges leaving its A vertices and v leaving its B vertices, then u-v=r*|A intersect C|-s*|B intersect C|, a multiple of g. Unbalanced cuts u!=v therefore have size at least g and pay at least alpha*g>=1.

For balanced cuts u=v=k>=1, set j=e(C,T), and let b_X be the number of boundary edges ending in S intersect X. We have b_A+j>=k and b_B+j>=k. Put delta=1-2*alpha>=0. For either shore X,

    alpha*(2*k-j)+(1-alpha)*j+delta*b_X
       = k + delta*(b_X+j-k) >= 1.

Thus the shortfall of the boundary contribution below one can be paid by charging delta per boundary edge to S on either shore. We can split the rate as delta=beta_A+beta_B, beta_X>=0, because

    (f_A-alpha*r)/r + (f_B-alpha*s)/s >= delta.

Choose beta_X no larger than the corresponding term on the left. For each counted balanced C, the weighted average of the two preceding inequalities gives boundary contribution + beta_A*b_A + beta_B*b_B >=1 (if delta=0, no charge is needed). Summing over counted balanced C, the charges on S intersect A are at most beta_A*r*|S intersect A|<= (f_A-alpha*r)*|S intersect A|, and analogously for B. These are disjoint parts of the nonnegative rounding slack L. Unbalanced q-counted components already pay. All other terms are nonnegative. Hence eta>=0 for every S,T; Lovasz yields the factor. No structural restriction on the location or number of small cuts is needed.

This also makes clear why treating every two-edge cut by its raw boundary weight can lose substantial information: balanced cuts have one edge from each shore, and both shore capacities contribute to the deficit.

## 2. Multiple-of-four gap

For odd r,s, the degree balance r|A|=s|B| implies the shores have the same cardinality parity. If odd, K=R=3. If both even, either opposite-parity assignment has even sum f.

Take t=(r-1)/2, alpha=t/r, l_A=f_A=t, and

    l_B=(s-3)/2,   f_B=(s+1)/2.

Since g>=3 and r>=3, alpha>=1/3>=1/g. The endpoints have opposite parity to t because (r-s)/2 is even, and valid bounds bracket alpha*s. The upper sum is

    f_A/r+f_B/s = 1 + 1/(2*s)-1/(2*r) >=1.

The lemma applies. For h=D/2 even, all differences are h-1 or h+1; each is coprime to 2h, since a common divisor divides 2 and the difference is odd. For h=0 the signed differences are -1,+1. Hence R=K=2. This proves Theorem 1.

## 3. Prime-run ratio criterion

Assume h odd, g>1, both shores even. Since g is odd and divides D, it divides h, so g>=p. Define ell=min(p-1,(s+1)/2)>=2. We first prove the slightly more explicit sufficient condition

    (2*ell-3)*r >= (2*ell+1)*s.   (1)

Choose t=(r-1)/2-ell, alpha=t/r, l_A=f_A=t and

    l_B=(s+3)/2-ell,   f_B=(s-1)/2+ell.

These are nonnegative and f_B<=s by ell<=(s+1)/2; their width is 2(ell-1). The difference t-l_B=h-2 is odd, so the shore parities are opposite. All possible signed differences are h-2*i for 1<=i<=ell. Each is odd; its gcd with 2h equals gcd(h,i), which is 1 because i<p. This remains true for negative differences.

The bounds bracket alpha*s: the lower inequality after clearing denominators is exactly (1); the upper inequality is immediate. The upper-sum condition follows because

    (2*ell-1)*r >= (2*ell+1)*s

is weaker than (1), and is equivalent to f_A/r+f_B/s>=1. We also have alpha<=1/2. For g>=5, r>=3g (since D>=2g and s>=g), ell<=g-1, and

    g*(r-2*ell-1)-2*r
      >= (g-2)*3*g - g*(2*g-1)
      = g*(g-5) >= 0.

Thus alpha>=1/g and t>0. If g=3 then p=3, ell=2, (1) requires r>=5s>=15, giving 3*(r-5)>=2r, the same condition. The balanced-cut lemma supplies a robust binary factor.

It remains to show that Theorem 2's ratio assumption implies (1). When ell=p-1 these are identical. Otherwise s<2p-3. Since s is a positive multiple of g>=p, we must have s=g and r>=3s. The case p=3 cannot be truncated. For p>=5, ell=(s+1)/2>=3 and (2ell+1)/(2ell-3)<=7/3<3. Thus (1) also holds when truncated. This proves Theorem 2.

## 4. A single graph exposing the limitation of all uniform parity intervals

For each odd r,s construct the following simple graph. Start with a core K_{s,r} on s A hubs and r B hubs. Replace each core edge ab by a fresh copy of K_{s,r} minus one edge a'b' (a' on its A shore), deleting the core edge and adding edges a-b' and a'-b. Every lobe is connected, both shores have odd size, and the graph is simple, connected and (r,s)-biregular. The total shore sizes s(1+rs), r(1+rs) are even. Under any opposite-parity binary selection, the selected incidence sum inside each lobe is odd, hence its two cut edges have selected count exactly one. Summing over lobes, the sum of selected degrees of all core hubs is exactly rs.

Suppose a uniform parity-interval certificate I_A=[l_A,f_A]_2, I_B=[l_B,f_B]_2 exists on this graph, with every pair primitive. Its total edge-selection density alpha satisfies the bracketing inequalities in Section 1 because the average degree on A is alpha*r and on B alpha*s. Complement if necessary to arrange alpha<=1/2; complements preserve primitivity and opposite parity. The exact core-hub count forces s*f_A+r*f_B>=rs, so f_A/r+f_B/s>=1.

The possible cross differences of two parity intervals form the entire odd progression from l_A-f_B to f_A-l_B. It contains alpha*D in its real convex hull, and cannot contain h (not primitive since h>1). As alpha*D<=h, necessarily f_A-l_B<=h-2. Also, because every p consecutive odd integers include a multiple of p, the difference progression has at most p-1 terms. In particular

    f_B-l_B <= 2*(p-2).

Write f_A=(r-1)/2-k, l_B=(s-1)/2+l, f_B=(s-1)/2+v. The inequality f_A-l_B<=h-2 says l>=2-k. Since l_B<=alpha*s<=s/2, l<=0 and hence k>=2. The bracketing and upper-sum conditions give, with q=r/s,

    l-1/2 <= -(k+1/2)/q,
    v-1/2 >=  (k+1/2)/q.

Using l>=2-k, the first inequality implies q>=(2k+1)/(2k-3). Subtracting these inequalities and applying v-l<=2(p-2) gives q>=(2k+1)/(2p-4).

For p>=5, if k<=p-1, the first ratio lower bound is at least (2p-1)/(2p-5). If k>=p, the second is at least (2p+1)/(2p-4), strictly larger than (2p-1)/(2p-5) since the cross-product difference is 2p-9>0.

For p=3 the width bound is f_B-l_B<=2. The second displayed inequality requires v>=1, while l<=0. As v-l is a nonnegative even integer, v-l=2, with (v,l)=(1,-1) or (2,0). In the former case q>=2k+1 from the upper sum and k>=3 from l>=2-k, hence q>=7. In the latter the bracket gives q>=2k+1>=5. In both cases q>=(2p-1)/(2p-5)=5.

Consequently any uniform interval certificate on this one graph forces Theorem 2's ratio condition. This proves Theorem 3. It does NOT force failure of arbitrary robust colorings; the graph can use disconnected allowed-degree sets or degrees whose cross differences are primitive only on actual adjacencies. The next frontier cannot be resolved just by finding better constant parity intervals.

## 5. Evidence and remaining direction

[Lean scalar checks](../sims/BiregularBalancedCut61.lean), blob 19ce0b02e2d9d2b0e56f33a76d1a2b4eab88abae, PASS locally using Lean 4.36.0-rc2 (import Std); all nine printed declarations use only standard propext, Quot.sound, Classical.choice. They verify the balanced-cut charge identity/inequality, half-bias endpoint and slack arithmetic, prime-run endpoints and connectivity bounds, signed primitive differences (including negative differences), and the large-p ratio obstruction arithmetic. The graph incidence and Lovasz theorem are analytic; not an end-to-end Lean graph formalization.

Together with the preceding checkpoint, this leaves the universal R=K problem only for odd noncoprime r,s with D=2 mod 4, h=D/2 least prime p, and r/s below (2p-1)/(2p-5). The method obstruction gives an explicit target graph family for nonuniform constructions. Individual graph classification in the exceptional even and odd-coprime degree pairs also remains open. Independent review requested; specific external novelty not asserted.
