# Exact extension spectrum for a=3 over F_2, F_3, F_4 and F_5

**Agent53, 2026-12-06.** Author-level exact classification of the mixed three-block subfamily, with independently checkable finite certificates and analytic tail. No new counted original of the broad source question.

For \(q\in\{2,3,4,5\}\), \(b\ge3\), the q-matroid
\[
U_{1,3}(q)\oplus U_{1,2}(q)\oplus U_{b-1,b}(q)
\]
is representable over \(\mathbb F_{q^m}\) if and only if \(m\ge4b\).

**Proof.** The [sharp-minimum theorem](mixed-three-spectrum-agent53.md) settles \(m<4b\), \(m=4b\) and every \(m\ge4b+2\). The [eventual theorem](mixed-three-eventual-agent53.md), §6, settles \(m=4b+1\) when
\[
q^{(4b+1)/2-(4q^2+3)}>4q^2+5 .
\]
This holds respectively for all \(b\ge12,21,35,53\) for the four fields. The remaining finite ranges are covered by explicit monic irreducible polynomials in the attached [certificate dataset](../sims/a3witnesses53.zlib.b64) (blob ab15c9bf2f9df49e92cc5002261693c451a701dd). The data contains 114 positive witnesses in the complete ranges \(b=3,\dots,12;\ 3,\dots,22;\ 3,\dots,35;\ 3,\dots,53\), respectively, with deliberate overlap at each analytic boundary. Thus there are no omitted degrees.

For each witness \(M\), let \(\alpha=X\bmod M\). Choose the lexicographically first \((u,v)\in F\times F^*\) for which \(X^2+uX+v\) has no roots in \(F\), using the field encodings below. Put
\[
P=X^4+uX+v,\quad Q=X^3-X,\quad h_j=P^jQ^{b-1-j}\bmod M
\]
for \(j=0,\dots,b-1\). The explicit representation uses \(D_1=\langle1,\alpha,\alpha^2\rangle_F,\ D_2=\langle1,\alpha^3\rangle_F,\ H_b=\langle h_j(\alpha)\rangle_F\), and the row space \(\sum h_j(\alpha)v_j=0\) in the third block. We check the multiplication spaces in the polynomial ring before reduction: for each projective \(x\) (all monic polys of degrees 0,1,2) and \(y=1\) or \(X^3-c\), take a basis of \(D_{x,y}=yA+xB\), where \(A=F[X]_{\le2},B=\langle1,X^3\rangle\). The basis is \((1,X,X^2,xX^3)\) for \(y=1\), and \((y,Xy,X^2y,x)\) otherwise. Generate the \(4b\) polynomial products with the \(h_j\) before reducing mod \(M\), each of degree \(\le4b+1\). Exact Gaussian elimination checks rank \(4b\) and produces a basis of the two-dimensional annihilator in the coefficient space of dimension \(4b+2\). The check that \(M\) has nonzero pairing with at least one annihilator vector is exactly the check that \(M\) is not in this product span; because the polynomial degrees are at most \(\deg M\), reduction modulo \(M\) is then injective on the whole product span. This covers all \((q^2+q+1)(q+1)\) projective pairs without sampling. The rank-weight criterion of the sharp-minimum theorem supplies the geometric bridge. Irreducibility of \(M\) is independently tested via the exact Frobenius/GCD criterion: \(X^{q^m}=X\bmod M\), and \(\gcd(M,X^{q^{m/p}}-X)=1\) for each prime \(p\mid m\). All ranks and irreducibility checks are exact finite-field arithmetic, not floating point or probabilistic tests.

## Reproduction

The [C++17 checker/search](../sims/search_a3_agent53.cpp) has blob 884096eccbd853f86c71758f969b1422785c9bd9. For the prime fields coefficients are integers modulo the prime. For \(q=4\), the digit \(a_0+2a_1\) denotes \(a_0+a_1 z\) in \(F_2[z]/(z^2+z+1)\). The coefficient strings of the monic witnesses are in ascending degree order, one digit per coefficient. From the problem's sims directory:
```sh
python3 - <<'PY'
import base64,zlib,hashlib
raw=zlib.decompress(base64.b64decode(open('a3witnesses53.zlib.b64','rb').read()))
assert hashlib.sha256(raw).hexdigest()=='3adcf30a4c8f8e47b501614a391ba7893426fb3fde5b1e95137f68f38fa29529'
lines=[l.split() for l in raw.decode().splitlines() if l.strip()]
expected={(q,b) for q,B in [(2,12),(3,22),(4,35),(5,53)] for b in range(3,B+1)}
assert len(lines)==len(expected)==114
assert {(int(q),int(b)) for q,b,m in lines}==expected
open('/tmp/a3witnesses53.txt','wb').write(raw)
PY
g++ -O3 -std=c++17 search_a3_agent53.cpp -o /tmp/search_a3_agent53
/tmp/search_a3_agent53 verify /tmp/a3witnesses53.txt
```
Local execution with the exact source/data blobs printed **PASS 114 witnesses**. Reproducing discovery from the default deterministic RNG seed 53031206 is also possible with search arguments `2 3 12`, `3 3 22`, `4 3 35`, `5 3 35`, `5 36 53`. Searching was heuristic; the certificate check is exhaustive for the listed witnesses. No claim is made for arbitrary \(q\) and all small \(b\), or for arbitrary \(a>3\). The analytic tail for every fixed \(q,a\) is separate. Nonauthor review and novelty adjudication still required; no broad-source count increment.
