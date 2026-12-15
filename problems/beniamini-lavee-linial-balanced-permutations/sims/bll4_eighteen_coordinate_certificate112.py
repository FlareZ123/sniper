#!/usr/bin/env python3
"""Exact witnesses for seventeen and eighteen simultaneous uniform 4-pattern counts.
Only integer/Fraction arithmetic; no numerical root finder or external package.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement, permutations
from math import factorial, prod

D=7
DEN=10**24
RADIUS=Q(1,10**12)
T17=['1243', '1432', '2314', '2341', '2413', '2431', '3124', '3142', '3241', '3412', '3421', '4123', '4132', '4213', '4231', '4312', '4321']
T18=['1243', '1423', '1432', '2314', '2341', '2413', '2431', '3124', '3142', '3241', '3412', '3421', '4123', '4132', '4213', '4231', '4312', '4321']
TRADES=[['6724135', '6731425'], ['3462571', '4256371'], ['3624571', '5236471'], ['3216574', '3241765'], ['2317645', '3127564'], ['2316574', '2341765'], ['5472316', '5642173'], ['3421756', '4231675'], ['4632571', '5426371'], ['1476352', '1637542'], ['5762134', '6571324'], ['2436715', '3415762'], ['3651472', '4615372'], ['3172564', '4127635'], ['2651374', '4173526'], ['3562714', '4357162'], ['4625317', '5431672']]
CENTER17=[-3464610868220754008749, 4922855864517680793267, -7595802010027480758832, 14953495062297273578801, -26919575842018140701350, 22855326915684963713024, 4063779285978841088000, -6882081947623190249634, 21544028341394839961600, -27488892711075013722112, 23206224050499139875495, -18403859830755531903872, -6841443251050232367259, 21739783942959022473216, -36514033235198701181325, 36325096747816269643776, -17596358514788200873984, 19893724427746924217971, 14851631337999570447755, -27763120521551112306688, 36650860982999445405696, -56354224628198886660629, 38535090165531914797056, -29943143777876439990272, -26828884433089295548416, 23061128439803452325888, -17120921951393756726783, 38158636276467118374912, -33248729437977599151259, 22755140329768520515584, 22638417778359613108439, -18647928256983023484928, 20293362115749227790336, -30593129767162567720960, 23060437747017340615770, -9609825319207858864128]
ACTIVE17=[0, 3, 18, 14, 28, 10, 30, 1, 26, 12, 11, 17, 4, 21, 34, 7, 2]
CENTER18=[-4002075884347299342372, 19765775531878241663138, -19141404541381759636954, 9012278571955446444767, -27211836937678064975872, 27859003098223667941561, -9064798601893537382400, -9889318020841746726912, 26538122938401637269504, -14841320501990964408128, 19967560542340456446390, -7437728508651106205696, 6760388443213302314706, 20007303840318079423953, -35056550835519927386007, 24238570576052364509184, -15640481021532896023926, -669934692985608522606, 11568141548340131085025, -31633890525532660824119, 35142798989437104553984, -53094912173484181291008, 43382612795060201193472, -22008309672247463772160, -19245247748218047849856, 20461973038115160071138, -9129340182111679676416, 26766449919935180177408, -26492612232013405217928, 19656436242428146483200, 11064511106381850486435, -11635847283010695069696, 14575242831839306448896, -24813607171433741418496, 23223516006166304915456, -13286886829100510478336]
ACTIVE18=[0, 3, 18, 14, 28, 25, 5, 30, 16, 12, 2, 10, 1, 19, 13, 9, 24, 17]

def parse(p):
    return tuple(int(c)-1 for c in p)

def profile(p,k):
    return Counter(tuple(sorted(q).index(x) for x in q)
                   for q in combinations(p,k))

def inverse_exact(A):
    n=len(A)
    z=[list(map(Q,row))+[Q(i==j) for j in range(n)] for i,row in enumerate(A)]
    det=Q(1)
    for j in range(n):
        k=next(k for k in range(j,n) if z[k][j])
        if j!=k:
            z[j],z[k]=z[k],z[j]
            det=-det
        p=z[j][j]
        det*=p
        z[j]=[v/p for v in z[j]]
        for k in range(n):
            if k!=j:
                p=z[k][j]
                if p:
                    z[k]=[v-p*w for v,w in zip(z[k],z[j])]
    B=[row[n:] for row in z]
    assert all(sum(B[i][k]*A[k][j] for k in range(n))==int(i==j)
               for i in range(n) for j in range(n))
    return det,B

def rank_exact(A):
    z=[list(map(Q,row)) for row in A]
    i=0
    for j in range(len(z[0])):
        k=next((k for k in range(i,len(z)) if z[k][j]),None)
        if k is None: continue
        z[i],z[k]=z[k],z[i]
        v=z[i][j]
        z[i]=[x/v for x in z[i]]
        for k in range(i+1,len(z)):
            v=z[k][j]
            if v: z[k]=[a-v*b for a,b in zip(z[k],z[i])]
        i+=1
        if i==len(z): break
    return i

def trade_check():
    targets=list(map(parse,T17)); columns=[]
    for p,q in TRADES:
        p,q=parse(p),parse(q)
        assert sorted(p)==sorted(q)==list(range(7))
        assert all(profile(p,k)==profile(q,k) for k in (1,2,3))
        a,b=profile(p,4),profile(q,4)
        columns.append([b[t]-a[t] for t in targets])
    V=list(map(list,zip(*columns)))
    det,A=inverse_exact(V)
    assert abs(det)==1
    assert all(v.denominator==1 for row in A for v in row)
    assert set(T18)==set(T17)|{'1423'}
    p,q=map(parse,('1342','1423'))
    assert sorted(p)==sorted(q)==list(range(4))
    assert profile(p,2)==profile(q,2)
    u=parse('312')
    assert profile(q,3)[u]-profile(p,3)[u]==1
    four=list(permutations(range(4)))
    omitted=[p for p in four if p not in set(map(parse,T18))]
    assert len(omitted)==6
    assert all(profile(p,3)[u]==0 for p in omitted)
    assert profile(parse('1423'),3)[u]==1
    assert sum(profile(p,3)[u] for p in four)==16
    # Seven independent linear invariants of equal-lower-profile differences:
    # six triple incidences and disjoint ordered pairs of ascents.
    triples=list(permutations(range(3)))
    rows=[[profile(p,3)[v] for p in four] for v in triples]
    dis=[]
    for p in four:
        c=0
        for i,j in combinations(range(4),2):
            k,l=[t for t in range(4) if t not in (i,j)]
            c+=int(p[i]<p[j] and p[k]<p[l])
        dis.append(c)
    assert rank_exact(rows+[dis])==7
    print('PASS: seventeen literal trades, projected determinant',det)
    print('PASS: 312 unit trade, omitted coordinates and incidence coefficient 1')
    print('PASS: seven independent equal-lower-profile invariants')

def density_check(targets,center,active,bound):
    m=len(targets)
    assert len(active)==m and len(set(active))==m
    C=[[0]*D for _ in range(D)]
    for i in range(D-1):
        for j in range(D-1): C[i][j]=center[i*(D-1)+j]
    for i in range(D-1): C[i][-1]=-sum(C[i][:-1])
    for j in range(D-1): C[-1][j]=-sum(C[i][j] for i in range(D-1))
    C[-1][-1]=-sum(C[-1][:-1])
    assert all(sum(row)==0 for row in C)
    assert all(sum(C[i][j] for i in range(D))==0 for j in range(D))
    rho=[DEN+v for row in C for v in row]
    assert min(rho)>Q(3,4)*DEN and max(rho)<Q(5,4)*DEN
    assert Q(3,4)-m*RADIUS>0 and Q(5,4)+m*RADIUS<2
    seqs=list(combinations_with_replacement(range(D),4))
    mult=[24//prod(factorial(k) for k in Counter(a).values()) for a in seqs]
    vals,jac=[],[]; base=24*D**8
    for p in map(parse,targets):
        s=0; g=[0]*(D*D)
        for r,wr in zip(seqs,mult):
            for c,wc in zip(seqs,mult):
                z=[D*r[i]+c[p[i]] for i in range(4)]
                a,b,e,f=[rho[k] for k in z]; w=wr*wc
                s+=w*a*b*e*f
                g[z[0]]+=w*b*e*f; g[z[1]]+=w*a*e*f
                g[z[2]]+=w*a*b*f; g[z[3]]+=w*a*b*e
        vals.append(Q(s,base*DEN**4)); row=[]
        for j in active:
            i,jj=divmod(j,D-1)
            row.append(Q(g[D*i+jj]-g[D*i+D-1]-g[D*(D-1)+jj]+g[D*D-1],
                         base*DEN**3))
        jac.append(row)
    _,A=inverse_exact(jac)
    err=[v-Q(1,24) for v in vals]
    eta=max(abs(sum(a*e for a,e in zip(row,err))) for row in A)
    norm=max(sum(abs(a) for a in row) for row in A)
    assert norm<bound and eta<Q(1,10**20)
    # Pattern event has uniform volume 1/24; each second partial <=2.
    L=2*m*m
    assert bound*L*RADIUS<Q(1,2)
    assert eta+bound*L*RADIUS*RADIUS<RADIUS
    print('PASS:',m,'positive regular density targets, inverse norm <',bound,', Newton displacement < 1e-20')

if __name__=='__main__':
    trade_check()
    density_check(T17,CENTER17,ACTIVE17,4000000)
    density_check(T18,CENTER18,ACTIVE18,5000000)
