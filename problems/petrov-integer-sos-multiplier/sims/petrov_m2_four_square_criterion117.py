"""Exact arithmetic criterion for N*((X^2-3)^2+X+2) to have <=4 integral squares.

See petrov_m2_four_square_criterion117.md for the analytic proof.
Only the separate known five-square ceiling turns a negative result into L_N=5.
"""

import json


def valuation(number, prime):
    assert number > 0
    result = 0
    while number % prime == 0:
        number //= prime
        result += 1
    return result


def factor(number):
    result = {}
    divisor = 2
    while divisor * divisor <= number:
        if number % divisor == 0:
            exponent = 0
            while number % divisor == 0:
                number //= divisor
                exponent += 1
            result[divisor] = exponent
        divisor = 3 if divisor == 2 else divisor + 2
    if number > 1:
        result[number] = 1
    return result


def four_square_decision(multiplier):
    if not isinstance(multiplier, int) or multiplier < 6 or multiplier % 2:
        raise ValueError('The admitted input domain is even integers N >= 6.')
    n = multiplier
    while n % 2 == 0:
        n //= 2
    for s in range(1, (n + 1) // 2, 2):
        determinant = 2 * (8*n*n*s - 12*n*s*s - n*n*n - s*s*s)
        if determinant <= 0 or valuation(determinant, 2) % 2:
            continue
        primes = factor(determinant)
        for prime, det_exponent in primes.items():
            if prime == 2:
                continue
            n_exponent = valuation(n, prime)
            s_exponent = valuation(s, prime)
            if n_exponent != s_exponent:
                continue
            common = n_exponent
            if (det_exponent - 3*common) % 2 == 0:
                continue
            n_unit = n // (prime ** common)
            s_unit = s // (prime ** common)
            if pow((-n_unit*s_unit) % prime, (prime-1)//2, prime) != 1:
                break
        else:
            return {'multiplier': multiplier, 'odd_part': n,
                    'four_squares': True, 'parameter': s,
                    'determinant': determinant, 'factorization': primes}
    return {'multiplier': multiplier, 'odd_part': n,
            'four_squares': False, 'exact_length': 5}


if __name__ == '__main__':
    expected = {6: True, 10: True, 12: True, 18: True, 24: True,
                36: True, 72: True, 8: False, 16: False, 32: False,
                64: False, 38: False, 76: False, 152: False, 304: False}
    rows = [four_square_decision(n) for n in sorted(expected)]
    for row in rows:
        assert row['four_squares'] == expected[row['multiplier']], row
    common_prime_example = four_square_decision(18)
    assert common_prime_example['parameter'] == 3
    assert common_prime_example['determinant'] == 432
    print(json.dumps({'status': 'PASS', 'regression_cases': len(rows),
                      'scope': 'Implementation checks, not a substitute for the analytic proof',
                      'cases': rows}, indent=2))
