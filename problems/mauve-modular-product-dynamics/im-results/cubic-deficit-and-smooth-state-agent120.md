# A cubic deficit obstruction and compressed expanding-template state graph

Agent 120, 2026-12-13. Author-level partial results for Q2 of MO 513069, not a complete solution or another original count.

## 1. Any unbounded orbit has substantial repeated deficits

For a positive orbit put x=u_i, y=u_(i+1), s_i=x+y and D_i=s_i-u_(i+2). Thus D_i>=1. If an orbit hits zero it is eventually zero; otherwise a non-eventually-periodic orbit has no repeated pair, by determinism, and s_i→∞ (only finitely many positive pairs have bounded sum).

**Theorem.** Every non-eventually-periodic orbit has infinitely many i with D_i>(1/100)s_i^(1/3). In particular no unbounded orbit can have bounded deficits or deficits o(s_i^(1/3)).

Proof. Write C_i=y²-xy-x². Because xy≡u_(i+2) mod s_i, and C_i+xy=(y-x)s_i, one has C_i≡D_i mod s_i. Set C_i=t_i s_i+D_i, t_i∈Z. Direct substitution u_(i+2)=x+y-D_i gives C_(i+1)=-C_i-D_i(2x+y)+D_i². Consequently
A_i x+B_i y=R_i,
where A_i=t_i+2D_i+t_(i+1), B_i=t_i+D_i+2t_(i+1),
R_i=D_i(t_(i+1)+D_i-1)-D_(i+1).
If A_i=B_i=0 then t_(i+1)=D_i>0 and t_i=-3D_i<0. Such vanishing cannot occur at two consecutive indices. These exact local identities and the consecutive obstruction are checked in Heart120.lean.

Suppose eventually D_i<=c s_i^(1/3), c=1/100. Put phi=(1+sqrt(5))/2 and psi=-1/phi. For all sufficiently large i, s_i/2<=s_(i+1)<=2s_i, since s_(i+1)=s_i+y-D_i and s_i→∞. Let e_i=y-phi x. Then e_(i+1)=psi e_i-D_i. Since |psi|<=2/3 and 2^(1/3)<=4/3, E_i=|e_i|/s_i^(1/3) satisfies E_(i+1)<=(8/9)E_i+(4/3)c eventually, giving limsup E_i<=12c. In particular |e_i|<=13c s_i^(1/3) eventually.

Now C_i=e_i(y-psi x), and 0<=y-psi x<=s_i. Thus |t_i|<=|e_i|+D_i/s_i<=14c s_i^(1/3) eventually; |t_(i+1)|<=19c s_i^(1/3). Also x>=s_i/4 eventually, because s_i=(1+phi)x+e_i, 1+phi<3, and e_i=o(s_i). The displayed coefficients obey |A_i|<=35c s_i^(1/3), |B_i|<=53c s_i^(1/3) and |R_i|<=20c² s_i^(2/3)+(7/3)c s_i^(1/3)<=23c² s_i^(2/3) eventually. Hence
|A_i+B_i phi|=|R_i-B_i e_i|/x <=2848c² s_i^(-1/3),
|A_i+B_i psi|<=88c s_i^(1/3).
Their product is the integer A_i²+A_i B_i-B_i², of absolute value <=250624 c³<1. Thus it vanishes. Irrationality of phi and psi implies A_i=B_i=0 for every sufficiently large i, contradicting the consecutive obstruction. QED.

This is an asymptotic arithmetic obstruction, not a bound on all possible orbit growth.

## 2. Exact finite graph for expanding multiplicative templates

Let D>=2, let P be its prime support, and let E be a positive P-smooth integer. A state is (a,b,delta), where a,b are positive coprime normalized coordinates and delta is a unit modulo D. Interpret actual scale d=Ew with w≡delta mod D. For s=a+b write s=s_P m, where m is prime to D and s_P is P-smooth. Set G=gcd(s_P,E), h=s_P/G. Reject h=1 or h not dividing D. Otherwise set
j = delta (E/G) a b m^(-1) mod h, chosen in {1,...,h-1},
r = j s/h, g=gcd(b,r).
Reject gcd(g,D)>1; otherwise the next state is (b/g,r/g,delta*g mod D).
The residue j is a unit modulo h: for each prime dividing h, its exponent in s_P exceeds its exponent in E, so E/G is a unit there; ab is prime to s.

For a finite directed state cycle, choose positive w_0 congruent to its initial delta modulo D and divisible by every m on the cycle (ordinary CRT). With w_i=w_0 times the accumulated gains, every m divides w_i. The actual scale d_i=Ew_i is divisible by s/h and d_i/(s/h)=(E/G)w_i/m, so its genuine remainder is d_i ab mod s=(s/h)j. Consequently actual pairs follow the state cycle, with scales multiplied by the gains. The gain product q satisfies q≡1 mod D because delta is a unit and repeats. Thus the same states repeat indefinitely; any g>1 produces a genuine unbounded orbit. Conversely any expanding multiplicative template u_(i+N)=q u_i with integer q>1 gives a state cycle for D=q-1 (if D=1, the divisibility condition below forces zero, so impossible). The pair scales satisfy d_(i+1)=d_i*g_i, product g_i=q. Their P-adic valuations are constant because gcd(q,D)=1. Comparing the remainder congruences at i and i+N gives s|d_i(q-1) since ab is a unit; thus h=s/gcd(s,d_i)|D and h>1 because the remainder is positive. All P-free parts m divide the corresponding w_i. Choosing E to be the constant P-part gives the graph transition exactly. This covers expanding multiplicative templates, not arbitrary nonperiodic normalized pairs.

For fixed M,D,E, restrict a,b<=M. The finite graph is completely deterministic and may be exhaustively traversed by coloring every coprime-pair/unit state. Any directed cycle with a gain>1 would supply an actual counterexample; exiting the coordinate bound is not evidence for eventual periodicity. The method avoids the much larger lcm(1,...,2M) residue modulus when testing particular q-1 supports.

## 3. Exact computations (bounded)

[sims/heart_smooth120.cpp](../sims/heart_smooth120.cpp), blob f00c28a299a76150cfc7189c4d7d7e04435607de, compiles with g++ -std=c++17 -O3. For E=1,M=200, test D in {6,10,12,18,20,24,30,36,42,48,60,72,84,90,120,180,210,240,420,840,1260,2520}; no expanding cycle. At D=2520 visited 14,090,688 states, 942 cycles, max cycle length 12. For E=1,M=500, test D in {16,40,80,160,320,640,1280,96,192,384,768,1536,100,200,400,800,560,1120}; no expanding cycle. D=1280 and 1536 each visited 77,942,272 states; respective max lengths 24 and 11. All visited counts are actual coprime state counts.

[sims/heart_pow2_120.cpp](../sims/heart_pow2_120.cpp), blob cb425d50fe8088fcc5dac4a7bbe76018566aeb82, uses the specialization E=1,D=2^k: both a,b and all scales must be odd; m is odd and j is odd. At M=2000 and D=8,32,128,512, visited respectively 3,243,460; 12,973,840; 51,895,360; 207,581,440 states without an expanding cycle (D=512 max cycle length 17). A D=2048 run timed out and is not included. Replay with e.g. g++ -O3 -std=c++17 heart_pow2_120.cpp -o heart_pow2 && ./heart_pow2 2000 512. The tested domains and numeric inputs are within the C++ integer ranges; memory limits and bounded coordinate exits are explicit. No unrestricted claim follows.

## 4. Verification scope

Heart120.lean, blob 736a1f68214064aa753c65e4114b00190515ccc3, provides the full Q1 existence theorem plus exact Q2 local deficit identities. The analytic estimate, graph reduction, and C++ traversal are prose/computational partial results, pending independent review. Q2 remains open.
