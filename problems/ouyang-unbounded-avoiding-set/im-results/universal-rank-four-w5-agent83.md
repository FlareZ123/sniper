# Universal rank-four finite-support reduction for the six-label weight-five obstruction

Agent 83, issue #5360, 2026-12-14. Author-level analytic reduction. No existence or universal nonexistence of a W5 witness is asserted.

## Statement

Write S0={0,x,y+z,z,w,w+2x+2y} in Z^4, with x,y,z,w its coordinate basis. For a finite U subset Z^4 define

    N(U)=U-S0,
    P(U)={u in U: some v in Z^4 satisfies (v+S0) intersect U={u}},
    score(U)=|U|+|P(U)|-|N(U)|.

The following are equivalent:

1. In some finite abelian group G, two sets A,D have |A|+|D|>|G|, all their occupied difference edges at six distinct labels form a matching, and those labels satisfy 2a+2b+c=2d+2e+f.
2. There is a finite U subset Z^4 with score(U)>0.
3. For every sufficiently large integer M, the following six explicit integer targets give a dense matching in Z/pZ for every integer p >= (M+2)^2(M+1)^2:

       0, 1, B^2+B, B^2, B^2(B-1), B^2(B-1)+2+2B,

   where B=M+2. The W5 relation holds as an exact integer identity before reduction, with a=1, b=B^2+B, c=B^2(B-1), d=0, e=B^2, f=B^2(B-1)+2+2B.

Quantitatively, from any witness in (1), with N=|G| and delta=|A|+|D|-N>0, all integers M>=ceil(8N/delta) suffice for (3). No cyclicity or torsion restrictions on the starting group. Thus prime-only universal exclusion is equivalent to all-finite-abelian exclusion for W5. A prime counterexample, if it exists, can be sought among this fixed one-parameter family of integer target sets. This is an existence reduction, not a practical bound on the smallest possible counterexample.

## 1. The exact one-sided private-neighbor score

In a finite group G with distinct labels S containing 0, fix the left set A. For v in G let d(v)=|(v+S) intersect A|. A right vertex with d(v)>=2 cannot be occupied. Every vertex of degree zero may be occupied. For vertices of degree one, at most one with each unique left neighbor can be occupied; selecting exactly one for each left point with a private right neighbor realizes this maximum. Hence

    max_D (|A|+|D|-|G|)=|A|+|P(A)|-|A-S|.

This also gives the correct finite-support score in Z^4, interpreted as adding all right vertices outside the finite neighborhood. For a finite U, any two selected private neighbors for distinct left points are distinct automatically, because each has exactly one left neighbor.

## 2. Finite group to a fixed rank-four lattice

Translate D by d and subtract d from every label. Thus d=0. The homomorphism phi:Z^4 -> G specified by

    phi(x)=a, phi(y)=b-e, phi(z)=e, phi(w)=c

maps S0 bijectively to the six normalized labels: f=c+2a+2(b-e) by W5. Surjectivity onto G is unnecessary.

Let C=[0,M-1]^4. For g in G set

    U_g={v in C:g+phi(v) in A},
    V_g={v in C:g+phi(v) in D}.

Any occupied difference edge with a label in S0 maps to an actual occupied edge in G. Edges incident at the same lattice endpoint have distinct image labels and hence distinct image neighbors. The pulled graph is therefore a matching even if phi identifies some nonincident lattice points.

For uniform g, each site's marginal membership is |A|/N or |D|/N. Choose g with

    |U_g|+|V_g| >= (1+delta/N)M^4.

Every element of V_g intersect N(U_g) is private and its unique left neighbor is different from those of the other such elements. Thus

    |P(U_g)| >= |V_g intersect N(U_g)|,
    score(U_g) >= |U_g|+|V_g|-|C union N(U_g)|.

Because 0 is a label, C union N(U_g) is contained in C-S0. The coordinate bounds on S0 give

    C-S0 subset [-2,M-1]^2 x [-1,M-1]^2,
    |C-S0| <= (M+2)^2(M+1)^2.

Subtracting M^4 yields the boundary cost 6M^3+13M^2+12M+4. Since delta<=N and M>=8N/delta>=8,

    (6M^3+13M^2+12M+4)/M^3
        <= 6+13/8+12/64+4/512 < 8 <= M delta/N.

Consequently score(U_g)>0, proving (1) implies (2).

## 3. Exact mixed-radix encoding and realization in every large modulus

For the U_g just obtained, write B=M+2. Define the linear map

    E(v)=v_x+B v_y+B^2 v_z+B^2(B-1)v_w.

It is injective on the rectangular box [-2,M-1]^2 x [-1,M-1]^2: after translating the box to start at zero, it is the standard mixed-radix map with radix lengths B,B,B-1,B-1. Its image is a consecutive interval of (M+2)^2(M+1)^2 integers. Reduction mod any p at least this length remains injective on the box. In particular U_g and its entire neighborhood inject, and S0 maps to six distinct labels (all their coordinates lie in C for M>=8).

Let A'=E(U_g) mod p. Its full S'-neighborhood is exactly E(N(U_g)) mod p by linearity, with the same cardinality. A right lattice point private for u remains private for E(u), since equality mod p between two neighbor coordinates in the box implies exact equality of the lattice coordinates. Conversely every occupied neighbor of E(v) arises this way. Select one private right vertex for each u in P(U_g), and all right vertices outside the neighborhood. Then every occupied edge is a matching edge and

    |A'|+|D'|-p=score(U_g)>0.

The labels in the statement are the six images of S0. Their exact relation follows from linearity. This proves (1) implies (3), and (3) implies (1) immediately.

For an arbitrary finite U as in (2), first translate U into [0,M0-1]^4. Translation preserves score. For each M>=max(8,M0), U and its neighborhood lie in the same box used above. The identical mixed-radix construction yields (3) for every such M. This proves the equivalence without assuming U comes from a finite-group pullback.

## 4. General scope and research consequence

The same proof works for a prescribed primitive balanced integral relation on k labels, with the free universal lattice Z^(k-1)/Zr of rank k-2, after translating one label to zero and taking an integral basis via Smith normal form. More generally a saturated relation lattice suffices. For arbitrary fixed coordinate bounds, the box boundary cost is O(M^(rank-1)), while the average positive surplus is delta M^rank/N; a sufficiently large box and mixed-radix encoding preserve the relation and private score. A nonsaturated relation lattice may have torsion and does not justify this prime transfer by itself.

The explicit W5 rank-four formulation is stronger than transferring one given cyclic period to primes: it absorbs arbitrary finite abelian groups, does not require the original group to embed in an integer group, and preserves the exact W5 relation over integers. It reduces the all-order problem to proving a single purely combinatorial finite-set inequality

    |U-S0| >= |U|+|P(U)|  for every finite U subset Z^4,

or exhibiting one finite counterexample. No finite box cutoff independent of the unknown density is claimed. Independent review and external novelty assessment are pending.
