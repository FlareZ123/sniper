import sys,math,subprocess
from concurrent.futures import ThreadPoolExecutor

def prime_factors(n):
    p=2
    while p*p<=n:
        if n%p==0:
            yield p
            while n%p==0:n//=p
        p+=1
    if n>1:yield n

def primitive_polys(k):
    N=1<<k;M=N-1;factors=list(prime_factors(M))
    def mul(a,b,p):
        c=0
        while b:
            if b&1:c^=a
            b>>=1;a<<=1
            if a&N:a^=p
        return c
    def power(e,p):
        a=2;out=1
        while e:
            if e&1:out=mul(out,a,p)
            e>>=1;a=mul(a,a,p)
        return out
    for p in range(N+1,2*N,2):
        if p.bit_count()%2==0:continue
        if power(M,p)==1 and all(power(M//q,p)!=1 for q in factors):yield p

def run(k,p):
    return subprocess.check_output(['./adaptive',str(k),str(p)],stderr=subprocess.DEVNULL,text=True).strip()
if __name__=='__main__':
    workers=int(sys.argv[3]) if len(sys.argv)>3 else 1
    for k in range(int(sys.argv[1]),int(sys.argv[2])+1):
        ps=list(primitive_polys(k));expected=(1<<k)-1
        for q in prime_factors(expected):expected=expected//q*(q-1)
        assert len(ps)*k==expected
        with open(f'allpolys{k}.out','w') as f,ThreadPoolExecutor(max_workers=workers) as pool:
            for row in pool.map(lambda p:run(k,p),ps):f.write(row+'\n');f.flush()
        print(k,len(ps),flush=True)
