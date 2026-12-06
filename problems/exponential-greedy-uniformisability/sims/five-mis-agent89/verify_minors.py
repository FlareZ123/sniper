"""Exact polynomial positivity checker for four-label greedy minors.
No external libraries. Polynomial monomials use a packed 6-bit exponent per variable.
"""
from collections import Counter,defaultdict
from functools import lru_cache
from pathlib import Path
BITS=6; LIM=(1<<BITS)-1

def var(i):return 1<<(BITS*i)
def add(a,b,sg=1):
    z=a.copy()
    for k,v in b.items():
        x=z.get(k,0)+sg*v
        if x:z[k]=x
        elif k in z:del z[k]
    return z

def times_var(a,i):return {k+var(i):v for k,v in a.items()}
def bits(d):
    while d:
        k=d&-d;yield k.bit_length()-1;d-=k

def times_lin(a,d):
    z={}
    for i in bits(d):
        for k,v in a.items():
            q=k+var(i);z[q]=z.get(q,0)+v
    return {k:v for k,v in z.items() if v}

def times_poly(a,b):
    z={}
    for k,u in a.items():
        for l,v in b.items():
            q=k+l;z[q]=z.get(q,0)+u*v
    return {k:v for k,v in z.items() if v}

def exact_div_lin(a,d):
    # Polynomial division by the monic variable sum, leading variable=max(bits).
    lead=d.bit_length()-1;shift=BITS*lead;unit=var(lead);low=[var(i) for i in bits(d^(1<<lead))]
    groups=[{} for _ in range(LIM+1)]
    for k,v in a.items():groups[(k>>shift)&LIM][k]=v
    q={}
    for e in range(LIM,0,-1):
        for k,v in groups[e].items():
            if not v:continue
            j=k-unit;q[j]=v
            for u in low:
                kk=j+u;groups[e-1][kk]=groups[e-1].get(kk,0)-v
    return q if not any(groups[0].values()) else None

def scale(a,factors):
    for d,e in factors.items():
        for _ in range(e):a=times_lin(a,d)
    return a

def cancel(a,D):
    if not a:return {},Counter()
    D=D.copy()
    for d,e in list(D.items()):
        for _ in range(e):
            q=exact_div_lin(a,d)
            if q is None:break
            a=q;D[d]-=1
        if not D[d]:del D[d]
    return a,D

def sum_rat(terms):
    D=Counter()
    for a,d in terms:
        if a:D=D|d
    out={}
    for a,d in terms:
        if a:out=add(out,scale(a,D-d))
    return cancel(out,D)

def mul_rat(a,b):return cancel(times_poly(a[0],b[0]),a[1]+b[1])

def laws(f):
    @lru_cache(None)
    def p(L):
        if L.bit_count()==1:return tuple(({0:1} if L==1<<i else {},Counter()) for i in range(5))
        choices=[j for j,P in enumerate(f) if (P&L) not in (0,L)]
        d=sum(1<<j for j in choices);assert d
        vals=[(j,p(f[j]&L)) for j in choices]
        ans=[]
        for i in range(5):
            a,D=sum_rat([(times_var(t[i][0],j),t[i][1]) for j,t in vals]);ans.append(cancel(a,D+Counter({d:1})))
        return tuple(ans)
    return p(31)

def minor(f,a,b,c,d,sg):
    p=laws(f);x=mul_rat(p[a],p[b]);y=mul_rat(p[c],p[d]);z,D=sum_rat([x,({k:-v for k,v in y[0].items()},y[1])]);z={k:sg*v for k,v in z.items()}
    return z,D

if __name__=='__main__':
    ncases=identities=terms=0
    for line in Path(__file__).with_name('minor_cases.txt').read_text().splitlines():
        a,b=line.split(':');f=tuple(map(int,a.split(',')));i,j,k,l,sg=map(int,b.split(','))
        assert len({i,j,k,l})==4 and set((i,j,k,l))<=set(range(5)) and sg in (-1,0,1)
        z,D=minor(f,i,j,k,l,sg or 1)
        if sg:
            assert z and all(c>0 for c in z.values()),(f,len(z))
            ncases+=1;terms+=len(z)
        else:
            assert not z and {0,1,2}<=set((i,j,k,l))
            identities+=1
        print(f,(i,j,k,l,sg),len(z),flush=True)
    assert (ncases,identities)==(64,6)
    print('PASS',ncases,identities,terms)
