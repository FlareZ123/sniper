import math

def D_formula(n):
    d = math.isqrt(2*n)
    if (d+1)**2 <= 2*n:
        d += 1
    if d % 2 == 0 and d >= 4:
        s = d // 2
        k = n - 2*s*s
        if 0 < k < s and k % (2 if s % 2 == 0 else 4):
            d -= 1
    return d

def D_brute(n):
    best = 0
    relations = []
    limit = math.ceil(math.sqrt(2*n)) + 2
    for ell in range(1, limit+1):
        values = []
        for x in range(-ell, ell+1):
            ya = ell - abs(x)
            if ya == 0:
                values.append((x, 0))
            else:
                values.extend(((x, ya), (x, -ya)))
        relations.append(values)
    for a in range(n):
        for b in range(n):
            if math.gcd(math.gcd(a, b), n) != 1:
                continue
            distance = None
            for ell, values in enumerate(relations, 1):
                if any((x*a + y*b) % n == 0 for x, y in values):
                    distance = ell
                    break
            if distance is None:
                raise RuntimeError((n, a, b))
            best = max(best, distance)
    return best

for n in range(1, 81):
    brute, formula = D_brute(n), D_formula(n)
    if brute != formula:
        raise SystemExit(f"MISMATCH n={n}: brute={brute}, formula={formula}")
print("PASS cyclic D(n) exact enumeration for n=1..80")

def D_group(h, e):
    elements = [(x, y) for x in range(h) for y in range(e)]
    best = 0
    limit = math.ceil(math.sqrt(2*h*e)) + 3
    for a in elements:
        for b in elements:
            distance = None
            for ell in range(1, limit+1):
                found = False
                for x in range(-ell, ell+1):
                    ya = ell - abs(x)
                    ys = [0] if ya == 0 else [ya, -ya]
                    for y in ys:
                        if x == 0 and y == 0:
                            continue
                        if (x*a[0] + y*b[0]) % h == 0 and (x*a[1] + y*b[1]) % e == 0:
                            found = True
                            break
                    if found:
                        break
                if found:
                    distance = ell
                    break
            if distance is None:
                raise RuntimeError((h, e, a, b))
            best = max(best, distance)
    return best

for e in range(1, 17):
    for h in range(1, e+1):
        if e % h:
            continue
        brute = D_group(h, e)
        prediction = h * D_formula(e//h)
        if brute != prediction:
            raise SystemExit(f"GROUP MISMATCH C{h} x C{e}: brute={brute}, prediction={prediction}")
print("PASS all-pairs Theorem B for C_h x C_e, e<=16, h|e")


def max_distance(h, e):
    elements = [(x, y) for x in range(h) for y in range(e)]
    best = 0
    limit = math.ceil(math.sqrt(2*h*e)) + 3
    for a in elements:
        for b in elements:
            for ell in range(1, limit+1):
                found = False
                for x in range(-ell, ell+1):
                    ya = ell - abs(x)
                    ys = (0,) if ya == 0 else (ya, -ya)
                    for y in ys:
                        if x == 0 and y == 0:
                            continue
                        if (x*a[0] + y*b[0]) % h == 0 and (x*a[1] + y*b[1]) % e == 0:
                            found = True
                            break
                    if found:
                        break
                if found:
                    best = max(best, ell)
                    break
    return best

def divisors(n):
    return [g for g in range(1, n+1) if n % g == 0]

for t in range(2, 13):
    order = t*t//2 + t + 1
    groups = []
    for g in divisors(order):
        e = order // g
        if g <= e and e % g == 0:
            groups.append((g, e))
    observed = [g for g, e in groups if max_distance(g, e) >= t+1]
    expected = [1] if t % 2 == 0 else divisors((t+1)//2)
    if sorted(observed) != sorted(expected):
        raise SystemExit(f"TIGHT GROUP MISMATCH t={t}: observed={observed}, expected={expected}")
    print(f"PASS tight group types t={t}, order={order}: g={observed}")
