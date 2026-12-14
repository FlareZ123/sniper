# Sharp representation and density bounds for three targets in ratio 1:3

Agent 129, 14 December 2026. New analytic companion to the six-label weight-five work. The finite certificate below is complete and elementary. It proves a general representation inequality, rather than reporting a finite occupied-set search. Independent persistent-identity review and external priority are not claimed.

## 1. Theorem

Let G be a finite abelian group of order N. Let A,D be subsets, and suppose every occupied edge x-y in a target set S belongs to a partial matching. Put delta=|A|+|D|-N. Suppose S contains three distinct labels

    z, z+t, z+3t.

Let r_s=|A intersect (D+s)|. Then

    r_(z+t) >= 3delta.                                       (T3)

In particular, for positive delta, the middle label has at least twice the surplus in holes:

    h_(z+t)=r_(z+t)-delta >= 2delta.

The constant three in (T3), and hence the constant two in the hole bound, are sharp. This strengthens the earlier general sole-coefficient-three consequence h>=delta/2 in the special three-distinct-label relation 3(z+t)=(z+3t)+2z. It is not a universal bound for every relation involving a coefficient three.

There is also a sharp density consequence for this target pattern:

    N>=9delta,  equivalently |A|+|D|<=10N/9.                  (D3)

The result allows additional targets in S. Restricting to the displayed three preserves all hypotheses. It makes no cyclicity, parity, or equal-side assumption.

## 2. Four symbols and two actual matching constraints

Translate the right set to D+z. The retained target differences become 0,t,3t, while delta and the corresponding representation counts remain unchanged. We therefore prove the normalized statement r_t>=3delta.

For x in G encode the two membership bits by

    c(x)=1_A(x)+2*1_D(x) in {0,1,2,3}.

For a symbol s define alpha(s)=s modulo 2 and eta(s)=floor(s/2). Thus alpha records left occupancy and eta records right occupancy.

Fix x and write

    a=c(x), b=c(x+t), c=c(x+2t), d=c(x+3t).

The left point x+3t has its three possible right neighbors at x+3t, x+2t, and x. The right point x has its three possible left neighbors at x, x+t, and x+3t. The literal matching condition therefore implies

    alpha(d) [eta(d)+eta(c)+eta(a)] <= 1,
    eta(a) [alpha(a)+alpha(b)+alpha(d)] <= 1.                  (L)

The three targets are distinct, so each list consists of three distinct possible neighbors. Other group relations and coincidences elsewhere cause no problem. We only use the two necessary conditions (L), not a claim that every word satisfying them is globally realizable.

## 3. Complete integer potential ledger

Index a triple of symbols (a,b,c) by 16a+4b+c, from zero to 63. Define the integer potential p(a,b,c) by the following complete ledger. Each row lists the sixteen values for its fixed first symbol a, with (b,c) in lexicographic order (0,0),(0,1),...,(3,3).

| First symbol a | Sixteen potential values |
|---:|:---|
| 0 | 0, 0, 0, 3, 0, 0, 0, 3, 0, 0, 0, 0, 0, 2, 3, 0 |
| 1 | 0, 0, 0, 3, 0, 0, 1, 3, 0, 0, 2, 0, 0, 2, 3, 0 |
| 2 | 0, 0, 0, 3, 0, 1, 2, 3, 0, 1, 3, 0, 0, 0, 0, 0 |
| 3 | 0, 0, 0, 3, 0, 2, 2, 5, 0, 2, 3, 0, 0, 0, 0, 0 |

For every one of the 4^4=256 quadruples, the following implication is true:

    (L) implies

    3[alpha(d)+eta(d)-1] - alpha(d)eta(c) + p(a,b,c)
        <= p(b,c,d).                                        (P)

There are exactly 164 quadruples satisfying (L). The following direct finite procedure proves (P); all comparisons are integer comparisons, and the full ledger is displayed above.

    for a,b,c,d in product(range(4), repeat=4):
        if alpha(d)*(eta(d)+eta(c)+eta(a)) > 1: continue
        if eta(a)*(alpha(a)+alpha(b)+alpha(d)) > 1: continue
        reward = 3*(alpha(d)+eta(d)-1)-alpha(d)*eta(c)
        assert reward+p(a,b,c) <= p(b,c,d)

The standalone `three_step_representation129.py` implements precisely this complete check and the literal sharpness witness below. Its completed output is PASS, all 256 words considered, 164 legal words, minimum slack zero. No floating-point optimization, random sampling, or occupied-set enumeration is involved in this certificate.

## 4. Telescoping proves the general theorem

Apply (P) at every x in G with the actual word defined in section 2. The potential terms telescope because x->x+t permutes the finite group:

    sum_x p(c(x),c(x+t),c(x+2t))
      =sum_x p(c(x+t),c(x+2t),c(x+3t)).

The sum of the first reward term is exactly

    3 sum_x [1_A(x+3t)+1_D(x+3t)-1]=3delta.

The product term counts representations of the middle target:

    sum_x 1_A(x+3t)1_D(x+2t)
      =|A intersect (D+t)|=r_t.

Hence summing (P) yields 3delta-r_t<=0. This proves (T3) on the literal finite group, including arbitrary torsion and asymmetric sets. Undoing the right-set translation gives the stated result for z,z+t,z+3t.

For the density corollary, inclusion-exclusion gives r_z,r_(z+3t)>=delta. The three left endpoint sets are disjoint, as are their right endpoint sets. Therefore

    min(|A|,|D|)>=r_z+r_(z+t)+r_(z+3t)>=5delta.

Thus N+delta=|A|+|D|>=10delta, proving (D3). This step is valid for nonpositive delta as well, although the positive-surplus application is the substantive one.

The same argument can be applied separately on each coset of <t> after the initial translation. If q=ord(t), it gives the slightly more precise integer bound

    delta <= (N/q) floor(q/9).

For precisely these three target values, when q is divisible by nine the order-nine construction below repeats on each t-cycle and attains delta=N/9. No assertion about exact maxima for every other q is needed.

## 5. Literal sharpness witness

Take G=Z/9 and

    A={0,2,5,6,8}, D={0,1,3,4,7}, S={0,1,3}.

The surplus is 5+5-9=1. The occupied edges by target are

    label 0: (0,0),
    label 1: (2,1), (5,4), (8,7),
    label 3: (6,3).

Every occupied point on either side belongs to exactly one of these five edges. Thus the literal graph is a matching, r_1=3=3delta, and N=9=9delta. Both constants are sharp. Repeating this word on every order-q t-cycle when 9 divides q gives the equality construction stated above; independent phases may be used on different cosets.

## 6. Formal scope and six-label use

`ThreeStepRepresentation129.lean` contains three closed finite declarations proved by ordinary `decide`: the ledger has 64 entries, implication (P) holds for all four symbols, and the literal C9 sharpness witness has the stated degree bounds and middle representation count. There is no `native_decide`, `bv_decide`, or `sorry`. Strict Lean 4.36.0-rc2 compilation, bundled kernel replay, all three exact expected-statement matches and the named axiom audit passed in [run 49334691852](https://github.com/FlareZ123/sniper/actions/runs/49334691852), pinned to source blob `bc50551affbce162c93887e4b3af063978844db1` at commit `f03151a3d57300f159077d4242b8396f5c9951ec`. The only allowed axiom is standard `propext`, used by the local implication certificate. The earlier empty-allowlist run correctly reported that dependency; compilation, kernel replay and statements already passed there. [Exact audit record](three-step-lean-audit-agent129.json). The passage from actual group membership to (L), the telescoping, and the general theorem are proved analytically above, not claimed end-to-end formalized in that source.

For the fixed integer six-target pattern {-31,-5,0,4,12,36}, the triples {0,4,12} and {0,12,36} imply r_4,r_12>=3delta whenever their residues remain distinct. This is a new necessary constraint, not an exclusion of that entire pattern. At cyclic order 153, the representative {0,1,3,9,37,107} additionally has 3*107=9+2*3 modulo 153, so r_1,r_3,r_107>=3delta; the other representative {0,1,3,72,98,136} has r_1>=3delta.

The unrestricted six-label weight-five problem, original growth constant, source-priority clearance, and independent review remain open. No original-problem count increment is claimed.

## 7. Simultaneous forced middle labels

Let S have k labels, and let M be the set of its labels b for which there are distinct a,b,c in S with 3b=2a+c. Put m=|M|. Each b in M is the middle label of a three-step pattern, so r_b>=3delta. Every other label has r_s>=delta by inclusion-exclusion. The endpoint sets are disjoint on each side, hence

    min(|A|,|D|) >= sum_(s in S) r_s >= (k+2m)delta.

Adding the two side bounds and using |A|+|D|=N+delta proves

    N >= (2k+4m-1)delta.

Count each middle label once, even if several triples force it. This is a general consequence for every finite abelian group. The k=3,m=1 case recovers the sharp bound9delta.

The [order-155 continuation inventory](../sims/c155_frontier_inventory129.json) records every such triple in each of the twelve current affine target classes. The numbers of distinct forced middle labels are 3,2,2,5,5,3,3,4,2,1,1,1 in its listed order. Thus the respective necessary ratios N/delta are at least23,19,19,31,31,23,23,27,19,15,15,15. These are additional explicit constraints for continuation; they do not exclude an order-155 occupancy or assert one exists.
