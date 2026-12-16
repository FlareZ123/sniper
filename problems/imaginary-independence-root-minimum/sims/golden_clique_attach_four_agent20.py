#!/usr/bin/env python3
"""Solver-free proof of the width-four attachment lower bound 38."""
import argparse,base64,hashlib,json,subprocess,zlib
from pathlib import Path
from golden_clique_attach_agent20 import X,add,mul,dot

ROWS={
4:(100000000,5050000000,10000000000,-4833653846),
5:(100000000,-2449479,-103368034,-74311084),
6:(100000000,-25813365,-147704574,-35991684),
7:(100000000,-44394007,-181593915,5082479),
8:(100000000,-65818032,-224520686,68890966),
9:(100000000,-72267617,-232664438,146176742),
10:(100000000,-66841041,-218134124,155321707),
11:(100000000,-68284980,-220357590,160771546),
12:(100000000,-68941503,-221368544,163249452),
13:(100000000,-69677366,-222501672,166026810),
14:(100000000,-70337759,-223964935,166377521),
15:(100000000,-70473737,-224127765,167114149),
16:(100000000,-70205487,-223333706,167929871),
37:(100000000,-70340764,-223665709,167846895)}
EXPECTED={(36,13):894,(36,14):518,(37,12):215,(37,13):11274,(37,14):14846,(37,15):8033,(37,16):10}
PROFILE_COUNTS={(36,13):1,(36,14):0,(37,12):3,(37,13):8,(37,14):4,(37,15):1,(37,16):0}
def verify(V,t,tree):
    """Integer group-count tree. Columns contain 1, four residues, four type indicators."""
    def ints(a):return all(type(x) is int for x in a)
    def rec(M,t,T):
        if T[0]=='F':
            q=T[1];return len(q)==len(t) and ints(q) and all(dot(q,m)<=0 for m in M) and dot(q,t)>0
        assert T[0]=='B'
        _,spec,L,H,children=T
        if spec[0]=='I':
            assert type(spec[1]) is int and 0<=spec[1]<len(M)
            c=[int(i==spec[1]) for i in range(len(M))]
        else:
            g,h=spec;assert len(g)==4 and ints(g) and type(h) is int
            c=[int(dot(g,m[1:5])<=h) for m in M]
        def bound(cert,sign):
            q,S=cert;assert type(S) is int and S>0 and len(q)==len(t) and ints(q)
            assert all(dot(q,m)<=S*sign*ci for m,ci in zip(M,c))
            return -(-dot(q,t)//S)
        l=max(0,bound(L,1));h=min(t[0],-bound(H,-1))
        assert len(children)==max(0,h-l+1)
        return all(rec([(*m,ci) for m,ci in zip(M,c)],(*t,k),child) for k,child in zip(range(l,h+1),children))
    return rec(V,tuple(t),tree)
def oracle(r,m=0):
    L=ROWS[r];inp=f'{r} '+ ' '.join(map(str,L))+f' {m}\n'
    s=subprocess.run([str(ENGINE)],input=inp,text=True,capture_output=True,check=True).stdout.splitlines()
    p,best,*v=map(int,s[0].split()[:6]);assert p in range(1,5) and best==dot(L,v)
    if not m:return p,best
    assert s[1].startswith('SLACK ') and s[2].startswith('ATOMS ') and s[-1]=='END'
    T,B=map(int,s[1].split()[1:]);assert T==-(-(-best)//p) and B==m*T-L[0]*5**r and B>=0
    N=int(s[2].split()[1]);A=[list(map(int,l.split())) for l in s[3:-1]];assert len(A)==N
    # Convert normalized functional to ordinary residue coordinates.
    P=(1,0,0,0);Y=P
    for _ in range(r):P=mul(P,(4,-4,1,-1));Y=add(Y,X(Y))
    w=[]
    for i in range(4):v=[0]*4;v[i]=1;w.append(dot(L,mul(P,v)))
    assert dot(w,Y)==L[0]*5**r
    D=[(dot(w,v[1:5])+T*v[0],v[0],tuple(v[1:5])) for v in A]
    assert all(0<=s<=B and 1<=c<=4 for s,c,v in D)
    assert [(c,v) for s,c,v in D]==sorted(set((c,v) for s,c,v in D))
    return Y,T,B,D
def profile_list(m,D,B):
    mins={c:min(s for s,cc,v in D if c==cc) for c in set(c for s,c,v in D)}
    out=[]
    for a in range(m+1):
        for p in range((m-a)//2+1):
            for d in range((m-a-2*p)//3+1):
                rest=m-a-2*p-3*d
                if rest%4:continue
                C=[a,p,d,rest//4]
                if all(not C[c-1] or c in mins for c in range(1,5)) and sum(mins.get(c,0)*C[c-1] for c in range(1,5))<=B:out.append(C)
    return mins,out
def finite(n,r,certs):
    Y,T,B,D=oracle(r,n-r);assert len(D)==EXPECTED[n,r]
    mins,ps=profile_list(n-r,D,B);assert len(ps)==PROFILE_COUNTS[n,r]
    print('FINITE',n,r,len(D),'profiles',ps,flush=True)
    for i,C in enumerate(ps):
        V=[(1,*v,*[int(c==j) for j in range(1,5)]) for s,c,v in D if C[c-1] and s+sum(mins.get(j,0)*(C[j-1]-(j==c)) for j in range(1,5))<=B]
        t=[sum(C),*(-x for x in Y),*C];key=f'a4-{n}-{r}-prof{i}';assert verify(V,t,certs.pop(key)),key
        print('PASS',key,len(V),flush=True)
if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--engine',type=Path,required=True);args=parser.parse_args();ENGINE=args.engine.resolve()
    raw=zlib.decompress(base64.b64decode(Path(__file__).with_name('golden_clique_attach_four_agent20.b64').read_text()))
    assert hashlib.sha256(raw).hexdigest()=='7ef12fc242f24866cc941ff6f4a5acc0d6496e5e51b476ce8df383ac2a5ea68e'
    certs=json.loads(raw)
    # Order 37: degree r<=3 impossible; all r=4..11, and r>=17 by embedding
    # every missing-neighbor set into a 37-point core and using m<=20.
    for r in list(range(4,12))+[37]:
        p,best=oracle(r);m=20 if r==37 else 37-r
        assert p*ROWS[r][0]*5**r+m*best>0,(r,p,best)
        print('BOUND',r,m,p,best,flush=True)
    for r in range(12,17):finite(37,r,certs)
    # Intermediate order-36 certificates, not needed once order 37 is excluded.
    for r in (13,14):finite(36,r,certs)
    assert not certs
    print('PASS: all order-37 width-four attachments excluded; universal padding excludes every smaller order')
