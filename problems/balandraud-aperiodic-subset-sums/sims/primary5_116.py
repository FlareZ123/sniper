"""Independent exact scalar checks for the 5-primary BGGH proof.
No external packages or imports from another agent. See accompanying review.
"""
from math import isqrt
from itertools import product

P = 5

def F(m): return 1 + (m+1)**2//4

def T(s): return s*(s+1)//2

def Q(c,L):
    t,r = divmod(max(c,0),L)
    return 1+(L-r)*(F(t)-1)+r*(F(t+1)-1)

def A(M,N,m):
    bound = min(N-1,(F(m)-1)//(M//N))
    return isqrt(4*bound-1)-1

def dense(M):
    return (m for m in range(1,isqrt(4*M-1)+1) if 2*F(m)>M+1 and F(m-1)<M)

def histograms(n, limit):
    # all count histograms for nonorigin bins of size <=5
    if limit==1:
        yield (n,)
    else:
        for z in range(n//limit+1):
            for h in histograms(n-z*limit,limit-1):
                yield (*h,z)

def interval_states(hist):
    # All choices of retained multiplicities and total lower internal credit.
    # Keep one representative for each identical (loss, capped weight, histogram).
    states = {(0,0,(0,)*5)}
    for n,num in enumerate(hist,1):
        for _ in range(num):
            nxt=set()
            for b,w,h in states:
                for r in range(n//2+1):
                    if b+2*r>8: continue
                    k=n-2*r
                    h2=list(h)
                    if k: h2[k-1]+=1
                    nxt.add((b+2*r,min(4,w+r*(n-r)),tuple(h2)))
            states=nxt
    return states

def transpose(h): return 1+sum(F(sum(h[i:]))-1 for i in range(len(h)))

def line125():
    checked=partial=0
    for m in dense(125):
        for a in range(A(125,5,m)+1):
            for hist in histograms(m-a,5):
                if sum(hist)>24: continue
                if a*a//4+sum(h*(n*n//4) for n,h in enumerate(hist,1))<=3: continue
                target=min(F(m),125)
                ap=A(125,25,m)
                passes=[]
                for b,w,h in interval_states(hist):
                    B=min(5,F(a)+w)
                    z5=transpose(h)
                    z25=Q(m-ap-b,25)
                    if (z5>=25 or B*z5>=target) and (z25>=5 or 5*B*z25>=target) and 25*B>=target:
                        passes.append(B)
                assert passes,(m,a,hist)
                checked+=1
                partial+=max(passes)<5
    return checked,partial

def stages():
    for a in range(3):
        yield a,2,5,True
        r=next(r for r in [1,2] if r*(4-r)>=5-F(a))
        yield a,2*r,4,False
        if a==2: yield a,2,3,False
        yield a,2*(5-F(a)),2 if a==2 else 3,False

def line_tail():
    rows=0
    for a,b,L,bonus in stages():
        for m in range(34,34+2*L):
            c=m-a-b
            assert 5*(Q(c,L)+int(bonus and a==2 and c%10==0))>=F(m),(a,b,L,m)
            assert (5-L)*m+5*(2*L-a-b)-L*(L+1)>=0
            # Exact recurrence, including the periodic transpose bonus.
            assert 5*Q(c+2*L,L)-F(m+2*L)-(5*Q(c,L)-F(m))==(5-L)*m+5*(2*L-a-b)-L*(L+1)
            rows+=1
    return rows

def z(c,N,e=3):
    c=max(c,0); e=min(c,e)
    return max(c+1,Q(c,N//5+3),Q(c-e,N//5)+e)

def cap(M,N,m):
    a=A(M,N,m); D=0; n=M
    while n%5==0: D+=1;n//=5
    k=isqrt(M)
    if m==2*k: return a
    if D==3: return (a+1)//2
    if D==4: return min(a,(a+1)//2+(N!=5))
    return a

def line_balanced(M,m): return M in (125,625) and m!=2*isqrt(M)

def check_triangle(M,m,s,N):
    bound=cap(M,N,m); c=s-bound
    zz=z(c,N)
    if zz>=M//N or (N+1)*zz>=2*(T(s)+1): return False,0
    tuples=0
    for a in range(bound+1):
        d=3
        if N==5:
            orig=max(a,2*a-1) if line_balanced(M,m) else a
            d-=orig*orig//4
        if d<0: continue
        zz=z(s-a,N,d)
        if zz>=M//N: continue
        h=5
        while h<=N:
            for o in range(min(a,cap(M,h,m))+1):
                if h==N and o!=a: continue
                B=max(F(o),(h+1)//2,4 if o>=2 else 1)
                if B>=h or 2**o<B: continue
                tuples+=1
                assert B*(N//h)*zz>=T(s)+1,(M,m,s,N,a,h,o,B,zz)
            h*=5
    return True,tuples

def projection_lower(M,m,s,h,orders):
    return min([M//h]+[N//h*min(M//N,z(s-cap(M,N,m),N)) for N in orders if N>=h])

def triangles_and_overlaps():
    rows=direct=refined=tuples=overlaps=0
    for D in range(3,9):
        M=5**D;k=isqrt(M);orders=[5**j for j in range(1,D)]
        for m in dense(M):
            rows+=1;s0=m//2-1
            assert s0>cap(M,M//5,m)
            for s in range(s0,k):
                for N in orders:
                    r,t=check_triangle(M,m,s,N)
                    direct+=1;refined+=r;tuples+=t
            pairs=[]
            if m==2*k-1:pairs=[(k-1,k)]
            elif m==2*k:pairs=[(k,k),(k-1,k+1)]
            for s,t in pairs:
                for h in orders:
                    assert projection_lower(M,m,s,h,orders)+projection_lower(M,m,t,h,orders)>=M//h+2,(M,m,s,t,h)
                    overlaps+=1
    return rows,direct,refined,tuples,overlaps

if __name__=='__main__':
    print('M=125 histogram closure:',line125(),flush=True)
    print('line tail residue checks:',line_tail(),flush=True)
    print('triangle and overlap rows:',triangles_and_overlaps(),flush=True)
    print('PASS',flush=True)
