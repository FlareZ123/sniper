"""Replay the zero-collision mask, including exact nonshape and geometry closure."""
from collections import Counter
import hashlib,json
import sympy as sp
from seven_fraction_algebra_agent7 import Search,geom,group,echelon_add,filter_leaf
from seven_fraction_support_agent7 import check
from seven_fraction_geometry_agent7 import make
from linear_core_agent7 import verify

CORES=[[0,1,2,3,4,11,14,60,61,62,324,1953,10023,10028,10099,10443],[0,1,2,3,4,5,33,96,97,98,364,1718,1993,10020,10037,10118,10125],[0,1,2,3,4,5,23,96,97,98,364,1993,10017,10024,10025,10037,10129,10142,12935],[0,1,2,3,4,6,18,60,61,62,324,502,1953,4408,10016,10017,10021,10028,10070,10074,11779,11783,11866,11870,11945],[0,1,2,3,4,5,96,97,98,10020,10037,10118,10125],[0,1,2,3,4,6,13,22,65,66,924,4496,4554,4754,10017,10022,10029,10088,10092],[0,1,2,3,4,5,6,232,4723,4746,10017,10025,10037,10060],[0,1,2,3,4,5,7,232,4723,4724,4746,10018,10025,10037,10063,10149],[0,2,3,4,61,62,324,1953,10028],[0,1,2,3,5,96,97,364,1993,10037],[0,1,2,3,5,96,98,364,1993,10037],[0,3,10029],[0,2,3,10028],[0,3,10029],[0,2,3,10028],[0,2,5,10036],[0,2,10028],[0,2,5,10036],[0,2,10028],[0,3,10029],[0,2,3,10028],[0,2,5,10036],[0,2,10028],[0,2,3,10028],[0,2,3,10028],[0,2,5,93,359,1988,10036],[0,2,3,5,10037],[0,3,5,10037],[0,1,2,3,4,65,4704,10024,10029,10107,10465],[0,2,3,10028],[0,2,3,5,10037],[0,3,5,10037],[0,2,3,5,10037],[0,3,5,10037],[0,2,3,5,10037],[0,2,3,10028],[0,2,3,5,10037],[0,2,3,5,10037]]
DIGEST="e938ed843dfae793bec6cd8ce14c09756bb1c09ebe4b7c791f77e19a935ed835"

class FullSearch(Search):
    def run(self,Gs):
        self.choices=[self.boundary_choices(),self.boundary_choices(True)]+[self.init_choices(G) for G in Gs]
        self.visit(self.gb([]),tuple(range(len(self.choices))))
        return self.leaves

def classify_full(n,m,idx):
    A,B,E,M=geom(n,m);s=FullSearch(n,m);s.A=A;s.B=B;s.rows=()
    for (_,_,e),b in zip(E,M[idx]):
        if b:s.rows=echelon_add(s.rows,e)
    Gs=group(n,m,E,M[idx]);leaves=s.run(Gs);out=set();unknown=[];types=Counter()
    for G in leaves:
        k,rr=filter_leaf(G,s.vars);types[k]+=1
        if k.startswith('UNRESOLVED'):unknown+=rr
        else:out.update(rr)
    return s,sorted(out),unknown,dict(types)

def close_shapes(unknown,vars):
    orig=list(vars);out=set()
    for G in unknown:
        G=[sp.sympify(p) for p in G]
        for t in vars:
            vv=[v for v in vars if v!=t]+[t]
            k,rr=filter_leaf(G,vv)
            if k.startswith('UNRESOLVED'):continue
            for h,vals in rr:
                h=str(sp.sympify(h).subs(t,orig[-1]))
                d={v:str(sp.sympify(w).subs(t,orig[-1])) for v,w in zip(vv,vals)}
                out.add((h,tuple(d[v] for v in orig)))
            break
        else:raise ValueError(('unclosed nonshape',G))
    return sorted(out)

def main():
    s,candidates,unknown,types=classify_full(2,5,0)
    assert (s.stats['nodes'],len(s.leaves),len(candidates),len(unknown))==(28851,2861,295,8)
    extra=close_shapes(unknown,s.vars);assert len(extra)==2
    for h,v in extra:assert not check(2,5,0,h,v)[0],(h,v)
    survivors=[(h,v) for h,v in candidates if check(2,5,0,h,v)[0]]
    assert len(survivors)==len(CORES)==38
    assert hashlib.sha256(json.dumps(survivors,separators=(',',':')).encode()).hexdigest()==DIGEST
    nodes=0
    for (h,v),ids in zip(survivors,CORES):
        smt,_=make(2,5,0,20000,0,'critical',(h,v))
        assertions=[l for l in smt.splitlines() if l.startswith('(assert ')]
        ok,stats=verify([assertions[i] for i in ids],6)
        assert ok,(h,v,stats)
        nodes+=stats['nodes'];print('PASS core',h,v,stats,flush=True)
    print('PASS zero-collision mask',dict(s.stats),types,'geometry nodes',nodes,flush=True)
if __name__=='__main__':main()
