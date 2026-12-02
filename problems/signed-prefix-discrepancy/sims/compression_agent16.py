from fractions import Fraction as F
from random import Random

def constants(r):
    beta=r*(1+r)/(1-r-r*r)
    k=beta/r-1
    f1=(1+r)/(1-beta*r)
    f2=(1+r)**2/(1-beta*((1+r)**2-1))
    x=r*(1+r)**3
    c=x/(1-x)
    assert beta*f2==c and f2>=f1*f1 and f2>=(1+r)*f1
    return beta,k,c

def arithmetic():
    lo,hi=F(1952232828,10**10),F(1952232829,10**10)
    assert 3*lo*(1+lo)**3<1<3*hi*(1+hi)**3
    cases=0
    for r in [F(1,10),F(19,100),F(39,200),lo]:
        beta,k,c=constants(r)
        assert 2*c<1
        states=[(F(1),k*F(j,8)) for j in range(9)]
        for step in range(3):
            new=[]
            for T,L in states:
                for j in range(9):
                    a=r*(T+L)*F(j,8)
                    assert a<=c
                    cases+=1
                    T1=T+a
                    new.append((T1,L))
                    if step<2 and L<beta*T1:
                        for z in range(1,5):
                            new.append((T1,L+(k*T1-L)*F(z,4)))
            states=new if step<2 else []
    return cases

def replay(seed=161602, trials=40, n=1200):
    rng=Random(seed); checked=selected=0
    r=F(39,200); beta,k,c=constants(r); delta=eta=F(1,100000)
    assert 2*c*(1+(eta+delta)*(1+beta)/(1-eta*(1+beta)))<1
    for trial in range(trials):
        S=L=10**8; T=0; ds=[]; cap_ready=False
        for i in range(n):
            top=r.numerator*S//r.denominator
            if trial%4==0: a=max(1,top*rng.randrange(1,1001)//1000)
            elif trial%4==1: a=top if rng.randrange(3) else 1
            elif trial%4==2: a=max(1,top*rng.choice([1,100,999,1000])//1000)
            else: a=max(1,top*rng.randrange(1,11)//10)
            if L>=r*(S+a):
                if cap_ready:
                    assert L<=k*T and a<=beta*T
                    ds.append((a,T,L))
                T+=a
            else:
                L+=a; cap_ready=True
            S+=a
            assert L>=r*S
        if len(ds)<10: continue
        loads=[ds[0][1],0]; i=0
        seen=[False,False]
        while not all(seen):
            a,t,_=ds[i]; j=int(loads[1]<loads[0]);loads[j]+=a;seen[j]=True;i+=1
        R=0
        while i<len(ds):
            j=i; start=ds[i][1]; mass=0
            while j<len(ds) and mass<delta*start:
                mass+=ds[j][0];j+=1
            if mass>=delta*start and R<=eta*start and rng.randrange(3)==0:
                R+=mass; selected+=1
            else:
                for a,t,_ in ds[i:j]:
                    assert sum(loads)+R==t
                    assert a<=min(loads), (trial,i,a,min(loads))
                    loads[int(loads[1]<loads[0])]+=a;checked+=1
            i=j
    return checked,selected

if __name__=='__main__':
    print('compressed-state inequalities:',arithmetic())
    print('retained assignments, selected blocks:',replay())
