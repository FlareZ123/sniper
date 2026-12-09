#!/usr/bin/env python3
"""Exact divisor search for normalized quotient 13, with Lucas certificates.
Generate: python q13_certificate49.py generate 33 certificate.json
Verify:   python q13_certificate49.py verify 33 certificate.json
Generation uses SymPy for factor discovery; verification uses only stdlib.
"""
import json, math, sys
from pathlib import Path

def require(ok):
    if not ok: raise ValueError('certificate condition failed')

def check_factors(f,n,verified):
    f={int(p):int(e) for p,e in f.items()}
    require(all(p in verified and e>0 for p,e in f.items()) and math.prod(p**e for p,e in f.items())==n)
    return f

def verify_primes(c):
    require(c.get('2')=={'factors':{},'witness':1})
    verified={2}
    for key in sorted(c,key=int):
        p=int(key)
        if p==2: continue
        require(p>2 and p%2==1)
        r=c[key]; f=check_factors(r['factors'],p-1,verified); w=int(r['witness'])
        require(1<w<p and pow(w,p-1,p)==1 and all(math.gcd(pow(w,(p-1)//q,p)-1,p)==1 for q in f))
        verified.add(p)
    return verified

def roots7(e):
    if e==1: return [4]
    if e==2: return [4+7*j for j in range(7)]
    m=7**(e-2)
    return [(4+7*(u+j*m))%(7**e) for u in (0,m-1) for j in range(7)]

def roots(f):
    out=[0]; M=1
    for p,e in f.items():
        q=p**e; rr=roots7(e) if p==7 else [4%q,-3%q]
        inv=pow(M,-1,q)
        out=[a+M*((b-a)*inv%q) for a in out for b in rr]; M*=q
    require(len(out)==len(set(out)) and all((k-4)*(k+3)%M==0 for k in out))
    return out

def divs(f):
    out=[1]
    for p,e in f: out=[a*p**j for a in out for j in range(e+1)]
    return out

def halves(f):
    L=[]; R=[]; a=b=1
    for p,e in sorted(f.items(),key=lambda z:z[1],reverse=True):
        if a<=b: L.append((p,e)); a*=e+1
        else: R.append((p,e)); b*=e+1
    return divs(L),divs(R)

def candidate_ks(q,qf,rf):
    rf=rf.copy(); v2=rf.pop(2,0)
    require(all(math.gcd(p,q)==1 for p in rf))
    L,R=halves(rf); rr=roots(qf)
    for e in range(v2+1):
        power=2**e; g=math.gcd(q,power); m=q//g
        inv=pow(power//g,-1,m) if m>1 else 0
        table={}
        for v in R: table.setdefault(v%m,[]).append(v)
        for sign in (1,-1):
            targets={sign*(r//g)*inv%m for r in rr if r%g==0 and math.gcd(r,q)==g}
            for u in L:
                ui=pow(u,-1,m) if m>1 else 0
                for z in targets:
                    for v in table.get(z*ui%m,[]):
                        k=sign*power*u*v
                        require((k-4)*(k+3)%q==0)
                        yield k

def verify(data,N):
    fact,cert=data['branches'],data['primes']; verified=verify_primes(cert)
    require(set(fact)>={f'{s},{sg}' for s in range(1,N+1) for sg in (1,-1)})
    total=[0,0,0,0,0]; exceptions=[]
    for s in range(1,N+1):
        for sg in (1,-1):
            r=fact[f'{s},{sg}']; require(r['s']==s and r['sg']==sg)
            a=sg*3**s; q=a-1; R=sum(a**i for i in range(12)); S=R*a+1
            qf=check_factors(r['q'],abs(q),verified); rf=check_factors(r['r'],abs(R),verified)
            ks=list(candidate_ks(abs(q),qf,rf)); require(len(ks)==len(set(ks)))
            adj=[]; both=[]; hits=[]
            for k in ks:
                d=k*(a*k-1); B=1+a*q*k; require(R%k==0)
                if R%d: continue
                adj.append(k)
                if S%B: continue
                both.append(k); L=R//d
                if (L-1-q*(k-1))%(q*B): continue
                c=(L-1-q*(k-1))//(q*B)
                require(a**13==1+q*B+(k-1)*B*(B-1)+c*B*(B-1)*(B-a)); hits.append((k,c))
            total=[x+y for x,y in zip(total,[1,len(ks),len(adj),len(both),len(hits)])]
            if adj!=[-(a*a+a+1)]: exceptions.append((s,sg,sorted(adj)))
            print(s,sg,len(ks),len(adj),len(both),len(hits))
    print('verified primes',len(verified),'counts',total,'noncanonical adjacent',exceptions)
    require(total[-1]==0)
    return total

def generate(N,path):
    import sympy as sp
    from functools import lru_cache
    data=json.loads(path.read_text()) if path.exists() else {'branches':{},'primes':{'2':{'factors':{},'witness':1}}}
    branches,primes=data['branches'],data['primes']
    def save(): path.write_text(json.dumps(data,sort_keys=True,separators=(',',':')))
    def factor(n): return {str(p):int(e) for p,e in sp.factorint(n).items()}
    @lru_cache(None)
    def cyclo(n): return factor(int(sp.cyclotomic_poly(n,3)))
    def merge(fs):
        out={}
        for f in fs:
            for p,e in f.items(): out[p]=out.get(p,0)+e
        return out
    def certify(p):
        key=str(p)
        if key in primes: return
        f=factor(p-1); require(math.prod(int(q)**e for q,e in f.items())==p-1)
        for q in f: certify(int(q))
        w=2
        while w<p and not (pow(w,p-1,p)==1 and all(math.gcd(pow(w,(p-1)//int(q),p)-1,p)==1 for q in f)): w+=1
        require(w<p)
        primes[key]={'factors':f,'witness':w}
    for s in range(1,N+1):
        for sg in (1,-1):
            key=f'{s},{sg}'
            if key not in branches:
                qds=set(sp.divisors(s) if sg==1 else [d for d in sp.divisors(2*s) if s%d])
                ds=sp.divisors(12*s)
                branches[key]={'s':s,'sg':sg,'q':merge(cyclo(d) for d in qds),'r':merge(cyclo(d) for d in ds if d not in qds)}
            for which in ('q','r'):
                for p in branches[key][which]: certify(int(p))
            save()
    verify(data,N)

if __name__=='__main__':
    mode,N,path=sys.argv[1],int(sys.argv[2]),Path(sys.argv[3])
    require(N>0 and mode in ('generate','verify'))
    if mode=='generate': generate(N,path)
    else: verify(json.loads(path.read_text()),N)
