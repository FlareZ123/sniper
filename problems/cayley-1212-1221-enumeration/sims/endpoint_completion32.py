#!/usr/bin/env python3
"""Independent exact checks of the all-root endpoint completion identity.

Literal prefix DFS uses only the 1221 prohibition and the length bound; it
checks eventhood, connectedness, and maximal spans from actual positions.
No signature compression or precomputed counts are used.
The optional insertion generator reaches larger alphabets by an independent
literal maximum-insertion recursion. All series arithmetic is integral EGF
convolution in the alphabet variable and ordinary in event length.
"""
from collections import Counter, defaultdict
from itertools import combinations
from math import comb
import argparse


def intervals(w):
    p = defaultdict(list)
    for i, a in enumerate(w): p[a].append(i)
    return p, {a: (v[0], v[-1]) for a,v in p.items() if len(v)>1}


def event_info(w):
    p, spans = intervals(w)
    q = 0
    for a, v in p.items():
        for i in v[1:-1]:
            if not any(b<a and f<i<l for b,(f,l) in spans.items()):
                return None
            q += 1
    g = sum(any(f<=i<l for f,l in spans.values()) for i in range(len(w)-1))
    roots = tuple(a for a,(f,l) in spans.items() if not any(b!=a and h<f<l<j for b,(h,j) in spans.items()))
    s = len(p)-len(spans)
    d = len(spans)-len(roots)-q
    assert d>=0
    return p, spans, s, g, roots, d


def literal_avoids(w):
    p, spans = intervals(w)
    return all(sum(f<i<l for i in v)<=1 for a,(f,l) in spans.items() for b,v in p.items() if a<b)


def literal_events(k):
    """All packed event words, allowing adjacent equal endpoints."""
    out = []
    # states: each lower letter's set of higher letters seen since its first
    # occurrence, and lower letters forbidden as future extensions.
    full=(1<<k)-1
    def dfs(w, seen, masks, blocked):
        if seen==full:
            info=event_info(w)
            if info is not None:
                assert literal_avoids(w)
                out.append(w)
        if len(w)>=3*k-1: return
        if len(w)+(k-seen.bit_count())>3*k-1: return
        for a in range(k):
            bit=1<<a
            if blocked&bit: continue
            mm=masks.copy(); bb=blocked
            for b in range(a):
                if (seen>>b)&1:
                    if mm[b]&bit: bb|=1<<b
                    else: mm[b]|=bit
            dfs(w+(a,),seen|bit,mm,bb)
    dfs((),0,[0]*k,0)
    assert len(out)==len(set(out))
    return out


def marker_choices(w):
    """Generate every legal set of new-maximum marker gaps, at most one per gap."""
    _, spans=intervals(w)
    active=[]
    for i in range(1,len(w)):
        mask=sum(1<<a for a,(f,l) in spans.items() if f<i<=l)
        if mask: active.append((i,mask))
    def visit(j, used, gaps):
        if j==len(active):
            yield gaps
            return
        yield from visit(j+1,used,gaps)
        i,mask=active[j]
        if not used&mask: yield from visit(j+1,used|mask,gaps+(i,))
    return visit(0,0,())


def insert_events(old,k):
    """All packed event words on k symbols from old words on k-1.
    Independent literal insertion, no maximal-span or near-pole pruning.
    """
    a=k-1
    for w in old:
        n=len(w)
        _, spans=intervals(w)
        # old gap i (0..n) is active for a span iff f<i<=l.
        masks=[sum(1<<b for b,(f,l) in spans.items() if f<i<=l) for i in range(n+1)]
        for i in range(n+1):
            yield w[:i]+(a,)+w[i:]
            for j in range(i,n+1):
                if masks[i]&masks[j] or (i==j and masks[i]): continue
                def middle(h, used, gaps):
                    if h>=j:
                        # concatenate new endpoints/markers in increasing gap order.
                        p=0; v=[]
                        for g in (i,)+gaps+(j,):
                            v.extend(w[p:g]); v.append(a); p=g
                        v.extend(w[p:]); yield tuple(v)
                        return
                    yield from middle(h+1,used,gaps)
                    mh=masks[h]
                    if mh and not used&mh:
                        yield from middle(h+1,used|mh,gaps+(h,))
                yield from middle(i+1,masks[i]|masks[j],())


def poly_add(a,b,scale=1,shift=0):
    for j,c in b.items():
        a[j+shift]+=scale*c
        if a[j+shift]==0: del a[j+shift]
    return a


def poly_mul(a,b):
    p=Counter()
    for j,c in a.items():
        for h,d in b.items(): p[j+h]+=c*d
    return Counter({j:c for j,c in p.items() if c})


def egf_mul(A,B,n):
    return [sum_poly([scale_poly(poly_mul(A[i],B[j-i]),comb(j,i)) for i in range(j+1)]) for j in range(n+1)]


def scale_poly(a,c): return Counter({j:c*v for j,v in a.items() if c*v})
def sum_poly(seq):
    p=Counter()
    for a in seq: poly_add(p,a)
    return p


def shift_poly(a,s): return Counter({j+s:c for j,c in a.items()})


def test(K, larger):
    C=[Counter() for _ in range(K+1)];R=[Counter() for _ in range(K+1)];Q=[Counter() for _ in range(K+1)]
    W=[Counter() for _ in range(K+1)]; N=[Counter() for _ in range(K+1)]
    root_by_q=[Counter() for _ in range(K+1)]; event_totals=[1]
    last=[()]
    check_bij=0; marking=0
    for k in range(1,K+1):
        if k<=4 or not larger:
            ws=literal_events(k)
        else:
            ws=list(insert_events(last,k)); assert len(ws)==len(set(ws))
        if k<=4 and larger:
            assert set(ws)==set(insert_events(last,k))
        event_totals.append(len(ws)); last=ws
        roots_seen=set(); conn_seen=set(); extended_seen=set()
        for w in ws:
            info=event_info(w); assert info is not None and literal_avoids(w)
            p,spans,s,g,roots,d=info; L=len(w)
            W[k][(L,g)]+=1
            if s: continue
            N[k][(L,g)]+=1
            if g!=L-1: continue
            C[k][L]+=1; conn_seen.add(w)
            a=k-1
            e=(w[0]!=a)+(w[-1]!=a)
            # Canonical extension; literal verification on the actual word.
            v=((a,) if w[0]!=a else ())+w+((a,) if w[-1]!=a else ())
            vv=event_info(v); assert vv and literal_avoids(v)
            assert vv[4]==(a,) and vv[5]==d+len(roots)-1-e
            key=(v,w[0]!=a,w[-1]!=a)
            assert key not in extended_seen; extended_seen.add(key)
            check_bij+=1
            for gaps in marker_choices(w):
                Q[k][L+len(gaps)]+=1; marking+=1
            if len(roots)==1:
                assert w[0]==w[-1]==a
                R[k][L]+=1; root_by_q[k][(L,len(p[a])-2)]+=1
                roots_seen.add(w)
        inverse=set()
        for v in roots_seen:
            a=k-1
            old=tuple(x for x in v if x!=a)
            q=v.count(a)-2
            # test both eligibility criteria against literal deletion.
            old_info=event_info(old) if old else None
            if old:
                _, os, _, _, _, _=old_info
                covered=[any(f<=j<l for f,l in os.values()) for j in range(len(old)-1)]
                boundaries=[i+1 for i,c in enumerate(covered) if not c]
                first_end=boundaries[0] if boundaries else len(old)
                last_start=boundaries[-1] if boundaries else 0
            else: first_end=last_start=0
            gaps=[]; j=0
            for x in v[1:-1]:
                if x==a: gaps.append(j)
                else: j+=1
            left=bool(gaps) and gaps[0]<first_end
            right=bool(gaps) and gaps[-1]>last_start
            for dl,dr in [(False,False),(True,False),(False,True),(True,True)]:
                t=v[int(dl):len(v)-int(dr)]
                valid=(not dl or left) and (not dr or right) and q>=int(dl)+int(dr)
                literal=t in conn_seen
                assert valid==literal,(v,dl,dr,gaps,first_end,last_start)
                if valid:
                    assert (v,dl,dr) in extended_seen
                    assert t not in inverse; inverse.add(t)
        assert inverse==conn_seen
        print(f'k={k} events={len(ws)} nonsingleton={sum(N[k].values())} connected={sum(C[k].values())} rooted={sum(R[k].values())}',flush=True)
    # R_x=z^2/(1-Q). EGF product integral.
    n=K-1
    F=[Counter() for _ in range(K)]; F[0][0]=1
    for j in range(1,K):
        F[j]=sum_poly([scale_poly(poly_mul(Q[i],F[j-i]),comb(j,i)) for i in range(1,j+1)])
    assert all(R[j+1]==shift_poly(F[j],2) for j in range(K))
    # C_x=(z+B)^2/(1-Q)+B-Q_1.
    B=[Counter(q) for q in Q]; ZB=[Counter(q) for q in Q]
    for j in range(K+1):
        poly_add(B[j],C[j],-1); poly_add(ZB[j],C[j],-1)
    ZB[0][1]=1
    P=egf_mul(egf_mul(ZB,ZB,n),F,n)
    for j in range(K):
        Q1=Counter({l+1:(l-1)*c for l,c in C[j].items()})
        poly_add(P[j],B[j]); poly_add(P[j],Q1,-1)
        assert P[j]==C[j+1]
    # Test the eliminated differential equation independently, without Q.
    U=[scale_poly(c,-1) for c in C]; U[0][0]=1; U[0][1]=1
    Rx=[shift_poly(R[j+1],-2) for j in range(K)]
    P=egf_mul(egf_mul(U,U,n),Rx,n)
    for j in range(K):
        poly_add(P[j],C[j]);poly_add(P[j],C[j],shift=1)
        poly_add(P[j],Counter({l+1:l*c for l,c in C[j].items()}),-1)
        if j==0: poly_add(P[j],Counter({0:1,1:2}),-1)
        assert P[j]==C[j+1],(j,P[j],C[j+1])
    # Regraded linear triangular recurrence (all defects, not merely d<=2).
    # X coefficients are EGF-scaled, t coefficients ordinary; V=1/(1+t-t^2 C).
    D=3*K+2
    Ct=[Counter() for _ in range(K+1)]; Rt=[Counter() for _ in range(K+1)]
    for k in range(1,K+1):
        Ct[k]=Counter({3*k-1-l:c for l,c in C[k].items()})
        Rt[k]=Counter({3*k-1-l:c for l,c in R[k].items()})
    U=[shift_poly(scale_poly(c,-1),2) for c in Ct]; U[0][0]=1; U[0][1]=1
    V=[Counter() for _ in range(K+1)]
    for j in range(D+1):
        V[0][j]=(-1)**j
        if j==0: continue
        for k in range(1,K+1):
            v=Rt[k][j-2] if j>=2 else 0
            if j>=2: v+=(j-2-3*(k-1))*V[k-1][j-2]
            if j>=3: v-=V[k-1][j-3]
            V[k][j]=v
    prod=egf_mul(U,V,K)
    assert all(v==int(k==j==0) for k,row in enumerate(prod) for j,v in row.items() if j<=D)
    assert prod[0][0]==1
    # Component convolution by lengths and number of covered gaps.
    FF=[Counter() for _ in range(K+1)]; FF[0][(0,0)]=1
    for k in range(1,K+1):
        for a in range(1,k+1):
            for l,c in C[a].items():
                for (L,g),v in FF[k-a].items():
                    FF[k][(l+L,l-1+g)]+=comb(k,a)*c*v
        assert FF[k]==N[k]
    # Singleton insertion: label order and weak compositions into covered/uncovered slots.
    for k in range(1,K+1):
        P=Counter()
        for m in range(k+1):
            s=k-m; falling=1
            for a in range(m+1,k+1): falling*=a
            for (L,g),v in FF[m].items():
                for j in range(s+1):
                    if g==0 and j: continue
                    covered=comb(g+j-1,j) if g else 1
                    outside=comb(L+1-g+s-j-1,s-j)
                    P[(L+s,g+j)]+=falling*v*covered*outside
        assert P==W[k],(k,P,W[k])
    # Third layer: p=3k-2; both distinct event lengths.
    for k in range(2,K+1):
        p=3*k-2
        A=R[k][3*k-1]; Aprev=R[k-1][3*(k-1)-1]
        D1=R[k][3*k-2]; D2=R[k][3*k-3]
        S=sum(comb(k,a)*R[a][3*a-1]*R[k-a][3*(k-a)-1] for a in range(1,k))
        M=D2+2*D1+A-S+(k-1)*(3*k-5)*Aprev
        third={L:v for (L,g),v in W[k].items() if g==p-2}
        expect={L:v for L,v in [(p-1,M),(p,S)] if v}
        assert third==expect,(k,third,expect)
        assert W[k][(p,p-1)]==D1+2*A
        assert sum(v for (l,q),v in root_by_q[k].items() if l==3*k-1 and q==1)==(3*k-5)*Aprev
        print(f'k={k} A={A} D1={D1} D2={D2} S={S} third-connected={M}',flush=True)
    print(f'PASS {sum(event_totals[1:])} literal event words; {check_bij} canonical completions; {marking} gap markings; all EGF/PDE, triangular, component, singleton and third-pole identities through k={K}')

if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('--k',type=int,default=5);p.add_argument('--literal-only',action='store_true'); a=p.parse_args();test(a.k,not a.literal_only)
