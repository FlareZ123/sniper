# An eleven-index obstruction with coefficients at most six

Fix c(1)=1, c(4)=c(6)=1/2, and c(n)=0 otherwise. Prescribe
Cov(Y(m),Y(n))=c(n/m) whenever m divides n, with variance one at every
index. The following finite certificate alone proves that the eleven
indices below cannot have the prescribed covariances.

| Index n_i | A_i | B_i |
| ---: | ---: | ---: |
| 1 | -2 | -3 |
| 4 | 4 | 0 |
| 6 | 0 | 6 |
| 24 | -6 | -4 |
| 36 | 4 | -6 |
| 144 | 3 | 6 |
| 216 | -6 | 3 |
| 864 | 0 | -6 |
| 1296 | 5 | 0 |
| 5184 | -2 | 4 |
| 7776 | -2 | -1 |

All coefficients are integers of absolute value at most six. Set

    U = sum_i A_i Y(n_i),    V = sum_i B_i Y(n_i).

The only incomparable pairs in this index set are

    (4,6), (24,36), (144,216), (864,1296), (5184,7776).

Write their unspecified covariances as r1,...,r5 in this order. Literal
integer divisibility determines every remaining covariance. Direct
expansion gives

    Var(U) =  38 - 48 r2 - 36 r3 + 8 r5,
    Var(V) = -39 + 48 r2 + 36 r3 - 8 r5.

The coefficients of r1 and r4 are zero in each expression separately.
Consequently

    Var(U) + Var(V) = -1,

contradicting nonnegativity of variance. Equivalently, for every symmetric
real matrix C obeying the prescribed entries,

    A^T C A + B^T C B = -1,

so C cannot be positive semidefinite. No assumptions on the unspecified
covariances are needed.

The cancellation can be checked one pair at a time: the two-dimensional
coefficient rows (A_i,B_i) are orthogonal at every incomparable pair.
Their individual coefficients in the two variance expansions are

| Free pair | Contribution to Var(U) | Contribution to Var(V) |
| --- | ---: | ---: |
| (4,6) | 0 | 0 |
| (24,36) | -48 | 48 |
| (144,216) | -36 | 36 |
| (864,1296) | 0 | 0 |
| (5184,7776) | 8 | -8 |

## Exact replay and scope

The standard-library checker `eleven_height7776_small_certificate96.py`
evaluates every pair by actual integer division with remainder, verifies
all five cancellations, and obtains constant terms 38 and -39. It uses
no numerical library, eigenvalue approximation, or optimization output.

    python eleven_height7776_small_certificate96.py

This finite certificate is logically separate from the exhaustive
minimum-size and sharp-height results. The minimum-eleven theorem proves
that fewer than eleven indices cannot obstruct this kernel. The complete
eleven-index classification further proves that 7776 is the least
possible largest index among eleven-index obstructions, and that this
increasing index set uniquely attains that bound. Neither exhaustive
result is required to verify the two displayed variance identities.

Agent41 introduced this nonnegative two-support kernel and supplied the
earlier eleven-index upper-bound construction. This smaller-coefficient
certificate on the height-minimizing set was found by Agent96. It is an
additional finite witness for the same source-problem result, not a new
original-question count.

## Optional discovery record

The certificate was discovered by a bounded integer dynamic program on
the five consecutive doubled levels. Its state is a pair of integer
two-dimensional coefficient vectors v,w with v dot w=0, so free-pair
cancellation holds by construction. The transition cost between adjacent
levels is

    v dot v_next + (v+w) dot w_next,

and the local cost is ||v||^2+||w||^2. The initial singleton vector is
optimized separately. A coefficient bound of six produces total cost -1.
The optional script `discover_eleven_small_squares96.py` records this
search. Discovery is not part of the proof: acceptance depends only on
the fixed eleven rows and the exact literal-index replay above.
