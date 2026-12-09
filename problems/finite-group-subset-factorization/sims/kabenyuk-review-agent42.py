from itertools import product

I = (1,0,0,1)

def check(p, gens, normalize, expected):
    def mm(a,b):
        return tuple(sum(a[2*i+k]*b[2*k+j] for k in range(2))%p for i in range(2) for j in range(2))
    def inv(a): return (a[3],-a[1]%p,-a[2]%p,a[0])
    def mv(a,v): return tuple(sum(a[2*i+k]*v[k] for k in range(2))%p for i in range(2))
    def mul(a,b):
        x,h=a; y,k=b
        z=mv(h,y)
        return (tuple((x[i]+z[i])%p for i in range(2)),mm(h,k))
    Q={I}; frontier=[I]
    while frontier:
        h=frontier.pop()
        for g in gens:
            j=mm(h,g)
            if j not in Q: Q.add(j); frontier.append(j)
    sl={a for a in product(range(p),repeat=4) if (a[0]*a[3]-a[1]*a[2])%p==1}
    assert Q <= sl and len(Q)==(p*(p*p-1)&- (p*(p*p-1)))
    H={h for h in sl if {mm(mm(h,q),inv(h)) for q in Q}==Q} if normalize else Q
    H=[I]+sorted(H-{I}); assert len(H)==expected
    A=[((0,t),I) for t in range(p)]
    if p==3:
        B=[((h[2],0),h) for h in H]
        C=[]
        for j in range(p):
            k=next(k for k in H if mv(inv(k),(1,0))==(1,j))
            C.append((mv(k,(j,j)),k))
    elif p==7:
        B=[((h[2],0),h) for h in H]
        C=[((0,0),I),((5,3),(0,1,6,3)),((6,6),(1,4,3,6)),((3,5),(6,0,0,6)),((3,2),(2,6,5,5)),((5,0),(1,5,1,6)),((5,5),(6,2,6,1))]
    elif p==5:
        f=[0,1,4,2,0,1,3,2,1,2,1,4,4,3,4,3,2,2,0,1,0,4,3,0]
        B=[((t,0),h) for t,h in zip(f,H)]
        C=[((0,0),I),((2,0),(0,4,1,0)),((0,4),(0,3,3,0)),((4,2),(3,1,2,1)),((0,0),(2,3,4,4))]
    else:
        U=(3,4,5,7); assert mm(mm(U,U),U)==I and U!=I
        F=[(0,1),(1,),(10,),(),(),(1,),(10,),(1,),(0,1),(),(0,1),(),(0,1),(0,10),(),(0,10),(),(0,10),(10,),(1,),(10,),(),(0,10),()]
        B=[((t,0),h) for h,fs in zip(H,F) for t in fs]
        C=[((0,0),h) for h in [I,U,mm(U,U)]]+[((8,5),q) for q in Q]
    G={(v,h) for v in product(range(p),repeat=2) for h in H}
    assert all(len(set(X))==n and set(X)<=G for X,n in [(A,p),(B,expected),(C,p)])
    ans=[mul(mul(a,b),c) for a,b,c in product(A,B,C)]
    assert len(ans)==len(set(ans))==len(G) and set(ans)==G
    print(f'p={p}, |S|={len(Q)}, |H|={len(H)}, exact products={len(ans)} PASS')
    return len(ans)

if __name__=='__main__':
    print('total',sum(check(*args) for args in [(3,[(0,1,2,0),(1,1,1,2)],False,8),(5,[(0,1,4,0),(0,2,2,0)],True,24),(7,[(0,1,6,3),(1,5,1,6)],False,16),(11,[(0,1,10,0),(1,3,3,10)],True,24)]))
