#!/usr/bin/env python3
"""A139 order-28 first frontier certificate, exact Fractions, no graph sampling.
Run from this directory. Dependencies are the canonical A18/A23 modules.
"""
import anchor_graph_order32_agent18 as P
import order31_intersecting_traces_agent23 as L
import residual_witness_agent23 as E

L.M=25
L.A=P.A=11

def mono(d,l,u):
    y=25-u
    for h in range(8-l):
        y=E.advance(25-l-h,y,7,l,h,(d,l),4,3,3,(3,1))
    return y==0

def cap(d,l,r,s):
    return max(y for y in range(26-r-s)
               if E.cost(25,7,4,(d,l),3,(3,1),3,3,r,s,0,y)<=8-r-s)

def main():
    assert cap(4,2,2,2)==6
    assert cap(5,2,2,3)==4 and cap(5,2,3,2)==3
    assert 20//3<=6 and 14<15
    L.check_range(4,2,4,True)
    # A weaker (d,l)=(5,2) certificate applies to every higher row as well.
    L.check_range(5,2,9,True)
    # Additional middle-union certificates for the two low-codegree rows.
    for d in (6,7):
        zs=[]
        for a in P.profiles(10):
            for D in P.valid_graphs(a):
                z=L.solve(a,D,d,2,True)
                assert z is not None and z<1,(d,a,D)
                zs.append(z)
        assert len(zs)==1595
        print("PASS PROFILE",d,2,10,len(zs),"worst",max(zs),flush=True)
        L.lextraces.cache_clear();L.allsplit.cache_clear();P.prob.cache_clear();E.clear()
    cut={(4,2):13,(5,2):13,(6,2):13,(7,2):12,(7,3):18,
         (8,3):16,(9,3):9,(10,3):7,(10,4):15,(11,4):14}
    for (d,l),u in cut.items():
        assert mono(d,l,u),(d,l,u)
        print("PASS MONO",d,l,u,flush=True)
    print("PASS order-28 first frontier certificate; see mathematical scope in manuscript")

if __name__=="__main__":
    main()
