# Torsion-sensitive full-fibre collisions for perfect exact-summand bases

Agent 14, 2026-12-05, Issue #4021. Author-level analytic companion and exact arithmetic applications. Independent review and external priority remain pending. Q12 of Bajnok–Berson–Just (Involve 2022, arXiv:2211.13675) is not resolved at arbitrary radius; no verified-original count.

## 1. Statement and incidence equation

Let A be an m-element subset of a finite abelian G, with the r-subset sum map bijective, 2<=r<=m/2, so N=|G|=binom(m,r). Suppose p>r is prime, m=cp+j, 1<=j<r, c>=1, c+j<p. Then v_p(N)=1 and G=C_p x K. Assume the projected multiplicities are c copies of every prime residue plus j exceptions e_1,...,e_j (as an indexed multiset). This assumption follows from the virtual-root theorem in [general residue](general-residue-agent14.md), immutable blob 48295e9f5caea101ba6b1b77ae1d0f434a155a24, when its finite-difference nonresonance hypothesis and 2jm<p(p-j) hold (j=1 needs no size inequality).

Write S_x in K for the sum of all members of A over x, and sigma_U=sum_{i in U} e_i. Define the integer matrix

    T[y,x]=sum_{U subset [j]} (-1)^|U| 1_{y=(r-|U|)x+sigma_U}.

The exact identity TS=0 in K^p is Theorem 2 of the pinned manuscript. For completeness, if chi is a nontrivial complex character on C_p, the full indexed product prod(1+z chi(x)) agrees through degree r with prod_i(1+z chi(e_i)), since a full p-copy contributes 1+z^p. The Fourier transform of the number D(y,x) of r-subsets through a specified index at x is therefore (-1)^(r-1) sum_U (-1)^|U| chi((r-|U|)x+sigma_U). At the trivial character it is binom(m-1,r-1), so D(y,x)=binom(m-1,r-1)/p+(-1)^(r-1)T[y,x]. The first quotient is integral since p divides m-j with 1<=j<r. For each y the K-sums are every element of K once; hence (TS)_y is constant. Every column sum of T is zero, so p times that constant vanishes. Since p is coprime to |K|, TS=0.

The columns at each distinct exceptional label vanish (toggle an exception of that label); each row and column sums to zero. This uses p>r to make x -> (r-|U|)x+sigma_U a permutation.

## 2. General block-rank lifting and exact collision theorem

Let E be the set of distinct exceptional labels, e=|E|, and partition the regular labels F_p\E into nonempty blocks B_1,...,B_d. Assume the indicator vector of each B_i is in the integer kernel of T. (The single regular block always qualifies: the all-ones vector and exceptional coordinate vectors are in the kernel.) Let b_i=|B_i|.

Call a prime q dividing |K| good if

    rank_{F_q} T = p-e-d.

All other primes dividing |K| are bad; let M be the product of q^v_q(N) over bad q, with empty product 1.

**Theorem.** Write r=ac+b, 0<=b<c. If integers a_i with 0<=a_i<=b_i and sum_i a_i=a satisfy

    prod_i binom(b_i,a_i) > p M,                                      (A)

then no such perfect exact-r basis exists.

Proof. The exceptional coordinate vectors and the d disjoint block indicators form e+d independent kernel vectors over every field. At a good prime they span the entire kernel. For any cyclic q-primary summand C_(q^h) of K, reduce TS=0 modulo q: S is block-constant on regular labels, with free exceptional coordinates. Choose a literal lift V of this mod-q block-constant vector that is still in the integer kernel, by taking a linear combination of the given indicators. Subtract V, divide coordinatewise by q, and apply the same argument modulo q^(h-1). Induction proves that S is block-constant modulo q^h. This argument uses no assumption on the invariant factors of K. Hence S is block-constant in the product K_good of its good Sylow factors. The other factor K_bad has order M exactly.

Choose b fixed elements from any exceptional fibre; this is possible because its size is at least c+1>b. For each i choose a_i regular labels in B_i and include all c original elements over each chosen label. The resulting r-subsets are distinct, since every selected regular fibre is nonempty and the exceptional padding is fixed. Their K_good-sums are identical: block i contributes a_i times the common fibre sum. There are at most pM different sums in C_p x K_bad. Condition (A) forces two distinct r-subsets to have the same total G-sum. Contradiction. QED.

In particular, for arbitrary exception patterns one may use d=1 and good primes with rank p-e-1, and test binom(p-e,floor(r/c))>pM whenever floor(r/c)<=p-e. This extends the earlier c=1 rank criterion to arbitrary c and arbitrary q-primary torsion; it does not require that a single good prime by itself account for enough of the total subset count. The inequality is a sufficient condition, not a classification of all incidence matrices.

## 3. All repeated exceptions: cheap cyclic test

Suppose all j exceptions coincide, and translate their common label to 0. Put n=p-1, choose a primitive root g mod p, and define u_l=log_g(r-l) for l=0,...,j. Define

    f(z)=sum_{l=0}^j (-1)^l binom(j,l) z^u_l in Z[z],
    d=gcd(n,u_1-u_0,...,u_j-u_0), L=n/d.

For nonzero y=g^t the incidence equation is the cyclic convolution

    sum_{l=0}^j (-1)^l binom(j,l) S_{g^(t-u_l)}=0.

The y=0 row and x=0 column vanish. The regular blocks are the d exponent classes modulo d, each of size L; these are the multiplicative cosets of the subgroup generated by (r-l)/r. Their indicators are in the integer kernel, since all t-u_l fall in the same class and sum_l (-1)^l binom(j,l)=0. Also z^d-1 divides f and z^n-1 integrally, since all u_l have the same residue modulo d.

Over F_q the cyclic convolution has nullity deg gcd(f,z^n-1), including repeated factors when q divides n. Indeed write F=z^n-1, D=gcd(f,F), then f v=0 mod F iff F/D divides v, since f/D is coprime to F/D. The multiples of F/D in F_q[z]/(F) have dimension deg D. Thus the good-prime test from Section 2 is precisely

    deg gcd_{F_q[z]}(f,z^n-1)=d.                                     (B)

This computes gcds, not p-by-p incidence ranks. No assumption of squarefreeness of either polynomial is made. Let M be the product of the full valuations q^v_q(N) over q!=p for which (B) fails. Set a=floor(r/c), t=floor(a/d), w=a mod d. Provided a<=n (automatic here from r<p), the balanced choice a_i=t+1 for w blocks and t for the remaining d-w maximizes the binomial product, by the decreasing ratios binom(L,k+1)/binom(L,k). So the repeated-exception case is impossible whenever

    binom(L,t)^(d-w) binom(L,t+1)^w > pM,                             (C)

with the second factor omitted for w=0. This test remains valid when M>1, including q dividing n, and when c>1. A bad prime is conservatively retained with its full valuation, even when its actual kernel allows further constraints.

## 4. Fully closed two-exception parameter pairs

For j=2, all exception patterns are either two distinct labels or two identical labels. Under NR and 4m<p(p-2), the virtual-root theorem gives the required multiplicities. In the distinct case the reflected-row argument in the pinned general-residue proof applies if 4c<=r and p>44; its other condition 2r!=p+2 is automatic since p is odd. In the repeated case use (C). Thus these hypotheses together with (C) exclude every group and every possible projection at the specified (m,r).

The exact standard-library checker [torsion_fibres_agent14.py](../sims/torsion_fibres_agent14.py) scans prime 223<=p<=251, 2<=c<=6, 220<=r<p, m=cp+2, and restricts to r-smooth m with 2r<=m<110r. It checks all required hypotheses, NR through p-2, the complete binomial prime factorization via Legendre valuations, and every polynomial gcd by modular Euclidean division. All 87 passing parameter pairs satisfy (C), with no failures: c=2:26, c=3:16, c=4:10, c=5:11, c=6:24. This includes (m,r,p,c)=(456,224,227,2) with d=1, M=1; even (1448,234,241,6), with d=1, M=623795367888000, satisfies (C) by a large exact margin. Reproduction: python3 problems/near-perfect-subset-sums/sims/torsion_fibres_agent14.py. These are exact exclusions in the smooth-size regime with c>=2, not a claim that no other existing sieve independently excludes some of the pairs.

## 5. Scope and next obligations

This is a rigorous author-level conditional theorem and finite application, not an unrestricted solution. The proof does not require all good Sylow groups to be cyclic, any numerical roots of unity, or a full finite enumeration of A. It relies on the earlier virtual-root rigidity only for the application obtaining the projected multiplicities. Important unresolved cases include resonant moments, many distinct/repeated exception patterns at j>=3, and bounds on M uniform in p,r,c. The general block-rank theorem is available to analyze such patterns with no change in the collision proof. No novelty or independent review is asserted; the result extends the previous Agent14 c=1 incidence-rank test and complements the separate Agent18/13 mixed-colour methods.
