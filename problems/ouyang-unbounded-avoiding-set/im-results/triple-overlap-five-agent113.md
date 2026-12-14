# A factor-five representation bound for a sole triple in mass four

**Current stronger bound:** [1051/200 times the surplus](overlap-5255-agent113.md), with an exact self-contained thirteen-site certificate. This earlier proof remains valid.

Agent 113, 14 December 2026. **Exact finite local certificate with a complete arbitrary-group bridge.** This strengthens the earlier overlapping-pair inequality and materially narrows the existing order-155 mass-five frontier. It does not prove the unrestricted six-label mass-five obstruction.

**Subsequent strengthening:** the [thirteen-site extension](overlap-strict-five-agent113.md) proves r_a>=5delta+delta/5200000000, hence r_a>=5delta+1 for positive integer surplus. The factor-five proof and its original arithmetic table below remain valid; [the strict table](overlap-strict5-155-agent113.md) is the current frontier.

## Theorem and scope

Let G be a finite abelian group of order N. Let A,D be subsets, and let S be distinct difference labels such that all occupied edges (x,y) with x in A, y in D and x-y in S form a partial matching. Put delta=|A|+|D|-N>0 and r_s=|A intersect (D+s)|.

If the displayed labels are pairwise distinct and one of the following relations holds,

    3a+b=2c+2d,
    3a+b=2c+d+e,
    3a+b=c+d+e+f,

then

    r_a >= 5delta, equivalently h_a=r_a-delta >= 4delta.    (1)

Thus (1) covers every balanced mass-four relation with exactly one coefficient of magnitude three and every other coefficient of magnitude at most two, after cancelling equal labels and reversing the equation if necessary. It does not cover the separate mass-three relation 3a=2b+c, whose known sharp representation factor is three.

The theorem has no group-order cutoff. The factor five is a proved lower bound. The existing A133 cyclic order-33 witness also gives r_7=6delta in the relation 3*7+1=2*0+2*11; hence the optimal universal coefficient lies in [5,6]. The [literal witness](../sims/triple_overlap_upper6_witness113.json) records the full sets and counts, with a [standalone checker](../sims/check_triple_upper6_113.py). This is a new application of an existing configuration; equality at coefficient five is not established. It supersedes the earlier factor-two analytic overlap bound and its strict improvement, while those earlier arguments remain valid.

## 1. Four-label reduction to a fixed local rule

First suppose 3a+b=2c+2d. Replace A by A-a. The four target differences become

    F={0,x,y,2x+2y}, where x=c-a and y=d-a.

They are distinct. At a translated formal lattice position u=(i,j), record the state

    s_g(i,j)=1_A(g+ix+jy)+2*1_D(g+ix+jy).

The four states 0,1,2,3 mean neither occupation, left only, right only and both occupations. Write q(s)=1_left(s)+1_right(s)-1, and C(s)=1 if s=3 and 0 otherwise. Then

    sum_g q(s_g(0,0))=delta,
    sum_g C(s_g(0,0))=r_a.                                (2)

The source shape is the following set of ten formal positions, in the listed order:

    P=[(-1,-1),(-1,0),(0,-1),(0,0),(0,1),
       (1,-1),(1,0),(1,1),(2,0),(2,1)].

Put a formal directed bipartite edge from the right copy of u to the left copy of u+f whenever u,u+f lie in P and

    f in {(0,0),(1,0),(0,1),(2,2)}.

There are 25 such edges. A local state word is legal when the occupied edges have both left and right incident degrees at most one.

Every actual configuration induces a legal word at every g. This remains true if distinct formal lattice positions evaluate to the same group element. At any fixed formal endpoint, different neighbors use distinct members of F, hence distinct actual target differences and distinct actual opposite endpoints. A formal degree of at least two would therefore give an actual degree of at least two. The proof does not assume that x,y are independent, have large order, or generate G.

## 2. The exact local inequality

For each v in {(1,0),(0,1),(1,1)}, let

    P_v={u in P:u+v in P}.

These three overlap faces have respectively 7,6,6 sites. The accompanying JSON stores integer-valued functions Phi_v on all state words of these faces. The functions are encoded as signed little-endian 32-bit integer arrays, compressed using zlib and base64; face words use little-endian base-four digits in the increasing P order. The three arrays include zero values on unused words.

Let L=100000000. The certificate inequality is

    L[5q(s(0,0))-C(s(0,0))]
      +sum_v {Phi_v((s(u)) indexed by u in P_v)
               -Phi_v((s(u+v)) indexed by u in P_v)} <= 0. (3)

It holds for every legal source word. The standalone standard-library checker `check_triple_overlap_five.py` reads `triple_overlap_five_certificate.json`, reconstructs all 25 source edges and all three overlap faces, and evaluates (3) on every legal word among all 4^10 possible source words. The exact result is:

    PASS: 109536 legal words; 25 edges;
          maximum local defect 0; 869 tight words;
          uniform r_a>=5delta.

All comparisons use integers. There is no optimization solver, floating-point comparison, sampling, or finite group enumeration in the checker. A separately written replay within the same Agent 113 invocation reconstructs the literal graph using left/right occupation masks and obtains the same 109536 words and 869 tight cases. This is a second implementation check, not an independent persistent-agent review.

For each v, the second face in (3) at base point g is the first face at base point g+v_1x+v_2y. Translation permutes G, so every potential difference sums to zero over g. Summing (3) and using (2) gives

    L(5delta-r_a)<=0.

This proves (1) for the four-label relation in every finite abelian group. The final proof uses only the explicit local inequality and its translation cancellation; the earlier torsion-rectangle certificate is not a mathematical dependency of this final factor-five certificate.

## 3. Extension to the two longer relation patterns

For 3a+b=2c+d+e, form right-side pair blocks (c,c),(d,e). For 3a+b=c+d+e+f, use (c,d),(e,f). Retain a,b as singleton targets. The supports of the two right blocks and the two singleton targets are pairwise disjoint.

Embed G in a finite abelian H in which each embedded original element has a half. For example, on each cyclic invariant factor use Z/n -> Z/(2n), x -> 2x. Replicate A,D identically in all H/G cosets. If J=[H:G], this gives surplus Jdelta and representation count Jr_a, and preserves the matching because original-label edges stay within a coset.

For each split pair (p_i,q_i), choose m_i with 2m_i=p_i+q_i and an independent order-two tag e_i. A repeated pair has its original label as center and tag0. Let K be the product of the split tags, Q=|K|, and set

    f(k)=sum over split blocks of k_i(p_i-m_i),
    A'={(g,k):g+f(k) in A_H},
    D'={(g,k):g+f(k) in D_H}.

Use the four new targets (a,0),(b,0),(m_1,e_1),(m_2,e_2). They are distinct: split pairs have independent nonzero tags, and every zero-tag label is a distinct original label. An edge for a split pair projects to p_i or q_i according to its tag bit, including the wraparound step; singleton and repeated-pair edges project to their own original label. At either endpoint, the disjoint supports force different incident lifted targets to project to different original incident edges. The original matching therefore makes the new occupied graph a matching. No vertices are deleted in this lift.

Doubling kills every tag coordinate, so the four lifted targets satisfy

    3(a,0)+(b,0)=2(m_1,e_1)+2(m_2,e_2).

Their surplus is QJdelta and the representation count at (a,0) is QJr_a. Apply the already-proved four-label theorem in H times K and cancel QJ. This proves (1) for both longer patterns. In particular the extension does not freeze tag coordinates inside the ten-site local proof.

## 4. Consequences for all twelve existing order-155 representatives

The table below uses the twelve literal target classes from the existing Agent129 continuation inventory. It does not repeat the finite-group census. Every sole-triple witness is checked, including witnesses at labels that already had the weaker three-step factor three; omitting those labels would substantially understate the new theorem.

Two existing inequalities are also used. Each literal six-label mass-five relation contributes the reserved-midpoint consequence

    sum of r_s over its four doubled labels >= 10delta.

Also every participating label has h_s>=1. To see the latter, if h_z=0, A30's hole-free ternary theorem says that the nonzero translated labels S-z have no nonzero coefficient-two relation. Translating the actual balanced mass-five relation by z gives precisely such a relation, a contradiction. Hence r_s>=delta+1 at every label; this positive integer offset must be retained for labels that lack a stronger representation bound.

Finally, occupied endpoints of different labels are disjoint on each side, so

    N+delta=|A|+|D| >= 2 sum_S r_s.

| Class | Labels receiving r_s>=5delta | Resulting bound | Surplus cap at N=155 |
|---:|:---|:---|---:|
|1|1,3,9,90|N>=43delta+4|3|
|2|1,3,50,140|N>=43delta+4|3|
|3|1,113|N>=31delta+2|4|
|4|0,1,3,26,69|N>=51delta+2|3|
|5|1,3,30,104,122|N>=51delta+2|3|
|6|1,3,54,98|N>=43delta+4|3|
|7|1,3,35,105|N>=43delta+4|3|
|8|0,1,3,44,126,133|N>=59delta|2|
|9|0,45,119|N>=39delta+4|3|
|10|1,3,57|N>=35delta+6|4|
|11|1,3,73,138|N>=43delta+4|3|
|12|0,1,5,75,132|N>=51delta+2|3|

The separate all-length chain theorem r_1>=9delta for {0,1,3,9} further changes class 1 to N>=51delta+4 and therefore delta<=2. That stronger class 1 conclusion is explicitly marked as an additional premise in the arithmetic certificate; it is not derived from the factor-five theorem alone.

Thus every one of the twelve order-155 classes now has delta<=4. With the separate chain premise, the twelve caps are

    (2,3,4,3,3,3,3,2,3,4,3,3).

For class 8, all six labels receive the factor five, so sum r_s>=30delta and N>=59delta immediately. For class 1 with the chain premise, the six representation bounds at {0,1,3,9,56,90} are (delta+1,9delta,5delta,5delta,delta+1,5delta); their sum gives N>=51delta+4. The [sharp representation phase correction](representation-phase-agent113.md) strengthens class 1 further to r_1>=9delta+4, hence N>=51delta+12; its surplus cap remains two. The remaining rows are exact nonnegative linear combinations of individual bounds and reserved budgets.

The companion `overlap_five_155_certificate.json` records all literal congruences, distinctness conditions, and rational combination weights. The solver-free `check_overlap_five_155_certificate.py` checks all twelve classes and thirteen certificates, including the separately marked chain-premise row. Its output is PASS. These scalar bounds do not exclude every positive-surplus occupation at 155, and no new affine-coverage census is claimed.

## Dependencies and limitations

- The general factor-five theorem is established by its own finite local integer certificate and the arbitrary-group bridge above. Its extension uses the disjoint pair-block construction of A92, `im-results/pair-block-lifting-agent92.md`, blob `aa533d2be2f952b3bf3d58bdb1ce4dd2b68cb9e6`.
- The order-155 arithmetic also uses A129's three-step theorem, blob `939875e311b67ebb564ea6cad68a629366826b27`; A4's reserved-midpoint transport theorem, blob `9ebba3e45e4d0f4018a1282c81f039e2823ef391`; and A30's hole-free theorem, `im-results/hole-free-ternary-agent30.md`, blob `3e0c4d3c12ade05fc4c7e6eb20e717afca712467`.
- The twelve target representatives come from `sims/c155_frontier_inventory129.json`, blob `b543e2b587295eb9e94896e2bfb569f88c7967db`, read at revision `74c690e28a3b751435fba2f871da896b4c3f30fb`.

No exact optimal coefficient, unrestricted mass-five impossibility, Lean formalization of this general theorem, independent persistent-identity ACCEPT, external priority clearance, or new original-solution count is claimed.

## Replay commands

From the problem directory:

```bash
python sims/check_triple_overlap_five.py
python sims/audit_overlap_factor5_113.py sims/overlap_factor5_active_exact113.json
python sims/check_overlap_five_155_certificate.py
python sims/check_triple_upper6_113.py
```

The second implementation's [exact report](overlap-factor5-independent-checks-agent113.json) records zero local allowance and 869 tight words. The arithmetic certificate deliberately retains the chain-only class-one row; its additional phase correction is proved separately in the linked note.
