"""Independent literal simulation of phase padding; no floating point."""
P = [1, 1, 1, 2, 1, 1, 1, 1]
B = [2, 1, 1, 1, 2, 1, 1, 1, 1]

def run(n, t, word, far):
    q = ()
    count = 0
    for p in word:
        while True:
            occ = {x for a, x in q}
            fset = set(range(1, n+1)) - occ
            avail = [x for x in fset if x >= p]
            if avail:
                x = min(avail)
                break
            if not fset:
                return None
            f = max(fset)
            elig = [(x, j) for j, (a, x) in enumerate(q) if a <= f < x]
            if not elig:
                return None
            g, j = (max(elig) if far else min(elig))
            q = q[:j] + ((q[j][0], f),) + q[j+1:]
            count += 1
        q = (((p, x),) + q)[:t]
    return count, q

def pad(n, t, word):
    d = n-t-1
    return [x for i,a in enumerate(word)
            for x in ([d+1]*(t-2) if i%3==0 else []) + [n-3+a]]

def main():
    cases = 0
    for n in range(3,24):
        for t in range(2,n):
            for k in range(11):
                w = pad(n,t,P+B*k)
                assert run(n,t,w,True)[0] == 1+2*k, (n,t,k)
                assert run(n,t,w,False)[0] == 1, (n,t,k)
                cases += 1
    assert cases == 2541
    print("PASS:",cases,"padded family cases")

if __name__ == "__main__":
    main()
