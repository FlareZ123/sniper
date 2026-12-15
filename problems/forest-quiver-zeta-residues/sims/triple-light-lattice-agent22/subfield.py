#!/usr/bin/env python3
"""Generate and verify two exact additional character tables, by expressing the
prime-order target subgroup in its actual degree-11 or degree-22 subfield.
Requires project_light.py's independently checked F_41^110 arithmetic.
"""
from project_light import *
import pathlib,subprocess,sys

def unpack(x):return [(x>>(B*i))&MASK for i in range(N)]
def order(a,p):
    z=1
    for d in range(1,111):
        z=z*a%p
        if z==1:return d
    raise AssertionError('order')
def make(p):
    assert prime(p) and G%p==0
    d=order(41,p);assert d in (11,22)
    e=G//p
    gamma=next(x for a in range(41) if (x:=power((1<<B)+a,e))!=1)
    assert power(gamma,p)==1
    basis=[power(gamma,i) for i in range(d)]
    targets=[power(rat(pow(20,a,41),1),e) for a in range(6)]
    cols=[unpack(x) for x in basis+[power(gamma,d)]+targets]
    A=[list(row) for row in zip(*cols)]
    for i in range(d):
        k=next(k for k in range(i,N) if A[k][i]);A[k],A[i]=A[i],A[k]
        v=pow(A[i][i],-1,41);A[i]=[x*v%41 for x in A[i]]
        for k in range(N):
            if k!=i and A[k][i]:
                v=A[k][i];A[k]=[(x-v*y)%41 for x,y in zip(A[k],A[i])]
    assert not any(any(row) for row in A[d:])
    assert all(A[i][j]==(i==j) for i in range(d) for j in range(d))
    coords=list(zip(*[r[d:] for r in A[:d]]))
    def lift(v):
        out=[0]*N
        for i,k in enumerate(v):
            out=[(x+k*y)%41 for x,y in zip(out,cols[i])]
        return pack(out)
    assert all(lift(v)==x for v,x in zip(coords,[power(gamma,d)]+targets))
    path=pathlib.Path(f'subfield-{p}.txt')
    path.write_text(f'{p} {d} 6\n'+'\n'.join(' '.join(map(str,row)) for row in coords)+'\n')
    return d,gamma,targets

def check(p,d,gamma,targets,values):
    assert len(values)==6 and all(0<=v<p for v in values)
    assert all(power(gamma,v)==h for v,h in zip(values,targets))
    logs={a:v for a,v in enumerate(values)}
    for a in range(6,10):logs[a]=(-pow(41,55,p)*logs[10-a])%p
    for a in range(10,20):logs[a]=(-logs[a-10])%p
    assert all(power(gamma,logs[a])==power(rat(pow(20,a,41),1),G//p) for a in range(20))
    r=1;rows={}
    for j in range(110):
        assert r not in rows;rows[r]=pow(41,j,p);r=r*41%121
    assert r==1 and len(rows)==110
    # The order-11 exponents and scalars lie in F_(41^10), coprime to p.
    assert (41**10-1)%p!=0
    print('verified',p,d,'base logs',values,flush=True)
    with open(f'char-{p}.txt','w') as f:
        f.write(str(p)+'\n')
        for t in range(2420):
            if t in (0,1210):v=-1
            elif t%11==0:v=0
            else:v=logs[t%20]*rows[t%121]%p
            f.write(str(v)+'\n')
if __name__=='__main__':
    for p in map(int,sys.argv[1:]):
        d,gamma,targets=make(p)
        print('subfield prepared',p,d,flush=True)
        with open(f'subfield-{p}.txt') as f: out=subprocess.check_output(['./subfield-dlog'],stdin=f,text=True)
        values=list(map(int,out.split()))
        check(p,d,gamma,targets,values)
