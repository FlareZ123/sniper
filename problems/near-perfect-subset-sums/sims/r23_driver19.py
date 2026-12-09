# Independent r=23 unsigned and full-primary parity closure.
from math import comb,isqrt
from itertools import product
import subprocess,sys
from primary19 import lift_system,Dmat,project_system,invmat
from central_collisions19 import diagonal,dp
r=23;N=comb(46,r)
def call(d,*blocks):
    s='\n'.join(' '.join(map(str,x)) for x in blocks)+'\n'
    return [tuple(map(int,l.split())) for l in subprocess.check_output([sys.argv[1],str(d)],input=s,text=True).splitlines()]
def enc(e):return [len(e)]+[z for row,v in e for z in [v,*row]]
def orbit(n):
    from math import gcd
    return {tuple(n[(u*x)%len(n)] for x in range(len(n))) for u in range(1,len(n)) if gcd(u,len(n))==1}
def check_regular(n):
    I,D=Dmat(r,n);assert I==list(range(45))
    for p in (29,31,37,41,43):
        R,C,piv=diagonal(D,p,p)
        for x in range(1,23):
            v=[(C[x][j]-C[-x][j])%p for j in range(45)]
            assert all(t%d==0 for t,d in zip(v,piv))
            z=[t//d for t,d in zip(v,piv)];lam=[sum(z[i]*R[i][j] for i in range(45))%p for j in range(45)]
            assert all((sum(lam[i]*D[i][j] for i in range(45))-(int(j==x)-int(j==45-x)))%p==0 for j in range(45))
    assert 2**22>N//(29*31*37*41*43)
def parity_splits(n):
    I,D=Dmat(r,n);q=16;h=[N//(45*q)*(q*(q-1)//2)]*45
    R,C,piv=diagonal(D,2,q);z=[sum(x*y for x,y in zip(row,h))%q for row in R]
    assert all(t%(piv[i] if i<len(piv) else q)==0 for i,t in enumerate(z))
    u=[z[i]//v%2 if v<q else 0 for i,v in enumerate(piv)]
    cur=sum((sum(C[i][j]*u[j] for j in range(len(I)))%2)<<i for i in range(len(I)))
    free=[sum((C[i][j]%2)<<i for i in range(len(I))) for j,v in enumerate(piv) if v==q]
    print('parity dimension',len(free),'pivots',{v:piv.count(v) for v in set(piv)})
    prev=0;res=[];supports=0
    for k in range(1<<len(free)):
        g=k^(k>>1)
        if k:cur^=free[(g^prev).bit_length()-1]
        prev=g
        a=[(cur>>i)&1 for i in range(len(I))];need=15-sum(a)
        if need<0 or need%2:continue
        dbl=[i for i,x in enumerate(I) if n[x]==2 and not a[i]]
        if need>2*len(dbl):continue
        supports+=1
        from itertools import combinations
        for more in combinations(dbl,need//2):
            b=[0]*45
            for i,x in enumerate(I):b[x]=a[i]+2*(i in more)
            assert sum(b)==15 and all(0<=v<=x for v,x in zip(b,n))
            res.append(b)
    print('supports',supports,'splits',len(res));assert len(res)==40524
    for p,w in [(181,4),(271,24),(541,7)]:
        assert all(p%d for d in range(2,isqrt(p)+1))
        assert pow(w,90,p)==1 and all(pow(w,90//l,p)!=1 for l in (2,3,5))
        W=[pow(w,i,p) for i in range(90)]
        def test(b):
            a=[1]+[0]*r
            for x in range(45):
                v=W[x+45*(x%2)]
                for z in [v]*(n[x]-b[x])+[(-v)%p]*b[x]:
                    for k in range(r,0,-1):a[k]=(a[k]+z*a[k-1])%p
            return a[r]==0
        res=[b for b in res if test(b)];print('signed',p,len(res))
    assert not res

def main():
    assert N==16*27*25*13*29*31*37*41*43
    for p,J in [(2,15),(3,20),(5,22)]:
        assert all(comb(46-j,23-j)%p==0 for j in range(J)) and comb(46-J,23-J)%p
    assert [b for b in range(24) if b%16==15]==[15]
    n3=[16,15,15];n5=[10,9,9,9,9];n9=[6]+[5]*8
    c5=call(5);assert set(c5)=={tuple(n5[i:]+n5[:i]) for i in range(5)}
    c9=call(9,enc(lift_system(r,n3,3,3,9)));assert set(c9)=={tuple(n9[i:]+n9[:i]) for i in (0,3,6)}
    c15=call(15,enc(lift_system(r,n3,1,5,25)),enc(lift_system(r,n5,1,3,27)))
    R=(4,)+(3,)*14;E=(4,2,2,3,2,3,3,4,2,3,3,4,3,4,4)
    assert set(c15)==orbit(R)|orbit(E)
    c45=[]
    for n in (R,E):c45+=call(45,n,enc(lift_system(r,n,3,3,9)),enc(lift_system(r,n9,1,5,25)))
    reg=(2,)+(1,)*44;exc=list(reg)
    for x in (3,6,12,24):exc[x]=0
    for x in (21,33,39,42):exc[x]=2
    assert set(c45)==orbit(reg)|orbit(tuple(exc))
    check_regular(reg);parity_splits(exc);print('r23 PASS')
if __name__=='__main__':main()
