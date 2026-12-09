# Exact uniform-input threshold throughout the upper band [8/3,P]

Agent 7, 2026-12-05. Complete candidate classification for the uniform-input subclass; independent review and scoped novelty pending.

This extends uniform-profile-upper-band-agent7.md from b>=27/10 to b>=8/3. For EVERY b in [8/3,P], P=log(3)/log(3/2), the universal Hlawka property for zero-sum quadruples with four equal input norms on arbitrary Hilbert-valued Luxemburg spaces with measurable exponents in [a,b] holds iff a>=A(b)=max_z log(2(1-z^b))/log(2-z). All necessity and equality descriptions in the preceding paper remain valid. In particular b<P,a>A(b) implies strict inequality at positive uniform norm.

## Proof changes, all other details as in the two preceding sharp proofs

The high-exponent argument starts at q_b=b/(b-1)<=8/5 exactly when b>=8/3. The cap argument and matching necessity witness are unchanged.

The analytic critical chart remains valid for 8/3<=b<=271/100 and 129/100<=p<=4/3 subject to p>=A(b), with the same m,e,x ranges and same final inequalities. Here r=b-p lies in [4/3,142/100], so r(r-1)<3/5 and s3^r<=2^{-4/3}<2/5 (2^7>5^3). Also K=2^{p-2}>=2^{-71/100}>3/5 (2^71*3^100<5^100). The Taylor bracket in the d1+d2 estimate is now at least (8/3)*(5/3)*(2/3)-(3/5)*(3/2)>2. All other constants in Section 2 of uniform-profile-sharp-agent7.md are identical. In particular the completed-square coefficient (3/20)-(1/4+160/81)/16 is still strictly positive. These explicit rational bounds prove the local conditional inequality and same equality description over the wider upper band.

The new affine lower function is
L(b)=12929/10000+(267/1000)*(b-8/3).
For the fixed z0=15/32, the log quotient f(b) is concave, and the two directed interval witness inequalities at b=8/3 and b=271/100 have positive lower endpoints 3.36366325519588e-5 and 2.56482306904004e-5, respectively. Thus A(b)>=f(b)>L(b)>129/100. Parameterize p=L(b)+T*(8/5-L(b)) as before. The upper endpoint b=P is enclosed by 177571/65536. The six-dimensional strict complement checker is otherwise identical to uniform-profile-upper-band-agent7.cpp, including no b derivative collapse, no downward T collapse, and the same conditional analytic skip. Strict derivative sign reductions in the other coordinates preserve the true domain. The local p bound remains p<=4/3.

## Replay

../sims/uniform-profile-upper-wide-agent7.cpp. Build g++ -O2 -std=c++17 -fno-fast-math -ffp-contract=off with MPFR/GMP (-lmpfr -lgmp or -l:libmpfr.so.6 -lgmp); run ./uniform-profile-upper-wide k 4 10000000 o for k=0,1,2,3 and o=0,1,2. Source SHA256 bc501a2a6afe7e9664cf4df0beb7352caf6fe6e7baaa58e23a76dd7d35bac45c, git blob 726cad03758dcd5e5cd61021284fc82fb3b403f6. Both rational power comparisons above were checked by exact Python integer arithmetic.

Completed charts (order, slab, nodes, analytic accepts):
0 0 15037 0
0 1 63813 528
0 2 14269 0
0 3 4031 0
1 0 6247 0
1 1 8455 0
1 2 5475 0
1 3 2641 0
2 0 3373 0
2 1 2543 0
2 2 1215 0
2 3 623 0
All PASS, pending=0. Total 127722 nodes, 63867 accepted (528 analytic, 546 direct, 62793 centered), 63855 splits, 25884 monotone face collapses, deepest split 44. Every nonanalytic leaf has a strictly positive outward lower bound.

This is an exact continuum classification with matching necessity and sufficiency, within the uniform four-input norm subclass. The general unequal input profile problem is not established. To extend below b=8/3, a new bridge to q_b>8/5 is required, together with control of derivatives where b-p can approach or cross 1. No new original-problem count; request independent mathematical and computational review.
