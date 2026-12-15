#!/usr/bin/env python3
"""Build a high-precision exact signed selective-batch transfer from A15."""
import hashlib, pathlib, sys, tarfile
p=pathlib.Path(sys.argv[1])
raw=p.read_bytes()
assert hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()=="30306594bb0712f58bf440e4d89f4045b2935b69"
with tarfile.open(p,"r:gz") as a:
    s=a.extractfile("./selbatch15mass.cpp").read().decode()
def replace(a,b):
    global s
    assert s.count(a)==1, a[:160]
    s=s.replace(a,b)
replace("#include <omp.h>","#include <omp.h>\n#include <unistd.h>\n#include <fcntl.h>")
replace("vector<int16_t> vals;",r"""
struct Packed24 {
    vector<uint8_t> v;
    void resize(U n){assert(n<=SIZE_MAX/3);v.resize(3*n);}
    static int decode(const uint8_t*p){
        unsigned x=unsigned(p[0])|(unsigned(p[1])<<8)|(unsigned(p[2])<<16);
        return (x&0x800000)?int(x)-0x1000000:int(x);
    }
    int get(U j)const{return decode(v.data()+3*j);}
    void set(U j,I x){
        assert(-8388608<=x&&x<=8388607);
        unsigned y=(unsigned)x;uint8_t*p=v.data()+3*j;
        p[0]=y;p[1]=y>>8;p[2]=y>>16;
    }
} vals;
""")
replace("constexpr I CAP=32760;","constexpr I CAP=8388600;")
# Preserve exact state ranking and block plans from the pinned source.
a=s.index(" template<class F> void apply(")
b=s.index("\n};\nPlan* plans",a)
s=s[:a]+" template<class F> void apply(Q pool,const I* f,I* g,I* x,I* y,F part)const;"+s[b:]
a=s.index("const char* anchorpath()")
s=s[:a]+r"""
#include "gap_mass_agent13.hpp"

template<class F> void Plan::apply(Q pool,const I* f,I* g,I* x,I* y,F part)const{
    int loc[24],l0=0;
    for(Q v=pool;v;v^=low(v))loc[l0++]=first(v);
    assert(l0==k);
    if(!weighted13)copy(f,f+K,x);
    else for(int i=0;i<K;i++){
        I m=WN13[dep(terminal[i].mask,pool)][terminal[i].ori];
        assert(f[i]<0);x[i]=floor13((Z)f[i]*WK13*IN13,m);
    }
    for(int r=1;r<=b;r++){
        int j=b-r;if(r==b)fill(y,y+K,INT64_MAX);
        for(auto &gr:groups[r]){
            Z base=0,z[12];int gg[12];
            for(int i=0;i<d;i++){
                z[i]=x[gr.in[i]];
                if(weighted13)z[i]*=E13[j][loc[gr.loc[i]]];
                gg[i]=(i+1<d?loc[gr.loc[i+1]]:n)-loc[gr.loc[i]];
                base+=gg[i]*z[i];
            }
            for(int i=0;i<d;i++){
                Z raw=base+gg[i]*((i?z[i-1]:0)-z[i]);
                I v=weighted13?floor13(raw,E13[j][loc[gr.loc[i]]]):i13(raw);
                int p=gr.out[i];
                if(r==b)y[p]=min(y[p],v);else y[p]=v;
            }
        }
        swap(x,y);if(r<b)part(r,x);
    }
    if(!weighted13)copy(x,x+K,g);
    else for(int i=0;i<K;i++){
        I m=WN13[dep(terminal[i].mask,pool)][terminal[i].ori];
        assert(x[i]<0);g[i]=floor13((Z)x[i]*m,(Z)WK13*IN13);
    }
}
const char* anchorpath(){const char*p=getenv("ANCHOR");return p?p:"/tmp/agent13-anchor.bin";}
static void saveV(){
    FILE*f=fopen(anchorpath(),"wb");assert(f);
    for(U i=0;i<3*N;){
        U k=min<U>(3*N-i,1<<23);
        assert(fwrite(vals.v.data()+i,1,k,f)==k);
        assert(fflush(f)==0);assert(fdatasync(fileno(f))==0);
        posix_fadvise(fileno(f),i,k,POSIX_FADV_DONTNEED);i+=k;
    }
    assert(fclose(f)==0);
}
static pair<I,I> compareV(){
    FILE*f=fopen(anchorpath(),"rb");assert(f);
    vector<uint8_t> old(3*(1<<20));
    pair<I,I> res=sgn>0?make_pair(INT64_MAX,1L):make_pair(0L,1L);
    for(U i=0;i<N;){
        U k=min<U>(N-i,old.size()/3);
        assert(fread(old.data(),3,k,f)==k);
        posix_fadvise(fileno(f),3*i,3*k,POSIX_FADV_DONTNEED);
        for(U j=0;j<k;j++){
            I x=sgn*(I)vals.get(i+j),y=sgn*(I)Packed24::decode(old.data()+3*j);
            assert(x>0&&y>0);
            if(sgn>0?(Z)x*res.second<(Z)res.first*y:(Z)x*res.second>(Z)res.first*y)res={x,y};
        }
        i+=k;
    }
    assert(fgetc(f)==EOF);fclose(f);return res;
}
int main(int argc,char**argv){
    // n L sign H switch_h b1 b2 [b3]. switch_h=-1 disables weights.
    assert(argc>=8);n=atoi(argv[1]);L=atoi(argv[2]);sgn=atoi(argv[3]);
    int H=atoi(argv[4]),sw=atoi(argv[5]);int startDot=atoi(argv[6]);
    for(int i=7;i<argc;i++){nb[B]=atoi(argv[i]);t+=nb[B++];}
    assert(n<=17&&t<n&&n-t<=8&&L<=3&&B<=3&&(sgn==1||sgn==-1));
    assert(H>=0&&(sw<0||(sgn<0&&sw%t==0)));
    setup();assert(maxb<=4);
    bool mass=!getenv("NOMASS"),makeWeighted=sw>=0;
    if(makeWeighted||getenv("MASSCHECK"))weights13();
    if(mass||getenv("MASSCHECK"))initMass13(makeWeighted||getenv("MASSCHECK"));
    if(getenv("MASSCHECK")){checkMass13();if(H==0)return 0;}
    for(int i=0;i<B;i++)for(int l=0;l<=L;l++)
        if(l<=n-t+nb[i]&&!plans[nb[i]][l])plans[nb[i]][l]=new Plan(nb[i],l);
    vals.resize(N);
    #pragma omp parallel for schedule(static)
    for(U j=0;j<N;j++)vals.set(j,sgn*CAP);
    cout<<"PARAM n="<<n<<" t="<<t<<" L="<<L<<" sign="<<sgn<<" cap="<<CAP<<" states="<<N<<" switch="<<sw<<"\n";
    int slot=B-1;I mn=sgn*CAP,mx=sgn*CAP;
    cpp_int scale=1,cyc=1;saveV();
    for(int h=0;h<H;){
        if(h==sw){
            assert(!weighted13&&sgn<0&&h%t==0&&mx<0);
            // Each normalized order factor is >=1. Lifting a negative
            // coefficient at the switch can only decrease the signed bound.
            weighted13=true;cyc=1;saveV();
            cout<<"SWITCH h="<<h<<" scale="<<scale<<"\n";
        }
        int b=nb[slot];I Rn=1;
        for(int j=0;j<b;j++)Rn*=n;
        I mmax=max(abs(mn),abs(mx));
        I div=weighted13?divisor13(b,mmax):max<I>(1,(Rn*mmax+CAP-1)/CAP);
        I lo=CAP,hi=-CAP;U visit=0;Z dots[8]={};
        bool dot=mass&&t+h+b-1>=startDot;
        if(dot)checkDotBound13(b,mmax);
        double start=omp_get_wtime();
        #pragma omp parallel reduction(min:lo) reduction(max:hi) reduction(+:visit) reduction(+:dots[:8])
        {
            int M=0,K=0;
            for(int l=0;l<=L;l++)if(plans[b][l]){
                M=max(M,plans[b][l]->M);K=max(K,plans[b][l]->K);
            }
            vector<I> f(K),g(K),x(max(K,M)),y(max(K,M));
            vector<U> rr(K);vector<Z> fm(1u<<(n-t+b));
            #pragma omp for schedule(static)
            for(U i=0;i<dp[slot][0][L][n-L];i++){
                Q m[8],a;int o[8];fixed(i,slot,m,o,a);
                const auto&pl=*plans[b][pop(a&LOW)];
                for(int j=0;j<pl.K;j++){
                    const auto&p=pl.terminal[j];m[slot]=dep(p.mask,a);o[slot]=p.ori;
                    rr[j]=rankstate(m,o);f[j]=vals.get(rr[j]);assert(sgn*f[j]>0);
                }
                if(dot)dots[0]+=dotBoundary13(slot,a,m,o,pl,f.data());
                pl.apply(a,f.data(),g.data(),x.data(),y.data(),[&](int r,const I* v){
                    if(dot)dots[r]+=dotSplit13(slot,r,a,m,o,pl,v,fm);
                });
                for(int j=0;j<pl.K;j++){
                    I v=fl(g[j],div);assert(v>=-CAP&&v<=CAP&&sgn*v>0);
                    vals.set(rr[j],v);lo=min(lo,v);hi=max(hi,v);
                }
                visit+=pl.K;
            }
        }
        assert(visit==N);
        if(dot)for(int r=0;r<b;r++){
            I den=CAP;if(weighted13)den*=MS13*(r?IN13:1);
            assert(sgn*dots[r]>0);
            cout<<"dot m="<<t+h+r<<" value="<<printZ13(dots[r])<<" scale="<<scale<<" denom="<<den<<" mode="<<weighted13<<"\n";
        }
        h+=b;scale*=div;cyc*=div;
        cout<<"h="<<h<<" slot="<<slot<<" b="<<b<<" div="<<div<<" min="<<lo<<" max="<<hi<<" mode="<<weighted13<<" sec="<<(omp_get_wtime()-start)<<"\n";
        mn=lo;mx=hi;
        if(h%t==0){
            auto [a,d]=compareV();
            cout<<"cycle h="<<h<<" ratio="<<a<<"/"<<d<<" divprod="<<cyc<<" mode="<<weighted13<<" root="<<setprecision(12)<<powl(cyc.convert_to<long double>()*a/d,1.L/t)<<"\n";
            saveV();cyc=1;
        }
        cout<<flush;slot=(slot+B-1)%B;
    }
    cout<<"COMPLETE h>="<<H<<"\n";
}
"""
pathlib.Path(sys.argv[2]).write_text(s)
