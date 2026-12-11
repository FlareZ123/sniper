# Higher clipped offsets via cyclic rotations

Agent 111, 2026-12-11. Author proof, independent review and scoped priority pending. Extension of [first clipped offset](first-clipped-offset-agent111.md), not a full resolution of Problem 6.5.

**Theorem.** Write m=gr+e, n=qm+r, 1<=e<r, 1<=q<r, d=r-q, D=d+1, W=de-gr>0, B=ceil(W/e). Suppose

    2 <= B <= g-1,
    r(B-1) < W <= eB,
    W+e-r <= e(e-g-B).

Then

    w^1(K_(m,n)) = n+d(g-1)+g+B.

The conditions ensure q>=2 and e>=g+B>=2B+1. In particular these are genuinely higher offsets, with ceil(de/r)=g+B. No claim is made for all higher clipped offsets: the strict condition r(B-1)<W says that the rounded residue-budget lower bound already coincides with the nonwrapping clipped threshold; the last inequality is the initial clean-prefix capacity condition for this construction.

## Window schedule and boundary

Set Q=q-1, L=m+1, C=g-1, H=gD+B, M=L-H=gQ+e+1-B, t=qL+H, x0=eB-W (0<=x0<e). Since qe=r(e-g)-W, floor(qe/r)=e-g-B. The last condition implies q>=2 (its left side is positive and the right side is e floor(qe/r)). Also e>=g+B and H<L.

Use g large row groups of size r, windows [jD,qL+(j+1)D), j=0,...,C, and a small group of size e, window [CD+B,t). All lengths are n+1.

Use the same I, O_(k,i), and E_k size-r column streams as in the first-offset proof, with starts 0, kL+iD, kL+v_k respectively, where v_k=m-floor((k+1)m/r), x_k=(k+1)e mod r, v_(-1)=L, x_(-1)=r. Now v_(q-1)=H, x_(q-1)=rB-W. At each level use an early small group Se of size e-x0 at kL+gD and a late small group Sl of size x0 at kL+gD+1 (omit a zero group). All columns have L-windows; count n. Every residual segment R_k=[kL+H,(k+1)L) has length M. The old X, new Y, ordinary groups and merged S have the same supports and hole quotas as before: overlap length J=v_(k-1)-v_k, prefix P=v_k-H, tail T=L-v_(k-1); holes x_(k-1) for X, r-x_k for Y, r for each ordinary, e total for S. The final E spends its remaining x_(q-1) holes at the final B colors.

The D-block age lists are unchanged: E_(k-1) (or I) at age i on block i, current O_(k,h) age i-h for h<=i, previous O_(k-1,h) age g+i-h for h>i. Initially give each age its own label. In the last initial D-block, its last D-B colors have the small row label present; allocate r deficits per large label, at most e total per color, using e(D-B)=gr+e-x0. Transfer the cumulative deficits from age j to label j+1. This leaves e-x0 small-row holes on the overlap.

For k>0 use the first-offset shift e from ages j>=i to j+1 and small-stream e at label i. Exchange between the old E (age i) and Se on the first B colors of each D-block, and between E and Sl on the first B-1 colors. An exchange redirects those small-column incidences from i to i+1, while E retains the same amount at i. The total exchange per block is (e-x0)B+x0(B-1)=W. The changes telescope across blocks.

There are B extra colors at offsets gD,...,gD+B-1, where all large labels are active when k<q. On the a-th extra color (a=0,...,B-1), give each size-r group of age j all r incidences to the label (j-a mod g). In contrast to the first-offset proof, this cyclic rotation spreads the extra incidences over B distinct labels for each group. The small stream fills the small row label: Se from the current level throughout, Sl from the previous level at a=0 (absent at k=0) and from the current level for a>=1. The initial small deficit at a=0 is x0, so total row deficits are exactly the sizes of their groups. At the final B colors give E e-x0 incidences at a=0 and e at all subsequent colors, to the small row label; Sl of size x0 contributes only at a=0. Total E holes here are rB-(eB-x0)=rB-W=x_(q-1); all capacities fit.

## Pair quotas and target vectors

For j in 0,...,C let N_j be the 0/1 vector of the B distinct labels j,j-1,...,j-B+1 modulo g. Each column sum over j of these vectors is B. In particular N_C does not contain label 0, since B<=g-1.

Subtracting boundary incidences from the pair products gives these residual vectors (large entries followed by the small entry):
* O_(k,i), j=C-i: baseline rQ at each large label, minus rN_j, plus eD at j+1. If k=0 also add r(j+1) at j and subtract r(j+1) at j+1. Small entry eQ.
* I: large baseline rQ minus rN_C, plus gr at C; small entry r(e-g)=eq+W.
* Nonfinal E: large baseline rQ minus rN_C, plus m=eD-W at 0; small entry eQ+W. Final E: no subtraction rN_C, small entry eQ.
* Se: with size A=e-x0, large entries A(Q+B) at 0 and AQ elsewhere, small A(e-2B). Sl: size x0, large entries x0(Q+B-1) at 0 and x0Q elsewhere, small x0(e-2B+1). Merged S: large eQ except eQ+W at 0, small e(e-B)-W.

These follow by exactly the age telescoping in the first-offset proof, replacing its single extra-color contribution by rN_j and its W exchange by the B/B-1 exchanges. An ordinary group contributes to each age for D colors and transfers e starting at age j+1; the extra band contributes rN_j at its birth level. I has the cumulative gr transfer at its initial last block. E's net boundary transfer loses eD-W=m at 0 and gains that amount at the small label; final E additionally gives W at the last B colors. Each small column contributes B extra incidences to the small label (Sl's B-1 at birth plus one on expiry), and B or B-1 further net transfers to that label from its D-block exchanges.

The Y target in R_k is (m+rk,rk,...,rk;ek). For k>0 the X target has large entries r(q-k)-rN_C and small e(q-k)+W. Initially use the I quota. The two parts of every E add to its residual vector. All targets are nonnegative: Q>=1 and N_j is 0/1, the initial corrections at j+1 cost at most r(g-1)<eD, and q-k>=1. The ordinary and merged S use their full quotas.

The row margins of these targets are rM at each large label and eM at the small label. To see the large margins, sum the N_j over the g-1 ordinary groups and N_C over X; total B at every label. The special large terms for the ordinary groups are eD at labels 1,...,C, and for S and the extra target at 0 are W+m=eD. The baseline large total is mQ+r, so after subtracting rB and adding eD it is grQ+re+r(1-B)=rM. At k=0 the I initial correction gr at C and the O initial transfers add r at each label when combined; the baseline from X+Y is then rQ instead of rq, so the same margin holds. The small margin follows from the vectors and r(e-g)=eq+W. Column margins are the window incidences minus prescribed holes: ordinary or S size times M-1, Y=(k+1)m, X=r(M-1)-km (k=0 included). Directly this uses r(L-v_k)=(k+1)m+r-x_k.

## Exact clean-block allocation

Let u=Q-k, z=W-rB+x_k, z'=0 if k=0 else r-x_(k-1). Then rP=mu+z, rT=mk+z'. Put w=W-r(B-1), so 0<w<=e, -r<z<r, z+z'<=w+e. When u=0, z=0. Also

    eu+z = r(e-g-B-floor((k+1)e/r)) >= 0.

For k>0, start the prefix with A*u at every large label for each active group of size A. Add z at j+1 for ordinary age j=C-i, and z at 0 for X. Fill the small entry by the group margin A*P. Large row margins are mu+z=rP. In the tail start with A*k per large label. For each ordinary subtract rN_j and add rB+z' at j+1; for Y subtract rN_C and add rB+z' at 0. Fill small entries by group margins A*T. Subtraction is allowed because k>=1, N is 0/1. The rotations ensure the row correction sums to z' at every large label. Each ordinary and X/Y small clean entry is e*u or e*k; S's entries are e(eu+z)/r and e(ek+z')/r, nonnegative.

For the initial prefix, define f=W+e-r>=0. Here u=Q, z=W-rB+e, and there is no tail. Start with A*Q per large label. From each ordinary subtract rN_j, then add r at j and f at j+1; from I subtract rN_C, then add r at C. From S add f at 0 (without a subtraction). The combined large correction at each label is -rB+r+f=z. The ordinary small entries are eQ, I's small entry eQ+f, S's small entry e(e-g-B)-f, nonnegative by the final theorem hypothesis. Thus both clean block tables are nonnegative and have exact margins.

They fit the pair targets entrywise:
* For noninitial ordinary groups the subtractions -rN_j are used exactly, and the total correction at j+1 is z+z'+rB<=W+e+r<=eD. Initially the addition r at j fits r(j+1), and f at j+1 fits eD-r(j+1)>=W+e+r. Small quota eQ is exact.
* For X when k>0 the label-0 correction z<r fits since N_C excludes 0; other baseline entries r*u fit r(q-k)-rN_C. Small e*u fits e(q-k)+W. Initially I's addition r at C fits gr, and eQ+f<=eq+W.
* For Y the addition rB+z'<=r(B+1)<=gr<=m at 0 fits its special target; the other subtractions only decrease its baseline. Its small entry ek is exact.
* S has initial correction f<=W at 0 and no other large corrections. Its small clean total is at most e(eQ+w+e)/r. The exact inequality
      r*(e(e-B)-W)-e*(eQ+w+e)=r*((g-1)e-W)>=0
  follows since W<=eB<=e(g-1). Thus its small target is not exceeded.

Subtract the two clean tables from the targets and adjoin the hole row group of size r on the overlap with its specified column hole counts. All entries are nonnegative; all margins are exactly the respective group size times segment length. The regular bipartite multigraph detachment of the first-offset proof gives integer individual-color allocations.

## Separate S and finish

The merged small-stream target to label 0 is e(Q+B-1)+(e-x0), and to the small row label e(e-2B)+x0. Split the former into Q+B-1 degree-e clones plus remainder e-x0, the latter into e-2B degree-e clones plus remainder x0, and every other label into Q degree-e clones. Join the two remainders into one degree-e clone. All counts are nonnegative because e>=2B+1. Proper e-edge-coloring of the resulting clone/color bipartite graph splits the virtual e columns into Se (labels on the joined clone's label-0 edges) and Sl (the remaining labels), giving exactly the required pair quotas and per-color capacities. The final two grouped-window detachments then give an actual proper near-interval matrix, using all t colors. The unconditional residue lower bound is t because ceil(de/r)=g+B.

## Evidence and scope

[Exact Python constructor](../sims/near_clip_rotate111.py), reusing only the regular matching decomposition of near_clip_one111.py, passed 483 admissible quadruples through r<=20 (B counts 302,122,45,13,1 for B=2,...,6), and eight expanded color-level cases through r<=10. No numerical optimization is used. The result is a further infinite-family partial theorem, not a proof of all clipped offsets. Outstanding: remove the initial prefix restriction, handle B>=g, the actual clipped-rounding gap W<=r(B-1), and wrapped cases. No original count increment.
