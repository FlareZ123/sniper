"""Exact source recurrence and certified minimal interior-decrement witness."""
def terms(c,N):
    h=[]
    for n in range(N):
        h.append(sum(c[i]*h[-i-1] for i in range(min(n,len(c))))+int(n<len(c)))
    return h

def certify(c):
    L=len(c); b=[]; h=terms(c,L); s=0; K=L+1-sum(c); states=set()
    for n in range(1000):
        v=1+s-h[n] if n<L else K+sum(c[i]*b[n-i-1] for i in range(L))
        if n<L:s+=h[n]
        b.append(v)
        if v<0:return False,b
        if n>=L-1:
            w=tuple(b[-L:])
            if K>=0 or min(w)>0 or w in states:return True,b
            states.add(w)
    raise RuntimeError(("unresolved",c))

def candidates(L):
    def rec(c,h,s):
        i=len(c)+1
        a=sum(c[j]*h[-j-1] for j in range(len(c)))
        if i==L:
            for k in range(1,2+s-a):yield c+[k]
        else:
            for k in range(s-a+1):
                x=1+a+k
                yield from rec(c+[k],h+[x],s+x)
    yield from rec([1],[1,2],3)

def gaps(c,N):
    h=terms(c,N);s=0;b=[]
    for x in h:b.append(1+s-x);s+=x
    return b

if __name__=="__main__":
    for G,H,n,reverse in [([1,0,1],[1,0,1,1],8,False),([1,0,2],[1,0,1],9,True),([1,0,2],[1,1,1],10,False),([1,0,1],[1,1],8,False)]:
        g,h=terms(G,n),terms(H,n)
        d=[(a-b if reverse else b-a) for a,b in zip(g,h)]
        assert d[-1]<2*d[-2]
        print("Appendix counterexample",G,H,n,d[-2:])
    g,h=gaps([1,0,1],40),gaps([1,0,1,1],40)
    print("append gap reversal",next((n+1,g[n],h[n]) for n in range(40) if h[n]>g[n]))
    expected=[(2,2,0,0),(6,5,2,0),(22,18,15,0),(107,89,120,0),(652,575,1138,4)]
    for L in range(2,7):
        total=complete=ok=bad=0; witnesses=[]
        for c in candidates(L):
            total+=1
            if not certify(c)[0]:continue
            complete+=1
            for j in range(1,L-1):
                if c[j]==0:continue
                d=c.copy();d[j]-=1
                if certify(d)[0]:ok+=1
                else:bad+=1;witnesses.append((c,d))
        assert (total,complete,ok,bad)==expected[L-2]
        print(L,total,complete,ok,bad,witnesses)
