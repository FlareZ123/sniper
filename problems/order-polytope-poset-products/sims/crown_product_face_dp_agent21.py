#!/usr/bin/env python3
"""Finite-state face enumeration for order polytopes of bounded-frontier posets.
State: transitive closure of directed inequality graph (equalities bidirectional).
All paths between distinct SCCs include strict edges. No cycles containing a strict
edge permitted. A closed non-anchor SCC contributes one to dimension.
"""
class Frontier:
    def __init__(self):
        self.names=[]
        self.dp={(): [1]}
    def introduce(self, name):
        assert name not in self.names
        bit=1<<len(self.names)
        self.dp={r+(bit,):p for r,p in self.dp.items()}
        self.names.append(name)
    def edge(self, u,v, forced=None):
        """Strict or equal inequality; forced may be 'S' or 'E'."""
        i,j=self.names.index(u),self.names.index(v)
        bi,bj=1<<i,1<<j
        out={}
        for r,p in self.dp.items():
            ij,ji=bool(r[i]&bj),bool(r[j]&bi)
            if not ji and forced!='E':
                s=tuple(row|r[j] if row&bi else row for row in r)
                self._add(out,s,p)
            if ij==ji and forced!='S':
                if ij:s=r
                else:
                    rr=r[i]|r[j]; b=bi|bj
                    s=tuple(row|rr if row&b else row for row in r)
                self._add(out,s,p)
        self.dp=out
    @staticmethod
    def _add(out,r,p,shift=0):
        q=out.get(r)
        if q is None:
            out[r]=[0]*shift+p.copy(); return
        k=len(p)+shift
        if len(q)<k:q.extend([0]*(k-len(q)))
        for j,c in enumerate(p):q[j+shift]+=c
    def forget(self,u,anchor=False):
        i=self.names.index(u); b=1<<i; lo=b-1; hi=~lo
        out={}
        for r,p in self.dp.items():
            closed=not any(j!=i and r[i]&(1<<j) and row&b for j,row in enumerate(r))
            s=tuple((row&lo)|((row>>1)&hi) for j,row in enumerate(r) if j!=i)
            self._add(out,s,p,int(closed and not anchor))
        self.names.pop(i);self.dp=out
    def stats(self):return len(self.names),len(self.dp)

def face_poly_crown(n,Q=(0,),covers=(),kind='bare',verbose=False):
    """Full F coefficients of C_{2n} x Q, polygon pyramid, or polygon prism."""
    assert n>=2
    D=Frontier()
    D.introduce('lo');D.introduce('hi');D.edge('lo','hi',forced='S')
    if kind=='pyramid':
        assert tuple(Q)==(0,1) and tuple(covers)==((0,1),)
        global_names=['b','t']; extra=2
        for z in global_names:D.introduce(z)
        D.edge('lo','b');D.edge('t','hi')
    elif kind=='prism':
        assert tuple(Q)==(0,1,2) and set(covers)=={(0,2),(1,2)}
        global_names=['t0','t1'];extra=2
        for z in global_names:D.introduce(z);D.edge(z,'hi')
    else:
        assert kind=='bare'; extra=0
    qmin=set(Q)-{b for a,b in covers};qmax=set(Q)-{a for a,b in covers}
    def layer(name,is_min,connect_from=None,forget_from=False):
        introduced=set()
        for q in Q:
            D.introduce((name,q));introduced.add(q)
            for a,b in covers:
                if a in introduced and b in introduced and q in (a,b):
                    D.edge((name,a),(name,b))
            if is_min:
                if kind=='pyramid':D.edge('lo' if q==0 else 'b',(name,q))
                elif q in qmin:D.edge('lo',(name,q))
            else:
                if kind=='pyramid':D.edge((name,q),'t' if q==0 else 'hi')
                elif kind=='prism':D.edge((name,q),'t'+str(q) if q!=2 else 'hi')
                elif q in qmax:D.edge((name,q),'hi')
            if connect_from is not None:
                if is_min:D.edge((name,q),(connect_from,q))
                else:D.edge((connect_from,q),(name,q))
                if forget_from:D.forget((connect_from,q))
    def forget(name):
        for q in Q:D.forget((name,q))
    first=('a',0);prev=first;layer(first,True)
    for i in range(n):
        max_i=('b',i);layer(max_i,False,prev,prev!=first)
        nxt=('a',i+1) if i+1<n else first
        if nxt!=first:layer(nxt,True,max_i,True)
        else:
            for q in Q:
                D.edge((first,q),(max_i,q));D.forget((max_i,q))
        prev=nxt
        if verbose:print(i,D.stats(),flush=True)
    forget(first)
    for name in list(D.names[2:]):D.forget(name)
    D.forget('hi',anchor=True);D.forget('lo',anchor=True)
    f=[1]+D.dp[()]
    for _ in range(extra):
        f=[a+b for a,b in zip(f+[0],[0]+f)]
    return f

if __name__=='__main__':
    import argparse,time
    p=argparse.ArgumentParser();p.add_argument('n',type=int);p.add_argument('kind',choices=['bare','chain2','V','pyramid','prism']);a=p.parse_args()
    Q,covers=(0,),()
    if a.kind in ('chain2','pyramid'):Q,covers=(0,1),((0,1),)
    if a.kind in ('V','prism'):Q,covers=(0,1,2),((0,2),(1,2))
    k=a.kind if a.kind in ('pyramid','prism') else 'bare'
    t=time.monotonic();print(face_poly_crown(a.n,Q,covers,k,True));print(time.monotonic()-t)
