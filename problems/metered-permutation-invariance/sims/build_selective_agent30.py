#!/usr/bin/env python3
"""Symmetric signed weighted selective-batch transfer, with exact resume.

Usage: build_selective_agent30.py <archive> <output.cpp>
Requires the pinned A13 builder and header adjacent to this script. The
output header is written beside output.cpp and included by basename.
"""
import hashlib, pathlib, subprocess, sys
base=pathlib.Path(__file__).resolve().parent
archive=pathlib.Path(sys.argv[1]).resolve();out=pathlib.Path(sys.argv[2]).resolve()
def pin(path,sha):
    s=path.read_bytes()
    assert hashlib.sha1(b'blob '+str(len(s)).encode()+b'\0'+s).hexdigest()==sha,path
pin(base/'build_selective_agent13.py','45276be72403cec32ac2933b5ab0cc66849c7e05')
pin(base/'gap_mass_agent13.hpp','5531abb90c52922b686f24604750f3f187f478bf')
subprocess.run([sys.executable,str(base/'build_selective_agent13.py'),str(archive),str(out)],check=True)
s=out.read_text();h=(base/'gap_mass_agent13.hpp').read_text()
def replace(txt,a,b):
    assert txt.count(a)==1,(a[:120],txt.count(a));return txt.replace(a,b)
# E13 is the exact positive dyadic gauge (ceil of the proposed real gauge).
# For positive f normalize by a ceiling of the MAXIMAL order factor,
# hence W <= 1; for negative f use a floor of the MINIMAL, hence W >= 1.
h=replace(h,'WN13[S].assign(P[b][l],INT64_MAX);','WN13[S].assign(P[b][l],sgn>0?0:INT64_MAX);')
h=replace(h,'I w=i13(prod/den);\n                assert(w>WK13/4);\n                WN13[S][ori]=min(WN13[S][ori],w);','I w=i13(sgn>0?ceil13(prod,den):prod/den);\n                assert(w>WK13/4);\n                WN13[S][ori]=sgn>0?max(WN13[S][ori],w):min(WN13[S][ori],w);')
# Directed nonnegative mass rounding: DOWN for positive coefficients,
# UP for negative coefficients. All factors nonnegative; all denominators
# positive. The raw literal weighted mass table is exact for both signs.
h=replace(h,'// Scaled positive masses. All rounding is UP; negative dot products are\n// therefore lower bounds on the signed classical mass (upper count bounds).\nstatic Z mulMass13(Z a,Z b){return (ceil13((Z)a*b,MS13));}',
'''// All weighted mass rounding is directed for the sign of the coefficient.
static Z massRound30(Z a,Z b){assert(a>=0&&b>0);return sgn>0?a/b:ceil13(a,b);}
static Z mulMass13(Z a,Z b){return massRound30(a*b,MS13);}''')
h=replace(h,'ceil13(MS13*mw13(O,S,ori,1),pow13(WK13,b-1)*WN13[S][ori])','massRound30(MS13*mw13(O,S,ori,1),pow13(WK13,b-1)*WN13[S][ori])')
h=replace(h,'ceil13(MS13*mw13(O,S,ori,1),pow13(WK13,pop(S)))','massRound30(MS13*mw13(O,S,ori,1),pow13(WK13,pop(S)))')
h=replace(h,'ceil13(MS13*exact,pow13(WK13,r))','massRound30(MS13*exact,pow13(WK13,r))')
# Optional exact site-gauge array, with printed pin in the log. Named low
# positions remain neutral. Accept only the same certified factor range.
h=replace(h,'for(int y=0;y<L;y++)c[y]=10000;','''if(const char* g=getenv("GAUGE")){
        istringstream in(g);int z;char sep;
        for(int y=0;y<n;y++){assert(in>>z);assert(9000<=z&&z<=11000);c[y]=z;
            if(y+1<n){assert(in>>sep);assert(sep==',');}}
        assert(!(in>>sep));
    }
    for(int y=0;y<L;y++)c[y]=10000;
    cout<<"GAUGE30";for(int y=0;y<n;y++)cout<<" "<<c[y];cout<<"\\n";''')
s=replace(s,'#include "gap_mass_agent13.hpp"','#include "gap_mass_agent30.hpp"')
s=replace(s,'assert(f[i]<0);x[i]=floor13','assert(sgn*f[i]>0);x[i]=floor13')
s=replace(s,'assert(x[i]<0);g[i]=floor13','assert(sgn*x[i]>0);g[i]=floor13')
s=replace(s,'assert(H>=0&&(sw<0||(sgn<0&&sw%t==0)));','assert(H>=0&&(sw<0||sw%t==0));')
s=replace(s,'assert(!weighted13&&sgn<0&&h%t==0&&mx<0);\n            // Each normalized order factor is >=1. Lifting a negative\n            // coefficient at the switch can only decrease the signed bound.',
'''assert(!weighted13&&h%t==0&&sgn*mn>0&&sgn*mx>0);
            // With max/ceil for positive and min/floor for negative,
            // lifting the signed coefficient cannot increase its value.''')
# Resume ONLY an exact same-projection, unweighted, full-cycle anchor,
# with externally recorded total scale. Initial anchor file and output
# anchor must be distinct; never overwrite the sole checkpoint.
s=replace(s,'cpp_int scale=1,cyc=1;saveV();\n    for(int h=0;h<H;){',
'''cpp_int scale=1,cyc=1;int h0=0;
    if(const char* src=getenv("INIT")){
        const char* hs=getenv("H0"),* ps=getenv("INITSCALE");
        assert(hs&&ps&&string(src)!=anchorpath());h0=atoi(hs);
        assert(h0>=0&&h0%t==0&&h0<=H&&(sw<0||sw>=h0));scale=cpp_int(ps);assert(scale>0);
        FILE* fi=fopen(src,"rb");assert(fi&&fread(vals.v.data(),3,N,fi)==N&&fgetc(fi)==EOF);fclose(fi);
        mn=CAP;mx=-CAP;
        for(U j=0;j<N;j++){I x=vals.get(j);assert(sgn*x>0&&abs(x)<=CAP);mn=min(mn,x);mx=max(mx,x);}
        cout<<"RESUME30 h="<<h0<<" scale="<<scale<<" min="<<mn<<" max="<<mx<<"\\n";
    }
    saveV();
    for(int h=h0;h<H;){''')
# Comparison operands are strictly < 2^23, so products < 2^46.
s=replace(s,'(Z)x*res.second<(Z)res.first*y:(Z)x*res.second>(Z)res.first*y','x*res.second<res.first*y:x*res.second>res.first*y')
# The initial lower sentinel INT64_MAX would overflow the optimized
# comparison. Use CAP+1 instead: every actual ratio is <=CAP.
s=replace(s,'make_pair(INT64_MAX,1L)','make_pair(CAP+1,1L)')
# Cache directed normalized weighted masses: the table index is unchanged
# and each entry is exactly the same integer as the old on-demand divide.
h=replace(h,'static Z fullMass13(Q O,Q S,int ori){\n    if(!weighted13)return (mw13(O,S,ori,0));\n    int b=pop(S);assert(b>0);\n    return (massRound30(MS13*mw13(O,S,ori,1),pow13(WK13,b-1)*WN13[S][ori]));\n}\nstatic Z prefixMass13(Q O,Q S,int ori){\n    if(!weighted13)return (mw13(O,S,ori,0));\n    return (massRound30(MS13*mw13(O,S,ori,1),pow13(WK13,pop(S))));\n}',
'''static vector<vector<U>> FULL30,PREFIX30;
static void cacheMass30(){
    FULL30.resize(ALL+1);PREFIX30.resize(ALL+1);
    for(int b=1;b<=maxb;b++){
        #pragma omp parallel for schedule(dynamic,8)
        for(U j=0;j<C[n][b];j++){
            Q S=comb[b][j];auto &g=GM13[S];U len=g.tab[1].size();assert(len==WN13[S].size()*g.rad);
            auto &full=FULL30[S],&pref=PREFIX30[S];full.resize(len);pref.resize(len);
            Z den=pow13(WK13,b-1);
            for(U i=0;i<len;i++){
                full[i]=u13(massRound30(MS13*g.tab[1][i],den*WN13[S][i/g.rad]));
                pref[i]=u13(massRound30(MS13*g.tab[1][i],den*WK13));
            }
            vector<Z>().swap(g.tab[1]);
        }
    }
}
static Z fullMass13(Q O,Q S,int ori){
    if(!weighted13)return mw13(O,S,ori,0);
    return FULL30[S][(U)ori*GM13[S].rad+signature13(S,O)];
}
static Z prefixMass13(Q O,Q S,int ori){
    if(!weighted13)return mw13(O,S,ori,0);
    return PREFIX30[S][(U)ori*GM13[S].rad+signature13(S,O)];
}''')
# Old suffixes are grouped by their ordered code. Its literal prefix
# factor and the frozen mass are identical for every new-prefix profile.
# Retain the exact previous rounding order; only eliminate repetitions.
a=h.index('    for(U j=0;j<pl.states[r].size();j++){',h.index('static Z dotSplit13'))
b=h.index('    return sum;\n}',a)
h=h[:a]+'''    int lastold=-1;Q occ=0;Z base=0;
    for(U j=0;j<pl.states[r].size();j++){
        auto v=pl.states[r][j];
        if(v.old!=lastold){
            lastold=v.old;occ=0;Q ox=0;Z exact=1;
            for(int a=0;a<r;a++){
                int x=(v.old>>(4*a))&15;Q y=1u<<loc[x];exact*=gap13(y,occ);
                if(weighted13)exact*=E13[pl.b-r+a][loc[x]];
                occ|=y;ox|=1u<<x;
            }
            Z w=weighted13?massRound30(MS13*exact,pow13(WK13,r)):exact;
            if(fm[ox]==-1)fm[ox]=frozenMass13(slot,m,o,occ);
            base=combineMass13(w,fm[ox]);
        }
        Z w=combineMass13(base,prefixMass13(occ|frozen,dep(v.p.mask,pool),v.p.ori));
        sum+=w*f[j];
    }
'''+h[b:]
s=replace(s,'if(getenv("MASSCHECK")){checkMass13();if(H==0)return 0;}','if(getenv("MASSCHECK")){checkMass13();if(H==0)return 0;}\n    if(mass&&makeWeighted)cacheMass30();')
# Exact 64-bit unweighted specialization: every intermediate is a sum
# of at most n^b signed CAP terms (n<=17,b<=4, CAP<2^23), < 2^40.
s=replace(s,'    if(!weighted13)copy(f,f+K,x);\n    else for(int i=0;i<K;i++){','''    if(!weighted13){
        copy(f,f+K,x);
        for(int r=1;r<=b;r++){
            if(r==b)fill(y,y+K,INT64_MAX);
            for(const auto &gr:groups[r]){
                I base=0,z[12];int gg[12];
                for(int i=0;i<d;i++){
                    z[i]=x[gr.in[i]];gg[i]=(i+1<d?loc[gr.loc[i+1]]:n)-loc[gr.loc[i]];
                    base+=gg[i]*z[i];
                }
                for(int i=0;i<d;i++){
                    I v=base+gg[i]*((i?z[i-1]:0)-z[i]);int p=gr.out[i];
                    if(r==b)y[p]=min(y[p],v);else y[p]=v;
                }
            }
            swap(x,y);if(r<b)part(r,x);
        }
        copy(x,x+K,g);return;
    }
    for(int i=0;i<K;i++){''')
# All terminal profiles with identical spatial mask are contiguous, and
# rankstate's only dependence on active orientation is ori * suffixCount.
# Compute the expensive global rank once per mask; optional literal rank
# assertion for exhaustive small regression.
s=replace(s,'''                for(int j=0;j<pl.K;j++){
                    const auto&p=pl.terminal[j];m[slot]=dep(p.mask,a);o[slot]=p.ori;
                    rr[j]=rankstate(m,o);f[j]=vals.get(rr[j]);assert(sgn*f[j]>0);
                }''','''                int preL=L,preH=n-L;
                for(int j=0;j<slot;j++){preL-=pop(m[j]&LOW);preH-=pop(m[j]&HIGH);}
                Q lastmask=~Q(0);U baseRank=0,stride=0;
                for(int j=0;j<pl.K;j++){
                    const auto&p=pl.terminal[j];
                    if(p.mask!=lastmask){
                        assert(p.ori==0);lastmask=p.mask;m[slot]=dep(p.mask,a);o[slot]=0;
                        baseRank=rankstate(m,o);int x=pop(m[slot]&LOW);
                        stride=dp[B][slot+1][preL-x][preH-b+x];
                    }
                    rr[j]=baseRank+(U)p.ori*stride;assert(rr[j]<N);
                    if(rankcheck30){o[slot]=p.ori;assert(rr[j]==rankstate(m,o));}
                    f[j]=vals.get(rr[j]);assert(sgn*f[j]>0);
                }''')
s=replace(s,'    bool mass=!getenv("NOMASS"),makeWeighted=sw>=0;','''    bool mass=!getenv("NOMASS"),makeWeighted=sw>=0;
    bool rankcheck30=getenv("RANKCHECK")!=nullptr;''')
# Bound mass work to a designated interval, with the original default.
s=replace(s,'bool dot=mass&&t+h+b-1>=startDot;','bool dot=mass&&t+h+b-1>=startDot&&(!getenv("ENDDOT")||t+h<=atoi(getenv("ENDDOT")));')
(out.parent/'gap_mass_agent30.hpp').write_text(h);out.write_text(s)
