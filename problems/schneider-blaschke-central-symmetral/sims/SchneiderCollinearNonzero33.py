"""Necessary finite-jet equations in the 1:3:5 branch b0 != 0.
Exact rational polynomial arithmetic. Run with Python 3 and SymPy.
This constructs equations, not an unsatisfiability certificate.
"""
from sympy.polys.rings import ring
from sympy import QQ

R,*vs=ring('a A c u b C X B0 B1 B2 B3',QQ)
a1,A1,c1,u,b0,C1,X=vs[:7]
Bs=list(vs[7:]); a=[R.one,a1]; A=[R.one,A1]
b=[b0,b0*u]; c=[R.one,c1]; e=[R.one,QQ(1,2)*R.one]

def mat(k,n,v,sgn):
    m=k+2*n; l=k//2
    return (m*(m-1)*v,(m-k*k)*v,(1-l*l-m)*v,
            sgn*k*(m-1)*v,sgn*l*m*v,-k*l*v)

def gauge(n):
    return (2*(n+1)*(2*n+1)*e[n+1],2*(n+1)*e[n+1],(1-2*n)*e[n])

M=None
quotient=False

def coeff(p,v,d):
    j=R.gens.index(v)
    return R.from_dict({m[:j]+(0,)+m[j+1:]:q for m,q in p.items() if m[j]==d})

def reduce(p):
    if M is None: return p
    g=coeff(M,b0,2); assert g.is_ground and g!=0
    while p and p.degree(b0)>=2:
        d=p.degree(b0); p=p-coeff(p,b0,d)*b0**(d-2)*M/g.const()
    return p

def mul(*args):
    p=R.one
    for q in args:
        p=p*q
        if quotient: p=reduce(p)
    return p

def raw(k,r,n,v,w,sign=1):
    if n<0: return R.zero
    result=R.zero
    for j in range(n+1):
        for i in range(n-j+1):
            h=n-i-j; V=mat(k,i,v[i],1); W=mat(r,j,w[j],sign)
            result+=mul((1-2*h)*e[h],mul(V[0],W[1])+mul(V[1],W[0])+2*mul(V[3],W[3]))
            if h>0:
                G=gauge(h-1)
                result+=mul(G[1],mul(V[0],W[2])+mul(V[2],W[0])+2*mul(V[4],W[4]))
                result+=mul(G[0],mul(V[1],W[2])+mul(V[2],W[1])-2*mul(V[5],W[5]))
    return reduce(result) if quotient else result

def det(n):
    return sum((gauge(i)[0]*gauge(j)[1]*gauge(n-i-j)[2]
                for i in range(n+1) for j in range(n+1-i)),R.zero)

def linear(p,v):
    q=p.compose(v,R.zero); d=(p-q).exquo(v)
    assert d.is_ground and d!=0,(str(v),str(d))
    return -q/d.const()

def append_solve(arr,fn):
    arr.append(X); arr[-1]=linear(fn(),X); assert fn()==0

def degree(p): return max(map(sum,p)) if p else -1
def primitive(p): return R.from_dict(p.clear_denoms()[1].primitive()[1])

P=[]; z=None
for n in range(2,7):
    if n>=3:
        j=n-1
        append_solve(A,lambda:raw(2,2,j,A,A)+2*raw(6,2,j-2,Bs,a,-1))
    append_solve(e,lambda:raw(2,2,n-1,a,A,-1)+raw(6,6,n-5,b,Bs,-1)+16*det(n-1))
    append_solve(a,lambda:raw(2,2,n,a,a)+2*raw(6,2,n-2,b,A,-1)
                 +(2*z*raw(10,6,n-6,c,Bs,-1) if z is not None else R.zero))
    append_solve(c,lambda:raw(10,10,n,c,c))
    append_solve(b,lambda:raw(6,10,n,b,c))
    if n==2:
        z=linear(raw(2,6,n,a,b)+X*raw(10,2,0,c,A,-1),X)
    else:
        j=n-3; v=Bs[j]
        expr=(raw(2,6,n,a,b)+z*raw(10,2,n-2,c,A,-1)).exquo(b0)
        val=linear(expr,v); Bs[j]=val
        for arr in (a,A,b,c,e):
            for i in range(len(arr)): arr[i]=arr[i].compose(v,val)
        print('B',j,degree(val),len(val),flush=True)
    p=(raw(6,6,n,b,b)+2*z*raw(2,10,n,a,c)).exquo(b0)
    p=primitive(reduce(p)); P.append(p)
    if n==2: M=p
    assert all(all(m[j]==0 for j in range(5,len(m))) for m in p)
    print('P',n,degree(p),len(p),flush=True)
assert [degree(p) for p in P]==[4,5,7,9,11]
assert [len(p) for p in P]==[46,116,328,711,1371]
assert all(p.degree(b0)<=1 for p in P[1:])
assert coeff(M,b0,2).is_ground and coeff(M,b0,2)!=0

# Conjugate upper-mode self and mixed equations, modulo P[0].
quotient=True
for arr in (a,A,b,c,e,Bs):
    for i in range(len(arr)): arr[i]=reduce(arr[i])
C=[R.one,C1]
for n in (2,3): append_solve(C,lambda:raw(10,10,n,C,C))
Q=[primitive(raw(6,10,n,Bs,C)) for n in (2,3)]
Z=linear(raw(2,6,2,A,Bs)+X*raw(10,2,0,C,a,-1),X)
assert Z.degree(C1)==0
Q += [primitive(reduce(raw(6,6,n,Bs,Bs)+2*mul(Z,raw(2,10,n,A,C)))) for n in (2,3)]
Q += [primitive(reduce(raw(2,6,3,A,Bs)+mul(Z,raw(10,2,1,C,a,-1))))]
for j,q in enumerate(Q): print('Q',j,degree(q),len(q),q.degree(C1),flush=True)
assert [degree(q) for q in Q]==[7,9,10,12,9]
assert [len(q) for q in Q]==[419,1039,1774,3684,904]
assert [q.degree(C1) for q in Q]==[2,3,2,3,1]
assert all(all(m[j]==0 for j in range(6,len(m))) for q in Q for m in q)
# The coefficient of C1 in the last equation is a nonzero constant times Z.
l=coeff(Q[-1],C1,1); ratio=l.LC/Z.LC
assert ratio!=0 and l==ratio*Z
print('Exact reduction checks passed; C coefficient / Z =',ratio,flush=True)

if __name__=='__main__':
    import sys,json
    if len(sys.argv)>1:
        with open(sys.argv[1],'w') as f:
            json.dump({'variables':['a','A','c','u','b','C'],
                       'P':[str(p.as_expr()) for p in P],
                       'Q':[str(q.as_expr()) for q in Q],
                       'B':[str(q.as_expr()) for q in Bs],
                       'z':str(z.as_expr()),'Z':str(Z.as_expr())},f)
