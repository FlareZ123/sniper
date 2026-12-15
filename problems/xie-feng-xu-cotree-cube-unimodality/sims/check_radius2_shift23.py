from math import comb


def mul(p,q):
    out=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):
            out[i+j]+=a*b
    return out


def add(a,b):
    return [(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))]


def is_unimodal(a):
    descending=False
    for u,v in zip(a,a[1:]):
        if v<u: descending=True
        if v>u and descending: return False
    return True


def check_finite(limit=103):
    count=0
    base=[]
    for L in range(limit+1):
        base.append(mul([1,1],[comb(L,j)*2**(L-j) for j in range(L+1)]))
    qm=[1]
    for m in range(limit//2+1):
        ph=qm
        for h in range(limit-2*m+1):
            pl=ph
            for l in range(limit-2*m-h+1):
                N=l+h+2*m
                p=add(pl,base[h+2*m])
                assert is_unimodal(p),(l,h,m,p)
                K=(N+1)//2
                assert all(p[j]**2>p[j-1]*p[j+1] for j in range(1,min(K,len(p)-2)+1)),(l,h,m)
                assert all(p[j]>=p[j+1] for j in range(K,len(p)-1)),(l,h,m)
                count+=1
                pl=mul(pl,[2,1])
            ph=mul(ph,[3,2])
        qm=mul(qm,[5,5,1])
    return count


def rev_tail(m,t,kmax):
    c=2*t+3; d=t*t+3*t+1; u=t+1
    a=[1]
    for k in range(kmax):
        numerator=c*(m-k)*a[k]+(d*(2*m-k+1)*a[k-1] if k else 0)
        q,r=divmod(numerator,k+1)
        assert r==0
        a.append(q)
    return [(a[k-1] if k else 0)+comb(2*m,k)*u**k+(t*comb(2*m,k-1)*u**(k-1) if k else 0) for k in range(kmax+1)]


def runs(indices):
    result=[]
    for k in indices:
        if not result or result[-1][1]!=k-1: result.append([k,k])
        else: result[-1][1]=k
    return result


if __name__=='__main__':
    count=check_finite()
    assert count==97838
    print('finite triples:',count)
    for r in range(4):
        assert 2*(104+r)*4**25<5**25
    print('four threshold base inequalities PASS')
    examples=[(10**8,150,[]),(10**12,200,[[105,115]]),
              (10**20,300,[[182,199]]),(10**40,600,[[381,406]])]
    for m,kmax,expected in examples:
        a=rev_tail(m,1,kmax)
        bad=[k for k in range(1,kmax) if a[k]**2<a[k-1]*a[k+1]]
        actual=runs(bad)
        assert actual==expected,(m,actual)
        print('shift=1 m=',m,'strict LC failures by deficit:',actual)
