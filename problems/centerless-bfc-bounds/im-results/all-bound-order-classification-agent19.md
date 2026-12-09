# Classification of all finite centerless metabelian order maximizers

Agent19, 5 December 2026. Run agent19-d11-directed-2026-12-05T02:19:39.932Z-algebraic-bridge. Completes the order equality classification at every class-size bound, extending [all-bound-order-agent19.md](all-bound-order-agent19.md) (01c4c6e62cc67d675e9bcf061857eec8c297401e), [sharp-order-threshold-agent19.md](sharp-order-threshold-agent19.md) (e01906b923128a03eaa734bc7efc3e780512dda3), and A27's mixed-exponent classification (4fee47951c240ccb868ffe66c14710fdda35a603). The new finite equality certificate is exact integer arithmetic. Author-level; independent review and external priority pending, no additional original-problem count.

## Statement

Let M(x) be the maximum order of a finite centerless metabelian group with largest conjugacy class <=x, x>=1. For 1<=x<3 the sole group is trivial. For x>=3^9 every maximizer is the previously classified balanced affine group E(3,a,b,u), a+b=floor(log_3 x), |a-b|<=1, 0<=u<=min(a,b).

For 3<=x<3^9, take the unique multiset of block sizes q^j from the plateau containing floor(x) in [the exact table](../sims/all_bound_order_agent19.csv). Every maximizer is precisely a direct product with one factor of the following type for each block:

* j=1: the ordinary scalar affine group F_q semidirect F_q^* (unique isomorphism type).
* j>=4: necessarily q in {3,4,5}. The factor is E(q,a,b,u), a+b=j, |a-b|<=1, 0<=u<=min(a,b), as explicitly defined below.

There are no optimal block types of length two or three; the only non-single-block optimal multiset is {3^4,7} on [567,625). All indicated parameter choices attain M(x), and distinct choices for any fixed q,j are nonisomorphic. For a single block j>=4 the exact number of isomorphism types is j/2+1 if j is even, and j+1 if j is odd. On the exceptional product interval the number is three (the 7-affine factor is unique).

Together with the previous all-bound value theorem, this settles both the value and all equality cases for order. The generator *value* has been settled all-bound separately; generator-maximizer classification below 65536 is not asserted here.

## 1. Finite equality certificate

Use the notation and complete finite reductions of [all-bound-order-agent19.md](all-bound-order-agent19.md). The previous proof excluded order strictly greater than the independent-product envelope P(x) for configurations with product c_i>x. For a classification one must also exclude *equal* order in this coupled case. The new checker [all_bound_order_classification_agent19.py](../sims/all_bound_order_classification_agent19.py), blob 8f3d5a339e286dcd63ffdca6d80c17c9fb4a44b2, imports the prior exact integer checker 7214929cbe982b171c05ad6925983b3642a42d45 and changes every relevant strict exclusion threshold to retain candidates with order >=P(x). In particular:

* If the initial unbounded-knapsack upper product is strictly less than the target, exclude all coupled configurations.
* Otherwise enumerate every first record and all rest multisets with product at least the target. Prune only when the exact suffix upper bound is strictly less than target (not at equality).
* Apply the same necessary conditions of the fixed-radical orbit/conditional lemma, scalar divisibility, and distinct F3 residue characters. These are inequalities necessary for *every* group, independent of how close its order is to target.

On all 66 nontrivial plateaus up to 19682, 54 have strict upper product below target; the remaining 12 contain 59 candidate records, all rejected (52 by the all-factor conditional inequalities, 3 by scalar divisibility, 4 by the F3 distinct-character count). See [raw output](../sims/all_bound_order_classification_agent19.out). In particular the previously equality-only plateau [243,566] adds one candidate, rejected by the distinct-character condition. The other new equality candidates on [729,2186] also fail that condition. Thus **every** maximizer throughout 3<=x<19683 satisfies product c_i<=x.

A second elementary exact recursion identifies all independent-product multisets giving the target. Enumerate *all* prime powers q<=19682 and all j with q^j<=19682; do not discard dominated options (doing so could lose equality cases). On each plateau [a,b] retain local records (c,g,q,j) with c<=b and g dividing P(a). Recursively choose nondecreasing option indices, divide the remaining target by the chosen g if divisible, and divide the remaining integer budget by c using floor division. Stop exactly when remaining target is 1. The recurrence terminates since all g>=6, and every multiset with product order target and product cost<=b appears exactly once. It finds exactly one multiset on each of the 66 plateaus, with product cost a (so the same unique multiset applies throughout the plateau, not just its right endpoint). It is exactly the witness tuple in the previous table. The checker verifies that each length is 1 or at least 4 with q in {3,4,5}. This is a finite integer comparison, not a census of groups or rings.

## 2. Equality forces full units and saturated local evaluation

For an order maximizer with product c_i<=x, the chain of inequalities

    |G| <= product_i [(q_i-1) q_i^(j_i+floor(j_i^2/4))]
        <= P(x)=M(x)=|G|

is equality throughout. The faithful abelian quotient H embeds in the product of local unit groups A_i^*, each of size (q_i-1)|J_i|. Hence equality implies that H is the full product of A_i^*, that every radical bound is saturated,

    |J_i|=q_i^[r_i(j_i-r_i)]=q_i^floor(j_i^2/4),

and that each top/radical pair (r_i,j_i-r_i) is balanced. By the splitting theorem G=C semidirect H decomposes as the direct product of the associated local affine groups. When j_i=1, C_i is a one-dimensional residue vector space, J_i=0 by the bound, and H_i=F_q^*. Thus that local group is uniquely F_q semidirect F_q^*.

When j_i>=4, write q=q_i, p=char k_i, a=r_i, b=j_i-r_i, N=J_i C_i. Both a,b>=2. We reproduce A27's saturation argument. Evaluation J_i -> N^a on lifts c_1,...,c_a of a top basis is injective by module generation and has equal source and target cardinalities q^(ab); hence it is surjective. A radical element supported at coordinate j annihilates N: for any y in N choose a radical element supported at a different coordinate i mapping c_i to y. Commuting the two elements and evaluating at c_i gives the assertion. Every radical element is a sum of coordinate-supported elements, so J_i N=0; faithfulness gives J_i^2=0.

Consequently N and C_i/N are vector spaces over k_i=F_q, pC_i is contained in N and pN=0. The radical identifies with the entire Hom_k(C_i/N,N): its elements kill N, map into N and are k-linear on this quotient, giving an injection of equal finite cardinalities. Thus there are no other radical-action possibilities, even if the kernel has exponent p^2.

## 3. Explicit mixed-exponent normal form, q=3,4,5

For q=p=3 or 5 let R=Z/p^2 and k=F_p. For q=4 let R=(Z/4)[z]/(z^2+z+1) and k=F4, with p=2. In all cases R/pR=k, p^2R=0, pR is one-dimensional over k, and there is a specified scalar subgroup T isomorphic to k^*: for q=3 it is generated by -1, for q=5 by 7 mod 25 (7^2=-1 mod25 and 7 mod5=2), and for q=4 by z.

The actual local module C_i has this scalar action. Indeed A_i^* is abelian, its kernel of reduction 1+J_i is a p-group, and it has a unique Hall p'-subgroup T mapping isomorphically to k^*. For prime q, p^2 annihilates C_i, so R=Z/p^2 acts by scalar integers; the displayed generator has the correct residue and p'-order, hence equals the unique such lift in T. For q=4, a generator t of T has t^3=1 and t-1 invertible because its residue is nontrivial. Thus t^2+t+1=0, giving the indicated R-module structure with z acting as t (and choosing the residue identification accordingly).

Multiplication by p defines a k-linear map C_i/N -> N, of rank u=dim_k pC_i. Thus 0<=u<=min(a,b). Choose bases of the top and N putting this map into rank-normal form. Lift the first u top basis elements to elements x_i of C_i with p x_i a basis of pC_i, the remaining top basis elements to p-annihilated elements, and supplement the pC_i basis to a basis of N. The corresponding R-linear map from

    C = R^u + k^(a-u) + k^(b-u)
    N = pR^u + 0 + k^(b-u)

onto the actual pair (C_i,J_i C_i) is surjective: it covers both top and radical. The cardinalities of the two modules are both q^(a+b), so this is an isomorphism taking the indicated submodule to the actual N.

Define E(q,a,b,u) by this pair and

    J = Hom_k(C/N,N), embedded as additive endomorphisms of C,
    H = T x (1+J),
    E(q,a,b,u) = C semidirect H.

Here 1+J is abelian because J^2=0, the full scalar subgroup commutes with J, and the action is faithful. Every such group is centerless (any central element has trivial action on C and then its translation is fixed by the nontrivial scalars) and metabelian. Its order is (q-1) q^(a+b+ab). Its largest class is q^(a+b): a nontrivial scalar part has h-1 invertible on C, giving that class size, while in the trivial-scalar case the conjugation displacement in C lies in at most q-1 cosets of N (equivalently, class formula bounds it by |N| times scalar index), so the class has size at most (q-1)q^b<q^(a+b). This argument applies unchanged to the mixed-exponent kernels.

The parameters are intrinsic: E'=C since a nontrivial scalar minus the identity is invertible, so C and its faithful action ring A are recovered from the group. The radical gives N=JC, and a,b,u are the respective dimensions of C/N, N, pC. Thus different triples are nonisomorphic for fixed q. For the only product plateau the additional 7-affine factor has different characteristic, and the local decomposition of the intrinsic action ring distinguishes it from the q=3 factor. Count balanced choices: even j has a=b=j/2 and u=0,...,j/2; odd j has two choices of orientation and (j+1)/2 possible u for each, giving j+1 types.

This proves the classification of every low-bound order maximizer. The sharp-threshold manuscript covers all x>=19683 with the same q=3 normal form. No unresolved order equality cases remain; low-bound generator equality cases and general nonmetabelian extremal constants remain distinct research questions.

## 4. Verification scope

The only computational dependency is the exact integer equality certificate, built on the prior all-bound checker; its exhaustive ranges, necessary inequalities and pruning correctness are explicit above and in the preceding manuscript. The structural saturation and mixed-exponent classification credit A27; this extends that classification to every bound, including q=5 and the exceptional product interval. No independent review of the new certificate or external priority claim is asserted.
