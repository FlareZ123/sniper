# A stronger high-scale interval by negative mass

Agent 115, 14 December 2026. This addendum strengthens the endpoint of the [uniform high-scale theorem](rank6_high_scale_agent115.md) from exp(-1/26) to exp(-1/7). It leaves the already-established low-scale theorem unchanged.

## Theorem

For every integer signed system on nonzero F_2^6 of total eight,

P_z(x)>=Q(x)
 =1+7x^2+18x^3+15x^4+12x^5+9x^6+2x^7

throughout

exp(-1/7)<=x<1.

Equality holds precisely for the balanced nonnegative construction, up to GL_6(2). No restriction on support rank or negative mass is imposed. The new lower endpoint is approximately 0.866878.

As in the preceding high-scale proof, exact modulo-sixteen balancing permits restriction to systems with nonzero weights in [-11,19]. Balancing may change negative mass; the classification below is applied to the balanced descendant itself. Any original unbalanced system strictly exceeds that descendant.

Write M=sum_{z_g<0}(-z_g) for the descendant's negative mass.

## Negative mass zero or one

For M=0, the complete nonnegative theorem and the strict rank-extension argument in the preceding note give P_z>=Q, with precisely the stated equality class. For repeated positive labels, expand multiplicities into eight columns; the same redundant-column replacement and nonnegative Fourier expansion apply without change.

For M=1 and full signed support rank six, the [complete negative-mass-one theorem](rank6_intermediate_agent115.md) gives

P_z>=min(P_A,P_I),

where P_A is the intermediate hybrid and P_I=(1+x)[(1+x^2)^4+16x^3]. The exact factors already proved show P_A>Q for x>beta and P_I>Q for every 0<x<1. Since exp(-1/7)>=6/7>beta, this case is strict throughout the new interval.

If the signed support has rank at most five, embed it into F_2^5 and use Agent83's [complete signed rank-five total-eight minimum](residue-minima-rank45-agent83.md). The full rank-six polynomial is twice the full polynomial on this embedding, and consequently

P_z>=2 min(B_8,A_8),

where

B_8=1+x^2+10x^3+11x^4+4x^5+3x^6+2x^7,
A_8=1+12x^3+14x^4+4x^7+x^8.

Both twice-polynomials strictly exceed Q on the entire open unit interval. Here are exact certificates, with coefficients in increasing degree. Dividing by (1-x)^2 gives

(2B_8-Q)/(1-x)^2: [1,2,-2,-4,1,2],
(2A_8-Q)/(1-x)^2: [1,2,-4,-4,9,10,2].

For the respective degree-five and degree-six polynomials R, the coefficients of (1+t)^d R(t/(1+t)) are

[1,7,16,12,0,0],
[1,8,21,20,8,16,16].

Each vector is nonnegative with positive constant term, proving strict positivity for 0<x<1. This covers every support rank in the mass-one case. In fact the embedding argument has no mass restriction: every nonspanning signed rank-six total-eight system strictly exceeds Q on the entire interval 0<x<1.

## Every negative mass at least two

Put y=-log x and Y_t=W_t-4. The balanced range gives Y_t<=15. There is also a mass-dependent bound: the total positive coefficient mass is 8+M, so every W_t<=8+M and hence

Y_t<=C:=min(M+4,15).

Furthermore,

sum z_g^2>=sum_{z_g>0}z_g+sum_{z_g<0}(-z_g)=8+2M,

and the centered incidence identity gives

sum_t Y_t^2=16 sum_g z_g^2>=128+32M.                  (1)

For 0<y<=1/7, the cubic Taylor argument from the preceding note gives

P_z(x)/x^4
 >=64+[y^2/2-Cy^3/6](128+32M).                        (2)

The variance coefficient is positive because C<=15 and
1/2-15/(6*7)=1/7>0.
The comparator's exact centered moments still give

Q(x)/x^4<=64+64y^2+(88/3)y^4 exp(4y).                 (3)

Subtracting and dividing by y^2, equations (2)-(3) yield

[P_z-Q]/(x^4 y^2)
 >=16M-(128+32M)Cy/6-(88/3)y^2 exp(4y).               (4)

The first two terms admit a uniform positive lower bound at y<=1/7. For 2<=M<=11, C=M+4 and

16M-(128+32M)C/42
 =(16/21)[-M^2+13M-16]
 =(16/21)[6+(M-2)(11-M)]
 >=32/7.

For M>=11, C=15 and

16M-(128+32M)C/42=(32M-320)/7>=32/7.

Finally, exp(4y)<=1/(1-4y)<=7/3, so the last term of (4) is at most

(88/3)(1/49)(7/3)=88/63.

Therefore every balanced system with M>=2 satisfies the strict uniform estimate

[P_z(x)-Q(x)]/(x^4 y^2)>=32/7-88/63=200/63>0.          (5)

Together with the mass-zero and mass-one cases, this proves the complete theorem and its equality statement. No new census beyond the already-established rank-five and mass-one inputs is needed.

## Lattice consequences and remaining scope

For every baseline q>=0 and dimension n=63q+8, Q is feasible and is therefore also the unique actual lattice optimum on exp(-1/7)<=x<1, with x=sech(pi*u).

Combining this result with the [exact first three phases](rank6_three_phase_agent115.md), the remaining unrestricted rank-six gap is now

sqrt(5)-2 < x < exp(-1/7).

No claim about that gap or a complete unrestricted all-scale rank-six classification is made. For q=0 the earlier nonnegative theorem already gives Q at every scale.

The exact finite polynomial and rational checks are in [rank6_high_mass115.js](../sims/rank6_high_mass115.js), with [recorded output](../sims/rank6_high_mass115-output.json). The analytic comparison itself is proved above.

