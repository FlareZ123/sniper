from itertools import combinations
from math import comb, factorial, prod, log
from random import Random

def conv(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def poly(blocks):
    a=[1]
    for b in blocks: a=conv(a,b)
    return a

def fall(d,k):
    return 0 if k<0 or k>d else factorial(d)//factorial(d-k)

def block(s,d):
    return [comb(s,k)*fall(d,k)*fall(d,s-k) for k in range(s+1)]

def check_blocks(rng,tests=3000):
    cnt=0; pairs=0
    for _ in range(tests):
        specs=[(s:=rng.randint(1,8),rng.randint((s+1)//2,10)) for j in range(rng.randint(1,7))]
        if sum(s for s,d in specs)%2: specs.append((1,1))
        bs=[block(s,d) for s,d in specs]
        N=sum(s for s,d in specs); a=poly(bs); k=N//2; Z=a[k]
        assert Z>0 and Z*2**N>=sum(a)*comb(N,k)
        for i,j in combinations(range(len(bs)),2):
            rest=poly([b for z,b in enumerate(bs) if z not in (i,j)])
            num=sum(x*y*u*v*rest[k-u-v] for u,x in enumerate(bs[i]) for v,y in enumerate(bs[j]) if 0<=k-u-v<len(rest))
            assert 4*num<=Z*specs[i][0]*specs[j][0]
            pairs+=1
        cnt+=1
    return cnt,pairs

def check_groups(rng,tests=20000):
    good=0; low_groups=0; neg=0
    for _ in range(tests):
        h=rng.randint(1,7); m=rng.randint(0,20)
        d=[rng.randint(1,max(1,h+m-1)) for i in range(h)]
        Q=sum(d); R=m-Q
        if R%2: continue
        hi={i for i in range(h) if d[i]>=h-1}; lo=set(range(h))-hi
        P=[]; S=[]
        for i,j in combinations(range(h),2):
            z=rng.randrange(3)
            if z==1: P.append((i,j))
            if z==2 and not(i in lo and j in lo): S.append((i,j))
        if len(S)>14: continue
        p=[0]*h; s=[0]*h
        for i,j in P: p[i]+=1; p[j]+=1
        for i,j in S: s[i]+=1; s[j]+=1
        if any(2*(d[i]-p[i])<s[i] for i in range(h)): continue
        t=R+2*len(P)+len(S)
        if not 0<=t<=m: continue
        N=t+len(S)
        assert N%2==0
        DU=0; GG=0; Z=0; Ztot=0; moments=[0]*h
        base=factorial(m)**2
        for mask in range(1<<len(S)):
            red=[0]*h; out=[0]*h; nr=mask.bit_count()
            for k,(i,j) in enumerate(S):
                if mask>>k&1: red[i]+=1;red[j]+=1;out[i]+=1
                else: out[j]+=1
            u=[d[i]-p[i]-out[i] for i in range(h)]
            v=[d[i]-p[i]-s[i]+out[i] for i in range(h)]
            if min(u+v)>=0:
                DU+=base//(factorial(t)*prod(factorial(x) for x in u+v))
            w=prod(fall(d[i]-p[i],red[i])*fall(d[i]-p[i],s[i]-red[i]) for i in lo)
            Y=2*nr-len(S)
            Ztot+=w*2**t
            if abs(Y)>t: continue
            weighted=w*comb(t,(t+Y)//2)
            Z+=weighted
            for i in hi: moments[i]+=weighted*(2*red[i]-s[i])**2
            x=[d[i]-p[i]-red[i] for i in range(h)]
            y=[d[i]-p[i]-s[i]+red[i] for i in range(h)]
            if min(x+y)>=0:
                den=2**t*factorial((t+Y)//2)*factorial((t-Y)//2)*prod(factorial(z) for z in x+y)
                GG+=base//den
        if DU:
            assert GG and Z
            assert Z*2**N>=Ztot*comb(N,N//2)
            assert all(moments[i]<=s[i]*Z for i in hi)
            E=sum(s[i]/(4*(d[i]-p[i]-s[i]+1)) for i in hi)
            assert log(DU)-log(GG)<=log(2**N)-log(comb(N,N//2))+E+1e-10
            good+=1;low_groups+=bool(lo);neg+=R<0
    return good,low_groups,neg

def check_repair(rng,tests=3000):
    good=0; changed=0; restored=0; mx=0
    for _ in range(tests):
        h=rng.randint(3,8); low_n=rng.randint(2,min(5,h))
        d=[rng.randint(1,h-2) for _ in range(low_n)]+[rng.randint(h-1,4*h) for _ in range(h-low_n)]
        rng.shuffle(d)
        hi={i for i in range(h) if d[i]>=h-1}; lo=set(range(h))-hi
        arcs=[(i,j) for i in range(h) for j in range(h) if i!=j]; rng.shuffle(arcs)
        A=set(); r=[0]*h; c=[0]*h
        for i,j in arcs:
            if r[i]<d[i] and c[j]<d[j] and rng.random()<0.8:
                A.add((i,j));r[i]+=1;c[j]+=1
        def degrees(B):
            return ([sum(i==x for i,j in B) for x in range(h)], [sum(j==x for i,j in B) for x in range(h)])
        q=len(hi); caps={i:d[i]-min(q,d[i]) for i in lo}; pairs=list(combinations(sorted(lo),2)); best=[]
        for mask in range(1<<len(pairs)):
            if mask.bit_count()<=len(best): continue
            E=[e for k,e in enumerate(pairs) if mask>>k&1]
            if all(sum(i in e for e in E)<=caps[i] for i in lo): best=E
        emax=q*(q-1)//2+sum(min(q,d[i]) for i in lo)+len(best)
        threshold=2*min(emax,len(A)//2)
        if threshold==0: continue
        R=-threshold; m=sum(d)+R; t=R+len(A)
        assert m>=0 and t>=0
        B={(i,j) for i,j in A if not(i in lo and j in lo)}; k=len(A)-len(B)
        if len(B)<-R:
            restored+=1
            C=set(B)|{(i,j) for i in hi for j in hi if i!=j}
            for i in lo:
                for reverse in (False,True):
                    def arc(j): return (j,i) if reverse else (i,j)
                    present=sum(arc(j) in C for j in hi)
                    for j in sorted(hi):
                        if present==min(q,d[i]): break
                        if arc(j) not in C: C.add(arc(j));present+=1
            for arc in sorted(C-B):
                if len(B)>=-R: break
                B.add(arc)
            if len(B)<-R:
                assert (-R-len(B))%2==0
                for i,j in best:
                    if len(B)>=-R: break
                    B.add((i,j));B.add((j,i))
        assert len(A)-k<=len(B)<=len(A) and R+len(B)>=0
        assert all((j,i) in B for i,j in B if i in lo and j in lo)
        r2,c2=degrees(B)
        assert all(max(x,y)<=z for x,y,z in zip(r2,c2,d))
        den=factorial(t)*prod(factorial(z-x)*factorial(z-y) for x,y,z in zip(r,c,d))
        den2=factorial(R+len(B))*prod(factorial(z-x)*factorial(z-y) for x,y,z in zip(r2,c2,d))
        assert den2<=h**(2*k)*den
        assert len(B-A)<=k
        good+=1;changed+=bool(k);mx=max(mx,k)
    return good,changed,restored,mx

if __name__=='__main__':
    rng=Random(311130)
    print('block cases and conditional cross-block moment checks:',check_blocks(rng))
    print('positive-directed groups, with low hubs, negative balance:',check_groups(rng))
    print('negative repair states, changed, restored, max removed:',check_repair(rng))
