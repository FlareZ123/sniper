"""Exact certificate checker for the five-vertex high-degree core.

Usage: python tough_core5_22.py core5-certificates.json [--generate]
The default verifier uses only Python's standard library and integer arithmetic.
--generate uses scipy.optimize.linprog to find Farkas multipliers, then verifies
all of them exactly before writing them. Feasible-looking triangle cases have
an analytic certificate type; see the accompanying proof.
"""
from itertools import combinations, permutations
from collections import Counter
from fractions import Fraction
from math import gcd,lcm
import argparse,json

M=5
F=(1<<M)-1
PAIRS=list(combinations(range(M),2))
EM=[(1<<u)|(1<<v) for u,v in PAIRS]
E=(1<<len(PAIRS))-1
PERMS=[tuple(PAIRS.index(tuple(sorted((p[u],p[v])))) for u,v in PAIRS)
       for p in permutations(range(M))]

def transform(h,p):
    return sum(1<<p[i] for i in range(len(PAIRS)) if h>>i&1)

def h_reps():
    seen=set()
    for h in range(1,E+1):
        if h in seen:continue
        seen.update(transform(h,p) for p in PERMS)
        yield h,[p for p in PERMS if transform(h,p)==h]
    assert len(seen)==E

def edges(h):return [p for i,p in enumerate(PAIRS) if h>>i&1]
def ep_masks(h):return [q for i,q in enumerate(EM) if h>>i&1]

def components(h,V):
    parent=list(range(M))
    def root(v):
        while parent[v]!=v:v=parent[v]
        return v
    for i,(u,v) in enumerate(PAIRS):
        if h>>i&1 and V>>u&1 and V>>v&1:parent[root(u)]=root(v)
    return len({root(v) for v in range(M) if V>>v&1})

def configurations(stats):
    for H,autos in h_reps():
        hm=ep_masks(H); dh=[sum(q>>v&1 for q in hm) for v in range(M)]
        stats['H_reps']+=1
        free=E^H
        J=free
        while True:
            # J is a subgraph of the complement of H, reduced by Aut(H).
            if all(transform(J,p)>=J for p in autos):
                stats['colored_reps']+=1
                K=H|J
                if components(K,F)==1 and all(components(K^(1<<i),F)==1 for i in range(len(PAIRS)) if H>>i&1):
                    stats['connected_H_nonbridges']+=1
                    jm=ep_masks(J)
                    N=[s for s in range(1,F+1) if s.bit_count()>=2 and all(q in jm for q in EM if s&q==q)]
                    c=[components(K,F^U) for U in range(F+1)]
                    def possible(U):
                        b=U.bit_count()
                        if U==F:return False
                        if b==2 and U in hm:return False
                        if b==M-1 and dh[(F^U).bit_length()-1]<2:return False
                        if b>=2 and not any(U&n==n for n in N) and 2*b>c[U]:return False
                        if b==3 and sum(U&q==q for q in jm)<=1 and any(U&q==q for q in hm):return False
                        return True
                    allowed=[U for U in range(1,F) if possible(U)]
                    allchoices=[]
                    for i,ep in enumerate(EM):
                        if not H>>i&1:continue
                        choices=set()
                        for T in allowed:
                            if T&ep or T.bit_count()<2:continue
                            if components(K^(1<<i),F^T)!=c[T]+1:continue
                            forb=sum(1<<U for U in range(1,F+1) if U&ep==ep and (not U&T or U&T==T))
                            for S in allowed:
                                if S&ep!=ep or S.bit_count()<3:continue
                                I=S&T
                                if not I or not T&~S:continue
                                A=S&~T;B=T&~S
                                X=sum(1<<j for j,(u,v) in enumerate(PAIRS) if H>>j&1 and ((A>>u&1 and B>>v&1) or (B>>u&1 and A>>v&1)))
                                if not X or components(K^X,F^I)==c[I]:continue
                                choices.add(((1<<S)|(1<<T),forb))
                        if not choices:break
                        allchoices.append(choices)
                    if len(allchoices)==H.bit_count():
                        stats['pairpass']+=1
                        configs={(0,(1<<F)|sum(1<<q for q in hm))}
                        for choices in sorted(allchoices,key=len):
                            configs={(a|t,b|f) for a,b in configs for t,f in choices if not (a|t)&(b|f)}
                            if not configs:break
                        if configs:stats['compatible']+=1
                        for ts,fs in sorted(configs):
                            stats['configurations']+=1
                            yield H,J,N,c,dh,ts,fs
            if J==0:break
            J=(J-1)&free

def triangle(H,ts):
    # Recognize the analytic residual: H is triangle + two isolated vertices;
    # all triples (one triangle vertex plus isolated pair) and all quadruples
    # (two triangle vertices plus isolated pair) have been required tight.
    if H.bit_count()!=3:return False
    P=0
    for q in ep_masks(H):P|=q
    if P.bit_count()!=3:return False
    Z=F^P
    needed=[Z|s for s in range(1,F+1) if s&P==s and s.bit_count() in (1,2)]
    return all(ts>>U&1 for U in needed)

def rows(H,J,N,c,dh,ts,fs):
    # A*x <= b. Variables are the multiplicities x_N and k, all unrestricted
    # until the explicit sign constraints below. All rows integral.
    out=[]
    for U in range(1,F+1):
        out.append(([int(n&U==n) for n in N]+[-U.bit_count()],-c[U]-((fs>>U)&1)))
    for v in range(M):out.append(([-int(n>>v&1) for n in N]+[1],dh[v]-2))
    for q in ep_masks(J):out.append(([-int(n&q==q) for n in N]+[0],-1))
    for j in range(len(N)):out.append(([-int(i==j) for i in range(len(N)+1)],0))
    out.append(([0]*len(N)+[-1],-2))
    for U in range(1,F+1):
        if ts>>U&1:
            assert not fs>>U&1
            a,b=out[U-1];out.append(([-z for z in a],-b))
    return out

def verify(rowlist, cert):
    assert isinstance(cert,list) and cert
    assert all(isinstance(z,list) and len(z)==2 and type(z[0]) is int and type(z[1]) is int and 0<=z[0]<len(rowlist) and z[1]>0 for z in cert)
    assert len({i for i,w in cert})==len(cert)
    d=len(rowlist[0][0]);a=[0]*d;b=0
    for i,w in cert:
        row,rhs=rowlist[i];b+=w*rhs
        for j,z in enumerate(row):a[j]+=w*z
    assert a==[0]*d and b<0,(a,b,cert)
    return b

def generate(rowlist):
    import numpy as np
    from scipy.optimize import linprog
    A=np.array([a for a,b in rowlist],dtype=np.int64)
    b=np.array([b for a,b in rowlist],dtype=np.int64)
    # Find normalized nonnegative Farkas multipliers; never trust the floating
    # status as proof. Exact integer arithmetic below verifies every result.
    ans=linprog(b,A_eq=np.vstack((A.T,np.ones(len(b),dtype=np.int64))),b_eq=np.r_[np.zeros(A.shape[1]),1.],bounds=[(0,None)]*len(b),method='highs')
    if not ans.success or ans.fun>=-1e-10:raise RuntimeError(('no Farkas certificate',ans.message,ans.fun))
    y=[Fraction(float(x)).limit_denominator(10**6) for x in ans.x]
    den=lcm(*(q.denominator for q in y));vals=[int(q*den) for q in y]
    g=gcd(*vals);vals=[v//g for v in vals]
    cert=[[i,w] for i,w in enumerate(vals) if w]
    verify(rowlist,cert)
    return cert

def main():
    ap=argparse.ArgumentParser();ap.add_argument('file');ap.add_argument('--generate',action='store_true');args=ap.parse_args()
    saved={} if args.generate else json.load(open(args.file))
    stats=Counter();seen=set();maxmult=0;worst=0
    for H,J,N,c,dh,ts,fs in configurations(stats):
        key=f'{H}:{J}:{ts}:{fs}'
        assert key not in seen;seen.add(key)
        if triangle(H,ts):
            stats['triangle_residual']+=1
            if args.generate:saved[key]='triangle'
            assert saved[key]=='triangle'
        else:
            stats['Farkas']+=1
            r=rows(H,J,N,c,dh,ts,fs)
            if args.generate:saved[key]=generate(r)
            b=verify(r,saved[key]);maxmult=max(maxmult,max(w for i,w in saved[key]));worst=min(worst,b)
    assert set(saved)==seen
    if args.generate:
        with open(args.file,'w') as f:json.dump(saved,f,separators=(',',':'),sort_keys=True);f.write('\n')
    print(dict(stats));print('All certificates exact; max multiplier',maxmult,'minimum negative RHS',worst)

if __name__=='__main__':main()
