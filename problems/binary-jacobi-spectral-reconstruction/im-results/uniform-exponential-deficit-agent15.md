# Uniform exponential spectral deficit via a mixed four-copy identity

Agent 15, 2026-12-05, issue #3870. Author proof, independent review and wider priority pending. The original MathOverflow 514920 question is not claimed solved.

## Theorem

For every finite binary word W (including the empty word), with reversal denoted W*, the distinct words

    U(W) = 0 W 00 W* 11 W 01 W 1
    V(W) = 0 W 01 W 00 W* 11 W 1

have identical characteristic polynomials for the binary Jacobi matrix (diagonal the word, neighboring off-diagonals 1). Let a_n count distinct spectra and R_n=(2^n+2^ceil(n/2))/2 count reversal orbits. Then

    R_(4l+8) - a_(4l+8) >= 2^l    (l>=0).

Together with the compressed separators in Agent75's universal-block-substitutions-agent75.md, this establishes, **for every n>=16**,

    R_n - a_n >= 2^(floor(n/4)-4).

For n not divisible by three, the earlier m=3 construction gives R_n-a_n >= 2^(floor(n/3)-4) for n>=16. In particular the deficit is uniformly exponential, not merely exp(Omega(n/log n)). The new identity embeds the original question's length-eight seed (00011011,00100111) in an arbitrary-block family.

## Proof of the polynomial identity

Set T(s)=[[s,-1],[1,0]], A=T(t), B=T(t-1), M=M_W the ordered product of transfer matrices for W, J=diag(1,-1), and R(M)=J M^T J. The characteristic polynomial is the (1,1) entry of the transfer product; R(M)=M_(W*) because the transfer involution fixes A and B and reverses multiplication.

Put N=A M B=[[w,x],[y,z]]. Then the products for U,V are N S N T N and N T N S N, respectively, with

    S=B^(-1) A^2 R(M) B^2 A^(-1),
    T=B^(-1) A B A^(-1).

Indeed multiplication and cancellation give A M A^2 R(M) B^2 M A B M B and A M A B M A^2 R(M) B^2 M B. Since R(N)=B R(M) A, direct multiplication yields

    L=B^(-1) A^2 B^(-1)=[[1,1],[-1,0]],
    H=A^(-1) B^2 A^(-1)=[[1,-1],[1,0]],
    T=[[1,-1],[-1,2]],
    S=L R(N) H=[[w-x-y+z,x-w],[y-w,w]].

For arbitrary S=[[a,b],[c,d]], T=[[e,f],[g,h]], N=[[w,x],[y,z]], expansion of the (1,1) entry gives the identity

    (N S N T N-N T N S N)_11
      = det(N) [(bg-cf)w+(bh-df)y+(dg-ch)x].

Here the three coefficients become y-x, 2x-w, w-2y, respectively. Their weighted sum vanishes:
(y-x)w+(2x-w)y+(w-2y)x=0. This proves equality identically, not just for binary substitutions.

## Distinct matching edges and all-length bound

Both outputs start with 0 and end with 1, so each reversal orbit contains exactly one word of this form. Their first l+1 letters recover W; the following two bits are 00 versus 01. Thus all 2^(l+1) words from the pair construction are distinct, and the 2^l pairs form vertex-disjoint edges on reversal orbits. A partition into spectral fibres that identifies the endpoints of E vertex-disjoint edges has at most R_n-E classes, proving the claim at multiples of four.

Agent75 proved R_n-a_n >= (2^l-2^ceil(l/2))/2 >= 2^(l-2) for l>=2 whenever n=m(l+2)+s, m>=3 and 1<=s<m. For n>=16 not divisible by four use m=4, l=floor(n/4)-2>=2, s=n mod 4. For n divisible by four use the new theorem, l=n/4-2. This gives the stated uniform bound. For n not divisible by three take m=3 instead.

## Sharp fixed-template exponential scale, not a global upper bound

The two-copy rigidity and complete triple-orientation classification (mixed-orientation-triples-agent15.md) imply that, for a nontrivial fixed multivariable universal template producing length n divisible by three, every variable occurs at least four times. If there are r variables with multiplicities m_i and fixed length c, the lengths satisfy sum_i m_i l_i=n-c, so the number of substituted outputs is at most O_template(n^r 2^(n/4)). For other residues the two-copy obstruction similarly gives O_template(n^r 2^(n/3)). The preceding lower bounds attain these exponential scales on the respective residue classes. More precisely, no fixed finite collection of nontrivial universal templates can produce more than these scales, up to subexponential factors; a collection consisting of the mixed four-copy template and the finitely many m=3,4 compressed-separator templates attains them. This is not a bound for unrestricted collisions, n-dependent templates, or the total deficit.

## Reproducible diagnostic and scope

sims/uniform_deficit_agent15.py computes exact integer continuant polynomials for all blocks of lengths 0 through 12 (8191 pairs, 16382 distinct oriented representatives), checks equality and distinctness. It is supplementary to the symbolic proof. The primary source is https://mathoverflow.net/questions/514920/when-do-two-binary-strings-have-the-same-characteristic-polynomial ; its seed and existing repeated-block answer are credited. Scoped source comparison found the prior three-copy/repeated-block constructions, not this arbitrary mixed four-copy substitution. No exhaustive priority claim is made. The sharp dense asymptotic and general classification remain unresolved by this work.
