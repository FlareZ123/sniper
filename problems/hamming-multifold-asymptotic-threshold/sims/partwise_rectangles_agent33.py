#!/usr/bin/env python3
"""Exact finite interval certificate for strong length-three budget-four excess <9/250."""
M = 250 * 2**20
D = 9 * (M // 250)
PS = [(a,b,10-a-b) for a in range(10) for b in range(10-a+1)
      if 0 <= 10-a-b < 10 and b < 10]
PS.sort(key=lambda p: (-p[0], -p[1]))

def exclude(L, U):
    if L[0] > U[1] or L[1] > U[2]:
        return 1
    L = (L[0], max(L[0], L[1]), max(L))
    U = (min(U), min(U[1:]), U[2])
    L = tuple(max(x, 4*D) for x in L)
    U = tuple(min(x, M-3*D) for x in U)
    if any(l > u for l,u in zip(L,U)):
        return 1
    t = [0,0,0]
    for _ in range(60):
        a = [(t[i]+D)**2 // (M-L[i]) for i in range(3)]
        tt = [max(t[i], 2*(a[(i+1)%3]+a[(i+2)%3])+t[i]*t[i]//U[i])
              for i in range(3)]
        for A in (4,5,6):
            B = 100
            v = [max(0, B*(t[i]+D)-A*(M-L[i])) for i in range(3)]
            for i in range(3):
                tt[i] = max(tt[i], 8*A*(sum(v)-v[i]) // (B-A)**2)
        if any(3*(tt[i]+D) > M-L[i] for i in range(3)):
            return 2
        if any(tt[i]+2*(tt[(i+1)%3]+tt[(i+2)%3]+2*D) > U[i]
               for i in range(3)):
            return 3
        if any((D+tt[i]+tt[j])*M > U[i]*U[j] for i,j in [(0,1),(0,2),(1,2)]):
            return 4
        if tt == t:
            break
        t = tt
    products = [U[0]*U[2], U[1]*U[2], U[2]*U[1]]
    left = 2*D + sum(t)
    for p in PS:
        rhs = 0
        for i in range(3):
            x = p[i]
            den = 40*(10-x)*M
            rhs += (4*x*(10-x)*products[i]+x*x*U[i]*U[i]+den-1)//den
        if left > rhs:
            return 5
    return 0

def main():
    stack = [((4*D,)*3, (M-3*D,)*3, 0)]
    count = [0]*6
    maxdepth = 0
    while stack:
        L,U,depth = stack.pop()
        count[0] += 1
        maxdepth = max(maxdepth, depth)
        reason = exclude(L,U)
        if reason:
            count[reason] += 1
            continue
        k = max(range(3), key=lambda j: U[j]-L[j])
        mid = (L[k]+U[k])//2
        if mid == L[k] or depth > 70:
            raise RuntimeError(("unresolved box", L,U,depth))
        a,b = list(L),list(U)
        a[k] = mid
        b[k] = mid
        stack.append((L,tuple(b),depth+1))
        stack.append((tuple(a),U,depth+1))
    assert count[0] == 2*sum(count[1:])-1
    assert count == [18261,30,1,255,443,8402], count
    assert maxdepth == 30
    print("PASS", count, "max depth", maxdepth)
if __name__ == "__main__":
    main()
