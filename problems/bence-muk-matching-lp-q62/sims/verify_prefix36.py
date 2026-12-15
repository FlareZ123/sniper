#!/usr/bin/env python3
"""Independent exact certificate replay for the fixed-prefix outside-gain relaxation.
No NumPy, SciPy, floating-point arithmetic, or solver status is used here.
"""
import collections, itertools, json, math, sys

def C(n,k):return math.comb(n,k) if 0<=k<=n else 0

def P(a,k):return [0]+[(a&((1<<i)-1)).bit_count() for i in range(1,k+1)]
def earlier(a,b,k):return all(u>=v for u,v in zip(P(a,k),P(b,k)))
def allowed(a,k):return any(3*u>i+2 for i,u in enumerate(P(a,k)))
def F(a,k,j):
    z=[i for i in range(k) if not (a>>i)&1]
    return sum(1<<i for i in z[(j-1)::2])
def G(a,k,m,r):
    q=[i-2*u for i,u in enumerate(P(a,k))]
    if m<0 or min(q)<0:return None
    # Earliest compatible selected position is one after the last violated
    # deadline cap. m is the minimum over the actual suffix including q[k].
    out=0
    for j in range(1,min(m,r)+1):
        i=1+max(t for t,x in enumerate(q) if x<j)
        assert 1<=i<=k and not ((out>>(i-1))&1)
        out|=1<<(i-1)
    return out

def tail_min_counts(k,a,l,h):
    s=k-2*a; t=s+l-2*h
    def survival(m):
        if m>min(s,t):return 0
        return C(l,h)-C(l,h-s+m-1)
    ans={m:survival(m)-survival(m+1) for m in range(s-h,min(s,t)+1)}
    assert all(v>=0 for v in ans.values()) and sum(ans.values())==C(l,h)
    return {m:w for m,w in ans.items() if w}

def check_file(path):
    doc=json.load(open(path));r,k,D=doc['r'],doc['k'],doc['scale'];l=3*r-1-k
    assert type(D) is int and D>0 and 1<=k<=3*r-1
    S={a:C(l,r-1-a.bit_count()) for a in range(1<<k)};S={a:w for a,w in S.items() if w}
    Y={e:C(l,r-e.bit_count()) for e in range(1<<k) if allowed(e,k)};Y={e:w for e,w in Y.items() if w}
    obj={('d1',a):D*w for a,w in S.items()};obj.update({('d2',a):D*w for a,w in S.items()});obj.update({('y',e):-D*w for e,w in Y.items()})
    for a in range(1<<k):
        w=C(l,r-2-a.bit_count());f=F(a,k,2)
        if w and f in Y:obj['y',f]+=D*w
    aux={};p2={}
    for a,W in S.items():
        f=F(a,k,1);a_count=a.bit_count();weights=tail_min_counts(k,a_count,l,r-1-a_count);c=collections.Counter()
        for m,w in weights.items():
            g=G(a,k,m,r)
            if f not in Y:
                if g in Y:c['y',g]+=w
            elif g not in Y or earlier(f,g,k):c['y',f]+=w
            elif earlier(g,f,k):c['y',g]+=w
            else:
                u=('p',a,m);aux[a,m]=(f,g);obj[u]=0;c[u]+=w
        if c:
            h=math.gcd(W,*c.values());p2[a]={u:v//h for u,v in c.items()};p2[a]['d2',a]=-W//h
    seen=set();counts=collections.Counter()
    for row in doc['rows']:
        *key,w=row;tag,*args=key;assert type(w) is int and w>0 and tuple(key) not in seen;seen.add(tuple(key));counts[tag]+=1
        if tag=='P1':
            a,f=args;assert a in S and f==F(a,k,1) and f in Y;coeff={('y',f):1,('d1',a):-1}
        elif tag=='P2':
            a,=args;coeff=p2[a]
        elif tag in ('PF','PG'):
            a,m,b=args;assert b==aux[a,m][tag=='PG'];coeff={('y',b):1,('p',a,m):-1}
        elif tag=='cross':
            a,=args;assert a in S;coeff={('d1',a):1,('d2',a):-1}
        elif tag in ('S1','S2','SY'):
            a,b=args;assert a!=b and earlier(a,b,k);lane={'S1':'d1','S2':'d2','SY':'y'}[tag];sign=-1 if lane=='y' else 1
            assert a in (Y if lane=='y' else S) and b in (Y if lane=='y' else S)
            coeff={(lane,a):sign,(lane,b):-sign}
        elif tag=='M':
            e,a,b=args;assert e in Y and a in S and b in S and not (e&a or e&b or a&b)
            hE,hA,hB=r-e.bit_count(),r-1-a.bit_count(),r-1-b.bit_count();assert min(hE,hA,hB)>=0 and hE+hA+hB<=l
            coeff={('y',e):1,('d1',a):-1,('d2',b):-1}
        else:raise AssertionError(tag)
        for u,v in coeff.items():assert u in obj;obj[u]+=w*v
    assert min(obj.values())>=0,[(u,v) for u,v in obj.items() if v<0][:10]
    print('EXACT VERIFIED',path,'r',r,'k',k,'scale',D,'variables',len(obj),'rows',len(seen),'min residual',min(obj.values()),'types',dict(counts))

def small_checks():
    # Enumerate all actual suffixes in small ranks; compare the independent
    # reflection formula and the earliest G prefix against literal capacities.
    checked=0;counts=0
    for r in range(2,5):
        n=3*r+1; m=n-2
        for k in range(1,m+1):
            l=m-k
            for a_count in range(r):
                h=r-1-a_count
                if not (0<=h<=l and a_count<=k):continue
                direct=collections.Counter()
                for inds in itertools.combinations(range(l),h):
                    bits=sum(1<<i for i in inds);s=k-2*a_count
                    direct[min(s+i-2*p for i,p in enumerate(P(bits,l)))]+=1
                assert direct==tail_min_counts(k,a_count,l,h);counts+=1
            for I in itertools.combinations(range(m),r-1):
                a=sum(1<<i for i in I);prefix=a&((1<<k)-1);suf=a>>k
                q=[i-2*u for i,u in enumerate(P(a,m))];mm=min(q[k:]);g=G(prefix,k,mm,r)
                if min(q)<0:assert g is None
                else:
                    best=0;last=0
                    for t in range(m+1):
                        p=min(r,min(q[t:]))
                        if p>last:assert p==last+1 and t>0;best|=1<<(t-1)
                        last=p
                    assert last==r and g==best&((1<<k)-1)
                for j in (1,):
                    f=F(prefix,k,j);assert f==F(a,m,j)&((1<<k)-1)
                checked+=1
            for I in itertools.combinations(range(m),r-2):
                a=sum(1<<i for i in I);prefix=a&((1<<k)-1);assert F(prefix,k,2)==F(a,m,2)&((1<<k)-1);checked+=1
    print('SMALL CHECKS',checked,'prefix/partner cases;',counts,'reflection distributions')
if __name__=='__main__':
    if '--small' in sys.argv:small_checks();sys.argv.remove('--small')
    for path in sys.argv[1:]:check_file(path)
