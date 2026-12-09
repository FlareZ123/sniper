from itertools import product

def need(ok,msg):
    if not ok:
        raise AssertionError(msg)

def mul(p,q,limit):
    out=[0]*(limit+1)
    for i,a in enumerate(p[:limit+1]):
        if a:
            for j,b in enumerate(q[:limit-i+1]):
                out[i+j]+=a*b
    return out

def power_rows(f,n):
    rows=[[1]+[0]*n]
    for _ in range(n):
        rows.append(mul(rows[-1],f,n))
    return rows

def path_counts(n,r,l,h,rows=None):
    if n==0:return [1]
    if rows is None:rows=power_rows([0]+[1]*r,n)
    boundary=mul([1]*(l+1),[1]*(h+1),n-1)
    return [0]+[sum(a*rows[k-1][n-1-j] for j,a in enumerate(boundary)) for k in range(1,n+1)]

def cycle_counts(n,r,rows=None):
    if n==0:return [1]
    if rows is None:rows=power_rows([0]+[1]*r,n)
    out=[0]
    for k in range(1,n+1):
        a=n*rows[k][n]
        need(a%k==0,(n,r,k,a))
        out.append(a//k)
    return out

def ulc(d):
    n=len(d)-1
    return all(k*(n-k)*d[k]**2>=(k+1)*(n-k+1)*d[k-1]*d[k+1] for k in range(1,n))

def brute(n,l,cycle):
    if n==0:return [1]
    ngh=[]
    for v in range(n):
        ngh.append(sum(1<<j for j in range(n) if (min(abs(v-j),n-abs(v-j)) if cycle else abs(v-j))<=l))
    d=[0]*(n+1)
    for s in range(1<<n):
        if all(s&b for b in ngh):d[s.bit_count()]+=1
    return d

def check():
    count=0
    for n in range(13):
        for l in range(1,max(2,n+1)):
            r=2*l+1
            for cyc in [False,True]:
                a=cycle_counts(n,r) if cyc else path_counts(n,r,l,l)
                need(a==brute(n,l,cyc),(n,l,cyc,a))
                need(ulc(a),(n,l,cyc))
                count+=1
    print('independent graph subset checks',count)
    count=0
    for r in range(1,13):
        rows=power_rows([0]+[1]*r,60)
        for n in range(1,61):
            d=cycle_counts(n,r,rows);need(ulc(d),(n,r,'cycle'));count+=1
            for l,h in product(range(r),repeat=2):
                d=path_counts(n,r,l,h,rows)
                need(ulc(d),(n,r,l,h));count+=1
    print('bounded-gap exact ULC checks',count)
    count=0
    for r in range(1,101):
        f=[0]+[1]*r;a=[0,0]+list(range(1,r))
        for h in range(r):
            b=[0]+list(range(1,h+1));g=[1]*(h+1)
            L=mul(g,a,r+h);R=mul(f,b,r+h)
            need(all(x>=y for x,y in zip(L,R)),(r,h))
            count+=1
    print('endpoint coefficient domination checks',count)
if __name__=='__main__':check()
