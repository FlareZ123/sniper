#!/usr/bin/env python3
"""All remaining f<=4 families. Python 3 and exact libisl.
The affine-table inference proposes a formula; unbounded set equality proves it.
The finite exceptions use explicit (period,onset) and a finite-ray proof bound.
"""
from block_certificate_core_agent60 import lib,ctx,need,copy,free,co,empty,AND,OR,certify

def greedy(f,g,N):
    bits=(1<<f)|(1<<g); bad=1<<(f+g);mask=(1<<N)-1
    S=bytearray(N);S[f]=S[g]=1
    for n in range(g+1,N):
        if bad>>n&1:continue
        S[n]=1
        bad|=(bits<<n)&mask
        bits|=1<<n
    return S

def intervals(S):
    out=[]
    for x in S:
        if out and x==out[-1][1]+1:out[-1]=(out[-1][0],x)
        else:out.append((x,x))
    return out

def samples(f,G,D,A,B,h,J,K):
    g=G*h+D;m=A*h+B;S=greedy(f,g,(J+4)*m)
    assert all(S[j*m:(j+1)*m]==S[J*m:(J+1)*m] for j in range(J+1,J+4))
    return [[intervals(i for i in range((m-k+K-1)//K) if S[j*m+K*i+k]) for k in range(K)] for j in range(J+1)]

def infer(f,G,D,A,B,H,J,K):
    X,Y,Z=[samples(f,G,D,A,B,h,J,K) for h in [H,H+1,H+2]]
    table=[]
    for j in range(J+1):
        for k in range(K):
            x,y,z=X[j][k],Y[j][k],Z[j][k]
            assert len(x)==len(y)==len(z)
            for (l,u),(l1,u1),(l2,u2) in zip(x,y,z):
                a,b=l1-l,u1-u
                assert l2-l1==a and u2-u1==b
                table.append((j,k,a,l-a*H,b,u-b*H))
    return table

def cert_split(name,f,G,D,A,B,H,J):
    K=2*f;assert A%K==0 and 0<f<G*H+D<A*H+B and A>0 and A>=G
    table=infer(f,G,D,A,B,H,J,K)
    m=f'({A}*h+{B})';g=f'({G}*h+{D})'
    common=lambda k:AND(f'h>={H}','j>=0','u>=0',f'{K}*u+{k}<{m}')
    def readu(clauses):return need(lib.isl_set_read_from_str(ctx,('[h] -> { '+'; '.join('[j,u] : '+z for z in clauses)+' }').encode()))
    def mapp(clauses):return need(lib.isl_map_read_from_str(ctx,('[h] -> { '+'; '.join(clauses)+' }').encode()))
    S=[];Dset=[]
    for k in range(K):
        clauses=[AND(common(k),f'j={j}' if j<J else f'j>={J}',f'{a}*h+{c}<=u<={b}*h+{d}') for j,r,a,c,b,d in table if r==k]
        S.append(co(readu(clauses or ['1=0'])))
        target=AND(common(k),OR('j>=1',f'j=0 and {K}*u+{k}>{g}'))
        seeds=AND(common(k),'j=0',OR(f'{K}*u+{k}={f}',f'{K}*u+{k}={g}'))
        Dset.append(readu([target]));E=readu([seeds]);before=need(lib.isl_set_subtract(copy(S[k]),copy(Dset[k])))
        if lib.isl_set_is_equal(before,E)!=1:raise AssertionError((name,k,'seeds'))
        free(before,E)
    T=[None]*K
    for k1 in range(K):
        for k2 in range(k1,K):
            if lib.isl_set_is_empty(S[k1])==1 or lib.isl_set_is_empty(S[k2])==1:continue
            prod=need(lib.isl_set_flat_product(copy(S[k1]),copy(S[k2])))
            distinct=OR('j1<j2','j1=j2 and u1<u2') if k1==k2 else '1=1'
            for c in (0,1):
                z=k1+k2-c*B;k=z%K;offset=(z-k)//K
                q=co(lib.isl_set_apply(copy(prod),mapp(['[j1,u1,j2,u2] -> [j,u] : '+AND(distinct,f'j=j1+j2+{c}',f'u=u1+u2+{-c*A//K}*h+{offset}','u>=0',f'{K}*u+{k}<{m}')])) )
                T[k]=q if T[k] is None else co(lib.isl_set_union(T[k],q))
            free(prod)
    for k in range(K):
        if T[k] is None:T[k]=readu(['1=0'])
    counts=[sum(lib.isl_set_n_basic_set(v) for v in x) for x in [S,T]]
    for k in range(K):
        overlap=need(lib.isl_set_intersect(copy(Dset[k]),lib.isl_set_intersect(copy(S[k]),copy(T[k]))))
        missing=need(lib.isl_set_subtract(Dset[k],lib.isl_set_union(S[k],T[k])))
        empty(overlap,(name,k,'overlap'));empty(missing,(name,k,'missing'));free(overlap,missing)
    print(name,'PASS',counts,flush=True)

def f3mid():
    R=[]
    def row(q,l,u,c):R.append((str(q),str(l),str(u),c))
    row('2*i+1',0,0,'0<=i<3*h and (i=0 or i>=h or j>=1)')
    row('2*i+1',1,1,'h<=i<=2*h and 2*j<=i-h')
    row('2*i+1',1,1,'2*h<i<3*h and 2<=j<h and i<=2*h+j-1 and i>=h+2*j')
    row('2*i',2,2,'0<=i<h and ((h=1 and j>=1) or (h>=2 and 2*j>=h+i+2))')
    row('2*i',2,2,'h<=i<2*h and (j<=i-h or 2*j>=h+i+2 or h=2 and j>=3)')
    row('2*i',2,2,'i=2*h and (h<=3 or j<=h+1 or 2*j>=3*h+2)')
    row('2*i',2,2,'2*h<i<3*h and ((i=2*h+1 or i=2*h+2 and j>=1 or i>=2*h+3 and 2*j>=i-2*h) and (i>3*h-4 or j<=i-h+1) or i<=3*h-4 and 2*j>=h+i+2)')
    certify('f3 midpoint','h>=1 and f=3 and x=2',(6,0),'0','2*h','2',R)

CASES=[('f1 even',1,2,0,8,3,4,1),('f2 g0',2,4,0,12,-3,4,3),('f2 g1',2,4,1,12,3,2,1),('f2 g2',2,4,2,12,9,2,1),('f2 g3',2,4,3,12,7,3,3),('f3 g0',3,6,0,24,0,5,3),('f3 g1',3,6,1,24,3,3,2),('f3 g3',3,6,3,18,8,2,1),('f3 g4',3,6,4,18,10,3,3),('f3 g5',3,6,5,18,12,2,3),('f4 g0',4,8,0,32,1,6,6)]
# f,g,period,first index of periodic characteristic tail
EXCEPTIONS=[(1,2,3,3),(1,4,12,9),(1,6,9,13),(2,4,3,5),(2,5,15,11),(2,6,21,15),(2,7,19,12),(2,8,7,14),(2,11,31,20),(2,12,33,22),(3,6,14,9),(3,7,16,10),(3,9,13,16),(3,10,7,17),(3,11,15,18),(3,12,16,77),(3,13,17,82),(3,16,46,29),(3,18,122,169),(3,24,96,405),(4,8,19,12),(4,9,7,13),(4,16,43,47),(4,24,67,547),(4,32,91,549),(4,40,23,961)]

def finite(f,g,p,t):
    N=max(g+1,2*t+3*p)+p
    assert t+p>g and p>0
    prefix=greedy(f,g,t+p)
    S=bytearray(prefix[n] if n<t else prefix[t+(n-t)%p] for n in range(N))
    assert [n for n in range(g+1) if S[n]]==[f,g]
    vals=[n for n in range(N) if S[n]]
    bad=bytearray(N)
    for i,a in enumerate(vals):
        for b in vals[i+1:]:
            if a+b>=N:break
            bad[a+b]=1
    assert all(S[n]+bad[n]==1 for n in range(g+1,N)),(f,g,p,t)
    print('finite',f,g,p,t,'PASS',flush=True)

if __name__=='__main__':
    for args in CASES:cert_split(*args)
    f3mid()
    for args in EXCEPTIONS:finite(*args)
    lib.isl_ctx_free(ctx)
