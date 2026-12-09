from mesh_lastcut_agent15 import *
import sys
z=sp.Symbol('z')

def origin(v,params=()):return v.subs({x:0,**{s:0 for s in params}},simultaneous=True)
def canc(v):return sp.cancel(v)
def solve_linear(eqs, vs, params):
    if not vs:return []
    mat,b=sp.linear_eq_to_matrix([sp.expand(e) for e in eqs],vs)
    assert origin(mat.det(),params)!=0
    sol=mat.inv()*b
    return [canc(v) for v in sol]

def symbolic(m,verbose=False):
    out,eqs,blocks=reduce(m)
    values={};relations=[];pivots=[]
    for B in blocks:
        es=[canc((v-eqs[v]).subs(values,simultaneous=True)) for v in B]
        if all(sp.Poly(e,*B).total_degree()<=1 for e in es):
            sol=solve_linear(es,B,pivots)
            for v,s in zip(B,sol):
                assert origin(sp.fraction(s)[1],pivots)!=0 and origin(s,pivots)==0,(m,v,s)
                values[v]=s
            continue
        from itertools import combinations
        q=sp.Symbol('q'+str(len(pivots)))
        found=None
        for k in range(1,len(B)+1):
            for I in combinations(range(len(B)),k):
                i=I[0];v=B[i];rest=B[:i]+B[i+1:]
                repl=q-sum(B[j] for j in I[1:])
                rows=[es[j].subs(v,repl) for j in range(len(B)) if j!=i]
                if not rest or all(sp.Poly(e,*rest).total_degree()<=1 for e in rows):
                    residual=sum(es[j] for j in I).subs(v,repl)
                    found=(rest,rows,residual,v,repl);break
            if found:break
        if not found:raise ValueError(('no pivot',m,B,es))
        rest,rows,residual,v,repl=found
        sol=solve_linear(rows,rest,pivots+[q])
        pivots.append(q)
        vs=dict(zip(rest,sol));vs[v]=canc(repl.subs(vs,simultaneous=True))
        for v,s in vs.items():
            assert origin(sp.fraction(s)[1],pivots)!=0 and origin(s,pivots)==0,(m,v,s)
        E=canc(residual.subs(vs,simultaneous=True))
        P,D=sp.fraction(E)
        assert origin(D,pivots)!=0,(m,q,D)
        assert origin(P,pivots)==0 and origin(sp.diff(P,q),pivots)!=0,(m,P,q)
        Fs=sp.factor_list(P)[1]
        F=[f for f,k in Fs if origin(f,pivots)==0]
        assert len(F)==1,(m,F)
        P=F[0]
        relations.append(P)
        values.update(vs)
        if verbose:print('relation',P,'degrees',sp.Poly(P,q).degree(),flush=True)
    expr=canc(out.subs(values,simultaneous=True))
    return pivots,relations,expr,values

import json

def mul(a,b,N):
    out=[0]*(N+1)
    for i,c in enumerate(a):
        for j,d in enumerate(b[:N-i+1]):out[i+j]+=c*d
    return out

def val(P,h,N=5):
    a=[0]+[sum(c*2**k for k,c in hist) for hist in h[:N]]
    Q=sp.Poly(P.subs(t,2),x,z,domain=sp.QQ)
    if Q.is_zero:return None
    pw=[[1]+[0]*N]
    for i in range(Q.degree(z)):pw.append(mul(pw[-1],a,N))
    ans=[0]*(N+1)
    for (i,j),c in Q.terms():
        if i<=N:
            for k,v in enumerate(pw[j][:N-i+1]):ans[k+i]+=c*v
    return next((i for i,c in enumerate(ans) if c),None)

def cert(m,h):
    qs,rels,out,vals=symbolic(m)
    assert len(qs)<=3 and all(sp.degree(R,q)<=4 for q,R in zip(qs,rels))
    P,D=sp.fraction(canc(z-out));assert origin(D,qs)!=0
    for q,R in reversed(list(zip(qs,rels))):
        if q in P.free_symbols:P=sp.resultant(P,R,q)
        assert P!=0
    K=sp.QQ.frac_field(x,t)
    F=sp.factor_list(sp.Poly(P,z,domain=K))[1]
    F=[f.monic().as_expr() for f,k in F]
    possible=[f for f in F if val(sp.fraction(canc(f))[0],h) is None]
    assert len(possible)==1,(m,F,possible)
    f=possible[0];primitive=sp.fraction(canc(f))[0]
    assert val(primitive,h) is None
    d=val(sp.diff(primitive,z),h)
    if m not in (22,28) and d is None:print("large derivative",m,flush=True)
    return dict(mask=m,pivots=len(qs),degree=int(sp.degree(f,z)),d=d,poly=str(f),nf=len(F))

if __name__=='__main__':
    groups,h=brute(); reps=[sorted(set(map(orb,g))) for g in groups]
    expected='0;1;2;3,18;4;5;6;7,13;10;11;12;14;15,71;16;17;19;20;21;22,28;23,263,269;26;27,43;29;30;31,47,103,107,109,327;33;34;35,41;37,97;38;39,45,54,60,99,105,114;40;42;44;46;49,259;50,56;51,57;53,113;55,121,295,301,355;58;59;61,115;62,122;63,123,359,365;68;69;70;78;79;84;85;86;87,271;94;95,111,335;98;101,325;102;106;108;110;117;118,124,167,173;119,125,183,303,363;126,175,231;127,191,367;161;163;165;170;171;174;177;179;181;186;187;189;190;229;238;239,351;245,287,343;247,319,375,379,381,431;254;255,383,447,495;257;261;267;273;275;277;279,285;283;291,297;299;307,313;311,317,371;315,427;341;443;511'
    assert reps==[list(map(int,g.split(','))) for g in expected.split(';')]
    alg=lambda m:any(flags(m)[2:4])
    assert len(groups)==103 and sum(alg(g[0]) for g in groups)==59
    assert len(set(map(orb,range(512))))==168 and sum(alg(m) for m in range(512))==396
    assert all(len(set(alg(m) for m in g))==1 for g in groups)
    assert [g for g in reps if len(g)>1 and not alg(g[0])]==[[37,97],[101,325]]
    lookup={m:i for i,g in enumerate(groups) for m in g}
    same=[m for m in range(512) if lookup[m]==lookup[transform(m,lambda a,b:(a,2-b))]]
    assert len(same)==124 and len({lookup[m] for m in same})==31 and len({lookup[m] for m in same if alg(m)})==20
    ms=sorted(set(m for g in reps if len(g)>1 for m in g if alg(m)))
    if len(sys.argv)>1 and sys.argv[1]=='report':
        data={c['mask']:c for line in open('mesh-resultants-agent15.jsonl') for c in [json.loads(line)]}
        assert set(ms)<=set(data); data={m:data[m] for m in ms}
        dc=Counter();dm=Counter();dr=Counter()
        for g in reps:
            if len(g)==1 or not any(flags(g[0])[2:4]):continue
            cs=[data[m] for m in g];polys=[c['poly'] for c in cs]
            assert all(p==polys[0] for p in polys),g
            if g==[22,28]:
                assert reduce(22)[:2]==reduce(28)[:2]
            elif len(g)>1:assert all(c['d'] is not None and c['d']<=4 for c in cs),g
            d=cs[0]['degree'];dc[d]+=1;dr[d]+=len(g);dm[d]+=sum(sum(orb(i)==m for i in range(512)) for m in g)
            print('class',g,'degree',d,'derivative',max((c['d'] if c['d'] is not None else 99) for c in cs))
        print('degrees classes',dc,'orbit reps',dr,'masks',dm,'pivots',Counter(c['pivots'] for c in data.values()),'factors',Counter(c['nf'] for c in data.values()),'derivatives',Counter(c['d'] for c in data.values()))
    else:
        start,end=map(int,sys.argv[1:3]);print(len(ms),'representatives',flush=True)
        for m in ms[start:end]:
            try:
                c=cert(m,h[m]);print(m,c['degree'],c['d'],c['pivots'],c['nf'],flush=True)
                with open('mesh-resultants-agent15.jsonl','a') as f:f.write(json.dumps(c)+'\n')
            except Exception as e:print('ERROR',m,repr(e),flush=True);raise
