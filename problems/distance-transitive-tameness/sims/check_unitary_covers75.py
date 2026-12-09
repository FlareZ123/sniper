"""Exact certificates for Hermitian diameter-three cover witnesses.
Uses polynomial-basis Field from the diameter-three companion. Every
returned matching is checked independently by the field pairing equation.
No floating point and no external matching solver.
"""
from check_diameter3_covers75 import Field


def power(F,a,e):
    z=1
    while e:
        if e&1:z=F.mul(z,a)
        a=F.mul(a,a);e>>=1
    return z


def match_map(L,R,adj):
    """Ordinary augmenting paths; return a checked full bijection or fail."""
    mate={}
    def augment(u,seen):
        for w in adj[u]:
            if w in seen:continue
            seen.add(w)
            if w not in mate or augment(mate[w],seen):
                mate[w]=u;return True
        return False
    assert len(L)==len(R)
    for u in L:assert augment(u,set()), ('Hall failure',u)
    out={u:w for w,u in mate.items()}
    assert set(out)==set(L) and set(out.values())==set(R)
    assert all(w in adj[u] for u,w in out.items())
    return out


class Hermitian:
    def __init__(self,p,f,q,r):
        self.F=F=Field(p,f);assert F.q==q*q
        self.q,self.r=q,r
        self.bar=bar=[power(F,a,q) for a in range(F.q)]
        self.trace=T=[F.add(a,bar[a]) for a in range(F.q)]
        self.norm=N=[F.mul(a,bar[a]) for a in range(F.q)]
        self.H=H={a for a in range(1,F.q) if power(F,a,(F.q-1)//r)==1}
        self.C=C=[None]+[min(F.mul(a,h) for h in H) for a in range(1,F.q)]
        self.U=U=sorted(a for a in range(1,F.q) if N[a]==1)
        self.bvals={a:tuple(b for b in range(F.q) if F.add(T[a],N[b])==0) for a in range(F.q)}
        assert len(H)*r==F.q-1 and len(U)==q+1
        assert all(len(bs)==(1 if T[a]==0 else q+1) for a,bs in self.bvals.items())
        assert sum(len(bs) for bs in self.bvals.values())==q**3
        self.lambdas={C[F.sub(1,bar[la])]:la for la in U if la!=1}

    def sides(self,t):
        F,bar,C=self.F,self.bar,self.C
        L=[a for a in range(1,F.q) if C[a]!=C[F.inv(bar[t])]]
        R=[e for e in range(1,F.q) if C[e]!=C[bar[t]]]
        return L,R

    def edge(self,u,w,t):
        F,bar,C=self.F,self.bar,self.C
        a,b=u;e,d=w
        return C[F.add(1,F.add(F.mul(a,bar[e]),F.mul(b,bar[d])))]==C[t]

    def verify(self,t,perm):
        L,R=self.sides(t)
        rows={(a,b) for a in L for b in self.bvals[a]}
        cols={(e,d) for e in R for d in self.bvals[e]}
        assert set(perm)==rows and len(perm)==len(cols) and set(perm.values())==cols
        assert all(self.edge(u,w,t) for u,w in perm.items())
        return len(perm)

    def trace0_match(self,L,R,t):
        L0=[(a,0) for a in L if self.trace[a]==0]
        R0=[(e,0) for e in R if self.trace[e]==0]
        adj={u:[w for w in R0 if self.edge(u,w,t)] for u in L0}
        return match_map(L0,R0,adj)

    def inversion(self,t):
        """Analytic slice inversion, with q+1 singleton absorption."""
        F,bar,C=self.F,self.bar,self.C
        L,R=self.sides(t);perm={}
        for a in L:
            if self.trace[a]==0:continue
            k=F.add(1,F.div(a,bar[a]));want=C[F.div(t,k)]
            la=self.lambdas[want]
            for b in self.bvals[a]:perm[a,b]=(F.inv(a),F.div(F.mul(la,b),a))
        if (self.q+1)%self.r==0:
            if C[t]!=1:
                z=next(z for z in self.U if C[z]==C[F.mul(t,t)])
                assert bar[z]!=z and C[F.sub(1,z)]==C[t]
                for a in L:
                    if self.trace[a]!=0:continue
                    aa=F.mul(a,z);assert aa in L and self.trace[aa]!=0
                    b=self.bvals[aa][0];e,d=perm[aa,b]
                    assert e==F.inv(aa)
                    perm[a,0]=(e,d);perm[aa,b]=(F.inv(a),0)
        else:
            perm.update(self.trace0_match(L,R,t))
        return perm

    def small_literal(self,t):
        L,R=self.sides(t)
        L=[(a,b) for a in L for b in self.bvals[a]]
        R=[(e,d) for e in R for d in self.bvals[e]]
        return match_map(L,R,{u:[w for w in R if self.edge(u,w,t)] for u in L})

    def small_slices(self,t):
        """Exact finite certificate for q=16,r=5; equal-size circle blocks."""
        F=self.F;L,R=self.sides(t)
        perm=self.trace0_match(L,R,t)
        A=[a for a in L if self.trace[a]!=0];E=[e for e in R if self.trace[e]!=0]
        d0={};adj={}
        for a in A:
            b=self.bvals[a][0];adj[a]=[]
            for e in E:
                for d in self.bvals[e]:
                    if self.edge((a,b),(e,d),t):
                        d0[a,e]=d;adj[a].append(e);break
        block=match_map(A,E,adj)
        for a,e in block.items():
            b0=self.bvals[a][0];d=d0[a,e]
            for b in self.bvals[a]:perm[a,b]=(e,F.mul(d,F.div(b,b0)))
        return perm

    def check(self):
        n,rect=0,0
        for t in sorted(set(self.C[1:])):
            if (self.q,self.r)==(4,3):perm=self.small_literal(t)
            elif (self.q,self.r)==(16,5):perm=self.small_slices(t)
            else:perm=self.inversion(t)
            k=self.verify(t,perm);n+=k;rect+=1
            print('q,r,t,matching_size:',self.q,self.r,t,k,flush=True)
        return rect,n


def main():
    rows=[(2,(1,1),2,3),(2,(1,1,0,0),4,3),(5,(2,0),5,3),
          (2,(1,1,0,0,0,0),8,3),(3,(2,1,0,0),9,5),(11,(1,0),11,3),
          (13,(2,0),13,3),(2,(1,1,0,1,1,0,0,0),16,5),
          (17,(3,0),17,3),(17,(3,0),17,9),(19,(1,0),19,3)]
    n,rect=0,0
    for p,f,q,r in rows:
        a,b=Hermitian(p,f,q,r).check();rect+=a;n+=b
    print('fields/indices, rectangles, exact checked matching edges:',len(rows),rect,n)

def emit_lean(path,kernel=False):
    """Generate compressed finite-field certificates for the two exceptions."""
    from pathlib import Path
    header=Path(__file__).with_name('UnitaryCert75_header.lean').read_text()
    out=[header,'namespace UnitaryCert75','set_option maxHeartbeats 0','set_option maxRecDepth 1000000']
    for m,poly,f,q,r in [(4,19,(1,1,0,0),4,3),(8,283,(1,1,0,1,1,0,0,0),16,5)]:
        h=Hermitian(2,f,q,r);ts=sorted(set(h.C[1:]))
        tactic='decide' if kernel or q==4 else 'native_decide'
        for name,expr in [(f'field_{q}',f'fieldOK {m} {poly}'),(f'reps_{q}',f'repsOK {m} {poly} {r} {ts}')]:
            out.extend([f'theorem {name} : {expr} = true := by {tactic}',f'#print axioms {name}'])
        for t in ts:
            perm=h.small_literal(t) if q==4 else h.small_slices(t)
            h.verify(t,perm)
            cert=[]
            for (a,b),(e,d) in sorted(perm.items()):
                if q==16 and b!=h.bvals[a][0]:continue
                cert.append((a<<24)|(e<<16)|(b<<8)|d)
            name=f'cert_{q}_{t}';out.append(f'def {name} : List Nat := [')
            for j in range(0,len(cert),12):
                out.append('  '+', '.join(map(str,cert[j:j+12]))+(',' if j+12<len(cert) else ''))
            out.append(']')
            theorem=f'check_{q}_{t}'
            out.append(f'theorem {theorem} : certOK {m} {poly} {q} {r} {t} {len(cert)} {str(q==16).lower()} {name} = true := by {tactic}')
            out.append(f'#print axioms {theorem}')
    out.append('end UnitaryCert75')
    Path(path).write_text('\n'.join(out)+'\n')

if __name__=='__main__':
    import sys
    if len(sys.argv)>2 and sys.argv[1]=='--lean':emit_lean(sys.argv[2],'--kernel' in sys.argv)
    else:main()
