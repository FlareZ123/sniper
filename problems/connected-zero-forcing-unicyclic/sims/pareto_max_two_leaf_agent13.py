def mul(p,q):
    r=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):r[i+j]+=a*b
    return r
def add(*ps):
    r=[0]*max(map(len,ps))
    for p in ps:
        for i,a in enumerate(p):r[i]+=a
    return r
def fork(c,a,b):
    return mul([1]+list(range(c-1,1,-1)),mul([1]*(a+1),[1]*(b+1))[:-1])
def split(c,a,b,d=1):
    e=c-d
    P=[1]+[max(d-m,0)+max(e-m,0) for m in range(1,c-1)]
    Q=[1]+[c-m for m in range(1,c-1)]
    R=[1]+[c-sum(max(m+2-r,0) for r in (d,e) if r>=2) for m in range(1,c-1)]
    return add(mul(mul([1]*a,[1]*b),P),[0]*a+mul([1]*b,Q),[0]*b+mul([1]*a,Q),[0]*(a+b)+R)
def dom(p,q):
    return all(a>=b for a,b in zip(p+[0]*max(0,len(q)-len(p)),q+[0]*max(0,len(p)-len(q))))
def allfront(n):
    cs=[]
    for c in range(3,n-1):
        a=(n-c)//2;b=n-c-a
        cs.extend([(f'F{c}',fork(c,a,b)),(f'S{c}',split(c,a,b))])
    return [(k,p) for k,p in cs if not any(dom(q,p) and q!=p for _,q in cs)]
def expected(n):
    if n<=11:
        return {5:['F3','S3'],6:['F4','S4'],7:['F5','S5'],8:['S5','F6','S6'],9:['F5','S5','F6','S6','F7','S7'],10:['F6','S6','F7','S7','F8','S8'],11:['F6','S6','F7','S7','F8','S8','F9','S9']}[n]
    return [f'{t}{c}' for c in range(3,n-1) for t,h in [('F',(n+6)//3),('S',(n+8)//3)] if c>=h]
if __name__=='__main__':
    for n in range(5,101):
        got=[k for k,p in allfront(n)]
        assert got==expected(n),(n,got,expected(n))
    print('all frontier n=5..100 PASS',flush=True)
    count=0
    for n in range(5,26):
        for c in range(3,n-1):
            a0=(n-c)//2;b0=n-c-a0
            F=fork(c,a0,b0);S=split(c,a0,b0)
            for a in range(1,n-c):
                for b in range(a,n-c-a+1):
                    p=fork(c,a,b);assert dom(F,p)
                    if n-c-a-b or b-a>=2:assert F!=p
                    count+=1
                    if a+b==n-c:
                        for d in range(1,c//2+1):
                            p=split(c,a,b,d);assert dom(S,p)
                            if d>1 or b-a>=2:assert S!=p
                            count+=1
    print('all',count,'two-leaf parameter types n=5..25 PASS',flush=True)
