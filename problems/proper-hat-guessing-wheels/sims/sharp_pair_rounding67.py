#!/usr/bin/env python3
"""Generic paired-row rounding bridges for uniform proper-path half chains."""
from math import gcd
from itertools import product

def inverse(p):
    out=[0]*len(p)
    for i,x in enumerate(p):out[x]=i
    return out

def cols(M):
    q=len(M);C=[0]*q
    for x,row in enumerate(M):
        bit=1<<x
        while row:
            y=(row&-row).bit_length()-1;C[y]|=bit;row&=row-1
    return C

def complement(M):
    U=(1<<len(M))-1
    return [U^(1<<i)^v for i,v in enumerate(M)]

def conjugate(M,p):
    out=[0]*len(M);bits=[1<<x for x in p]
    for x,row in enumerate(M):
        v=0
        while row:
            y=(row&-row).bit_length()-1;v|=bits[y];row&=row-1
        out[p[x]]=v
    return out

def cap(A,C):
    return max((a&b).bit_count() for a in A for b in cols(C))

def fwd_kind(s,w,d,D):
    m=2*s;t=2*m-1-d;delta=m*m-t*D;h=m-d
    if w%2 or not (m<w<2*m and s<d<D<m) or w*d>m*m or delta<0:return None
    if delta>=D:return 'slack'
    if D%2==0:
        G=gcd(D//2,s);g=gcd(d,s)
        if g%G==0 and delta//2-G+2>=g:return 'blocks'
    else:
        G=gcd(D,m);g=gcd(d,m);length=delta-G+2
        if g%G or length<g:return None
        if d%2==0:return 'colors'
        if length>=h+g:return 'colors'
        if offsets_ok(m,D,h,d,g,length,False):return 'colors'
    return None

def reverse_ok(s,r,w,d):
    m=2*s;e=2*m-1-w;delta=m*m-r*e
    return d%2==0 and m<w<r<2*m and 0<d<m and w*d<=m*m and delta>=r-m

def phase_fn(n,L,h,d):
    G=gcd(L,n);H=n//G;l=L//G;R=(h//G*l)%H;inv=pow(l,-1,H)
    assert d%G==h%G==0 and R>0 and G*R<H
    return lambda j:G*(inv*(j//G-(j%G)*R)%H)+j%G

def clustered_phases(n,L,h,d):
    # G divides d,h and the target threshold. Tile the high arcs.
    G=gcd(L,n);l=L//G;f=phase_fn(n,L,h,d)
    return [f(j) for j in range(n)],lambda i:(-G*l*(d*i//G))%n

def offsets_ok(n,L,h,d,g,length,want_omitted):
    f=phase_fn(n,L,h,d);seen=set()
    for k in range(0,-length,-1):
        if (f(k%n)<h)==want_omitted:
            seen.add(k%g)
            if len(seen)==g:return True
    return False

def _permutation(order,labels):
    p=[0]*len(labels)
    for x,y in zip(order,labels):p[x]=y
    assert sorted(p)==list(range(len(p)))
    return p

def _check_forward(s,w,d,D,F,O,A,p):
    m=2*s;q=2*m;t=q-1-d
    assert all(v.bit_count()==t and not v>>i&1 for i,v in enumerate(A))
    assert all(v.bit_count()==t for v in cols(A))
    assert cap(F[w],complement(A))<=s
    DD=conjugate(F[D],p)
    assert max((x&y).bit_count() for x in A for y in DD)<=s

def forward(s,w,d,D,F,O,check=True):
    m=2*s;q=2*m;h=m-d;t=q-1-d;delta=m*m-t*D
    kind=fwd_kind(s,w,d,D);assert kind is not None
    pairs=[O[w][2*i:2*i+2] for i in range(m)]
    A=[0]*q
    if kind=='blocks':
        L=D//2;g=gcd(d,s);theta0,tau_of=clustered_phases(s,L,h,d)
        theta=theta0*2;labels=[[] for _ in range(m)];pairpos=[];used={}
        for i,(x0,x1) in enumerate(pairs):
            tau=tau_of(i);n=used.get(tau,0);used[tau]=n+1
            j=(tau-n//2)%s;labels[j].append(x0);labels[j+s].append(x1);pairpos.append((j,j+s))
        assert all(len(v)==2 for v in labels)
        for i,(x0,x1) in enumerate(pairs):
            parity=0
            for j,(z0,z1) in enumerate(labels):
                opts=[]
                for phase,z in ((theta[j],z0),(theta[j]+s,z1)):
                    omit=(d*i+phase)%m<h
                    if omit:allowed=[(1,1)]
                    elif z==x0:allowed=[(1,0)]
                    elif z==x1:allowed=[(0,1)]
                    else:allowed=[(1,0),(0,1)]
                    opts.append([(v0-int(z==x0),v1-int(z==x1)) for v0,v1 in allowed])
                n=sum(sum(v[0]) for v in opts);v=n//2+(parity if n%2 else 0)
                if n%2:parity=1-parity
                vv0,vv1=next((v0,v1) for v0,v1 in product(*opts) if v0[0]+v1[0]==v)
                for z,vs in ((z0,vv0),(z1,vv1)):
                    A[x0]|=vs[0]<<z;A[x1]|=vs[1]<<z
            assert parity==0
        order=[x for pp in labels for x in pp]
    else:
        if kind=='slack':
            phase=[d*j%m for j in range(q)];positions=[(-i-1)%m for i in range(m)]
        else:
            g=gcd(d,m);phase0,tau_of=clustered_phases(m,D,h,d);phase=phase0*2;length=delta-gcd(D,m)+2
            offsets={}
            for k in range(0,-length,-1):
                if d%2==0 or phase0[k%m]>=h: offsets.setdefault(k%g,k)
                if len(offsets)==g:break
            assert len(offsets)==g
            offsets=[offsets[i] for i in range(g)];used={};positions=[]
            for i in range(m):
                tau=tau_of(i);n=used.get(tau,0);used[tau]=n+1
                positions.append((tau+offsets[n])%m)
        assert sorted(positions)==list(range(m))
        order=[-1]*q
        for i,(x0,x1) in enumerate(pairs):j=positions[i];order[j]=x0;order[j+m]=x1
        for i,(x0,x1) in enumerate(pairs):
            j0=positions[i];j1=j0+m
            parity=1 if (d*i+phase[j0])%m<h else 0
            init=parity
            for k in range(q):
                j=(j0+k)%q;z=order[j];omit=(d*i+phase[j])%m<h
                n=1+omit-int(j==j0 or j==j1)
                if n==2:A[x0]|=1<<z;A[x1]|=1<<z
                elif n==1:
                    if j==j0:assert parity==1
                    if j==j1:assert parity==0
                    A[(x0,x1)[parity]]|=1<<z;parity^=1
            assert parity==init
    p=_permutation(O[D],order)
    if check:_check_forward(s,w,d,D,F,O,A,p)
    return A,p

def reverse(s,r,w,d,F,O,check=True):
    assert reverse_ok(s,r,w,d)
    m=2*s;q=2*m;k=w-m;e=q-1-w
    pairs=[O[d][2*i:2*i+2] for i in range(m)];order=[-1]*q
    for i,(x0,x1) in enumerate(pairs):j=(-i)%m;order[j]=x0;order[j+m]=x1
    Ap=[0]*q
    for i,(x0,x1) in enumerate(pairs):
        j0=(-i)%m;parity=0
        for j,z in enumerate(order):
            doubled=(k*(i+j))%m>=m-k
            if doubled:assert j not in (j0,j0+m)
            elif j not in (j0,j0+m):Ap[(x0,x1)[parity]]|=1<<z;parity^=1
        assert parity==0
    B=complement(Ap);p=_permutation(O[r],order)
    if check:
        assert all(v.bit_count()==e and not v>>i&1 for i,v in enumerate(Ap))
        assert all(v.bit_count()==e for v in cols(Ap))
        assert cap(F[d],B)<=s
        DD=conjugate(F[r],p)
        assert max((x&y).bit_count() for x in Ap for y in DD)<=s
    p=inverse(p)
    return conjugate(cols(B),p),p

def selected_templates(q,needed):
    F={};O={};U=(1<<q)-1
    ev={r if r%2==0 else q-1-r for r in needed}
    for r in ev:
        ell=[(x+(r if x%2 else 0))%q for x in range(q)]
        C=[0]*q;M=(1<<(r+1))-1
        for x,y in enumerate(ell):C[y]=((M<<x)|(M>>(q-x)))&U
        F[r]=[C[x]^(1<<x) for x in range(q)]
        F[q-1-r]=[U^v for v in cols(C)]
        O[r]=[(j+1)%q for j in range(q)];O[q-1-r]=ell
    return F,O

def widths(s):
    W=[3*s-1];m=2*s
    while W[-1]>m:W.append(2*m-1-m*m//W[-1])
    return W

if __name__=='__main__':
    import sys
    tested=set()
    for s in (list(map(int,sys.argv[1:])) or [6,15,21,33,48,60,80,132,156,182,200]):
        q=4*s;W=widths(s)
        for r,w,t in zip(W,W[1:],W[2:]):
            d=q-1-w;D=q-1-t
            kind=fwd_kind(s,r,d,D)
            if kind and (kind,s) not in tested:
                F,O=selected_templates(q,[r,D]);forward(s,r,d,D,F,O);tested.add((kind,s));print('PASS forward',kind,s,r,d,D,flush=True)
            if reverse_ok(s,r,w,D) and ('reverse',s) not in tested:
                F,O=selected_templates(q,[r,D]);reverse(s,r,w,D,F,O);tested.add(('reverse',s));print('PASS reverse',s,r,w,D,flush=True)
