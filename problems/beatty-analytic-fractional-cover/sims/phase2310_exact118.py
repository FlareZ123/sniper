#!/usr/bin/env python3
"""Exact five-prime phase obstruction, no numerical optimization.

Requires the companion phase210_exact118.py in the same directory.
All coordinates/bounds in this script are multiplied by SCALE=100.
"""
from itertools import product
from phase210_exact118 import global_configs, CERTS, verify_upper

SCALE = 100


def capacity(n, s, cutoff, ulo=0, uhi=SCALE):
    """Maximum scaled tent capacity over the stated scaled offset interval."""
    v = min(uhi, max(ulo, SCALE*n-s))
    return max(min(s+u-cutoff, 2*SCALE*n-cutoff-s-u)
               for u in (ulo, uhi, v))


def residues(i, d, ks, caps, m):
    """All possible unscaled integer multiples of m for a prime-line sum."""
    k = sum(v for j,v in ks.items() if j%d==i)
    cap = sum(v for j,v in caps.items() if j%d==i)
    limit = cap//(SCALE*m)
    return [t for t in range(-limit,limit+1)
            if (t-(2*(i%2)-1)+2*k)%4==0]


def cut_data(J, dr, dc):
    rs=sorted({j%dr for j in J});cs=sorted({j%dc for j in J})
    cuts=[]
    for rb in range(1<<len(rs)):
        I={i for t,i in enumerate(rs) if rb>>t&1}
        for cb in range(1<<len(cs)):
            H={i for t,i in enumerate(cs) if cb>>t&1}
            P=[j for j in J if j%dr in I and j%dc not in H]
            Q=[j for j in J if j%dr not in I and j%dc in H]
            cuts.append((I,H,P,Q))
    return rs,cs,cuts


def cut_bounds(J, caps, R, T, cuts):
    """Necessary rectangle-cut constraints and resulting coordinate intervals."""
    lo={j:-caps[j] for j in J};hi={j:caps[j] for j in J}
    for I,H,P,Q in cuts:
        D=sum(R[i] for i in I)-sum(T[i] for i in H)
        cap=sum(caps[j] for j in P+Q)
        if abs(D)>cap:return None
        for j in P:
            lo[j]=max(lo[j],D-cap+caps[j]);hi[j]=min(hi[j],D+cap-caps[j])
        for j in Q:
            lo[j]=max(lo[j],-D-cap+caps[j]);hi[j]=min(hi[j],-D+cap-caps[j])
    if any(lo[j]>hi[j] for j in J):return None
    return lo,hi


def relaxed210():
    """Same four necessary branches remain at C>=9001/100, 0<=U<=1."""
    n,m=210,105;cutoff=9001
    S0=[SCALE*(m+2*j) for j in range(m)]
    K=[[k for k in (-1,0,1) if cutoff<=s+SCALE*(1+n*k)
        and s+SCALE*n*k<=2*SCALE*n-cutoff] for s in S0]
    local=[]
    for a in range(7):
        J=list(range(a,m,7));rs,cs,cuts=cut_data(J,35,21);out=[]
        for vals in product(*(K[j] for j in J)):
            ks=dict(zip(J,vals))
            caps={j:capacity(n,S0[j]+SCALE*n*ks[j],cutoff) for j in J}
            if min(caps.values())<0:continue
            for rv in product(*(residues(i,35,ks,caps,m) for i in rs)):
                R=dict(zip(rs,(SCALE*m*v for v in rv)))
                for cv in product(*(residues(i,21,ks,caps,m) for i in cs)):
                    if sum(rv)!=sum(cv):continue
                    T=dict(zip(cs,(SCALE*m*v for v in cv)))
                    bounds=cut_bounds(J,caps,R,T,cuts)
                    if bounds is not None:out.append((ks,R,T,caps,*bounds))
        local.append(out)
    assert [len(x) for x in local]==[4,1,1,1,1,1,1]
    result=set()
    for g in product(*(range(len(x)) for x in local)):
        ks,R,T,caps,lo,hi=({} for _ in range(6))
        for a,b in enumerate(g):
            for dst,src in zip((ks,R,T,caps,lo,hi),local[a][b]):dst.update(src)
        opts=[]
        for i in range(15):
            J=range(i,m,15);l,h=sum(lo[j] for j in J),sum(hi[j] for j in J)
            opts.append([t for t in residues(i,15,ks,caps,m) if l<=SCALE*m*t<=h])
        for v in product(*opts):
            if any(sum(w for j,w in R.items() if j%5==i)!=SCALE*m*sum(v[i::5]) for i in range(5)):continue
            if any(sum(w for j,w in T.items() if j%3==i)!=SCALE*m*sum(v[i::3]) for i in range(3)):continue
            key=tuple(ks[j] for j in range(m)),tuple([R[i]//SCALE for i in range(35)]+[T[i]//SCALE for i in range(21)]+[m*t for t in v])
            result.add(key)
    old=global_configs()
    assert result=={(tuple(k[j] for j in range(m)),tuple(v)) for k,v in old.values()}
    # The first and fourth exact dual inequalities exclude those branches
    # at the relaxed threshold too (C>=90.01, U>=0).
    assert 21*cutoff>1870*SCALE and 42*cutoff>3742*SCALE
    return [old[CERTS[i][0]] for i in (1,2)]


N=2310;M=1155;P=(3,5,7);CUTOFF=99011


def slice_bounds(a, branch):
    """Necessary scaled intervals for cells in one reflected 210-slice."""
    k,t=branch;reflect=a>=6
    if reflect:k={104-j:-v for j,v in k.items()}
    ks={a+11*j:v for j,v in k.items()}
    rhs={q:{} for q in P};off=0
    for q in P:
        vals=t[off:off+105//q]
        if reflect:vals=vals[::-1]
        for j,v in enumerate(vals):rhs[q][a+11*j]=(-1)**a*11*SCALE*v
        off+=105//q
    caps={j:capacity(N,SCALE*(M+2*j+N*ks[j]),CUTOFF) for j in ks}
    if min(caps.values())<0:return None
    lo={};hi={}
    for b in range(7):
        J=list(range(a+11*b,M,77));_,_,cuts=cut_data(J,M//3,M//5)
        ans=cut_bounds(J,caps,rhs[3],rhs[5],cuts)
        if ans is None:return None
        l,h=ans;lo.update(l);hi.update(h)
    # Any finite number of these monotone interval propagations is safe.
    # The chosen limit is just for reproducibility; no convergence assumption.
    for _ in range(100):
        changed=False
        for q in P:
            for i,t in rhs[q].items():
                J=range(i,M,M//q);l=sum(lo[j] for j in J);h=sum(hi[j] for j in J)
                if not l<=t<=h:return None
                for j in J:
                    L=max(lo[j],t-h+hi[j]);H=min(hi[j],t-l+lo[j])
                    if L>H:return None
                    changed|=(L>lo[j] or H<hi[j]);lo[j]=L;hi[j]=H
        if not changed:break
    # Each eleven-line has precisely one cell from this slice.
    table=[]
    for i in range(105):
        j=next(j for j in range(i,M,105) if j%11==a)
        table.append((ks[j],lo[j],hi[j]))
    agg={q:[sum(v for j,v in rhs[q].items() if j%(105//q)==i)//(SCALE*M)
            for i in range(105//q)] for q in P}
    return table,agg


def verify2310(branches):
    tables=[[slice_bounds(a,b) for b in branches] for a in range(11)]
    # Even though some branch choices have offset restrictions, allowing all
    # 2^11 combinations is a safe relaxation. Here every individual table survives.
    assert all(t is not None for row in tables for t in row)
    smallest=None;checked=0;direct=aggregate=0
    for bs in product((0,1),repeat=11):
        checked+=1;best=0;opts=[]
        for i in range(105):
            col=[tables[a][b][0][i] for a,b in enumerate(bs)]
            k=sum(x[0] for x in col);l=sum(x[1] for x in col);h=sum(x[2] for x in col)
            # |z_j|<=N and an eleven-line thus has |sum z|<=11N.
            # Use a deliberately generous [-22,22] search range for sum/M.
            vals=[v for v in range(-22,23) if (v-(2*(i%2)-1)+2*k)%4==0]
            opts.append([v for v in vals if l<=SCALE*M*v<=h])
            margin=min(max(l-SCALE*M*v,SCALE*M*v-h) for v in vals)
            best=max(best,margin)
        if best>0:
            direct+=1
            smallest=best if smallest is None else min(smallest,best)
            continue
        # Aggregate the p-line and eleven-line totals over each residue
        # modulo gcd(M/p,M/11)=105/p; these sum precisely the same cells.
        assert all(opts)
        failed=False
        for q in P:
            d=105//q
            for i in range(d):
                t=sum(tables[a][b][1][q][i] for a,b in enumerate(bs))
                l=sum(min(opts[j]) for j in range(i,105,d))
                h=sum(max(opts[j]) for j in range(i,105,d))
                if not l<=t<=h:failed=True
        assert failed,bs
        aggregate+=1
    assert checked==2048 and smallest==14,(checked,smallest)
    print('2310: all',checked,'branches impossible;',direct,'line failures,',
          aggregate,'aggregate failures; minimum direct separation',smallest,'/100')

if __name__=='__main__':
    verify_upper()
    branches=relaxed210()
    print('210: exact four-branch enumeration stable at C>=90.01; two remain')
    verify2310(branches)
    print('PASS: no closed 2310-cycle box at c>=99011/200 for any offset')
