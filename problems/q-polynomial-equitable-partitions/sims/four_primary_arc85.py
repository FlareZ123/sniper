#!/usr/bin/env python3
"""Exact three-row necessary-condition certificate; see FourPrimaryArc85.lean.
No SAT solver or external dependency. All states, residues, masks, and
compatibility computations are exact integers.
"""
import itertools,time

def partitions(d):
    def go(t):
        if len(t)==d:yield t;return
        for i in range(max(t)+2):yield from go(t+(i,))
    return list(go((0,)))

def coarser(a,b):
    return all(b[i]!=b[j] or a[i]==a[j] for i in range(len(a)) for j in range(i))

def firstcut(f):
    if f[0]==f[1]:
        return next((('h',i+1) for i in range(2,len(f)) if f[i]!=f[0]),None)
    return next((('l',i) for i in range(2,len(f)) if f[i]!=f[i-2]),None)

def state(r):return ((r+1)//2,(r+2)//2)
def color(r):
    l,h=state(r);return 0 if l!=h else (1 if l%2 else 2)
def pair(f,r):
    l,h=state(r);return tuple(sorted((f[l-1],f[h-1])))
def bits(xs):return sum(1<<x for x in xs)

def run(d,rounds=3):
    cut=lower=True
    P=partitions(d);p=tuple(i%2 for i in range(d));Q=[f for f in P if firstcut(f)]
    # states indexed 1..2d-1
    S=range(1,2*d);N=24;ALL=bits(S);maskstate=bits([2*d-2,2*d-1]);PC=[0]+[color(r) for r in S]
    allowedP=[0]+[bits(s for s in S if PC[s]==PC[r]) for r in S]
    pLto=[0]+[bits(s for s in S if PC[s]==PC[r] and state(r)[0]<=state(s)[0]+1) for r in S]
    pLfrom=[0]+[bits(s for s in S if PC[s]==PC[r] and state(s)[0]<=state(r)[0]+1) for r in S]
    qadj={}
    for f in Q:
        c,t=firstcut(f);j=0 if c=='l' else 1
        qadj[f]=[0]+[bits(s for s in S if pair(f,r)==pair(f,s) and abs(state(r)[0]-state(s)[0])<=1 and abs(state(r)[1]-state(s)[1])<=1 and (not cut or (state(r)[j]>=t)==(state(s)[j]>=t))) for r in S]
    # cache union support for all subsets
    def tab(a):return [bits(s for s in S if any(m>>r&1 and a[r]>>s&1 for r in S)) for m in range(1<<(2*d))]
    qtab={f:tab(qadj[f]) for f in Q};pt=tab(allowedP);plt=tab(pLto);plf=tab(pLfrom)
    bases={}
    for a in (1,3):
        dom=[ALL]*N;dom[0]=0
        for b in (1,2,4):dom[b]=1<<2 # M1 code 2
        for r in (1,2):dom[8*r]=(1<<2)|(1<<4)
        dom[16]=1<<4 # M2
        dom[16+a]=1<<2 # M1
        dom[23]&=~((1<<1)|(1<<2))
        for x in range(1,N):
            r,b=divmod(x,8);outside=(b&~a).bit_count()
            bound=2+outside
            if r==2 and a&b==a:bound=1+outside
            if r==0:bound=min(bound,b.bit_count())
            dom[x]&=bits(s for s in S if state(s)[0]<=bound)
        # Every unit first orbit is M1.
        for b in range(1,8):dom[16+b]&=~(1<<1)
        bases[a]=dom
    qedges=[[(r*8+b,r*8+(b|(1<<i))) for r in range(3) for b in range(8) if b&(1<<i)==0 and (r or b)] for i in range(3)]
    pedges=[(x*8+b,y*8+b) for x in range(3) for y in range(x+1,3) for b in range(1,8)]
    # p-axis rows r=1,2, both mixed anyway
    comps={(a,b):coarser(a,b) for a in [p]+Q for b in [p]+Q}
    count=0;bad=[];t0=time.time();rejectempty=rejectmax=0;depth=0
    for fs in itertools.product(Q,repeat=3):
        ps=(p,)+fs
        if any(all(comps[f,g] for g in ps) for f in ps):continue
        count+=1
        for a in (1,3):
            dom=bases[a][:]
            # repeat arc consistency
            reject=False
            for it in range(rounds):
                change=False
                for i,f in enumerate(fs):
                    T=qtab[f]
                    for x,y in qedges[i]:
                        dx,dy=dom[x],dom[y];nx=dx&T[dy];ny=dy&T[dx]
                        if not nx or not ny:reject=True;break
                        if nx!=dx or ny!=dy:dom[x]=nx;dom[y]=ny;change=True
                    if reject:break
                if reject:break
                for x,y in pedges:
                    dx,dy=dom[x],dom[y];nx=dx&(plf if lower else pt)[dy];ny=dy&(plt if lower else pt)[dx]
                    if not nx or not ny:reject=True;break
                    if nx!=dx or ny!=dy:dom[x]=nx;dom[y]=ny;change=True
                if reject or not change:break
            if reject:rejectempty+=1;continue
            if not any(dom[x]&maskstate for x in range(1,N)):rejectmax+=1;continue
            bad.append((a,fs,dom));depth=max(depth,it)
    print('d',d,'count',count,'empty',rejectempty,'max',rejectmax,'bad',len(bad),'time',time.time()-t0,'depth',depth)
    for a,fs,dom in bad[:3]:print('bad',a,fs,[[s for s in S if m>>s&1] for m in dom])
    return bad
if __name__=='__main__':
    for d in (4,5):
        assert not run(d), f"surviving depth {d}"
