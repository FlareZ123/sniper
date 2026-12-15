from fractions import Fraction as Q

def threshold_and_tuple(m,a):
    if m==2:
        K=a*a*(2-a)/(1+a)
    elif m%2:
        K=(m-1)*a/2
    else:
        K=(m-1)*a/2-a*(1-m*a)*(1-(m-2)*a)/2
    x=a*K/(1-a+a*K)
    A=a*(1-x)
    if m==2:
        w=(1-a)*x/a; h=(1-a)**2*(1-x); v=a*(1-a)*(1-x); z=A-w
        arr=[x,w,z,v,h]
    elif m%2:
        y=A/2; z=(1-x)/2-(m-1)*y
        arr=[x]+[y]*(m-1)+[z]+[y]*(m-1)+[z]
    else:
        c=m-2; y=A/2; w=(1-x)*(K-c*a/2); z=A-w
        R=(1-x)*(1-m*a/2); v=a*R; h=R-(m-1)*v
        arr=[x]+[y]*c+[w,z]+[v]*(m-1)+[h]
    return x,arr

def exact():
    checked=0; windows=0
    for m in range(2,101):
        for e in [Q(1,100),Q(1,4),Q(1,2),Q(m-1,m),1-Q(1,2*m),1-Q(1,100*m),Q(9999,10000)]:
            a=e/m; x,z=threshold_and_tuple(m,a); n=2*m+1
            assert len(z)==n and sum(z)==1 and min(z)==x>0,(m,e)
            for w in [1,2]:
                for s in range(n-m*w+1):
                    sums=[sum(z[s+k*w:s+(k+1)*w]) for k in range(m)]
                    assert min(sums)>=a*sum(sums),(m,e,w,s)
                    windows+=1
            checked+=1
    print('EXACT PASS',checked,'tuples',windows,'groupings')

def lp():
    import numpy as np
    from scipy.optimize import linprog
    checked=0
    for m in range(2,25):
        n=2*m+1
        for e in [Q(1,4),Q(m-1,m),1-Q(1,2*m),1-Q(1,10*m)]:
            a=e/m; x,_=threshold_and_tuple(m,a); A=[]
            for w in [1,2]:
                for s in range(n-m*w+1):
                    for k in range(m):
                        row=np.zeros(n); row[s:s+m*w]=float(a); row[s+k*w:s+(k+1)*w]-=1; A.append(row)
            vals=[]
            for i in range(m+1):
                cost=np.eye(n)[i];res=linprog(cost,A_ub=A,b_ub=np.zeros(len(A)),A_eq=np.ones((1,n)),b_eq=[1],bounds=(0,None),method='highs')
                assert res.success and res.fun>=float(x)-1e-8,(m,e,i,res.fun,x)
                vals.append(res.fun);checked+=1
            assert abs(vals[0]-float(x))<1e-8,(m,e,vals[0],x)
    print('LP PASS',checked,'coordinate optimizations')
if __name__=='__main__':
    exact();lp()
