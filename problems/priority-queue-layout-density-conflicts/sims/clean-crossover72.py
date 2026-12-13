from fractions import Fraction as F

CH = (12,10,8,13,6,2,7,11,4,1,5,9,3,0)
CL = (0,1,1,0,4,0,2,0,5,4,3,0,8,9)
SAME=(0,0,1,0,0,2,2,2,0,1,1,1,2,0)
DIFF=(0,1,0,0,1,2,1,1,2,0,2,2,0,1)

def edges(h,l):
    return {(i,j) for j in range(len(h)) for i in range(l[j],j) if h[i]>h[j]}

CE=edges(CH,CL)

def extend(h,l,a,b,upper=None):
    """Append exact visible transfer and lifted copy of final port."""
    n=len(h); assert 0<=a<b<n and h[a]>h[b]
    assert (a,b) not in edges(h,l)
    m=max((h[i] for i in range(a+1,n) if i!=b), default=F(0))
    assert m<h[b]
    v=[m+(h[b]-m)*F(i+1,11) for i in range(10)]+[h[b],(h[a]+h[b])/2,h[a],(h[a]+upper)/2 if upper is not None else h[a]+1]
    assert all(v[i]<v[i+1] for i in range(13))
    idx=[a,b]+list(range(n,n+12))
    old=edges(h,l)
    h += [v[CH[i]] for i in range(2,14)]
    l += [idx[CL[i]] for i in range(2,14)]
    expected=old|{(idx[i],idx[j]) for i,j in CE}
    assert edges(h,l)==expected
    A,B=idx[3],idx[13]
    q=len(h); h += [(h[A]+max(h[a],max(h[A+1:])))/2,h[B]*F(2,3),h[B]*F(1,3)]
    l += [q,B,B]
    expected|={(B,q+1),(B,q+2),(q,q+1),(q,q+2),(q+1,q+2)}
    assert edges(h,l)==expected
    assert h[A]>h[q]>max((h[i] for i in range(A+1,len(h)) if i!=q))
    return A,q,idx

def run(k,t):
    h=list(map(F,range(k,0,-1))); l=list(range(k)); ports=list(range(k))
    for _ in range(t):
        a,b,idx=extend(h,l,*ports[-2:], h[ports[-3]] if k>2 else None)
        ports[-2:]=[a,b]
        assert all(h[ports[i]]>h[ports[i+1]] for i in range(k-1))
        assert all(h[i]<h[ports[-1]] for i in range(ports[0],len(h)) if i not in ports)
    ranks={x:i+1 for i,x in enumerate(sorted(set(h)))}
    assert edges([ranks[x] for x in h],l)==edges(h,l)
    return len(h),len(edges(h,l)),max(max(x.numerator.bit_length(),x.denominator.bit_length()) for x in h)

if __name__=='__main__':
    for k in (2,3,10):
        print(k,run(k,30))
