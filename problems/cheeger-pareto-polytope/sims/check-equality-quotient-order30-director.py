#!/usr/bin/env python3
"""Exact order-30 physical equality-quotient certificate.

Generation uses SciPy only to propose rational duals.  The default replay uses
the Python standard library and checks every coefficient with integers.
The four equality leaves are those of the pinned prior A57 equality analysis.
"""
import argparse, hashlib, itertools, json, math, re
from fractions import Fraction
from pathlib import Path

ABC='ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'
MS=range(1,16)
U=32767
V=[(0,a) for a in MS]+[(1,a) for a in MS]+[(2,a,b) for a,b in itertools.combinations(MS,2)]
LEAVES=(41,44,46,48)
HIGH=(7,11,13,14,15)
FREE=((2,9,15),(2,10,15),(2,12,15))
SOURCE_SHA='b09ca09fd06ab47733f90bfaf7d8f81cd7733d5fab60d04554a6c152abf2cd14'
def req(q,msg):
    if not q:raise ValueError(msg)
def mask(f):return sum(1<<(a-1) for a in MS if f(a))
def bit(s,a):return (s>>(a-1))&1
S=[mask(lambda a:a&(1<<i)) for i in range(4)]
KNOWN=S+[U-(S[i]|S[j]) for i,j in itertools.combinations(range(4),2)]+[S[i]|(S[j]&S[k]) for i in range(4) for j,k in itertools.combinations([a for a in range(4) if a!=i],2)]+[mask(lambda a:a.bit_count()>=3)]
def n(v):return int(v[0]==0)
def m(v):return int(v[0]==1)
def nc(s,v):return bit(s,v[1]) if v[0]==0 else 0
def mc(s,v):return bit(s,v[1]) if v[0]==1 else 0
def cc(s,v):return bit(s,v[1])^bit(s,v[2]) if v[0]==2 else 0
def row(t,s):
    if t==0:return [2*(cc(s,v)-nc(s,v)) for v in V]
    if t==1:return [2*(cc(s,v)-mc(s,v)) for v in V]
    req(t==2,'row type')
    return [n(v)-2*nc(s,v) for v in V]
def tight(i):return [cc(S[i],v)-mc(S[i],v) for v in V]
def unit(k):return [int(j==k) for j in range(len(V))]
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def add_rows(rows,terms):
    out=[0]*len(V)
    for j,w in terms:
        req(0<=j<len(rows) and isinstance(w,int),'term index/type')
        for k,x in enumerate(rows[j]):out[k]+=w*x
    return out
def parsed(source,duals):
    req(hashlib.sha256(source).hexdigest()==SOURCE_SHA,'wrong pinned original source')
    s=source.decode()
    cuts=json.loads(re.search(r'def cutDict : Array Nat := #(\[[^\n]+\])',s)[1])
    tree=json.loads(re.search(r'def preorder : List Int := (\[[^\n]+\])',s)[1])
    packed=re.findall(r'"([A-Za-z0-9+/]+)"',s.split('def packedRows : List String := [')[1].split('\n]')[0])
    it=iter(tree);paths={}
    def rec(path):
        q=next(it)
        if q<0:paths[-q-1]=path;return
        rec(path+[q]);rec(path+[U-q])
    rec([])
    req(next(it,None) is None,'unconsumed tree')
    data={a[0]:a for a in json.loads(duals)}
    return cuts,packed,paths,data
def face(leaf,p):
    cuts,packed,paths,data=p
    z=packed[leaf];a=[64*ABC.index(x)+ABC.index(y) for x,y in zip(z[::2],z[1::2])]
    den,B,*rest=a;z=rest[:4]
    req(den>0 and 5*B==4*den,'not an equality leaf')
    terms=[(t%3,cuts[t//3],w) for t,w in zip(rest[4::2],rest[5::2])]
    def adm(s):return 0<s<U and any(s&k==s for k in KNOWN+paths[leaf])
    req(all(w>0 and adm(s) for t,s,w in terms),'invalid inherited cut')
    tr=[tight(j) for j in range(4)]
    rr=[row(t,s) for t,s,w in terms]
    slack=[2*den*m(v)-B*n(v)-sum(w*r[k] for r,(t,s,w) in zip(rr,terms))+2*sum(w*r[k] for r,w in zip(tr,z)) for k,v in enumerate(V)]
    req(min(slack)>=0,'inherited certificate negative')
    E=tr+rr+[[5*m(v)-2*n(v) for v in V]]
    rawE=E[:]
    E += [unit(k) for k,x in enumerate(slack) if x>0]
    entry=data[leaf]
    req(entry[1]=='divisible' and len(entry)==4,'wrong inherited equality data')
    for j,(d,A,Q) in enumerate(entry[2:]):
        req(d>0 and all(w>0 and adm(s) for t,s,w in A),'bad inherited dual')
        target=[(1 if j==0 else -1)*(15*int(v==(0,1))-2*n(v)) for v in V]
        ar=[row(t,s) for t,s,w in A]
        extra=[d*target[k]-sum(w*r[k] for r,(t,s,w) in zip(ar,A))-sum(w*rawE[l][k] for l,w in Q) for k in range(len(V))]
        req(all(slack[k]>0 or x>=0 for k,x in enumerate(extra)),'inherited equality dual negative')
        E+=ar
        E += [unit(k) for k,x in enumerate(extra) if slack[k]==0 and x>0]
    return E
def targets():
    out=[]
    for a in MS:
        if a.bit_count()<=2:
            q=2 if a.bit_count()==1 else 1
            out.append((str(a),[15*int(v==(0,a))-q*n(v) for v in V]))
    out.append(('high',[15*int(v[0]==0 and v[1] in HIGH)-n(v) for v in V]))
    return out
def physical(leaf,high,p):
    sizes={a:(4 if a.bit_count()==1 else 2 if a.bit_count()==2 else 0) for a in MS}
    for a in high:sizes[a]+=1
    cells=[a for a in MS if sizes[a]]
    R=[]
    for bm in range(1,1<<len(cells)):
        chosen=[cells[j] for j in range(len(cells)) if bm>>j&1]
        if sum(sizes[a] for a in chosen)>15:continue
        s=sum(1<<(a-1) for a in chosen)
        R.extend([row(0,s),row(1,s)])
    E=face(leaf,p);b=[0]*len(E)
    for a in MS:E.append(unit(V.index((0,a))));b.append(sizes[a])
    for k,v in enumerate(V):
        if v[0]==1 and not sizes[v[1]] or v[0]==2 and (not sizes[v[1]] or not sizes[v[2]]):
            E.append(unit(k));b.append(0)
    return R,E,b,sizes
def rational_pack(A,E):
    aa=[Fraction(float(x)).limit_denominator(10000000) for x in A]
    ee=[Fraction(float(x)).limit_denominator(10000000) for x in E]
    d=math.lcm(*(x.denominator for x in aa+ee))
    return {'denominator':d,'inequalities':[[i,int(x*d)] for i,x in enumerate(aa) if x],'equalities':[[i,int(x*d)] for i,x in enumerate(ee) if x]}
def check_dual(cert,R,E,b,target=None,value=None):
    d=cert['denominator'];req(isinstance(d,int) and d>0,'dual denominator')
    req(all(w>0 for i,w in cert['inequalities']),'nonpositive inequality coefficient')
    a=add_rows(R,cert['inequalities']);e=add_rows(E,cert['equalities'])
    rhs=dot([w for i,w in cert['equalities']],[b[i] for i,w in cert['equalities']])
    if target is None:
        req(rhs>0 and all(x+y<=0 for x,y in zip(a,e)),'invalid infeasibility dual')
    else:
        req(rhs==d*value and all(d*t-x-y>=0 for t,x,y in zip(target,a,e)),'invalid bound dual')
    return rhs
def modrank(rows,prime=1000003):
    A=[[x%prime for x in row] for row in rows];rank=0
    for col in range(len(V)):
        k=next((k for k in range(rank,len(A)) if A[k][col]),None)
        if k is None:continue
        A[rank],A[k]=A[k],A[rank]
        inv=pow(A[rank][col],-1,prime)
        A[rank]=[(x*inv)%prime for x in A[rank]]
        for k in range(rank+1,len(A)):
            q=A[k][col]
            if q:A[k]=[(x-q*y)%prime for x,y in zip(A[k],A[rank])]
        rank+=1
        if rank==len(V):break
    return rank
def generate(p):
    import numpy as np
    import sympy as sp
    from scipy.optimize import linprog
    result={'shape':[],'cases':[]}
    for leaf in LEAVES:
        E=face(leaf,p);ts=targets()
        mat=sp.Matrix(E).T;aug=mat.row_join(sp.Matrix([t for name,t in ts]).T)
        rr,piv=aug.rref()
        req(all(q<len(E) for q in piv),'shape target is not implied')
        coeff=[]
        for k,(name,target) in enumerate(ts):
            w=[sp.Rational(0)]*len(E)
            for j,q in enumerate(piv):w[q]=rr[j,len(E)+k]
            d=math.lcm(*(int(x.q) for x in w));terms=[[j,int(x*d)] for j,x in enumerate(w) if x]
            req(add_rows(E,terms)==[d*x for x in target],'bad shape reconstruction')
            coeff.append({'target':name,'denominator':d,'equalities':terms})
        result['shape'].append({'leaf':leaf,'certificates':coeff})
        for high in itertools.combinations_with_replacement(HIGH,2):
            R,E,b,sizes=physical(leaf,high,p)
            ra=np.array(R,dtype=float);ea=np.array(E,dtype=float);ba=np.array(b,dtype=float)
            zero=np.zeros(len(V));bounds=(0,None)
            r=linprog(zero,A_ub=-ra,b_ub=np.zeros(len(R)),A_eq=ea,b_eq=ba,bounds=bounds,method='highs')
            case={'leaf':leaf,'high':list(high)}
            if not r.success:
                req(r.status==2,'unexpected solver status')
                aa=np.vstack([-ra,ea,-ea]);bb=np.concatenate([np.zeros(len(R)),ba,-ba])
                aa=np.column_stack([aa,-np.ones(len(aa))]);c=np.r_[zero,1.]
                phase=linprog(c,A_ub=aa,b_ub=bb,bounds=bounds,method='highs')
                req(phase.success and phase.fun>1e-8,'failed phase-I separation')
                y=phase.ineqlin.marginals
                cert=rational_pack(-y[:len(R)],y[len(R):len(R)+len(E)]-y[len(R)+len(E):])
                check_dual(cert,R,E,b)
                case.update(kind='excluded',certificate=cert)
            else:
                req(high==(15,15) and leaf in (41,46,48),'unexpected physical survivor')
                certs=[]
                for v in FREE:
                    for sign in (1,-1):
                        target=[sign*int(w==v) for w in V]
                        q=linprog(np.array(target,dtype=float),A_ub=-ra,b_ub=np.zeros(len(R)),A_eq=ea,b_eq=ba,bounds=bounds,method='highs')
                        req(q.success,'bound failed')
                        cert=rational_pack(-q.ineqlin.marginals,q.eqlin.marginals)
                        check_dual(cert,R,E,b,target,2*sign)
                        certs.append({'variable':list(v),'sign':sign,'certificate':cert})
                req(modrank(E+[unit(V.index(v)) for v in FREE])==len(V),'quotient not unique')
                case.update(kind='quotient',certificates=certs,uniqueness_prime=1000003)
            result['cases'].append(case)
            print('generated',leaf,high,case['kind'],flush=True)
    return result
def verify(data,p):
    req([c['leaf'] for c in data['shape']]==list(LEAVES),'shape leaf list')
    for item in data['shape']:
        E=face(item['leaf'],p);ts=targets()
        req(len(item['certificates'])==len(ts),'shape target count')
        for cert,(name,target) in zip(item['certificates'],ts):
            req(cert['target']==name,'shape target order')
            req(cert['denominator']>0 and add_rows(E,cert['equalities'])==[cert['denominator']*x for x in target],'shape identity')
    expected=[(leaf,high) for leaf in LEAVES for high in itertools.combinations_with_replacement(HIGH,2)]
    req([(c['leaf'],tuple(c['high'])) for c in data['cases']]==expected,'physical case coverage')
    excluded=0;survived=0
    for case in data['cases']:
        R,E,b,sizes=physical(case['leaf'],case['high'],p)
        if case['kind']=='excluded':
            check_dual(case['certificate'],R,E,b);excluded+=1
        else:
            req(case['kind']=='quotient' and tuple(case['high'])==(15,15) and case['leaf'] in (41,46,48),'unexpected quotient case')
            certs=case['certificates']
            req([(tuple(c['variable']),c['sign']) for c in certs]==[(v,s) for v in FREE for s in (1,-1)],'bound coverage')
            for cert in certs:
                v=tuple(cert['variable']);sgn=cert['sign'];target=[sgn*int(w==v) for w in V]
                check_dual(cert['certificate'],R,E,b,target,2*sgn)
            req(case['uniqueness_prime']==1000003,'unexpected modular rank prime')
            req(modrank(E+[unit(V.index(v)) for v in FREE])==len(V),'quotient rank failure')
            witness=[]
            for v in V:
                if v[0]==0:x=sizes[v[1]]
                elif v[0]==1:x=12*int(v[1]==15)
                else:
                    a,c=v[1:]
                    x=2*int((a.bit_count()==1 and c.bit_count()==2 and a&c==a) or (a.bit_count()==2 and c==15))
                witness.append(x)
            req(all(dot(e,witness)==z for e,z in zip(E,b)),'candidate quotient fails equalities')
            req(all(dot(r,witness)>=0 for r in R),'candidate quotient fails union cuts')
            req(all(witness[V.index(v)]==2 for v in FREE),'candidate free values')
            survived+=1
    req((excluded,survived)==(57,3),'unexpected totals')
    return {'shape_identities':44,'physical_cases':60,'excluded':excluded,'unique_quotient_leaves':survived,'bound_duals':18,'variables':len(V)}
def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--source',type=Path,required=True)
    parser.add_argument('--prior-duals',type=Path,required=True)
    parser.add_argument('--certificate',type=Path,required=True)
    parser.add_argument('--generate',action='store_true')
    a=parser.parse_args();source=a.source.read_bytes();duals=a.prior_duals.read_bytes();p=parsed(source,duals)
    if a.generate:
        data=generate(p)
        data['source_sha256']=hashlib.sha256(source).hexdigest();data['prior_duals_sha256']=hashlib.sha256(duals).hexdigest()
        a.certificate.write_text(json.dumps(data,separators=(',',':'))+'\n')
    data=json.loads(a.certificate.read_text())
    req(data['source_sha256']==hashlib.sha256(source).hexdigest(),'certificate source pin')
    req(data['prior_duals_sha256']==hashlib.sha256(duals).hexdigest(),'certificate dual pin')
    print('PASS',json.dumps(verify(data,p),sort_keys=True))
if __name__=='__main__':main()
