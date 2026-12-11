import sympy as sp
from itertools import product
z,x,y=sp.symbols('z x y')

def Q_col(k,a=x,b=y):
    q,s=a*b,a+b
    M=sp.Matrix(k,k,lambda i,j:z**(j+1) if i+j+2>k else 0)
    u=sp.Matrix(1,k,lambda i,j:z**(j+1)); v=sp.ones(k,1); I=sp.eye(k)
    A=I-q*M*M
    D=A.det(); B=z*(s*D+q*(u*A.adjugate()*(2*I+s*M)*v)[0])
    return sp.expand((1-z)*D-z**k*B)

def Q_snort(k,a=x,b=y):
    U=sum(z**i for i in range(1,k+1));D=(1-a*U)*(1-b*U)
    B=z*(a+b-2*a*b*U)
    return sp.expand((1-z)*D-z**k*B)

def cooldown(k,kind,a=x,b=y):
    states=[(r,s) for r in range(k+1) for s in range(k+1) if r!=s or r==s==0]
    if kind=='snort': states=[(0,0)]+[(r,0) for r in range(1,k+1)]+[(0,s) for s in range(1,k+1)]
    if kind=='cis': states=list(range(k+1))
    idx={s:i for i,s in enumerate(states)};T=sp.zeros(len(states))
    for i,state in enumerate(states):
        if kind=='cis':
            T[i,idx[max(state-1,0)]]+=1
            if state==0:T[i,idx[k]]+=a+b
            continue
        r,s=state;p,q=max(0,r-1),max(0,s-1)
        T[i,idx[(p,q)]]+=1
        if kind=='col':
            if r==0:T[i,idx[(k,q)]]+=a
            if s==0:T[i,idx[(p,k)]]+=b
        else:
            if s==0:T[i,idx[(k,0)]]+=a
            if r==0:T[i,idx[(0,k)]]+=b
    return T

def brute(n,k,kind):
    if n==0:return sp.Integer(1)
    d={}
    for w in product(range(3),repeat=n):
        legal=True
        for i in range(n):
            for j in range(i+1,n):
                if min(j-i,n-(j-i))>k or w[i]==0 or w[j]==0:continue
                if kind=='cis' or (kind=='col' and w[i]==w[j]) or (kind=='snort' and w[i]!=w[j]):legal=False;break
            if not legal:break
        if legal:
            key=(w.count(1),w.count(2));d[key]=d.get(key,0)+1
    return sum(c*x**a*y**b for (a,b),c in d.items())

def coeffs(Q,N):
    P=sp.Poly(Q,z);out=[sp.Integer(1)]
    for n in range(1,N+1):
        out.append(sp.expand(-n*P.nth(n)-sum(P.nth(j)*out[n-j] for j in range(1,min(n-1,P.degree())+1))))
    return out

def run():
    for k in range(1,5):
        for kind in ['col','snort','cis']:
            Q=Q_col(k) if kind=='col' else Q_snort(k) if kind=='snort' else 1-z-(x+y)*z**(k+1)
            T=cooldown(k,kind)
            assert sp.expand(z**T.rows*T.charpoly().as_expr().subs(T.charpoly().gen,1/z)-Q)==0
            out=coeffs(Q,8)
            for n in range(1,9):
                c=n*(x+y)+(n*(n-1)*x*y if kind=='col' else 0) if n<=k and kind!='snort' else 0
                assert sp.expand(out[n]+c-brute(n,k,kind))==0,(k,kind,n)
            print('PASS',k,kind,'degree',sp.degree(Q,z),'Q=',Q if k<=2 else '',flush=True)
if __name__=='__main__':run()
