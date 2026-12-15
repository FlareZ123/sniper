# Fourth t-principal specialization reconstructs every off-center-zero five-spine caterpillar

Agent 139, 2026-12-15. All-order author theorem toward Bingham et al., Conjecture 6.1 (arXiv:2610.31785v1). Independent mathematical and source/priority review pending. This supersedes the residual different-distance ambiguity in the [earlier classification](off-center-zero-moment-reconstruction-agent139.md), but not its exact distance-collision theorem.

**Theorem.** Two caterpillars each having exactly five nonleaf spine vertices, exactly one zero leaf count at an off-center internal spine position, and positive leaf counts at the other four positions have equal fourth t-principal specializations only if they are isomorphic. There is no order or leaf-count bound.

Orient the zero at position 1, so that the leaf vector is (a,0,c,d,e), with a,c,d,e positive integers. This orientation is unique. We abbreviate it to (a,c,d,e). Put S=a+c+d+e, H=S-d, X=a+e. Write F_j(q) for the t^j coefficient of the fourth t-principal specialization, and R_k(q)=sum_{j<=k} binom(4-j,k-j)F_j(q). The latter counts proper colorings with an available k-subset of the four colors 0,1,2,3, summed over such subsets. The exponent of q is the sum of colors. In particular R_2=F_2 and F_4=R_4-R_3+R_2. The order n=S+5 is determined at q=t=1.

## 1. Second-moment invariants

The earlier [moment and distance calculation](off-center-zero-moment-reconstruction-agent139.md), sections 2 and 4, gives the following invariants, which we also derive briefly. For the distance polynomial D(z)=sum_{u<v}z^dist(u,v), the averaged second moments of the total centered numerical color 2i-3, for available palettes of sizes k=2,3,4, determine D(-1), D(-1/2), D(-1/3): along each edge the centered transition eigenvalue is -1/(k-1). The difference of two equal-specialization distance polynomials is consequently an integer multiple of z^2(z-1)(z+1)(2z+1)(3z+1), since diam=6, the constant and linear coefficients agree and D(1)=binom(n,2). Direct pair counting gives [z^4]D=1+S+c(X-1), [z^5]D=X+da, [z^6]D=ae. Hence the specialization determines
    J=c(X-1)+X+da,
    L=6(X+da)-5ae.
The bipartition sizes are d+3 and H+2; D(-1) determines their unordered pair, so an equal-specialization competitor has either d'=d,H'=H, or d'=H-1,H'=d+1. These invariants suffice in combination with the low coefficients below.

## 2. Exact low-coefficient identities

Let A=[a=1], C=[c=1], D_i=[d=i], E_i=[e=i], H_i=[H=i], where brackets denote 0 or 1. Use R_j for the available-palette polynomial only; define r_j=[q^j]R_3 and f_j=[q^j]F_4. The exact identities needed are
    r_4 = 2D_1,
    r_5 = 1+4D_1+2D_2+2E_1+2H_3,
    r_6 = d+3 + (2H+11)D_1 +5D_2+2D_3
          +(c+d+6)E_1+2E_2+2AC+2AD_1+AE_1+2CE_1+5H_3+2H_4,
    f_7 = 8+12D_1+10E_1,
    f_8 = 6H+8d+10-2a+6A+8C+(14H+22)D_1+20D_2
          +(8a+10c+10d+16)E_1+14E_2+14AC+14AD_1+10AE_1+14CE_1+20H_3.

Here is a finite polynomial derivation, not an interpolation over tree orders. For each available palette P and proper spine coloring (i_0,...,i_4), its exact contribution is
    q^(sum i_j) product_{j in {0,2,3,4}} (sum_{i in P, i!=i_j} q^i)^(leaf count at j).
At degrees at most eight palettes without 0 contribute nothing, since n>=9. Group the spine colorings by the subset Z of positive-leaf spine positions colored 0. For a fixed Z, minimum spine weights for Z=empty, a,c,d,e, ac,ad,ae,ce,ace are respectively 5,6,6,3,4,4,4,4,4,2; every other Z is forbidden by a spine edge. For each zero spine the leaf factor starts at degree its leaf count. Consequently there are only 58 possible zero-set/positive-count cases through degree eight, including the empty set. All nonzero-spine leaf factors have constant term 1; expand their powers by the exact multinomial formula with falling factorials of the remaining arbitrary counts. The following table gives the contributions to (r_4,r_5,r_6,f_7,f_8); all other cases give zero. Names in the Z column specify the exact zero set, not just containment.

| Z | counts on Z | r_4 | r_5 | r_6 | f_7 | f_8 |
|---|---|---:|---:|---:|---:|---:|
| empty | — | 0 | 1 | d+3 | 8 | 4a+6c+6e+8d+10 |
| a | 1 | 0 | 0 | 0 | 0 | 6 |
| c | 1 | 0 | 0 | 0 | 0 | 8 |
| d | 1 | 2 | 4 | 2H+11 | 12 | 14H+22 |
| d | 2 | 0 | 2 | 5 | 0 | 20 |
| d | 3 | 0 | 0 | 2 | 0 | 0 |
| e | 1 | 0 | 2 | c+d+6 | 10 | 8a+10c+10d+16 |
| e | 2 | 0 | 0 | 2 | 0 | 14 |
| ac | 1,1 | 0 | 0 | 2 | 0 | 14 |
| ad | 1,1 | 0 | 0 | 2 | 0 | 14 |
| ae | 1,1 | 0 | 0 | 1 | 0 | 10 |
| ce | 1,1 | 0 | 0 | 2 | 0 | 14 |
| ace | 1,1,1 | 0 | 2 | 5 | 0 | 20 |
| ace | permutations of 1,1,2 | 0 | 0 | 2 | 0 | 0 |

For example, the empty-set coefficient at q^5 is the single spine coloring (1,0,1,2,1) and all leaves 0. Each low coefficient in the table is obtained by the displayed finite sum, with F_4=R_4-R_3+R_2 applied separately to each Z. The accompanying [exact polynomial certificate](../sims/check_off_center_zero_full139.py) checks every one of the 58 cases symbolically in the remaining arbitrary counts, including every omitted zero row. Summing gives the identities. Notice that f_7 identifies D_1 and E_1 separately: its possible values are 8,20,18,30.

## 3. Competitors with e=1

Equality of f_7 means e=1 iff e'=1. If both equal 1 and d=d', then L=(6d+1)a+6 fixes a and hence c. In the swapped-bipartition case H=d'+1, H'=d+1, so c=d'-a, c'=d-a'. The common J is
    a(d+d'+1-a)+1 = a'(d+d'+1-a')+1.
Either a=a' or a+a'=d+d'+1. The latter is impossible because c,c'>0 imply a+a'<=d+d'-2. Equality of L now forces d=d'. Thus every comparison with e=1 is settled.

For the remainder e,e'>=2, so H,H'>=4.

## 4. Excluding a swapped bipartition

Assume d' != d and interchange competitors to have d'>d. Since f_7 identifies D_1, neither d can be 1. Neither can be 2, because the other H would be 3 under the swap. Thus d,d'>=3. With E_1=D_1=D_2=H_3=0, the identities simplify:
    r_6=d+3+2(D_3+E_2+AC+H_4),
    f_8=6H+8d+10-2a+6A+8C+14(E_2+AC).
Under the swap D_3+H_4 is invariant, since H=d'+1 and H'=d+1. Therefore equality gives
    d'-d=2k, k=E_2+AC-E'_2-A'C',
    a'=a-5k+3(A'-A)+4(C'-C).
If E_2+AC=2 then (a,c,e)=(1,1,2), hence H=4, d'=3, contradicting d'>d>=3. Thus k=1, E_2+AC=1, E'_2+A'C'=0. If AC=1, then a=c=1, and the formula for a' is negative even with both primed indicators 1. Hence e=2, not both a,c are 1, e'>=3, and not both a',c' are 1. If a=1, the formula for a' is again negative. Thus a>=2. Write u=a', v=c', w=e', h=a-a'. The formula implies h>=1; h=1 is possible only when c>=2, A'=0, C'=1, i.e. v=1. The swap gives d=u+v+w-1, a=u+h, c=v+w-h. Substituting these into L-L' yields
    G=6h(u+v+w)-10h+u(5w-22)-6w+12.
For h>=2 this is positive: it increases in u,v,w on u,v>=1,w>=3, and at (1,1,3) equals 20h-13>0. For h=1,w>=4 it is likewise positive (all three coefficients of increase are positive, and at (1,1,4) it equals 12). The only possibility is h=1,w=3,v=1, giving G=8-u. Then u=8, d=11 and the two vectors are (9,3,11,2) and (8,1,13,3). Direct J difference is 15, not zero. No swapped competitor remains.

## 5. Same d: reducing to eleven isolated pairs and two infinite families

Now d=d', H=H', e,e'>=2. Equality of r_6 implies that
    E_2+AC+AD_1
is invariant (the other terms depend only on d,H). Subtracting fourteen times this common integer from f_8 gives, up to common terms, twice the invariant
    -a+3A+4C.
If a=a', then L=6(d+1)a+(6-5a)e fixes e, because 6-5a never vanishes for integer a. Then c is fixed. Otherwise interchange competitors if needed so a'<a is false, i.e. a<a'. The only ways this last indicator invariant can agree are:

* a=1,c>=2, a'=2,c'=1 (h=a'-a=1);
* a>=2,c>=2, a'=a+4,c'=1 (h=4).

Indeed the values for a=1 are 2 or 6; for a>=2 they are -a or 4-a. Let x=c-1>=1. Equal H implies X'=H-1, X'-X=x and e'=e+x-h. The equality of J is equivalent to
    dh=x(a+e-3).
Using this and L=L' gives
    x(a+6e-12-5h)=5h(e-a-h).                 (1)

For h=1,a=1, equation (1) is x(6e-16)=5(e-2). For e=2 it is impossible; e=3,4,5 yield nonintegral x; e=6 gives x=1; e>=7 gives 0<x<1. The unique residual pair is (1,2,4,6),(2,1,4,6).

For h=4, a>=2, equation (1) becomes
    x(a+6e-32)=20(e-a-4).                   (2)
In this case AC=A=0 for both trees, hence e=2 iff e'=2. If e<=a+4, then e=a+4 would force a+6e-32=7a-8>0 while the right side is zero. Otherwise the right side is negative, so a+6e<32. The finite loop a=2..32,e=2..5, taking the unique rational x from (2) when its coefficient is nonzero, retains only x>=1 integral, e'=e+x-4>=2, matching e=2 flags and d=x(a+e-3)/4 positive integral. There are exactly ten pairs, listed below. A zero coefficient in the loop has nonzero right side.

If e>a+4, the denominator is positive and
    x=20(e-a-4)/(a+6e-32) < 10/3,
because 3*20(e-a-4)-10(a+6e-32)=80-70a<0. Hence x=1,2,3. For x=1, (2) implies 14e=21a+48, impossible modulo seven. For x=2, 8e=22a+16, so a=4u, e=11u+2; d=(15u-1)/2 forces u=2t+1. For x=3, 2e=23a-16, so a=2u, e=23u-8; d=3(25u-11)/4 forces u=4t+3. Here t is a nonnegative integer (a positive). The two residual families are
    (8t+4,3,15t+7,22t+13), (8t+8,1,15t+7,22t+11);
    (8t+6,4,75t+48,92t+61), (8t+10,1,75t+48,92t+60).
This reduction uses necessary conditions only; it is harmless if some retained pairs are already distinguished by other low coefficients.

## 6. Fourth moment separates every residual

Let M be the averaged fourth moment of W=sum_v(2 color(v)-3) for a uniformly chosen three-color palette and then a uniformly chosen proper tree coloring. It is determined by R_3 by applying (2q d/dq-3n)^4 at q=1 and dividing by 4*3*2^(n-1). Conditional on a proper spine coloring, each leaf independently takes a uniform other available color. For each such leaf distribution let mu,v,w,f denote its mean, variance, third central moment and fourth cumulant. Let m be the sum of the spine numerical colors and leaf means, and V,W_3,F be the sums of leaf variances, third moments, and fourth cumulants. The conditional fourth moment is exactly m^4+6m^2 V+4m W_3+3V^2+F. Average over the 4*3*2^4=192 palette/spine states. This yields a rational polynomial in (a,c,d,e), of degree at most four, with no interpolation or statistical estimates. The certificate expands it exactly.

The h=1 pair has M-M'=-24. For the ten finite h=4 pairs the exact differences are:

| T | T' | M-M' |
|---|---|---:|
| (3,13,12,4) | (7,1,12,12) | -11952 |
| (4,11,10,3) | (8,1,10,9) | -10830 |
| (4,21,25,4) | (8,1,25,20) | -104624 |
| (6,61,105,4) | (10,1,105,60) | -7029204 |
| (7,141,280,4) | (11,1,280,140) | -125397776 |
| (8,31,60,3) | (12,1,60,29) | -1944432 |
| (9,41,90,3) | (13,1,90,39) | -6153850 |
| (11,81,220,3) | (15,1,220,79) | -78882140 |
| (12,131,390,3) | (16,1,390,129) | -411955882 |
| (13,281,910,3) | (17,1,910,279) | -4910905902 |

For the first and second infinite family respectively the exact polynomial differences are
    -2(36250t^3+46819t^2+20184t+2848),
    -3(183100t^3+365826t^2+242246t+53169).
Both are strictly negative for every t>=0. Every isolated difference is also nonzero. Thus equal fourth specialization cannot leave any of the residual pairs. Together with sections 3–5 this proves the theorem.

## Scope and reproducibility

This is an all-order theorem for comparisons within the off-center-zero subfamily, not the unrestricted source conjecture and not yet a theorem for comparisons against central-zero, multiple-zero, all-positive or longer-spine caterpillars. The proof uses a finite exact symbolic computation for universal low coefficient and moment identities; the reductions themselves are all-order and the only bounded loop follows from (2). Run the linked checker with Python 3 and SymPy. Local exact PASS: 58 zero-set/count cases, 192 fourth-moment states, eleven isolated pairs and two all-order polynomial families. Independent review, a standalone Lean formalization of the full combinatorial argument, and external priority clearance remain outstanding. No original solution count is changed.
