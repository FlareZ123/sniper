"""Exact diagnostics of arbitrary-palette common-color merge and split suppression."""
from fractions import Fraction
from random import Random

def mass(n, types, d, required=None, missed=None):
    """Integer-scaled mass, all selected colors including private ones literal.
    types are (incidence bitmask, integer mass). Projection to required rows.
    missed: only count transversals whose original supports miss a marked row.
    """
    req=(1<<n)-1 if required is None else required
    types=[(s,w,s&req) for s,w in types if w and s&req]
    h=req.bit_count();out=0
    for a in range(1<<len(types)):
        k=a.bit_count()
        if k>h: continue
        union=0; shared=0; orig=0; w=1
        for i,(s,x,v) in enumerate(types):
            if a>>i&1:
                shared|=union&v;union|=v;orig|=s;w*=x
        if union!=req or (missed is not None and orig&missed==missed): continue
        if any(a>>i&1 and not (v&~shared) for i,(s,x,v) in enumerate(types)): continue
        out+=w*d**(h-k)
    return Fraction(out,d**h)

def check(n,mark,x,raw,d):
    assert all(sum(w for s,w in raw if s>>i&1)==d-(x if mark>>i&1 else 0) for i in range(n))
    k=mark.bit_count();r=Fraction(x,d);a=(1-r)**k
    split=raw+[(1<<i,x) for i in range(n) if mark>>i&1]
    merged=raw+[(mark,x)]
    F=mass(n,split,d);A=mass(n,raw,d);B=mass(n,raw,d,required=((1<<n)-1)^mark,missed=mark);M=mass(n,merged,d)
    assert M==A+r*B,(n,mark,x,raw,F,A,B,M)
    assert A>=a*F,(n,mark,x,raw,F,A,B,M)
    assert F-A<=(1-a)*B,(n,mark,x,raw,F,A,B,M)
    assert M>=(r+a)*F,(n,mark,x,raw,F,A,B,M)
    return M==(r+a)*F

def main():
    r=Random(491204)
    ct=eq=overlap=0
    for _ in range(2200):
        n=r.randrange(1,8); d=r.randrange(2,13);k=r.randrange(1,n+1);mark=sum(1<<i for i in r.sample(range(n),k));x=r.randrange(1,d)
        remain=[d-(x if mark>>i&1 else 0) for i in range(n)];raw=[]
        for _ in range(r.randrange(0,8)):
            cand=[i for i in range(n) if remain[i]]
            if len(cand)<2:break
            inds=r.sample(cand,r.randrange(2,len(cand)+1));v=r.randrange(1,min(remain[i] for i in inds)+1)
            raw.append((sum(1<<i for i in inds),v))
            for i in inds:remain[i]-=v
        raw += [(1<<i,v) for i,v in enumerate(remain) if v]
        if any((s&mark).bit_count()>=2 for s,w in raw):overlap+=1
        eq+=check(n,mark,x,raw,d);ct+=1
    # Sharp family: marked rows independent, plus arbitrary independent rows.
    for k in range(1,9):
        for d in range(2,11):
            for x in range(1,d):
                n=k;mark=(1<<k)-1
                raw=[(1<<i,d-x) for i in range(k)]
                assert check(n,mark,x,raw,d)
                eq+=1;ct+=1
    print('PASS cases',ct,'overlapping-marked',overlap,'equalities',eq)
if __name__=='__main__':main()

def graph_mass(n, shared, private, d):
    out=0; tau=n+1; full=(1<<n)-1
    for a in range(1<<len(shared)):
        union=0;double=0;w=1;k=a.bit_count()
        for j,(s,x) in enumerate(shared):
            if a>>j&1:
                double|=union&s;union|=s;w*=x
        if any(a>>j&1 and not (s&~double) for j,(s,x) in enumerate(shared)):continue
        miss=full^union
        for i,x in enumerate(private):
            if miss>>i&1:w*=x
        k+=miss.bit_count()
        if w: tau=min(tau,k);out+=w*d**(n-k)
    return Fraction(out,d**n),tau

def rank_two_checks():
    r=Random(491206);P=Fraction(55,87);num=deletions=0
    for _ in range(1300):
        n=r.randrange(1,13);v=r.randrange(2,9);d=r.randrange(2,18)
        weights=[r.randrange(1,d) for _ in range(v)]
        es=[(i,j) for i in range(v) for j in range(i+1,v) if weights[i]+weights[j]<=d]
        if not es:continue
        edges=[r.choice(es) for _ in range(n)]
        shared=[(sum(1<<i for i,e in enumerate(edges) if j in e),x) for j,x in enumerate(weights)]
        shared=[(s,x) for s,x in shared if s]
        private=[d-sum(weights[j] for j in e) for e in edges]
        W,tau=graph_mass(n,shared,private,d)
        assert W>=P**(n-tau),(edges,weights,W,tau,d)
        for s,x in shared:
            h=s.bit_count()
            if h<3:continue
            keep=[i for i in range(n) if not s>>i&1]
            proj=lambda mask:sum(1<<j for j,i in enumerate(keep) if mask>>i&1)
            before=[(proj(u),y) for u,y in shared if proj(u)]
            W0,tau0=graph_mass(len(keep),before,[private[i] for i in keep],d)
            z=Fraction(x,d);b=(1-z)-(1-z)**2/4
            assert W>= (z+(1-z)*b**h)*W0
            assert tau<=tau0+1
            deletions+=1
        num+=1
    print('PASS rank-two families',num,'high-frequency deletions',deletions)

def one_mark_checks():
    r=Random(491207);num=0
    for _ in range(1000):
        n=r.randrange(1,7);d=r.randrange(2,13);raw=[];remain=[r.randrange(1,d+1) for i in range(n)]
        for _ in range(r.randrange(1,7)):
            cand=[i for i in range(n) if remain[i]]
            if not cand:break
            inds=r.sample(cand,r.randrange(1,len(cand)+1));v=r.randrange(1,min(remain[i] for i in inds)+1)
            raw.append((sum(1<<i for i in inds),v))
            for i in inds:remain[i]-=v
        raw += [(1<<i,v) for i,v in enumerate(remain) if v]
        j=r.randrange(len(raw));s,y=raw[j];e=r.randrange(d-y+1)
        after=raw.copy();after[j]=(s|(1<<n),y)
        if e:after.append((1<<n,e))
        W=mass(n,raw,d);M=mass(n+1,after,d)
        a=Fraction(y+e,d);y0=Fraction(y,d);e0=Fraction(e,d)
        assert M>=(a-y0*e0)*W,(n,d,raw,j,e,W,M)
        num+=1
    print('PASS partial one-mark adjunction',num)

def constants():
    from math import comb
    c=[Fraction(3,5),Fraction(-1),Fraction(0),Fraction(0),Fraction(1),Fraction(-3,4),Fraction(3,16),Fraction(-1,64)]
    vals=[]
    for i in range(4):
        a=Fraction(i,4);h=Fraction(1,4);n=len(c)-1
        cc=[sum(c[k]*comb(k,j)*a**(k-j)*h**j for k in range(j,n+1)) for j in range(n+1)]
        b=[sum(cc[j]*Fraction(comb(i,j),comb(n,j)) for j in range(i+1)) for i in range(n+1)]
        assert min(b)>0
        vals.append(min(b))
    P=Fraction(55,87)
    assert sum(Fraction(1,__import__('math').factorial(k)) for k in range(7))+Fraction(8,7*__import__('math').factorial(7))<Fraction(87,32)
    assert P**2<Fraction(2,5) and P<Fraction(16,25)
    assert Fraction(27,256)*P**4<Fraction(1,5)*(1-P)
    print('PASS exact Bernstein minima',*map(str,vals))
    x=Fraction(1,6);y=Fraction(1,3);r=1-x
    A=r*r*(y+(r-y)**2);F=x*x+2*x*r*r+A;M=x+A
    assert F==Fraction(287,432) and M==Fraction(247,432) and M<(x+r*r)*F
    print('PASS group-merger counterexample',M/F,'<',x+r*r)

if __name__=='__main__':
    constants();one_mark_checks();rank_two_checks()
