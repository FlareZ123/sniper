#!/usr/bin/env python3
"""Independent rank-three n=10 exclusion: exact integer Laurent reductions,
affine-XOR proof (no external SAT), and single-equation / characteristic-zero
saturation existence. Never infer all-characteristic impossibility from QQ
inversion tracking. Any remaining case is explicitly unresolved."""
import argparse, collections, json, signal, time
from characteristic_scan91 import matrix_system,simplify,gb_status,alarm,Limit,masks
from lower_bound91 import single_equation_exists
from orientation_xor91 import orientation_xor
from rankthree_catalogue_agent10 import prep,rankline
from enumerate_small91_fast import rank3_levels

def certify(R,n):
    Z,N,v=matrix_system(R,n,3)
    s,A,B,w,d=simplify(Z,N,v)
    if s=='impossible':return 'universal_no_field',{}
    if s=='solved':return 'char0_laurent',{}
    if s!='char_divides':
        q,C,D,z,_=simplify(A,B,w,branch=True)
        if q=='solved':return 'char0_rational',{}
        if single_equation_exists(A,B,w):return 'char0_single_equation',{}
        if q=='residual' and single_equation_exists(C,D,z):return 'char0_rational_single_equation',{}
    ans,nodes,prop,why=orientation_xor(R,n,3,limit=1000000)
    if ans is False:return 'nonorientable_'+why,{'nodes':nodes,'propagations':prop}
    if s!='char_divides' and gb_status(A,B,w)[0]:return 'char0_algebraic',{}
    if s=='char_divides':
        from sympy import factorint
        primes=list(factorint(d))
        for p in primes:
            q,C,D,z,_=simplify(Z,N,v,p)
            if q=='impossible':continue
            if q=='solved' or gb_status(C,D,z,p)[0]:return 'unresolved',{'reason':'positive-characteristic survivor','p':p}
        return 'no_field_explicit_divisor',{'divisor':d,'primes':primes}
    return 'unresolved',{'reason':'universal residual','zeros':A,'nonzeros':B,'variables':w,'orientation':ans}

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('catalogue')
    ap.add_argument('--enumerate',action='store_true')
    ap.add_argument('--out',default='result/certificates.jsonl')
    a=ap.parse_args();n=10;t=time.time()
    signal.signal(signal.SIGALRM,alarm)
    if a.enumerate:
        lev=dict(rank3_levels(n))[n]
        assert len(lev)==5249
        rows=[(0,i,H,[]) for i,H in enumerate(lev) if min(sum(bool(h>>v&1) for h in H) for v in range(n))>=2]
        stats={'simple':len(lev),'retained':len(rows)}
    else:
        stats,rows=prep(n,a.catalogue,0,1)
        assert stats['catalogue_total']==10037 and stats['simple']==5249
    assert len(rows)==2310,(stats,len(rows))
    count=collections.Counter();maxnodes=0
    with open(a.out,'w') as f:
        for i,(_,k,H,N) in enumerate(rows):
            R=rankline(n,H)
            if not a.enumerate:
                assert set(m for m in masks(n,3) if R[m]==2)==set(N)
            signal.alarm(20)
            try:s,detail=certify(R,n)
            except Exception as e:s,detail='error',{'reason':repr(e)}
            finally:signal.alarm(0)
            count[s]+=1;maxnodes=max(maxnodes,detail.get('nodes',0))
            record={'index':k,'lines':H,'status':s,**detail}
            f.write(json.dumps(record)+'\n');f.flush()
            if s in ('unresolved','error'):print('UNRESOLVED',json.dumps(record),flush=True)
            if i%500==0:print('PROGRESS',i+1,dict(count),round(time.time()-t,2),flush=True)
    print('REPLAY_SUMMARY',json.dumps({'enumeration':a.enumerate,'stats':stats,'counts':dict(count),'maxnodes':maxnodes,'seconds':time.time()-t}),flush=True)
    assert not count['unresolved'] and not count['error']
if __name__=='__main__':main()
