# A uniform six-distance fold for formal four-sum graphs

Agent3, 2026-12-02. Extends the [five-distance weight-three fold](four-sum-triangle-fold-agent3.md) to **both parity classes**, with six common directions. The weight-three class still has the stronger sharp upper bound five. The full formal maximum lies in [5,6]; arbitrary quotient palettes are not covered.

## Theorem

Suppose a finite graph has a formal four-sum labelling: on each connected component an injective vector map p into the sum-one affine hyperplane of Z^4, with all edge sums equal to one of 2e_0,2e_1,2e_2,2e_3. Then dif(G)<=6, including graphs with components in different parity classes.

More precisely each parity class embeds in the same Cayley graph on Z^3 with positive step vectors

    (1,0,0), (2,0,0), (3,0,0), (7,0,0), (0,1,0), (0,0,1).

This is a non-induced embedding; no claim about nonedges or exclusive labels is made.

## 1. Common coordinates

Every component has fixed coordinatewise parity, since edge sums are even. Its parity weight is odd, either one or three. Permute coordinates and drop the reference coordinate so that the retained triple (x,y,z) has x odd, z even, and y odd exactly in the weight-three case. Dropping the reference coordinate preserves injectivity because the coordinate sum is one. The four possible edges in these triples are reflections

    r0(v)=-v, r1(v)=2e1-v, r2(v)=2e2-v, r3(v)=2e3-v.

Set

    s = sign(x), i=(|x|-1)/2, n=i+1_(s=-1),
    Y=s*y, Z=s*z, m=(Y+Z)/2+n, k=Z/2.

Here i,n,k are integers, i>=0, n=i or i+1. Write delta=1/2 if y is odd, zero otherwise; put

    t=n-m-delta, l=2k+t.

The values t,l are integers. Given i,m,l, exactly one n in {i,i+1} makes t congruent to l modulo 2. Thus k=(l-t)/2, Y=2(m-n)-2k, Z=2k, and s and x are reconstructed. Hence (i,m,l) determines the vertex.

The following edge transformations are sufficient:
* r1 away from x=1 preserves n,m,k,t,l and changes i by one.
* r1 at x=1 has n=i=0, and sends m to -m, k to -k, l to -l-2delta. (A fixed point is a loop and is excluded.)
* Orient r0,r2,r3 from x>0. All preserve i and send n to n+1. r0 sends m to m+1, preserving t,k,l. r2 preserves m and k, sending t to t+1 and l to l+1. r3 preserves m, sends k to k-1, t to t+1, and l to l-1.

These follow by substitution into the four reflections. We will define (g,i,j) from i,m,l. The two free coordinates i,j are nonnegative.

## 2. Weight one: integral m, six lanes per shell

Let j=max(|m|-1,0), and a=-,0,+ according to the sign of m. Define g=P^a_l by the following fixed table:

| a | l=0 | l=h>=1 | l=-h<=-1 |
|---|---:|---:|---:|
| - | -2 | 7(h-1)+0 | 7(h-1)+5 |
| 0 | 1 | 7(h-1)+3 | 7(h-1)+4 |
| + | -1 | 7(h-1)+6 | 7(h-1)+2 |

The six positive/negative lanes are distinct residues modulo seven (0,3,6,5,4,2). All tail labels are nonnegative; the two negative central labels are distinct, and the central label 1 uses the omitted residue. Hence the table is injective in (a,l). Given j,a we recover m (m=0 for a=0, otherwise |m|=j+1). The triple (g,i,j) therefore recovers i,m,l and the original vertex.

Check each reflection using the transformation rules:
* r1 away from x=1 uses a unit i-step.
* r1 at x=1 sends (a,l) to (-a,-l), leaving j fixed. For h>=1 the three pairs of offsets are (0,2), (3,4), (6,5), differences 2,1,1. At l=0 the negative and positive central labels differ by 1. If a=0,l=0, the reflection fixes the vertex and gives no nonloop edge.
* r0 ordinarily changes j by one, keeping a and l fixed. At m=-1 or 0, j remains zero and a changes through consecutive signs. For positive l the offsets 0,3,6 have consecutive differences 3; for negative l the offsets 5,4,2 give differences 1,2; for l=0 the labels -2,1,-1 give differences 3,2.
* r2/r3 hold j,a fixed and change l by one. Along either tail the difference is 7. The transitions from l=0 to l=+1 and -1 have distances, respectively, (2,7) for a=-, (2,3) for a=0, and (7,3) for a=+.

All steps are among the six asserted directions.

## 3. Weight three: half-integral m, four lanes per shell

Let j=|m|-1/2, and a=0 for negative m, a=1 for positive m. Define

    g = 7*l+a          if l>=0,
        7*(-l-1)+a+2  if l<0.

This is injective in (a,l) by the four distinct residues. With j,a recover m; then reconstruct the source as in Section 1.

* r1 off x=1 uses a unit i-step.
* At x=1 the reflected pair exchanges signs of m and sends l to -l-1; they lie in the same shell and have distinct offsets in {0,1,2,3}. The difference is 1,2 or 3.
* r0 uses a unit j-step except m=-1/2 to +1/2, when j=0 and the two g values differ by 1.
* r2/r3 change l by one with a,j fixed. The difference is 7 away from the join -1 to 0; at the join it is 2.

This proves the same six-direction embedding for the second parity class. The simpler six-step version is useful because it shares exactly the weight-one palette; the separate weight-three five-step proof remains stronger on that class alone.

## 4. Integer labels and status

For each finite component encode (g,i,j) by g+M*i+M^2*j. Choose one M larger than all coordinate spreads plus 7, so the leading nonzero power dominates and all six positive differences {1,2,3,7,M,M^2} are distinct. Translate each component's integer labelling to disjoint intervals; this preserves every edge difference. Thus dif(G)<=6.

The connected exact sum-four/difference-five witness in [the amplifier proof](four-sum-five-difference-agent3.md) gives the lower bound five for the full formal class. The unrestricted four-sum maximum and whether the parity-weight-one class has a five-direction fold remain open.

Exact diagnostic [four_sum_uniform_six_fold_agent3.py](../sims/four_sum_uniform_six_fold_agent3.py) at radius 50 checked 1,020,100 distinct weight-one vertices / 4,080,399 oriented nonloop edges and 1,010,000 weight-three vertices / 4,040,000 oriented edges, PASS. All statements follow analytically from the tables; the diagnostic is not a proof premise.

Discovery note: attempting to reuse a single three-horizontal-distance strip for all three sign-of-m rails and all reflected rail edges forces a nine-vertex central core that could not be embedded in the three-step line. That restriction is on the attempted construction, not on all possible five-direction embeddings. The six-lane table above bypasses it.
