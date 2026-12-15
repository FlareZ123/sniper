from fractions import Fraction as F
from functools import lru_cache

@lru_cache(None)
def h(d,p,r,j):
    z,t=1-2*p,1-p;k=d-r-2*j
    assert k>=0
    return (z if r else t)*z**j*t**k*(1+(2*j+r)*p/z+k*p/t)

@lru_cache(None)
def H(d,p,r):
    return max(h(d,p,r,j) for j in range((d-r)//2+1))

@lru_cache(None)
def excess(d,j,p):
    # Each complete matched edge in an unmatched vertex's neighborhood
    # allows an additional disjoint adjacent-pair repair.
    return h(d,p,0,j)-H(d,p,1)-3*j*p*(1-2*p)**(d-1)

def pair(i,j,e,k,p):
    # Success probability lower envelope over possible common-neighbor counts.
    z,t=1-2*p,1-p
    ans=[]
    for c in range(1,min(i-2*j,e-2*k)+1):
        a,b=i-c-2*j,e-c-2*k
        A=z**j*t**a;B=z**k*t**b
        A1=A*(2*j*p/z+a*p/t);B1=B*(2*k*p/z+b*p/t)
        ans.append(t*t*(t**c*A1*B1+(c*p*t**(c-1)*A*B if c>=2 else 0)))
    return min(ans)

def verify(q,p,cap,D=45,den=10**12):
    N=4*(q-3);K=N-2*q
    assert K>=0 and 0<p<F(1,2)
    assert all(4<=d<=D and type(c)==int and c>=0 for d,c in cap.items())
    # Only types with positive excess need participate in the nested repairs.
    types={d:[j for j in range(d//2+1) if excess(d,j,p)>0]
           for d in range(4,D+1)}
    # Nonincreasing weights W_d. Clip proposed suffix sums to the exact
    # minimum probability/weight ratio for all eligible pairs up to d.
    W={};eligible=[];ceiling=F(1)
    for d in range(4,D+1):
        new=[(d,j) for j in types[d] if d-2*j>0]
        for i,j in new:
            for e,k in eligible+new:
                ceiling=min(ceiling,pair(i,j,e,k,p)/(i-2*j+e-2*k))
        eligible.extend(new)
        W[d]=min(F(sum(cap.get(i,0) for i in range(d,D+1)),den),ceiling)
    assert all(W[d]>=W[d+1]>=0 for d in range(4,D))
    # Directly check the pair inequality, independent of the clipping logic.
    for a,(i,j) in enumerate(eligible):
        for e,k in eligible[a:]:
            assert (i-2*j+e-2*k)*W[max(i,e)]<=pair(i,j,e,k,p)
    # For each degree take the largest nonnegative residual among its types.
    residual=[max([F(0)]+[excess(d,j,p)-(d+1)*W[d] for j in types[d]])
              for d in range(4,D+1)]
    # At most M vertices of each degree, at most K M unmatched in total.
    repair_excess=sum(W.values())+sum(sorted(residual,reverse=True)[:K])
    base=N*p+sum(H(d,p,1) for d in range(4,4+N))
    tail=K*H(D+1,p,0)
    bound=base+tail+repair_excess
    assert bound<q,(q,float(bound))
    print(f'q={q}, p={p}, D={D}, eligible types={len(eligible)}, '
          f'bound={float(bound):.12f}, strict margin={float(q-bound):.12f}')
    return bound

if __name__=='__main__':
    certificates=[
        (8,F(7,25),4,[1153851173,1097297412,914740708,718806407,625991777,428687167,258495903,152852629,153313491,53480355]),
        (9,F(53,200),4,[607655532,953029281,815127045,657175438,513046264,512093984,322520365,199081716,120998650,72643073,52661838,51325048]),
        (10,F(123,500),5,[762894986,674995540,561558376,452102628,356810645,332616263,270251044,173202126,109605173,68651235,42636429,26291701,16114667,24800627]),
        (11,F(7,30),5,[642671629,582185364,494532577,406094424,326786976,259503581,224009765,215702399,141301362,91596270,58864019,37555209,23812793,15019099,9429129,15525924]),
        (12,F(2,9),5,[468969179,506616730,438105639,365909153,299380216,241707717,193356668,158299787,174095430,116267295,76965084,50573247,33023490,21447799,13864611,8925831,5725494,3660781,6370322]),
    ]
    for q,p,start,values in certificates:
        verify(q,p,{start+i:c for i,c in enumerate(values)})
