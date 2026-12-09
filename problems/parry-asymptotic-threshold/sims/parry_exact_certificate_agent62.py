#!/usr/bin/env python3
"""Exact Parry overshoot certificates, with a separate bounded verifier.

Word domain: positive simple Parry digits whose maximal interior digits form
one initial block (the last digit may also be maximal). Agent74 supplies this
single-chain reduction. Agent61's quaternary manuscript Appendix already gives
the conditional finite-closure mechanism; this is a general CLI implementation,
not a priority claim for that mechanism. Agent62's even-degree f(-1)<0 theorem
supplies a decidable sufficient input condition for termination.

All decisions are integer/rational. No beta approximation or numerical root
test is used. A successful strict certificate proves E>E* and the exact E.
A bounded search without a certificate proves neither equality nor inequality.
Python standard library only.
"""

import argparse
import copy
from fractions import Fraction
import hashlib
import json
from math import gcd
from pathlib import Path
import re
import sys

if hasattr(sys, "set_int_max_str_digits"):
    sys.set_int_max_str_digits(0)

SCHEMA = "parry-exact-overshoot-certificate-v1"
BUNDLE_SCHEMA = "parry-exact-overshoot-certificate-bundle-v1"
WORD_PROOF = "806db11a1b5e362552d92721feb54d0099fa1ad7"


def require(condition, message):
    # Deliberately not assert: verification remains active under python -O.
    if not condition:
        raise ValueError(message)


def integer_string(value, *, nonnegative=False):
    require(isinstance(value, str), "certificate integer must be a decimal string")
    pattern = r"(?:0|[1-9][0-9]*)" if nonnegative else r"(?:0|-?[1-9][0-9]*)"
    require(re.fullmatch(pattern, value) is not None, "noncanonical decimal integer")
    return int(value)


def rational_record(value):
    value = Fraction(value)
    return {"numerator": str(value.numerator), "denominator": str(value.denominator)}


def read_rational(record):
    require(isinstance(record, dict) and set(record) == {"numerator", "denominator"},
            "invalid rational record")
    a = integer_string(record["numerator"])
    b = integer_string(record["denominator"], nonnegative=True)
    require(b > 0 and gcd(a, b) == 1, "rational must be reduced with positive denominator")
    return Fraction(a, b)


def validate_digits(digits):
    require(isinstance(digits, (tuple, list)) and len(digits) >= 2, "need at least two digits")
    require(all(type(x) is int and x > 0 for x in digits), "all digits must be positive integers")
    digits = tuple(digits)
    p = digits[0]
    require(p == max(digits), "first digit must be a maximum")
    h = 0
    while h < len(digits)-1 and digits[h] == p:
        h += 1
    require(p not in digits[h:-1], "maximal interior digits must form one initial block")
    for k in range(1, len(digits)):
        require(digits[k:] + (0,)*k < digits, "tuple is not a finite greedy expansion")
    fminus = 1
    for t in digits:
        fminus = -fminus-t
    return {"initial_maximum_block_length": h,
            "characteristic_at_minus_one": str(fminus),
            "spectral_termination_guarantee": len(digits) % 2 == 0 and fminus < 0}


def forcing_data(digits):
    m, d = len(digits), len(digits)-1
    rewards = digits[1:-1] + (digits[0],)
    # Exact coefficients of (1+...+z^d)*(c1*z+...+cd*z^d).
    numerator = [0]*(2*d+1)
    for j, c in enumerate(rewards, 1):
        for h in range(d+1):
            numerator[j+h] += c
    residues = [sum(numerator[k] for k in range(r, len(numerator), d))
                for r in range(d)]
    bound = max(residues)
    sigma = sum(digits)
    require(bound == sigma-digits[-1]+digits[0], "forcing-bound identity failed")
    return rewards, numerator, residues, bound, sigma


def prefix_digest(P, Q):
    digest = hashlib.sha256()
    for n, (p, q) in enumerate(zip(P, Q)):
        digest.update((str(n)+":"+str(p)+":"+str(q)+"\n").encode("ascii"))
    return digest.hexdigest()


def assemble_certificate(digits, P, Q, maximum):
    """Format exact witnesses; also check every finite proof obligation."""
    metadata = validate_digits(digits)
    rewards, _, residues, bound, sigma = forcing_data(digits)
    m, end = len(digits), len(P)-1
    require(end >= m-1 and len(Q) == len(P), "closure prefix is too short")
    a, b = maximum.numerator, maximum.denominator
    cross = [a*p-b*q for p,q in zip(P,Q)]
    require(min(cross) >= 0, "claimed ratio fails within prefix")
    attainers = [n for n, x in enumerate(cross) if x == 0]
    require(attainers, "claimed maximum has no attaining witness")
    start = end-m+1
    margins = [(sigma-1)*cross[n]-b*bound for n in range(start, end+1)]
    require(min(margins) > 0, "strict closure block failed")
    gap = min(Fraction(margins[n-start], b*(sigma-1)*P[n])
              for n in range(start, end+1))
    require(gap > 0, "strict gap must be positive")
    witness = attainers[0]
    additive = digits[0]+digits[-1]
    positive = [x for x in cross if x > 0]
    return {"schema": SCHEMA,
        "digits": [str(x) for x in digits],
        "language_domain": metadata,
        "word_reduction_reviewed_blob": WORD_PROOF,
        "conditional_closure_credit": "Agent61 quaternary-overshoot-agent61.md Appendix",
        "reward_period": [str(x) for x in rewards],
        "maximum_ratio": rational_record(maximum),
        "ordinary_exponent": rational_record(additive+maximum),
        "attaining_depths": attainers,
        "attaining_repetition": {"depth": witness,
            "least_period": str(P[witness]),
            "factor_length": str(additive*P[witness]+Q[witness]),
            "zero_seed_length": str(additive-1)},
        "forcing": {"period_from_index_m": [str(x) for x in residues],
                    "global_bound": str(bound),
                    "sum_digits": str(sigma),
                    "closure_floor": rational_record(Fraction(bound, sigma-1))},
        "closure": {"start": start, "end": end,
                    "scaled_strict_margins": [str(x) for x in margins]},
        "strict_E_minus_Estar_lower_bound": rational_record(gap),
        "prefix": {"last_index": end,
                   "minimum_positive_crossproduct": str(min(positive)),
                   "sha256_n_colon_P_colon_Q_newline": prefix_digest(P,Q)},
        "arithmetic": "exact integers and reduced rationals; no beta approximation"}


def solve(digits, max_index=10000, require_spectral=False):
    """Generator: P uses scalar order-m recurrence; Q uses periodic convolution."""
    digits = tuple(digits)
    metadata = validate_digits(digits)
    require(type(max_index) is int and max_index >= 0, "max_index must be nonnegative")
    require(not require_spectral or metadata["spectral_termination_guarantee"],
            "tuple does not satisfy the even-degree f(-1)<0 sufficient condition")
    rewards, _, _, bound, sigma = forcing_data(digits)
    m, d = len(digits), len(digits)-1
    P, Q = [1], [0]
    maximum = Fraction(0)
    n = 0
    while max_index == 0 or n < max_index:
        n += 1
        P.append(sum(digits[j-1]*P[n-j] for j in range(1,min(n,m)+1))
                 + int(n < m))
        Q.append((Q[n-d] if n >= d else 0)
                 + sum(rewards[j-1]*P[n-j] for j in range(1,min(n,d)+1)))
        if Q[n]*maximum.denominator > maximum.numerator*P[n]:
            maximum = Fraction(Q[n], P[n])
        if n >= m-1:
            a, b = maximum.numerator, maximum.denominator
            margins = [(sigma-1)*(a*P[i]-b*Q[i])-b*bound
                       for i in range(n-m+1, n+1)]
            if min(margins) > 0:
                return assemble_certificate(digits, P, Q, maximum)
    return {"status": "no_certificate_within_budget", "max_index": max_index,
            "digits": [str(x) for x in digits], "language_domain": metadata,
            "meaning": "No equality or inequality verdict follows from this bounded search."}


def replay_independently(digits, end):
    """Verifier: P uses substitution length vectors; Q uses H*Q forcing.

    This does not call the generator, its P recurrence, or its Q convolution.
    """
    m, d = len(digits), len(digits)-1
    _, numerator, residues, bound, _ = forcing_data(digits)
    lengths = [1]*m
    P, Q, forcing = [1], [0], [0]
    for n in range(1, end+1):
        first = lengths[0]
        lengths = [digits[i]*first+lengths[i+1] for i in range(m-1)] + [digits[-1]*first]
        P.append(lengths[0])
        forcing.append((numerator[n] if n < len(numerator) else 0)
                       + (forcing[n-d] if n >= d else 0))
        require(0 <= forcing[n] <= bound, "invalid forcing bound")
        if n >= m:
            require(forcing[n] == residues[n % d], "forcing period/index mismatch")
        Q.append(forcing[n]+sum(digits[j-1]*Q[n-j]
                               for j in range(1,min(n,m)+1)))
    return P, Q


def verify(certificate, max_certificate_index=100000):
    require(isinstance(certificate, dict) and certificate.get("schema") == SCHEMA,
            "not a supported certificate")
    require(isinstance(certificate.get("digits"), list), "missing digits")
    digits = tuple(integer_string(x, nonnegative=True) for x in certificate["digits"])
    validate_digits(digits)
    closure = certificate.get("closure")
    require(isinstance(closure, dict), "missing closure")
    end = closure.get("end")
    require(type(end) is int and end >= len(digits)-1, "invalid closure end")
    require(max_certificate_index == 0 or end <= max_certificate_index,
            "certificate exceeds requested replay budget; increase --max-certificate-index")
    maximum = read_rational(certificate.get("maximum_ratio"))
    require(maximum >= 0, "maximum ratio must be nonnegative")
    P, Q = replay_independently(digits, end)
    expected = assemble_certificate(digits, P, Q, maximum)
    require(certificate == expected, "certificate metadata/witness mismatch")
    return {"status": "verified", "digits": certificate["digits"],
            "ordinary_exponent": expected["ordinary_exponent"],
            "attaining_depths": expected["attaining_depths"],
            "closure_end": end,
            "spectral_termination_guarantee": expected["language_domain"]["spectral_termination_guarantee"],
            "strict_E_minus_Estar_lower_bound": expected["strict_E_minus_Estar_lower_bound"]}


EXAMPLES = [(7,6,1,6), (6,6,1,5,1,5), (5,4,1,4,1,4),
            (5,4,1,4,1,4,1,4), (4,1,1,3,3), (10,1,9,9)]


def examples():
    certificates, reports = [], []
    for digits in EXAMPLES:
        certificate = solve(digits, max_index=1000)
        require(certificate.get("schema") == SCHEMA, "example did not close within budget")
        reports.append(verify(certificate))
        certificates.append(certificate)
    # The known Agent61 example checks semidecision use outside our spectral class.
    known = certificates[-1]
    require(known["attaining_depths"] == [9], "Agent61 example depth mismatch")
    require(read_rational(known["ordinary_exponent"]) == Fraction(8188280123,426598454),
            "Agent61 example exact exponent mismatch")
    # An equality family must not be spuriously certified by a bounded search.
    equality = solve((3,2,1), max_index=128)
    require(equality.get("status") == "no_certificate_within_budget", "false equality-case overshoot")
    invalid = [(5,1,5,1), (3,0,2), (2,3,1)]
    for digits in invalid:
        try:
            solve(digits, max_index=16)
        except ValueError:
            pass
        else:
            raise ValueError("unsupported language domain was accepted")
    # These corrupt actual proof obligations, not cosmetic file formatting.
    seed = certificates[0]
    tampered = []
    c = copy.deepcopy(seed); c["maximum_ratio"]["numerator"] = str(int(c["maximum_ratio"]["numerator"])+1); tampered.append(c)
    c = copy.deepcopy(seed); c["closure"]["end"] -= 1; tampered.append(c)
    c = copy.deepcopy(seed); c["strict_E_minus_Estar_lower_bound"]["numerator"] = str(int(c["strict_E_minus_Estar_lower_bound"]["numerator"])*2); tampered.append(c)
    c = copy.deepcopy(seed); c["digits"][1] = "5"; tampered.append(c)
    c = copy.deepcopy(seed); c["attaining_repetition"]["least_period"] = str(int(c["attaining_repetition"]["least_period"])+1); tampered.append(c)
    for c in tampered:
        try:
            verify(c)
        except ValueError:
            pass
        else:
            raise ValueError("corrupted certificate was accepted")
    return {"schema": BUNDLE_SCHEMA, "certificates": certificates,
            "validation": {"reports": reports, "invalid_domains_rejected": len(invalid),
                           "corrupted_certificates_rejected": len(tampered),
                           "equality_budget_check": equality}}


def parse_digits(text):
    try:
        digits = tuple(int(x) for x in text.replace(',', ' ').split())
    except ValueError as exc:
        raise argparse.ArgumentTypeError("digits must be comma/space-separated integers") from exc
    try:
        validate_digits(digits)
    except ValueError as exc:
        raise argparse.ArgumentTypeError(str(exc)) from exc
    return digits


def write_result(result, output):
    body = json.dumps(result, indent=2)+'\n'
    if output:
        Path(output).write_text(body)
    else:
        print(body, end='')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest='command', required=True)
    search = sub.add_parser('solve', help='generate an exact strict-overshoot certificate')
    search.add_argument('--digits', type=parse_digits, required=True)
    search.add_argument('--max-index', type=int, default=10000, help='search budget; 0 means unbounded')
    search.add_argument('--require-spectral', action='store_true', help='require even length and f(-1)<0')
    search.add_argument('--output')
    check = sub.add_parser('verify', help='independently replay a certificate or example bundle')
    check.add_argument('certificate')
    check.add_argument('--max-certificate-index', type=int, default=100000, help='replay budget; 0 means unbounded')
    demo = sub.add_parser('examples', help='produce six exact examples and meaningful rejection checks')
    demo.add_argument('--output')
    args = parser.parse_args()
    try:
        if args.command == 'solve':
            result = solve(args.digits, args.max_index, args.require_spectral)
            write_result(result, args.output)
            if result.get('schema') == SCHEMA:
                report = verify(result)
                if args.output:
                    print(json.dumps(report, indent=2))
                return 0
            if args.output:
                print(json.dumps(result, indent=2))
            return 2
        if args.command == 'examples':
            result = examples()
            write_result(result, args.output)
            if args.output:
                print(json.dumps(result['validation'], indent=2))
            return 0
        result = json.loads(Path(args.certificate).read_text())
        if isinstance(result, dict) and result.get('schema') == BUNDLE_SCHEMA:
            reports = [verify(c, args.max_certificate_index) for c in result['certificates']]
            print(json.dumps({"status":"verified", "reports":reports}, indent=2))
        else:
            print(json.dumps(verify(result, args.max_certificate_index), indent=2))
        return 0
    except (ValueError, KeyError, TypeError, OSError) as exc:
        print(json.dumps({"status":"error", "reason":str(exc)}), file=sys.stderr)
        return 1


if __name__ == '__main__':
    raise SystemExit(main())
