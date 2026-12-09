"""Literal finite corroboration of the all-t closed core count; not a premise."""
from itertools import combinations

def calc(v,t):
    n=t+3
    def dec(a,l,cap):
        return any(all(a[j]>a[j+1] for j in range(len(a)-1))
                   and all(x<cap for x in a) for a in combinations(a,l))
    A,B,C,D,E,F=[int(dec(v[g:t+j],t,max(v[t+j:])))
                 for g,j in [(0,0),(0,1),(0,2),(1,1),(1,2),(2,2)]]
    q=any(dec(v[:h],t+1,v[h]) for h in range(t+1,n))
    return (D,E,F,A*B,A*C,B*C,D*E),q

def enumeration(t):
    c=[0]*7; q=[0]*7; n=t+3; seen=set()
    # Enumerate all superwords of delta_t followed by a maximum.
    for rem in combinations(range(n),2):
        for rr in combinations(range(1,n+1),2):
            rest=[x for x in range(n,0,-1) if x not in rr]
            rest=rest[1:]+rest[:1]
            for a,b in (rr,rr[::-1]):
                p=iter(rest)
                v=tuple(a if j==rem[0] else b if j==rem[1] else next(p)
                        for j in range(n))
                if v in seen: continue
                seen.add(v); vals,flag=calc(v,t)
                for i,x in enumerate(vals):
                    c[i]+=x; q[i]+=x*flag
    D,E,F,AB,AC,BC,DE=c
    Dq,Eq,Fq,ABq,ACq,BCq,_=q
    assert D==AB==2*(t+1)*(t+3)
    assert E==BC and DE==F==(t+3)*(t+2) and AC==F+2
    assert Dq==ABq and Eq==BCq and ACq==Fq+1
    s=D+E+2*F-AB-AC-BC-DE-(Dq+Eq+Fq-ABq-ACq-BCq)
    assert s==-1
    print(t,c,q,s,flush=True)

if __name__=="__main__":
    for t in range(1,12): enumeration(t)
