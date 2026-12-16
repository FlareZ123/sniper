from collections import defaultdict

def support(n,z):
    if n==5:
        return z in {1,5,8,13,14,16,17,21,24,29,30}
    assert n>=7 and n%2==1
    a=sum(1<<j for j in range(1,n-2,2))
    b=sum(1<<j for j in range(2,n-2,2))
    return z!=0 and (z&a).bit_count()%2==0 and (z&b).bit_count()%2==0

def paulis(n):
    for j in range(n):
        if j==0: dx,bx=1,0
        elif j<n-1: dx,bx=(1<<j)|(1<<(j-1)),0
        else: dx,bx=1<<(j-1),1<<j
        dz,bz=1<<(n-1),sum(1<<k for k in range(j,n-1))
        for name,d,b in [('X',dx,bx),('Y',dx^dz,bx^bz),('Z',dz,bz)]:
            yield j,name,d,b^d

def cut_report(n):
    print('cut report',n)
    for j,name,d,b in paulis(n):
        odd=(d&b).bit_count()%2
        assert support(n,d)==odd
        total=0
        for z in range(1,1<<n):
            t=z^d
            if z>=t or t==0:continue
            v=support(n,z)-support(n,t)
            total+=(-1)**((z&b).bit_count()%2)*(v if odd else abs(v))
        assert total==(0 if odd else -1), (j,name,total)
        if n==5: print(j+1,name,d,b,odd,total)

def add(a,b):return (a[0]+b[0],a[1]+b[1])
def mul(a,b):return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def conj(a):return (a[0],-a[1])
def neg(a):return (-a[0],-a[1])
I=((1,0),(0,1),(-1,0),(0,-1))

def circuit(n):
    N=1<<n
    # dictionary amplitudes in Laurent polynomial variable T; omit global sqrt(2N).
    v=[defaultdict(lambda:(0,0)) for _ in range(N)]
    for z in range(N):
        w=z.bit_count(); c=I[(w-1)%4] if w else I[0]; s=int(support(n,z));
        for u in (z&~(1<<(n-1)),z|(1<<(n-1))):
            c1=neg(c) if ((z&u)>>(n-1)) else c
            x=0; parity=0
            for j in reversed(range(n)):
                parity^=(u>>j)&1;x|=parity<<j
            v[x][s]=add(v[x][s],c1)
    norm=defaultdict(lambda:(0,0))
    for p in v:
        for s,a in p.items():
            for t,b in p.items():norm[t-s]=add(norm[t-s],mul(conj(a),b))
    assert norm[0]==(2*N,0) and norm[-1]==norm[1]==(0,0),norm
    for j in range(n):
        for name in 'XYZ':
            result=defaultdict(lambda:(0,0))
            for z in range(N):
                x=z^(1<<j) if name!='Z' else z
                phase=I[0] if name=='X' else I[(1+2*((z>>j)&1))%4] if name=='Y' else I[2*((z>>j)&1)]
                for s,a in v[x].items():
                    for t,b in v[z].items():result[t-s]=add(result[t-s],mul(conj(a),mul(phase,b)))
            sign=-1 if j==n-1 and name=='Y' else 1
            assert result[0]==(0,0) and result[-1]==result[1]==(2*sign,0),(n,j,name,result)
    print('direct symbolic circuit PASS',n)

if __name__=='__main__':
    for n in (5,7,9,11,13):
        cut_report(n);circuit(n)
