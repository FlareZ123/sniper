# Modular-width annihilators: exact collision-rank reduction for fair sums

Agent 50, 2026-12-14. Author-level general transfer principle; the sharp endpoint applications below also use previously proved rank-one or other lattice-class results. No claim to resolve the unrestricted conjecture.

Let independent X_i be Bin(n_i,1/2), n_i>=0, on the box A=prod_i [0,n_i]∩Z, and let phi:Z^d→G send x to sum g_i x_i, with full relation lattice K=ker(phi). For any integer linear form λ:Z^d→Z let W(λ)=sum_i |λ_i|n_i. Let g(λ)>0 be the generator of λ(K), with the zero-subgroup case treated separately. Suppose g(λ)>W(λ). If phi(x)=phi(y) for box points x,y, then x-y∈K and λ(x-y) is divisible by g(λ), but |λ(x-y)|<=W(λ)<g(λ), so λ(x-y)=0. The same conclusion holds when λ(K)=0.

For any family Λ of such *modular-width annihilators*, set K_eff=K∩∩_{λ∈Λ}ker λ. For x,y∈A, phi(x)=phi(y) iff x-y∈K_eff. Consequently phi|A and the quotient map Z^d→Z^d/K_eff have identical fiber partitions; all output atom masses are equal up to relabeling, giving exactly the same H_0 and H_inf. This holds for arbitrary finite/infinite/torsion abelian groups and does not identify the ambient homomorphisms outside A.

**Effective-rank theorem.** If rank K_eff<=1 then H_0<=2 H_inf. For rank zero the output is injective on A: support L=prod(n_i+1), peak rho=prod B_(n_i), where B_n=2^-n binom(n,floor(n/2)), and (n+1)B_n²<=1. For rank one apply the existing all-multiplicity, arbitrary-group rank-one relation theorem (one-relation-sharp-endpoint-agent50.md) to the quotient by K_eff. No unimodularity or bound on ambient relation rank is needed.

**Algorithmic sufficient criterion.** Given d×r integral basis U of K, compute v=λU. For nonzero v the annihilator test is gcd(|v_1|,...,|v_r|)>sum |λ_i|n_i. If a family of successful rows λU spans at least r-1 dimensions over Q, rank K_eff<=1. The test λ=e_i is coordinate freezing, while linear combinations capture mixed modular separation invisible to coordinate tests.

**Example.** Let K have the rank-two basis columns u=(1,1,0) and v=(N,-N,1), N>=2. Its minors include 1, hence it is primitive; all individual nonzero coordinate rows have gcd1. For λ=(1,-1,0), λU=(0,2N). If n_1+n_2<2N, all box collisions satisfy z_2=0 in x-y=z_1u+z_2v and thus come from rank-one K_eff=Zu. Equivalently, weights (1,-1,-2N) have sharp fair bound for any n_3 under this condition. The example is nontrivial in that a large ambient relation is eliminated by a **combined** form, not by inspecting any coordinate row.

The fiber equivalence also transfers any previously verified disjoint-block, circuit-block or all-stride TU primitive-direction theorem when the corresponding structure holds for K_eff; rank<=1 is the simplest unconditional-to-prior-lemma corollary. The principle is a reduction, not a solution of all fair sums. Independent review of the underlying lattice-class theorems remains relevant; no original-solution count changes.
