"""Agent 110: exact non-tight distance-seven extremal exclusion.
Python 3.10+ standard library, no randomness or external libraries.
Run without arguments (or --t7) to replay all 160 labelled templates.
The mathematical reduction is in upper-grid-rigidity-agent110.md.
A surviving template would disprove the finite exclusion; constraints used
here are necessary for a rooted graph, not assumed sufficient for one.
"""
from itertools import combinations, product
import time,sys

class Template:
    def __init__(self,t,p,e,l,D,extras):
        q=t-p;A=q+e-1;B=p+e-1;H=l+t+e
        self.t,self.p,self.q,self.e,self.l,self.D=t,p,q,e,l,D
        self.levels=[[] for _ in range(H+1)];self.h={};self.edges=set();self.arcs=set();self.membership={};self.cross=[]
        def add(n,h,m=0):
            assert n not in self.h
            self.levels[h].append(n);self.h[n]=h;self.membership[n]=m
        def edge(a,b):
            assert self.h[b]==self.h[a]+1,(a,b)
            self.edges.add((a,b))
        def anc(a,b):
            if self.h[a]==self.h[b]-1:edge(a,b)
            else:
                assert self.h[a]<self.h[b],(a,b)
                self.arcs.add((a,b))
        for k in range(l):add('O'+str(k),k,3)
        for k in range(l-1):edge('O'+str(k),'O'+str(k+1))
        for c in 'ab':add(c+'0',l,3)
        # Only the chosen root-to-a path is mandatory. The other median can have a different stem.
        edge('O'+str(l-1),'a0')
        for s,r,m in [('X',p,1),('Y',q,2)]:
            for i in range(1,r):
                for c in 'ab':add(c+s+str(i),l+i,m)
            for i in range(r-1):add('z'+s+str(i),l+i,m)
            add(s+'0',l+r,m)
            for c in 'ab':
                prev=c+'0'
                for i in range(1,r):edge(prev,c+s+str(i));prev=c+s+str(i)
                edge(prev,s+'0')
            for i in range(r-1):
                edge('z'+s+str(i),'a'+s+str(i+1))
                if i:edge('z'+s+str(i-1),'z'+s+str(i))
        for i in range(1,A+1):add('X'+str(i),l+p+i);edge('X'+str(i-1),'X'+str(i))
        for j in range(1,B+1):add('Y'+str(j),l+q+j);edge('Y'+str(j-1),'Y'+str(j))
        add('V',H);edge('X'+str(A),'V');edge('Y'+str(B),'V')
        self.good=[]
        for i in range(1,A+1):
            for j in range(1,B+1):
                if D[i,j]==D[i-1,j]==D[i,j-1]:
                    n=f'G{i}_{j}';add(n,l+i+j-D[i,j]);self.good.append((i,j,n))
                    anc(n,'X'+str(i));anc(n,'Y'+str(j))
        for k,(h,m) in enumerate(extras):add('E'+str(k),h,m)
        # symmetric descending spines coincide when no extra in that side/height.
        for s,r,m in [('X',p,1),('Y',q,2)]:
            for i in range(r-1):
                if not any(h==l+i and em&m for h,em in extras):edge('z'+s+str(i),'b'+s+str(i+1))
        # Exact rectangle ranks and chosen maximal common lowers.
        for i in range(A+1):
            for j in range(B+1):self.cross.append(('X'+str(i),'Y'+str(j),l+i+j-D[i,j]))
        # The chosen stem to the common median a0 lies in both lower ideals.

class Search:
    def __init__(self,T,stop=True,verbose=False):
        self.T=T;self.t=T.t;self.l=T.l;self.stop=stop;self.verbose=verbose
        self.names=sum(T.levels,[]);self.ids={n:i for i,n in enumerate(self.names)};self.n=len(self.names)
        self.h=[T.h[n] for n in self.names];self.bits=[1<<i for i in range(self.n)]
        self.layers=[[self.ids[n] for n in L] for L in T.levels];self.masks=[sum(self.bits[i] for i in L) for L in self.layers]
        self.membership=[T.membership[n] for n in self.names]
        self.ideals={m:sum(self.bits[i] for i in range(self.n) if self.membership[i]&m)for m in (1,2)}
        self.x=self.ids['X0'];self.y=self.ids['Y0'];self.v=self.ids['V'];self.a=self.ids['a0'];self.b=self.ids['b0']
        self.xchain=sum(self.bits[i] for i,n in enumerate(self.names)if n.startswith('X'));self.ychain=sum(self.bits[i]for i,n in enumerate(self.names)if n.startswith('Y'))
        self.req=[0]*self.n;self.reqanc=[0]*self.n;self.cross=[{}for _ in range(self.n)]
        for a,b in T.edges:self.req[self.ids[b]]|=self.bits[self.ids[a]]
        for a,b in T.arcs:self.reqanc[self.ids[b]]|=self.bits[self.ids[a]]
        for a,b,h in T.cross:self.cross[self.ids[a]][self.ids[b]]=h;self.cross[self.ids[b]][self.ids[a]]=h
        self.anc=[0]*self.n;self.pred=[0]*self.n;self.anc[0]=1
        self.allowed=[]
        for i,n in enumerate(self.names):
            mask=self.masks[self.h[i]-1] if self.h[i] else 0
            for m in (1,2):
                if self.membership[i]&m:mask&=self.ideals[m]
            # no opposite upper chain below X/Y before V; no upper chain below grid vertex
            if n.startswith('X'):mask&=~self.ychain
            if n.startswith('Y'):mask&=~self.xchain
            if n.startswith('G'):mask&=~(self.xchain|self.ychain)
            self.allowed.append(mask)
        self.nodes=[0]*len(self.layers);self.calls=0;self.sol=0;self.start=time.monotonic()
    def maxcommon(self,a,b):
        s=a&b;h=self.h[s.bit_length()-1];return h,(s&self.masks[h]).bit_count()
    def check_vertex(self,i,anc):
        n=self.names[i];h=self.h[i]
        if self.reqanc[i]&~anc:return False
        # All lower ideal memberships inherited downwards and exact at caps.
        if i==self.x and anc!=self.ideals[1]:return False
        if i==self.y and anc!=self.ideals[2]:return False
        if n.startswith('a') and anc&self.bits[self.b]:return False
        if n.startswith('b') and anc&self.bits[self.a]:return False
        if n.startswith('z') and anc&(self.bits[self.a]|self.bits[self.b]):return False
        if n.startswith('X') and anc&self.ychain:return False
        if n.startswith('Y') and anc&self.xchain:return False
        if n.startswith('G') and anc&(self.xchain|self.ychain):return False
        return True
    def pair(self,i,j,anc):
        h,c=self.maxcommon(anc,self.anc[j]);d=self.h[i]+self.h[j]-2*h
        if j in self.cross[i] and self.cross[i][j]!=h:return None
        if c>1 and d<self.t:return None
        if (i==self.x and j==self.y)or(i==self.y and j==self.x):
            if d!=self.t or c<2:return None
        return True
    def candidates(self,i):
        h=self.h[i];mask=self.allowed[i];must=self.req[i]
        if must&~mask:return []
        prev=self.layers[h-1];res=[];optional=mask&~must;p=optional
        while True:
            s=must|p
            if s:
                pred=[j for j in prev if s&self.bits[j]]
                ok=True
                if h>=2:
                    for a,b in combinations(pred,2):
                        if (self.anc[a]&self.anc[b]&self.masks[h-2]).bit_count()!=1:ok=False;break
                if ok:
                    anc=self.bits[i]
                    for j in pred:anc|=self.anc[j]
                    if self.check_vertex(i,anc):
                        for j in range(self.layers[h][0]):
                            b=self.pair(i,j,anc)
                            if b is None:ok=False;break
                        if ok:res.append((s,anc))
            if p==0:break
            p=(p-1)&optional
        return res
    def layer(self,h):
        if h==len(self.layers):
            self.sol+=1
            print('SOLUTION',self.sol,[(self.names[i],[self.names[j]for j in range(self.n)if self.pred[i]&self.bits[j]])for i in range(1,self.n)],flush=True)
            return self.stop
        self.nodes[h]+=1;self.calls+=1
        if self.verbose and self.calls%100000==0:print('progress',self.calls,self.nodes,time.monotonic()-self.start,flush=True)
        L=self.layers[h];opts={i:self.candidates(i) for i in L}
        if any(not opts[i] for i in L):return False
        order=sorted(L,key=lambda i:len(opts[i]))
        cover=self.masks[h-1];cover_x=cover&self.ideals[1]&~self.bits[self.x];cover_y=cover&self.ideals[2]&~self.bits[self.y]
        def rec(k,used,used_x,used_y,chosen):
            if k==len(order):
                if used!=cover or used_x&cover_x!=cover_x or used_y&cover_y!=cover_y:return False
                if self.v in L and self.anc[self.v]!=(1<<self.n)-1:return False
                return self.layer(h+1)
            i=order[k]
            for s,anc in opts[i]:
                ok=True
                for j in chosen:
                    b=self.pair(i,j,anc)
                    if b is None:ok=False;break
                if not ok:continue
                self.anc[i]=anc;self.pred[i]=s
                m=self.membership[i]
                if rec(k+1,used|s,used_x|(s if m&1 else 0),used_y|(s if m&2 else 0),chosen+[i]):return True
            return False
        return rec(0,0,0,0,[])

def matrices(p,q,e,maxgood,bonus=None):
    """All monotone D with steps 0/1 and prescribed final boundaries; bonus=None, X, or neither."""
    A=q+e-1;B=p+e-1;D={(0,0):0}
    coords=[(i,j)for j in range(B+1)for i in range(A+1)if i or j]
    def rec(k,good):
        if good>maxgood:return
        if k==len(coords):yield dict(D);return
        i,j=coords[k]
        lo=max(0,i-q+1,j-p+1);hi=e
        if i:lo=max(lo,D[i-1,j]);hi=min(hi,D[i-1,j]+1)
        if j:lo=max(lo,D[i,j-1]);hi=min(hi,D[i,j-1]+1)
        if i==A or j==B:lo=max(lo,e)
        if bonus=='X' and (i,j)==(1,0):lo=max(lo,1)
        if bonus=='neither' and (i,j)in ((1,0),(0,1)):hi=min(hi,0)
        for d in range(lo,hi+1):
            D[i,j]=d;g=int(i>0 and j>0 and d==D[i-1,j]==D[i,j-1])
            yield from rec(k+1,good+g)
        D.pop((i,j),None)
    yield from rec(0,0)

def extra_options(t,p,e,l,k):
    q=t-p;H=l+t+e
    opts=[]
    for h in range(1,H):
        for m in range(4):
            # Additional vertices in a lower ideal must be strictly below that cap.
            if m&1 and h>=l+p:continue
            if m&2 and h>=l+q:continue
            if m==3 and h>l:continue
            opts.append((h,m))
    from itertools import combinations_with_replacement
    yield from combinations_with_replacement(opts,k)

def run(t,p,e,l,n,bonus=None,upto=False,verbose=False):
    q=t-p;A=q+e-1;B=p+e-1;baseline=4*t+2*e+l-3
    total=0;matrices_count=0;ts=time.monotonic();nsol=0;nodes=0
    for D in matrices(p,q,e,n-baseline,bonus):
        matrices_count+=1
        good=sum(D[i,j]==D[i-1,j]==D[i,j-1]for i in range(1,A+1)for j in range(1,B+1))
        rem=n-baseline-good
        extras_iter=(extra for k in (range(rem+1) if upto else [rem]) for extra in extra_options(t,p,e,l,k))
        for extra in extras_iter:
            S=Search(Template(t,p,e,l,D,extra),verbose=verbose)
            S.layer(1);total+=1;nsol+=S.sol;nodes+=S.calls
            if verbose:print('template',extra,'solutions',S.sol,'nodes',S.nodes,flush=True)
            if S.sol:raise SystemExit('counterexample: nonempty necessary-constraint search')
    print(dict(t=t,p=p,e=e,l=l,n=n,matrices=matrices_count,templates=total,
               partial_layers=nodes,solutions=nsol,seconds=round(time.monotonic()-ts,3)),flush=True)
    return matrices_count,total,nsol

if __name__=='__main__':
    if len(sys.argv)==1 or sys.argv[1]=='--t7':
        # The complete n=36 non-tight frontier, proved in the manuscript.
        assert run(7,1,1,1,36,'X')==(1,136,0)
        assert run(7,3,1,1,36,'neither')==(9,24,0)
        print('PASS: all 160 non-tight distance-seven equality templates excluded')
    else:
        t,p,e,l,n=map(int,sys.argv[1:6]);bonus=sys.argv[6] if len(sys.argv)>6 else None
        if bonus=='--upto':bonus=None
        run(t,p,e,l,n,bonus,'--upto' in sys.argv,'--verbose' in sys.argv)
