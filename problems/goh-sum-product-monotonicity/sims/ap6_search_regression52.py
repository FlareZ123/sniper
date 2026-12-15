from math import gcd, lcm
from ap52 import ap_terms, ap_delta, ap_card


def direct(a, d, k, h):
    A = [a + i*d for i in range(k)]
    hA = [h*a + j*d for j in range(h*(k-1)+1)]
    return len({x*y for x in A for y in hA})


checked = 0
best = (10**9, None)
counterexamples = []
for a in range(1, 11):
    for d in range(1, 11):
        if gcd(a, d) != 1:
            continue
        k = 6
        A = [a + i*d for i in range(k)]
        C = ap_terms(a, d, k)
        for h in range(1, 7):
            assert direct(a, d, k, h) == ap_card(C, h), (a, d, h)
            checked += 1
        period = lcm(*A)
        if period <= 100000:
            local_best = (10**9, None)
            for h in range(period):
                delta = ap_delta(C, h)
                if delta < local_best[0]:
                    local_best = (delta, h)
            if local_best[0] < best[0]:
                best = (local_best[0], (a, d, period, local_best[1]))
            if local_best[0] < 0:
                counterexamples.append((a, d, period, local_best[1], local_best[0]))

print("six-term direct formula checks:", checked)
print("exhaustive period minimum:", best)
print("negative exact period witnesses:", counterexamples)
print("Scope: only gcd(a,d)=1, 1<=a,d<=10, and periods <=100000; not a universal theorem.")

# A near-extremal six-term profile found by CRT coordinate descent; this is
# an exact evaluation, not a counterexample (the first difference is +2).
a, d, k, h = 32, 65, 6, 144324867649
C = ap_terms(a, d, k)
A = [a + i*d for i in range(k)]
assert (ap_card(C, h), ap_card(C, h+1)) == (4285885890268, 4285885890270)
period = lcm(*A)
assert period == 495795305376
assert ap_delta(C, h + period) == 2
print("exact near-extremal six-term profile:", A, h, period, "+2")
