#!/usr/bin/env python3
"""Solver-free reoptimization certificate: dominating induced cycles for n >= 32."""
import base64, hashlib, zlib
import radius_one_long_paths_agent11 as old
import radius_one_combined_agent11 as combined

M = 24
BANK = (
    'Gh4wFxUgMhZoJhkcFSk+JDoCYA1lJWQNQiFAJFcXGRJYGCoBCR8zHSkbGhEEChweQxdaJGwiRyBpEEgjRQ9gBjIITiMjHUQs'
    'XytIECUDRS9AJl4DMwJFDmELECZpAT4ERRxpFGgPJQRuEhYDKRdFEU8tIg5HLEMeQw81KEsLEgdoDUoaZRcvKyQQGgQmFCMh'
    'Qy4OLyoBawkEIEYSQyRfJQgfTRReDD4pKwkHHWQnVRokAzEAGxUdH10uACxnAEsrESUjBjkICSIfBmEtRiA8LUUlFQggIQku'
    'HQQqECECYiRsCiYMXA1OJy4GHStQKDYJSQ1hIwYkAidJLCUXMBMCKmknVAZDFCgeGg0OATIraRFYET0gNgFgBiEoEg9qC0UH'
    'JiM9BSwMGhMCLkMdDwRRJG0vLBIXKl4nFy9rFgwMAA8SFUEGCSA9ECUkFCoxGUgjGy5pAkQmAScgHVgONBFBEFkbUwFfFyAY'
    'WwofHkkQNgg4HEQCXycxFE4FYARXCi0oVQovBj0aFRE6DBAbJA1qIAIlFwVrBQsAZS1ILEogbQQzCRAIJRZrDG4jTwtjHyEa'
    'KScSLTwhLh9fAR0QFCIJFissQy83JEssahJAIzYrZxNpKEMmbSMpHw4UQC9nFSgIbB4gGywGHgMnHi8LNAsUEwAYSx5NEwAD'
    'Qws4FgIIGA1tKFsfFRgaFyMWJi4QKTwmXShJJyYXLi9qI14vEA4IEUogRwk2EEMmKCUwBQcbGR4UKkMKaSVCEB8OFQEZDV8B'
    'SRUwGQkpYSE4BhQUISRWGU0MQQpFJRINQCJRGksESgQlIkkcURdeLxkoFx0LGjwJPSptFSgqWR5jDUUtRRg9FScONwoaEBkP'
    'JRg7AyUWYiMgLCAfMx9REScCVR4QDSwDPxM4G1kJMwAtFgAbMREwJSolMRNaCy0oAixIA0UOCyEMHSQfJQIxDlYXNxRWAxgK'
    'DyMaGF0uSi4vGVcfaBxMAmUkQhsqBxodNS4sFQEoNQggFmUkPSxQECAcBwBDG2kPSQUZBj8GFAIMBAsDUwRHA18CXQM6A0QC'
    'UAY9BF0AIQQ+BDsEEwEWB04FQwZJASAEAgdJB0ABNQM7BlkEDgU3AAIHEAEzBU8FRwYUBV8CXgAQBEECPAExAV4DOAFEBFYG'
    'GAFKA04FRgJcBUUEIQcXAmEGWAMsAUYASARHB0AFPgY5BycFFQMlA1cGMQUlAEABSQVbBToFXAAzBQMBVwNJAjQDAwYjAVcH'
    'DQY1BEsFGQZXBxAEXgY7BCEDFAUkA04AQgQlBQgFEgUHATYDRgBcARAFBARWAS8EXgNaAlsBXgIdAzYBFwAQBgEEAwEhBxkH'
    'OAZCAkIBPgE8AUkDLgIpADoEWwUDBy8GJQRHBF8CUAReASoGXgVXAyQENgBXAkAANAU4B10CGgdKBhIHIgQjABkFLQYiBhAF'
    'OABXABkCXgMWAkAHCQUHBCABYAc+BSgFSQMHAlAFUAQ3BV4EIQBgARkFXgdHB0cEEAIUAwsDJQZXBEQDSwBABEkCRwQ+BkYH'
    'UQMGBkkHTAI6BiUBQQJOBSEBOwI5ARgDSgQoBRgGRwU8BkACFwMhBi0AJQQYAQcFBwYhAVkGRgA4BUYECAMhADsFIQZHAz4H'
    'EQVMBAsEPgBeAlIGSgUxAQkBJQYYAjMFQwdVATYCGAZCAxgHIQQNABIBPgEZBTkGJgEEAi4EVAYpAhkBSQM2AR4CFgc3ASYC'
    'LwYzBlAEIQA5BV0BVQVWBSwFQAElAyYEQQI9BCIHWQVYAhgHEQVNA0oHIAQdASwCQAUSB0oCAQIaBUgFXQM8BEAEVQYEAzkE'
    'SwFHAwsCFgU8ByUGWwRNAVkBIQZJAj4GCAc6AFsASQIIAQMENAY7A0ICGQQ2ATYDMwQhByUCMQMGAzUGNQFEAjkCQQYEBDQD'
    'QAFeBBkFJwMoARsFXAcxByEEGAJZA1kBAgcsAFwFXQEsBBEFMQAsA14HKgBAAEkDCQc3AjUEOQRKBkQFIQM1AxkCQQZFBCUC'
    'QAAiBxsBIQBKAUcHKgY3B1YCSgNHBDsF'
)

def masks():
    raw = zlib.decompress(base64.b64decode(old.PAYLOAD, validate=True))
    assert hashlib.sha256(raw).hexdigest() == "98ceadb089cb52411de04c659e57bf19a6259aa36065515ec752a60493ee1a99"
    assert tuple(raw[:2]) == (111, 98)
    assert all((u ^ v).bit_count() == 4 for i, u in enumerate(old.C) for v in old.C[i+1:])
    pos = 2
    protos = [[], []]
    for q in (0, 1):
        for _ in range(raw[q]):
            k = raw[pos]; pos += 1
            size = (3*k + 7)//8
            bits = int.from_bytes(raw[pos:pos+size], 'little'); pos += size
            p = [0]
            for i in range(k):
                j = (bits >> (3*i)) & 7
                assert j < 7
                p.append(p[-1] ^ (1 << j))
            old.check(p, q, 0, 85)
            protos[q].append(tuple(p))
    assert len(raw) - pos == 1536  # prior bank; deliberately not used
    data = base64.b64decode(BANK, validate=True)
    assert len(data) == 1536
    assert hashlib.sha256(data).hexdigest() == "0ee49dffba5f3a543d0413d4baed736b51e398b7e6791c104663f57175d81b8e"
    F = old.maps()
    P, lengths = [], []
    pos = 0
    for q in (0, 1):
        for a in old.A:
            for b in old.B:
                R = []
                for _ in range(32):
                    i, j = data[pos:pos+2]; pos += 2
                    f, rev = F[a,b,q][j]
                    p = protos[q][i]
                    route = tuple(f[v] for v in (p[::-1] if rev else p))
                    R.append(old.check(route, q, a, b))
                    lengths.append(len(route))
                P.append(R)
    assert pos == len(data)
    print("PASS: 768 paths, lengths", min(lengths), max(lengths))
    return P

if __name__ == "__main__":
    combined.M = M
    combined.verify(masks())
