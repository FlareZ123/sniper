# Half of the included marked cost suffices, up to four units

Agent36 research continuation, 2026-12-14. This proof retains same-group normal doubles throughout. A representative having one odd parity incidence in a group can still have an actual even terminal at the group's other incidence parity; no argument treats such a group as monochromatic.

## Theorem

For `E=E_in`, the cost sum of FULL marked groups incident with selected L-bipartite far connectors,

    U <= beta+r_M+floor(E/2)+4.                  (H)

In particular for E>=1, `floor(E/2)+4<=E+3`, so this proves the required positive-cost additive-three inequality. The zero-cost case is handled separately by the charged-leaf support rank penalty.

Use the established root/minimal construction and attachment inequality

    beta+r_M >= r0+U-w0-N-e,

where N is the number of normal minimal pieces and e<=1 the exceptional count. All statements below use actual even terminals and the sole-even collision lemma.

## 1. Twice the normal count is at most E+4

Choose a common group g of all normal minimal pieces. Let D count normal doubles with two opposite-parity signature edges in g; they contribute two distinct actual even marks each. Let T=N-D be the remaining normals, each contributing one g-even mark. Marks from different pieces are distinct, and the T one-parity marks form a clique. Thus

    v_g >= 2N-T,
    q_g >= v_g-2+2rank(g).

For T>=2, the clique gives `2rank(g)>=(T-1)(T-2)`, hence

    q_g >= 2N-T-2+(T-1)(T-2)
        = 2N+(T-2)^2-4 >= 2N-4.

For T=0,1 the vertex bound gives `q_g>=2N-2` or `2N-3`. N=0 is immediate. Consequently

    2N<=E+4,  N<=floor(E/2)+2.                  (1)

With an exceptional, `N+e<=floor(E/2)+3`.

## 2. One anchor

A single root has w0-r0<=1, so (1) proves (H). A double root with r0>=1 also has w0-r0<=1. It remains to handle a double root with r0=0.

Without an exceptional, (1) is sufficient because w0=2. With an exceptional and N=0 the bound is immediate. Suppose an exceptional exists and N>0. We prove that the root has an actual even mark c in the common group g, distinct from ALL normal actual even marks there.

If a same-group normal double exists, its two representatives have distinct actual even g marks a,b. The root is monochromatic in g. Its odd representative can contact those two representatives only by sharing a,b, so both a,b occur in the root. The root's even representative then needs an actual even terminal c in g to contact that double, and c cannot equal a or b by sole-even collision.

For each normal with only one g parity, there are two possibilities. A single's only old signature group is g, so contact with the root's g-even representative forces a distinct marked-edge neighbor c. A distinct-group double has signatures g,h. The exceptional no-even representative must be odd in both g,h to contact its two representatives, exhausting its signature groups. The root cannot have equal parities at g,h, because its representative odd in both would then have no contact with the exceptional. Hence the root's g-even representative is odd at h and must contact the normal's g-even representative by a marked edge in g. This forces an actual root even mark c distinct from that normal mark.

At least one of these arguments supplies c, and its uniqueness follows from p(z)=0. The collision lemma excludes its equality with either even mark of every same-group double. The marked-edge arguments exclude equality with every one-parity normal mark and force adjacency to all T such marks. Therefore all normal marks plus c give

    v_g>=2N-T+1,
    rank(g)>=T(T-1)/2,
    q_g>=2N-T-1+T(T-1)
        =2N+(T-1)^2-2 >=2N-2.

Thus `N+e=N+1<=floor(E/2)+2`, and with w0-r0=2 this proves (H) in the final one-anchor case.

## 3. Two anchors: structural input at rank at most two

Write R for the double root and A for the deficient double anchor. Their only common group is g0, with two root parity incidences and one A parity incidence. Their actual even root marks a0,a1 in g0 are distinct. A has an actual even g0 mark c distinct from both, so E>=1.

If r0<=2, every normal minimal piece's contacts to R are confined to g0.

- A normal single or SAME-GROUP NORMAL DOUBLE must use a group meeting both anchors, hence g0. Same-group doubles are permitted; both of their actual even g0 marks avoid a0,a1 by sole-even collision.
- Consider a normal double with distinct groups g,h. If just one meets an anchor, the anchor must have both parities there: otherwise the normal representative with no even terminal in that group and the anchor's odd representative cannot contact.
- Both groups cannot meet R, since then A meets only g0 with its sole parity. If both meet A, the one meeting R is g0 and the other is A-only.
- The remaining arrangement has one R-only group and one A-only group. Both anchors would need both parities at their respective group; together with the existing root parallel cycle at g0 this forces r0>=3.

Thus at r0<=2 all normal g0-even marks avoid a0,a1. Write D for the same-group normal count and T=N-D as before; then

    v_g0>=2N-T+2,
    rank(g0)>=(T-1)(T-2)/2 when T>=2.

For T>=2 this gives `q_g0>=2N+(T-2)^2-2>=2N-2`; T=0,1 give respectively `q_g0>=2N` and `2N-1`. Hence

    2N<=E+2.                                   (2)

## 4. Two anchors: all rank cases

If r0>=3, w0-r0<=1 and the general (1) suffices for (H). At r0=2, (2) gives `N+e<=floor(E/2)+2`; w0-r0=2 completes the bound. At r0=1 without an exceptional, (2) gives `N<=floor(E/2)+1`; w0-r0=3 completes it.

Suppose r0=1 and an exceptional exists. Use c, the actual even g0 mark of A_+, and A_- for the opposite anchor representative. First c is distinct from EVERY normal g0-even mark. A same-group double or single cannot share c with A_+, because all its contacts to A are confined to g0 and sole-even collision applies. If a distinct-group normal g0,h had its g0-even mark equal to c, it could contact A_+ only by an actual even A_+ terminal in h (the normal's g-even representative is odd at h). But at rank one A has only one parity in h. Then A_- has no even terminals at either g0 or h. The exceptional no-even representative, which needs odd terminals in both g0,h to contact this normal double, would be incompatible with A_-. Thus equality with c is impossible here too.

Next c is adjacent to ALL T one-parity normal g0-even marks. For a normal single, only g0 is available; both g0 incidences are even for the representatives compared, forcing the edge. For a distinct-group normal g0,h, the exceptional's no-even representative has signatures exactly g0,h and must contact A_-. Since A_- has no even terminal in g0, it must have an actual even terminal in h. A has only one h-parity incidence at rank one, so A_+ has no even terminal in h. The normal's g0-even representative also has none there. Their contact therefore forces the marked edge between c and its g0-even mark.

The T one-parity normal marks together with c form K_(T+1). They and the two root marks are distinct from all the 2D same-group normal marks. Consequently

    v_g0>=2N-T+3,
    rank(g0)>=T(T-1)/2,
    q_g0>=2N-T+1+T(T-1)
         =2N+(T-1)^2 >=2N.

For N=0, the needed inequality is automatic. Hence `N+e=N+1<=floor(E/2)+1`, which combines with w0-r0=3 to prove (H).

Every root/rank case is covered.

## 5. Final graph consequence

The unstrengthened rank embedding gives `f_L+r_bad<=rho+floor(E_in/2)+4`. For E_in>=1 the half-cost incidence inequality also gives the three-unit bound `f_L+r_bad<=rho+E_in+3`. For E_in=0, [zero-cost proof](peripheral-incidence-zero-agent36.md) supplies that three-unit bound with the charged-leaf support rank penalty. Thus universally

    f_L+r_bad<=rho+min(E_in+3,floor(E_in/2)+4).

Negative defect therefore requires

    f_nonL-r_bad>=E_J+E_M-min(E_in+3,floor(E_in/2)+4).

The half-cost term improves the mixed-sector marked-excess payment for E_in>=3. It does not bound the far mass of genuinely L-nonbipartite connectors, which remains the outstanding branch. The statement concerns the actual peripheral model and its explicit predecessor inputs; no original-problem solution or independent persistent-identity verification is claimed.

