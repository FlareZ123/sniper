#!/usr/bin/env python3
"""Necessary CNF for three private supports with exactly one double context bit.
Three low bits are transversal tags; shared bit 8 is in rows 1 and 2.
The proper-face theorem must hold through dimension d-1. No global pair
viability is assumed. The guard_lazy and audit_guard_cuts tools apply.
"""
import argparse,itertools,os
from guard_rank3 import subsets

def gen(u,v,w,out,oriented=True,lifts=False):
    assert u>=1 and 0<=v<=w and v+w>=1
    d=4+u+v+w;n=1<<d;D=n-1;bits=[1<<i for i in range(d)]
    A=((1<<u)-1)<<4;B=((1<<v)-1)<<(4+u);C=((1<<w)-1)<<(4+u+v)
    S=[A|1,B|8|2,C|8|4];V=lambda x:x+1
    H=lambda i,x:n+i*(n//2)+((x>>(i+1))<<i)+(x&((1<<i)-1))+1
    nv=n+d*n//2;nc=0;T={V(x) for x in S};F={V(x) for x in range(n) if not x&7}
    for i,b in enumerate(bits):
        for x in subsets(D^b):
            h=H(i,x)
            if V(x) in F or V(x|b) in F:F.add(h)
            elif V(x) in T and V(x|b) in T:T.add(h)
    f=open(out+'.body','w',buffering=2**20)
    def emit(c):
        nonlocal nc
        f.write(' '.join(map(str,c))+' 0\n');nc+=1
    def add(*c):
        if any(v in T or -v in F for v in c):return
        c=[v for v in c if v not in F and -v not in T];emit(c)
    def new():
        nonlocal nv
        nv+=1;return nv
    for v in sorted(T):emit([v])
    for v in sorted(F):emit([-v])
    for i,b in enumerate(bits):
        for x in subsets(D^b):
            h=H(i,x);add(-h,V(x));add(-h,V(x|b));add(h,-V(x),-V(x|b))
    for tri in itertools.combinations(bits,3):
        mask=sum(tri);free=list(subsets(mask))
        for x in subsets(D^mask):
            for z in (0,*tri):add(V(x|z),*(-V(x|y) for y in free if y!=z))
    E={}
    for a in range(n):
        for b in subsets(D^a):E[a,b]=new()
    for (a,b),e in E.items():
        U=D^(a|b)
        if not U:add(-e,-V(a));add(e,V(a))
        else:
            t=U&-U;lo=E[a,b|t];hi=E[a|t,b]
            add(-e,lo);add(-e,hi);add(e,-lo,-hi)
    for a,b in E:
        if V(a) in T or not (a or b):continue
        free=[p for p in bits if p&~(a|b)]
        if len(free)>=2:add(V(a),*(E[a,b|p|q] for p,q in itertools.combinations(free,2)))
    # Balanced separation is conditional on existence of a pair-zero
    # witness. Unlike the global counterexample search, don't assume it.
    for p,q in itertools.combinations(bits,2):
        pair=p|q;U=D^pair
        for x in subsets(U):
            if V(x) in T or any(V(x|z) in F for z in (p,q,pair)):continue
            trig=(-V(x|p),-V(x|q),-V(x|pair),V(x))
            if x.bit_count()<2 or (U^x).bit_count()<2:add(*trig,E[0,pair]);continue
            for b in bits:
                if b&x:add(*trig,E[x^b,pair])
                elif b&U:add(*trig,E[0,pair|((U^x)^b)])
    if oriented:
        # Prior all-orientation facet and rank-two theorem in full family.
        Q={}
        for tri in itertools.combinations(bits,3):
            t=sum(tri);free=list(subsets(t));U=D^t
            for B0 in subsets(U):
                for z in free:
                    if z.bit_count()<2:continue
                    m=V(B0|z);ps=[V(B0|s) for s in free if s!=z]
                    if m in T or any(v in F for v in ps):continue
                    p=new();add(-p,-m)
                    for v in ps:add(-p,v)
                    add(p,m,*(-v for v in ps))
                    for a,b in itertools.combinations(tri,2):
                        pair=a|b;A0=z&pair;C0=pair^A0;Q.setdefault((0,0,A0,C0),[]).append(p)
                        for i in bits:
                            if U&i:Q.setdefault((B0&i,i^(B0&i),A0,C0),[]).append(p)
        for key,ps in list(Q.items()):
            q=new();Q[key]=q;add(-q,*ps)
            for p in ps:add(q,-p)
        def conditions(x,a,b):
            U=D^(a|b);cs=[]
            for p,q in itertools.combinations([p for p in bits if p&U],2):
                pair=p|q;R=x&pair;ss=pair^R;cs.append(E[a|R,b|ss]);qq=Q.get((a,b,R,ss))
                if qq is not None:cs.append(qq)
            return cs
        for b in bits:
            for x in range(n):
                if V(x) in T:continue
                a=x&b;add(V(x),*conditions(x,a,b^a))
        for x in range(n):
            if V(x) in T:continue
            ys=[V(x^m) for m in bits+[p|q for p,q in itertools.combinations(bits,2)] if V(x^m) not in F]
            if not ys:continue
            if any(v in T for v in ys):add(V(x),*conditions(x,0,0))
            else:
                q=new()
                for v in ys:add(-v,q)
                add(-q,*ys);add(-q,V(x),*conditions(x,0,0))
    # Every context-bit contraction retains private witnesses and the
    # forbidden normalized one-double/zero-double pattern in dimension d-1.
    # Hence a bad puncture must occur, and the original has one of the
    # two normalized weak 10-vertex lifts (ordered a,b,c covers both).
    if lifts:
        for t in bits[3:]:
            ss=[]
            for a,b,c in itertools.permutations([j for j in bits if j!=t],3):
                free=a|b|c|t;U=D^free
                for B0 in subsets(U):
                    yes=[];no=[]
                    for z in subsets(free):
                        if (not z&t and z&b) or (z&t and not(z&a and not z&c)):yes.append(V(B0|z))
                        else:no.append(V(B0|z))
                    if any(v in F for v in yes) or any(v in T for v in no):continue
                    # If there is a known pair-zero witness, rule out any
                    # lift conflicting with balanced escape for it.
                    if any(not x&(t|b) and ((B0&~x).bit_count()<2 or ((U^B0)&x).bit_count()<2) for x in S):continue
                    q=new();ss.append(q)
                    for v in yes:add(-q,v)
                    for v in no:add(-q,-v)
                    for i in bits:
                        if B0&i:add(-q,E[B0^i,t|b])
                        elif U&i:add(-q,E[0,t|b|((U^B0)^i)])
            add(*ss);print('lift',t,len(ss),flush=True)
    # Lex minimum vertex-membership sequence under permutations preserving
    # each of the three witnesses. Pair swaps impose necessary lex clauses.
    for group in (A,B,C):
        for p,q in itertools.combinations([b for b in bits if b&group],2):
            perm=[x^p^q if bool(x&p)!=bool(x&q) else x for x in range(n)]
            eq=new();add(eq)
            for x,y in enumerate(perm):
                if x>=y:continue
                a,b=V(x),V(y);add(-eq,-a,b);nex=new();add(-eq,a,b,nex);add(-eq,-a,-b,nex);eq=nex
    f.close()
    with open(out,'wb') as g,open(out+'.body','rb') as f:
        g.write(f'p cnf {nv} {nc}\n'.encode())
        while s:=f.read(1<<20):g.write(s)
    os.unlink(out+'.body');print('private',u,v,w,d,nv,nc,flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('u',type=int);p.add_argument('v',type=int);p.add_argument('w',type=int);p.add_argument('out');p.add_argument('--no-oriented',action='store_true');p.add_argument('--lifts',action='store_true');a=p.parse_args();gen(a.u,a.v,a.w,a.out,not a.no_oriented,a.lifts)
