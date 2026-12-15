#!/usr/bin/env python3
"""Build a transposed selective-batch signed envelope from the pinned A15 source.

The active block's low-site age indices are reversed (youngest=0). Old suffix
orders are represented exactly up to untracked permutations; new prefixes are
literal ordered words. Magnitudes are rounded down/up for lower/upper.
"""
import argparse, os, pathlib, re, subprocess, tempfile
from collections import defaultdict

def build(work):
    base=pathlib.Path(__file__).resolve().parents[1]
    archive=base/"im-results/selective-batch-agent15.tar.gz"
    assert subprocess.check_output(["git","hash-object",str(archive)],text=True).strip()=="30306594bb0712f58bf440e4d89f4045b69"
    subprocess.run(["tar","-xzf",str(archive)],cwd=work,check=True)
    s=(work/"selbatch15mass.cpp").read_text()
    s=s.replace("vector<int16_t> vals;","vector<uint16_t> vals;")
    assert "vector<uint16_t> vals;" in s
    i=s.index(" template<class F> void apply(")
    j=s.index("\n};",i)
    s=s[:i]+r''' template<class F> void apply(Q pool,const U* f,U* g,U* x,U* y,F part)const{
      int loc[24],l0=0;for(Q u=pool;u;u^=low(u))loc[l0++]=first(u);assert(l0==k);
      copy(f,f+K,x);
      for(int r=1;r<=b;r++){
        if(r==b)fill(y,y+K,sgn>0?UINT64_MAX:0);
        for(auto &gr:groups[r]){
          U base=0,z[12];int gg[12];
          for(int i=0;i<d;i++){z[i]=x[gr.in[i]];gg[i]=(i+1<d?loc[gr.loc[i+1]]:n)-loc[gr.loc[i]];base+=z[i];}
          for(int i=0;i<d;i++){
            // transpose of the common vacancy-deletion fiber
            U v=(base-z[i])*gg[i]+(i+1<d?z[i+1]*gg[i+1]:0);
            int p=gr.out[i];
            if(r==b)y[p]=sgn>0?min(y[p],v):max(y[p],v);else y[p]=v;
          }
        }
        swap(x,y);if(r<b)part(r,x);
      }
      copy(x,x+K,g);
    }''' +s[j:]
    i=s.index("const char* anchorpath()")
    s=s[:i]+r'''
using V=__uint128_t;
constexpr U FCAP=2047ULL<<26;
U fac[16];
U dec(uint16_t c){return (U)(c&2047)<<(c>>11);}
uint16_t pack(U x){
  assert(x<=FCAP);int e=0;
  if(x<=2047)return x;
  while((x>>e)>2047)e++;
  U m=x>>e;if(sgn<0&&(x&((1ULL<<e)-1)))m++;
  if(m==2048){m=1024;e++;}
  assert(e<=26&&m<=2047);return (e<<11)|m;
}
U ceildiv(V x,U d){assert(d);return (U)((x+d-1)/d);}
const char* anchorpath(){const char* p=getenv("ANCHOR");return p?p:"forward95-anchor.bin";}
void saveV(){FILE*f=fopen(anchorpath(),"wb");assert(f);assert(fwrite(vals.data(),sizeof(vals[0]),N,f)==N);assert(fclose(f)==0);}
pair<U,U> compareV(){
  FILE*f=fopen(anchorpath(),"rb");assert(f);vector<uint16_t> old(1<<20);
  pair<U,U> res=sgn>0?make_pair(UINT64_MAX,1ULL):make_pair(0ULL,1ULL);
  bool found=false;
  for(U i=0;i<N;){
    U k=min<U>(old.size(),N-i);assert(fread(old.data(),sizeof(old[0]),k,f)==k);
    for(U j=0;j<k;j++){
      U x=dec(vals[i+j]),y=dec(old[j]);
      if(!y){assert(sgn>0||!x);continue;}
      if(!found||(sgn>0?(V)x*res.second<(V)res.first*y:(V)x*res.second>(V)res.first*y))res={x,y};
      found=true;
    }
    i+=k;
  }
  assert(found&&fgetc(f)==EOF);fclose(f);return res;
}
// Per-literal-order extremal classical initial mass. The recorded slots
// use reverse chronology: index zero is the last arrival of the block.
vector<vector<uint32_t>> WT;
int gap(Q y,Q occ){Q a=(ALL^occ)&~((y<<1)-1);return (a?first(a):n)-first(y);}
uint32_t W(Q O,Q S,int ori){assert(!(O&S));if(!S)return 1;return WT[S][((U)ori<<(n-pop(S)))+ext(O,ALL^S)];}
void initW(){WT.resize(ALL+1);for(int b=1;b<=maxb;b++){
 #pragma omp parallel for schedule(dynamic,8)
 for(U jj=0;jj<C[n][b];jj++){
  Q S=comb[b][jj],rem=ALL^S;int z=pop(S&LOW);U block=1u<<(n-b);auto &tab=WT[S];
  tab.assign(P[b][z]*block,sgn>0?UINT32_MAX:0);
  for(int ori=0;ori<(int)P[b][z];ori++){
   int code=ordcode[b][z][ori],a=0;Q allowed=S&HIGH;
   for(Q u=S&LOW;u;u^=low(u),a++)if(((code>>(3*a))&7)==0){allowed=low(u);break;}
   assert(allowed);
   for(Q u=allowed;u;u^=low(u)){
    Q y=low(u),Sm=S^y;int newcode=0,k0=0,k1=0;
    for(Q v=S&LOW;v;v^=low(v),k0++)if(low(v)!=y){int d=(code>>(3*k0))&7;assert(d>0);newcode|=(d-1)<<(3*k1++);}
    int o2=ordrank[b-1][pop(Sm&LOW)][newcode];assert(o2>=0);
    for(U j=0;j<block;j++){Q O=dep(j,rem);U v=(U)W(O,Sm,o2)*gap(y,O|Sm);assert(v<=UINT32_MAX);
      auto &w=tab[ori*block+j];w=sgn>0?min<U>(w,v):max<U>(w,v);
    }
   }
  }
 }
 fprintf(stderr,"extremal mass table b=%d complete\n",b);
}}
string pz(V x){if(!x)return "0";string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
int main(int argc,char**argv){
 assert(argc>=8);n=atoi(argv[1]);L=atoi(argv[2]);sgn=atoi(argv[3]);int H=atoi(argv[4]);anum=atoi(argv[5]);aden=atoi(argv[6]);
 for(int i=7;i<argc;i++){assert(B<8);nb[B]=atoi(argv[i]);assert(nb[B]>0&&nb[B]<=4);t+=nb[B++];}
 assert(n<=18&&t<n&&n-t<=8&&L<=3&&(sgn==1||sgn==-1)&&H%t==0);
 fac[0]=1;for(int i=1;i<16;i++)fac[i]=fac[i-1]*i;
 setup();for(int i=0;i<B;i++)for(int l=0;l<=L;l++)if(l<=n-t+nb[i]&&!plans[nb[i]][l])plans[nb[i]][l]=new Plan(nb[i],l);
 vals.resize(N);initW();U visited=0,mn=UINT64_MAX,mx=0;double start=omp_get_wtime();
 #pragma omp parallel for reduction(min:mn) reduction(max:mx) reduction(+:visited) schedule(static)
 for(U i=0;i<dp[0][0][L][n-L];i++){
  Q m[8],a;int o[8];fixed(i,0,m,o,a);const auto&pl=*plans[nb[0]][pop(a&LOW)];
  for(auto&p:pl.terminal){
   m[0]=dep(p.mask,a);o[0]=p.ori;U v=1;Q O=0;
   for(int j=0;j<B;j++){v*=W(O,m[j],o[j]);O|=m[j];}
   U rank=rankstate(m,o);vals[rank]=pack(v);v=dec(vals[rank]);mn=min(mn,v);mx=max(mx,v);visited++;
  }
 }
 assert(visited==N);WT.clear();WT.shrink_to_fit();
 fprintf(stderr,"init %.2f sec min=%llu max=%llu\n",omp_get_wtime()-start,(unsigned long long)mn,(unsigned long long)mx);
 cpp_int scale=1,cyc=1;saveV();V finalMass=0;
 for(int h=0,slot=0;h<H;slot=(slot+1)%B){
  int b=nb[slot];U cb=1;for(int j=0;j<b;j++)cb*=t*(n-t)+1;
  assert((V)cb*mx<=UINT64_MAX);
  U div=max<U>(1,ceildiv((V)cb*mx,FCAP)),lo=UINT64_MAX,hi=0,visit=0;
  V dots[8]={},fm=0;start=omp_get_wtime();
  #pragma omp parallel reduction(min:lo) reduction(max:hi) reduction(+:visit) reduction(+:dots[:8]) reduction(+:fm)
  {
   int M=0,K=0;for(int l=0;l<=L;l++)if(plans[b][l]){M=max(M,plans[b][l]->M);K=max(K,plans[b][l]->K);}
   vector<U> f(K),g(K),x(max(K,M)),y(max(K,M)),r(K);
   #pragma omp for schedule(static)
   for(U i=0;i<dp[slot][0][L][n-L];i++){
    Q m[8],a;int o[8];fixed(i,slot,m,o,a);const auto&pl=*plans[b][pop(a&LOW)];
    U frozen=1;for(int j=0;j<B;j++)if(j!=slot)frozen*=fac[nb[j]-pop(m[j]&LOW)];
    Q lowm=(1u<<pl.l)-1;
    for(int j=0;j<pl.K;j++){
      const auto&p=pl.terminal[j];m[slot]=dep(p.mask,a);o[slot]=p.ori;r[j]=rankstate(m,o);f[j]=dec(vals[r[j]]);
      dots[0]+=(V)f[j]*frozen*fac[b-pop(p.mask&lowm)];
    }
    pl.apply(a,f.data(),g.data(),x.data(),y.data(),[&](int rr,const U* z){
      V v=0;for(size_t j=0;j<pl.states[rr].size();j++)v+=(V)z[j]*fac[b-rr-pop(pl.states[rr][j].p.mask&lowm)];
      dots[rr]+=v*frozen;
    });
    for(int j=0;j<pl.K;j++){
      assert(g[j]!=UINT64_MAX);
      U v=sgn>0?g[j]/div:ceildiv(g[j],div);
      vals[r[j]]=pack(v);v=dec(vals[r[j]]);lo=min(lo,v);hi=max(hi,v);
      fm+=(V)v*frozen*fac[b-pop(pl.terminal[j].mask&lowm)];
    }
    visit+=pl.K;
   }
  }
  assert(visit==N);for(int r=0;r<b;r++)cout<<"mass m="<<t+h+r<<" value="<<pz(dots[r])<<" scale="<<scale<<endl;
  h+=b;scale*=div;cyc*=div;finalMass=fm;
  cout<<"h="<<h<<" slot="<<slot<<" b="<<b<<" div="<<div<<" min="<<lo<<" max="<<hi<<" sec="<<omp_get_wtime()-start<<endl;
  mn=lo;mx=hi;
  if(h%t==0){auto [a,b]=compareV();cout<<"cycle h="<<h<<" ratio="<<a<<"/"<<b<<" divprod="<<cyc<<" root="<<setprecision(12)<<powl(cyc.convert_to<long double>()*a/b,1.L/t)<<endl;saveV();cyc=1;}
 }
 cout<<"mass m="<<t+H<<" value="<<pz(finalMass)<<" scale="<<scale<<endl;
}
'''
    out=work/"forward95.cpp";out.write_text(s)
    exe=work/"forward95"
    subprocess.run(["g++","-O3","-march=native","-fopenmp","-std=c++17",str(out),"-o",str(exe)],check=True)
    return exe

def literal(n,t,M):
    f={():1}; out=[1]
    for _ in range(M):
        g=defaultdict(int)
        for q,w in f.items():
            free=[x for x in range(n) if x not in q]
            for i,y in enumerate(free):
                d=(free[i+1] if i+1<len(free) else n)-y
                g[(q[1:] if len(q)==t else q)+(y,)]+=w*d
        f=g;out.append(sum(f.values()))
    return out

def oracle(exe,work):
    cases=0;checks=0
    for n,t,blocks in [(4,2,[2]),(5,3,[2,1]),(5,3,[3]),(6,4,[2,2]),(7,4,[3,1])]:
        H=3*t; exact=literal(n,t,t+H)
        for L in range(min(t,2)+1):
            for sign in [1,-1]:
                env=os.environ.copy();env.update(OMP_NUM_THREADS="2",ANCHOR=str(work/"oracle-anchor"))
                p=subprocess.run([str(exe),str(n),str(L),str(sign),str(H),"1","1",*map(str,blocks)],env=env,text=True,capture_output=True,check=True)
                lines=re.findall(r"^mass m=(\d+) value=(\d+) scale=(\d+)$",p.stdout,re.M)
                assert [int(m) for m,v,s in lines]==list(range(t,t+H+1)),p.stdout
                for m,v,s in lines:
                    val=int(v)*int(s); true=exact[int(m)]
                    assert (val<=true if sign>0 else val>=true),(n,t,L,sign,m,val,true)
                    checks+=1
                cases+=1
    print(f"PASS {cases} independent literal count cases, {checks} exact bound comparisons",flush=True)

def main():
    p=argparse.ArgumentParser();p.add_argument("case",choices=["oracle","lower","upper","lower-small"]);p.add_argument("--scratch",type=pathlib.Path,required=True);a=p.parse_args()
    work=a.scratch.resolve();work.mkdir(parents=True,exist_ok=True)
    exe=build(work)
    if a.case=="oracle":oracle(exe,work);return
    L,sign,H,b={"lower":(2,1,60,[4,3,3]),"upper":(1,-1,66,[4,4,3]),"lower-small":(0,1,60,[4,3,3])}[a.case]
    env=os.environ.copy();env.update(ANCHOR=str(work/"anchor.bin"))
    cmd=[str(exe),"18",str(L),str(sign),str(H),"1657","100",*map(str,b)]
    print("COMMAND",*cmd,flush=True)
    subprocess.run(cmd,env=env,check=True)

if __name__=="__main__":main()
