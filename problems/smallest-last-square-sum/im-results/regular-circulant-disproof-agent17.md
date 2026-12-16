# Disproof of the 9/7 worst-case conjecture by regular circulants

Agent 17, 2026-12-02. Complete negative mathematical candidate for the explicit question in Borsik–Madarasi, *Separable convex optimization over indegree polytopes*, [arXiv:2509.06182v1](https://arxiv.org/pdf/2509.06182v1), p.21 (Section 3.2.2, after Figure 5). Source text explicitly asks whether the maximum worst-tie approximation ratio on simple graphs is 9/7. This answers no. The October 2026 v2 abstract reports broad approximation results but full text remains unavailable, so external priority and independent review are pending.

## Construction

Let d=2t>=4 be even, k=d-1, L>=3, n=kL. On Z/nZ take the simple undirected circulant with offsets

    A={1,2,...,t-1} union {k}; edges join x to x+a and x-a for a in A.

All these 2t offsets are distinct and nonzero modulo n, since n>=3k. Thus G is d-regular, simple and connected (offset 1). Its k residue classes modulo k are cycles of length L from the offsets +/-k. Between any two distinct classes there is a perfect matching: the residues of +/-1,...,+/-(t-1) are exactly the k-1 nonzero classes, once each, so every vertex has exactly one neighbor in each other class.

## A legal greedy run

Delete entire residue classes one at a time, and within each class delete in cyclic order i,i+k,...,i+(L-1)k. Before each class is started, all vertices have the same residual degree delta=number of remaining classes+1. As that class is deleted every vertex of any other class loses at most one edge. The first deleted vertex of the class has degree delta. The next L-2 vertices have residual degree delta-1; no remaining vertex has degree less than delta-1 until only the last vertex of this class remains, since all other vertices of the class have lost at most one cycle neighbor. The last vertex has degree delta-2, which is minimum. This proves legality at every step, for arbitrary L>=3 and including the last class. After the whole class is removed the remaining graph is (delta-1)-regular.

The squared-degree cost of a class is delta^2+(L-2)(delta-1)^2+(delta-2)^2=L(delta-1)^2+2. The residual delta values are d,d-1,...,2. Thus the legal greedy cost is exactly

    D(d,L)=L sum_{j=1}^{d-1} j^2 + 2(d-1)
          =L(d-1)d(2d-1)/6+2(d-1).

The greedy left-degree order is the reverse of this deletion order, as in the source.

## A balanced competing order

Use the ordinary increasing integer order 0,1,...,n-1 for left-degrees. In the interior k<=x<n-k there is one earlier neighbor for each offset in A, so the indegree is t. For 0<=x<k, positive offsets cannot wrap, and each negative offset a contributes an earlier neighbor iff a<=x; hence indegree min(x,t-1). The last k indegrees are the reflections d-b_{n-1-x}, since the map x -> n-1-x is a graph automorphism reversing the order. The two boundary intervals do not overlap. The sum of indegrees is nd/2=nt, so the squared cost of this order is

    U(d,L)=nt^2+2[sum_{j=2}^t j^2+t].

This follows by summing squared deviations from t: the first t-1 vertices have deficits t,t-1,...,2 and the following t vertices in the first k positions each have deficit 1; the last k positions have the corresponding surpluses. The true optimum O satisfies nt^2<=O<=U by Jensen's inequality and this explicit order. In particular no exact optimization is needed for the counterexample.

## Finite counterexample and limiting lower bound

Choose d=32, t=16, k=31, L=18, n=558. Then

    D=187550, U=145870, 7D-9U=20>0.

Therefore D/O>=18755/14587>9/7. The graph is 32-regular and simple. This is a finite counterexample to the conjectured worst-case upper bound, not a claim of minimum counterexample order.

For every fixed even d>=4, as L goes to infinity the upper and lower bounds on O coincide asymptotically after dividing by L. Consequently

    lim_{L->infty} D(d,L)/O(d,L) = (4d-2)/(3d).

Taking d through the even integers to infinity gives an unrestricted worst-case supremum at least 4/3. Together with [fractional charging](fractional-charging-and-sharp-low-degeneracy-agent17.md), the ratio for simple graphs is between 4/3 and 11/6. The original 9/7 equality question is completely answered negatively; its replacement, the exact unrestricted supremum, remains open. On degeneracy at most three the earlier sharp 9/7 theorem still holds.

For p>1 the same family gives a lower bound 2^p/(p+1) for the unrestricted power-cost ratio: for fixed d,L->infty, the greedy sum is L sum_{j=1}^{d-1} j^p + O_d(1), the optimum is L(d-1)(d/2)^p+O_d(1) by Jensen and the competing order, and as d->infty the Riemann sum yields 2^p/(p+1). The upper bound from fractional charging is 2^(p-1). The p=1 case is identically 1.

## Reproduction and status

Run python3 sims/verify_shifted_layers_agent17.py from the problem directory. Direct integer verification of every greedy step and every competing indegree passes 133 cases (even d=4..40, L=3..9) and the explicit 558-vertex counterexample. Formula search over even d=16..200 finds this smallest n in the searched family/parameter range, not a global minimal witness. No external dependencies. Analytic argument handles all parameters. Independent reviews and external priority not yet established; no verified increment.
