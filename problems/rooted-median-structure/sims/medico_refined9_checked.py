#!/usr/bin/env python3
"""Necessary CNF for a minimal-dimensional d=9 AM no-bad-puncture counterexample.
Adds exact face emptiness, proper-face zero closure, rooted/adjacent-layer meet,
upper boundary order convexity, first deletion guards and puncture-lift witnesses.
Use only when all lower dimensions satisfy the conjecture and k>=3.
"""
import argparse,itertools,os,tempfile

def generate(d,k,out, boundary=True, lift=True, upper_top=True, symmetry=False):
    n=1<<d; full=n-1; bits=[1<<i for i in range(d)]; S=(1<<k)-1
    V=lambda x:x+1
    H=lambda i,x:n+i*(n//2)+((x>>(i+1))<<i)+(x&((1<<i)-1))+1
    nv=n+d*(n//2); nc=0; stage=[]
    tmp=out+'.body'; f=open(tmp,'w',buffering=2**20)
    def add(*c):
        nonlocal nc
        f.write(' '.join(map(str,c))+' 0\n'); nc+=1
    def new():
        nonlocal nv
        nv+=1;return nv
    def mark(name):
        stage.append((name,nv,nc));print(name,nv,nc,flush=True)
    def subs(m):
        a=m
        while True:
            yield a
            if not a: break
            a=(a-1)&m
    add(-V(0));add(V(S))
    for x in range(n):
        if x.bit_count()<k:add(-V(x))
    for a,b in itertools.combinations(bits,2):add(*(V(x) for x in range(n) if not x&(a|b) and x.bit_count()>=k))
    for i,b in enumerate(bits):
        for x in range(n):
            if x&b:continue
            h=H(i,x); add(-h,V(x));add(-h,V(x|b));add(h,-V(x),-V(x|b))
    # Full base AM first steps (skip endpoints forbidden by rank).
    for x in range(n):
        if x.bit_count()<k:continue
        for y in range(n):
            if y.bit_count()<k or (x^y).bit_count()<2:continue
            add(-V(x),-V(y),*(V(x^b) for b in bits if b&(x^y)))
    for i,b in enumerate(bits):
        labels=[x for x in range(n) if not x&b and x.bit_count()>=k]
        for x in labels:
            for y in labels:
                if (x^y).bit_count()<2:continue
                add(-H(i,x),-H(i,y),*(H(i,x^c) for c in bits if c&(x^y)))
    for ts in itertools.combinations(bits,3):
        t=sum(ts);free=list(subs(t))
        for x in subs(full^t):
            for z in (0,*ts):add(V(x|z),*(-V(x|q) for q in free if q!=z))
    mark('base')
    # E[A,B] iff no F vertex contains A and omits B. A and B disjoint.
    E={}
    for A in range(n):
        for B in subs(full^A):E[A,B]=new()
    for (A,B),e in E.items():
        U=full^(A|B)
        if not U:
            add(-e,-V(A));add(e,V(A))
        else:
            b=U&-U;lo=E[A,B|b];hi=E[A|b,B]
            add(-e,lo);add(-e,hi);add(e,-lo,-hi)
    # Every proper face inherits AM and no-bad; missing zero implies absent pair.
    for (A,B),e in E.items():
        if not (A or B):continue
        U=full^(A|B);u=[b for b in bits if b&U]
        if len(u)<2:continue
        add(V(A),*(E[A,B|a|b] for a,b in itertools.combinations(u,2)))
    mark('face')
    if upper_top:
        # A globally deletable upper-top direction would give a lower-dimensional
        # counterexample. Every actual downward edge at v must have an i-upper
        # witness outside v. E's imply these exist without extra selectors.
        for v in range(n):
            if v.bit_count()<=k:continue
            for b in bits:
                if not v&b:continue
                add(-V(v),-V(v^b),*(-E[b|c,0] for c in bits if not v&c))
        mark('upper-top')
    # Relative meet closure: x,y with actual lower common z. Also transfer
    # across i outside their union if there is an actual z in m+i with i=1.
    for x in range(n):
        if x.bit_count()<k:continue
        for y in range(x+1,n):
            if y.bit_count()<k:continue
            m=x&y
            if m==x or m==y:continue
            if m.bit_count()>=k:
                add(-V(x),-V(y),V(m),E[0,full^m])
            if m.bit_count()+1>=k:
                for b in bits:
                    if (x|y)&b:continue
                    add(-V(x),-V(y),V(m),E[b,full^(m|b)])
    mark('meet')
    if boundary:
        # H_i upper order-convex for comparable endpoints, using lower endpoint
        # as actual root in fixed-one restriction (upper layer transfer).
        for i,b in enumerate(bits):
            U=full^b
            for x in subs(U):
                if x.bit_count()<k:continue
                for delta in subs(U^x):
                    if delta.bit_count()<2:continue
                    y=x|delta
                    for t in subs(delta):
                        if not t or t==delta:continue
                        z=x|t
                        add(-H(i,x),-H(i,y),-V(z|b),H(i,z))
        mark('boundary')
    # Explicit least first-deletion guards at the normalized minimum support S.
    outside=full^S; guard={}; none={}
    for i in range(k):
        b=1<<i; lower=S^b
        ns=new();none[i]=ns; choices=[ns]
        for t in subs(outside):
            add(-ns,-V(lower|t))
        for g in subs(outside):
            if not g:continue
            q=new();guard[i,g]=q;choices.append(q)
            add(-q,V(lower|g));add(-q,V(S|g))
            for t in subs(outside):
                if g&t!=g:add(-q,-V(lower|t))
        add(*choices)
        # Unique automatically (least guard or empty layer); explicit cheap AMO.
        for a,b in itertools.combinations(choices,2):add(-a,-b)
    for x in range(n):
        if x.bit_count()<k or x&S==S:continue
        add(-V(x),*(guard[i,g] for i in range(k) if not x&(1<<i) for g in subs(x&outside) if g))
    mark('guards')
    if symmetry:
        # Lex-leader symmetry breaking under adjacent coordinate transpositions
        # preserving the normalized minimum support S. A least orbit element
        # satisfies every such constraint. Prefix implications suffice.
        for i in range(d-1):
            if i==k-1:continue
            a,b=1<<i,1<<(i+1)
            pairs=[(x,x^a^b) for x in range(n) if x&a and not x&b and x.bit_count()>=k]
            if not pairs:continue
            p=new();add(p)
            for x,y in pairs:
                q=new();add(-p,-V(x),V(y));add(-p,V(x),V(y),q);add(-p,-V(x),-V(y),q);p=q
        mark('symmetry')
        # Inclusion-minimum and maximum selectors, exact by first-step.
        M={};X={}
        for x in range(n):
            if x.bit_count()<k:continue
            m=new();M[x]=m;downs=[V(x^b) for b in bits if x&b and x.bit_count()>k]
            add(-m,V(x))
            for z in downs:add(-m,-z)
            add(m,-V(x),*downs)
            q=new();X[x]=q;ups=[V(x|b) for b in bits if not x&b]
            add(-q,V(x))
            for z in ups:add(-q,-z)
            add(q,-V(x),*ups)
        def atleast(vs,t):
            # q[i,j] iff first i variables contain >= j true variables.
            prev=[None]*(t+1)
            for i,v in enumerate(vs,1):
                cur=[None]*(t+1)
                for j in range(1,min(i,t)+1):
                    q=new();cur[j]=q
                    a=prev[j];b=prev[j-1]
                    if a is not None:add(-a,q)
                    if j==1:add(-v,q)
                    elif b is not None:add(-b,-v,q)
                    if a is None:add(-q,v)
                    else:add(-q,a,v)
                    if j>1:
                        if b is None:
                            if a is None:add(-q)
                            else:add(-q,a)
                        elif a is None:add(-q,b)
                        else:add(-q,a,b)
                prev=cur
            add(prev[t])
        atleast(list(M.values()),4);atleast(list(X.values()),3)
        # S is an actual minimum. Clean pairs must have their union actual.
        for A,m in M.items():
            if A==S:continue
            U=A|S
            other=[M[z] for z in subs(U) if z in M and z not in (A,S)]
            add(-m,V(U),*other)
        # A clean private triple is forbidden. Enumerate triples including S;
        # the normalized minimum gives a cheap symmetry-compatible subset.
        ms=[x for x in M if x!=S]
        for A,B in itertools.combinations(ms,2):
            if not (S&~(A|B) and A&~(S|B) and B&~(S|A)):continue
            U=S|A|B
            add(-M[A],-M[B],*(M[z] for z in subs(U) if z in M and z not in (S,A,B)))
        mark('minmax')
    if lift:
        # Every coordinate contraction, if all lower dimensions proved, has
        # a forbidden puncture; strong impossible; weak must be exact exception.
        for t in bits:
            candidates=[]
            for a,b,c in itertools.permutations([x for x in bits if x!=t],3):
                # a = weak missing direction, b = forced lower bit, c = other.
                free=a|b|c|t
                for ctx in subs(full^free):
                    if ctx.bit_count()+1<k:continue
                    # t=0: b=1, a,c arbitrary. t=1: b arbitrary,
                    # (a,c) in 00,01,11 (a=1,c=0 omitted).
                    present=[];absent=[]
                    for z in subs(free):
                        if ((not z&t and z&b) or (z&t and not(z&a and not z&c))):
                            present.append(ctx|z)
                        else:absent.append(ctx|z)
                    q=new();candidates.append(q)
                    for z in present:add(-q,V(z))
                    for z in absent:add(-q,-V(z))
            add(*candidates)
        mark('lift')
    f.close()
    with open(out,'wb') as g,open(tmp,'rb') as f:
        g.write(f'p cnf {nv} {nc}\n'.encode());
        while True:
            chunk=f.read(2**20)
            if not chunk:break
            g.write(chunk)
    os.remove(tmp)
    print(out,nv,nc,flush=True)
    return nv,nc
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('d',type=int);p.add_argument('k',type=int);p.add_argument('out');p.add_argument('--no-boundary',action='store_true');p.add_argument('--no-lift',action='store_true');p.add_argument('--no-upper-top',action='store_true');p.add_argument('--symmetry',action='store_true');a=p.parse_args()
    generate(a.d,a.k,a.out,not a.no_boundary,not a.no_lift,not a.no_upper_top,a.symmetry)
