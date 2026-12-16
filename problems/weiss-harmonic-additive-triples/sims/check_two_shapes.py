from fractions import Fraction as F

W = {4:4001142,5:-1180676,6:1180675,7:-277778,8:277777,11:181818,12:-181819,13:319274,14:-319275,15:414512,16:-1688459,17:1761987,18:-1761988,19:1820467,20:-1820468,21:-24631,22:39525,28:24630,31:21505,32:-21506,37:15015,38:-15016,39:9250,40:-414513,41:426707,42:-426708,43:437781,44:-437782,47:9250,48:-9251,156:-9251,462:-14896,756:-24631}
assert sum(W.values()) == 2312667
assert all(w <= 0 for n,w in W.items() if n > 50)
n=0
for c in range(4,51):
    for d in range(1,c):
        if c*c%d: continue
        a,b=c+d,c+c*c//d
        assert F(sum(W.get(x,0) for x in (c,a,b)),10**7) <= sum(F((-1)**x,x) for x in (c,a,b))
        n+=1
assert n==208
print('Exact dual checked:', n, 'edges, total', F(sum(W.values()),10**7))

def logbounds(n):
    x=F(n-1,n+1); M=100
    lo=2*sum((x**(2*j+1)/ (2*j+1) for j in range(M)), F(0))
    return lo,lo+2*x**(2*M+1)/((2*M+1)*(1-x*x))

def hbounds(u,v):
    L,U=logbounds(u+v); l,uhi=logbounds(u); m,vhi=logbounds(v)
    return L-F(u,u+v)*uhi-F(v,u+v)*vhi, U-F(u,u+v)*l-F(v,u+v)*m

def Ehi(p): return hbounds(1,p)[1]/(2*(p+1))
lo2,hi2=logbounds(2)
delta=F(2312667,10**7)-F(5,6)+lo2
assert delta>Ehi(3)+max(Ehi(9),7*hi2/240,hi2/42)
assert delta>2*Ehi(5)
assert Ehi(5)>max(Ehi(9),7*hi2/240,hi2/42)
penalty=min(hbounds(1,3)[0]*F(2,3),hbounds(1,7)[0]*F(6,7))/64
assert delta>Ehi(3)+Ehi(7)-penalty
print('Exact log bounds: delta >',float(delta),'vs upper bounds',float(Ehi(3)+max(Ehi(9),7*hi2/240,hi2/42)),float(Ehi(3)+Ehi(7)-penalty))

E=sorted(set([(c,c+1,c*(c+1)) for c in range(4,44)] + [(3*k,4*k,12*k) for k in range(2,15)] + [(5*k,6*k,30*k) for k in range(1,9)]))
assert len(E)==60
sequence=[4,19,17,15,13,11,9,6,41,39,37,35,43,33,31,29,21,23,25]
used=set()
for v in sequence:
    assert v not in used
    poss=[t for t in E if v in t and used.isdisjoint(t)]
    assert len(poss)==1,(v,poss)
    print(v,poss[0]);used.update(poss[0])
assert 27 not in used
assert not [t for t in E if 27 in t and used.isdisjoint(t)]
print('No admissible triple remains for 27; prefix 4..43 impossible.')
