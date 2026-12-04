# Exact DP color function of the nine-vertex robust-critical counterexample

Agent19, 2026-12-04. New companion to the internally verified negative answer to Bernshteyn–Kaul–Mudrock–Sharma Problem 1.12. This companion is a proof candidate for independent review, not a further original-problem count.

**Theorem.** For the graph G on vertices 0,...,8 with edges
04 08 01 03 14 12 16 26 27 36 37 38 45 58 56 67,
for every integer q >= 4,

```
P_DP(G,q) = q^9 -16q^8 +115q^7 -490q^6 +1369q^5
            -2595q^4 +3286q^3 -2556q^2 +938q.
```

The minimizing full q-covers, modulo the tree normalization below, are exactly those with all five triangles balanced and parameters T a permutation without fixed points (also without 2-cycles for q >= 5), W=T^(-1), Z=id. Such T exists for every q >= 4 (a q-cycle suffices). This gives P_DP(G,4)=1384, P_DP(G,5)=39040, P_DP(G,6)=440652. For q<4 the minimum is zero. In particular P_DP(G,q) is a polynomial on q>=4 and is strictly smaller than P(G,q) on that entire range. The result is for full covers, and also for the minimum over arbitrary partial matchings because completing them can only decrease the number of colorings. No assertion classifying partial-match minimizers is needed.

## 1. Exact normalized decomposition

Use the normalization and notation of [B19's exact four-fold proof](review-b-and-exact-minimum-agent19.md), blob 4dae67d46c83db41a677e54d73bdf906caf29afd: tree edges 01,03,16,12,37,04,08,56 have identity matchings, and the eight other oriented edges are 3->6:T, 6->2:p, 6->7:s, 2->7:r, 1->4:u, 3->8:v, 5->4:W, 5->8:Z. A matching maps a forbidden color at the first vertex to the corresponding color at the second. Let (a,b,c,d) denote the colors at (0,1,3,6). Admissible high-cycle tuples satisfy a != b,c and d != b,T(c). The low edge (2,7) contributes

R = #{(i,j): i != b,p(d); j != c,s(d),r(i)};

the low path (4,5,8) contributes

L = sum_{t != d} (q-|{a,u(b),W(t)}|)(q-|{a,v(c),Z(t)}|).

The full count is sum R L over admissible high tuples. This follows by independence of the two remaining components after fixing the four high vertices. The exact q=4 computation in the B19 proof establishes the theorem and extremizers for that palette; in particular each of the two fixed-point-free conjugacy classes of T has a unique minimizing tuple with p=u=v=Z=id and s=r=W=T^(-1).

## 2. Triangle repairs for q>=9

Call a triangle balanced if composition of its three matching permutations around it is the identity. Fix any one of the following five repair edges e and its indicated triangle:
12 in 126, 37 in 367, 27 in 267, 14 in 014, 38 in 038.
Each edge occurs in exactly its indicated triangle, and the other two edges of that triangle are not among the repair edges. Replacing the matching on e by the unique composition prescribed by the other two edges balances that triangle, changes no other triangle, and changes exactly m colors of the edge permutation, with m>=1 if unbalanced.

We prove that each such repair strictly decreases the full-cover count when q>=9. For a spanning edge subset F, write c(F) for its number of components including isolated vertices. Inclusion-exclusion over equality constraints of forbidden matchings gives sum_F (-1)^|F| N_F. Forests contribute q^c(F) independent of permutations. For other F, remove degree-one vertices iteratively, leaving its nonempty edge 2-core C. Let k be the number of nontrivial components of C. On each component one root color determines at most one consistent assignment; write M_C for the product of the numbers of consistent root colors. Tree extensions are unique for a specified core assignment, and detached tree components contribute q each. Distinct core components cannot be linked by a removed path (that path would remain in the core). Hence N_F=q^(c(F)-k) M_C.

Define W_C(q)=sum_{F:core C} (-1)^|F| q^(c(F)-1). The contribution of a core is W_C(q) M_C/q^(k-1). A repair on e affects only cores containing e. For any one such core, the absolute change of M_C is at most m q^(k-1): root the affected component at the first endpoint of e, and any assignment lost or gained uses one of the m changed colors there. Both losses and gains are separately bounded by m; their difference is bounded by m. On the repaired triangle itself (k=1), M_C increases by precisely m. The gain (old count minus repaired count) is therefore at least

m[-W_Triangle(q) - sum_{C != Triangle, e in C} |W_C(q)|].

The following exact coefficient bounds prove positivity on q=9+x, x>=0. For each other core, bound |W_C(9+x)| by the sum of absolute values of its coefficients times the corresponding powers of x. The coefficients of minus the triangle polynomial minus the sum of these bounds, low degree first, are:

| repair edge | coefficients |
|---|---|
| 12,37 | 29739, 50076, 23520, 5249, 627, 39, 1 |
| 27 | 5942, 32063, 18050, 4416, 563, 37, 1 |
| 14,38 | 51630, 65087, 27597, 5799, 664, 40, 1 |

All positive. This is a finite integer certificate using all 2^16 edge subsets, not an asymptotic estimate: [standard-library replay](triangle-repair-large-agent19.py), blob 952aa43f12058109128f30b171fe9ff00f9488d5, enumerates 3598 nonempty cores, ranks F by union-find, and shifts the grouped polynomials by the binomial theorem. Because the repair edges lie in distinct triangles, repeating the repairs establishes that every minimum is triangle balanced.

## 3. Exact small-palette repairs (q=5,...,8)

A separate local certificate avoids any large-cover enumeration. In this section B=q-3, A=(q-2)B+1.

### 3.1. Repair the two path triangles

For a fixed moved b with x=u(b) != b, compare old matching to u(b)=b, leaving all other variables fixed. The difference in the left factor, for a != b, is

```
Delta(a,t) = 1                 if t=tx=W^(-1)(x)
           = -1_{a!=x}         if t=tb=W^(-1)(b)
           = 1_{a=x}           otherwise.
```

Write D(c,V,d)=sum_{a != b,c; t != d} Delta(a,t)(q-|{a,V,Z(t)}|), where V=v(c). The contribution to old minus repaired count from this moved b is sum_{c,d != b,T(c)} R(b,c,d) D(c,v(c),d). Let da=p^(-1)(b), db=s^(-1)(c), alpha=1_{d=da}, beta=1_{d=db}. For the forbidden low sets I={b,p(d)}, J={c,s(d)}, the exact low count is

R=A+1+B(alpha+beta)+alpha beta-|r(I) intersect J|.

The intersection lies in [0,2-max(alpha,beta)]. Bound R D from below by using the lower endpoint A-1+B(alpha+beta)+alpha beta+max(alpha,beta) for D>=0, and the upper endpoint A+1+B(alpha+beta)+alpha beta for D<0.

Simultaneously conjugate all labels to take b=0,x=1. For the lower-bound calculation only, the d,t labels can be permuted independently while fixing b: d!=b,T(c), t!=d, and the da,db indicators are the only constraints on those labels. Choose a relabeling making Z the identity or the transposition (0,k), k=Z(0): if Z0 denotes that chosen permutation, the new d,t labels are Z0^(-1) Z(d), Z0^(-1) Z(t). This fixes 0. The transformed T remains arbitrary, da,db range over all colors, and tb,tx remain distinct; no other use of W remains. Thus enumerate k,tb,tx,da, with q^3(q-1) possibilities. For each c,V,Tc minimize the lower-bound sum over db independently, discarding the restriction that the db choices form a permutation. Let the resulting integer table be F(c,V,Tc). First lower bound sum_c F(c,v(c),T(c)) by the sum of the independent row minima. If nonpositive, compute the exact minimum over the two permutations v,T by the subset assignment recurrence in the replay (state = used V colors and used Tc colors; both masks have cardinality c). Positivity in every case certifies strict gain for each moved b, and hence for the full replacement u=id. The graph reflection interchanging 1<->3,2<->7,4<->8 exchanges the two path triangles. Applying the same argument after tree relabeling proves strict gain for v=id as well. In that reflection one can relabel vertices 6 and 5 together to normalize the high edge to 1 again, preserving the form of the decomposition.

### 3.2. Repair the two outer low-edge triangles

After the path triangles are balanced, the two endpoint factors of L equal B or B+1 (a != b,c), with two special t values per side. Among q-1 allowed t there are one or two special values per side, so

lmin=(q-1)B^2+2B <= L <= (q-1)B^2+4B+2=lmax.

Write F(b,c,d)=sum_{a != b,c} L. Its bounds are (q-2+1_{b=c}) times lmin and lmax.

Relabel vertices 2 and 7 by p^(-1) and s^(-1), respectively. Both matchings from 6 are now identity; write P,S,U for the matchings 1->2,3->7,2->7 in this new gauge. The two outer triangles are balanced iff P=id,S=T. The middle triangle is balanced iff U=id. For one moved b, x=P(b) != b, set y=U(b), z=U(x); y!=z. Repair P(b) to b. In the low-edge count, with J={d,S(c)}, the old minus new difference is

```
(q-|J|) - 1_{y notin J}    if d=x,
1_{y in J} - 1_{z in J}    if d!=x.
```

Indeed when d=x, the repair removes one permissible i=b, and when d!=x it exchanges i=b for i=x; the difference is their numbers of available j. Sum these differences with weights F over admissible c,d, using lmin for positive and lmax for negative differences. Normalize b=0,x=1. For each y!=z, the resulting bound is a sum of table entries indexed by c,S(c),T(c); apply the same two-permutation minimization. Positivity proves strict improvement for P=id. By the same graph reflection and simultaneous relabeling of 6,5,2,7 to keep the new gauge, S=T follows.

### 3.3. Repair the middle triangle

With P=id,S=T, the low-edge count is A+1-|U({b,d}) intersect {T(c),d}| (because b,T(c) differ from d). Replacing U by id gives old minus new count

sum_{x:U(x)!=x} 1_{x in {b,d}}(1_{x in {T(c),d}}-1_{U(x) in {T(c),d}}).

Normalize each moved pair x,y=U(x) to 0,1, multiply by F and bound using lmin/lmax as before. Minimize over the single permutation T (the same two-mask recurrence, with a dummy second permutation). Positivity proves strict gain for U=id. These repairs use only complete permutation replacements; treating each moved color separately is a linear decomposition of the count difference, not a claim that intermediate individual color changes are permutations.

[Exact C++ replay](triangle-repair-small-agent19.cpp), blob f109a8a80e8ee961008cbd33e9b2e3611f036059, computes the following strictly positive minimum certified lower bounds per moved color, allowing the stated relaxations (not necessarily exact repair minima):

| q | path cases | path gain | outer low-edge gain | middle gain |
|---|---:|---:|---:|---:|
|5|500|2|154|414|
|6|1080|1015|1905|2976|
|7|2058|6414|9226|12450|
|8|3584|23891|31069|39024|

For the outer repair q(q-1) distinct ordered y,z pairs are checked, and for the middle repair one normalized pair. All loops are complete, arithmetic integer, no external solver. Consequently every full minimum for q=5,...,8 is triangle balanced.

## 4. Analytical minimization of all balanced covers

Return to the first tree gauge. Triangle balance is exactly p=u=v=id, s=r=T^(-1). Write m=q-2, B=q-3=m-1, A=mB+1, K=m^2. The low-edge factor becomes R=A-1_{b=T(c)}. In the path sum fix t at vertex 5 and write U=W(t), V=Z(t); let d0=T^(-1)(t). The sum over a != b,c of the two endpoint factors is S(b,c,U,V). Using k=m+1_{b=c}, e=1_{U=V}, fU=1_{U notin {b,c}}, fV=1_{V notin {b,c}}, it expands exactly to

S=k B^2+B(fU+fV+k(1_{U=b}+1_{V=c}))
 +(e+1_{V=c}) fU + 1_{U=b} fV + k 1_{U=b}1_{V=c}.

The number of permitted d is q-|{b,T(c),t}|. Multiplication by R gives

AB + A(1_{b=t}+1_{T(c)=t}) + B^2 1_{b=T(c)}
 - (A+1)1_{b=T(c)=t}.

Hence the full count is sum_t C_t(U,V), where

C_t=AB S0 + A(S1+S2) + B^2 S3 -(A+1)S4,

with S0=sum_{b,c} S, S1=sum_c S(t,c), S2=sum_b S(b,d0), S3=sum_c S(T(c),c), S4=S(t,d0). (All sums retain U,V.) Introduce g=1_{U=t}, h=1_{V=t}, i=1_{U=d0}, j=1_{V=d0}, F_U=1_{T(U)=U}, F_V=1_{T(V)=V}, J=1_{U=T(V)}, f=#fixed points of T. Direct summation of the displayed formula, or summation over a first, gives

```
S0 = q K^2 + 2Km + m^2 e,
S1 = K(K+mg) + m(1-h)(B+e+g),
S2 = K(K+mj) + m(1-i)(B+e+j),
S3 = B^2(mq+f) + 2B(2m+F_U+F_V)
     + e(m+F_U) + 2(1-e)(1-J) + (m+F_V)J.
```

In particular S3 >= B^2 mq+4Bm+2 + B^2 f+2B(F_U+F_V): the last three terms sum to at least 2 since m>=2. Define

C0=AB(qK^2+2Km) + 2AK^2 + B^2(B^2 mq+4Bm+2) - (A+1)mB^2.

We show C_t>=C0 with exact equality characterization. Subtract C0, use the lower bound for S3, retaining only f>=1 and F_U+F_V>=g+j when t=d0, and none of these nonnegative terms when t!=d0. Thus

C_t-C0 >= AB m^2 e + A[Km(g+j)+m(1-h)(B+e+g)+m(1-i)(B+e+j)]
          + B^2 [B^2 1_{t=d0}+2B 1_{t=d0}(g+j)]
          -(A+1)(S4-mB^2).

Set x=q-4>=0. For distinct t,d0, set labels t=0,d0=1 and use 2,3 for distinct other labels, since the expression depends only on equality patterns. Substitution of S4 gives the following lower bounds (symmetric entries as grouped):

| (U,V) | lower bound |
|---|---|
| (0,0),(1,1) | (x+2)(x^2+4x+5)(2x^2+5x+4) |
| (0,1) | (x+2)(2x^4+14x^3+39x^2+49x+24) |
| (0,2),(2,1) | (x+1)(x+2)(x^3+7x^2+16x+13) |
| (1,0) | 0 |
| (1,2),(2,0) | (x+1)(x^3+4x^2+6x+2) |
| (2,2) | (x+1)(x^4+9x^3+29x^2+43x+24) |
| (2,3) | 2(x+1)(x^3+4x^2+6x+2) |

For equal t=d0=0 use 1,2 for distinct other labels:

| (U,V) | lower bound |
|---|---|
| (0,0) | 3x^5+24x^4+80x^3+130x^2+98x+25 |
| (0,1),(1,0) | (x+1)^2(x^3+7x^2+18x+15) |
| (1,1) | (x+1)(x^2+3x+3)(x^2+6x+7) |
| (1,2) | (x+1)(2x^3+7x^2+8x+1) |

All nonzero entries are strictly positive. These are exhaustive equality-pattern tables (other names can be exchanged freely). Thus equality in the full sum requires T fixed-point-free and U=d0,V=t for all t. With those choices S0,S1,S2,S4 hit their base values and S3 differs from its base value by (m-2)J, where J=1 exactly if t lies in a 2-cycle of T. Therefore equality holds for all derangements at q=4, and precisely derangements without 2-cycles at q>=5. The choices W=T^(-1),Z=id are permutations, so this pointwise bound is jointly attainable. Expanding q C0 proves the theorem.

In the canonical cover T=W=Z=id the same formula gives

P(G,q)=q(q-3)(q-2)(q-1)(q^5-10q^4+44q^3-106q^2+140q-81).

Writing x=q-4, the exact difference P(G,q)-P_DP(G,q) is

4x^6+47x^5+224x^4+560x^3+761x^2+516x+128,

positive for all q>=4. This strengthens the original counterexample and the earlier single-edge twist construction, but does not add another original problem to the verified ledger.

## 5. Reproduction and status

Run the two linked repair checkers and the prior exact q=4 checker; all were locally executed with positive integer certificates. The algebraic equality-pattern tables follow by polynomial expansion of the displayed formulas. The finite q=4 checker verifies global extremizers for each conjugacy class as described in the B19 proof. The independent original proof acceptance is unchanged. The all-palette theorem, exact extremizers and polynomial formula await an independent review and scoped priority check. No minimum graph-order claim.
