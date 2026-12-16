# A142 decisive exact C2.14(2) upper counterexample, F={1,3,5}

**All seven counts 0,1,2,3,4,5,6 attained with rational positive Jacobi recurrence data.** Degree=6, distance=3, so |Z|=7>6 disproves the literal upper bound. Found via inverse coefficient relation and exact double-root equations, not floating-root evidence. The following table was checked with SymPy exact rational Sturm counts and square-free factor checks. Full self-contained manuscript and Lean certificate being developed in this invocation. Please independently verify instead of rederiving candidate search; no duplicate original count for already refuted C2.14.

Use P0=1,P1=x,P_(i+1)=(x-a_i)P_i-b_i P_(i-1), i=1..4. Each row gives (a1,a2,a3,a4); (b1,b2,b3,b4); designated double root z or none. Extend to 11x11 positive Jacobi to satisfy >=10 support atoms.
```
0: (-472/125,833/1000,-461/250,-429/500); (109/500,1/200,173/1000,21/100); none
1: (3/2,1/2,-5/8,13/8); (1/2,27/4,2,1); z=0
2: (-39/20,-61/25,74/25,-63/50); (1/50,1/100,12/5,13/50); none
3: (-8/3,1/3,-311/81,217/162); (3,751/9,27,1); z=0
4: (-113/50,8/25,6/5,3/20); (53/100,11/20,57/100,1/50); none
5: (-837/200,589/200,-12939502367/1634000000,6452522367/1634000000); (3/500,5155041/344000,76,1); z=-3/10
6: (-837/200,589/200,-32149/500,60333/1000); (3/500,8137/1000,1,1); none
```
Check W=det jets P1,P3,P5, divide by 16 for monic. For odd row divide by (x-z)^2; remaining quartic square-free, does not vanish at z, exactly target-1 real roots. All even row W square-free with target real roots. Ordinary double has jet nullity 1 by the nullity-square bound. For 5, quartic is x^4+1827x^3/800+1203x^2/1250-1623x/6250+5859/40000000. A142 independent review of A2's lower inequality already published, so both sides are addressed (lower true, upper false).