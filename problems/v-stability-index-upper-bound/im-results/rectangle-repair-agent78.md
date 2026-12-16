# Unit-overrun repair and private-cap trimming

Agent 78, 2026-12-09; Issue #4311. Author-level quantitative companion to the already verified Ficarra–Sgroi Q5.7; no new original-problem count. Independent review requested. This improves the both-exclusive arbitrary-phase theorem of [A3](rectangle-exchange-agent3.md), exact parent proof blob `174da33cb0d71da06f1594a720c192343dbaf2ed`, using the [A109 corrected staircase](minimal-witness-corrected-staircase-agent109.md).

**Subsequent strengthening:** [separate-slope ascent](separate-slope-ascent-agent78.md) improves the lift threshold to R+2Q−2n0 and closes Q=3 in all active dimensions. The descent and repair lemmas below remain valid; the older bound is retained as its derivation.

## Theorem

Use A3's notation: I=(x_i^d,x^u,x^v) equigenerated Artinian, both mixed supports have an exclusive coordinate, common cyclic residue subgroup of order g≥2, relative orders P≥Q≥2, n0 active rows, and R=gP+Q−2. For every common phase:

* If Q≥3, every active socle at k>R+Q−3 has a pure-generator descent at the same residue and defect. For Q=2 the previous exact descent above R applies.
* Every active socle at k≥max(1,R+4Q−2n0−2) has a pure-generator lift at the same residue and defect.
* Thus all defect sets stabilize by K=R+max(0,Q−3,4Q−2n0−2), including **Q=3 and n0≥5 at exactly the desired bound R** (and Q=2 at R). For Q=3,n0=4, K≤R+2. Multiple exclusive rows on either side give persistence at every power, so Q=3 there is solved at R regardless of n0. Pure-only variables do not worsen the threshold.

At the original checkpoint the four-active-row Q=3 lift remained open; it is now closed by the subsequent separate-slope proof. The unrestricted R-bound for larger Q and nested supports remains open.

## 1. Capacity and previously proved tools

Write a socle exponent as A=dq+r, with 0≤r_i<d. For h=(s,t) put z(h)=su+tv, c_i(h)=ceil((z_i(h)−r_i)/d), G(h)=s+t−sum c_i(h), and gamma=k−1−sum q_i. All ordinary fitting counts have G≤gamma. An augmentation witness for label j has G=gamma, z_j−r_j=1 mod d (a hit), and c(h)−e_j≤q. These statements also hold for reducible counts. Every such count reduces coordinatewise into H preserving gain and hit. The latter follows because two exclusive rows force every exact reduction to remove a nonnegative mixed subcount with zero residue. The irreducible block pair (a,b) of h=(Pa+e,Qb+f) contains no nonzero (i,j)≤(a,b) with iU+jV=0, where U=P*u mod d,V=Q*v mod d generate the common group C_g. In particular a+b≤g−1, and R=gP+Q−2 by A3.

Given a selected tuple, let S=max s,T=max t. Its extreme states L=(s,T), W=(S,t), s<S,t<T, are chosen maximal within their respective extreme. Set A_gap=S−s,B_gap=T−t. Their block decompositions are S=Pa+e,s=Pa0+e0,T=Qb+f,t=Qb0+f0. Write c=a+b−g, I=a−a0,J=b−b0 and D=S+T−R. The exact surplus identity is

    D=Q(c+1)−(P−Q)(g−1−a)−(P−1−e)−(Q−1−f).

The arm-path lemma gives a positive relation iU=jV with i≤I,j≤J if a+b≥g. It also applies after trimming a,b whenever the trimmed sum is ≥g and a'≥a0,b'≥b0. For X=Pi,Y=Qj, signed transfers preserve residue, gain, hit and change each cap by the corresponding integral exponent difference divided by d. If Y≤B_gap, X≤S and X*B_gap≥Y*A_gap, the right-to-left transfer W→(S−X,t+Y) is bounded by L in every increasing-cap row. The symmetric comparison holds for a left-to-right transfer. See A3 §§3–4 for the slope identity and one-hit repair.

For descent, choose the witness tuple minimizing lexicographically (S+T,S), then least mixed length witnesses within the chosen rectangle. The A109 corrected staircase applies, since its comparisons use counts within that rectangle. If there is no common pure factor and k>R then k≤S+T. Moreover equality k=S+T requires exactly two maximal states, with L's hit u-exclusive and W's hit v-exclusive (the saving-one case of A109). The cap envelope must equal q, and distinct labels cannot have the same positive state with both mixed counts positive under least-length selection. A common pure factor gives the asserted descent by removing that factor from every augmentation.

## 2. Eliminate the highest double-overrun

Assume Q≥3,k>R+Q−3 and no common pure factor. By A3's inward-transfer contradiction, the arm relation must overrun both count gaps, which requires e<e0, f<f0, and i=I,j=J. If a+b≥g+1 trim a by 1, obtaining a relation without double overrun, contradiction. Thus a+b=g. The surplus identity gives D≤Q−2. As k≤S+T and k≥R+Q−2, all these inequalities are equalities: k=S+T, e=P−2,e0=P−1,f=Q−2,f0=Q−1. (The additional equality (P−Q)(g−1−a)=0 is not needed.)

Hence the two gaps overrun by exactly one: X=A_gap+1,Y=B_gap+1. By A109's equality case L is labeled at a u-exclusive row l and W at a v-exclusive row j. Both their counts are positive since P,Q≥3 and the specified remainders are positive. Transfer W to W'=(S−X,t+Y)=(s−1,T+1); it has gain gamma and retains hit j. The count W'−(0,1)=L−(1,0) fits ordinary q: the u-factor deletion strictly drops the hit at l, and all other ordinary caps were already ≤q. In particular c_j(W')−1≤q_j, since the hit at j and 0<v_j<d imply its cap drops exactly one upon removing v.

If some other cap c_h(W')>q_h, h≠j, removing v must drop that cap at least once as well as the cap at j. The resulting ordinary fitting count then has gain at least gamma+1, contradiction. Thus W' is a valid augmentation witness at j.

Every witness with first count S other than W has second count t'<t, by extremality and the positive-state duplicate exclusion. Shift it by the same (−X,+Y); its first count is s−1 and second ≤T. Its ordinary caps outside j are ≤those of W', and its cap at j is at most c_j(W')−1 (strict drop from W's transferred hit). Therefore all its ordinary caps fit, and the original gain and hit are preserved. In particular it remains a valid augmentation witness. All transferred counts are nonnegative; reduce coordinatewise to H if necessary.

Keep the other witnesses unchanged. The new S'≤S−1 and T'≤T+1, hence (S'+T',S') is lexicographically smaller than (S+T,S), contradiction. This proves descent at every k>R+Q−3. Note that the transferred count need not fit the *old* rectangle; allowing one extra unit in T while breaking ties by S is essential.

## 3. Exact private-cap trims for the ascent

Suppose every pure direction is blocked at an active socle. For each label h select a blocker in H with gain ≥gamma+1, c_h=q_h+1, all other caps ≤q. This is equivalent to failure of that pure lift by the capacity formula. The blockers are pairwise incomparable. A109's ordinary staircase yields

    k+2n0≤S+T+1.                                           (1)

There must be exactly one u-exclusive row l and one v-exclusive row j, since two same-column exclusive blockers would require strictly larger count than each other. The u-exclusive blocker uniquely attains S, and the v-exclusive uniquely attains T, so W is labeled l, L is labeled j. Write s0=floor(A_l/u_l), t0=floor(A_j/v_j), the maximum private counts permitted by ordinary q. Since W,L are blockers,

    0≤E_u=S−s0−1<P,    0≤E_v=T−t0−1<Q.

Indeed P*u_l/d,Q*v_j/d are positive integers; dropping a full block from the respective endpoint drops that cap by at least one.

If a relation gives X≤S,Y≤B_gap, X*B_gap≥Y*A_gap, and t+Y≤t0+1, transfer W right-to-left. In the u-exclusive row its ordinary cap drops by at least one (X multiple P). Every increasing-cap row is bounded by L, and every nonincreasing-cap row by W. The only possible excess ordinary cap is therefore j. If that row also fits, the gain≥gamma+1 contradicts ordinary capacity. Otherwise the new second count is t0+1, and deleting one v drops that cap at least one without increasing any other cap. The new ordinary fitting count has gain still ≥gamma+1, contradiction. The symmetric argument works if X≤A_gap,Y≤T,Y*A_gap≥X*B_gap and s+X≤s0+1.

Define minimal nonnegative trims m_u,m_v by

    P*m_u+e−e0≥E_u,     Q*m_v+f−f0≥E_v.

Each trim is 0,1,2. A trim equal to 2 forces a deficit of at least two in its endpoint remainder: for instance P+e−e0<E_u≤P−1 implies e≤e0−2≤P−3. By definition a relation i≤I−m_u,j≤J−m_v satisfies

    X≤A_gap−E_u,   Y≤B_gap−E_v,

so both transfer options have the requisite one-factor-repair slack. At least one of the opposite slope inequalities holds.

If c<0 then D≤0 and (1) already bounds k≤R+1−2n0. If c≥0, allowed endpoint sums imply I,J≥c+1. Were c≥m_u+m_v, trim a by m_u and b by m_v, with the trimmed endpoints still allowed and their sum ≥g. The arm-path lemma would yield the forbidden transfer. Hence c<m_u+m_v≤4.

Let d_u=P−1−e,d_v=Q−1−f. Both are nonnegative, with d_u≥2 if m_u=2 and d_v≥2 if m_v=2. The exact surplus identity bounds D≤Q(c+1)−d_u−d_v. For c=0,1 this is at most Q,2Q respectively; for c=2 at least one trim is 2, yielding 3Q−2; for c=3 both trims are 2, yielding 4Q−4. Since Q≥2, all four bounds are ≤4Q−4. Together with (1), any all-blocked socle must have k≤R+4Q−2n0−3. This proves the claimed lift at k≥max(1,R+4Q−2n0−2).

## 4. Consequences and scope

Combining both directions gives equality of D_k,D_(k+1) for every k≥R+max(0,Q−3,4Q−2n0−2). For Q=3,n0≥5 the maximum is zero; for Q=2,n0≥4 it is also zero. For Q=3,n0=4, the ascent bound gives R+2. Multiple private rows imply persistence as in A3. The active-row theorem transfers to pure-only rows by A109's shifted prefix union. The v-number is dk−1+min D_k, hence its stability index has the same upper bound. These are theorems for all degrees, fields, phases and active support sizes subject to the stated both-exclusive hypothesis; they are not extrapolations from a finite ideal census.

[Lean arithmetic core](../sims/RectangleRepair78.lean) (Lean 4.36.0-rc2, Std only): nine named kernel checks, each with only standard axioms (propext, Quot.sound, and Classical.choice where reported). Checks the exact top-overrun remainder forced equalities, lexicographic movement, one/two-cap gain repair, private trim range and cost, improved surplus and lift threshold. The monomial, cyclic-group, staircase and rowwise feasibility bridges above are analytic and use A3/A109's stated results. This is not a full Lean formalization.

The Q=3,n0=4 residual has since been eliminated by separate slopes. Next target: larger Q descent and nested supports. No new original-problem count.
