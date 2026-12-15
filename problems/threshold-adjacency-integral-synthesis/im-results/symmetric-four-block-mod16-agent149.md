# A mod-16 obstruction for symmetric four-block ordinary-distance integrality

**Status:** rigorous companion theorem; not a solution of Manna–Mandal–Tura Open Problem 15.9 and not an additional original-problem count.

Consider the genuine four-block threshold graph with creation word
`0^a 1^b 0^a 1^b`, where \(a\ge2\) and \(b\ge1\). Its block-constant quotient for \(D+I\), in the natural order of the four twin classes, is
\[
M_{a,b}=\begin{pmatrix}
2a-1&b&2a&b\\
a&b&2a&b\\
2a&2b&2a-1&b\\
a&b&a&b
\end{pmatrix}.
\]
Exact expansion gives
\[
\begin{aligned}
P_{a,b}(x)=\det(xI-M_{a,b})
={}&x^4-(4a+2b-2)x^3\\
&+(ab-4a-4b+1)x^2\\
&+(2a^2b+ab^2+ab-2b)x-a(a-1)b^2.
\end{aligned}
\]
If the ordinary distance spectrum of the graph is integral, then all four roots of \(P_{a,b}\) are integers: the quotient eigenvalues are eigenvalues of \(D+I\), hence are integral as well.

## Theorem

If \(P_{a,b}\) splits completely over \(\mathbb Z\) and \(b\) is odd, then
\[
\boxed{\quad 8\mid a\quad\text{or}\quad
a\equiv1\pmod{16}\ \text{and}\ b\equiv15\pmod{16}.\quad}
\]
Consequently, for every \(a\ge2\) not divisible by eight, every symmetric four-block graph with integral ordinary-distance spectrum has even \(b\), except possibly the single residue class \(a\equiv1,b\equiv15\pmod{16}\).

## Proof

Write the four integer roots as \(r_1,r_2,r_3,r_4\), and let \(E_j\) be their \(j\)-th elementary symmetric function. Comparing coefficients gives
\[
E_1=4a+2b-2,\quad E_2=ab-4a-4b+1,\quad
-E_3=2a^2b+ab^2+ab-2b,\quad E_4=-a(a-1)b^2.
\]
We split according to the parity of \(a\), always assuming \(b\) odd.

**Case 1: \(a\) even.** Modulo two,
\[
P_{a,b}(x)\equiv x^4+x^2=x^2(x+1)^2.
\]
Since \(P_{a,b}=\prod_i(x-r_i)\), exactly two roots are even and two are odd. After relabeling write them \(2u,2v,s,t\), with \(s,t\) odd. The product identity gives
\[
4uvst=-a(a-1)b^2.
\]
As \(s,t,a-1,b\) are odd, this implies \(4\mid a\); put \(a=4k\). Dividing the product identity by four and reducing modulo two gives \(uv\equiv k\pmod2\).

The triple-sum identity is
\[
E_3=2(u+v)st+4uv(s+t).
\]
On the other hand, using \(a=4k\),
\[
-E_3=ab(2a+b+1)-2b
=4kb(8k+b+1)-2b,
\]
so \((-E_3)/2\equiv1\pmod2\). Hence \(u+v\equiv1\pmod2\). If \(k\) were odd, \(uv\equiv1\pmod2\) would force both \(u,v\) odd, contradicting their odd sum. Thus \(k\) is even and \(8\mid a\).

**Case 2: \(a\) odd.** Modulo two,
\[
P_{a,b}(x)\equiv x^4,
\]
so all four roots are even; write \(r_i=2u_i\). From \(E_4=16u_1u_2u_3u_4=-a(a-1)b^2\) and oddness of \(a,b\), we get \(16\mid(a-1)\), i.e. \(a=1+16k\). Also \(4\mid E_2\), so
\[
ab-4a-4b+1\equiv ab+1\equiv b+1\equiv0\pmod4,
\]
and therefore \(b\equiv3\pmod4\). Since \(8\mid E_3\), the displayed formula for \(-E_3\), together with \(a\equiv1\pmod8\), yields
\[
b(b+1)\equiv0\pmod8.
\]
For odd \(b\), this forces \(b\equiv7\pmod8\). Write \(b=7+8\ell\).

The rescaled roots \(u_i\) are integers, so
\[
Q(x)=\prod_{i=1}^4(x-u_i)=P_{a,b}(2x)/16
\]
is again a monic integer polynomial split over the integers. Its elementary symmetric coefficients are \(E_1/2,E_2/4,E_3/8,E_4/16\). Substituting \(a=1+16k\), \(b=7+8\ell\) gives
\[
E_1/2\equiv0,\qquad E_2/4\equiv0,\qquad
E_3/8\equiv\ell+1\pmod2.
\]
(The last congruence follows by expanding \(-E_3=ab(2a+b+1)-2b\); its quotient by eight is congruent to \(\ell+1\) modulo two.) Since \(Q\) splits over \(\mathbb Z\), its reduction modulo two splits into four linear factors. The first two congruences say that the number \(t\) of odd \(u_i\) is even and \(\binom{t}{2}\) is even. For \(t\in\{0,2,4\}\), this excludes \(t=2\), so \(t=0\) or \(4\). In either case \(\binom{t}{3}\equiv0\pmod2\), which is precisely \(E_3/8\equiv0\pmod2\). Thus \(\ell+1\equiv0\pmod2\), and \(b=7+8\ell\equiv15\pmod{16}\). This proves the theorem.

## Full finite mod-16 necessary filter

The exact residue replay also gives a sharper finite necessary condition than the odd-\(b\) corollary. For each fixed \(a\pmod{16}\), the following hexadecimal mask has bit \(b\) set exactly when \(P_{a,b}\) splits into four linear factors modulo 16. Bits are numbered from zero.

| \(a\pmod{16}\) | Allowed-\(b\) mask |
|---:|---:|
| 0 | \(\texttt{ffff}\) |
| 1 | \(\texttt{c545}\) |
| 2 | \(\texttt{1111}\) |
| 3 | \(\texttt{4545}\) |
| 4 | \(\texttt{5555}\) |
| 5 | \(\texttt{4545}\) |
| 6 | \(\texttt{1111}\) |
| 7 | \(\texttt{4545}\) |
| 8 | \(\texttt{ffff}\) |
| 9 | \(\texttt{4545}\) |
| 10 | \(\texttt{1111}\) |
| 11 | \(\texttt{4545}\) |
| 12 | \(\texttt{5555}\) |
| 13 | \(\texttt{4545}\) |
| 14 | \(\texttt{1111}\) |
| 15 | \(\texttt{4545}\) |

Thus only 113 of the 256 parameter residue pairs even pass the necessary split test; 143 are excluded before any integer lifting is considered. This table is a finite modular classification certified by exhaustive enumeration of all root quadruples in \((\mathbb Z/16\mathbb Z)^4\). It is not being promoted to an unbounded classification of integral spectra.

## Exact finite residue replay and scope

`sims/symmetric_four_block_mod16_agent149.py` enumerates all \(16^4\) root tuples modulo 16, deduplicates their four elementary-symmetric coefficients (700 possible coefficient tuples), and checks all 256 parameter residue pairs. Exactly 113 pairs permit a split; among the 128 pairs with odd \(b\), 111 are excluded, and every surviving odd-\(b\) pair satisfies the theorem. This is a finite arithmetic replay of the residue implication, not a proof of the unbounded theorem; the argument above supplies that proof.

This result isolates a parity obstruction in the symmetric four-block subfamily \(a=c,b=d\). It does not classify the even-\(b\) branch, settle the exceptional odd-\(b\) branch, or apply to general four-block words with \(a\ne c\) or \(b\ne d\). The general four-block inverse and the known asymmetric Pell family remain in the main dossier; no claim is made that this obstruction explains or subsumes them.
