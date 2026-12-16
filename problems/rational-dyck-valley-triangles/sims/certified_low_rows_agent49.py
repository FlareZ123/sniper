"""Symbolic all-parameter rational Dyck h-row real-rootedness certificates.
Exact QQ polynomial arithmetic and integer packing, no approximate roots.
Run: python certified_low_rows_agent49.py [6 7 8].
"""
from sympy.polys.rings import ring
from sympy.polys.domains import QQ
from functools import lru_cache, reduce
from operator import mul as intmul
from math import factorial, comb, gcd, lcm
from itertools import product
import sys
R,N,A,D=ring('N,A,D',QQ)
zero,one=R.zero,R.one

def bpoly(x,k):
    p=one
    for j in range(k):
        p*=x-j
    return p/factorial(k)

def composition(n,k,lo=1):
    if k==1:
        if n>=lo: yield (n,)
    elif k>1:
        for x in range(lo,n-lo*(k-1)+1):
            for y in composition(n-x,k-1,lo):
                yield (x,*y)

def mul(p,q):
    out=[zero]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q):
            if x and y: out[i+j]+=x*y
    return out

def block(l,r,a,b,top=False):
    U=r*b-l; V=r*a-l
    if top:
        return [zero]+[bpoly(U-1,k-1)*QQ(comb(l,k),l)
                       for k in range(1,l+1)]
    return [zero,zero]+[
        QQ(comb(l,k),l)*sum((comb(k,p)*bpoly(U-1,p-1)*bpoly(V-1,k-p-1)
                            for p in range(1,k)),zero)
        for k in range(2,l+1)]

# Binomial basis in r-h: degree <=l-2 in r for non-top blocks.
def blockdiff(l,h,a,b):
    seq=[block(l,h+j,a,b) for j in range(l-1)]
    out=[]
    while seq:
        out.append(seq[0])
        seq=[[u-v for u,v in zip(seq[i+1],seq[i])]
             for i in range(len(seq)-1)]
    return out

def poly_h(m,aa,nn,amin,nmin,bshift=1):
    # aa None => a variable >=amin. nn None => n variable >=nmin.
    a=R(aa) if aa is not None else A+amin
    n=R(nn) if nn is not None else N+nmin
    b=a+D+bshift
    top=aa is not None and nn is not None and aa*nn==m
    out=block(m,n,a,b,top)
    if nn is not None:
        for s in range(2,min(m//2,nn)+1):
            for ls in composition(m,s,2):
                for rs in composition(nn,s,1):
                    if aa is not None and any(r*aa<l for l,r in zip(ls,rs)):
                        continue
                    assert aa is not None or all(r*amin>l for l,r in zip(ls,rs))
                    p=[one]
                    for l,r in zip(ls,rs):
                        p=mul(p,block(l,r,a,b,aa is not None and r*aa==l))
                    for k,c in enumerate(p): out[k]+=c/factorial(s)
        return out
    # n>=m gives nonnegative slack for every feasible multiblock term.
    for s in range(2,m//2+1):
        for ls in composition(m,s,2):
            opts=[]
            for l in ls:
                if aa is not None:
                    h=l//aa+1
                    topopt=[(True,l//aa,[block(l,l//aa,a,b,True)])] if l%aa==0 else []
                else:
                    assert amin>l
                    h=1; topopt=[]
                opts.append(topopt+[(False,h,blockdiff(l,h,a,b))])
            for term in product(*opts):
                base=sum(v[1] for v in term)
                q=sum(not v[0] for v in term)
                if not q:
                    assert base<nmin
                    continue
                assert nmin>=base,(m,aa,nmin,ls,term)
                for ts in product(*(range(len(v[2])) for v in term)):
                    p=[one]
                    for v,t in zip(term,ts): p=mul(p,v[2][t])
                    # Sum product binom(s_j,t_j) over sum s_j=n-base.
                    coeff=bpoly(n-base+q-1,sum(ts)+q-1)/factorial(s)
                    for k,c in enumerate(p): out[k]+=c*coeff
    return out

# Universal Hermite principal minors via Newton sums and Bareiss.
@lru_cache(None)
def hermite(d):
    T,*cs=ring(','.join('c'+str(i) for i in range(d+1)),QQ)
    S=[T(d)]
    for k in range(1,2*d-1):
        v=T.zero
        for j in range(1,min(k-1,d)+1):
            v-=cs[d-j]*cs[d]**(j-1)*S[k-j]
        if k<=d: v-=k*cs[d-k]*cs[d]**(k-1)
        S.append(v)
    M=[[S[i+j] for j in range(d)] for i in range(d)]
    res=[]; prev=T.one
    for k in range(d):
        pivot=M[k][k]
        if k:
            power=min(t[d] for t in pivot)
            v=pivot.exquo(cs[d]**power)
            assert all(co.denominator==1 for co in v.values())
            res.append(v)
        for i in range(k+1,d):
            for j in range(k+1,d):
                M[i][j]=(pivot*M[i][j]-M[i][k]*M[k][j]).exquo(prev)
        prev=pivot
    return res

def evaluate(f,cs):
    # Transparent independent slow polynomial substitution, for optional checks.
    powers=[[one] for _ in cs]
    for j in range(len(cs)):
        deg=max(k[j] for k in f)
        for t in range(deg): powers[j].append(powers[j][-1]*cs[j])
    out=zero
    for key,v in f.items():
        t=R(v)
        for j,k in enumerate(key):
            if k:t*=powers[j][k]
        out+=t
    return out

def packed_eval(f,cs):
    # Clear all denominators by one positive factor; f is homogeneous.
    den=lcm(*(int(v.denominator) for c in cs for v in c.values()))
    csi=[{k:int(v*den) for k,v in c.items()} for c in cs]
    ci_norm=[sum(abs(v) for v in c.values()) for c in csi]
    ci_deg=[[max((k[j] for k in c),default=0) for j in range(3)] for c in csi]
    assert len(set(map(sum,f)))==1
    B=sum(abs(int(v))*reduce(intmul,(x**e for x,e in zip(ci_norm,k)),1)
          for k,v in f.items())
    bits=B.bit_length()+2
    ds=[max(sum(x[j]*e for x,e in zip(ci_deg,k)) for k in f) for j in range(3)]
    stride=[1,ds[0]+1,(ds[0]+1)*(ds[1]+1)]
    def pack(c):
        return sum(v<<(bits*sum(x*y for x,y in zip(k,stride))) for k,v in c.items())
    vals=[pack(c) for c in csi]
    # Horner evaluate the encoded integer polynomial.
    def ev(f,vs):
        if len(vs)==0:return f.get((),0)
        polys={}
        for k,v in f.items():polys.setdefault(k[0],{})[k[1:]]=v
        deg=max(polys,default=0);z=0
        for e in range(deg,-1,-1):
            z=z*vs[0]+(ev(polys[e],vs[1:]) if e in polys else 0)
        return z
    perm=sorted(range(len(vals)),key=lambda i:vals[i].bit_length(),reverse=True)
    z=ev({tuple(k[i] for i in perm):int(v) for k,v in f.items()},
         [vals[i] for i in perm])
    # Exact balanced base-2^bits digits, with coefficient bound B.
    base=1<<bits;mask=base-1
    if z<0:sg=-1;z=-z
    else:sg=1
    raw=z.to_bytes((z.bit_length()+7)//8,'little')
    carry=0;ans={}
    for i in range(reduce(intmul,(d+1 for d in ds),1)):
        q,r=divmod(bits*i,8)
        b=int.from_bytes(raw[q:q+(bits+r+7)//8],'little')>>r & mask
        v=b+carry
        if v>=base//2:carry=1;v-=base
        else:carry=0
        if v:
            x=i%stride[1];y=(i//stride[1])%(ds[1]+1);w=i//stride[2]
            ans[(x,y,w)]=QQ(sg*v,den**sum(next(iter(f))))
    assert carry==0 and bits*reduce(intmul,(d+1 for d in ds),1)>=z.bit_length()
    return R.from_dict(ans)

def prove_case(m,aa,nn,amin,nmin,bshift=1,verbose=False):
    p=poly_h(m,aa,nn,amin,nmin,bshift)
    while p and not p[0]:p.pop(0)
    while p and not p[-1]:p.pop()
    if len(p)<2:return True,[]
    label=(m,aa,nn,amin,nmin,bshift)
    if any(c<0 for c in p[-1].values()) or p[-1].get((0,0,0),0)<=0:
        print('LEADING FAIL',label,p[-1],flush=True);return False,[]
    results=[]
    for i,f in enumerate(hermite(len(p)-1),2):
        e=packed_eval(f,p)
        neg=[(k,v) for k,v in e.items() if v<0]
        c=e.get((0,0,0),0)
        results.append((i,len(e),len(neg),c))
        if neg or c<=0:
            print('FAIL',label,'minor',i,'terms',len(e),'neg',len(neg),
                  'const',c,'examples',neg[:3],flush=True)
            return False,results
    if verbose:print('PASS',label,results,flush=True)
    return True,results

# All other cells of the parameter partition use b-a>=1.
SHIFTS={(6,2,3):2,(6,3,2):3,(7,2,4):2,(7,4,2):3,
        (8,2,4):2,(8,3,3):2,(8,4,2):4,(8,5,2):2}

def check_finite(m,a,n,gap):
    p=poly_h(m,a,n,m,m,gap)
    q=[c.get((0,0,0),QQ(0)) for c in p]
    while q and not q[0]:q.pop(0)
    while q and not q[-1]:q.pop()
    assert q and all(c>=0 for c in q) and q[0]>0 and q[-1]>0
    for f in hermite(len(q)-1):
        val=sum((v*reduce(intmul,(c**e for c,e in zip(q,k)),QQ(1))
                 for k,v in f.items()),QQ(0))
        assert val>0,(m,a,n,gap,q,val)
    print('finite',m,a,n,gap,[int(c) for c in q],flush=True)

def main(m):
    families=finite=minor_count=0
    for aa in [None]+list(range(2,m)):
        for nn in [None]+list(range(2,m)):
            if aa is not None and nn is not None and aa*nn<m:continue
            shift=SHIFTS.get((m,aa,nn),1)
            if shift>1:
                for g in range(1,shift):
                    if gcd(aa,g)==1:
                        check_finite(m,aa,nn,g);finite+=1
            ok,results=prove_case(m,aa,nn,m,m,shift)
            assert ok,(m,aa,nn,shift)
            families+=1;minor_count+=len(results)
    print('PASS row',m-1,'parameter regions',families,
          'positive Hermite minors',minor_count,'finite exceptions',finite,flush=True)

if __name__=='__main__':
    for m in (map(int,sys.argv[1:]) if len(sys.argv)>1 else (6,7,8)):main(m)
