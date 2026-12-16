"""Exact diagnostics for weighted record/repeat entropy, not a proof premise."""

def sequences(n):
    if n == 1:
        yield [0], 0
        return
    for p, asc in sequences(n - 1):
        for x in range(asc + 2):
            yield p + [x], asc + (x > p[-1])


def audit_100(a):
    m = -1
    rec, seen, r_at, lengths = [], set(), [], []
    in_block = False
    for i, x in enumerate(a):
        if x >= m:
            rec.append(x)
            m = x
            in_block = False
        else:
            if x in seen:
                return False
            seen.add(x)
            if not in_block or x < a[i-1]:
                r_at.append(len(rec))
                lengths.append(0)
            lengths[-1] += 1
            in_block = True
    q = len(rec)
    d = [q-r for r in r_at]
    w = [r-j-1 for j, r in enumerate(r_at)]
    assert 2*sum(rec) <= q*(q-1) + 2*sum(x*l for x,l in zip(d,lengths))
    assert all(l <= z for l,z in zip(lengths,w))
    assert 2*sum(z*(q+x) for z,x in zip(w,d)) <= q*q*(q-1)
    return True


def audit_110(a):
    floor, seen, asc = -1, {0}, 0
    # Each run stores (initial pool, earlier repeats, repeats, fresh entries).
    runs = [[1,0,0,0]]
    repeats = []
    A = F = Rd = P0 = 0
    for i,x in enumerate(a[1:],1):
        if x < floor:
            return False
        rep = x in seen
        up, down = x > a[i-1], x < a[i-1]
        U = asc+2-len(seen)
        if down:
            runs.append([U,len(repeats),0,0])
        if rep:
            j = len(repeats)
            P0 += j+1-U if up or down else j+1
            repeats.append(x)
            runs[-1][2] += 1
            floor = max(floor,x)
            A += up
            Rd += down
        else:
            F += down
            runs[-1][3] += 1
            seen.add(x)
        asc += up
    r, Uend = len(repeats), asc+2-len(seen)
    q = r+1
    P2 = 2*P0+Uend**2
    W = sum(u for u,p,v,f in runs)
    assert 2*W == 2+r*(r+1)+1+A+F-P2
    assert 2*sum(repeats) <= r*(r+1)+2*sum((r-p)*f for u,p,v,f in runs)
    assert 2*sum(r-p for u,p,v,f in runs[1:]) <= P2+2*Rd
    # q times weighted composition capacity, with z=1+(r-p)/q.
    Ceq = sum((u+v+1)*(q+r-p) for u,p,v,f in runs)
    assert 2*Ceq <= q**3+14*q*q
    return True


if __name__ == '__main__':
    total100 = total110 = 0
    for n in range(2,10):
        c100 = c110 = 0
        for a,_ in sequences(n):
            ok100 = audit_100(a)
            ok110 = audit_110(a)
            # Independently check the two avoidance characterizations.
            assert ok100 == (not any(a[i]>a[j]==a[k] for i in range(n) for j in range(i+1,n) for k in range(j+1,n)))
            assert ok110 == (not any(a[i]==a[j]>a[k] for i in range(n) for j in range(i+1,n) for k in range(j+1,n)))
            c100 += ok100
            c110 += ok110
        print(n,c100,c110)
        total100 += c100
        total110 += c110
    print('PASS',total100,total110)
