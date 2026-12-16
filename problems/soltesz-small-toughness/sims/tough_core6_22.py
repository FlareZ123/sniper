"""Exact certificate checker: six-vertex high core for reciprocal toughness.

Usage: python tough_core6_22.py core6-certificates.json.gz [--generate]
Default verification uses only Python's standard library. The optional generator
uses SciPy/HiGHS to propose Farkas multipliers, but checks them as integers.
The finite branches are exhaustive attachment disjunctions or integer splits;
no floating-point feasibility status is accepted as an exclusion certificate.
"""
from itertools import combinations, permutations
from collections import Counter
from functools import lru_cache
import json,sys,time,gzip,argparse
M=6
F=(1<<M)-1
P=list(combinations(range(M),2)); Q=[(1<<u)|(1<<v) for u,v in P]; E=(1<<len(P))-1
POPC=[s.bit_count() for s in range(F+1)]
PI={p:i for i,p in enumerate(P)}
PERMS=[tuple(PI[tuple(sorted((p[u],p[v])))] for u,v in P) for p in permutations(range(M))]
INTERNAL=[sum(1<<i for i,q in enumerate(Q) if q&s==q) for s in range(F+1)]
CROSS={(s,t):sum(1<<i for i,(u,v) in enumerate(P) if ((s>>u&1 and t>>v&1) or (s>>v&1 and t>>u&1))) for s in range(F+1) for t in range(F+1) if not s&t}

def trans(h,p):
    z=0
    while h:
        q=h&-h;h^=q;z|=1<<p[q.bit_length()-1]
    return z

def reps():
    seen=set()
    for h in range(1,E+1):
        if h in seen:continue
        seen.update(trans(h,p) for p in PERMS)
        yield h,[p for p in PERMS if trans(h,p)==h]
    assert len(seen)==E

def submasks(h):
    j=h
    while True:
        yield j
        if not j:break
        j=(j-1)&h

def masks(h):return [Q[i] for i in range(len(P)) if h>>i&1]

@lru_cache(maxsize=400000)
def adj(h):
    a=[0]*M
    while h:
        bit=h&-h;h^=bit;u,v=P[bit.bit_length()-1];a[u]|=1<<v;a[v]|=1<<u
    return tuple(a)

def cc(h,s):
    a=adj(h);c=0
    while s:
        c+=1;q=s&-s;s^=q
        while q:
            b=q&-q;q^=b;z=a[b.bit_length()-1]&s;s^=z;q|=z
    return c

def reach(h,s,v):
    a=adj(h);seen=1<<v;q=seen;s^=q
    while q:
        b=q&-q;q^=b;z=a[b.bit_length()-1]&s;s^=z;q|=z;seen|=z
    return seen

# Attachment at v may be witnessed by T if removing its v-incidence
# separates v from every surviving other neighbor, assuming all surviving
# pair multiplicities equal 1 (linear equalities).
def att_options(H,J,N,v,c,allowed):
    K=H|J;vbit=1<<v;R=N^vbit
    out=[]
    for T in allowed:
        if T&vbit:continue
        S=R&~T
        if not S:out.append((T,0));continue
        removed=CROSS[(vbit,S)]
        if not reach(K&~removed,F^T,v)&S:out.append((T,removed))
    return out

def gen(stats):
    for H,autos in reps():
        stats['H_reps']+=1
        dh=[x.bit_count() for x in adj(H)]
        hm=masks(H);hbits=[i for i in range(len(P)) if H>>i&1]
        free=E^H
        for J in submasks(free):
            if any(trans(J,p)<J for p in autos):continue
            stats['colored_reps']+=1
            K=H|J
            if cc(K,F)!=1 or any(cc(K^(1<<i),F)!=1 for i in hbits):continue
            stats['connected_H_nonbridges']+=1
            c=[cc(K,F^U) for U in range(F+1)]
            N=[s for s in range(1,F+1) if POPC[s]>=2 and INTERNAL[s]&~J==0]
            contained=[0]*(F+1)
            for U in range(1,F+1):
                for n in N:
                    if n&U==n:contained[U]|=n
            def possible(U):
                b=POPC[U]
                if U==F:return False
                if b==2 and U in hm:return False
                if b==M-1 and dh[(F^U).bit_length()-1]<2:return False
                W=contained[U]
                if not W:return 2*b<=c[U]
                if W!=U and 2*(b-POPC[W])>c[U]-c[W]:return False
                return True
            allowed=[U for U in range(1,F) if possible(U)]
            if not allowed:continue
            if any(all(T>>v&1 for T in allowed) for v in range(M)):continue
            allchoices=[]
            for i in hbits:
                ep=Q[i];choices=set()
                for T in allowed:
                    if T&ep or POPC[T]<2:continue
                    if cc(K^(1<<i),F^T)!=c[T]+1:continue
                    forb=0;okS=[]
                    for S in allowed:
                        if S&ep!=ep:continue
                        I=S&T;A=S&~T;B=T&~S
                        if not I or not B:
                            forb|=1<<S;continue
                        X=H&CROSS[(A,B)]
                        if not X or cc(K^X,F^I)==c[I]:
                            forb|=1<<S;continue
                        okS.append(S)
                    for S in okS:choices.add(((1<<S)|(1<<T),forb))
                if not choices:break
                allchoices.append(choices)
            if len(allchoices)!=len(hbits):continue
            stats['pairpass']+=1
            options={}
            N0=N;N=[]
            for n in N0:
                opt=[(v,att_options(H,J,n,v,c,allowed)) for v in range(M) if n>>v&1]
                if all(a for v,a in opt):
                    N.append(n);options[n]=opt
            if any(not any(n&q==q for n in N) for q in masks(J)):continue
            stats['attachment_structural']+=1
            # Bitwise OR, not arithmetic sum, when masks overlap.
            forb0=(1<<F)|sum(1<<q for q in hm)|sum(1<<U for U in range(1,F) if U not in allowed)
            configs={(0,forb0)}
            for choices in sorted(allchoices,key=len):
                configs={(a|t,b|f) for a,b in configs for t,f in choices if not (a|t)&(b|f)}
                if not configs:break
            if not configs:continue
            stats['compatible']+=1
            for ts,fs in sorted(configs):
                stats['configurations']+=1
                ats=[U for U in allowed if not fs>>U&1]
                if any(all(T>>v&1 for T in ats) for v in range(M)):continue
                Ns=[n for n in N if all(any(not fs>>T&1 for T,r in a) for v,a in options[n])]
                if any(not any(n&q==q for n in Ns) for q in masks(J)):continue
                stats['attachment_compatible']+=1
                yield H,J,Ns,c,dh,ts,fs,ats,{n:options[n] for n in Ns}


def rows(H,J,N,c,dh,ts,fs,ats,opts):
    out=[]
    for U in range(1,F+1):
        out.append(([int(n&U==n) for n in N]+[-POPC[U]],-c[U]-((fs>>U)&1)))
    for v in range(M):out.append(([-int(n>>v&1) for n in N]+[1],dh[v]-2))
    for q in masks(J):
        a=[-int(n&q==q) for n in N]+[0];out.append((a,-1))
        v,w=[v for v in range(M) if q>>v&1]
        if not any(T>>v&1 and not T>>w&1 for T in ats) or not any(T>>w&1 and not T>>v&1 for T in ats):
            out.append(([-z for z in a],1))
    for j in range(len(N)):out.append(([-int(i==j) for i in range(len(N)+1)],0))
    out.append(([0]*len(N)+[-1],-2))
    out.append(([0]*len(N)+[1],((2*M-1)**2)//8-2))
    for U in range(1,F+1):
        if ts>>U&1:
            assert not fs>>U&1
            a,b=out[U-1];out.append(([-z for z in a],-b))
    return out

def lp(rows):
    import numpy as np
    from scipy.optimize import linprog
    A=np.array([a for a,b in rows],dtype=float);b=np.array([b for a,b in rows],dtype=float)
    sol=linprog(np.zeros(A.shape[1]),A_ub=A,b_ub=b,bounds=[(None,None)]*A.shape[1],method='highs')
    return sol

from fractions import Fraction
from math import gcd,lcm,floor
from collections import Counter

TOL=1e-7

def verify(rr,cert):
    assert cert and len({i for i,w in cert})==len(cert)
    a=[0]*len(rr[0][0]);b=0
    for i,w in cert:
        assert type(i) is int and type(w) is int and 0<=i<len(rr) and w>0
        row,rhs=rr[i];b+=w*rhs
        for j,z in enumerate(row):a[j]+=w*z
    assert a==[0]*len(a) and b<0,(a,b,cert)
    return b

def farkas(rr):
    import numpy as np
    from scipy.optimize import linprog
    A=np.array([a for a,b in rr],dtype=np.int64);b=np.array([b for a,b in rr],dtype=np.int64)
    ans=linprog(b,A_eq=np.vstack((A.T,np.ones(len(b),dtype=np.int64))),b_eq=np.r_[np.zeros(A.shape[1]),1.],bounds=[(0,None)]*len(b),method='highs')
    if not ans.success or ans.fun>=-1e-10:raise RuntimeError(('no Farkas certificate',ans.message,ans.fun))
    y=[Fraction(float(x)).limit_denominator(10**7) for x in ans.x]
    den=lcm(*(q.denominator for q in y));vals=[int(q*den) for q in y]
    g=gcd(*vals);vals=[v//g for v in vals]
    cert=[[i,w] for i,w in enumerate(vals) if w]
    verify(rr,cert)
    return cert

def varrow(N,j,sgn,rhs):return ([sgn*int(i==j) for i in range(len(N)+1)],rhs)
def branch_att(data,j,v):
    H,J,N,c,dh,ts,fs,ats,opts=data;n=N[j]
    assert n>>v&1
    yield [varrow(N,j,1,0)]
    for w,a in opts[n]:
        if w!=v:continue
        for T,R in a:
            if T not in ats:continue
            new=[varrow(N,j,-1,-1),([-int(q&T==q) for q in N]+[POPC[T]],c[T])]
            for i,q in enumerate(Q):
                if R>>i&1:new.append(([int(z&q==q) for z in N]+[0],1))
            yield new

def branch_int(data,j,b):
    N=data[2];yield [varrow(N,j,1,b)];yield [varrow(N,j,-1,-b-1)]

def solve(data,rr,stats,depth=0,sol=None):
    stats['nodes']+=1;stats['maxdepth']=max(stats['maxdepth'],depth)
    if sol is None:sol=lp(rr)
    if not sol.success:
        if sol.status!=2:raise RuntimeError(sol.message)
        stats['Farkas']+=1
        return ['f',farkas(rr)]
    H,J,N,c,dh,ts,fs,ats,opts=data
    x=sol.x;k=x[-1]
    # Choose attachment constraint violated at the current LP point.
    candidates=[]
    for j,n in enumerate(N):
        if x[j]<=TOL:continue
        for v,a in opts[n]:
            aa=[(T,R) for T,R in a if T in ats]
            good=False
            for T,R in aa:
                if abs(sum(x[i] for i,q in enumerate(N) if q&T==q)+c[T]-k*POPC[T])>TOL:continue
                if any(R>>i&1 and abs(sum(x[l] for l,z in enumerate(N) if z&q==q)-1)>TOL for i,q in enumerate(Q)):continue
                good=True;break
            if not good:candidates.append((len(aa),j,v))
    if candidates:
        _,j,v=min(candidates)
        stats['attach_branch']+=1
        return ['a',j,v,[solve(data,rr+r,stats,depth+1) for r in branch_att(data,j,v)]]
    # All current positive types have an attachment witness, but the point
    # may not be integral. Split an actual integer variable if needed.
    frac=[(abs(z-round(z)),j,floor(z)) for j,z in enumerate(x) if abs(z-round(z))>TOL]
    if frac:
        _,j,b=max(frac);stats['int_branch']+=1
        return ['i',j,b,[solve(data,rr+r,stats,depth+1) for r in branch_int(data,j,b)]]
    xx=[int(round(z)) for z in x]
    assert all(sum(a_i*z for a_i,z in zip(a,xx))<=b for a,b in rr),('rounding mismatch',xx)
    stats['integer_survivor']+=1
    print('INTEGER SURVIVOR',H,J,ts,fs,list(zip(N,xx)),flush=True)
    return ['s',xx]

def check(data,rr,tree,stats):
    stats['nodes']+=1
    kind=tree[0]
    if kind=='f':
        b=verify(rr,tree[1]);stats['Farkas']+=1;return
    if kind=='a':
        _,j,v,children=tree
        assert type(j) is int and 0<=j<len(data[2]) and type(v) is int and 0<=v<M and data[2][j]>>v&1
        branches=list(branch_att(data,j,v));stats['attach_branch']+=1
    elif kind=='i':
        _,j,b,children=tree
        assert type(j) is int and 0<=j<=len(data[2]) and type(b) is int
        branches=list(branch_int(data,j,b));stats['int_branch']+=1
    else:raise AssertionError(('unclosed branch',tree))
    assert len(branches)==len(children)
    for r,ch in zip(branches,children):check(data,rr+r,ch,stats)


# Reuse certificates as sparse row-name/multiplier lists across configurations
# of the same colored graph. Each use is checked anew against the actual rows.
def row_keys(data):
    H,J,N,c,dh,ts,fs,ats,opts=data
    keys=[(0,U) for U in range(1,F+1)]
    keys.extend((1,v) for v in range(M))
    for q in masks(J):
        keys.append((2,q))
        v,w=[v for v in range(M) if q>>v&1]
        if not any(T>>v&1 and not T>>w&1 for T in ats) or not any(T>>w&1 and not T>>v&1 for T in ats):keys.append((3,q))
    keys.extend((4,n) for n in N)
    keys.extend([(5,0),(6,0)])
    keys.extend((7,U) for U in range(1,F+1) if ts>>U&1)
    return keys

def named_cert(data,rr,cert):
    keys=row_keys(data);assert len(keys)==len(rr) and len(set(keys))==len(keys)
    return [[*keys[i],w] for i,w in cert]

def find_cert(data,rr,pool):
    keys=row_keys(data);assert len(keys)==len(rr) and len(set(keys))==len(keys)
    idx={k:i for i,k in enumerate(keys)}
    for cert in pool:
        if not all((a,b) in idx for a,b,w in cert):continue
        inds=[[idx[(a,b)],w] for a,b,w in cert]
        try:verify(rr,inds)
        except AssertionError:continue
        return True
    return False

def main():
    ap=argparse.ArgumentParser();ap.add_argument('file');ap.add_argument('--generate',action='store_true');args=ap.parse_args()
    if args.generate:pool={};branches={}
    else:
        with gzip.open(args.file,'rt') as f: saved=json.load(f)
        assert set(saved)=={'pool','branches'};pool=saved['pool'];branches=saved['branches']
    stats=Counter();bstats=Counter();seen=set();used_branches=set();used_pools=set();start=time.time()
    for data in gen(stats):
        H,J,N,c,dh,ts,fs,ats,opts=data
        key=f'{H}:{J}:{ts}:{fs}';color=f'{H}:{J}'
        assert key not in seen;seen.add(key)
        rr=rows(*data)
        if key in branches:
            check(data,rr,branches[key],bstats);used_branches.add(key);stats['branched_configs']+=1
        elif find_cert(data,rr,pool.get(color,[])):
            used_pools.add(color);stats['direct_Farkas_configs']+=1
        elif args.generate:
            sol=lp(rr)
            if sol.success:
                tree=solve(data,rr,bstats,sol=sol)
                # Refuse to save any tree with an unclosed branch.
                check(data,rr,tree,Counter())
                branches[key]=tree;used_branches.add(key);stats['branched_configs']+=1
            else:
                assert sol.status==2,sol.message
                cert=farkas(rr);pool.setdefault(color,[]).append(named_cert(data,rr,cert))
                used_pools.add(color);stats['direct_Farkas_configs']+=1
        else:raise AssertionError(('uncovered configuration',key))
        if len(seen)%5000==0:print('progress',round(time.time()-start,1),len(seen),dict(bstats),flush=True)
    assert used_branches==set(branches) and used_pools==set(pool)
    if args.generate:
        # gzip mtime=0 for deterministic archive bytes.
        payload=json.dumps({'pool':pool,'branches':branches},sort_keys=True,separators=(',',':')).encode()+b'\n'
        with open(args.file,'wb') as f:f.write(gzip.compress(payload,mtime=0))
    print('EXACT COVERAGE',dict(stats),flush=True)
    print('certificate pool',len(pool),'colors',sum(map(len,pool.values())),'distinct named Farkas vectors; branch trees',len(branches),dict(bstats),flush=True)
    print('PASS',round(time.time()-start,2),'seconds',flush=True)
if __name__=='__main__':main()
