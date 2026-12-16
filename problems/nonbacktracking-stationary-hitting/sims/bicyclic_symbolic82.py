import sympy as s
a,b,c,j=s.symbols('a b c j',integer=True,positive=True)

def energy(nodes,edges,mass,target):
    V=[v for v in nodes if v!=target]; ix={v:i for i,v in enumerate(V)};n=len(V)
    L=s.zeros(n)
    for u,v,r in edges:
        q=1/r
        if u!=target:L[ix[u],ix[u]]+=q
        if v!=target:L[ix[v],ix[v]]+=q
        if u!=target and v!=target:L[ix[u],ix[v]]-=q;L[ix[v],ix[u]]-=q
    m=s.Matrix([mass[v] for v in V]);return s.expand((m.T*L.inv()*m)[0])

def calc(deg,paths):
    rho={u:s.Rational(1,2)-s.Rational(1,d) for u,d in deg.items()};tot=0
    for target in deg:
        nodes=list(deg);mass=dict(deg);E=[]
        for k,(u,v,l) in enumerate(paths):
            x='p'+str(k);nodes.append(x);mass[x]=2*(l-1)
            E.extend([(u,x,rho[u]+(s.Rational(1,deg[u]) if u==target else 0)),(x,v,rho[v]+(s.Rational(1,deg[v]) if v==target else 0))])
        tot+=deg[target]*energy(nodes,E,mass,target)
    for t,(u,v,l) in enumerate(paths):
        nodes=list(deg)+['T'];mass=dict(deg);mass['T']=2;E=[]
        for k,(u,v,l) in enumerate(paths):
            x='p'+str(k)
            if k!=t:
                nodes.append(x);mass[x]=2*(l-1);E.extend([(u,x,rho[u]),(x,v,rho[v])])
            else:
                nodes.extend(['left','right']);mass['left']=2*(j-1);mass['right']=2*(l-j-1)
                E.extend([(u,'left',rho[u]),('left','T',s.Rational(1,2)),('T','right',s.Rational(1,2)),('right',v,rho[v])])
        ee=energy(nodes,E,mass,'T');tot+=2*s.summation(ee,(j,1,paths[t][2]-1))
    m=sum(l for u,v,l in paths);N=2*m;n=m-1
    num=s.expand(tot+(n-1)*N)
    return s.factor(num/N**2),s.expand(num)
for name,deg,paths in [('theta',{'u':3,'v':3},[('u','v',a),('u','v',b),('u','v',c)]),('fig8',{'u':4},[('u','u',a),('u','u',b)]),('barbell',{'u':3,'v':3},[('u','u',a),('v','v',b),('u','v',c)])]:
    expr,num=calc(deg,paths);print(name,'K=',expr,'\nweighted num=',num,flush=True)
