"""Exact rational replay of the minimum-b signed-tail theorem."""
from fractions import Fraction as F
from math import comb
from functools import lru_cache

@lru_cache(None)
def g(r,k):
    if k<0:return 0
    if r==0:return 3**k
    return sum(comb(v+r-1,r-1)*3**(k-v) for v in range(k+1))

def cost(i,j,k):
    return g(j-i,k) if i<j else 2**(i-j)*g(0,k-i+j)

def cap(i,t,m):
    if i==1:return min(m,t+1)
    return sum(comb(k+i-2,i-2)*min(m,t-k+1) for k in range(t+1))

@lru_cache(None)
def bmatrix(d,beta):
    def canon(S):
        T=[];best=d+1
        for a,b in sorted(S,key=lambda t:(-t[1],t[0])):
            if a<best:T.append((a,b));best=a
        return tuple(T)
    def transition(S,l):
        T=set()
        for a,b in S:
            if l==0:
                if a<d:T.add((a+1,b))
            else:T.add((a,min(beta,b+1)))
        if any(b==beta for a,b in T):T.add((0,0))
        return canon(T)
    states=[((0,0),)];ids={states[0]:0};T=[]
    for s in states:
        row=[]
        for l in range(2):
            t=transition(s,l)
            if not t:row.append(-1);continue
            if t not in ids:ids[t]=len(states);states.append(t)
            row.append(ids[t])
        T.append(row)
    rows=[]
    for i in range(len(states)):
        row=[];j=i;k=0
        while j>=0:
            if T[j][1]>=0:row.append((k,T[j][1]))
            j=T[j][0];k+=1
            assert k<=2*d+2
        rows.append(row)
    todo=[0];reach={0}
    for i in todo:
        for _,j in rows[i]:
            if j not in reach:reach.add(j);todo.append(j)
    ids={i:j for j,i in enumerate(todo)}
    return [[(k,ids[j]) for k,j in rows[i]] for i in todo]

@lru_cache(None)
def pressure(d,beta,x):
    rows=bmatrix(d,beta)
    M=[[(x**k,j) for k,j in row] for row in rows]
    q=[F(1)]*len(M)
    def prod(q):return [sum(a*q[j] for a,j in row) for row in M]
    for _ in range(30):
        z=prod(q);q=[F(round(10000000*v/z[-1])) for v in z]
    z=prod(q)
    y=F(int(min(v/w for v,w in zip(q,z))*1000000),1000000)
    assert y>0 and all(v>0 and y*w<=v for v,w in zip(q,z))
    return y

# (d,beta): (state count, pressure at x=2/3, cutoffs for j=1..d)
HIGH={(5,2):(28,F(88233,250000),[2,3,3,4,5]),
      (6,3):(114,F(89747,250000),[3,3,3,3,4,5]),
      (7,3):(158,F(34921,100000),[3,3,3,4,5,5,6])}
# For each low case (j,S,m), ordinary dual parameter x as hundredths,
# None means use literal caps, '2/3' uses that exact fraction.
LOW={(5,2):{(2,2,2):None,(2,2,3):None,(3,2,2):None,(3,2,3):None,
             (4,2,2):None,(4,2,3):47,(4,3,2):65,(4,3,3):69,
             (5,2,2):69,(5,2,3):78,(5,3,2):72,(5,3,3):75,(5,3,4):78,
             (5,4,2):64,(5,4,3):66,(5,4,4):'2/3',(5,4,5):68},
     (6,3):{(5,3,3):None,(5,3,4):None,(6,3,3):33,(6,3,4):44,
             (6,4,3):61,(6,4,4):62,(6,4,5):64},
     (7,3):{(4,3,3):None,(4,3,4):None,(5,3,3):None,(5,3,4):None,
             (5,4,3):59,(5,4,4):62,(5,4,5):65,(6,3,3):33,(6,3,4):44,
             (6,4,3):71,(7,3,3):69,(7,3,4):72,(7,4,3):75,(7,4,4):75,
             (7,4,5):76,(7,5,3):'2/3',(7,5,4):68,(7,5,5):68,(7,5,6):68}}
# x, p, q, lambda (pair constraint cap is binomial for q)
EXTRA={(5,2,4,3,4):(F(71,100),(4,2),(4,3),F(3,50)),
       (7,3,6,4,4):(F(71,100),(6,3),(6,4),F(7,100)),
       (7,3,6,4,5):(F(18,25),(5,3),(6,3),F(7,25))}

def check_case(d,beta,j,S,m):
    B=g(j,S)-g(j,S-m)
    items=[(cost(i,j,S-t),i,t,cap(i,t,m))
           for i in range(1,d+1) for t in range(beta,S+1) if cost(i,j,S-t)]
    key=(d,beta,j,S,m);v=F(0);special=key in EXTRA
    if special:
        x,p,q,lam=EXTRA[key]
        assert p!=q and p[0]<=q[0] and p[1]<=q[1] and lam>=0
        v=lam*comb(sum(q),q[0])
        items=[(a-lam*((i,t) in (p,q)),i,t,u) for a,i,t,u in items]
    else:
        xx=LOW[d,beta][j,S,m]
        if xx is None:
            assert sum(a*u for a,i,t,u in items)<=B
            return
        x=F(xx) if isinstance(xx,str) else F(xx,100)
    y=pressure(d,beta,x)
    K=1-(y**m if m<=S else 0)
    opts=[(F(a,x**i*y**t),a,x**i*y**t,u) for a,i,t,u in items if a>0]
    for _,a,w,u in sorted(opts,reverse=True):
        take=min(F(u),K/w);v+=a*take;K-=w*take
        if K<=0:break
    assert v<B+1,(key,v,B)
    if special:print('pair',key,'upper',v,'<',B+1)

def main():
    n=0
    for (d,beta),(states,y,cutoffs) in HIGH.items():
        assert len(bmatrix(d,beta))==states
        assert pressure(d,beta,F(2,3))==y and y>F(1,3)
        seen=set()
        for j,S0 in enumerate(cutoffs,1):
            assert S0>=beta
            assert g(j,S0)*2**j*(3*y)**beta>3**(S0+j)
            for S in range(beta,S0):
                for m in range(beta,S+2):
                    check_case(d,beta,j,S,m);seen.add((j,S,m));n+=1
        assert seen==set(LOW[d,beta])|{k[2:] for k in EXTRA if k[:2]==(d,beta)}
        print('PASS',d,beta,len(seen),cutoffs,flush=True)
    assert n==46
    print('PASS all 46 finite cases')

if __name__=='__main__':main()
