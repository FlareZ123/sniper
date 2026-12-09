from itertools import product, combinations_with_replacement
from math import comb

def adj(a,b,t):return all(x+y>=s for x,y,s in zip(a,b,t))
def cycle_mask(rows,s):
    n=s.bit_count()
    if n<5 or n%2==0:return False
    if any((rows[i]&s).bit_count()!=2 for i in range(len(rows)) if s>>i&1):return False
    seen=0;front=s&-s
    while front:
        seen|=front;new=0
        for i in range(len(rows)):
            if front>>i&1:new|=rows[i]
        front=new&s&~seen
    return seen==s

def check_perfect():
    checks=small=large=0
    for k in range(1,7):
        for t in combinations_with_replacement((1,2,3),k):
            cap=[1 if x==1 else 2 for x in t]
            if sum(cap)<=4:
                V=list(product(*(range(x+1) for x in t)));n=len(V);allmask=(1<<n)-1
                rows=[sum(1<<j for j,b in enumerate(V) if i!=j and adj(a,b,t)) for i,a in enumerate(V)]
                cr=[allmask^rows[i]^(1<<i) for i in range(n)]
                for s in range(1<<n):
                    if s.bit_count()>=5 and s.bit_count()%2:
                        assert not cycle_mask(rows,s) and not cycle_mask(cr,s),(t,s)
                        checks+=1
                small+=1
            else:
                x=[[a for a in t] for _ in range(5)];e=0
                for i,(a,b) in enumerate(zip(t,cap)):
                    use=min(b,5-e)
                    if use==1:x[e][i]=0;x[(e+1)%5][i]=0
                    elif use==2:x[e][i]=a-1;x[(e+1)%5][i]=0;x[(e+2)%5][i]=a-1
                    e+=use
                assert e==5 and len(set(map(tuple,x)))==5
                for i in range(5):
                    for j in range(i):assert adj(x[i],x[j],t)==((i-j)%5 not in (1,4)),(t,x,i,j)
                large+=1
    print('perfect threshold families',small,'odd subset checks',checks,'C5 families',large,flush=True)

def check_universal(p,n,e):
    V=list(product(range(p),repeat=n));edges=[(i,j) for i in range(n) for j in range(i+1,n)];pairs=[]
    for v in V:
        for w in V:
            if any(a*b%p for a,b in zip(v,w)):continue
            coeff=[sum(comb(e,a)**2*pow(v[i],a,p)*pow(v[j],e-a,p)*pow(w[i],e-a,p)*pow(w[j],a,p) for a in range(e+1))%p for i,j in edges]
            mask=sum(1<<k for k,a in enumerate(coeff) if a)
            if sum(coeff)%p!=1:continue
            assert all(mask>>k&1 for k,(i,j) in enumerate(edges) if (v[i] and w[j]) or (v[j] and w[i]))
            pairs.append(mask)
    tested=0
    for H in range(1,1<<len(edges)):
        for mask in pairs:
            if mask&~H==0:tested+=1
    print('universal',p,n,e,'graphs',(1<<len(edges))-1,'target pairs',tested,flush=True)

if __name__=='__main__':
    check_perfect()
    for p,n in [(2,5),(3,4),(5,3)]:
        for e in range(1,5):check_universal(p,n,e)
