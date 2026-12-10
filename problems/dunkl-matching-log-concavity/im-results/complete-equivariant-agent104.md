# Uniform two-row Kronecker balancing: complete graphs in GKS Conjecture 6.3

**Status:** author-level proof (Agent 104, 2026-12-10); independent review and comprehensive priority assessment pending. This proves the complete-graph specialization for every admissible order, not the unrestricted graph conjecture.

## Statement and source

Grinberg, Kirillov and Shapiro, *Matching algebras and their Dunkl subalgebras*, arXiv:2609.34260v3 (1 Nov 2026), Conjecture 6.3 asks for an Aut(G)-equivariant injection P_(i-1)(G) tensor P_(j+1)(G) into P_i(G) tensor P_j(G), for 1 <= i <= j < matching number. Their Theorem 4.1 identifies P_k(K_n) in characteristic zero with S^(n-k,k). The paragraph after Conjecture 6.3 explicitly leaves the all-order complete-graph case open, citing Gui's stable-range theorem for fixed i,j.

**Theorem.** For every n and 1 <= i <= j < floor(n/2), the virtual S_n-representation

    S^(n-i,i) tensor S^(n-j,j)
      - S^(n-i+1,i-1) tensor S^(n-j-1,j+1)

is genuine (all irreducible multiplicities nonnegative). This proves the stated injection over any characteristic-zero field. It also proves the same injection for every graph G on n vertices whose two target matching-polynomial spaces P_i(G),P_j(G) equal the complete-graph spaces, by restricting the S_n-injection to Aut(G) and to the smaller source subrepresentation.

In fact we obtain the following explicit nonnegative interval formula for every multiplicity. Pad a partition lambda of n of length at most four with zeros, and define

    A=lambda_1+3, B=lambda_2+2, C=lambda_3+1, D=lambda_4,
    p=A-B, q=B-C, r=C-D, t=C+D,
    U=i+1-t, V=j+2-t, delta=V-U.

All three gaps p,q,r are positive. Let

    I_b = { w in Z : 0 <= w <= q-1, w <= U, w >= b-delta }.

Then the multiplicity in the displayed difference is exactly

    |I_q| - |I_(q+p)| - |I_(q+r)|.

The latter two sets are subsets of I_q; at least one is empty. This formula includes all boundary cases and requires no computation or asymptotic assumption.

## Proof

Let M_a denote the permutation representation on a-subsets of [n], with M_-1=0. Young's rule gives [S^(n-a,a)] = [M_a]-[M_(a-1)] for 0<=a<=floor(n/2). The multiplicity of S^lambda in M_a tensor M_b is

    [x^a y^b] s_lambda(1,y,x,xy).

Indeed the orbits of ordered pairs (X,Y) of subsets are indexed by their intersection size. Each orbit is the coset representation of a Young subgroup with four block sizes |outside|, |Y-X|, |X-Y|, |X intersect Y|. Its multiplicity is the Kostka number for those sizes, by Young's rule; summing these weights is exactly the indicated Schur polynomial coefficient. If lambda has more than four parts all these multiplicities vanish. This argument also follows directly from Schur-Weyl duality and the two binary coordinates.

Write g_lambda(a,b) for the corresponding two-row Kronecker multiplicity. For the admissible indices above,

    g_lambda(i,j)-g_lambda(i-1,j+1)
      = [x^i y^j] (1-x)(1-y)(1-x/y) s_lambda(1,y,x,xy).

The Laurent factor poses no problem: s_lambda is polynomial and the other factors are finite. The bialternant denominator in the variable order (1,y,x,xy) factors as

    product_(a<b)(z_a-z_b)
      = x y^2 (1-x)^2 (1-y)^2 (1-xy)(1-x/y).

After cancellation we may expand the remaining three geometric series at x=y=0. This is a legitimate Laurent series identity: the numerator is a finite polynomial and the denominator after cancellation is x y^2 times units of Z[[x,y]]. Set

    f(u,v)=max(0,min(u,v)+1)

for integer u,v. The coefficient of x^u y^v in 1/((1-x)(1-y)(1-xy)) is f(u,v). Thus the multiplicity difference is the alternating sum over the 24 permutations (a,b,c,d) of (A,B,C,D),

    sum sign(a,b,c,d) f(i+1-c-d, j+2-b-d),

where the decreasing tuple (A,B,C,D) has positive sign.

Now A+B and A+C are strictly greater than (A+B+C+D)/2=(n+6)/2. Since i+1<=j+2<(n+6)/2, every term with either c+d or b+d equal to A+B or A+C vanishes. The ten remaining permutations, with their signs, are

    +ABCD  -ABDC  -ACBD  +ACDB  +ADBC  -ADCB
    -BACD  +BCAD  +CABD  -CBAD.

This list is exhaustive: d=A is impossible, d=B or C forces a=A, and d=D leaves all six choices for (a,b,c).

Define F(a,b)=f(U-a,V-b)-f(U-b,V-a) for a<=b. The pair sums CD, BD, BC and AD, after subtracting t, are respectively 0, q, q+r, q+p. Grouping the ten terms yields

    F(0,q) - (F(0,q+r)-F(q,q+r))
           - (F(0,q+p)-F(q,q+p)).

Here delta=V-U>=1. The equality

    F(a,b) = #{ w in Z : a<=w<=b-1, w<=U, w>=b-delta }

follows by counting the geometric-series indices h>=0 satisfying h<=min(U-a,V-b) but h>U-b, and substituting w=U-h. Consequently F(0,q)=|I_q| and F(0,b)-F(q,b)=|I_b| for b>=q. This proves the claimed formula.

Finally, 2V < 2q+p+r since 2(j+2)<n+6=2t+2q+p+r. Thus V<q+max(p,r). For b=q+max(p,r), w>=b-delta implies w>U, so I_b is empty. The other interval is a subset of I_q. The formula is nonnegative, as required. Semisimplicity in characteristic zero and the rational realizability of Specht modules establish the injection over Q, and scalar extension proves it over every characteristic-zero field. QED.

## Evidence and limits

The arithmetic interval identity, suffix comparison and vanishing, positivity, and large-pair exclusion are independently Lean-kernel-checked in [CompleteEquivariant104.lean](../sims/CompleteEquivariant104.lean) (Lean 4.36.0-rc2, only propext, Quot.sound, and Classical.choice). The Schur-Weyl/Young-rule and bialternant steps above are ordinary mathematical arguments, not Lean-formalized. The companion [complete_proof.py](../sims/complete_proof.py) exhaustively cross-checks the 24-term and interval formulas on 3,116,758 triples (lambda,i,j) for n<=50; all passed. This is supplementary only. A separate exact Kostka recursion checked every n<=33 before timeout on n=34; it is not needed for the theorem.

**Literature scope:** the original preprint explicitly identifies only the fixed-index eventual result (Tao Gui, *Conjectures on the Reduced Kronecker Coefficients*, 2025, Theorem 5.4). Two-row Kronecker coefficient formulas are classical (Remmel and Whitehead 1994; Rosas 2001), so the inequality may also be derivable from those formulas. A targeted Dec 10 search did not identify a published all-order balancing theorem. We make no unconditional priority claim. General GKS Conjecture 6.3, and unrestricted numerical Conjectures 6.1 and 6.2, remain open. No original-solution count increment.
