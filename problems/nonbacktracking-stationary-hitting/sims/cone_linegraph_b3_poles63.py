"""Exact b=3 divisor caps, global residue pruning, and exclusions.

Uses the newly proved minimal known-sum denominators. Each prime factor is
certified by recursive complete-factorization Lucas witnesses, so discovery
by SymPy never acts as a primality assumption.
"""
from cone_small_complement73 import *
from cone_bitdiv73 import candidates_fast
from cone_linegraph_finiteness63 import admissible_pairs
from pathlib import Path
import argparse,json,time

CROSS_DEGREE=3

prime_certificates={2:{'n_minus_1':{},'witnesses':{}}}

def prove_prime(n):
    n=int(n)
    if n in prime_certificates:return
    assert n>2 and n%2==1
    ff={int(q):int(e) for q,e in S.factorint(n-1).items()}
    assert prod(q**e for q,e in ff.items())==n-1
    witnesses={}
    for q in ff:
        prove_prime(q)
        for a in range(2,min(n,10000)):
            if pow(a,n-1,n)==1 and gcd(pow(a,(n-1)//q,n)-1,n)==1:
                witnesses[q]=a;break
        else:raise AssertionError(('no Lucas witness',n,q))
    prime_certificates[n]={'n_minus_1':ff,'witnesses':witnesses}

@lru_cache(None)
def exact_factors(C):
    ff={int(q):int(e) for q,e in S.factorint(C).items()}
    assert prod(q**e for q,e in ff.items())==C
    for q in ff:prove_prime(q)
    return ff

def factor_functions(x,m,c):
    if c==0:return {'xm1':x+m-1,'x1':x-1}
    if c==m:return ({'x':x,'x2':x-2} if m==2 else {'x':x,'x2':x-2,'xm2':x+m-2})
    out={'Q'+str(c):x*x+(m-3)*x+c-2*m+2}
    if c>=2:out.update({'x':x,'x2':x-2})
    if m-c>=2:out['x1']=x-1
    return out

@lru_cache(None)
def setup_case(N,r):
    X=N*r//2;f=2*r-2;b=CROSS_DEGREE;u=X-1-f;m=r-1
    vv=scalars(X,f,b);pairs=[numden(g) for g in vv]
    (gn,J),(cn,cd),(on,od),(cin,cid),(gin,gid),(un,ud),(dn,dd),(qn,qd),(wn,wd),_=pairs
    assert J.degree()==2
    JA,JB,JC=map(int,J.all_coeffs());discriminant=JB*JB-4*JA*JC
    assert discriminant>0 and isqrt(discriminant)**2!=discriminant
    x=S.cancel((vv[4]+(u+1)*vv[3]+(p-1)*vv[1])/vv[3])
    subsets={c:list(factor_functions(x,m,c)) for c in range(max(0,2*r-N),r)}
    ff={}
    for c in subsets:ff.update(factor_functions(x,m,c))
    labels=list(ff)
    pairs.extend(numden(S.cancel(ff[label])) for label in labels)
    fs=[gn,cd,od,cin,cid,ud,dd,qd,wn]+[pairs[i][0] for i in range(10,len(pairs))]
    cs=[bezout_const(J,z) for z in fs]
    fac=[exact_factors(C) for C in cs]
    primes=set().union(*(set(fa) for fa in fac))
    powers={}
    for ell in sorted(primes):
        g,c,o,ci,cd,ud,dd,qd,w,*v=[fa.get(ell,0) for fa in fac]
        vc=dict(zip(labels,v))
        BB=max(sum(vc[label] for label in subs) for subs in subsets.values())
        K=max(ud,dd,qd);R=max(c,o);CC=ci+BB
        cap=max(g,c,o,ci,cd,ud,dd,qd,w,*v,g+R,g+2*c+CC,g+(w+max(R,2*c+K+BB))//2)
        if cap:powers[ell]=cap
    return {'X':X,'f':f,'u':u,'pairs':pairs,'J':J,'fs':fs,'constants':cs,'factors':fac,'powers':powers,'labels':labels,'subsets':subsets,'x_pair':numden(x)}

def residue_kind(N,r,ell,xbar):
    """A proved obstruction to a nonzero global supported residue matrix.

    The clique-constant obstruction applies componentwise: a supporting
    component would have to be K_(r,r), while any other r-regular component
    needs at least r+1 vertices. Thus N!=2r and N<3r+1 exclude that option.
    """
    if r>=4 and N<2*r and ell%2:return 'dense'
    # Universal theorem: every nonzero odd-characteristic residue is
    # supported only on K_(r,r) components, at x=2-r. No local quadratic
    # resonance can survive the global symmetry/support equations.
    no_krr=N!=2*r and N<3*r+1
    if ell%2 and xbar and (xbar!=(2-r)%ell or no_krr):return 'nonzero_rigidity'
    if r>=4 and ell>2*r-4 and xbar==0:return 'triangle_equal'
    return None

def prune_case(N,r):
    data=setup_case(N,r)
    X,f,u=data['X'],data['f'],data['u'];b=CROSS_DEGREE;q=b+1
    pairs,J,fs,fac,powers=(data[k] for k in ('pairs','J','fs','factors','powers'))
    labels,subsets=data['labels'],data['subsets']
    xp,xq=data['x_pair'];data['pruning_gates']={}
    M1=b//gcd(b,X);M2=u//gcd(u,q);assert gcd(M1,M2)==1
    r0,M=map(int,crt([M1,M2],[1,0])) if M1*M2>1 else (0,1)
    allowed={}
    for l,cap in powers.items():
        vconst={ff:fa.get(l,0) for ff,fa in zip(fs,fac)}
        content=min(val(int(co),l) for co in J.all_coeffs());J0=J.exquo_ground(l**content);me=val(M,l)
        if me:
            jv=val(polyval(J0,r0),l)
            if jv<me:
                if jv+content>cap:return J,{},r0,M,False
                allowed[l]=[jv+content];continue
        exps=set()
        if content<=cap and (not me or polyval(J0,r0,l)!=0):exps.add(content)
        if cap<content:return J,{},r0,M,False
        if cap==content:
            if not exps:return J,{},r0,M,False
            allowed[l]=sorted(exps);continue
        roots=polyroots_mod_prime(J0,l)
        def plimits(poly,rr,E,e):
            v=polyval(poly,rr,l**E)
            if v:z=val(v,l);return z,z
            hi=vconst.get(poly,INF)
            if e<=hi:hi=INF
            return E,hi
        def exclude(rr,E,e):
            def lim(idx):
                A,B=pairs[idx];al,ah=plimits(A,rr,E,e);bl,bh=plimits(B,rr,E,e)
                return al-bh,ah-bl
            _,z=lim(0);z=min(z,plimits(pairs[0][0],rr,E,e)[1]-e)
            gam,_=lim(1);co,_=lim(2);ci,chi=lim(3)
            m0=min(lim(j)[0] for j in (5,6,7));w=lim(8)[1]
            # A unit reduced denominator certifies integral x on the whole
            # residue ball. The support theorem replaces every local loss
            # by zero; all interval inequalities below are conservative.
            xden=polyval(xq,rr,l)
            if xden:
                xbar=polyval(xp,rr,l)*pow(xden,-1,l)%l
                kind=residue_kind(N,r,l,xbar)
                if (kind and z<min(gam,co) and 2*gam-z>chi
                    and -2*z+min(min(gam,co),2*gam+m0)>w):
                    data['pruning_gates'][kind]=data['pruning_gates'].get(kind,0)+1
                    return True
            vc=dict(zip(labels,[max(0,lim(i)[1]) for i in range(10,len(pairs))]))
            BB=max(sum(vc[label] for label in subs) for subs in subsets.values())
            CC=chi+BB
            if not(z<min(gam,co) and 2*gam-z>CC):return False
            jj=m0-BB
            return -2*z+min(min(gam,co),2*gam+jj)>w
        mod=l
        for E in range(1,cap-content+1):
            e=content+E
            roots=[rr for rr in roots if (rr-r0)%(l**min(me,E))==0 and not exclude(rr,E,e)]
            if not roots:break
            if E>=me:exps.add(e)
            if E==cap-content:break
            out=[];der=J0.diff();too_many=False
            for rr in roots:
                v=polyval(J0,rr,mod*l)//mod;dv=polyval(der,rr,l)
                if dv:out.append(rr+mod*((-v*pow(dv,-1,l))%l))
                elif v%l==0:
                    if E<me:out.append(rr+mod*((r0-rr)//mod%l))
                    elif l*len(roots)>50000:too_many=True;break
                    else:out.extend(rr+mod*k for k in range(l))
            if too_many:exps.update(range(e+1,cap+1));break
            roots=out;mod*=l
        if not exps:return J,{},r0,M,False
        allowed[l]=sorted(exps)
    return J,allowed,r0,M,True

def local_gate(N,r,k,V,primes):
    X=N*r//2;f=2*r-2;u=X-1-f;a=k-1;b=CROSS_DEGREE;v0=(b+1)*k//u;m=r-1
    Go,c,co,ci,G,U,D,Q,W,_=V
    Lam=G+(u+1)*ci+a*c;x=Lam/ci
    for ell in primes:
        z=val(Go,ell);r0=min(val(b*c+v0*co,ell),val(co,ell));gamma=val(c,ell);alpha=val(ci,ell);lam=val(Lam,ell);m0=min(val(U,ell),val(D,ell),val(Q,ell))
        if lam<alpha:BB=0;CC=lam;fv={}
        else:
            fv={cc:{label:val(v,ell) for label,v in factor_functions(x,m,cc).items()} for cc in range(max(0,2*r-N),r)}
            BB=max(sum(vals.values()) for vals in fv.values());CC=alpha+BB
        lower=-2*z+min(r0,2*gamma+m0-BB)
        if z<r0 and 2*gamma-z>CC and lower>val(W,ell):
            return {'kind':'local','prime':ell,'z':z,'r0':r0,'gamma':gamma,'alpha':alpha,'lambda':lam,'m0':m0,'B':BB,'C':CC,'lower':lower,'Wval':val(W,ell),'local_valuations':fv}
    return None

def global_gate(N,r,k,V,primes):
    u=N*r//2-2*r+1;v0=(CROSS_DEGREE+1)*k//u
    Go,c,co,ci,G,U,D,Q,W,_=V
    Lam=G+(u+1)*ci+(k-1)*c;x=Lam/ci
    for ell in primes:
        if x.denominator%ell==0:continue
        xbar=x.numerator*pow(x.denominator,-1,ell)%ell
        kind=residue_kind(N,r,ell,xbar)
        if not kind:continue
        z=val(Go,ell);r0=min(val(CROSS_DEGREE*c+v0*co,ell),val(co,ell));gamma=val(c,ell);alpha=val(ci,ell)
        m0=min(val(U,ell),val(D,ell),val(Q,ell));lower=-2*z+min(r0,2*gamma+m0)
        if z<r0 and 2*gamma-z>alpha and lower>val(W,ell):
            return {'kind':kind,'prime':ell,'x_residue':xbar,'z':z,'r0':r0,'gamma':gamma,'alpha':alpha,'lambda':val(Lam,ell),'m0':m0,'B':0,'C':alpha,'lower':lower,'Wval':val(W,ell)}
    return None

def real_trace_gate(N,r,k,V):
    X=N*r//2;u=X-2*r+1
    Go,c,co,ci,Gi,U,D,Q,W,_=V
    eta=F(N-2*CROSS_DEGREE,N-2);v0=F((CROSS_DEGREE+1)*k,u);S0=X+u-1
    phi=(X*D+(u-1)*Q-X*u*U)/S0
    kap=c*c*(k-1)*eta*eta/(eta*(Go+CROSS_DEGREE*c)+v0*co*F(N,N-2)) if eta>0 else 0
    H=Gi+(k-1)*c+F(2*u*X,S0)*ci-kap
    margin=1-H*phi
    if margin>0:return {'kind':'real_trace','margin':str(margin),'H':str(H),'phi':str(phi)}
    return None

def run_case(N,r,enumerate_limit=0):
    start=time.time();data=setup_case(N,r)
    J,allowed,r0,M,ok=prune_case(N,r)
    raw=prod(v+1 for v in data['powers'].values());pruned=prod(len(es) for es in allowed.values()) if ok else 0
    report={'N':N,'r':r,'X':data['X'],'f':data['f'],'J_coefficients':[int(v) for v in J.all_coeffs()],
      'J_discriminant':int(S.discriminant(J.as_expr(),p)),
      'raw_divisors':raw,'pruned_divisors':pruned,'allowed_exponents':allowed,'raw_caps':data['powers'],
      'constants':data['constants'],'factorizations':data['factors'],'factor_labels':data['labels'],
      'local_factor_subsets':data['subsets'],'pruning_gates':data['pruning_gates'],
      'p_residue':r0,'p_modulus':M,'feasible_p':None,'remaining':None}
    if not ok:report.update({'integral_p_count':0,'feasible_p':[],'gates':[],'remaining':[]})
    elif enumerate_limit is None or pruned<=enumerate_limit:
        np,pp=candidates_fast(data['X'],data['f'],CROSS_DEGREE,J,allowed,r0,M,feasible,polyval)
        gates=[];remaining=[]
        for k in pp:
            V=evals(data['X'],data['f'],CROSS_DEGREE,k)
            den=V[0].denominator;primes=[ell for ell in allowed if den%ell==0]
            for ell in primes:
                while den%ell==0:den//=ell
            assert den==1
            gate=global_gate(N,r,k,V,primes) or local_gate(N,r,k,V,primes) or real_trace_gate(N,r,k,V)
            if gate:gates.append({'p':k,**gate})
            else:remaining.append(k)
        report.update({'integral_p_count':np,'feasible_p':pp,'gates':gates,'remaining':remaining})
    print(json.dumps({k:v for k,v in report.items() if k in ['N','r','X','raw_divisors','pruned_divisors','feasible_p','remaining']})+' seconds '+str(round(time.time()-start,3)),flush=True)
    return report

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--case',nargs=2,type=int)
    parser.add_argument('--enumerate-limit',type=int,default=0)
    parser.add_argument('--complete',action='store_true',help='enumerate every retained product and assert every resulting profile is excluded')
    parser.add_argument('--json',default='cone_linegraph_b3_probe63_output.json')
    args=parser.parse_args();rows=[]
    for N,r in ([args.case] if args.case else admissible_pairs(CROSS_DEGREE)):
        rows.append(run_case(N,r,None if args.complete else args.enumerate_limit))
        Path(args.json).write_text(json.dumps({'cases':rows,'prime_certificates':prime_certificates},indent=2,sort_keys=True)+'\n')
    if args.complete:
        assert all(row['remaining']==[] for row in rows)
        if not args.case:assert len(rows)==97
        kinds={}
        for row in rows:
            for gate in row['gates']:kinds[gate['kind']]=kinds.get(gate['kind'],0)+1
        summary={'complete':True,'settings':len(rows),
                 'implicit_divisor_products':sum(row['pruned_divisors'] for row in rows),
                 'integral_p':sum(row['integral_p_count'] for row in rows),
                 'feasible_p':sum(len(row['feasible_p']) for row in rows),
                 'gate_counts':kinds,'remaining':0,
                 'prime_certificates':len(prime_certificates),
                 'maximum_certified_prime':max(prime_certificates)}
        Path(args.json).write_text(json.dumps({'summary':summary,'cases':rows,'prime_certificates':prime_certificates},indent=2,sort_keys=True)+'\n')
        print('PASS: '+json.dumps(summary,sort_keys=True),flush=True)
    print('MAX_PRIME',max(prime_certificates),'PRIME_CERTIFICATES',len(prime_certificates),flush=True)
