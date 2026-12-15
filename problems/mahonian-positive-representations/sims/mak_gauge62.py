"""Gauge-aware clipped-core compiler for the full narrow MAK lattice.
All enumeration, feasibility certificates and replay arithmetic use integers.
"""
from mak_clip62 import *
P4=tuple(permutations(range(4)));I4={p:i for i,p in enumerate(P4)}
def qtype(t):return I4[std(t)]
Q0=tuple(int(x>a and x>y)+int(b>y and x<y) for x,a,b,y in P4)
G=[]
for x,a,b,y in P4:
    g=[0]*12;g[typ((x,b,y))]+=1;g[typ((a,b,y))]-=1
    g[6+typ((x,a,b))]+=1;g[6+typ((x,a,y))]-=1;G.append(tuple(g))
G=tuple(G)
COL=(0,1,2,3,6,7,8);ROW=(2,3,4,5,8,12,14)
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def inverse(A):
    n=len(A);B=[[Fraction(x) for x in r]+[Fraction(i==j) for j in range(n)] for i,r in enumerate(A)]
    for i in range(n):
        j=next(j for j in range(i,n) if B[j][i]);B[i],B[j]=B[j],B[i]
        v=B[i][i];B[i]=[x/v for x in B[i]]
        for j in range(n):
            if i!=j:
                v=B[j][i];B[j]=[x-v*y for x,y in zip(B[j],B[i])]
    assert all(x.denominator==1 for r in B for x in r)
    return [tuple(map(int,r[n:])) for r in B]

def gauge_catalogue():
    B=[tuple(r[i] for i in COL) for r in G];D=inverse([B[i] for i in ROW]);N=[tuple(dot(r,c) for c in zip(*D)) for r in B]
    assert [N[i] for i in ROW]==[tuple(int(i==j) for j in range(7)) for i in range(7)]
    assert all(tuple(dot(N[i], [G[j][c] for j in ROW]) for i in range(24))==tuple(r[c] for r in G) for c in range(12))
    assert sum(Q0)==12 and not any(map(sum,zip(*G)))
    def comps(n,k):
        if k==0:yield ()
        else:
            for i in range(n+1):
                for v in comps(n-i,k-1):yield (i,)+v
    out=[]
    for u in comps(12,7):
        d=tuple(a-Q0[i] for a,i in zip(u,ROW));q=tuple(x+dot(r,d) for x,r in zip(Q0,N))
        if min(q)<0:continue
        z=[0]*12
        for i,r in zip(COL,D):z[i]=dot(r,d)
        assert tuple(a+dot(r,z) for a,r in zip(Q0,G))==q
        out.append((q,tuple(z)))
    assert len(out)==44
    return sorted(out,key=lambda a:(sum(abs(x) for x in a[1]),a[0]))

def shift(W,z):
    W=list(W);u,v=z[:6],z[6:]
    for i in range(6):
        for t in (0,6,12):W[t+i]+=u[i]-v[i]
        W[30+i]-=u[i];W[42+i]+=v[i]
    return tuple(W)

class GaugeContext(Context):
    def gaugefeatures(self,t):
        f=[];x=t[-1]
        if len(t)>=2:
            y=t[-2];px=self.position(x);py=self.position(y)
            for u,v in self.leftpairs:
                if py>self.pos[v]:f.append(qtype((u,v,y,x)))
            if y not in self.left:
                for u,v in self.rightpairs:
                    if px<self.pos[u]:f.append(qtype((y,x,u,v)))
        if len(t)>=4 and x not in self.removed:
            for i in range(len(t)-3):
                if t[i] not in self.removed:f.append(qtype((t[i],t[i+1],t[-2],x)))
        return tuple(f)

def gauge_graph(order,L,strip,patterns=False):
    C=GaugeContext(order,strip);start=(0,());states=[start];index={start:0};edges=[];end=[]
    for i,(p,win) in enumerate(states):
        if p==C.m:end.append(i);continue
        choices=[(C.markers[p][0],p+1)] if p!=C.h else [(g,p) for g in C.gaps]+[(C.markers[p][0],p+1)]
        for tag,np in choices:
            for full in extensions(win,tag):
                k,f=C.cost(full,p);gf=C.gaugefeatures(full);ns=(np,normalize(full[-(L-1):]));j=index.get(ns)
                if j is None:j=len(states);index[ns]=j;states.append(ns)
                edges.append((i,j,k,f,gf,C.pattern(full) if patterns else None))
    sink=len(states);states.append((C.m+1,()))
    edges.extend((i,sink,0,(),(),C.pattern(states[i][1]) if patterns else None) for i in end)
    return C,states,edges,sink

def specialize(g,q):
    C,states,E,t=g;delta=[x-y for x,y in zip(q,Q0)]
    return C,states,[(u,v,k+sum(delta[i] for i in gf),f,pat) for u,v,k,f,gf,pat in E],t

def gauge_long(w,q,L,strip):
    return sum(q[qtype((w[i],w[i+1],w[j-1],w[j]))] for i in range(strip,len(w)-strip) for j in range(i+max(3,L),len(w)-strip))

def gauge_path(w,W,q,z,L,strip):
    n=len(w);h=max(2,strip+1);m=w[:h]+w[-h:];C=GaugeContext(std(m),strip)
    tags=[2*sum(y<x for y in m)+int(x in m) for x in w];cost=0;V=shift(W,z);delta=[x-y for x,y in zip(q,Q0)]
    for j in range(n):
        s=max(0,j-L+1);t=tuple((tags[i],sum(tags[z]==tags[i] and w[z]<w[i] for z in range(s,j+1))) for i in range(s,j+1));p=min(j,h) if j<n-h else 2*h+j-n
        b,cols=C.cost(t,p);cost+=b+sum(V[i] for i in cols)+sum(delta[i] for i in C.gaugefeatures(t))
    return cost

def test_catalogue(data,L=3,k=1):
    cat=gauge_catalogue();Ws={name:expand(key) for name,key in data};orders=list(permutations(range(2*max(2,k+1))))
    available={name:set(range(len(cat))) for name in Ws};choices={name:[] for name in Ws};active=set(Ws)
    shifted={name:[shift(W,z) for q,z in cat] for name,W in Ws.items()}
    for count,o in enumerate(orders):
        g=gauge_graph(o,L,k);graphs=[specialize(g,q) for q,z in cat]
        for name in sorted(active):
            valid=[];vs=shifted[name]
            search=sorted(available[name])+[i for i in range(len(cat)) if i not in available[name]]
            for i in search:
                if valid and i not in available[name]:break
                if potential(graphs[i],vs[i])[1]=='pass':valid.append(i)
            available[name].intersection_update(valid)
            if valid:choices[name].append(valid[0])
            else:active.remove(name);choices[name].append(None)
        if count%4==3 or count+1==len(orders):print('chambers',count+1,'of',len(orders),'remaining',len(active),'common',sum(bool(available[n]) for n in active),flush=True)
        if not active:break
    fixed={name:min(available[name]) for name in active if available[name]};varying={name:choices[name] for name in active};failed={name:orders[len(choices[name])-1] for name in Ws if name not in active}
    return cat,orders,fixed,varying,failed

STAR_Z=(1,0,1,0,0,0,0,0,0,0,0,0)
STAR_Q=tuple(a+dot(r,STAR_Z) for a,r in zip(Q0,G))
assert set(STAR_Q)=={0,1}
TWIN_ROWS=(('twin67','cdbcddabdac9dddcdccbcdbbbbcdcccdab'),('twin67rev','dcccccaceac9cdecccdbccbabbccdcccbc'))

def gauge_certificate(W,q=STAR_Q,z=STAR_Z,L=3,strip=1):
    h=max(2,strip+1);m=2*h;cert=Counter();V=shift(W,z)
    assert tuple(a+dot(r,z) for a,r in zip(Q0,G))==q and min(q)>=0
    for order in permutations(range(m)):
        g=specialize(gauge_graph(order,L,strip,True),q);C,states,E,t=g;D,why=potential(g,V)
        assert why=='pass',(order,why)
        for u,v,k,f,pat in E:
            c=k+sum(V[i] for i in f)+D[u]-D[v];assert c>=0
            if c:cert[pat]+=c
        if D[t]:cert[C.pattern(())]+=D[t]
    k=strip;ell=2*k+L+1;i=k;j=k+L
    anchor_mask=sum(1<<r for r in range(k-1))+sum(1<<r for r in range(ell-k,ell-1))
    mask=anchor_mask+sum(1<<r for r in range(i,j-2))+(1<<(j-1))
    for p in permutations(range(ell)):
        c=q[qtype((p[i],p[i+1],p[j-1],p[j]))]
        if c:cert[p,mask,bool(k),bool(k)]+=c
    for n in range(4,m):
        for w in permutations(range(n)):
            c=score(w,W);assert c>=0
            if c:cert[w,(1<<(n-1))-1,True,True]+=c
    return cert

def star_census(data,L=3,k=1):
    assert len({key for _,key in data})==len(data)
    active={n:shift(expand(key),STAR_Z) for n,key in data};failed={};states=edges=0
    for o in permutations(range(2*max(2,k+1))):
        g=specialize(gauge_graph(o,L,k),STAR_Q);states+=len(g[1]);edges+=len(g[2])
        for n in sorted(active):
            why=potential(g,active[n])[1]
            if why!='pass':failed[n]=(why,o);del active[n]
    print('single star gauge passes',len(active),'of',len(data),'graph states',states,'edges',edges,flush=True)
    print('star failures',failed,flush=True)
    return active,failed

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--data');ap.add_argument('--catalogue',action='store_true');ap.add_argument('--strip',type=int,default=1);ap.add_argument('--span',type=int,default=3);ap.add_argument('--check',type=int,default=0);ap.add_argument('--star',action='store_true');ap.add_argument('--cert-key',action='append',default=[]);ap.add_argument('--cert-all',type=int,default=0);a=ap.parse_args()
    cat=gauge_catalogue();print('integral gauges',len(cat),flush=True)
    if a.check:
        W=expand('c'*34);n=0
        for m in range(2*max(2,a.strip+1),a.check+1):
            for w in permutations(range(m)):
                for q,z in cat:assert gauge_path(w,W,q,z,a.span,a.strip)==score(w,W)-gauge_long(w,q,a.span,a.strip),(w,q,z)
                n+=1
        print('exact literal gauge-path checks',n*len(cat),flush=True)
    data=(catalogue()+list(TWIN_ROWS)) if a.catalogue else []
    if a.data:data += [tuple(l.split('|')) for l in pathlib.Path(a.data).read_text().splitlines() if l.strip()]
    if data and a.star:
        active,failed=star_census(data,a.span,a.strip)
        if a.catalogue and a.span==3 and a.strip==1:assert len(active)==188 and not failed
        if a.cert_all:
            total=terms=0
            for name,key in data:
                if name in active:
                    W=expand(key);cert=gauge_certificate(W,L=a.span,strip=a.strip);total+=verify_certificate(cert,W,a.cert_all);terms+=len(cert)
            print("explicit certificate totals",len(active),terms,total,flush=True)
    elif data:
        cat,orders,fixed,varying,failed=test_catalogue(data,a.span,a.strip)
        print('common gauge passes',len(fixed),'chamber-specific passes',len(varying),'failures',len(failed),flush=True)
        print('fixed',fixed);print('varying',varying);print('failed',failed)

    for key in a.cert_key:
        W=expand(key);cert=gauge_certificate(W,L=a.span,strip=a.strip)
        print('explicit star certificate',key,'terms',len(cert),'checks',verify_certificate(cert,W,7),flush=True)
