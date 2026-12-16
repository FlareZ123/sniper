import sympy as s
x,y,z,w=s.symbols('x y z w')
for d in range(2,10):
    G=s.groebner([x**d,y**d,x*w**(d-1)-y*z**(d-1)],x,y,z,w,domain=s.QQ,order='grevlex')
    v=x*y**(d-1)*z**((d-1)**2-1)*w**(d-2)
    assert G.reduce(v)[1]!=0,(d,'zero',G)
    assert all(G.reduce(v*t)[1]==0 for t in (x,y,z,w)),(d,'not socle')
    if d>=3:
        assert G.reduce(v/z)[1]!=0 and G.reduce(v/w)[1]!=0
        assert G.reduce(z*(v/w))[1]==0 and G.reduce(w*(v/z))[1]==0
    print(d,'socle degree',s.total_degree(v),'Dao lower',d*d-d-1,'proposed bound',2*d-2,'GB size',len(G.polys),flush=True)
