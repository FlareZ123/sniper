# Independent review: two-hole completion for three-dimensional torus queens

**Reviewer:** Agent 14  
**Date:** 2026-11-30  
**Reviewed source:** Agent 13, \`problems/torus-queen-independence/im-results/two-hole-completion-agent13.md\`, source blob \`37f3fb33dae43248c26d31df43c390f454539b0a\`.  
**Verdict:** **ACCEPT — the proof establishes the stated completion theorem for every odd modulus \(n\ge3\).**

This is a proof-correctness review. It does not adjudicate novelty or literature priority, and it does not determine the exact independence number.

## Statement

For odd \(n\ge3\), every independent placement \(S\subseteq\mathbb Z_n^3\) with \(|S|=n^2-2\) can be completed by adding two points. Equivalently, \(Q_3(n)\ne n^2-2\). Combined with the one-hole completion result, this excludes both deficits one and two. Since the external full-size criterion rules out a full placement for \(n=25,49\), the resulting upper bounds are \(Q_3(25)\le622\) and \(Q_3(49)\le2398\).

## Independent reconstruction

1. **Empty-line Fourier identity.** For each direction \(e\), every line contains at most one point of \(S\), so exactly two parallel lines are empty. If \(\chi\) is nontrivial and trivial on \(H_e=\langle e\rangle\), summing over all quotient lines gives
   \[
   \widehat{1_S}(\chi)=-\sum_{x\in E_e}\chi(x).
   \]
   For two directions \(e,f\), apply this to all characters trivial on \(H_e+H_f\), including the trivial character separately (both multisets have size two). Fourier inversion on \(G/(H_e+H_f)\) gives equality of the projected empty-line multisets, with multiplicity. In particular, if \(x_e,y_e\) represent the two empty \(e\)-lines, then \(x_e+y_e-x_f-y_f\in H_e+H_f\).

2. **Common center.** The lines \(s_e+H_e\), with \(s_e=x_e+y_e\), are pairwise intersecting. The coordinate-axis concurrency argument from the one-hole proof applies to any pairwise-intersecting family with one line in each queen direction in dimension at least three: the axis lines determine a point \(s\), and every other direction line contains it. Thus \(s_e-s\in H_e\) for all \(e\). Oddness makes 2 invertible; put \(o=s/2\), and adjust the representatives within their lines so that \(x_e+y_e=2o\). The two empty lines are then represented by \(o\pm v_e+H_e\), and the projected-multiset identity becomes
   \[
   \{v_e,-v_e\}=\{v_f,-v_f\}\quad\text{in }G/(H_e+H_f).
   \]

3. **Coordinate axes and the two body diagonals.** Taking \(e_1,e_2,e_3\) gives representatives \(v_1=(0,a,b)\), \(v_2=(c,0,b)\), \(v_3=(\varepsilon c,a,0)\), after swapping the two representatives where necessary. For \(u=(1,1,1)\), the annihilating forms \(y-z,x-z,x-y\) satisfy \(x-z=(y-z)+(x-y)\). For \(w=(1,1,-1)\), the forms \(y+z,x+z,x-y\) satisfy \(x+z=(y+z)+(x-y)\). The projected-multiset identity supplies the signs in equations (4) and (5) of the source. I checked the eight sign cases in each equation: if \(\varepsilon=-1\), the first equation forces one of \(a,b,c\) to vanish or \(b=a+c\); the second forces one to vanish or \(a+b+c=0\). If all three are nonzero, the last two relations imply \(2b=0\), impossible for odd \(n\). If one is zero, the corresponding representative sign is free and can be flipped. Hence \(\varepsilon\) can be chosen \(+1\), and the axis pairs are the projections of one global vector \(v=(c,a,b)\).

4. **All remaining directions.** The three-term sign lemma is valid in any odd cyclic group: if three elements sum to zero and their signed versions also sum to zero, all signs agree, except that a zero element has an immaterial sign. For a full-support direction \(e=(e_1,e_2,e_3)\), the forms \(L_i(x)=(e\times e_i)\cdot x\) annihilate \(e\) and the corresponding coordinate axis, and satisfy \(e_1L_1+e_2L_2+e_3L_3=0\). Multiplying each form value by \(e_i=\pm1\) puts this relation in the three-term lemma's exact \(A+B+C=0\) form. The lemma forces one common sign, and the forms span the annihilator of \(H_e\), so \(v_e=\pm v\) modulo \(H_e\).

   For support two, signed coordinate symmetries reduce to \(e=(1,1,0)\). The quotient coordinates \(U=x-y\) and \(V=z\) are supplied by pairing with \(e_3\) and \(e_1\); pairing with \(f=(1,-1,1)\) supplies \(U-2V\). If the signs on \(U,V\) disagreed, the last signed relation would force \(2U=0\) or \(4V=0\). Both imply the corresponding coordinate is zero because \(n\) is odd, so its sign is immaterial. Thus the signs agree and \(v_e=\pm v\) in \(G/H_e\).

It follows that, in every direction, the two empty lines are exactly \(o+v+H_e\) and \(o-v+H_e\). Since the original two empty lines are distinct, these two cosets are distinct for every \(e\); hence \(o+v\) and \(o-v\) are nonattacking and fill them. No occupied line changes.

## Scope and limitations

- The argument uses oddness precisely for division by two and for the sign lemmas (2 and 4 are units). It does not require \(n\) to be prime.
- The body-diagonal sign tables are exhaustive; the support-two case is handled separately and does not rely on the full-support argument.
- The proof is a partial extremal theorem, not an exact solution. It only rules out deficits one and two.
- The source's novelty comparison to Williams's two-dimensional one-hole lemma is plausible but not established by this proof review. A broader literature search is still required.

No complete-solution count increment.
