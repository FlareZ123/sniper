#!/usr/bin/env python3
"""Saturated integer-kernel certificate generator; independent direct verifier."""
import argparse,itertools,json,math,sys,time
from functools import lru_cache
from pathlib import Path
from flint import fmpz_mat,fmpq_mat,nmod_mat,fmpz_poly
sys.set_int_max_str_digits(0)
A=fmpz_poly([0,1]); Q=A-1; RP=fmpz_poly([1]*17); RM=fmpz_poly([1]*16); S=A*Q

@lru_cache(None)
def plans(b,g,need=8,limit=4):
    results={}
    for d in range(5,65):
        hs=range(max(0,d//2-4),d//2+2)
        ms=range(max(0,d*(48+b)//384-3),d*(48+b)//384+3)
        us=range(max(0,d*b//360-2),d*b//360+3)
        vs=range(max(0,d*(24+b)//360-2),d*(24+b)//360+3)
        for h,m,u,v in itertools.product(hs,ms,us,vs):
            t=24*h+(48+b)*m+b*u+(24+b)*v
            if t<g:continue
            r=h*(h+1)+8*m*(m+1)+15*(u*(u+1)+v*(v+1))//2
            for gap in (3,6,12,18,24,36,48):
                w=t-gap
                if w<g:continue
                D=w//g
                n=sum((w-g*j)//24+1 for j in range(D+1))
                if n<r+need or n-r>100:continue
                score=n*(1+12/gap)*(1+max(0,12-(n-r))/30)
                results[(h,m,u,v,w)]=(score,n,r,D,t)
        if len(results)>limit*12 and d>8:
            best=min(z[1] for z in results.values())
            if d*d>best*5:break
    return sorted(results,key=lambda p:results[p])[:limit]

def support(g,w):
    return [(i,j) for j in range(w//g+1) for i in range((w-g*j)//24+1)]

@lru_cache(None)
def tay(L,p,n,d):
    # Taylor layers modulo (A^L-1)^p. Last residue omitted in each layer.
    # This omission is safe for the generator, whose rows are independently
    # verified against the full monic divisibility conditions.
    ans=[0]*(p*(L-1))
    for k in range(d+1):
        a,b=divmod(n+k,L)
        if b==L-1:continue
        c=(-1)**(d-k)*math.comb(d,k)
        for r in range(min(p,a+1)):
            ans[r*(L-1)+b]+=c*math.comb(a,r)
    return tuple(ans)

def kexp(D,h):
    ans=[{(0,0):1}]
    for j in range(D):
        row={}
        def add(e,l,c):
            if e<h:row[e,l]=row.get((e,l),0)+c
        for (e,l),c in ans[-1].items():
            if l==0:add(e,1,c)
            else:
                add(e,1,c);add(e,0,16*c);add(e+1,0,c)
        ans.append(row)
    return ans

def matrix(g,plan):
    h,m,u,v,w=plan;mons=support(g,w);D=w//g;ke=kexp(D,h)
    cols=[]
    for i,j in mons:
        col=[]
        for r in range(h):
            for l in range(2):
                c=ke[j].get((r,l),0)
                col.extend(c*math.comb(i,e) if e<=i else 0 for e in range(h-r))
        for e in range(m):
            p=m-e
            if j<e:col.extend([0]*(p*16))
            else:
                c=(-1)**(j-e)*math.comb(j,e)
                col.extend(c*z for z in tay(17,p,i+D-j,D-j+p))
        for e in range(u):
            p=u-e
            col.extend(tay(16,p,i,p) if j==e else [0]*(p*15))
        for e in range(v):
            p=v-e
            if j<e:col.extend([0]*(p*15))
            else:col.extend(math.comb(j,e)*z for z in tay(16,p,i+D-j,p))
        cols.append(col)
    rows=list(map(list,zip(*cols)))
    assert len(rows)==h*(h+1)+8*m*(m+1)+15*(u*(u+1)+v*(v+1))//2
    return mons,rows

def egcd(a,b):
    s,t,x,y=1,0,0,1
    while b:
        q,a,b=a//b,b,a%b
        s,x=x,s-q*x
        t,y=y,t-q*y
    return a,s,t

def saturate(rational):
    r,d=rational.nrows(),rational.ncols()
    L=[[int(i==j) for j in range(d)] for i in range(d)]
    congr=[]
    for i in range(r):
        row=[rational[i,j] for j in range(d)]
        den=math.lcm(*(int(z.denominator) for z in row))
        w=[int(z.numerator)*(den//int(z.denominator)) for z in row]
        congr.append((den,w))
        if den==1:continue
        val=[sum(x*y for x,y in zip(z,w))%den for z in L]
        if not any(val):continue
        k=next(i for i,z in enumerate(val) if z)
        L[0],L[k]=L[k],L[0];val[0],val[k]=val[k],val[0]
        for j in range(1,d):
            b=val[j]
            if not b:continue
            a=val[0];g,s,t=egcd(a,b)
            x,y=L[0],L[j]
            L[0]=[s*xx+t*yy for xx,yy in zip(x,y)]
            L[j]=[-(b//g)*xx+(a//g)*yy for xx,yy in zip(x,y)]
            val[0],val[j]=g,0
        mult=den//math.gcd(den,val[0])
        L[0]=[x*mult for x in L[0]]
        L=[[int(z) for z in row] for row in fmpz_mat(L).hnf().tolist()]
    piv=[]
    for row in L:
        vals=[]
        for den,w in congr:
            a,b=divmod(sum(x*y for x,y in zip(row,w)),den)
            assert b==0
            vals.append(a)
        piv.append(vals)
    return L,piv

def kernel(rows,n):
    r=len(rows)
    if r==0:return fmpz_mat([[int(i==j) for j in range(n)] for i in range(n)])
    for p in (1000003,1000033,1000037):
        z,rank=nmod_mat(rows,p).rref()
        if rank==r:break
    else:return None
    pivot=[next(j for j in range(n) if int(z[i,j])) for i in range(r)]
    assert len(set(pivot))==r
    ps=set(pivot);free=[j for j in range(n) if j not in ps]
    P=fmpq_mat([[row[j] for j in pivot] for row in rows])
    F=fmpq_mat([[-row[j] for j in free] for row in rows])
    V=P.solve(F)
    assert P*V==F
    L,piv=saturate(V);full=[]
    for a,b in zip(L,piv):
        z=[0]*n
        for j,x in zip(free,a):z[j]=x
        for j,x in zip(pivot,b):z[j]=x
        full.append(z)
    B=fmpz_mat(full)
    assert fmpz_mat(rows)*B.transpose()==fmpz_mat(r,len(full))
    return B.lll()

def primitive(row):
    d=math.gcd(*row);assert d
    return [x//abs(d) for x in row]

def direct(mons,row,plan):
    # Independent verifier: monic polynomial remainders in Z[A].
    h,m,u,v,w=plan;D=max(j for i,j in mons)
    hs=[fmpz_poly([]) for j in range(D+1)]
    for (i,j),c in zip(mons,row):
        if c:hs[j]+=int(c)*A**i
    cur=hs
    for r in range(h):
        z=list(cur);quot=[fmpz_poly([]) for _ in range(max(0,len(z)-2))]
        for j in range(len(z)-1,1,-1):
            c=z[j];quot[j-2]=c;z[j-1]+=c;z[j-2]+=16*c
        assert all(not (c%(Q**(h-r))) for c in z[:2])
        cur=quot
    for e in range(m):
        z=sum(((-1)**(j-e)*math.comb(j,e)*hs[j]*S**(D-j) for j in range(e,D+1)),fmpz_poly([]))
        assert not z%(RP**(m-e))
    for e in range(u):
        z=hs[e] if e<=D else fmpz_poly([])
        assert not z%(RM**(u-e))
    for e in range(v):
        z=sum((math.comb(j,e)*hs[j]*A**(D-j) for j in range(e,D+1)),fmpz_poly([]))
        assert not z%(RM**(v-e))
    return hs

def measure(b,g,mons,row,plan):
    h,m,u,v,w=plan;t=24*h+(48+b)*m+b*u+(24+b)*v
    D=max(j for i,j in mons)
    cnum=100**(h+m+v)*16**max(h,u,v)*10**(m+u+v)
    cden=99**(h+m+v)*9**(m+u+v)
    weights={}
    for (i,j),x in zip(mons,row):
        if x:
            gap=t-24*i-g*j
            if gap<=0:return None
            weights[gap]=weights.get(gap,0)+abs(x)*11**j*10**(D-j)
    if not weights:return None
    den=cden*10**D
    def check(s):
        vals=[(s*gap//24,c) for gap,c in weights.items()]
        mx=max(e for e,c in vals)
        return cnum*sum(c*3**(mx-e) for e,c in vals)<den*3**mx
    lo=5;hi=5
    while not check(hi):
        hi*=2
        if hi>20000:return None
    while lo<hi:
        mid=(lo+hi)//2
        if check(mid):hi=mid
        else:lo=mid+1
    assert check(lo)
    return lo

def leading_at_zero(mons,row):
    e=min(i for (i,j),x in zip(mons,row) if x)
    return [(j,x) for (i,j),x in zip(mons,row) if x and i==e]

def witness(polys,maxr=8):
    rs=[1,2];m=3
    for r in range(1,maxr+1):
        rs=[x for x in rs if all(sum(c*pow(x,j,m) for j,c in p)%m==0 for p in polys)]
        if not rs:return r
        if len(rs)>3000:return None
        rs=[x+y*m for x in rs for y in range(3)];m*=3
    return None

def reduce_at(B,mons,g,scale):
    factors=[3**(scale*(24*i+g*j)//24) for i,j in mons]
    M=fmpz_mat([[int(x)*f for x,f in zip(row,factors)] for row in B.tolist()])
    out=[]
    for row in M.lll().tolist():
        zz=[]
        for x,f in zip(row,factors):
            a,b=divmod(int(x),f);assert not b;zz.append(a)
        out.append(primitive(zz))
    return out

def resultant_v3(mons,rows):
    from flint import fmpz_mpoly_ctx
    ctx=fmpz_mpoly_ctx.get(("A","K"),"lex");ps=[]
    for row in rows[:8]:
        mi=min(i for (i,j),c in zip(mons,row) if c)
        mj=min(j for (i,j),c in zip(mons,row) if c)
        ps.append(ctx.from_dict({(i-mi,j-mj):c for (i,j),c in zip(mons,row) if c}))
    best=None
    for i,p in enumerate(ps):
        for j,q in enumerate(ps[:i]):
            R=p.resultant(q,"K")
            if not R:continue
            dd=R.to_dict();assert all(y==0 for x,y in dd)
            c=int(dd[min(dd)]);v=0
            while c%3==0:c//=3;v+=1
            if best is None or v<best[0]:best=(v+1,j,i)
            if v<5:return best
    return best

def interval(idx,plan_limit=4):
    b=12+idx;g=b+1
    assert 0<=idx<76 and g<=88
    start=time.monotonic();best=None
    for plan in plans(b,g,limit=plan_limit):
        mons,rows=matrix(g,plan)
        print("PLAN",idx,plan,"size",len(rows),len(mons),flush=True)
        B=kernel(rows,len(mons))
        if B is None:
            print("RANK DEFICIENT",idx,flush=True);continue
        print("KERNEL",idx,B.nrows(),B.ncols(),"seconds",round(time.monotonic()-start,2),flush=True)
        known={}
        for scale in (5,10,20,40,80,160,320,640,1280):
            for row in reduce_at(B,mons,g,scale):
                key=tuple(row)
                if key in known:continue
                s=measure(b,g,mons,row,plan)
                if s is None:continue
                direct(mons,row,plan);known[key]=s
            candidates=sorted(known,key=known.get);good=[]
            for row in candidates:
                good.append(row)
                r=witness([leading_at_zero(mons,z) for z in good])
                if r:
                    s=max(known[row],r)
                    if best is None or s<best["cutoff"]:
                        best=dict(idx=idx,plan=plan,cutoff=s,rows=good,method="residue",witness=r)
                        print("IMPROVE",idx,s,"rows",len(good),"scale",scale,flush=True)
                    break
            if best and best["cutoff"]<=max(100,scale):break
        if best and best["cutoff"]<500:break
        if not best and known:
            candidates=sorted(known,key=known.get)[:8]
            rv=resultant_v3(mons,candidates)
            if rv:
                r,i,j=rv;good=[candidates[i],candidates[j]]
                s=max(r,*(known[z] for z in good))
                best=dict(idx=idx,plan=plan,cutoff=s,rows=good,method="resultant",witness=r)
                print("RESULTANT",idx,s,"valuation bound",r,flush=True)
                if s<500:break
    if not best:raise RuntimeError("no certificate found")
    verify(best)
    print("PASS",idx,b,g,best["cutoff"],best["method"],"seconds",round(time.monotonic()-start,2),flush=True)
    return best

def verify(data):
    idx=data["idx"];b=12+idx;g=b+1;assert 0<=idx<76
    plan=tuple(data["plan"]);mons=support(g,plan[-1]);rows=data["rows"];assert rows
    cutoff=data["cutoff"]
    for row in rows:
        assert len(row)==len(mons)
        direct(mons,row,plan);assert measure(b,g,mons,row,plan)<=cutoff
    if data["method"]=="residue":
        r=witness([leading_at_zero(mons,row) for row in rows]);assert r is not None and r<=cutoff
    else:
        z=resultant_v3(mons,rows);assert z and z[0]<=cutoff

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--indices",default="[]");p.add_argument("--shard",type=int,default=0)
    p.add_argument("--nshard",type=int,default=1);p.add_argument("--out",default="q17cert")
    p.add_argument("--verify",nargs="*");ns=p.parse_args()
    if ns.verify:
        for f in ns.verify:verify(json.loads(Path(f).read_text()))
    else:
        Path(ns.out).mkdir(exist_ok=True,parents=True);ids=json.loads(ns.indices)
        for idx in ids[ns.shard::ns.nshard]:
            d=interval(idx)
            Path(ns.out,f"i{idx}.json").write_text(json.dumps(d,separators=(",",":")))
        print("SHARD PASS",ns.shard,ids[ns.shard::ns.nshard],flush=True)
