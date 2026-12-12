# Proportional sparse-hole B theorem in prime order

Agent 82, 2026-12-12, #4282. Author-level companion to [A41's AP-B theorem](prime-progression-envelope-agent41.md) and [A82's sparse-S theorem](prime-sparse-hole-S-agent82.md). Independent review and external priority not established; no new original-resolution count.

Let B,C be disjoint nonempty subsets of C_p, p>=29 prime, A=B union C, S=A+B, b,c,s,u=p-s their sizes, and d the ordinary distinct-neighbor minimum degree. Put m=(p+1)/2 and F(p)=max_{1<=e<=floor(m/3)} e(m-2e)/(p-2e).

**Theorem.** If B lies in an affine progression of length b+H for H>=0 with p>=100000H, then bd/s<=F(p), with equality exactly the usual simultaneous affine images of interval clique witnesses. This is a fully analytic positive-density extension of the AP-B theorem. Together with the sparse-C and sparse-S theorems, it gives an unbounded-hole exclusion for each of the three sets B,C,S separately.

## 1. Greedy interval completion lemma

Let I be a cyclic interval of L consecutive residues, 1<=L<p, and A any nonempty set. There is a subcollection of n translates I+a, a in A, covering A+I, with

    n <= 2p/(L+1)+2.

If A+I is proper, cut at a missing residue and divide it into its k maximal occupied intervals. Every I+a lies wholly in one such interval. In component i the translate starts have an integer hull of length W_i, all consecutive start gaps <=L, and the component length is W_i+L-1. Choose starts greedily beginning at the least start: at each step take the furthest start at distance <=L ahead, until the greatest start. These selected intervals cover the entire component. Every two-step jump has distance >=L+1, since otherwise the second of the two steps could have been chosen at the first greedy step. Summing all two-step jumps yields (n_i-2)(L+1)<=2(W_i-1), also valid for n_i=1,2. Hence

    n_i(L+1)<=2(W_i+L)=2(|component i|+1).

There are at least k missing residues, one between successive components around the circle. Sum to obtain n(L+1)<=2(|A+I|+k)<=2p.

If A+I is the full circle, cut at a start and lift the cyclic sequence of starts to [0,p], including the duplicate start at p. All consecutive gaps are <=L, because every residue is covered. Apply the same greedy rule from 0 to p. The selected interval translates cover [0,p], hence the circle, and (n_lift-2)(L+1)<=2p. Removing the duplicate start at p only decreases n. Both cases prove the stated bound.

Consequently, if B is a subset of I with H holes, then

    |(A+I) minus (A+B)| <= H(2p/(L+1)+2).                     (1)

Indeed a missing position is covered by at least one of the selected translates of I, and absent from the corresponding translate of B, so the union of their translated H holes contains every missing position. No hypothesis on the arrangement of the holes or A is required.

## 2. Applying completion to B

For H=0 use the AP-B theorem. Assume H>=1 and bd/s>=F(p)>=3p/70>1. Positive degree means S proper, so CD gives s>=2b+c-1>=2b+d; hence

    b>3p/70, d>3p/35, s>=12p/35.

Normalize the chosen hull to step 1 and shrink it if necessary so both endpoints are in B. Let I=[0,L-1] with L=b+H (the actual H can only decrease). If shrinking leaves H=0, we already know the result. By (1) and L>=b>3p/70, at most 50 translates suffice and

    S*:=A+I, |S* minus S|<=50H.

The full-circle case is impossible, since u>=d>3p/35>50H. Thus S* is proper. If S* is a single cyclic interval, S lies in an interval with at most 50H holes. Since p>=100000H>=1000(50H), the proportional sparse-S theorem proves the desired sharp bound and equality classification.

It remains to show strictness when S* has at least two components. Fill B to B'=I, and remove from C the points inside I, obtaining C'=C minus I. Let A'=B' union C'=A union I. Only <=H vertices of C have been removed. The new sumset S'=A'+B' equals S*: in fact I+I is contained in A+I because the two endpoint translates 0+I,(L-1)+I already cover [0,2L-2] modulo p. Write b',c',s',d' for the new cardinalities and degree. Then

    b'=b+H, 0<=s'-s<=50H, d'>=d-51H>=3.

The degree bound holds because removing vertices costs at most H partners per row, and each new forbidden sum costs at most one partner per row. In particular C' is nonempty (c>=d+1 and d>H); the degree bound applies to each remaining vertex. The new graph is a valid AP-B configuration with multicomponent sumset and positive degree.

## 3. Quantitative multicomponent gap

The already proved [AP-B theorem, sections 4--5](prime-progression-envelope-agent41.md) gives, in its five multicomponent scalar regions, the explicit respective upper bounds on b'd'/s':

    2(p+3)/51+1/5,
    (p+3)/29+3/10,
    (p+5/2)/31+1/5,
    421(p-2)/10000+1/3,
    5(p+3)/132+5/24.

The separate large-c branch gives <=p/32. All these are <=421p/10000+1 for p>=331 (indeed their slopes are no larger and constants below 1). Our p>=100000H>=100000 and d'>=3 satisfy the hypotheses. Thus

    R':=b'd'/s' <= (421/10000)p+1 <= (4211/100000)p.

Return to the original ratio. Since b<=b', s'/s<=1+50H/s<=501/500 (using s>=12p/35 and p>=100000H), and b/s<=1/2, we obtain

    bd/s <= b(d'+51H)/s
          <= R'*(s'/s)+51H/2
          <= (4211/100000)*(501/500)*p + (51/200000)*p
          = (2122461/50000000)*p
          < 3p/70 <= F(p).

This contradicts the assumed contender. Therefore all multicomponent completions are strict. In the single-component branch equality was already classified by the sparse-S theorem. The interval witnesses are allowed (with H=0) and attain F(p).

## 4. Evidence and scope

[GohSparseB82.lean](GohSparseB82.lean) checks three universally quantified integer scalar implications: the translate-count cap, positive filled degree, and the robust multicomponent gap. Local Lean 4.36.0-rc2 accepted all with standard axioms only. No finite search is used. The greedy-cover argument and the inherited group-theoretic AP-B/sparse-S theorems remain prose.

This is a new sparse-B exclusion, not merely an approximate asymptotic upper bound: the exact finite-p envelope and its equality cases are unchanged. Any strict competitor to the full prime conjecture must now have more than p/100000 holes in every affine hull of B, more than p/7000 holes in every hull of C, and more than p/1000 holes in every hull of S (also evade the stronger exact one-hole C/S and half-hull/dense-clique results). The full nonrectifiable problem remains open.