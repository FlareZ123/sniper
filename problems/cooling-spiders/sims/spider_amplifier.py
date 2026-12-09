"""Construct diameter-saturated spiders with provably unbounded mixed-arm requirement."""
def family(r):
    assert r >= 0
    b = 1
    steps = [(1, 1, 0), (1, 1, 1)]
    for _ in range(r):
        t = b + 1
        q = 1 << (4*t).bit_length()  # smallest power of two strictly exceeding 4t
        k = q.bit_length() - 1
        L = q + t - 1
        steps.append((3*t, t, t))
        x = y = t
        for _ in range(k):
            x = (L+1+x)//2
            steps.append((L, x, y))
        for _ in range(k):
            y = (L+1+y)//2
            steps.append((L, x, y))
        assert x == y == L
        b = L
    x = y = mixed = 0
    for L, X, Y in steps:
        assert X >= x and Y >= y
        if X > x and Y > y:
            mixed += 1
            cost = 2*X+2*Y+min(X,Y)-x-y-2
        elif X > x:
            cost = 2*X-x-1
        elif Y > y:
            cost = 2*Y-y-1
        else:
            cost = 0
        assert cost <= L
        x,y = X,Y
    assert x==y==b and mixed==r
    lengths = [L for L,_,_ in steps]
    assert max(lengths)==b and b==(16*8**r-9)//7
    assert len(lengths)==3*r*r+6*r+2
    return lengths, steps

if __name__ == '__main__':
    for r in range(7):
        L, witness = family(r)
        b=max(L)
        print(r, 'legs',len(L),'vertices',1+sum(L),'maxlen',b,'M',2*b,'CL_augmented',2*b+1,'mixed',r)
    from one_mixed_counterexample import optimum
    L,_=family(1)
    assert optimum(L,1,0)==33 and optimum(L,1,1)==34
    assert optimum(L,0,1)==33
    print('PASS')
