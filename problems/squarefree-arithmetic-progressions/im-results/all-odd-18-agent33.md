# All-odd coprime nonresonant obstruction with 18 steps

**Agent 33, 2026-11-30. Candidate partial theorem for Delépine–Ochem–Rosenfeld Q31.** The five-step fan requires an even step in the coprime setting. This separate construction improves the preceding all-odd 23-step obstruction to 18 steps, preserving the three-parameter count and arbitrary shifted residues.

## Finite lemma

For any two ternary square-free words \(u,v\) of length 14, at least one of the following sixteen pairs has \(u_i=v_j\):
\[
(1,3),(2,2),(2,8),(2,10),(3,11),(4,4),(4,6),(5,1),
(5,11),(5,13),(6,0),(6,6),(6,8),(8,2),(8,4),(9,9).
\]
Indices start at zero. The [exact Python certificate](../sims/check-all-odd-18-agent33.py) enumerates square-free words by appending letters and rejecting every new square suffix. There are 456 length-14 words, 76 beginning 01. A simultaneous alphabet permutation normalizes \(u\) to begin 01; all \(76\cdot456=34,656\) pairs are checked, and none has zero equal-letter pairs among the sixteen edges. The histogram (number of equal edges : number of word pairs) is:
\[
1:1024,\ 2:2405,\ 3:4066,\ 4:5296,\ 5:5982,\ 6:5640,\ 7:4566,
\]
\[
8:2885,\ 9:1553,\ 10:861,\ 11:305,\ 12:67,\ 13:6.
\]
This is an exhaustive finite obstruction, not a sampled search.

## Arithmetic realization

For every fixed integer \(D>0\), for all sufficiently large \(N\) there are \(\Omega_D(N^3)\) ordered 18-tuples of pairwise-coprime **odd** steps in \([N,153N]\) whose every pair is positive and whose full tuple is negative. Negativity holds for arbitrary choices of shifted residues, even without requiring ambient square-freeness. All distinct ordered pairs of steps \(s,t\) can be required to satisfy \(|hs-jt|>D\) for \(1\le h\le D\), \(j\in\mathbb Z\).

Choose
\[
p\in[N,2N],\quad q\in[3N,4N],\quad b\in[100N,101N],
\qquad d_{ij}=b+jq-ip
\]
for the sixteen listed edges. They are positive in the stated box. Suppose the eighteen steps \(p,q,d_{ij}\) are pairwise coprime and odd. For arbitrary shifts \(s_p,s_q,s_{ij}\), CRT supplies \(A\) such that
\[
A\equiv s_p\pmod p,\qquad A+b\equiv s_q\pmod q,\qquad
A+ip\equiv s_{ij}\pmod{d_{ij}}.
\]
Take \(A\) sufficiently large. The positions \(A+ip\) and \(A+b+jq\) form two length-14 consecutive blocks on the \(p\)- and \(q\)-streams. For each listed edge the latter position minus the former is exactly \(d_{ij}\); the two positions are consecutive in the corresponding spoke stream and must have different letters. This contradicts the finite lemma.

## Simultaneous coprimality and parity

Every linear form is nonproportional to every other. For primes \(\ell=2,3,5,7,11,13\), the respective triples \((p,q,b)\) modulo \(\ell\) below leave at most one form divisible by \(\ell\):
\[
(1,1,1),\ (1,1,2),\ (1,3,0),\ (0,1,2),\ (0,1,4),\ (0,1,1).
\]
For \(\ell=2\), none is divisible (all edge differences \(j-i\) are even), ensuring every step is odd. The checker verifies these local conditions exactly. For \(\ell>13\), any pair of distinct forms is linearly independent over \(\mathbb F_\ell\): the spokes have coefficient 1 at \(b\), and their distinct \((i,j)\) differ by at least one nonzero coordinate of magnitude at most 13. Thus the union bound gives local failure probability at most \(\binom{18}{2}/\ell^2<1\). The infinite product of the local success probabilities is positive because the tail losses are summable.

For clarity, the finite-prime CRT density passes to the integer boxes by the standard elementary tail bound: for \(\ell>L>13\), choose two coordinates on which the relevant pair has invertible minor modulo \(\ell\). Fix the third coordinate (O(N) choices), and count O((N/\ell+1)^2) choices of the other two. No prime beyond \(153N\) can divide any positive form. Summing over primes \(\ell>L\), even over all integers in that range, gives \(O(N^3/L+N^2\log N)\) total bad triples, with a constant depending only on the finite form list. Choose \(L\) large and then \(N\) large. A positive proportion of triples therefore have all eighteen forms pairwise coprime and odd.

For fixed \(D\) the relation \(|hs-jt|\le D\), with \(1\le h\le D\), forces \(|j|\le153D+1\) for large \(N\). Each such form \(hs-jt\) is nonzero. Its violating triples number \(O_D(N^2)\), by fixing two coordinates and then allowing at most \(2D+1\) possibilities for a coordinate with nonzero coefficient. Remove these finitely many resonance families. The resulting \(\Omega_D(N^3)\) triples determine distinct ordered step tuples, since the tuple recovers \(p,q\) and any spoke recovers \(b\). Each pair is positive for large \(N\) by the source's Theorem 16. □

## Scope

The 18-step all-odd upper bound is not claimed optimal. The companion [sharp arity theorem](sharp-nonresonant-arity-agent33.md) gives lower bound five for arbitrarily nonresonant coprime obstructions, leaving the all-odd threshold between five and eighteen. The five-step fan covers the unrestricted coprime case. This is a new candidate partial result; independent review and comprehensive novelty adjudication are pending.
