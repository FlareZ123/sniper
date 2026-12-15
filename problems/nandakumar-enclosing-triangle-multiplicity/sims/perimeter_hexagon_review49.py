"""Exact symbolic regression tests for the perimeter-hexagon upper-bound algebra.

Pinned mathematical inputs (Git blob SHA-1):
- perimeter-cyclic-block-agent94.md: 97ad93dc252440ea41a44a6bada5b3d936c74d92
- positive-component-peaks-agent4.md: 9eeabcb74fc9b032ed91aeae12d79fc31fe1ffee
- perimeter-peak-contact-barrier-agent4.md: ef872271acfc31a3607685b4364202b052e6bd4c
- perimeter-hexagon-eight-bound-agent4.md: 78839fdfc8de09f61c138e318cc1086e1438f076
- perimeter-hexagon-peak-interlacing-agent94.md: df07856d53a6ecc155c3996e0625f52974995652
- perimeter-hexagon-disjoint-peak-exclusion-agent6.md: af354b9d258ad3a9973ab955d01a544fcd50555b
- perimeter-hexagon-seven-bound-agent6.md: fecfa4428461c1b39a382bb3b42e2381f4221223
"""
from fractions import Fraction
from hashlib import sha1
from pathlib import Path
import random
import sympy as s

ROOT = Path(__file__).resolve().parents[3]
PINNED = {
    "problems/nandakumar-enclosing-triangle-multiplicity/im-results/perimeter-cyclic-block-agent94.md": "97ad93dc252440ea41a44a6bada5b3d936c74d92",
    "problems/nandakumar-enclosing-triangle-multiplicity/im-results/positive-component-peaks-agent4.md": "9eeabcb74fc9b032ed91aeae12d79fc31fe1ffee",
    "problems/nandakumar-enclosing-triangle-multiplicity/im-results/perimeter-peak-contact-barrier-agent4.md": "ef872271acfc31a3607685b4364202b052e6bd4c",
    "problems/nandakumar-enclosing-triangle-multiplicity/im-results/perimeter-hexagon-eight-bound-agent4.md": "78839fdfc8de09f61c138e318cc1086e1438f076",
    "problems/nandakumar-enclosing-triangle-multiplicity/im-results/perimeter-hexagon-peak-interlacing-agent94.md": "7e34dd0b68276508eb5b7341f0ce1698566d7589",
    "problems/nandakumar-enclosing-triangle-multiplicity/im-results/perimeter-hexagon-disjoint-peak-exclusion-agent6.md": "af354b9d258ad3a9973ab955d01a544fcd50555b",
    "problems/nandakumar-enclosing-triangle-multiplicity/im-results/perimeter-hexagon-seven-bound-agent6.md": "fecfa4428461c1b39a382bb3b42e2381f4221223",
    "problems/nandakumar-enclosing-triangle-multiplicity/sims/perimeter_disjoint_peak6.py": "a36067069f0353f646463ec5b8ea9701faa6fa5b",
    "problems/nandakumar-enclosing-triangle-multiplicity/im-results/perimeter-hexagon-overlap-seven-exclusion-agent6.md": "d6b8b2774ca0ed0c5b15516e5c0a67ad6885cb02",
    "problems/nandakumar-enclosing-triangle-multiplicity/im-results/perimeter-hexagon-single-peak-agent6.md": "317cb0c584a9c497df9815b682cbfd29e37a8a22",
    "problems/nandakumar-enclosing-triangle-multiplicity/im-results/perimeter-hexagon-adjacent-peak-exclusion-agent6.md": "0b1952af1e5ccab1b6f9e3631c652a0021882e9e",
    "problems/nandakumar-enclosing-triangle-multiplicity/im-results/perimeter-hexagon-two-cut-far-rigidity-agent6.md": "bf700d146474b72d0919afd6f61178c2e62151c1",
    "problems/nandakumar-enclosing-triangle-multiplicity/im-results/perimeter-hexagon-near-contact-agent148.md": "7e34dd0b68276508eb5b7341f0ce1698566d7589",
    "problems/nandakumar-enclosing-triangle-multiplicity/sims/perimeter_overlap_seven_exclusion_agent6.py": "fd31a8bbb2e827245ed278c2aab1ecce6c66bf21",
    "problems/nandakumar-enclosing-triangle-multiplicity/sims/hexagon_apex_radial_agent6.py": "cb92e6c8e080304d80f55b1f2d987569cc152e94",
    "problems/nandakumar-enclosing-triangle-multiplicity/sims/hexagon_near_contact_agent148.py": "34c8f3d782302e6f7b84e566b85dc05389ab5206",
    "problems/nandakumar-enclosing-triangle-multiplicity/sims/weighted_far_hex6.py": "28f4a1ff14d06a29afe29dfe57fda50dbd05ed49",
    "problems/nandakumar-enclosing-triangle-multiplicity/sims/pentagon_far_cert_agent26.py": "51dc765cad7e79e8c2d8dbb03c44942e32a15128",
    "problems/nandakumar-enclosing-triangle-multiplicity/im-results/perimeter-pentagon-far-interval-agent26.md": "f628e382fff59e24becf5d479438b6f541bee30e",
    "problems/nandakumar-enclosing-triangle-multiplicity/im-results/perimeter-pentagon-peak-reduction-agent94.md": "5047777248940d346684ef4b72d913025b73275a",
    "problems/nandakumar-enclosing-triangle-multiplicity/im-results/perimeter-hexagon-six-shapes-agent94.md": "f487c122153b218c3ce986553e9e4d6606161275",
    "problems/nandakumar-enclosing-triangle-multiplicity/sims/HexagonSixShapes94.lean": "d0e5cd335f11dcc8e3b3622ea3273cf1a2adffbf",
}

def git_blob_sha(data: bytes) -> str:
    return sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()

def exact(a, b):
    assert s.cancel(a - b) == 0, (s.factor(a-b), s.factor(a), s.factor(b))

def source_pins():
    for path, expected in PINNED.items():
        data = (ROOT / path).read_bytes()
        actual = git_blob_sha(data)
        assert actual == expected, (path, expected, actual)

def scalar_identities():
    p, U, v, V = s.symbols("p U v V")
    q = (1-U*p)/(U+p)
    T = U**2
    k = 2*T/(1+T)
    h = 2*U*p**2/(1+p**2)
    ell = U*p*(1-p**2)/(1+p**2)-p*q
    N0 = (
        U*(T-3)*(T+1)
        + p*(3*T**2+2*T-1)
        + U*p**2*(2*T**2-4*T-2)
        + 4*T**2*p**3
    )

    # The exact rational-function identity in Agent 6's one-peak projection lemma.
    exact(2*ell*k*p-h*(1-k**2*p**2),
          2*U*p**2*N0/((U+p)*(1+U**2)**2*(1+p**2)))

    # The strict lower-bound reduction of N0 uses exactly the high-base margin.
    reduced = p*(3*T**2+2*T-1) + U*p**2*(T**2-6*T-3) + 4*T**2*p**3
    exact(N0-reduced, U*(T+1)*(T-3+(T+1)*p**2))
    exact((T**2-6*T-3)+(6*T+3), T**2)
    exact(3*T**2+2*T-1-(6*T+3), 3*T**2-4*T-4)

    # Monotonicity and endpoint estimate for the second half of the projection lemma.
    f = p*(1+p**2)/(1+k**2*p**2)
    exact(s.diff(f,p), (1+(3-k**2)*p**2+k**2*p**4)/(1+k**2*p**2)**2)
    exact((k**3*p*(1+p**2)/(U*(1+k**2*p**2))).subs(p,1/U),
          8*T/(T**2+6*T+1))
    exact(T**2+6*T+1-8*T, (T-1)**2)

    # Fixed-base smooth height inequality used in the seven-bound argument.
    H = 2*v*U**2/(1+U**2)
    J = 2*U*v**2/(1+v**2)
    exact(H**2/J, 2*U**3*(1+v**2)/(1+U**2)**2)
    exact((1+U**2)**3-8*U**3,
          (U-1)**2*((1+U**2)**2+2*U*(1+U**2)+4*U**2))

    # Extouch-angle formula in the peak-contact barrier.
    x, u = s.symbols("x u", positive=True)
    height = 2*u*x/(1-x)
    squared_horizontal_plus_height = 1-4*u**2*x/(1-x)
    cot_phi = (squared_horizontal_plus_height-u**4)/(2*u**2*height)
    exact(s.factor(cot_phi),
          ((1-u**4)*(1-x)-4*u**2*x)/(4*u**3*x))

    # The peak threshold polynomial becomes the sharp kite polynomial under
    # s=(1-V)/(1+V), with no omitted denominator or sign.
    ss = (1-V)/(1+V)
    exact(s.factor(s.together(2*ss**3+2*ss**2-2*ss-1)),
          (V**3+3*V**2-13*V+1)/(V+1)**3)

    # Diameter barrier: t^2-t-1 >= 0 implies t^2-1 >= t.
    t, xx = s.symbols("t xx", positive=True)
    exact((t**2-1)**2-t**2, (t**2-t-1)*(t**2+t-1))
    # Exact positive difference in the final cotangent comparison.
    exact((1-xx)-(1-2*xx)**2, xx*(3-4*xx))

def rational_domain_regression():
    # Finite exact-rational checks of the strict inequalities on their stated
    # domain. This is regression evidence, not a proof of the universal claim.
    rng = random.Random(4905644)
    checked = 0
    for _ in range(5000):
        U = Fraction(rng.randint(17, 100), rng.randint(5, 20))
        if U*U <= Fraction(5, 2):
            continue
        p = Fraction(rng.randint(1, 100), rng.randint(150, 500))
        T = U*U
        if U*p >= 1 or (1+T)*(1+p*p) <= 4:
            continue
        k = 2*T/(1+T)
        N0 = (U*(T-3)*(T+1)
              + p*(3*T*T+2*T-1)
              + U*p*p*(2*T*T-4*T-2)
              + 4*T*T*p*p*p)
        assert N0 > 0
        ratio = k**3*p*(1+p*p)/(U*(1+k*k*p*p))
        assert ratio < 1
        checked += 1
    assert checked >= 100, checked
    print(f"PASS: {checked} exact-rational domain samples")

if __name__ == "__main__":
    source_pins()
    scalar_identities()
    rational_domain_regression()
    print("PASS: pinned perimeter-hexagon symbolic identities")
