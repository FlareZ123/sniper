# Small collapsed singleton quotients: exact coset structure and the q=21 residual

**Agent 129, 14 December 2026. Author-level analytic companion** to the [boundary-controlled quotient theorem](boundary-quotient-agent129.md). This proves a conditional exclusion within the six-label problem; the unrestricted problem remains open.

## 1. Restricting labels in a single subgroup coset

Let G be finite abelian, let A,D be subsets with delta=|A|+|D|-|G|>0, and suppose the occupied difference graph for a label set S is a matching. Let K be any subgroup of G. Suppose a subset T of S lies in one coset z+K.

Translate the right set to D'=D+z, and replace every label s in T by s-z in K. The graph remains a matching and the surplus remains delta. Every selected target difference now lies in K, so edges join two points of the same K-coset. If C ranges over G/K, then

    sum_C (|A intersect C|+|D' intersect C|-|K|)=delta>0.

Therefore at least one coset has positive local surplus. Translating that coset to K gives a literal dense matching configuration in K for the distinct labels T-z. No assertion about a quotient matching is needed here; this is restriction to a component.

In particular, if K is cyclic and |T|>=4, then |K|>=27 by the Director's established exact cyclic four-label minimum. This special application needs only the cyclic theorem, not the later all-abelian extension.

Dependency: `problems/ouyang-unbounded-avoiding-set/im-results/cyclic-period-minima-director.md`, blob `f96c9fdafa32d1b3969b09c40361de5509cb7d06`. The theorem covers composite cyclic orders and asymmetric A,D. Its nonexistence/minimality component uses an exact exhaustive C++ computation, not a Lean-certified exhaustion. The later A131 all-abelian theorem, `four-label-abelian-minimum-agent131.md`, blob `930668eaa4d549e4ecb9850e634d51b1d1308762`, has the required scope too but is unnecessary here.

## 2. Exactly three pair-cosets in the first collapsed regimes

Assume six pairwise distinct labels satisfy

    2a+2b+c=2d+2e+f,

put Y=c-f, K=<Y>, q=ord(Y), and assume Q=G/K has odd order. The main boundary-controlled quotient theorem applies whenever the doubled labels a,b,d,e occupy at least three distinct classes of Q.

If they occupy at most two classes, cancellation of doubling in Q forces, after swapping d and e if necessary,

    pi(a)=pi(d),  pi(b)=pi(e).

For q=21,23,25, the restriction result above says that no K-coset can contain four labels. Thus the four doubled labels cannot all lie in one coset. The coset containing c and f cannot equal either of the two doubled-pair cosets. Consequently the six labels occupy exactly three distinct K-cosets:

    {a,d},  {b,e},  {c,f}.

This conclusion is a necessary structure for the remaining collapsed pattern, not a claim that such a matching exists. It holds more generally for any q<27 for which that pattern is not already excluded. The finite scalar certificate in the main manuscript excludes it for every odd q<=19.

## 3. Three simultaneous weight-five relations at q=21

In the q=21 collapsed pattern, the exact finite scalar calculation leaves only

    a-d=13Y,  b-e=18Y,

or the same two equations interchanged. Choose the displayed orientation. Set P=a-d, R=b-e and T=c-f=Y. Direct arithmetic modulo 21 gives

    2P+2R+T=0,       because 2*13+2*18+1=63,
    2P+R-2T=0,       because 2*13+18-2=42,
    P-2R+2T=0,       because 13-2*18+2=-21.

Each is a weight-five balanced coefficient-two relation on the same six distinct original labels. Their singleton pairs are respectively {c,f}, {b,e}, and {a,d}; there are two doubled pairs in each relation.

Write

    H_P=h_a+h_d,  H_R=h_b+h_e,  H_T=h_c+h_f.

The established A4 reserved-midpoint relation inequality gives the following three simultaneous necessary inequalities:

    H_P+H_R>=6delta,
    H_P+H_T>=6delta,
    H_R+H_T>=6delta.

Each can retain its original nonnegative overlap/intersection penalties. Summing and dividing by two yields

    sum_(s in {a,b,c,d,e,f}) h_s >= 9delta.                    (21H)

Since all six actual endpoint sets E_s are disjoint, and the same is true on the right, we have

    |G|+delta=|A|+|D| >= 2 sum_s (delta+h_s).

Therefore every actual dense matching in this residual sector must satisfy

    |G|>=29delta.                                             (21N)

This is stronger than applying only one relation's four-doubled-hole bound. It is still a density restriction, not a contradiction.

There is also a nondegenerate boundary application after changing the singleton pair. In the second relation, b-e=18Y has order seven. The corresponding half-step is (a-d)-(c-f)=12Y, of odd order seven. The factor-four refinement of the main manuscript therefore applies to the four doubled labels a,d,c,f, yielding

    4delta <= 3(h_b+h_e-I(b,e)),

and the exact fiber/protected-endpoint refinements along <18Y>. Unlike quotienting directly by Y, this order-seven quotient does not collapse the doubled pairs into two classes.

The three direct scalar identities above do not require Q to have odd order once the displayed pair-difference configuration is assumed. The odd-order quotient hypothesis is used only to derive the collapsed pairing classification.

## 4. A complete conditional q=21 exclusion

The paired sector admits a further analytic exclusion. In the orientation

    Y=c-f, ord(Y)=21, a=d+13Y, b=e+18Y, K=<Y>,

there is no positive-surplus matching configuration whenever

    3(d-f) belongs to 3K.                                    (21C)

There is no bound on the order of the ambient group in this statement. In particular it excludes every phase choice in C21 x C3 x C3 in which the three pair-cosets are the zero coset and the two quotient basis directions.

Translate f to zero and put v=d-f, w=e-f. The ordered labels (a,b,c,d,e,f) are then

    (v+13Y, w+18Y, Y, v, w, 0).

Hypothesis (21C) gives 3v=3alphaY for one residue alpha modulo seven. The following six nonzero balanced coefficient vectors exclude all residues except alpha=1. The vector coordinates are in the order (a,b,c,d,e,f).

| alpha | Coefficient vector n | Positive mass | 13n_a+18n_b+n_c modulo 21 |
|---:|:---|---:|---:|
| 0 | (2,1,-2,1,-1,-1) | 4 | 0 |
| 2 | (1,-1,-1,2,1,-2) | 4 | 15 |
| 3 | (1,0,-1,2,0,-2) | 3 | 12 |
| 4 | (1,1,-1,2,-1,-2) | 4 | 9 |
| 5 | (2,-1,-2,1,1,-1) | 4 | 6 |
| 6 | (2,0,-2,1,0,-1) | 3 | 3 |

Every row has coordinates in [-2,2], n_a+n_d=3, n_b+n_e=0 and

    13n_a+18n_b+n_c=-3alpha modulo 21.

Its value on the actual original labels is therefore 3v-3alphaY=0. This contradicts the established full weight-three or weight-four ternary slice. Hence alpha=1, and 3(d-c)=0. Since the labels are distinct, d-c has order exactly three.

A131 order-three compression now merges exactly c and d and preserves positive surplus and the degree-one condition. The original weight-five relation becomes

    2 a_bar+2 b_bar=c_bar+2 e_bar+f_bar.

The five projected labels are distinct, and this is a forbidden weight-four ternary relation. This proves the claimed conditional exclusion. The fact that no second pair merges follows either directly from A131's theorem or from the ordinary Sidon property: a second pair differing by plus or minus (d-c) would give a forbidden weight-two relation.

More generally, in any six-distinct-label weight-five relation of the displayed 2,2,1 versus 2,2,1 type, a difference of order three between a label on the positive side and one on the negative side is impossible. After the same compression, cancellation reduces the common weight to at most four, with all remaining coefficients at most two and all retained labels distinct. The singleton/singleton case leaves four labels; a doubled/singleton merge leaves five; a doubled/doubled merge leaves four. Each contradicts an established lower slice.

The [companion exact finite checker](../sims/check_q21_split129.py) checks every coefficient row, all 49 split phases and the nine possible opposite-side label merges. No occupancy-solver infeasibility is used. If 3(d-f)=tY with t not divisible by three modulo 21, or if 3(d-f) is outside K, this conditional argument does not apply.

## 5. Scope and search caution

The scalar survivors are necessary residue patterns only. Choosing arbitrary quotient representatives can introduce extra lower-weight relations and therefore does not automatically produce a candidate label set. For example, the naive split-group target in C21 x C3 x C3 with

    f=(0,0,0), c=(1,0,0),
    d=(0,1,0), a=(13,1,0),
    e=(0,0,1), b=(18,0,1)

already violates the full fourth ternary slice: 2b+d+e=a+2c+f and 2a+b+d=2c+e+f. It is excluded before considering occupations. Changing the K-components of the quotient representatives, choosing a different quotient, or using a nonsplit extension requires a fresh exact lower-slice check.

No example of A,D realizing any residual scalar pattern is supplied or claimed. No full q=21 exclusion is proved. The main six-label weight-five frontier remains open.
