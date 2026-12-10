from random import Random

def unique(rows,n):
    """Rows use bit n for RHS, lower n bits for coefficients."""
    piv={};mask=(1<<n)-1
    for r in rows:
        while r&mask:
            j=(r&mask).bit_length()-1
            if j in piv:r^=piv[j]
            else:piv[j]=r;break
        else:
            if r>>n&1:return False
    return len(piv)==n

def parity(par,S):
    n=len(par);rhs=1<<n;out=0
    for r in range(1,n):
        rows=[1,(1<<r)|rhs,S]
        for v in range(1,n):
            if v==r:continue
            d=par[v].bit_count()%2
            rows.append(par[v]|(d<<v)|((1^d)<<n))
        out^=unique(rows,n)
    return out

def moments(par):
    out={0:(1,0)}
    for i,N in enumerate(par[1:],1):
        d=N.bit_count();a={}
        for S,(c0,c1) in out.items():a[S]=(-d*c0,c0-d*c1)
        for U in range(1<<i):
            if U.bit_count()%2:
                terms=[out[U^(1<<j)] for j in range(i) if N>>j&1]
                a[U|(1<<i)]=(-sum(x for x,y in terms),-sum(y for x,y in terms))
        out=a
    return out

def run():
    rng=Random(4085);tests=0;strong=0
    for _ in range(200):
        n=rng.randrange(2,12);par=[0];cliques=[1]
        for i in range(1,n):
            N=rng.choice(cliques);par.append(N)
            cliques += [s|(1<<i) for s in range(1<<i) if not s&~N and s.bit_count()<3]
        d2=sum(N.bit_count()==2 for N in par)
        for S,(c0,c1) in moments(par).items():
            p=parity(par,S);assert p==c1%2,(par,S,c1,p)
            assert abs(c0)==2**d2*3**sum(N.bit_count()==3 for N in par)
            tests+=1
            if d2>=2 and not p:strong+=1
    print('PASS',tests,'coefficient/linear-system comparisons;',strong,'zero c1 parity with at least two size-2 attachments')
if __name__=='__main__':run()
