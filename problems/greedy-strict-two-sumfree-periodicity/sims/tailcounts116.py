#!/usr/bin/env python3
"""Disjoint raw interval boxes for all least-period tails.
The Presburger checks certify equality, complete normalization, injectivity
within each box, and pairwise disjointness. The box sizes then give the
closed-form counts listed in the companion theorem.
"""
from periods116 import *
for name,rt,at in [
 ('isl_map_copy',P,[P]),('isl_map_free',P,[P]),
 ('isl_map_intersect_domain',P,[P,P]),('isl_map_domain',P,[P]),
 ('isl_map_range',P,[P]),('isl_map_is_injective',C.c_int,[P]),
 ('isl_map_is_single_valued',C.c_int,[P])]:
 fn=getattr(lib,name);fn.restype=rt;fn.argtypes=at

def box(q,l,u,c='i=0'):return str(q),str(l),str(u),c

def tailboxes(name):
    if name.startswith('positive h1 '):
        return [box(1,0,1),box(3,'x','f+x-2'),box(5,'x+1','f+x-1'),box(8,'2*x-2','2*x-1')]
    if name.startswith('positive '):
        E=[box(1,0,0),box('2*h+1','x','f+x-2'),box('2*h+3','x','f+x-1')]
        H=[box('4*h+4','2*x-2','2*x-1'),box('4*h+6+2*i','2*x-1','2*x-1','0<=i<h-1')]
        if ' broad ' in name:
            return E+H+[box('2*h+5','x','2*x-4'),box('2*h+5','2*x','f+x-1'),box('2*h+7+2*i','x','2*x-3','0<=i<h-2'),box('2*h+7+2*i','2*x','f+x-1','0<=i<h-2')]
        return E+H+[box('2*h+5+2*i','2*x','f+x-1','0<=i<h-1'),box('3+2*i','x','x','0<=i<h-1')]
    if name=='near-center negative':
        return [box('2*i+1','-x',0,'0<=i<h'),box('2*h-1',1,1),box('2*h+1+2*i','-x','f-2*x-1','0<=i<h'),box('4*h+1','1-x','f-2*x-1'),box('4*h+4+2*i','-3*x-1','-2*x-1','0<=i<h')]
    if name=='far-negative':
        return [box('2*i+1','1-x',0,'0<=i<h'),box('2*h+2*i','x+1','f','0<=i<h'),box('2*h+2*i','x','x','1<=i<h'),box('4*h+2*i','x','2*x-1','0<=i<h'),box('4*h','2*x','2*x')]
    if name=='odd-boundary':
        return [box(0,'x','f-1'),box(1,0,0)]
    if name=='f3 midpoint':
        return [box(0,2,2),box(1,0,0)]
    if name=='even multiple':
        return [box(1,-1,0),box('2*i+1',-3,-2,'2<=i<h'),box('2*h+2*i',1,'f-4','0<=i<h'),box('2*h+2*i',0,0,'1<=i<h'),box('2*h+2*i','f-3','f-2','0<=i<h and i<=1'),box('4*h',0,0),box('4*h+2*i',-2,-1,'1<=i<h')]
    if name=='even+1':
        return [box(1,-1,0),box('2*i+1',-1,-1,'1<=i<h'),box('2*i+1',-2,-2,'2<=i<h'),box('2*h+2*i',2,'f-2','0<=i<h'),box('2*h+2*i',1,1,'1<=i<h'),box('2*h+2*i','f-1','f-1','0<=i<h and i<=1'),box('4*h+2*i',1,1,'0<=i<h'),box('4*h',2,2),box('4*h+2*i',0,0,'1<=i<h')]
    if name=='close seeds':
        return [box(1,'x-1','f+x-2')]
    if name=='3f-1':
        return [box(1,-1,1),box(3,-1,'f-3'),box(5,0,'f-3'),box(8,-4,-3)]
    if name in ('odd center','odd center -1'):
        o=0 if name=='odd center' else -1
        return [box('1+2*i',0,0,'0<=i<h-1'),box('2*h-1',0,1),box('2*h+1',o,f'f-2+{o}'),box('2*h+3+2*i',o,f'f-1+{o}','0<=i<h-1'),box('4*h+1',1 if o==0 else 0,'f-1' if o==0 else 'f-3'),box('4*h+4',2*o-2,2*o-1),box('4*h+6+2*i',-1 if o==0 else -3,-1 if o==0 else -3,'0<=i<h-1')]
    raise ValueError(name)

def check_tail(name,domain,Mq,Mr,gq,gr,rows):
    par,dims,A,B,res,common,S=make_variable(domain,Mq,Mr,rows)
    R=coal(apply(S,mp(par,'j,q0,r0','q,r','j=10*h+20 and q=q0 and r=r0')))
    if name in ('odd-boundary','f3 midpoint'):
        R=inter(R,rd(par,'q,r','q<2'))
    seen=rd(par,'q,r','1=0')
    for number,(q0,l,u,c) in enumerate(tailboxes(name)):
        raw=rd(par,'i,v',conj(domain,c,f'({l})<=v',f'v<=({u})'))
        rules=[conj(f'q=({q0})+({d})',f'r=v+{-d}*f',res) for d in range(-4,5)]
        M=req(lib.isl_map_intersect_domain(mp(par,'i,v','q,r',disj(*rules)),cp(raw)))
        cover=req(lib.isl_map_domain(req(lib.isl_map_copy(M))))
        equal(raw,cover,name+' complete box normalization '+str(number))
        if lib.isl_map_is_injective(M)!=1 or lib.isl_map_is_single_valued(M)!=1:
            raise AssertionError((name,number,'not bijective onto image'))
        Rbox=req(lib.isl_map_range(M))
        empty(inter(cp(seen),cp(Rbox)),name+' boxes overlap '+str(number))
        seen=coal(union(seen,Rbox))
    equal(seen,R,name+' tail exact')
    dispose(seen,R)
    print(name,'PASS disjoint tail boxes',len(tailboxes(name)),flush=True)

def check_fixed(name,f,G,D,A,B,H,J):
    K=2*f;tail=[r for r in independent_table(f,G,D,A,B,H,J) if r[0]==J]
    # Each nonempty affine interval stays ordered and within the block for
    # every h>=H: check the value at H and the nonnegative slope difference.
    def nonnegative(a,b):return a>=0 and a*H+b>=0
    prev={}
    for _,k,a,c,b,d in tail:
        assert nonnegative(a,c), (name,'lower')
        assert nonnegative(b-a,d-c), (name,'nonempty')
        assert nonnegative(A-K*b,B-1-K*d-k), (name,'upper')
        if k in prev:
            aa,cc=prev[k]
            assert nonnegative(a-aa,c-cc-1), (name,'overlap')
        prev[k]=(b,d)
    P=sum(b-a for _,k,a,c,b,d in tail);Q=sum(d-c+1 for _,k,a,c,b,d in tail)
    print(name,'PASS disjoint tail count',P,Q,flush=True)

if __name__=='__main__':
    import periods116 as per
    per.verify_variable_period=check_tail
    per.variable_cases()
    for args in small.CASES:check_fixed(*args)
    lib.isl_ctx_free(CTX)
