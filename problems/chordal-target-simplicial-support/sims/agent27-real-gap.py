"""Exact rational diagnostics for the real-base internal-diametral theorem."""
from fractions import Fraction as F
from importlib.util import spec_from_file_location,module_from_spec
from pathlib import Path
spec=spec_from_file_location('base',Path(__file__).with_name('agent27-internal-diameter-gap.py'))
base=module_from_spec(spec);spec.loader.exec_module(base)

def check(q,p,r):
    m,n=q**p,q**r;L=q*q+q+1
    delta=q*q*(q*q-1)*(m-q)/(L*(m*m-q**3))
    a=delta*m/(m-q)
    b=(q*q-1)*(q+1)*(m*m-q**4)/(L*(m*m-q**3)*(n-1))
    g=1+delta-a-b
    rows=[(q/m,1,1),(1/m,1,q),(m/n,1,q/n),(q*m/n,1,1/n),(m/q**2,1/q**2,n/q**2)]
    if r%2==0:rows.append((m/(q*n),1,1/q))
    assert min(a,b,g)>=0
    dots=[a*x+g*y+b*z for x,y,z in rows]
    assert min(dots)>=1 and dots[0]==dots[4]==1
    assert delta>(q*q-1)/(q*m+1) and delta>(q-1)/(m+1)
    assert q*(q-1)/(m+q)-delta==q*(q-1)*(m*m-q**5)/((m+q)*L*(m*m-q**3))>0

def witness(q,h,G,s,w):
    m=q**(h-1);L=q*q+q+1
    D={v:base.bfs(G,v) for v in G}
    weights={'t':q*q*(m-q),w:L*(m-q*q),'w2':(q+1)*(m-q)}
    W=lambda v:sum(a*q**D[v][z] for z,a in weights.items())
    Q=L*(m*m-q**3)
    assert W(s)==W('t')==W('b')==Q and W('w2')<Q
    assert W('x')/Q==1+q*q*(q*q-1)*(m-q)/Q

if __name__=='__main__':
    qs=[F(2),F(201,100),F(5,2),F(3),F(7),F(101)]
    count=0
    for q in qs:
        for p in range(3,41):
            for r in range(2,p+1):check(q,p,r);count+=1
    G,order=base.graph();s,w='s','w1'
    for h in range(4,21):
        base.check_family(h,G,order,s,w)
        for q in qs:witness(q,h,G,s,w)
        wp,sp='w1_'+str(h+1),'s_'+str(h+1)
        base.add(G,wp,[w,s]);order.append(wp)
        base.add(G,sp,[s,wp]);order.append(sp)
        s,w=sp,wp
    print(count,'exact rational coefficient cases;',len(qs)*17,'weighted witness checks PASS')
