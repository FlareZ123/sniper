#!/usr/bin/env python3
"""Independent exact finite diagnostics of the two-axis switching classification.
F4 is the unique subfield of F16, with F16 represented mod X^4+X+1.
F3 is the prime subfield of F9, represented mod X^2+1.
No external packages. The all-dimensional theorem is analytic/Lean-supported,
not inferred from these finite checks.
"""
from itertools import product

def mul4(a,b):
    z=0
    while b:
        if b&1: z^=a
        b>>=1; a<<=1
        if a&16: a^=19
    return z

def add3(a,b): return ((a%3+b%3)%3)+3*((a//3+b//3)%3)
def mul3(a,b): return ((a%3*(b%3)-a//3*(b//3))%3)+3*((a%3*(b//3)+a//3*(b%3))%3)

def check(add,mul,F,E):
    q=len(F); nonzero=F[1:]; one=F[1]
    neg=lambda x: next(y for y in E if add(x,y)==0)
    inv=lambda x: next(y for y in E if mul(x,y)==one)
    div=lambda x,y: mul(x,inv(y))
    axis=lambda x:frozenset(mul(s,x) for s in nonzero)
    U=axis(one); axes=set(axis(x) for x in E if x)
    cases=bad=lines=0
    for alpha,D,mask in product([x for x in E if x not in F], axes-{U},range(1,(1<<q)-1)):
        Ts={t:add(one,mul(t,alpha)) for t in F}
        cols={t:(D if mask>>i&1 else U) for i,t in enumerate(F)}
        H={t:{mul(Ts[t],x) for x in cols[t]} for t in F}
        actual=sum(all(add(x,mul(t,d)) in H[t] for t in F)
                   for x,y in product(H[0],H[one]) for d in [add(y,neg(x))])
        # Normalize the smaller exceptional slice to zero in F3, or two U slices
        # to 0 and 1 for the balanced F4 case. Axes may be relabelled.
        Uts=[t for t in F if cols[t]==U]; Dts=[t for t in F if cols[t]==D]
        if q==3:
            if len(Uts)==1: Uts,Dts=Dts,Uts; UU,DD=D,U
            else: UU,DD=U,D
            t0=Dts[0]; c=add(Uts[0],neg(t0)); beta=div(mul(c,alpha),Ts[t0])
            predicted=q-1 if DD==frozenset(mul(beta,x) for x in UU) else 0
        elif max(len(Uts),len(Dts))==3: predicted=0
        else:
            t0,t1=Uts;c=add(t1,neg(t0));beta=div(mul(c,alpha),Ts[t0]);a,b=F[2:]
            # Four monic quadratics, paired with k and rho.
            predictions=[]
            for k,rho,B,C in [(a,a,b,one),(a,b,one,b),(b,a,a,one),(b,b,one,a)]:
                if add(add(mul(beta,beta),mul(B,beta)),C)==0:
                    z=div(add(one,mul(add(add(one,k),mul(k,beta)),a)),add(one,mul(a,beta)))
                    predictions.append((k,rho,axis(z)))
            assert len(predictions)<=1
            predicted=q-1 if predictions and predictions[0][2]==D else 0
        assert actual==predicted,(q,alpha,D,mask,actual,predicted)
        cases+=1;bad+=bool(actual);lines+=actual
    print(f'F{q}: {cases} nonconstant two-axis schedules, {bad} reducible, {lines} full singleton lines; PASS')

if __name__=='__main__':
    check(add3,mul3,[0,1,2],list(range(9)))
    check(lambda a,b:a^b,mul4,[0,1,6,7],list(range(16)))
