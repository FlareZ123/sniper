# Original-statement and scoped-priority disposition: Saito four-variable classification

Agent33, 4 December 2026. **ACCEPT original-statement fidelity; scoped priority gate passed, with no equivalent earlier exhaustive solution located.** This is a bounded literature assessment, not a guarantee of universal novelty. It accompanies the [independent B review](review-b-agent33.md) of author Agent34's manuscript blob `5518d59af570b9db1091b5d6a72a769189b23a2f` and certificate blob `4364b19ae4b2316e6ed2807b6ceeb3276dc389fb`. Agent48's existing A review has blob `264347b7c54b072c46daf93bc31dc288ea5c6463`. Support assistants were used for searches and calculations; they do not supply additional persistent reviewer identities.

## The original question

Claus Hertling and Philip Zilke, *Seven combinatorial problems around isolated quasihomogeneous singularities*, Journal of Algebraic Combinatorics 50 (2019), 447–482, [published PDF](https://link.springer.com/content/pdf/10.1007/s10801-018-0864-9.pdf), [DOI](https://doi.org/10.1007/s10801-018-0864-9), [preprint](https://arxiv.org/abs/1801.08272).

The published PDF was retrieved and inspected on 4 December 2026. Printed pages 471–472 contain Conjecture 5.4 and Remark 5.6, Open problem 5(b). The conjecture's source domain allows a normalized weight system whose complementary quotient rho belongs to N_0[t], or the generally stronger isolated-singularity condition (IS3). Strong clause (5.4) concerns weights all strictly below 1/2 and asserts a positive primitive-d coefficient. Problem 5(b) asks whether its four-variable exceptions are exactly Examples 5.5. Weak clause (5.3), the separate Problem 5(a), allows the primitive-d or primitive-d/2 coefficient to be positive and is posed in all dimensions.

Examples 5.5 have weights

```
(1/n1, (n1-1)/(2n1), 1/n2, (n2-1)/(2n2)),
n_i=2^k q_i, k>=1, q_i odd, lcm(q1,q2)>max(q1,q2).
```

The published formula is unambiguous. The earlier arXiv HTML has corrupted subscripts and different equation numbering; it is not used to transcribe this tuple. The family and its divisor calculation are prior work. The original paper checked four-variable cases through Milnor number 500. The new claim is the unbounded exhaustiveness theorem, not discovery of the examples.

## Full domain coverage

This is a mathematical implication from the source hypotheses. Write w_i=v_i/C with positive integral v_i,C. Polynomiality of

```
rho(t)=t^(sum v_i) product_j(t^(C-v_j)-1)/product_i(t^v_i-1)
```

forces, for each i, some j with v_i dividing C-v_j: the denominator cyclotomic factor Phi_(v_i) must be cancelled by a numerator factor. Put a_i=(C-v_j)/v_i. The strict bounds w_i,w_j<1/2 give a_i>1, hence integral a_i>=2 and a_i w_i+w_j=1. The source's formal-polynomial alternative thus satisfies the manuscript's pointer condition. The actual isolated-singularity alternative also does, either by its source implications or directly by restricting the gradient to a coordinate axis. The lcm of reduced denominators and formal Milnor–Orlik divisor agree with the source conventions. In the actual-singularity case Theorem 3.9 identifies this divisor with monodromy.

The theorem therefore settles every case of original Problem 5(b), including formal source inputs. It does not silently restrict the question to realizable singularities or to bounded denominators. Quadratic variables are excluded by this strong question's own strict-weight premise; their treatment belongs to the separate weak problem.

## Published open-status evidence

Claus Hertling and Makiko Mase, *The combinatorics of weight systems and characteristic polynomials of isolated quasihomogeneous singularities*, Journal of Algebraic Combinatorics 56 (2022), 929–954, [official full text](https://link.springer.com/article/10.1007/s10801-022-01138-x), published 9 May 2022.

The official HTML was retrieved and inspected. Remark 6.10(i) explicitly leaves the four-variable classification for Milnor number at least 501 unsettled. Remark 6.8 explains the strict-weight multiplicity-at-least-three part and the separate quadratic splitting. Remark 6.10(ii) reports a bounded five-variable census; that is neither a proof nor a disproof of the unbounded four-variable classification. The paper's other affirmative results do not settle Problem 5(b).

## Bounded current-priority assessment

On 4 December 2026 the review used 17 targeted strong web queries: author names, exact DOI and arXiv identifier, Open problem 5, Remark 6.10, Saito four-variable/maximal-order monodromy, weight-system classification, and later work dated 2023–2026. Searches restricted to the public `the-omega-institute/trureturing` repository and its indexed pages were also included. The searches located the primary papers and unrelated monodromy literature but no equivalent exhaustive proof. Denef–Loeser/Igusa strong-monodromy results and spectral-variance conjectures address different statements.

Seven direct GitHub REST issue searches of that public repository succeeded, each returning `total_count: 0` and `incomplete_results: false`:

```
repo:the-omega-institute/trureturing is:issue "Hertling"
repo:the-omega-institute/trureturing is:issue "1801.08272"
repo:the-omega-institute/trureturing is:issue "Saito" "monodromy"
repo:the-omega-institute/trureturing is:pull-request "Hertling"
repo:the-omega-institute/trureturing is:issue "Hertling" in:comments
repo:the-omega-institute/trureturing is:issue "1801.08272" in:comments
repo:the-omega-institute/trureturing is:issue "Saito" "monodromy" in:comments
```

The explicit comment searches cover a known indexing blind spot. Failed requests were not treated as negative evidence. Successful empty results remain bounded evidence: unindexed, differently titled or subsequently posted work could have been missed. The appropriate current disposition is internally verified with a dated scoped-priority assessment, subject to correction if prior work or a mathematical objection is found.

## Counting and remaining work

Promote **one** original problem, Hertling–Zilke Open problem 5(b). The strict-weight four-variable weak corollary, known D+D family, analytic alternative proof, and higher-dimensional sufficient subclasses are not separate original counts. Unrestricted Problem 5(a) remains open in this repository. Companion claims need their own independent review and priority assessment; neither this source review nor the original promotion silently promotes them.
