"""Exact batched full finite sumset missing-count second moments.
F_n(S)=|(0..2n) minus (S+S)|, S subset (0..n).
No independence assumption between the two fringes.
Arithmetic in any prime field; integer and fixed-cardinality CRT wrappers.
"""
from random import Random
from math import comb
from finite_moment_prefix105 import (
    mul, add, inverse_series, path_weights, prefix, prime_batch, crt_plan,
    crt_value, interpolation_plan, interpolate_fast)

def split(X,n,Y,m,repeat,p):
    """Terms of 1/((1-X*z^n)^a*(1-Y*z^m)^b), n=2*m +/- 2.
    repeat=0: a=b=1; repeat=1: a=2; repeat=2: b=2.
    A term (w,s,r,c,Q,h,b) denotes w*z^s/((1-r*z^2)^c*(1-Q*z^h)^b).
    Uses logarithmic derivatives to square at most one factor.
    """
    X%=p; Y%=p
    assert n in (2*m-2,2*m+2)
    if not X:
        return [(1,0,0,1,Y,m,1+int(repeat==2))]
    if not Y:
        return [(1,0,0,1,X,n,1+int(repeat==1))]
    if n==2*m+2:
        r=X*pow(Y*Y%p,-1,p)%p
        # coefficient w, shift s, log powers of r,Y, sparse factor role
        base=[(1,0,0,0,2),(-r,2,1,0,1),(-r*Y,2+m,1,1,1)]
        dr=(1,-2)
    else:
        r=Y*Y*pow(X,-1,p)%p
        base=[(1,0,0,0,1),(Y,m,0,1,1),(-r,2,1,0,2)]
        dr=(-1,2)
    out=[]
    for w,s,er,ey,role in base:
        Q,h=(X,n) if role==1 else (Y,m)
        if not repeat:
            out.append((w%p,s,r,1,Q,h,1))
        else:
            d=dr[repeat-1]
            dw=er*d+ey*int(repeat==2)
            out.append((w*(1+dw)%p,s,r,1,Q,h,1))
            out.append((w*d*r%p,s+2,r,2,Q,h,1))
            if role==repeat:
                out.append((w*Q%p,s+h,r,1,Q,h,2))
    return out

def mixture2(items,length,p):
    # items (r,w,degree), degree=1 or 2 denotes w/(1-r*z)^degree.
    grouped={}
    for r,w,c in items:
        grouped[r,c]=(grouped.get((r,c),0)+w)%p
    terms=[]
    for (r,c),w in grouped.items():
        if w:
            terms.append(([w],[1,-r%p] if c==1 else [1,-2*r%p,r*r%p]))
    if not terms:
        return [0]*length
    while len(terms)>1:
        nxt=[]
        for i in range(0,len(terms),2):
            if i+1==len(terms):
                nxt.append(terms[i]); continue
            a,b=terms[i]; c,d=terms[i+1]
            nxt.append((add(mul(a,d,p,length),mul(c,b,p,length),p),
                        mul(b,d,p,length)))
        terms=nxt
    a,b=terms[0]
    v=mul(a,inverse_series(b,length,p),p,length)
    return v+[0]*(length-len(v))

def accumulate2(events,length,p):
    # (t,r,w,c) contributes w*r^(i-t)*binom(i-t+c-1,c-1), i>=t.
    buckets=[[] for _ in range(length)]
    for t,r,w,c in events:
        assert 0<=t<length and c in (1,2)
        buckets[t].append((r,w,c))
    out=[0]*length
    def rec(l,h):
        if h-l==1:
            out[l]=(out[l]+sum(w for r,w,c in buckets[l]))%p
            return
        m=(l+h)//2
        items=[]
        for t in range(l,m):
            dt=m-t
            for r,w,c in buckets[t]:
                a=w*pow(r,dt,p)%p
                items.append((r,a,c))
                if c==2:
                    items.append((r,a*dt%p,1))
        for j,v in enumerate(mixture2(items,h-m,p)):
            out[m+j]=(out[m+j]+v)%p
        rec(l,m)
        rec(m,h)
    if length:
        rec(0,length)
    return out

def overlap_prefix(u,v,N,p):
    """Return O_n = sum_{s<=n<t, t-s<=n} weighted two-missing events."""
    M=N+1
    F=path_weights(u,v,2*M+2,p)
    events=[[],[]]
    def emit(w,s,r,c,Q,h,b):
        if not w%p:
            return
        ww=w%p
        for j,t in enumerate(range(s,M+1,h)):
            weight=ww*(j+1 if b==2 else 1)%p
            if weight:
                events[t%2].append((t//2,r,weight,c))
            ww=ww*Q%p
            if not ww:
                break
    def attach(monos,terms):
        for s,w in monos:
            for a,t,r,c,Q,h,b in terms:
                emit(a*w,t+s,r,c,Q,h,b)
    for k in range(1,M+1):
        A=2*k+1
        for orientation in (0,1):
            # small residue class vs large residue class; ties only orientation 0
            La=k+1-orientation
            Lb=k+orientation
            B=Lb
            U,V,C=F[2*La],F[2*Lb],F[A]
            L,R=v*F[La-1]%p,v*F[Lb-1]%p
            X,Z=U*V%p,C*C%p
            # Triangle: l=2i+e>=1, h=2j+b>=orientation,
            # g=a-l>=0; multiplicity 1 for g=0,2 for g>0.
            if X==Z:
                terms=split(X,2*A,V,2*B,1,p)
            else:
                inv=pow((X-Z)%p,-1,p)
                terms=[(w*X*inv%p,s,r,c,Q,h,b)
                       for w,s,r,c,Q,h,b in split(X,2*A,V,2*B,0,p)]
                terms += [(-w*Z*inv%p,s,r,c,Q,h,b)
                          for w,s,r,c,Q,h,b in split(Z,2*A,V,2*B,0,p)]
            for e in (0,1):
                for b in (0,1):
                    i0=1-e
                    j0=int(orientation==1 and b==0)
                    coef=(pow(V,b*e+j0,p)*pow(L,e,p)*pow(R,e^b,p)
                          *pow(X,i0,p))%p
                    shift=A*(2*i0+e)+B*(2*j0+b)
                    attach([(shift,coef),(shift+A,2*coef*C%p),
                            (shift+2*A,coef*Z%p)],terms)
            # Plateau with a>=1; exclude h=0 in orientation 1.
            terms=split(Z,2*A,V,2*B,2,p)
            attach([(s+t,w*ww%p)
                    for s,w in ((A,C),(2*A,Z))
                    for t,ww in ((0,1),(B,2*R%p),(2*B,R*R%p))],terms)
            if orientation:
                attach([(A,-C%p),(2*A,-Z%p)],[(1,0,0,1,Z,2*A,1)])
            # a=0 only x=0, k>=2, h=d>=1.
            if not orientation and k>=2:
                attach([(B,R),(3*B,R*V%p),(2*B,(V+R*R)%p)],
                       [(1,0,0,1,V,2*B,2)])
    par=[accumulate2(events[e],(M-e)//2+1,p) for e in (0,1)]
    return [par[i%2][i//2] for i in range(1,M+1)]

def full_prefix(u,v,N,p):
    u%=p; v%=p; M=N+1
    left=prefix(u,v,N,p)
    over=overlap_prefix(u,v,N,p)
    A=(v*v+2*u*v)%p
    # Disjoint opposite fringes: coefficient z^(n+1) of D(z)^2/(1-(u+v)*z).
    # D=(v*z+A*z^2)/(1-A*z^2).
    dis=0; ans=[]
    for n in range(N+1):
        j=n+1
        if j%2:
            a=(2*v*A*((j-3)//2+1)*pow(A,(j-3)//2,p))%p if j>=3 else 0
        else:
            h=(j-2)//2
            a=v*v*(h+1)*pow(A,h,p)%p
            if h:
                a=(a+A*A*h*pow(A,h-1,p))%p
        dis=((u+v)*dis+a)%p
        ans.append((left[n]+((u+v)*left[n-1] if n else 0)+2*(over[n]+dis))%p)
    return ans

def graph_weight(u,v,n,s,t,p):
    """Independent literal graph DP, not using any orbit formula."""
    adj=[set() for _ in range(n+1)]; loops=[False]*(n+1)
    for a in (s,t):
        for i in range(max(0,a-n),min(a,n)+1):
            j=a-i
            if i==j:
                loops[i]=True
            else:
                adj[i].add(j)
    unused=set(range(n+1)); out=1
    while unused:
        start=next(iter(unused))
        comp={start}; todo=[start]
        while todo:
            for j in adj[todo.pop()]:
                if j not in comp:
                    todo.append(j); comp.add(j)
        start=next((i for i in comp if len(adj[i])<=1),None)
        assert start is not None, (n,s,t,comp)
        prev=None; cur=start; no=1; yes=0; seen=set()
        while cur is not None:
            seen.add(cur)
            no,yes=(no+yes)*v%p,0 if loops[cur] else no*u%p
            nxt=adj[cur]-({prev} if prev is not None else set())
            assert len(nxt)<=1
            prev,cur=cur,next(iter(nxt),None)
        assert seen==comp
        unused-=comp; out=out*(no+yes)%p
    return out

def overlap_block(F,v,n,d,p):
    """Direct triangle+plateau weight at one d, no divisions."""
    k,x=divmod(n+1,d)
    a=min(x,d-x); b=d-a; h=b-a
    La,Lb=(k+1,k) if x<=d-x else (k,k+1)
    U,V,C=F[2*La],F[2*Lb],F[La+Lb]
    L,R=v*F[La-1]%p,v*F[Lb-1]%p
    j,beta=divmod(h,2)
    total=0
    for ell in range(1,a+1):
        i,e=divmod(ell,2)
        w=(pow(U*V%p,i,p)*pow(V,j+beta*e,p)*pow(C,a-ell,p)
           *pow(L,e,p)*pow(R,e^beta,p))%p
        total+=(1 if ell==a else 2)*w
    if beta:
        total+=(h+1-int(a==0))*pow(V,j,p)*pow(C,a,p)*R
    else:
        total+=(j+1-int(a==0))*pow(V,j,p)*pow(C,a,p)
        if j:
            total+=j*pow(V,j-1,p)*pow(C,a,p)*R*R
    return total%p

def direct_overlap(u,v,N,p):
    F=path_weights(u,v,2*N+4,p)
    return [sum(overlap_block(F,v,n,d,p) for d in range(1,n+1))%p
            for n in range(N+1)]

def brute_coeff(N):
    out=[0]*(N+2)
    for mask in range(1<<(N+1)):
        S=[i for i in range(N+1) if mask>>i&1]
        f=2*N+1-len({a+b for a in S for b in S})
        out[len(S)]+=f*f
    return out

def full_prefix_integer(u,v,N):
    assert u>=0 and v>=0 and u+v>=1
    M=N+1
    ps=prime_batch((2*M-1)**2*(u+v)**M)
    tables=[full_prefix(u%p,v%p,N,p) for p in ps]
    plan=crt_plan(ps)
    return [crt_value(plan,row) for row in zip(*tables)]

def fixed_size_polynomials(N):
    M=N+1
    ps=prime_batch((2*M-1)**2*2**M,lower=M)
    tables=[]
    for p in ps:
        vals=[full_prefix(t,1,N,p) for t in range(M+1)]
        plan=interpolation_plan(M,p)
        table=[]
        for n,y in enumerate(zip(*vals)):
            c=interpolate_fast(plan,y,p)
            assert all(x==0 for x in c[n+2:])
            table.extend(c[:n+2])
        tables.append(table)
    plan=crt_plan(ps)
    values=iter(crt_value(plan,row) for row in zip(*tables))
    out=[[next(values) for _ in range(n+2)] for n in range(N+1)]
    assert next(values,None) is None
    return out

def test_split():
    count=0
    for p in (2,3,5,7,17,1000000007):
        for X,Y in ((0,0),(0,1),(1,0),(1,1),(1,2),(2,1),(3,7),(11,19)):
            for m in (2,4,8):
                for n in (2*m-2,2*m+2):
                    for repeat in (0,1,2):
                        expected=[0]*81
                        for i in range(80//n+1):
                            for j in range((80-i*n)//m+1):
                                expected[i*n+j]=(expected[i*n+j]+pow(X,i,p)*pow(Y,j,p)
                                    *(i+1 if repeat==1 else 1)*(j+1 if repeat==2 else 1))%p
                        actual=[0]*81
                        for w,s,r,c,Q,h,b in split(X,n,Y,m,repeat,p):
                            for i in range((80-s)//h+1):
                                for j in range((80-s-i*h)//2+1):
                                    t=s+i*h+2*j
                                    actual[t]=(actual[t]+w*pow(Q,i,p)*pow(r,j,p)
                                        *(i+1 if b==2 else 1)*(j+1 if c==2 else 1))%p
                        assert actual==expected,(p,X,Y,n,m,repeat)
                        count+=1
    return count

def regression():
    p=1000000007
    rng=Random(105)
    counts=[test_split(),0,0,0,0,0]
    for n in (1,2,7,31,128,512):
        events=[(rng.randrange(n),rng.randrange(p),rng.randrange(p),rng.randrange(1,3))
                for _ in range(2*n)]
        expected=[0]*n
        for t,r,w,c in events:
            for i in range(t,n):
                expected[i]=(expected[i]+w*(i-t+1 if c==2 else 1))%p
                w=w*r%p
        assert accumulate2(events,n,p)==expected
        counts[1]+=1
    for u,v in ((1,1),(2,3),(3,2),(7,1),(0,1),(1,0)):
        F=path_weights(u,v,70,p)
        tab=full_prefix(u,v,20,p)
        for n in range(21):
            for d in range(1,n+1):
                expected=sum(graph_weight(u,v,n,s,s+d,p)
                             for s in range(n-d+1,n+1))%p
                assert overlap_block(F,v,n,d,p)==expected,(u,v,n,d)
                counts[2]+=1
            expected=sum((1 if s==t else 2)*graph_weight(u,v,n,s,t,p)
                         for s in range(2*n+1) for t in range(s,2*n+1))%p
            assert tab[n]==expected,(u,v,n,tab[n],expected)
            counts[3]+=1
    for p0 in (2,3,5,7,11,17,19):
        for u in range(p0):
            for v in range(p0):
                if p0>7 and (u+2*v)%5:
                    continue
                assert overlap_prefix(u,v,24,p0)==direct_overlap(u,v,24,p0),(p0,u,v)
                counts[4]+=25
    for u,v in ((1,1),(2,3),(0,1),(1,0),(4,9)):
        tab=full_prefix_integer(u,v,10)
        for n,a in enumerate(tab):
            assert a==sum(c*u**j*v**(n+1-j) for j,c in enumerate(brute_coeff(n)))
            counts[5]+=1
    polys=fixed_size_polynomials(10)
    assert polys==[brute_coeff(n) for n in range(11)]
    assert overlap_prefix(1,1,256,p)==direct_overlap(1,1,256,p)
    print("PASS split identities, degree-2 CDQ, literal graph blocks, full moments, small-prime cutoffs, CRT rows:",counts)

if __name__=="__main__":
    regression()
