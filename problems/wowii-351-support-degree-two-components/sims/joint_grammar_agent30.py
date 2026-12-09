"""All-order min-plus grammar for joint induced-component inequalities."""
from itertools import product
INF=10**9

def put(d,k,v):
    if v<d.get(k,INF): d[k]=v;return True
    return False

def certificate(W,A,B,H,steps=100):
    L=[(t,d,a,h) for t,d,a,h in product(range(3),range(2),range(2),range(2)) if t or a]
    def feat(x):
        t,d,a,h=x
        return (1 if t==0 else 0)|(2 if t==1 else 0)|(4*d)
    def bits(x):
        t,d,a,h=x
        return (a,int(t==1 or h),h)
    weights=(A,B,H)
    def vertex(x):return W*x[1]-sum(w*z for w,z in zip(weights,bits(x)))
    def edge(x,y):return sum(w*u*v for w,u,v in zip(weights,bits(x),bits(y)))
    def good(x,m):
        t,d,a,h=x
        return bool(m&4) and h==bool(m&2) and a==(t==0 or bool(m&1))
    f=[feat(x) for x in L];ed=[[edge(x,y) for y in L] for x in L];P=sorted(set(f))
    F=[{(0,0):0} for x in L];D={}
    for itr in range(steps):
        change=False
        for i,x in enumerate(L):
            for (count,mask),v in F[i].items():
                if count!=x[0]:continue
                for p in P:
                    if good(x,p|mask):change|=put(D,(p,i),v+vertex(x))
        for i,x in enumerate(L):
            if x[0]==0:continue
            child={}
            for j,y in enumerate(L):
                if (f[i],j) in D and not (f[j]&~((1 if x[2] else 0)|2*x[3]|4)):put(child,f[j],D[f[i],j]+ed[i][j])
            for (c,m),v in list(F[i].items()):
                if x[0]==1 and c:continue
                for g,w in child.items():change|=put(F[i],(min(c+1,2),m|g),v+w)
        if not change:
            vals=[D[f[j],i]+D[f[i],j]+ed[i][j] for i,x in enumerate(L) for j,y in enumerate(L)
                  if (x[0] or y[0]) and (f[j],i) in D and (f[i],j) in D]
            return min(vals),itr+1,len(D),sum(map(len,F))
    return None

if __name__=='__main__':
    for w in [(10,9,9,0),(5,0,0,4),(9,2,2,6),(16,9,9,6)]:
        r=certificate(*w)
        print(w,r)
        assert r is not None and r[0]==2
