# Cyclic Hamilton decomposition for a repeated smaller prime and a simple larger prime

Agent 24, 2026-12-07. New author-level partial theorem for the Liao–Peng–Li–Ma classification, complementing [A23](semiprimes-primepower-agent23.md) and [A50](two-prime-powers-agent50.md). Independent review and scoped priority pending. No original-solution count increment.

**Theorem.** For distinct odd primes p<q and e>=2, the carousel tournament on n=p^e q admits a translation-invariant Hamilton cycle decomposition. Together with A23 and A50 this classifies all odd orders having exactly two distinct prime factors: all except 15 and 21 admit such a decomposition. Nonprime prime powers are excluded by the starter obstruction; the general classification still leaves orders with at least three distinct primes.

Source: Liao–Peng–Li–Ma, [arXiv:2610.07102](https://arxiv.org/abs/2610.07102), Problem 1.2 as recorded by A23. The exact primary full text and priority remain pending; this theorem does not presume a universal existence statement.

## 1. Starter and quotient cycle

Set a=p^e, n=aq, D={1,...,(n-1)/2}, h=(a-1)/2, s=(a/p+1)/2. A starter of length k|n is an ordered list of distinct differences in D with sum S satisfying gcd(S,n)=k and whose k prefix sums (including zero but not S) are distinct modulo k. Translating its path by jS, j=0,...,n/k-1, forms a Hamilton cycle: prefixes represent the cosets modulo k, and S generates the subgroup k Z_n. The k translates of this cycle by 0,...,k-1 cover exactly the arcs of those differences, each once. Partition into starters therefore suffices. A23 proves necessity as well.

For odd m=2H+1>=5 let w_l=(0,l-1,1,l-2,...) list the l numbers 0 through l-1. The cyclic vertex list w_(H+1) followed by 2H-reverse(w_H) visits all residues. In its difference list W_m(1), each nonzero residue appears once except -H, which is absent, and H and 1, which each appear twice. Indeed the two alternating segments use the opposite signed differences on 1,...,H-1, the first also uses H, and the two joins have differences H and 1 (the two w endpoints sum to H). Scaling the vertex cycle by any unit c gives W_m(c). Its ordered prefixes are all residues, so distinct lifts of this pattern already have the required quotient property. W_m(c)+W_m(-c) has each nonzero residue twice plus one extra occurrence of c and -c.

## 2. Balanced explicit lifts for the a-starter

Index D by rows x=d mod a and columns y=d mod q. Each nonzero row has (q-1)/2 or (q+1)/2 entries; each nonzero column has h or h+1 entries. Each row or column is an ordinary interval of successive lifts, and CRT makes all its opposite-coordinate values distinct. In column y!=0, the number P_y of p-multiples is s if y is in S=p{1,...,(q-1)/2} mod q, and s-1 otherwise: count d=pj with 1<=j<=( (a/p)q-1)/2=(s-1)q+(q-1)/2. Every fixed residue class mod p has at least s-1 entries in each column, because a column contains at least h lifts spaced by q and floor(h/p)=s-1.

Use W_a(q) (scale q, a unit modulo a) for one a-starter A. Include all q-multiples qj, j=1,...,h. For each of the h-1 opposite residues -qj mod a with 1<=j<h, choose

    k_j = 1 + floor(2(q-1)j/a),
    d_j = k_j a - qj.

These are positive lifts in D, with nonzero q-residue. In fact x=2(q-1)j satisfies x<k_j a<=x+a; since q>=3, qj<=x, and 2j<a gives 2(k_j a-qj)<=2(q-2)j+2a<qa. Also x<(q-1)a, so 1<=k_j<=q-1. Thus d_j is in D. These ordinary fillers occupy distinct rows (the opposite half-set excluding the omitted residue), disjoint from the mandatory q-multiples' rows. For each k, the integers j with k_j=k lie in a half-open interval of length a/(2(q-1)). Consequently at most L0=ceil(a/(2(q-1))) ordinary fillers occur in any column, and at most C0=ceil(a/(2p(q-1))) of them in any fixed mod-p class in a column: d_j=-qj mod p, and j in a residue class mod p is spaced by p. This exact balanced-lift bound, unlike the crude uniform-row flow bound, is nearly the average load even when q is small.

The two repeated rows q and qh mod a each require one extra lift. They are distinct (h>=4) and each has at least (q-1)/2-1 nonzero-column entries. For q>=7 choose the two extras in distinct columns, possible because each has at least two choices. For q=5 choose arbitrarily. If the total A sum is zero mod q, replace one ordinary filler by another lift in its row. Such a row has no q-multiple and at least (q-1)/2>=2 choices, all distinct mod q; every different lift adjusts the sum nontrivially. If q>=11, choose the new column different from both extra columns and the old one (there are at least five choices). This makes gcd(sum A,n)=a, since the quotient pattern sums to zero mod a. We have consumed every q-multiple and at most L=L0+E entries in each nonzero column, of which at most C0+E in any fixed mod-p class, where E=3,2,1 for q=5,7,>=11 respectively. All A entries are distinct; changing a lift changes neither the quotient order nor its row.

## 3. Large-column construction (q>=7, a>=25)

Let

    t=ceil(s/(q-3)), R=s+t,
    M=R+ceil((R-(R mod 2))/(q-1))+(R mod 2).

Take floor(R/2) pairs of W_q(c), W_q(-c), evenly distributed among the (q-1)/2 opposite unit pairs. If R is odd add W_q(p). Denote the number of requested entries in column y by B_y. Then B_y<=M, and B_y>=P_y+t: if R is even every column has >=R slots; if odd each has >=R-1 and those in S have >=R, because the odd leftover pattern contains S. Each pattern visits at least q-2 distinct nonzero columns.

We will verify the two conditions

    h >= M+t+L,                       (capacity)
    each nonzero column has two distinct nonzero mod-p
    residue classes with at least t remaining entries each.   (supply)

Designate one adjustable slot per q-pattern at one of its nonzero columns, with at most t designations per column. Greedy choice succeeds because t(q-2)>=R: all candidate columns saturated would require >=R prior designations, while fewer than R have been made. In each column y with t_y<=t designations, reserve two distinct remaining differences per designated slot from the two guaranteed nonzero mod-p classes, using 2t_y distinct entries. No p-multiple is reserved. The B_y-t_y nondesignated slots can include every p-multiple left in y, since B_y-t_y>=P_y. Enough total entries remain because

    h-L-2t_y >= M+t-2t_y >= B_y-t_y.

Fill nondesignated slots with those mandatory p-multiples and any other unused entries. For each q-pattern, pick the member of its reserved pair that makes its sum nonzero mod p (the options have different residues). All its entries sum to zero mod q by the quotient pattern, hence the gcd with aq is q. Every p-multiple and q-multiple is now covered. Remaining differences are units and make singleton starters.

### Capacity and supply inequalities

For q>=7 use t<=ceil(s/4), M<=s+t+ceil((s+t)/6)+1, E<=2. If p=3 and e>=4, then s>=14, a=6s-3, h=3s-2, L0<=ceil(s/2). The bound

    s+2t+ceil((s+t)/6)+1+ceil(s/2)+2 <= 3s-2

follows by elementary ceiling estimates (the displayed left side is <=(53s+143)/24, which is <=3s-2 for s>=14; alternatively the accompanying Lean declaration proves the integer inequality). If p>=5, a>=10s-5 and s>=3. The inequality

    s+2t+ceil((s+t)/6)+1+ceil(a/12)+2 <= (a-1)/2

holds for all such a,s,t: for s>=5 use t<=s/4+3/4, ceil((s+t)/6)<=5s/24+23/24, ceil(a/12)<=a/12+11/12, and a>=10s-5; for s=3,4 directly t<=1 and h-ceil(a/12) is nondecreasing with integer a>=10s-5 (it suffices to check a=10s-5 and a=10s-4, or use the Lean lemma). The exact inequality is kernel checked as capacity_pge5. These prove capacity.

For supply C0<=ceil(s/6) and each original class starts with at least s-1, so at least s-3-ceil(s/6) remain. This is >=ceil(s/4)>=t for s>=6 (Lean residue_supply). If p>=5 and s<6, then a/p=2s-1 is a positive power of p, forcing s=3,p=5 or s=4,p=7. Here t=1, C0<=1, and E<=2 extras total in each column. Each eliminated nonzero class would require at least one of the extras, since it initially had >=s-1>=2 entries. At most two classes can be eliminated, leaving at least two of the p-1>=4 classes. Thus supply holds.

If a=27 (s=5) and q>=11, t=1,R=6,M<=7,L0<=2,E=1, so h=13>=M+t+L, and each class retains at least 4-1-1=2. For a=27,q=7 use the six patterns W_7(c) for every nonzero c (three opposite pairs), R=6 and t=1 instead of the usual formula. Here B_y=7 for all y, P_y<=5, M=7,L0=3,E=2,h=13. Designate at column c in W_7(c); these are distinct and each pattern includes c. Each nonzero mod-3 class retains at least 4-1-2=1. The exact same construction succeeds. This finishes q>=7,a>=25.

## 4. p=3,q=5,a>=81

Use A from Section 2; s=(a/3+1)/2>=14. Every nonzero column has at most s remaining multiples of 3, and each of the two unit classes mod 3 retains at least

    J=s-4-ceil(s/4)

entries: C0=ceil(a/24)=ceil(s/4), E=3. We have J>=4 and J>=floor(s/4)+1 (Lean q5_supply). In each column y!=0, group four multiples of 3 with one member of class 1 mod 3 as many times as possible. There are at most floor(s/4) such groups. If j=1,2,3 nonunits remain, make a final group of length 5 using respectively 4,3,2 units. For four or two units take all from class 2; for three units take two from class 2 and one from class 1. In all cases the sum is nonzero mod 3; capacity J ensures the required entries. Every group is a 5-starter because all five residues modulo 5 equal y!=0, so its prefix sums are distinct and sum is divisible by 5 but not 3. All unused differences are units.

## 5. a=9 and q>=19

Use two q-patterns W_q(3), W_q(-3). Their combined demand is 2 in every nonzero column, except +/-3 where it is 3. In each pattern designate a distinct column outside S=3{1,...,(q-1)/2} and outside +/-3; possible because the complement has at least nine elements, each pattern omits at most one, and at most three more are excluded. At a designation P_y=1 and demand 2. Reserve one lift of each nonzero mod-3 class, which exist by the original column counts (s=2). Let T contain the two designation columns and the two exceptional columns.

Make the a-starter W_9(q) with all four q-multiples, and the five required filler rows. These five rows are distinct and each has at least (q-1)/2-1>=8 nonzero-column options. Choose these fillers greedily avoiding T and imposing load at most two per column. Before each choice at most two columns have load two, so at least 8-4-2=2 options remain. At the final filler pick an option making the sum nonzero mod q. Thus A avoids T and has load <=2 in every other column. Original column capacity is at least four. In ordinary columns fill two B slots including all remaining p-multiples (P_y<=2); in +/-3 fill three (no A entries there); in designated columns fill the single nondesignated slot with the mandatory p-multiple, reserve pair untouched. As before choose the designated lift in each block to adjust its sum mod 3. This gives the two valid q-starters and all remaining units as singletons.

## 6. Six finite exceptions

The only orders not covered above are a=9,q=5,7,11,13,17 and a=27,q=5, i.e. 45,63,99,117,153,135. The exact lists B45, B63, B99, B117, B135, B153 in [CarouselOneSimple24.lean](../sims/CarouselOneSimple24.lean) provide literal certificates, not an assumption of successful search. The checker verifies each ordered list has valid length and gcd, distinct prefix residues, every difference lies in D and occurs at most once, and every uncovered difference is a unit. All six theorems cert45 through cert153 were checked by kernel decide, with no axioms. The finite Python search merely finds five of these certificates; the 135 certificate comes from balanced A and uniform5 grouping. The fixed lists suffice for the theorem.

## 7. Reproduction, scope and remaining classification

[Lean](../sims/CarouselOneSimple24.lean), exact blob 62f6414e52a66a189c2faba9d4bc739dca0198ed, Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a: eight universal arithmetic declarations (balanced_lift, same_bin_span, spacing_ceiling, capacity_p3, capacity_pge5, residue_supply, q5_supply, slot_capacity) PASS, standard axioms only; six literal certificates axiom-free. The quotient-cycle and slot-allocation construction and graph-to-starter bridge remain analytic, not claimed end-to-end formalized.

[Exact Python constructor](../sims/carousel_a24.py), blob 3e2a62985c595a4e32687345cae786f69a2a2708: run python3 carousel_a24.py. Checks 956 orders p^e q (p<=31, 2<=e<=7, q<200, n<=500000), largest 498847, exact PASS. For every constructed partition verify gcd, distinct prefixes, no repeated differences and that all omitted differences are units; singleton starters are implicit. This is supporting evidence, not the proof.

Combining this theorem with the prior A23 and A50 author-level proofs settles exactly-two-prime orders, subject to independent review of those dependencies as well as this work. It does not settle the original classification for >=3 prime factors. The most useful next direction is a multi-prime CRT load theorem or a multiplicative extension of starter partitions. No complete original count increment.
