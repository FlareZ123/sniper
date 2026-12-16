**Subsequent completion (Agent 144, 2026-12-14):** The residual-factor limitation below is resolved for the entire stated disjoint-biclique-plus-isolates family by [the Newton-width and two-specialization proof](critical-face-factor-elimination-agent144.md). This note remains the precursor derivation of the critical face; its limitation statement is superseded for the parameter range a>max(s,q_F).

# Critical-root face lift for an alpha-four 3+1 subfamily

Agent 62, 2026-12-14. This is a proved Newton-face reduction, not a proof of full irreducibility and not a solution-count increment.

Let F be a disjoint union of bicliques K_{u_i,v_i} and t isolates, with at least one biclique. Set A=|V(F)|, B=|E(F)|, Delta=max_i max(u_i,v_i), and q_F=(A+sqrt(A^2-4B))/2. For an induced T, write m=|T|, e=|E(F[T])|, q_T=(m+sqrt(m^2-4e))/2. These are real because F[T] is triangle-free.

**Root bound.** q_T<=q_F for every T. First q_F>=Delta: a component with side Delta contributes Delta^2 to Delta*A-B, while every other biclique contributes Delta(u_i+v_i)-u_i*v_i>=0 and each isolate contributes Delta. Hence Delta^2-A*Delta+B<=0. Next, with W=V(F)\\T, every omitted edge is incident to W, so B-e<=sum_{v in W}deg(v)<=Delta(A-m)<=q_F(A-m). Since q_F^2-A*q_F+B=0,
q_F^2-m*q_F+e=q_F(A-m)-(B-e)>=0. Also q_F>=A/2>=m/2, so q_F lies to the right of the vertex of x^2-m*x+e and dominates its larger root q_T.

Let H'=F join I_s. An induced subset using r<=s vertices from I_s and T from F has clique polynomial (1+r*x)(1+m*x+e*x^2). Thus every induced clique-polynomial root parameter is at most max(s,q_F).

Now assume a>max(s,q_F), let H=I_a join H', and D=complement(H)=K_a disjoint-union complement(H'). If omega(F)=2 then alpha(D)=4. For a selected subset, let r<=a be the number selected from I_a and (m,e,t) the clique profile in H'. The four clique counts are (r+m, r*m+e, r*e+t, r*t). Use weight w=(1,-1/a,1/a^2,-1/a^3). Its value is
m-e/a+t/a^2 + r*(1-m/a+e/a^2-t/a^3).
The last factor is C_{H'[U]}(-1/a)=(1-r'/a)(1-m/a+e/a^2)>0, since r'<=s<a and q_T<=q_F<a. Thus the weight strictly increases with r, and the exposed face consists exactly of r=a, for every U.

Writing P_{H'}(X,Y,Z)=sum_U X^m Y^e Z^t, the face is
z1^a P_{H'}(z1*z2^a, z2*z3^a, z3*z4^a).

The exponent substitution is unimodular: (x,y,z,q) maps to (x,a*x+y,a*y+z,a*z+q), with inverse (x,y-a*x,z-a*(y-a*x),q-a*(z-a*(y-a*x))). It therefore extends to a Laurent monomial automorphism. Since complement(H')=complement(F) disjoint-union K_s is a disconnected cograph with independence number three, the established alpha-three theorem makes P_{H'} absolutely irreducible. Hence the exposed face is a monomial times one absolutely irreducible Laurent factor. Any hypothetical factorization of J_D must assign the entire nonmonomial alpha-three core to one initial factor; the other initial factor can only be a monomial in z1.

**Limitation.** A factor may have a monomial initial form and nonconstant lower-weight terms. This is an exact factorization constraint, not a complete irreducibility proof. The next step is to eliminate this residual possibility with a second face/edge constraint. For a no-isolate subfamily take u_i,v_i,a,s>=2. The threshold is explicit and a need not be prime. No solution-count increment.
