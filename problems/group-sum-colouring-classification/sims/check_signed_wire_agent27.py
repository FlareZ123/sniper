#!/usr/bin/env python3
"""Independent exact diagnostics for signed-wire detector; no dependencies."""
from itertools import product
from collections import Counter
from fractions import Fraction


class Group:
    def __init__(self, moduli):
        el = list(product(*(range(n) for n in moduli)))
        ix = {x:i for i,x in enumerate(el)}
        self.h = len(el)
        self.nz = range(1,self.h)
        self.add = [[ix[tuple((a+b)%n for a,b,n in zip(x,y,moduli))]
                     for y in el] for x in el]
        self.neg = [ix[tuple(-a%n for a,n in zip(x,moduli))] for x in el]
        self.ord = [next(k for k in range(1,self.h+1)
                         if all(k*a%n == 0 for a,n in zip(x,moduli))) for x in el]


def kernels(g):
    nz, add, neg, h = g.nz, g.add, g.neg, g.h
    Q,R = h-1,h-2
    checks = 0
    # Literal comparisons at the two ends of a pendant path.
    for a,q in product(nz,range(h)):
        U=add[a][q]
        leaf=int(U!=a)
        path=sum(U!=add[a][b] and add[a][b]!=b for b in nz)
        assert Fraction(path-R*leaf,Q)==(q==0)
        checks+=1
    # Conditional ordinary path kernels, with independent endpoint cavities.
    for a,b,q,r in product(nz,nz,range(h),range(h)):
        U,V=add[a][q],add[b][r]
        e=int(a==b and U!=V)
        p3=sum(U!=add[a][c] and add[a][c]!=add[c][b]
               and add[c][b]!=V for c in nz)
        p5=sum(U!=add[a][c] and add[a][c]!=add[c][d]
               and add[c][d]!=add[d][f] and add[d][f]!=add[f][b]
               and add[f][b]!=V for c,d,f in product(nz,repeat=3))
        B=sum(U!=add[a][c] and add[a][c]!=c for c in nz)*sum(
              V!=add[b][c] and add[b][c]!=c for c in nz)
        assert p5+(Q-2)*p3-R*e-(Q-2)*B==Q*(a==b and q==r==0)
        checks+=1
    # Literal tested path: enumerate zero-test-feasible internal path labels
    # once, and all nonzero internal vertex weights as a color walk.
    for a,b in product(nz,repeat=2):
        n3=sum(add[a][c]==add[c][b]==0 for c in nz)
        n5=sum(add[a][c]==add[c][d]==add[d][f]==add[f][b]==0
               for c,d,f in product(nz,repeat=3))
        for U,V in product(range(h),repeat=2):
            t3=n3*sum(U!=c and c!=d and d!=V for c,d in product(nz,repeat=2))
            # Independently compute nonzero-weight walks with transfer DP.
            dp=[int(U!=c) for c in nz]
            for _ in range(3):
                dp=[sum(dp[j] for j in range(Q) if i!=j) for i in range(Q)]
            t5=n5*sum(dp[i] for i,c in enumerate(nz) if c!=V)
            e=int(a==b and U!=V)
            zt=Fraction((R*R+1)*t3-t5-R*R*e,Q*R)
            assert zt==(a==b and U==V==0)
            B=Fraction(t5-t3,(Q-2)*R)
            N=sum(a==b and add[a][c]==add[b][c]==0 and U!=0 and V!=0 for c in nz)
            assert B/(Q*R)-zt/R+Fraction(N,Q)==(a==b)
            # Direct composition of cavity-zero and pendant tester.
            S=sum(U==a and add[b][c]==0 and add[a][b]==0 for c in nz)
            L=int(U==0 and add[a][b]==0)
            assert S==(b==neg[a] and U==a)
            assert L==(b==neg[a] and U==0)
            assert sum(U==a and add[b][c]==0 and add[a][b]==0
                       and add[add[a][b]][c]!=V for c in nz)==S*(V!=a)
            assert L*(V!=add[a][b])==L*(V!=0)
            checks+=1
    star=sum(add[a][b]!=0 and add[a][c]!=0 and add[b][c]!=0
             for a,b,c in product(nz,repeat=3))
    assert star==Q**3-3*Q**2+3*Q-sum(g.ord[x]==2 for x in nz)
    return checks


def circuit(P):
    # Wires are (source, target, type, cost, positive signal coefficient).
    steps=[]; c=1
    for bit in bin(P)[3:]:
        steps.append((c,c,2*c)); c*=2
        if bit=='1': steps.append((c,1,c+1)); c+=1
    assert c==P and P>2
    m=P.bit_length()-1; w=P.bit_count()-1; eps=P%2; ell=len(steps)
    gates=['source']+['addition']*(ell-1)+['final']
    uses={}
    for j,(a,b,_) in enumerate(steps,1):
        for x in (a,b): uses.setdefault(x,[]).append(j)
    producers={1:0,**{v:j for j,(_,_,v) in enumerate(steps,1)}}
    wires=[]
    def connect(u,v,c):
        if gates[u]=='source': cost,typ=0,'edge'
        elif gates[u]=='copy': cost,typ=7+14*(gates[v]=='copy'),'S'
        else: cost,typ=13+14*(gates[v]=='addition'),'L'
        wires.append((u,v,typ,cost,c))
    def route(u,targets,c):
        if len(targets)==1: connect(u,targets[0],c); return
        k=len(gates);gates.append('copy');connect(u,k,c)
        route(k,targets[:1],c);route(k,targets[1:],c)
    for c,targets in uses.items(): route(producers[c],targets,c)
    assert len(gates)==2*ell+1
    assert Counter(gates)['copy']==ell
    assert sum(t=='S' for _,_,t,_,_ in wires)==2*ell
    assert sum(t=='L' for _,_,t,_,_ in wires)==ell-1
    assert sum(t=='S' and k==21 for _,_,t,k,_ in wires)==w
    assert sum(t=='L' and k==27 for _,_,t,k,_ in wires)==w-eps
    deg=Counter(v for u,v,_,_,_ in wires);deg.update(u for u,_,_,_,_ in wires)
    assert all(deg[v]+(gates[v]=='final')<=3 for v in range(len(gates)))
    assert all(0<c<P for _,_,_,_,c in wires)
    n=len(gates)+sum(k for _,_,_,k,_ in wires)+2
    assert n==29*ell+28*w-14*eps-10<=43*ell-10
    return gates,wires,steps


def virtual_count(g,P):
    # Evaluate all group elements via actual incidence totals, not torsion formula.
    gates,wires,_=circuit(P); add,neg,nz=g.add,g.neg,g.nz
    n=0
    for x in nz:
        multiples=[0,x]
        for i in range(2,P+1): multiples.append(add[multiples[-1]][x])
        if multiples[P]!=0: continue
        inc=[[] for _ in gates]
        labels=[]
        for u,v,t,k,c in wires:
            b=multiples[c]; a=b if t=='edge' else neg[b]
            if a==0: break
            inc[u].append(a);inc[v].append(b);labels.append((a,b))
        else:
            totals=[]
            for row in inc:
                s=0
                for a in row: s=add[s][a]
                totals.append(s)
            assert totals[gates.index('final')]==0
            for stub in nz:
                T=totals.copy();T[gates.index('final')]=stub
                ok=True
                for (u,v,t,k,_),(a,b) in zip(wires,labels):
                    if t=='edge': ok &= T[u]!=T[v]
                    elif t=='S': ok &= T[u]==a and (k==21 or T[v]!=a)
                    else: ok &= T[u]==0 and (k==27 or T[v]!=0)
                n+=ok
    return n


def main():
    groups=[(4,),(2,2),(6,),(8,),(4,2),(2,2,2),(9,),(3,3),(12,),(6,2)]
    count=0
    for mod in groups:
        g=Group(mod); c=kernels(g); count+=c; print('kernel',mod,c,flush=True)
    for P in range(3,10001): circuit(P)
    print('circuit structures:',9998,flush=True)
    cases=0
    for H,K,P in [((9,),(3,3),3),((25,),(5,5),5),((27,),(9,3),3),
                  ((16,4),(8,8),8),((27,3),(9,9),9),((16,),(4,4),2),
                  ((9,4),(3,3,2,2),3)]:
        if P==2: continue
        g,j=Group(H),Group(K)
        assert g.h==j.h
        delta=sum(P%d==0 for d in g.ord)-sum(P%d==0 for d in j.ord)
        assert delta!=0
        a,b=virtual_count(g,P),virtual_count(j,P)
        assert (a-b)*delta>0 and (a-b)%delta==0 and (a-b)//delta>=g.h-3
        cases+=1
    print('PASS',count,'literal conditional cases,',9998,'circuits,',cases,'paired group counts')

if __name__=='__main__': main()
