"""Exact arithmetic only: fixed-maximal-conductor rank budgets (Agent15)."""
def phi(x,p): return x-x//p
def alloc(r): return ((1,r,r),(r,1,r),(r-1,r-1,1))
def fixed(p,E,q,F,r,H,K):
    h,k=phi(H,p),phi(K,q)
    pay=min((h-1)*k,(h-1)*(q-1)+(p-2)*k)
    assert pay>=max((h-1)*(q-1),(p-2)*k)
    return min(u*(E-H)+v*(F-1)+c+pay for u,v,c in alloc(r))
def branches(p,a,q,b,r):
    E,F=p**a,q**b
    A,B=phi(E,p),phi(F,q)
    U=[p**i for i in range(1,a)]
    V=[q**j for j in range(1,b)]
    def simultaneous(H,K):
        h,k=phi(H,p),phi(K,q)
        pay=min(h*k-1,h*(q-1)+k*(p-1)-2)
        return min(u*(E-H)+v*(F-K)+c+pay for u,v,c in alloc(r))
    return (min(r*E+F-1,E+r*F-1),
            min(fixed(p,E,q,F,r,H,F) for H in U),
            min(fixed(q,F,p,E,r,K,E) for K in V),
            min(max(fixed(p,E,q,F,r,H,K),fixed(q,F,p,E,r,K,H),
                    simultaneous(H,K)) for H in U for K in V),
            min(A*B,A*(q-1)+B*(p-1)+(r-1)*min(A,B)))
def old_directed(p,E,q,F,r):
    M,t=E//p**2,q-1
    def D(u): return max(0,u*p-t*(p-1)+t-u,(u*p-t*(p-1))*M+t-u)
    L=min(E+r*F-1,r*E+F-1-D(r),(r-1)*(E+F-2)+1-D(r-1))
    return L,min(L,phi(E,p)*t)
def old_bounds(p,a,q,b,r):
    E,F=p**a,q**b
    A,B=phi(E,p),phi(F,q)
    LE,DE=old_directed(p,E,q,F,r)
    LF,DF=old_directed(q,F,p,E,r)
    J=min(LE,LF,A*B,A*(q-1)+B*(p-1))
    def director(p,E,q,F,r):
        l=min(q,r)-1
        base=min(p*r+F-1,p*F+r-1,r*F+p-1)
        return max(min(E+F*r-1,base+(phi(E,p)-(p-1))*l),
                   min(E+F*r-1,phi(E,p)*l))
    return DE,DF,J,director(p,E,q,F,r),director(q,F,p,E,r)
if __name__=="__main__":
    v=branches(3,2,5,2,7)
    print("1575 branches",v,"old",old_bounds(3,2,5,2,7))
    assert min(v)==87 and max(old_bounds(3,2,5,2,7))==75
    count=0
    for b in range(4,51):
        F=5**b
        E,a=1,0
        while 3*(3*E)<=F: E*=3; a+=1
        assert E>=81 and 3*E<=F<9*E
        T=7*E+F-1
        assert min(branches(3,a,5,b,7))==T
        assert max(old_bounds(3,a,5,b,7))<T
        count+=1
    print("PASS",count,"exact integer family comparisons")
