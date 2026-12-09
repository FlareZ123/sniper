import random, collections

def rankcols(cols):
    p={}
    for x in cols:
        while x:
            k=x.bit_length()-1
            if k in p:x^=p[k]
            else:p[k]=x;break
    return len(p)

def kernel(cols):
    p={}; ker=[]
    for i,x in enumerate(cols):
        y=1<<i
        while x:
            k=x.bit_length()-1
            if k in p:x^=p[k][0];y^=p[k][1]
            else:p[k]=x,y;break
        if not x:ker.append(y)
    return ker

def subs(x):
    y=x
    while True:
        yield y
        if y==0:return
        y=(y-1)&x

def get_m(cols):
    n=len(cols);N=1<<n;ranks=[rankcols(cols[i] for i in range(n) if s>>i&1) for s in range(N)]
    flats=[]; cl=[]
    for s,k in enumerate(ranks):
        t=s
        for i in range(n):
            if ranks[s|(1<<i)]==k:t|=1<<i
        cl.append(t)
        if t==s:flats.append(s)
    return n,ranks,flats,cl

def actual(n,ranks,flats,cl):
    N=1<<n;indep={k:[s for s in range(N) if s.bit_count()==k and ranks[s]==k] for k in range(max(ranks)+1)}
    ix={k:{s:i for i,s in enumerate(v)} for k,v in indep.items()}
    cycles=[]
    for s,k in enumerate(ranks):
        if k==0:cycles.append([1]);continue
        bs=[a for a in indep[k] if a&s==a]
        mat=[sum(1<<ix[k-1][a^(1<<i)] for i in range(n) if a>>i&1) for a in bs]
        cycles.append([sum(1<<ix[k][bs[i]] for i in range(len(bs)) if x>>i&1) for x in kernel(mat)])
    out={}
    for f in flats:
        k=ranks[f];base=len(indep[k]);S=collections.defaultdict(list)
        for s in subs(f):
            if cl[s]==f:S[s.bit_count()].append(s)
        ds={}; dims={j:sum(len(cycles[s]) for s in ss) for j,ss in S.items()}
        for j,ss in S.items():
            target={s:i*base for i,s in enumerate(S[j+1])} if j+1 in S else {}
            cols=[]
            for s in ss:
                for x in cycles[s]:
                    cols.append(sum(x<<target[s|(1<<i)] for i in range(n) if not s>>i&1 and s|(1<<i) in target))
            ds[j]=rankcols(cols)
        out[f]={j:d-ds.get(j-1,0)-ds[j] for j,d in dims.items() if d-ds.get(j-1,0)-ds[j]}
    return out

def poset_betti(P):
    P=sorted(P,key=lambda s:(s.bit_count(),s)); chains={-1:[()]}
    q=0
    while True:
        chains[q]=[c+(t,) for c in chains[q-1] for t in P if not c or (c[-1]!=t and c[-1]&t==c[-1])]
        if not chains[q]:break
        q+=1
    dr={-1:0}
    for d in range(q):
        ids={c:i for i,c in enumerate(chains[d-1])}
        dr[d]=rankcols([sum(1<<ids[c[:i]+c[i+1:]] for i in range(len(c))) for c in chains[d]])
    return {d:len(cs)-dr.get(d,0)-dr.get(d+1,0) for d,cs in chains.items() if len(cs)-dr.get(d,0)-dr.get(d+1,0)}

def predict(n,ranks,flats,cl):
    out={}
    for f in flats:
        k=ranks[f]
        if f==0:out[f]={0:1};continue
        if f.bit_count()==k:out[f]={};continue
        P=[t for t in flats if t!=f and t&f==t and t.bit_count()>ranks[t]]
        out[f]={k+d+2:x for d,x in poset_betti(P).items()}
    return out

if __name__=='__main__':
    random.seed(8)
    for n in range(2,10):
        for _ in range(150):
            r=random.randrange(1,min(n,5)+1)
            cols=[random.randrange(1,1<<r) for _ in range(n)]
            m=get_m(cols); a=actual(*m);b=predict(*m)
            if a!=b:
                raise AssertionError((n,r,cols,a,b,m[2]))
        print('pass',n,flush=True)
