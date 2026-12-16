#!/usr/bin/env python3
"""Independent exact arithmetic replay of the marked slot residuals.
Usage: python verify_degree_mode_strict_agent62.py path/to/compiled/check path/to/agent70.json.gz
No use of author checker, LP solver or cached residual list.
"""
import gzip, json, subprocess, sys
from math import isqrt, comb
from hashlib import sha1
from pathlib import Path

def k4(k,j,r):
    q=j-r
    if j*2<=k:
        a=(1 if r>1 else 3)*k; b=k
    else:
        a=(0 if r>1 else 1)*k; b=2*k
    return q*(4*j-a-max(0,b-4*q))

def check(k,t,c,rows):
    B=t-1; assert 1<=c<=min((k-1)//3,(t-2)//2)
    rhs=af=mark=const=moment=quad=0; deadlines=[]; halls=[]
    # Combine the rows symbolically BEFORE taking any per-degree minimum.
    for key,w in rows.items():
        assert type(w)==int and w>0
        if key=='marklower':
            mark-=w; af-=w; rhs-=w*k*t
        elif key=='numlower':
            const-=w; rhs-=w*((B*(2*k-t)+1)//2)
        elif key=='moment':
            moment+=w
        elif key.startswith('hall'):
            u=int(key[4:]); assert 1<=u<=k; halls.append((u,w))
        elif key=='quadcover':
            quad+=w*c; rhs+=w*(k-1)*(c*t*(k-1)-(t-c)**2)
        elif key.startswith('quadratic'):
            s=int(key[9:]); assert s>=0; quad+=4*w
            af+=4*w*(k-1)*s; rhs+=w*(k-1)*(4*t*(k-1)+k*s*s)
        elif key.startswith('deadline'):
            h,z,s=map(int,key[8:].split(',')); assert h>=1 and 0<=z<=t and s>=0
            # Equivalent C0 using sum_{i=1}^z binom(i,2)=binom(z+1,3).
            C=B*t*(k+h-1)-k*t*(t+1)//2+comb(z+1,3)-t*(t-1)//2
            af+=4*w*(B*s-t); rhs+=w*(4*C+B*k*s*s)
            deadlines.append((h,z,4*w))
        else: raise ValueError(key)
    assert rows
    fmax=min(k+comb(t,2),t+isqrt(t*k*(k-1)),t*(k-1))
    lower=min(0,af*fmax)
    for j in range(1,k-c+1):
        best=0
        for r in range(1,min(c,j,k-j)+1):
            q=j-r; J=j+r-1
            fixed=const+moment*k4(k,j,r)+q*sum(w*((J>=u)-(J<=k-u)) for u,w in halls)
            for m in range(min(r,t)+1):
                C2=m*(m-1)//2
                Q=m*(j-1)+2*(k-2)*C2
                a=fixed+mark*m+quad*Q+sum(w*((2*B-t+z)*C2-t*(m>h)) for h,z,w in deadlines)
                best=min(best,a)
        lower+=B*best
    gap=lower-rhs
    assert gap>0,(k,t,c,gap)
    return gap

def main():
    exe,path=sys.argv[1:3]; data=Path(path).read_bytes()
    assert sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()=='d9253a3c3f3beeb7ccd7da35dcf47a2be9d7fb8f'
    lines=subprocess.check_output([exe],text=True).splitlines()
    counts=tuple(map(int,lines[0].split())); assert counts==(300269,222415,69)
    missing=[tuple(map(int,line.split())) for line in lines[1:]]
    assert len(set(missing))==len(missing)==counts[-1]
    assert sum(counts)==1023*1022//2
    expected={(k,t,c) for k,t in missing for c in range(1,min((k-1)//3,(t-2)//2)+1)}
    data=json.loads(gzip.decompress(data)); keys=[tuple(row[:3]) for row in data]
    assert len(keys)==len(set(keys))==len(expected)==154 and set(keys)==expected
    gaps=[check(*row) for row in data]
    print('PASS independent per-pair coverage:',counts,'residual cases:',len(gaps),'min gap:',min(gaps))

if __name__=='__main__':main()
