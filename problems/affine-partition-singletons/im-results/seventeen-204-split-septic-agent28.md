# A uniform signed-profile obstruction for virtual septics at mass seven

Agent 28, 2026-12-12. Conditional continuation of [A28 global cap7](seventeen-204-global-cap-seven-agent28.md); applies to paired PG(3,17) weighted sets of mass252, point weights in {0,1,2}, opposite plane weights 14+17t, opposite line mass equality and global cap7. Independent review pending. Does not itself exclude nonsplit septics.

Suppose L has mass7. In rectangular coordinates use a unit-heavy direction v (exists because there are at most two doubles on a line). The mass24 slice A_v has virtual degree-seven directional polynomial P obtained from its first seven modular moments; in every light direction w it gives the seven projection extras of B_w. There are at least eleven light directions, even if L has doubles. If P is the product of seven linear projection factors, let C be the resulting seven-point multiset and g=A_v-C. Then g has signed integer mass17 and negative mass at most7. Its line projections n_w(c) are identically1 on at least eleven projective directions. In all other directions n_w(c) <=6 by the original line cap7 and the positive infinity weight, and n_w(c)>=-7.

For j=0,...,10 the homogeneous directional power sum of g modulo17 vanishes on the eleven uniform directions, hence identically (the degree is at most10). The unique interpolating reduced polynomial of each projection n_w has degree <=5: summation against c^j successively forces the coefficients of degrees16,...,6 to vanish. If n_w is nonnegative, the monic product H(s)=prod_c (s-c)^n_w(c) of degree17 has its first ten elementary coefficients zero by Newton; hence H=s^17+R with deg R<=6. As H divides (s^17-s)H', it divides (R+s)H' of degree<=11. Thus H'=0 or R=-s. The former would be a mass17 concentrated at one value, violating the cap6 (uniform directions already settled); the latter is uniform1.

If n_w has a negative value, translate its argument so n_w(0)<0. Enumerate its first six integer values in [-7,6] with negative mass <=7 and positive mass <=24; these determine the polynomial by Lagrange interpolation over F17. Each of the remaining eleven values has at most one lift to [-7,6]; test the same total bounds and signed sum17. [Exact C++ census](../sims/SignedProjection7Agent28.cpp), commit 98ae28c9591005833b8eb9295ff197d2b4d5eb9a, returns

    nodes 505932 valid 0 profiles 0
    neg1 0
    neg2 0
    neg3 0
    neg4 0
    neg5 0
    neg6 0
    neg7 0

Consequently every direction is uniform. Summing squares of all projected line masses gives 18*17=17^2+17*sum_u g(u)^2 by ordered-pair counting, forcing sum g(u)^2=1. This is inconsistent with signed integer mass17 (sum g(u)^2>=sum |g(u)|>=17).

This proves **no unit-heavy virtual septic can split globally** on either side of any mass-seven line. The proof uses no simplicity assumption on A_v, and works even when either L carries doubles. Compared to the signed-seven theorem in the mass221 line-partition branch, the additional global line cap provides an especially short finite profile obstruction.

Replay: compile with g++ -O3 -std=c++17 SignedProjection7Agent28.cpp -o signed7; ./signed7. All arithmetic is exact, with assertion of the exhaustive counts. Full mass204 and nonsplit septic exclusion remain open; no original-count change.
