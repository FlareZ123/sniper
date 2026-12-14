#!/usr/bin/env python3
"""Exact residue spectra for signed binary Walsh extrema, ranks 4 and 5.
Run: python3 residue_minima83.py ./residue_patterns5_83
The companion C++ executable emits the complete rank-five residue histograms.
No floating point, heuristic search, or optimizer is used in the certificates.
"""
from itertools import product
from math import comb
import subprocess, sys

# (least exponent, consecutive coefficients), omitting t=0 throughout.
P4 = [(0,(15,)),(0,(7,8)),(0,(3,8,4)),(0,(1,6,6,2)),
      (1,(4,6,4,1)),(2,(10,0,5)),(2,(3,8,3,0,1)),
      (3,(7,7,0,0,1)),(4,(14,0,0,0,1)),(4,(6,8,0,0,1)),
      (4,(2,8,4,0,1)),(5,(6,6,2,1)),(6,(12,0,3)),
      (6,(4,8,3)),(7,(8,7)),(8,(15,))]
P5 = [(0,(31,)),(0,(15,16)),(0,(7,16,8)),(0,(3,12,12,4)),
      (0,(1,8,12,8,2)),(1,(5,10,10,5,1)),(2,(15,0,15,0,1)),
      (2,(5,12,7,4,3)),(2,(1,10,11,4,3,2)),(3,(4,14,8,0,4,1)),
      (4,(10,16,0,0,5)),(4,(5,10,10,5,0,0,0,1)),
      (4,(1,8,12,8,1,0,0,0,1)),(5,(3,12,12,3,0,0,0,0,1)),
      (6,(7,16,7,0,0,0,0,0,1)),(7,(15,15,0,0,0,0,0,0,1)),
      (8,(30,0,0,0,0,0,0,0,1)),(8,(14,16,0,0,0,0,0,0,1)),
      (8,(6,16,8,0,0,0,0,0,1)),(8,(2,12,12,4,0,0,0,0,1)),
      (9,(8,12,8,2,0,0,0,1)),(10,(20,0,10,0,0,0,1)),
      (10,(6,16,6,0,2,0,1)),(11,(14,14,0,0,2,1)),
      (12,(28,0,0,0,3)),(12,(12,16,0,0,3)),(12,(4,16,8,0,3)),
      (13,(12,12,4,3)),(14,(24,0,7)),(14,(8,16,7)),(15,(16,15)),(16,(31,))]
ALT5 = {7:(2,(4,16,6,0,4,0,1)),8:(3,(12,14,0,0,4,1)),9:(4,(26,0,0,0,5)),
        11:(4,(3,16,8,0,3,0,0,0,1)),12:(5,(11,12,4,3,0,0,0,0,1)),
        13:(6,(23,0,7,0,0,0,0,0,1))}
AUX11 = (4,(4,14,8,0,3,2)) # q=0 alternative; dominated in the unrestricted problem.


def patterns4():
    terms=[(s,1<<(s.bit_count()-1)) for s in range(1,16) if s.bit_count()<=2]
    pats=set()
    for coeff in product(*(range(0,4,k) for s,k in terms)):
        w=[sum(a for a,(s,_) in zip(coeff,terms) if (s&t)==s)%4 for t in range(1,16)]
        pats.add(tuple(w.count(j) for j in range(4)))
    return pats


def canon(a,counts):
    counts=list(counts)
    while not counts[0]: counts.pop(0); a+=1
    while not counts[-1]: counts.pop()
    return a,tuple(counts)


def balance(cnt,S):
    L=len(cnt); M=sum(cnt); a=S//M-L+1
    B=sum(c*(a+(i-a)%L) for i,c in enumerate(cnt))
    while B+L*cnt[a%L]<S:
        B+=L*cnt[a%L]; a+=1
    assert (S-B)%L==0 and 0<=(S-B)//L<=cnt[a%L]
    k=(S-B)//L
    c=[cnt[(a+j)%L] for j in range(L)]+[k]; c[0]-=k
    assert sum(c)==M and sum(v*(a+j) for j,v in enumerate(c))==S
    return canon(a,c)


def transform(w,v):
    a=min(w[0],v[0]); d=max(w[0]+len(w[1]),v[0]+len(v[1]))-a-1
    c=[0]*(d+1)
    for (b,z),sgn in [(w,1),(v,-1)]:
        for i,k in enumerate(z): c[b+i-a]+=sgn*k
    return tuple(sum(c[j]*comb(d-j,k-j) for j in range(k+1)) for k in range(d+1))


def dom(w,v):
    """w >= v on 0<x<1, strictly unless the spectra coincide."""
    c=transform(w,v)
    if min(c)<0: return False
    assert (not any(c))==(w==v)
    return True


def variance(w,s,N):
    q=4*sum(c*(w[0]+i)**2 for i,c in enumerate(w[1]))
    assert q%N==0
    return q//N-s*s


def bounded_spectra(cnt,s,N):
    # At the exceptional rank-five small dimensions, 1 <= W_t <= s < 2L.
    L=len(cnt); options=[list(range((j-1)%L+1,s+1,L)) for j in range(L)]
    if any(not opts and c for opts,c in zip(options,cnt)): return
    base=sum(opts[0]*c for opts,c in zip(options,cnt) if c)
    assert (N//2*s-base)%L==0 and all(len(opts)<=2 for opts in options)
    high=(N//2*s-base)//L; flexible=[i for i in range(L) if len(options[i])==2]
    for k in product(*(range(cnt[i]+1) for i in flexible)):
        if sum(k)!=high: continue
        hist=[0]*(s+1)
        for i,opts in enumerate(options):
            if cnt[i]: hist[opts[0]]=cnt[i]
        for i,v in zip(flexible,k): hist[options[i][0]]-=v; hist[options[i][1]]+=v
        yield canon(0,hist)


def poly(w):
    return (0,)*w[0]+w[1]

def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,c in enumerate(a):
        for j,d in enumerate(b): out[i+j]+=c*d
    return tuple(out)

def diff(a,b):
    a,b=poly(a),poly(b)
    return tuple((a[i] if i<len(a) else 0)-(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b))))

def factor(a,b,shift,sign,factors):
    p=(0,)*shift+(sign,)
    for f in factors: p=mul(p,f)
    assert diff(a,b)==p


def factor_checks():
    sq=(1,-2,1); plus=(1,1)
    factor(ALT5[7],P5[7],2,1,[sq,plus,(-1,3,1,1)])
    factor(ALT5[8],P5[8],2,1,[sq,plus,plus,(-1,2,1)])
    factor(ALT5[9],P5[9],3,4,[sq,(-1,1,1,1)])
    factor(ALT5[11],P5[11],4,1,[sq,plus,(-2,4,0,1,0,1)])
    factor(ALT5[12],P5[12],4,1,[sq,plus,plus,(-1,3,-2,2,-1,1)])
    factor(ALT5[13],P5[13],5,1,[sq,(-3,5,1,1,1,1,1,1)])
    factor(AUX11,P5[11],4,1,[sq,(1,-1),plus,(-1,2,2,1)])
    factor(AUX11,ALT5[11],4,-1,[sq,plus,(1,0,1),(-1,1,1,1)])


def run(r,pats,main):
    N=1<<r; M=N-1
    assert len(pats)=={4:20,5:15882}[r]
    ncomp=0
    for s,base in enumerate(main):
        cand={balance(cnt,N//2*s) for cnt in pats}
        win=[base]
        if r==5 and s in ALT5: win.append(ALT5[s]); assert variance(win[-1],s,N)==s+2
        if r==5 and s==11: win.append(AUX11); assert variance(AUX11,s,N)==s
        assert all(w in cand for w in win)
        assert variance(base,s,N)==s
        assert s<r or base[0]>0
        for w in cand:
            assert any(dom(w,v) for v in win), (r,s,w)
            ncomp+=1
    print('rank',r,'patterns',len(pats),'signed comparisons',ncomp,'PASS')
    if r!=5:return
    expect={8:{(3,(12,14,0,0,4,1)),(3,(14,12,0,0,2,3)),(3,(16,10,0,0,0,5))},9:{ALT5[9]}}
    for s in ALT5:
        win=[main[s]]+([AUX11] if s==11 else [])
        bad=set()
        for cnt in pats:
            if any(dom(balance(cnt,N//2*s),v) for v in win):continue
            for w in bounded_spectra(cnt,s,N):
                if not any(dom(w,v) for v in win):bad.add(w)
        assert bad==expect.get(s,set()), (s,bad)
        print('q=0, s=',s,'remaining impossible spectra',len(bad))
    factor_checks()
    print('eight exact factorizations PASS')

if __name__=='__main__':
    run(4,patterns4(),P4)
    pats={tuple(map(int,l.split())) for l in subprocess.check_output([sys.argv[1]],text=True).splitlines()}
    run(5,pats,P5)
