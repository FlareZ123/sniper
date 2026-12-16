"""Exact diagnostics for nested witnesses and low-degree witness peeling."""
from fractions import Fraction
import networkx as nx

def audit(g):
    n=len(g); full=(1<<n)-1; edges=list(g.edges()); adj=[0]*n
    for u,v in edges: adj[u]|=1<<v;adj[v]|=1<<u
    def c(mask, missing=None):
        a=adj
        if missing is not None:
            u,v=missing;a=adj.copy();a[u]^=1<<v;a[v]^=1<<u
        count=0
        while mask:
            count+=1; front=mask&-mask;mask^=front
            while front:
                x=front&-front;front^=x
                y=a[x.bit_length()-1]&mask;mask^=y;front|=y
        return count
    C=[c(full^s) for s in range(full+1)]
    tau=min((Fraction(s.bit_count(),z) for s,z in enumerate(C) if z>1),default=Fraction(n))
    if tau>1:return (0,0,0)
    tights=[s for s in range(1,full+1) if tau*C[s]==s.bit_count()]
    nested=peel=cross=0
    for u,v in edges:
        ep=(1<<u)|(1<<v)
        if c(full,(u,v))!=1:continue
        for t in range(1,full+1):
            if t&ep or tau*c(full^t,(u,v))<=t.bit_count():continue
            for s in tights:
                if s&ep!=ep:continue
                assert s&t and t&~s,(g.edges(),s,t,ep)
                nested+=1
            if tau.numerator==1 and tau.denominator>=2 and t.bit_count()>=2:
                k=tau.denominator
                for w in range(n):
                    if t>>w&1 and adj[w].bit_count()==k+1:
                        t1=t^(1<<w)
                        assert C[t1]==k*t1.bit_count()
                        assert c(full^t1,(u,v))==C[t1]+1
                        peel+=1
    if tau.numerator==1 and tau.denominator>=2:
        k=tau.denominator
        for s in tights:
            for t in tights:
                if not s&t:continue
                A=s&~t;B=t&~s;U=s|t;I=s&t
                ec=sum(bool(((A>>u)&1 and (B>>v)&1)or((A>>v)&1 and (B>>u)&1)) for u,v in edges)
                assert k*U.bit_count()-C[U]+k*I.bit_count()-C[I]<=ec
                cross+=1
    return nested,peel,cross

if __name__=='__main__':
    N=[0,0,0]; n=0
    for g in nx.graph_atlas_g():
        if len(g)>=3 and nx.is_connected(g):
            n+=1;N=[x+y for x,y in zip(N,audit(g))]
    print(n, 'graphs; crossing-required instances, witness peels, tight uncrossing:',*N)
