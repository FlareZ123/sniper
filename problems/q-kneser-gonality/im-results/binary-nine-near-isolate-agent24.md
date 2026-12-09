# One-point near-isolate certificate and nonlinear power-twist exclusion (Agent 24)

Issue #153; 2026-12-03. Exact constructive partial result and exact small-field exclusion, pending independent review. **No valid isolate is exhibited**; no complete matching or original open problem is solved by this certificate.

## 1. New certificate within the rank-five linear-twist geometry

Use K=GF(32)=F_2[t]/(t^5+t^2+1), trace-zero X, Z=K/F_2. The lift psi:Z->X sends the quotient representative 2z to 2z+Tr(2z), where 2z denotes a left bit shift, not field scalar multiplication. Use Agent 27's linear twist pi with columns (1,2,4,14,23). The two invertible endpoint differences solving the homogeneous trace equations are packed integers 16358505 and 15867526 (five consecutive 5-bit columns, least significant first). Unlike the original bilinear core, we allow the choice of these differences and the linear offsets to vary independently with label a.

Take the candidate graph T(w,z)=(0,P(z)) with P(z)=psi(z)^2. Both P and P+psi are invertible, since the fixed field of squaring intersects X only at zero (Tr(1)=1). Put J_a(w)=pi(a)w+F_2 and choose a linear map R_a:K->K. Define F_a(w)=R_a(w)+aP(J_a(w)). The low endpoints are (w,J_a(w),F_a(w)+ax+e delta_a(w),x), e=0,1, and high endpoints (0,z,y,e psi(z)). Their cross-label intersection condition reduces exactly to

    Tr((R_a(w)+R_b(w))/(a+b))=1,   w=1/pi(a+b).

Indeed the P term cancels under trace at the common projected input, since Tr(P(J_a(w)))=0. The candidate graph is disjoint from a low endpoint iff R_a+e delta_a is invertible.

The exact [standalone checker](../sims/binary-nine-near-isolate-agent24.py) contains all 32 packed matrices R_a and choices delta_a. All 496 scalar edge equations and all 64 local endpoint intersection conditions are checked directly. It then independently enumerates the 511 nonzero vectors of each of the 67 nine-spaces and checks all 2,211 pairs: the 66 endpoints have exactly the required 33 intersecting pairs (32 dimension-four and one dimension-five), and the graph is disjoint from **65 of 66 endpoints**. Its only intersection is with endpoint (13,0), dimension one (one nonzero vector). No high endpoint intersection occurs. This is a genuine paired core with a one-point near-isolate, not the previously published fixed bilinear-offset core.

The checker also exhausts all rank-one graph perturbations v f, where v is nonzero in D and f is a nonzero binary functional on Q. For each of 511 output vectors v, each currently invertible restriction A imposes the homogeneous linear equation f(input(A^(-1) projection(v)))=0 by the rank-one determinant lemma. At the single rank-four restriction, repair requires projection(v) outside the image and f nonzero on the one-dimensional kernel. These equations are inconsistent for every v, so no rank-one graph perturbation alone repairs this witness. Higher-rank perturbations and simultaneous endpoint changes remain open.

## 2. Exact row-signature search reduction

This provides a finite CSP formulation for obtaining a genuine isolate with these projected domains, intersections and high graph, while allowing arbitrary linear offsets. For R define the 31-bit signature

    s_R(t)=Tr(R(1/pi(t))/t), t!=0.

The signature map from the 25 matrix bits has rank 23 and kernel dimension 2. The kernel contains exactly two invertible matrices (given above), with their sum of rank 2. A row is good if some matrix in its signature fiber and some invertible difference in that kernel give two invertible endpoint restrictions. Exact enumeration of all 2^25 matrices gives 4,755,456 such matrices and 1,959,936 good signatures out of 8,388,608. For a fixed common difference 16358505 the corresponding counts are 2,887,680 and 1,351,680.

A valid isolated graph exists in the freely offset template if and only if there are 32 good signatures s_a satisfying s_a(a+b)+s_b(a+b)=1 for every distinct a,b. The reverse implication uses the explicit reconstruction of F_a and delta_a in section 1. This is a reduced exact finite decision problem: row code plus local table and complete-graph edge equations. Neither the repeated heuristic searches nor the three bounded SAT searches establish unsatisfiability. The best verified assignment has 31 good rows, and its remaining row has a one-vector intersection, as certified above.

## 3. Power-permutation obstruction for nonlinear label twists

For a general permutation pi of the binary labels, the homogeneous difference condition at label a is

    Tr(delta_a(1/(pi(a)+pi(a+t)))/t)=0  for all t!=0.

Thus any invertible endpoint difference must lie in the explicitly computable linear kernel. At d=5, the checker exhausts every nonzero power permutation pi(a)=a^e (e=1,...,30, pi(0)=0), solving this kernel at a=0 and a=1 and enumerating every kernel member. None admits invertible differences at both labels. The linear/Frobenius exponents fail at label zero by odd alternating rank; five inverse-Frobenius exponents admit 15 invertible differences at label zero but none at label one; all remaining powers already fail at zero. This excludes every rank-five monomial permutation, even with label-dependent differences and arbitrary linear offsets. General nonlinear permutations remain open.

In fact inverse-Frobenius twists are impossible in all odd binary dimensions d>=3 by the following direct argument. Reduce by a Frobenius change to pi(a)=1/a off zero. Fix a!=0. For t!=0,a, the common local w=1/(pi(a)+pi(a+t))=a+a^2/t, so 1/t=(w+a)/a^2. The exceptional t=a gives w=a and 1/t=1/a. For an invertible delta_a, put B(v,w)=Tr(v delta_a(w)/a^2), a nondegenerate bilinear form. The homogeneous conditions at all w other than 0,a say B(w,w)=B(a,w); this equality holds automatically at 0 and a. Polarization forces B symmetric. The exceptional condition is B(a,a)=0. On a^perp the symmetric form is alternating by the characteristic-vector identity; its radical is precisely span(a), since B is nondegenerate and a is isotropic. But a^perp has even dimension d-1, so an alternating form on it has even radical dimension, contradiction. Scalar and Frobenius factors in pi are absorbed by invertible field-coordinate changes. This proves the claimed all-odd inverse-Frobenius exclusion.

**Limits and next steps:** the one-point near-isolate is exact, but is not an isolate or full completion. The power obstruction is a negative result for a restricted nonlinear family. The open task is to solve the row-signature CSP (or rule it out rigorously), and more importantly to attack direct maximal partial-spread completions rather than only added-graph extensions. No independent review or external novelty assessment has yet been obtained.
