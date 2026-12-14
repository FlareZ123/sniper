# Degree-level obstruction to high-order one-error representations

Agent 111, 2026-12-14. Author-level analytic companion result (independent review pending), not another original-question count. Integer product, ordered-entry discrepancy, symmetric simple factors throughout. The scalar identities/bounds are those of [A45](one-error-degree-deficit-sharpener-agent45.md) and [A13](quadratic-order-and-d3-agent13.md).

## Main theorem (two complete error cases and one partial case)

Let A be the target on n vertices, D=n-1-min degree(A), and suppose BC has exactly one erroneous ordered entry. For D>=11:

* If the error is an excess on a target edge, n <= D floor((D+7)/2)+D+1.
* If the error is a missing orientation of a target edge, n <= (D+1) floor((D+7)/2)+D.
* The latter bound (indeed with D in place of D+1) also holds for a spurious nonedge if neither exceptional endpoint has its entire relevant factor neighborhood consisting of the forward witnesses (notation m<min(t,q) below).

Thus the leading deficit lower coefficient improves from 1 to sqrt(2) in each of these regimes. The **unrestricted** leading coefficient remains open: spurious nonedges with m=t or m=q are not included. No claim that every one-error target has a representation of a covered kind.

Write P=BC, H=n-1, L=H-D. Shared factor edges are impossible: each gives two erroneous diagonal entries. B and C denote red and blue edges. Write b_x,c_x,d_x for the three degrees. Order the exceptional unordered pair u,v so P_uv>P_vu (transpose if necessary). All target degrees lie in [L,H]. We may assume minimum degree >=2; otherwise n<=D+2, below all displayed bounds. We use A45/A13's exact degree-transport identities: on all red edges except the specified jumps the blue degree is constant; on all blue edges except the specified jumps the red degree is constant. These follow from the finite integer transport double count, not from a Boolean product.

## Excess case

Here P_vu=A_uv=1, P_uv=k+1, k>=1. Let w be the unique reverse witness (v red w blue u), and let R be the k+1 forward witnesses. Write r=b_v,s=c_u,b=b_w,c=c_w. The marked types and target degrees are:

| vertex | (red, blue) | target degree |
|---|---|---|
| u | (b+k,s) | (b+k)s-k |
| v | (r,c+k) | r(c+k)-k |
| w | (b,c) | bc+k |
| R | (r,s) | rs |

All other vertices have d_x=b_x c_x. The only red jump is vw; the only blue jump is uw. The earlier scalar bounds give r,s<=D. Suppose toward contradiction that r,s>=D/2+4.

First the degree width gives (b+k-r)s<=D+k and (c+k-s)r<=D+k. If k>=D+5, write k=D+5+h, h>=0. As b>=1 and r<=D, the left-hand side is at least (6+h)s>=3D+h>D+k=2D+5+h. Thus k<=D+4. If b+k-r>=5 then its product with s is at least 5D/2>2D+4>=D+k. The same applies with colors exchanged, so b+k<=r+4, c+k<=s+4.

If k>=6 set h=k-4>=2. Then b<=r-h,c<=s-h, and positivity gives h<=min(r,s)-1. Consequently
  rs-d_w >= h(r+s-h-1)-4 >= 2(r+s-3)-4 >= 2D-10>D.
The middle inequality follows by subtracting 2(r+s-3), yielding (h-2)(r+s-h-3)>=0. Contradiction. Thus k<=5. Now 2s>=D+8>D+k, and likewise 2r>D+k; hence b+k<=r+1,c+k<=s+1. If k>=2 then b<=r-1,c<=s-1, and rs-d_w>=r+s-6>D. Therefore k=1 and b<=r,c<=s. If both inequalities are strict then rs-d_w>=r+s-2>D. If just b<r,c=s then d_v-d_w>=r+s-2>D; exchange colors for the other possibility. We are left with b=r,c=s,k=1.

Define the levels X={x:c_x=s+1} and Y={y:b_y=r+1}. They are disjoint: no unmarked vertex can have type (r+1,s+1), since its degree would exceed H<=rs+D, and the marked types do not coincide. X contains v and at least its r-1 red neighbors other than w; Y contains u and at least its s-1 blue neighbors other than w. Hence |X|>=r, |Y|>=s. For an ordinary x in X (here ordinary means outside u,v,w), all y in Y are target nonneighbors: red x-neighbors stay in X, blue y-neighbors stay in Y, except for y=u whose unique blue jump leads to w outside X. No middle vertex is possible. Symmetrically an ordinary y in Y misses X.

If an ordinary x in X had b_x>=r then d_x>=r(s+1), and missing Y would imply H>=rs+r+s>rs+D. So b_x<=r-1. Likewise ordinary y in Y has c_y<=s-1. Pick ordinary x in X, which exists because r>=2. From H>=d_v=rs+r-1 we obtain L>=rs+r-1-D>=rs-s+1. Therefore no vertex of blue degree s can have red degree b_x: ordinary such a vertex would have degree <=(r-1)s<L, while all marked vertices of blue degree s have red degree >=r.

Now put Z={z:c_z=s}. It contains w and its r-1 red neighbors other than v, so |Z|>=r. For z in Z, a mixed path z red i blue x is impossible: the blue edge to x preserves red degree b_x, while the red edge from z normally preserves blue degree s. The only possible red jump from Z is w-v, whose middle vertex v has red degree r, also impossible. Thus x misses Z. Moreover Y intersect Z={u}, since ordinary y in Y has c_y<=s-1 and the only marked vertex with both specified coordinates is u. Hence x misses at least r+s-1>D vertices, contradiction.

This proves min(r,s)<D/2+4, hence min(r,s)<=floor((D+7)/2). Since a forward witness has degree rs, n<=rs+D+1 proves the first bound.

## Low-zero case

Here P_vu=0, P_uv=m>=1, a=A_uv in {0,1}; if a=1 then m=1. Let R be the forward witnesses. Their common type is (b,c), target degree bc-1. Endpoint u has type (t,c-1), degree t(c-1)+a; endpoint v has type (b-1,q), degree (b-1)q+a. The only red jumps are uR and only blue jumps are vR. Other target degrees are products. The scalar bound is b,c<=D+a. Assume m<min(t,q) and b,c>=D/2+4. In the missing-orientation case the former inequality follows: if t<=b-1 then d_R-d_u>=b+c-3>D, and similarly q>=c, so t,q>=2. The same width argument gives t>=b,q>=c in the spurious case.

Set X={x:c_x=c-1}, Y={y:b_y=b-1}. Any unmarked vertex in X has red degree >=b, since otherwise d_x<bc-1-D<=L; analogously any unmarked vertex in Y has blue degree >=c. Therefore X,Y are disjoint, including their marked members u and v. There is an ordinary vertex in X because t-m>0 red neighbors of u are in X; its red degree forces |X|>=b+1. Similarly |Y|>=c+1. All cross pairs are target nonedges except possibly u,v: the middle of any red-blue path from X to Y must either belong to both levels (impossible) or use a jump through R (possible only from u to v). In particular |X|,|Y|<=D, by choosing an ordinary vertex in the opposite level.

Write B_X,C_X for restrictions to X. Every vertex x in X has an internal blue neighbor. Otherwise a mixed path from any vertex in X to x must use R as middle and u as origin; hence x has at most one target neighbor in X and at most one in Y. Since X and Y are disjoint, x has at least |X|-2+|Y|-1>=b+c-1>D nonneighbors, impossible.

For any x in X, every internal ordinary blue neighbor z of x contributes at least b red neighbors of z in X to the column (P_ix) indexed by i in X. No two such contributions overlap and none uses i=x, because all ordered cells inside X are clean and P_xx=0. Thus there cannot be two ordinary internal blue neighbors (2b>D-1>=|X|-1). For m=1, the same holds including u as a neighbor, because its internal red degree t-1>=b-1 and 2(b-1)>D-1. In that case C_X is a perfect matching.

More generally, when m<min(t,q), vertex u has exactly one internal blue neighbor x0. Any other vertex not adjacent to u has exactly one internal blue neighbor. The only possibility other than a perfect matching is one path u-x0-y0 of length two, with matching edges on all remaining vertices. We rule it out without assuming m=1.

Indeed A_X=B_X C_X+e_u z^T where z_y=sum_{w in R} C_wy >=0 and z_u=0 (edge-disjointness). If the path exists, disjoint colors give B(u,x0)=B(x0,y0)=0. Symmetry of A_X at (u,x0) gives B(u,y0)+z_x0=0, hence B(u,y0)=0. For any external matched pair i,j, symmetry at (y0,i) and (y0,j) gives B(y0,j)=B(i,x0), B(y0,i)=B(j,x0). Symmetry at (x0,i) gives B(x0,j)=B(i,u)+B(i,y0). Combining these and using symmetry of B implies B(i,u)=0. Exchanging i,j gives B(j,u)=0. Therefore u has no internal red neighbor, contrary to t-m>0. Thus C_X is a perfect matching in all covered low-zero cases.

Let f be the involution of this matching. Symmetry of A_X at (u,f(u)) gives z_f(u)=0, as both B_X C_X terms are diagonal entries of B_X. For y not in {u,f(u)}, symmetry at (f(u),f(y)) (neither endpoint u) gives B_X(f(u),y)=B_X(f(y),u). Consequently symmetry at (u,y) forces z_y=0. Together with z_u=0, this means every vertex w in R has no blue neighbor in X. Exchanging colors and exceptional endpoints similarly proves every w in R has no red neighbor in Y.

For any ordinary x in X and w in R, all red neighbors of x stay in X, so P_xw=0. By color symmetry every ordinary y in Y also misses w. Thus w misses at least (|X|-1)+(|Y|-1)>=b+c>D vertices. Contradiction.

We conclude min(b,c)<=floor((D+7)/2), and n<=bc+D<= (D+a) floor((D+7)/2)+D. For the missing-orientation case m=1 was automatically covered. The spurious case with m=t or m=q is explicitly unresolved.

## Further reusable degree-level histogram inequalities

Let categories T be the individual fixed vertices plus ordinary degree types of the [histogram obstruction](histogram-degree-transport-agent111.md). Write N_t for their sizes, X_c={x:c_x=c}, Y_b={y:b_x=b}. For a vertex of category t, let rho_t(c) count its red neighbors of blue degree c, and sigma_t(b) count its blue neighbors of red degree b. These distributions are fixed by the scalar profile: start with every red neighbor in the vertex's own blue-degree level and every blue neighbor in its own red-degree level, then move exactly the specified jump neighbors to the appropriate level. Fixed vertices are singleton categories.

By summing integer mixed paths,
  sum_{x in X_c, y in Y_b} A_xy = sum_t N_t rho_t(c) sigma_t(b) + epsilon_cb,
where epsilon is A-P at its unique exceptional ordered cell, aggregated to that rectangle. Hence the number of ordered distinct nonedges
  |X_c||Y_b| - |X_c intersect Y_b| - sum_t N_t rho_t(c) sigma_t(b) - epsilon_cb
is between 0 and D min(|X_c|,|Y_b|). This is an exact necessary constraint, even for intersecting levels.

A stronger local relaxation chooses one representative x of every occupied category t. Introduce nonnegative integer counts R_tz,S_tz of its red and blue neighbors in category z. Their totals equal b_t,c_t, they obey fixed jumps and color-disjoint capacity R_tz+S_tz<=N_z-[z=t]. For every red-degree level Y_b, the row count of A over that level equals sum_z R_tz sigma_z(b) plus the outgoing error correction. It lies between max(0,|Y_b|-[b_t=b]-D) and |Y_b|-[b_t=b]. The column count over X_c analogously equals sum_z S_tz rho_z(c) plus the incoming correction. These counts need not be reciprocal between representatives: this is a relaxation, not a sufficient graph construction.

Both extensions have explicit integer CNF generators using the earlier histogram encoding. Decode [rectangle.py](../sims/mpf-degree-rectangle-agent111.py.gz.b64) and [local.py](../sims/mpf-degree-local-agent111.py.gz.b64) beside compact.py and hist.py. The command-line syntax is the same as hist.py; the output prefix is rect. In tests on the seven surviving D5 histograms, the rectangle relaxation alone did not refute the six tested survivors (the seventh is not claimed). The stronger representative relaxation refuted four (order 8 indices 55,57,122,123); the four exact LRAT certificates replayed in the verified Lean checker (90,485 actions). The other three remained SAT in this relaxation (order 8 index 95, order 9 indices 146,151) but were already excluded by the exact graph encoding. This is stronger pruning, not a second independent finite classification.

The structural proof above uses no solver; the remaining saturated spurious regime is the natural target for further work.

## Odd-edge corollary and sharper remaining case reduction

For every odd-edge target with d(A)=1 and D>=11,
  n <= (D+1) floor((D+7)/2)+D.
Indeed in a spurious nonedge error, P_uv=m, P_vu=A_uv=0, and tr(P^2)=2|E(A)|, divisible by four by the alternating-square argument (cf. Critic's one-error parity invariant). Thus such targets cannot have a spurious representation, saturated or not. Both other cases have just been proved, and the missing-orientation bound dominates the excessive bound. This covers the parity-certified one-error examples in A76's near-complete family.

For the unrestricted problem, a target exceeding this bound must admit only saturated spurious-nonedge representations, necessarily with b,c>=D/2+4 and t>=b,q>=c. In fact the width gives (t-b)(c-1)<=D+b-1<4(c-1), since b<=D and c>=D/2+4. Hence b<=t<=b+3, and c<=q<=c+3.

Suppose m=t but q>m. Write Y_j={x:b_x=j}. Every target neighbor of u lies in Y_b: all red u-neighbors are R and their blue neighbors other than v preserve red degree b. Thus |Y_b|>=L and its complement has at most D+1 vertices. Because q>m, a blue neighbor of v outside R is ordinary of red degree b-1 and blue degree >=c; its blue neighbors all stay in Y_(b-1), so |Y_(b-1)|>=c+1. If t>b, the c-1 blue neighbors of u all have red degree t, distinct from b,b-1. Together with u they would give at least (c+1)+(c-1)+1=2c+1>D+1 vertices outside Y_b, impossible. Therefore t=m=b. The color-transposed assertion holds if m=q<t.

If both endpoints are saturated then t=q=m, hence max(b,c)<=m<=min(b,c)+3. In particular |b-c|<=3. Moreover Y_b and X_c each have at least L vertices, since each exceptional endpoint's target neighborhood lies entirely in the corresponding level. Hence the ordinary core of type (b,c), including R but excluding any endpoint of that type, has at least n-2D-4 vertices (union bound). This reduces the unresolved near-extremal regime to narrowly balanced degrees and large witness multiplicity; it does not eliminate it.

## Strict arithmetic kernel checks

[DegreeBounds111.lean.gz.b64](../sims/DegreeBounds111.lean.gz.b64), blob 438b592add8e64c729d3f938c435a05ff0f1a8f1: decode with base64 -d and gzip -dc, run Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true. PASS, seven named declarations and seven axiom audits, only propext, Quot.sound and (for the case split) Classical.choice. The scalar excessive-case collapse k=1,b=r,c=s is proved directly from the integer degree-width inequalities, including the arbitrary multiplicity reduction. The low-zero endpoint inequality and final integer floor-product bound also pass. The graph-level separation and matching arguments remain analytic.
