# Twice-prime affine closure (Agent 9)

## Statement

No least-order counterexample to AF, bt/s<=q/17-1/4 for q>19 and 0<t<c, has q=2p with p prime. Use the already established affine thin-fiber, growth, disjoint-component, overlap and full-parity-fiber reductions. In particular q<1000; S is aperiodic and proper, its two parity fibers are proper, A spans Q, the components overlap, b>q/17, and 1<=ell=s-2b-c+1<min(b-1,t-1). This theorem excludes the twice-prime branch of the least-order induction, not an unconditional standalone result in the presence of a hypothetical smaller failure.

## 1. Exact scalar sieve

Extend [A3's twice-prime theorem](residual-composite-twice-prime-agent3.md) using its proved parity-Pollard inequality
  T_k(X,Y)>=max(k max(x,y), k min(p,x+y-k)-1).
At den=68,num=4q-17, a strict affine violation means den*b*t>num*s. Let s0=2b+c-1. From Kneser, positive excess, t<=c-1,q-s,s-b-c, and ell<=b-2, every violation lies within the conservative integer limits
  b>=floor(q/17)+1, 2b<q,
  c>=floor(2*num*b/(den*b-num))+2,
  c<=floor((den*b*q-1)/(num+den*b))-2b+1,
  max(s0+1,floor(den*b*(b+c)/(den*b-num))+1)<=s
    <=min(q-1,s0+b-2,floor((den*b*(c-1)-1)/num),floor((den*b*q-1)/(num+den*b))),
  t0=max(ell+2,floor(num*s/(den*b))+1).
All denominator signs are positive. The lower c bound is deliberately weak (using s>=s0+1 and den*b/(den*b-num)>1). Use A3's exact R, CC, weighted packing, published large inverse criterion (I), terminal-start capacity and near-period tail tests. The latter are still valid for t0 and the affine least-counterexample geometry; for safety retain ONLY the loss-one terminal estimate z<=t+h-l+1, l<=h+1, not A3's stronger leading-only no-order-two-thin inference. Thus the finite code changes two terminal lines and the exact affine bounds from A3's pinned q2p-finite3.cpp blob 93e11f3f87496e0cc4d10a462ad65af917a2c3f4.

Exact run q=34..249: profiles=127674, base=48487, weight=16186, term=683.
q=250..999: profiles=28755012, base=7207538, weight=1332106, term=698.

## 2. New self-inclusive hole lemma and parity inverse improvement

For integer colored sets A=B∪C with B,C disjoint nonempty, hull holes h, let the good degree include self-pairs. Choose b∈B,x∈C at minimum positive cross-distance d, reflecting so x=b+d. The d-1 intervening sites are holes. For every good y∈C, y+d∉A since otherwise x+y=b+(y+d)∈A+B. Inside the hull, none of those d-1 intervening holes can be y+d: that would put y strictly between b-d and b, violating the minimum cross-distance. Outside the right endpoint, at most d possible images occur. Injectivity gives at most h-(d-1)+d=h+1 good neighbors of x. This is A106's integer hole proof, explicitly with self-pairs allowed; it requires no sumset inverse theorem.

Now write q=2p, identify Q=F_2×F_p. Suppose **any** of the four pairs (A_i,B_j) yields a prime inverse progression containing A_i of length at most a_i+e, where e=s_(i xor j)-a_i-b_j+1. If B_i and C_i both nonempty, choose interval representatives of A_i in the resulting common nonzero step, with <=e holes. The self-inclusive integer lemma gives a vertex x in C_i with at most e+1 same-parity good neighbors for the integer sumset of those representatives. Every modular good neighbor is integer-good, because integer sum membership implies modular membership in A_i+B_i subset S_0. There is NO need to rectify the whole modular sumset or put B_j in the hull of A_i. Opposite-parity neighbors are at most min(c_(1-i),p-s_1). Therefore
  **t<=e+1+min(c_(1-i),p-s_1)**.
This improves the previous 3e+1 diagonal and 4e+1 off-diagonal bounds, and permits using an off-diagonal inverse pair to control the diagonal degree.

Use Vosper for e=0 with min(a_i,b_j,p-s_(i xor j))>=2, Hamidoune-Rødseth for e=1 with all >=4, Hamidoune-Serra-Zemor for e=2 with p>=53 and all >=5, and Grynkiewicz's published sufficient range for larger e (all >=9(e+2), X=3926p-9253(20e+33)>=0 and X^2>=9253^2(8e+9)). These are the conservative inverse hypotheses recorded in [A44's prime inverse manuscript](residual-prime-inverse-agent44.md). The actual sumset excess can be smaller than e; the hypotheses and hull upper bounds remain valid for the smaller excess, using the corresponding earlier theorem.

Enumerate every b0,b1,c0,c1,s0,s1 with total sizes, c0>=c1 by parity exchange, both S fibers proper, Cauchy-Davenport for every nonempty pair (A_i,B_j), and the per-fiber good-neighbor bound and Pollard mass upper G(p,x,y,u) as in the full-parity manuscript. This gives 9672 splits for the first 683 rows and 21809 for the last 698 rows. A3's original conservative inverse filters retain 251+127=378. The new hull lemma leaves 100 splits on 67 distinct cardinality rows.

## 3. Stronger terminal rectangle, literal small closure

For each distinct row surviving the new hole test, invoke the exact singleton predicate close((b,b,c,c,s,s)) of [A37's finite mixed-terminal checker](../sims/composite-mixed-terminal-finite37.py) with the affine threshold substitution already justified in [overlap proof](residual-affine-overlap-agent9.md). This uses the sharper full-Y, mixed-terminal-weighted and two-sided rectangle tests; it excludes 45 rows by mixed-terminal-W, 5 by terminal-sliced, 1 by terminal-start. The surviving 16 rows, all at q=34,38,46, have 26 parity splits.

Enumerate all C_0 affine orbits using simultaneous translations and nonzero dilations in the F_p coordinate. Every orbit with c0>=2 has a representative containing 0 and 1; take the least bitmask among all such representatives obtained from ordered distinct pairs of its points. Enumerate all C_1 subsets of its specified size, with no additional symmetry quotient. This covers all C pairs, including relative fiber positions. Encode group elements as parity*p+x in 64 bits. For each C, a difference d with r_C(d)>g=c-t0 excludes B from C+d by the mixed-direction lemma. Remove those points and C itself, and require enough remaining points in each parity. For a partial B compute its exact partial sumset (B∪C)+B; discard any addition causing too many S points in either parity or more than g forbidden neighbors for any C vertex (self included). Both failures are monotone with growing B. At each recursive node choose a parity with remaining required points and enumerate the least selected point in that parity, deleting only earlier candidates in that same parity. This covers every B of the prescribed two sizes. At full B check the exact parity sizes of S; all degree checks have already passed. No heuristic rejection or floating arithmetic is used.

The 26 census splits give 9,217,616 normalized C-pairs, 5,299,389 surviving the heavy-difference pool test, 4,514,730 surviving singleton checks, 21,235,406 DFS nodes, and zero complete witnesses.

Replay in sims:
```
g++ -O3 -std=c++17 q2p-affine-finite9.cpp -o /tmp/q2p-affine9
/tmp/q2p-affine9 250 34 > /tmp/affine9-250
/tmp/q2p-affine9 1000 250 > /tmp/affine9-1000
cat /tmp/affine9-250 /tmp/affine9-1000 | python3 parity-affine-filter9.py > /tmp/affine9-small
g++ -O3 -std=c++17 census-parity9.cpp -o /tmp/census9
/tmp/census9 < /tmp/affine9-small
```
The exact finite census, not just the scalar bounds, excludes the final small configurations. No independent review or full Lean formalization is claimed. The only possible least AF order is now 323, with two profiles; the entire twice-prime branch is closed. No new original-problem count.
