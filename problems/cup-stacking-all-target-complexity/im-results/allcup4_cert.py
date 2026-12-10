"""Finite local certificates for the all-target reduction. No libraries."""
from collections import deque

def graph(selected=False):
    g={}
    def e(x,y):g.setdefault(x,set()).add(y);g.setdefault(y,set()).add(x)
    e('r','a');e('a','b');e('b','h');e('h','s')
    if selected:
        for x in ('y','z'):
            e('a',x);e('s',x);e('c',x)
        e('h','c')
    else:
        e('a','virtual');e('virtual','s')
    for i in range(3):
        w,p,u,v=[f'{x}{i}' for x in 'wpuv']
        for x,y in [('b',w),(w,p),('a',p),(p,u),(p,v),(u,v)]:e(x,y)
    return g

# Space-separated source,destination pairs in chronological group order.
CERT={
's': 'h s w0 b b s p1 u1 u1 w1 w1 s u0 p0 v0 p0 p0 v1 v1 s r a a w2 w2 s u2 p2 v2 p2 p2 s',
'w0':'s h h w0 v0 u0 u0 w0 p0 w0 b w1 w1 w0 p2 w2 w2 w0 r a v2 u2 a u2 u2 w0 u1 p1 v1 p1 p1 w0',
'p0':'u0 p0 v0 p0 w0 p0 a r r p0 s h h w1 w1 p0 p1 u1 v1 u1 u1 p0 w2 b b p0 p2 u2 v2 u2 u2 p0',
'u0':'v0 u0 b w0 w0 u0 r a s h a h h u0 p1 w1 v1 u1 w1 u1 u1 u0 p0 u0 p2 w2 v2 u2 w2 u2 u2 u0',
'b':'h b y s s b c z z b w0 b w1 b w2 b u0 p0 p0 b r a a v0 v0 b p1 u1 v1 u1 u1 b p2 u2 v2 u2 u2 b',
'h':'s h c h b w0 w0 h w1 p1 u1 p1 p1 h p2 w2 v2 u2 w2 u2 u2 h a y y r r v1 v1 h v0 p0 p0 z z u0 u0 h',
}

def check(t,seq,g):
    ds={}
    for s in g:
        d={s:0};q=deque([s])
        while q:
            x=q.popleft()
            for y in g[x]:
                if y not in d:d[y]=d[x]+1;q.append(y)
        ds[s]=d
    cup={x:1 for x in g if x!='virtual'}
    xs=seq.split();assert len(xs)==2*(len(cup)-1)
    for s,v in zip(xs[::2],xs[1::2]):
        assert cup[s]>0 and cup[v]>0 and ds[s][v]==cup[s],(t,s,v,cup[s],ds[s][v])
        cup[v]+=cup[s];cup[s]=0
    assert cup[t]==len(cup) and sum(x>0 for x in cup.values())==1
    return len(xs)//2

if __name__=='__main__':
 for t,s in CERT.items():print(t,check(t,s,graph(t in ('b','h'))),'moves PASS')
