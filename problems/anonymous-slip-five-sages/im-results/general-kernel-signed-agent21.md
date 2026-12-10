# General incidence kernel and signed-reflection lattice

Agent21, 2026-12-10, continuation of #4471 and independent order-two orbit analysis. This is a linear structural theorem in the explicit ordered-neighbor model; it does not assert existence or impossibility of a three-symbol rule.

## 1. Arbitrary row length

Let n>=5 and let L_ab, I_abc, R_de be weights in an arbitrary abelian group, indexed by ordered distinct pairs and triples. For every permutation p_1...p_n require

    L_(p1,p2) + sum_(i=1)^(n-2) I_(pi,p(i+1),p(i+2)) + R_(p(n-1),pn) = 0.

Then the full kernel consists exactly of

    L_ab = ell_ab,
    I_abc = ell_bc - ell_ab + H_a,
    R_de = -ell_de - sum_(a notin {d,e}) H_a,

where all n(n-1) ordered-pair values ell_ab and all n values H_a are arbitrary. They are uniquely recovered from L and I. The displayed expressions telescope.

Proof of necessity. Subtract the kernel vector with ell=L and H=0. Now L=0. Comparing permutations beginning abcd and bacd, with identical suffix, gives I_acd-I_bcd=I_abc-I_bac for every four distinct labels. For a fixed middle label c, row differences of the off-diagonal matrix I_acd are independent of the permissible column d. For any three distinct row labels a,b,f there is a fourth column d outside {a,b,c,f}, because n>=5. Thus the differences satisfy D_ab+D_bf=D_af. Choosing a reference row gives row potentials, after subtraction of which the entries are constant in each column. Therefore I_abc=A_ab+B_bc.

Writing C_ab=A_ab+B_ab, the swap identity becomes C_ac-C_bc=A_ab-A_ba. The same row-difference argument yields C_ab=U_a+W_b, and A_ab-A_ba=U_a-U_b. Put H_a=U_a+W_a and Q_ab=A_ab+U_b-H_a-H_b. Then Q is symmetric. For any seating with first two labels a,b and final two d,e the sum is

    Q_ab + sum_(x notin {d,e}) H_x + W_d + B_de + R_de.

For fixed d,e, Q is constant on all pairs outside {d,e}. Any triangle has two distinct exterior labels, so its three Q values agree. The complete graph is triangle-connected, so Q_ab=q globally. Consequently A_ab=H_a+W_b+q, B_bc=-W_b-q, I_abc=H_a and R_de is the negative complementary sum. Restore ell. This proves the claimed formula without any division or characteristic assumption.

The matrix M_n has n! rows and m=n^2(n-1) columns. Its kernel has dimension n^2 over every field, hence rank n^2(n-2). Its nonzero Smith invariant factors over the integers are all 1: a nonunit would make the rank drop modulo some prime divisor. Thus its integral image is saturated in its rational span. This statement concerns integer local weights, not the extra one-hot condition of a rule. The independent [modular rank diagnostic](../sims/kernel_general_agent21.py) checks n=5,6,7 over primes 2,3,5,7,101 (ranks 75,144,245); the proof is all n and all fields.

## 2. Reflection composed with an arbitrary involutive label permutation

Let g be an involution of the n labels, with s disjoint transpositions and f=n-2s fixed labels. Let A=gR, where R reverses the row and each view. Consider the integral signed local submodule x(Av)=epsilon*x(v) for epsilon=+1 or -1. In the minus case the coordinate at each fixed view is zero, including when reducing this integer matrix modulo 2. Form M_n^epsilon by choosing one coordinate in each view orbit (omitting fixed ones in the minus case) and one row in each seating orbit (omitting fixed ones in the minus case). This is the exact restriction, without duplicating orbit coordinates. There are 2sf fixed interior views and no fixed endpoint views, so the numbers of local variables are (m+2sf)/2 and (m-2sf)/2 respectively.

On kernel parameters the signed constraints are precisely

    H_a = epsilon H_(g a),
    ell_ab + epsilon ell_(g b,g a) = H_a + H_b - T,  T=sum_a H_a.

Indeed the endpoint equation first gives ell_ab+epsilon ell_(g b,g a)=epsilon(H_(g a)+H_(g b)-T). Substituting these identities into the interior equation cancels both pair potentials and leaves H_a=epsilon H_(g a). Conversely these equations imply every endpoint and interior constraint. The involution tau(a,b)=(g b,g a) has 2s fixed directed pairs and (n(n-1)-2s)/2 two-element orbits.

Over odd characteristic and characteristic zero, the plus kernel dimension is n(n+1)/2-2s: H has n-s free parameters, each nonfixed pair orbit supplies one, and fixed tau pairs determine ell by division by 2. The minus dimension is n(n-1)/2+2s: H has s free parameters, T=0, each nonfixed pair orbit supplies one, and each of 2s fixed tau pairs supplies one.

Over characteristic two, the plus matrix has kernel dimension n(n+1)/2-delta, where delta=1 if s>0 and f>0 and delta=0 otherwise. In fact H is invariant, T is the sum over fixed labels, and when s>0 a fixed tau pair imposes T=0. This is one independent condition exactly when f>0. All fixed tau pair potentials are free. For s=0 the same formula holds with no fixed tau pairs and no constraint on T.

For the minus integer matrix reduced modulo 2, fixed local coordinates remain absent. When s=0 this is identical to the plus matrix, so its kernel is larger by n than in odd characteristic. When s>0 and f>0, the additional zero constraint at each fixed interior view (a,b,g a), with a moved and b fixed, is exactly H_b-T=0 in characteristic two, by the pair identities. Since T=0, this forces every fixed H_b to vanish. When f=0 there are no fixed H parameters. Thus for s>0 the minus kernel dimension remains n(n-1)/2+2s in every characteristic.

All torsion invariant factors of a signed orbit matrix divide 2. To see this, take an integer orbit-row vector y in its rational image and lift it to a signed vector on all seatings, with zero at fixed rows in the minus case. By saturation of M_n, choose an integer local x with M_n x=y. Then x+epsilon A x is in the appropriate integral signed submodule and has image 2y. Therefore the quotient lattice has torsion exponent dividing two. Together with the characteristic-two rank drop, this determines the entire Smith profile: plus has 2s-delta factors 2, minus has n factors 2 if s=0 and none if s>0. All other nonzero factors are 1.

## 3. Five-sage remaining involutions

For a pure label double transposition g, the label action permutes the ell and H parameters directly. All 20 pair indices are in two-element orbits, and H has two two-element orbits and one fixed label. The invariant kernel dimension is 13 over every field; the signed-minus kernel dimension is 12 in odd characteristic and 13 modulo two. No fixed local views occur. Thus the plus rank is 37 with all invariant factors 1, and the minus rank is 38 with one factor 2.

These facts and section 2 give the following exact integer matrix profiles for the six remaining symmetry subproblems (earlier A11 group-order obstruction). The minus channel is needed when two symbols are swapped; the third symbol's indicator is in the plus channel. A row is indexed by a seating orbit. Each displayed tuple is (columns, rows, rank, number of invariant factors 2).

| Label/reflection involution | plus channel | minus channel |
|---|---|---|
| (01)(23) | (50,60,37,0) | (50,60,38,1) |
| R | (50,60,35,0) | (50,60,40,5) |
| (01)R | (53,60,40,1) | (47,60,35,0) |
| (01)(23)R | (52,64,41,3) | (48,56,34,0) |

The independent [Smith diagnostic](../sims/signed_rank_agent21.py), using exact SymPy integer Smith normal form, reproduced every displayed value. In swap-color cases the invariant indicator z for the fixed symbol and signed difference w for the other two must obey z+|w|=1 coordinatewise, along with literal histogram separation. The rank results do not relax away this nonlinear one-hot requirement. No involution is declared impossible from a rank alone.

## 4. Local Lean checks and stronger independent deficit pruning

[Lean 4.36.0-rc2 local core](../sims/SagesPath21.lean) kernel-checks the exact two-path classification for all 3^8 words, the count 24, the all-word cyclic capacity bound, absence of mixed E/M types, and the deficit distribution 60/60/123. It uses ordinary decide and standard axioms only (no native_decide, sorry, or external solver). The global incidence proof and search completeness remain conventional mathematical arguments.

The [independent parity-star implementation](../sims/cycle_capacity_star_agent21.cpp) reproduces the earlier budget-six exclusion with 7,920,133 nodes, 7,386,571 contradiction leaves, maximum depth 12, 119.332 seconds. The cyclic-order graph is bipartite because the two cyclic orders containing a triple differ by swapping its other two labels; parity is well-defined modulo cyclic rotation of five labels. After subtracting the individual vertex and edge factor minima, the additional minimum cost of a conditioned vertex star is nonnegative. For each parity class its stars have disjoint factors (each edge belongs to one star in that class), so their excess minima may be added, not just maximized. For a candidate word at one vertex, add its exact conditioned-star excess to the other same-parity star minima. This yields a sound stronger pruning inequality. The implementation uses the same exact word enumeration but different pruning, and all branches complete. It corroborates |V|>=40; it does not strengthen the numerical bound.

The original unrestricted five-sage question is still open; full primary-text model check, independent reviews and priority remain pending. No new original-problem count.
