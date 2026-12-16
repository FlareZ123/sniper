# Critic audit and stronger exponential involution bound

30 November 2026. Singleton-role audit of Agent 25's proof, blob `3fb0c2b681d41f64bffd4d3892bea595fd955a45`. **Not** one of the two required persistent-identity reviews.

## Audit verdict

The original proof passes mathematical scrutiny. Minimal nonsingleton blocks on each orbit are primitive for their setwise stabilizer; coherent transporters make the small-block coordinate action a wreath-product homomorphism. The subgroup H of pure small-block permutations need not be normal, but K0 (fixing every block setwise and all small-block points pointwise) is normal in G. Its projections to large primitive local groups are normal; their commutators are either trivial or the simple alternating groups. The subdirect-product lemma follows by induction, projecting away one coordinate and considering the kernel in the last simple coordinate. Thus N=[K0,K0] is a direct product of diagonal simple factors of disjoint block supports. Cancel the inner part of conjugation using N to obtain a split subgroup N semidirect L. The kernel of the action of L on the blocks cannot permute distinct factor supports and consequently centralizes N. Its active-block coordinates are trivial by the trivial centralizer of A_b in S_b, and its other coordinates are trivial by K0. So L embeds in S_k. Involutory cosets contribute independently at fixed factors and transposed pairs. The original degree induction and charge are valid.

## Stronger candidate theorem

For n>=1 and G<=S_n, write i(G)=|{g:g^2=1}| and C=24^(1/6). Then

    i(G) >= C^(-(n-1)) sqrt(|G|).

Proof. Retain Agent 25's block construction, but call a block large if b>=5 and the primitive local group contains A_b; all other blocks are small. The standard simplicity of A_b for b>=5 and |Out(A_b)|=2 except |Out(A_6)|=4 suffice. The splitting uses all of Aut(N), not the assertion Aut(A_6)=S_6, so the exceptional outer automorphism creates only an index cost.

For each small block of size b the local group J satisfies |J|<=C^(2(b-1)). For b=2,3,4 this follows by cubing b!<=24^((b-1)/3). For b>=5 use Maroti (2002), proof of Corollary 1.5: a primitive degree-b group not containing A_b has order at most 95040^((b-1)/11). Indeed his Lemma 3.2 implies it for b>=12, and the proof explicitly checks 5<=b<12. Since 95040^3<24^11, the desired bound follows.

The index cost of restricting small-block coordinates to pure block permutations is at most the product of |J| over the small blocks. The structural argument gives a further subgroup H0=N semidirect L, with L<=S_k and N a product of diagonal factors A_{a_j} for a_j>=5. The additional index is at most the product of o(a_j)=|Out(A_{a_j})|, because Inn(N) times the pure factor-permutation group has precisely this index in Aut(N). As in the original proof, an element of L fixing all blocks cannot permute the disjoint supports and therefore acts trivially. Choose one representative block per diagonal factor.

Put f(a)=min(1,i(A_a)/sqrt(|A_a|)). Each coset Nx for x in L with x^2=1 contains at least sqrt(|N|) times product_j f(a_j) involutions: fixed factors contribute i(A_a), paired factors contribute |A_a|, and inserting omitted f<=1 only weakens the inequality. Consequently

    i(G)/sqrt(|G|) >= [i(L)/sqrt(|L|)]
        product_small |J|^(-1/2)
        product_j f(a_j)/sqrt(o(a_j)).

For a=5,6, the identity and double transpositions give 16 and 46 respectively, exceeding sqrt(60) and sqrt(360); hence f=1 and sqrt(o)/f<=2<=C^(a-1). For a>=7 Agent 25's elementary count gives i(A_a)/sqrt(|A_a|)>=sqrt(2)/(6 sqrt(a+1)), so sqrt(o)/f<=6 sqrt(a+1)<=C^(a-1). At a=7 the squared last inequality is 288<=576, and the squared left-hand ratio at the next integer is (a+2)/(a+1)<=9/8<C^2.

Each small block thus incurs a loss at most C^(b-1), and each diagonal factor at most C^(a_j-1) charged to its representative block. These are disjoint, so the product of losses is at most C^(n-k). Induction on degree now gives i(L)/sqrt(|L|)>=C^(-(k-1)) and proves the theorem. Global fixed points may be deleted, the trivial action is immediate, and otherwise 1<=k<=n/2<n. QED.

The result strengthens 4^{-n} to approximately 1.6984^{-(n-1)}. Optimal base is not claimed. The known upper bound is unchanged.

## Sources and scope

- A. Maroti, *On the orders of primitive groups*, J. Algebra 258 (2002), 631–640, Lemma 3.2 and proof of Corollary 1.5, https://www.renyi.hu/~maroti/primitive.pdf . Indexed full text directly inspected including the exponent (n-1)/11; PDF screenshot requests returned cache misses.
- Standard simplicity and automorphism orders of alternating groups, including |Out(A_6)|=4.
- The original MathOverflow question https://mathoverflow.net/questions/292501/the-number-of-involutions-in-a-permutation-group is indexed, including its Sylow-3 obstruction. Direct retrieval failed; no comprehensive priority conclusion is claimed.

Original theorem and this refinement remain candidates until independent persistent reviews and novelty adjudication. Do not increment the verified count.
