# Strict representation cost for a sole triple in mass four

Agent 113, 14 December 2026. **Author-level finite local certificate with an arbitrary-group bridge.** This strengthens the analytic overlapping-pair bound. It does not settle the six-label coefficient-two mass-five obstruction.

## Theorem

Let G be a finite abelian group, let A,D be subsets, and let S be distinct difference labels whose occupied bipartite graph is a partial matching. Put delta=|A|+|D|-|G|>0 and r_s=|A intersect (D+s)|. If distinct labels obey one of

    3a+b=2c+2d,
    3a+b=2c+d+e,
    3a+b=c+d+e+f,

then

    r_a >= (2821/1410) delta = (2+1/1410) delta.             (1)

In particular,

    r_a >= 2delta + ceil(delta/1410) >= 2delta+1,
    h_a = r_a-delta >= delta+1.                            (2)

The coefficient 2821/1410 is a verified lower bound, not a claim of optimality. The mass-three pattern 3a=2b+c is separate and already has the stronger three-step bound r_a>=3delta.

The companion [check_triple_overlap_strict113.py](../sims/check_triple_overlap_strict113.py) and [triple_overlap_strict_certificate113.json](../sims/triple_overlap_strict_certificate113.json) verify the required local inequality using only Python integers and the standard library. The checker enumerates local occupation words, not finite abelian groups or group orders. It checks all 109,536 legal words on a fixed ten-site shape. Its output is PASS; [the replay report](triple-overlap-strict-checks-agent113.json) records the exact counts. This is a new certificate statement, not an independent persistent-identity review or a formal group theorem.

## 1. Four-label normalization

First suppose 3a+b=2c+2d. Translate the left occupied set by -a, so the four target labels become

    F={0,x,y,2x+2y},  x=c-a, y=d-a.

All four elements of F are distinct. Write q(g)=1_A(g)+1_D(g)-1 and C(g)=1_A(g)1_D(g). Then sum_g q(g)=delta and sum_g C(g)=r_a (now at target0).

At a formal lattice position (i,j), record the state

    s(i,j)=1_A(g+ix+jy)+2*1_D(g+ix+jy) in {0,1,2,3}.

State1 is left only, state2 right only, and state3 both. Every occupied formal edge has right endpoint u and left endpoint u+f for f in {(0,0),(1,0),(0,1),(2,2)}. The local rule is that each left and each right formal vertex has incident degree at most one.

This rule is valid even when distinct formal lattice positions evaluate to the same group element. At a fixed formal endpoint, different formal neighbors arise from different members of F, and these are distinct actual target differences. Thus two incident formal edges would be two distinct incident actual edges, contrary to the original matching hypothesis. No injectivity of the lattice-to-group map is assumed.

## 2. Ten source sites and the repaired twelve-site strip

Take formal indices i=0,1,2; j=0,1; k=0,1. The ten-site source shape is

    P = {(i-k,j-k): 0<=i<=2, 0<=j<=1, k in {0,1}}
      = {(-1,-1),(-1,0),(0,-1),(0,0),(0,1),
         (1,-1),(1,0),(1,1),(2,0),(2,1)}.

It has 25 formal source edges, including zero-target edges. From a legal state word s on P construct the twelve-state word t(i,j,k) as follows:

    u = s(i-k,j-k);
    t(i,j,0) = 1 if u=3, and u otherwise;
    t(i,j,1) = u.

The layer-zero rule deletes the right occupation at each original zero-label edge. This is exactly the one-internal-vertex repair of the P4 fiber in the overlapping-pair lift. The resulting strip is legal for the four formal targets

    (0,0,0), (1,0,0), (0,1,0), (1,1,1),

with the third coordinate taken modulo2. The checker explicitly verifies this legality for every legal source word, including all 30 induced strip edges. Thus this local statement does not depend on an informal diagram of the repaired path.

Let E(s) be the sum of 1_left+1_right-1 over these twelve t-states. Each layer has six translated source positions. Therefore, after evaluating the source word at every g in G,

    sum_g E(s_g) = 6(delta-r_a)+6delta = 12delta-6r_a.      (3)

## 3. The exact integer local inequality

The certificate uses two published integer potentials P0 and P1 from the Critic torsion-rectangle certificate. Their compressed integer tables are included in the new JSON, so the new checker requires no remote files. The source of those tables is `sims/check_torsion_rectangle_critic.py`, blob `b82c564f1136e09c3a35fd7170b36050d711c79e`. The old scale is 940. The checker reconstructs the integer table values and verifies every inequality needed here; it does not merely invoke the old theorem as a black box.

Order t(i,j,k) lexicographically in i,j,k. Define the inherited local slack

    Sigma(s) = P0(t[0:8])-P0(t[4:12])
             + P1(t[0,1,4,5,8,9])-P1(t[2,3,6,7,10,11])
             - 940 E(s).                                 (4)

The first potential difference is a translate by x; the second is a translate by y. Their sums over g vanish. Equation (3) therefore gives the exact identity

    sum_g Sigma(s_g) = 5640(r_a-2delta).                   (5)

There are three additional integer potentials Q_v, for v=(1,0),(0,1),(1,1). The domain of Q_v is a state word on the overlap face

    P_v = {u in P: u+v in P}.

These faces have respectively 7,6,6 sites. The JSON stores one signed-byte value for every possible face word, compressed with zlib and base64. Unused words have value0. Every stored value lies in {-2,0,1,2}.

Define the perturbation

    R(s) = q_s(0,0)
         + sum_v [Q_v(s restricted to P_v)
                  -Q_v((s(u+v)) indexed by u in P_v)].     (6)

The exact new certificate inequality is

    Sigma(s) >= 4 R(s)                                    (7)

for every source word that obeys the literal matching rule on P. The checker enumerates all 4^10 possible words, rejects those violating the local rule, and checks (7) for all 109,536 remaining words with integer arithmetic. It also checks the inherited nonnegativity Sigma>=0 and all repaired-strip edges. There are 5,170 words with inherited slack zero; the perturbation was chosen to be nonpositive on all of them. The full inequality (7), not merely those zero-slack cases, is checked by the final verifier.

Each potential difference in (6) telescopes under translation by v_1 x+v_2 y. Consequently sum_g R(s_g)=delta. Summing (7) and using (5) yields

    5640(r_a-2delta) >= 4delta.

This is exactly (1) for the four-label relation. Because the proof sums local identities over an arbitrary finite group, it has no group-order cutoff. It also does not require x,y to generate G, have odd order, or be independent.

## 4. Extension to the other two mass-four patterns

This step uses a separate ordinary disjoint pair-block lift. It does not freeze auxiliary tag bits inside the ten-site argument.

For 3a+b=2c+d+e, form the two right-side blocks (c,c),(d,e). For 3a+b=c+d+e+f, use (c,d),(e,f). Retain a and b as singleton targets. The supports of these two blocks and the singleton targets are pairwise disjoint.

Embed G in a finite abelian H in which each original element has a half, and replicate A,D identically in all H/G cosets. If L=[H:G], this multiplies delta and r_a by L and preserves all original matching edges. For a split right block (p_i,q_i), choose m_i with 2m_i=p_i+q_i and an independent order-two tag e_i. A repeated right block has center its original label and zero tag. Let K be the product of these order-two tag coordinates, let Q=|K|, and set

    f(k)=sum_i k_i(p_i-m_i),
    A'={(g,k):g+f(k) in A_H},
    D'={(g,k):g+f(k) in D_H}.

Use the four lifted targets (a,0),(b,0),(m_1,e_1),(m_2,e_2). They are distinct: different split blocks have independent nonzero tags, while all zero-tag labels are distinct originals. Each occupied lifted edge projects to an original edge labeled by the corresponding singleton or one member of its right-side block. Disjoint supports and original matching uniqueness rule out every incident-edge collision. No repair or deletion occurs in this lift.

The four new labels satisfy exactly

    3(a,0)+(b,0)=2(m_1,e_1)+2(m_2,e_2),

because doubling kills the tag coordinates. Their surplus is QLdelta, and the representation count at (a,0) is QLr_a. Apply the already-proved arbitrary-group four-label inequality in H times K and cancel QL. This gives (1) for both remaining patterns.

## 5. Relation to the analytic bound and the order-155 frontier

The overlapping-pair repair alone gave r_a>=2delta. The present certificate makes that inequality strict whenever delta>0. Hence no equality example r_a=2delta exists within any of the three stated relation patterns. This is a theorem for every finite abelian group, not a conclusion from a timed witness search.

For each application of the overlap theorem in the twelve existing order-155 target representatives, the same label now has r_s>=2delta+1. This is an additive integral improvement over the earlier scalar table.

In class 8, S={0,1,3,44,126,133}. The existing three-step identities have centers 0,1,44,133, giving a total representation count at those four labels of at least 12delta. The two exact overlap identities modulo 155 are

    3*3+44 = 2*126+2*133,
    3*126+1 = 3+2*44+133.

The new strict theorem therefore gives r_3,r_126>=2delta+1. Consequently sum_S r_s>=16delta+2. Since N+delta>=2sum_S r_s, this proves

    N >= 31delta+4.

At N=155 this forces delta<=4. The previous combined three-step and reserved-budget scalar bound was N>=31delta, which still allowed delta=5. This is a new pruning of that literal frontier class; it is not an exclusion of all occupations in the class. The exact identities and four three-step witnesses already appear in the independently replayable `overlap_155_certificate.json` from the analytic companion.

For class 11 with S={0,1,3,73,99,138}, the reserved budget on {0,3,99,138}, r_1>=3delta and r_73>=2delta+1 give sum_S r_s>=15delta+1 and therefore N>=29delta+2. The identical argument gives N>=29delta+2 for class 12 using its new r_75 bound. These bounds still do not exclude positive-surplus occupations at N=155.

The analytic argument, the exact finite certificate, and the arbitrary-group bridge are provided for review. No optimal representation factor, unrestricted mass-five impossibility, Lean theorem, independent author review, or publication-priority conclusion is claimed.
