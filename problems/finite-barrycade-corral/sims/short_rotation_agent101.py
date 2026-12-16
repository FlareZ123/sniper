"""Short-rotation fence construction, all h >= 2. Standard library only."""
from itertools import accumulate

def base(h):
    assert h>=2
    rows=[]
    # The ordinary rows are shifted copies of the 2h rotating base pairs.
    for s in range(h-1):
        j=s+1
        a=2*j if j<(h+1)//2 else 2*j+1
        # Source slots j=1..h-1; split at original row i=floor(h/2).
        rows.append((2*h-a+1,a+1))
    rows.append((h+1,1))
    return rows

def fence(h):
    b=base(h)
    W=(2*h+1)*(h+1)
    rows=[]; seen=set()
    for i in range(h):
        r=[]
        for t in range(h):
            r.extend(b[(i+t)%h])
            if t==h-2:r.append(2*h+1)
        assert sorted(r)==list(range(1,2*h+2)), (h,i,r)
        assert sum(r)==W
        for x in [i]+[i+y for y in accumulate(r)]:
            assert x not in seen,(h,i,x)
            seen.add(x)
        rows.append(r)
    return rows

def barrycade(h,n=None):
    L=2*h+2
    if n is None:n=L
    assert n>=L
    rows=[]; seen=set()
    for i,r in enumerate(fence(h)):
        if i:
            j=min(r.index(i),r.index(L-i))
            assert abs(r.index(i)-r.index(L-i))==1
            r=[i]+r[:j]+[L]+r[j+2:]
        r=r+list(range(L+1,n+1))+[L-i]
        assert sorted(r)==list(range(1,n+1))
        for x in list(accumulate(r))[:-1]:
            assert x not in seen,(h,n,i,x)
            seen.add(x)
        rows.append(r)
    return rows

if __name__=='__main__':
    import sys
    M=int(sys.argv[1]) if len(sys.argv)>1 else 120
    for h in range(2,M+1):
        for n in (2*h+2,2*h+3,2*h+7):barrycade(h,n)
    print('PASS every h=2..%d, three orders each'%M)
