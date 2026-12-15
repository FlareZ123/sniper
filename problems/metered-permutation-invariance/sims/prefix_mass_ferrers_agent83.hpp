// Exact classical prefix mass for the disk Ferrers quotient.
// Include after rows/layers declarations and before prepare().
using U128=__uint128_t; using I128=__int128_t;
vector<uint64_t> pm_visible[J],pm_residual[J];
vector<unsigned> pm_hm[J],pm_flags[J][J];
vector<int> pm_hrank,pm_frank[J];
uint64_t pm_hid[J],pm_total=0,pm_base=0;
string pm_print(I128 x){
 bool neg=x<0; U128 u=neg?U128(-x):U128(x); string s;
 do{s.push_back(char('0'+u%10));u/=10;}while(u);
 if(neg)s.push_back('-');reverse(s.begin(),s.end());return s;
}
U128 pm_pow(unsigned a,int k){U128 x=1;while(k--)x*=a;return x;}
int pm_gap(unsigned O,int y,int width){
 unsigned full=(1u<<width)-1,after=(full^O)&~((1u<<(y+1))-1);
 return (after?__builtin_ctz(after):width)-y;
}
void pm_init(){
 // All masses are counts of disjoint preference words; this bound
 // guarantees all uint64 products and sums in the forward DP fit.
 assert(n<=24&&G<=12&&t<=12&&pm_pow(n,t)<=UINT64_MAX);
 assert(pm_pow(L,min(t,L))*CAP<=INT64_MAX);
 pm_hrank.resize(1u<<G);
 for(unsigned H=0;H<(1u<<G);H++){
  int h=pc(H);if(h<=t){pm_hrank[H]=pm_hm[h].size();pm_hm[h].push_back(H);}
 }
 for(int p=0;p<=t;p++){
  pm_frank[p].resize(1u<<p);
  for(unsigned S=0;S<(1u<<p);S++){
   int b=pc(S);pm_frank[p][S]=pm_flags[p][b].size();pm_flags[p][b].push_back(S);
  }
 }
 // Classical mass for each visible projected state, with preferences
 // confined to [0,L). Newest insertion is well defined on the quotient.
 pm_visible[0].assign(nc[0],1);assert(nc[0]==1);
 for(int b=1;b<=min(t,L);b++){
  pm_visible[b].assign(nc[b],0);
#pragma omp parallel for schedule(dynamic,1)
  for(int mi=0;mi<(int)rows[b].size();mi++){
   auto &r=rows[b][mi];auto *dest=pm_visible[b].data()+r.off;
   for(unsigned U=r.m;U;U&=U-1){
    int y=__builtin_ctz(U),m0=r.m^(1u<<y);
    const auto &pre=rows[b-1][mrank[m0]];
    int j=y-pc(m0&((1u<<y)-1));
    assert(j>=0&&j<pre.nh&&pre.target[j]==mi);
    const auto *src=pm_visible[b-1].data()+pre.off;
    const auto *map=pre.mp[j];int g=pre.gaps[j];
    for(int a=0;a<pre.P;a++)dest[map[a].newest]+=uint64_t(g)*src[a];
   }
  }
  U128 total=0;for(auto v:pm_visible[b])total+=v;
  assert(total==U128(L-b+1)*pm_pow(L+1,b-1));
 }
 // Tail-only classical masses, independently computed on occupancy masks.
 vector<uint64_t> hidden(1u<<G);hidden[0]=1;pm_hid[0]=1;
 for(int h=1;h<=min(t,G);h++){
  for(unsigned H:pm_hm[h]){
   uint64_t v=0;
   for(unsigned U=H;U;U&=U-1){
    int y=__builtin_ctz(U);v+=uint64_t(pm_gap(H,y,G))*hidden[H^(1u<<y)];
   }
   hidden[H]=v;pm_hid[h]+=v;
  }
  assert(U128(pm_hid[h])==U128(G-h+1)*pm_pow(G+1,h-1));
 }
 // Exact coarse mass of (visible physical mask M, chronological
 // visibility bits S), summing hidden occupancy H. Last-site recurrence
 // uses the gap in the FINAL occupied mask, independent of ages.
 // At p=t, aggregate directly by M,S, without a terminal O,S array.
 vector<vector<uint64_t>> prev(t+1),cur(t+1);prev[0]={1};
 for(int p=1;p<=t;p++){
  for(auto &v:cur){vector<uint64_t>().swap(v);}
  for(int b=max(0,p-G);b<=min(p,L);b++){
   int h=p-b,nf=pm_flags[p][b].size();
   int nf0=b<=p-1?(int)pm_flags[p-1][b].size():0;
   int nf1=b>0?(int)pm_flags[p-1][b-1].size():0;
   assert(nf==nf0+nf1);
   size_t nh=pm_hm[h].size(),nm=rows[b].size();
   auto &out=p==t?pm_residual[b]:cur[b];
   out.assign(nm*(p==t?1:nh)*nf,0);
#pragma omp parallel for schedule(dynamic,1)
   for(int mi=0;mi<(int)nm;mi++){
    unsigned M=rows[b][mi].m;
    for(size_t hi=0;hi<nh;hi++){
     unsigned H=pm_hm[h][hi],O=M|(H<<L);
     auto *dst=out.data()+(p==t?size_t(mi):size_t(mi)*nh+hi)*nf;
     for(unsigned U=H;U;U&=U-1){
      int y=__builtin_ctz(U);assert(nf0>0&&h>0);
      unsigned H0=H^(1u<<y);
      const auto *src=prev[b].data()+(size_t(mi)*pm_hm[h-1].size()+pm_hrank[H0])*nf0;
      uint64_t g=pm_gap(O,L+y,n);
      for(int j=0;j<nf0;j++)dst[j]+=g*src[j];
     }
     for(unsigned U=M;U;U&=U-1){
      int y=__builtin_ctz(U);assert(nf1>0&&b>0);
      unsigned M0=M^(1u<<y);
      const auto *src=prev[b-1].data()+(size_t(mrank[M0])*nh+hi)*nf1;
      uint64_t g=pm_gap(O,y,n);
      for(int j=0;j<nf1;j++)dst[nf0+j]+=g*src[j];
     }
    }
   }
  }
  prev.swap(cur);
 }
 for(int b=max(0,t-G);b<=min(t,L);b++){
  int h=t-b,nf=pm_flags[t][b].size();
  for(size_t mi=0;mi<rows[b].size();mi++){
   const auto &r=rows[b][mi];uint64_t sum=0;
   for(int a=0;a<r.P;a++)sum+=pm_visible[b][r.off+a];
   assert(U128(sum)*pm_hid[h]<=UINT64_MAX);
   uint64_t base=sum*pm_hid[h];
   for(int i=0;i<nf;i++){
    auto &m=pm_residual[b][mi*nf+i];assert(m>=base);
    pm_total+=m;pm_base+=base;m-=base;
   }
  }
 }
 assert(U128(pm_total)==U128(n-t+1)*pm_pow(n+1,t-1));
 printf("# classical_prefix total=%llu base=%llu residual=%llu\n",
 (unsigned long long)pm_total,(unsigned long long)pm_base,(unsigned long long)(pm_total-pm_base));fflush(stdout);
}
pair<I128,I128> pm_dot(){
 I128 lo=0,hi=0;
#pragma omp parallel
 {
  I128 x=0,y=0;
#pragma omp for schedule(dynamic,1)
  for(int S=0;S<(1<<t);S++){
   int b=pc(S),h=t-b;if(b>L||h>G)continue;
   const auto &v=layers[t][S];assert(v.size()==nc[b]);
   int nf=pm_flags[t][b].size(),i=pm_frank[t][S];
   for(size_t mi=0;mi<rows[b].size();mi++){
    const auto &r=rows[b][mi];const V *f=v.data()+r.off;
    const uint64_t *mass=pm_visible[b].data()+r.off;
    int64_t w=0;int mn=SENT,mx=-SENT;
    for(int a=0;a<r.P;a++){
     int z=f[a];w+=int64_t(mass[a])*z;mn=min(mn,z);mx=max(mx,z);
    }
    uint64_t residual=pm_residual[b][mi*nf+i];
    I128 base=I128(w)*pm_hid[h];x+=base+I128(residual)*mn;y+=base+I128(residual)*mx;
   }
  }
#pragma omp critical
  {lo+=x;hi+=y;}
 }
 assert(lo<=hi&&lo>=-I128(pm_total)*CAP&&hi<=I128(pm_total)*CAP);
 return {lo,hi};
}
template<class Project> void pm_oracle(Project project){
 // Independent literal queue enumeration, exact preference multiplicity
 // by scanning available sites, including mixed-sign random scores.
 assert(n<=8&&t<=5);mt19937 rng(831221);
 vector<vector<uint64_t>> bm(1u<<t);
 vector<vector<uint64_t>> gm(t+1);
 for(int b=max(0,t-G);b<=min(t,L);b++)
  gm[b].assign(rows[b].size()*pm_flags[t][b].size(),0);
 for(int S=0;S<(1<<t);S++){
  auto &v=layers[t][S];bm[S].assign(v.size(),0);
  for(auto &z:v)z=V(int(rng()%24001)-12000);
 }
 vector<int> q;uint64_t cnt=0,words=0;I128 dot=0;
 auto gap_scan=[](unsigned O,int y,int width){
  int k=y+1;while(k<width&&(O>>k&1u))k++;return k-y;
 };
 function<void(unsigned,uint64_t,uint64_t)> walk=[&](unsigned O,uint64_t m,uint64_t split){
  if((int)q.size()==t){
   cnt++;words+=m;auto P=project(q);int b=pc(P.S),h=t-b;
   unsigned M=O&((1u<<L)-1);
   gm[b][size_t(mrank[M])*pm_flags[t][b].size()+pm_frank[t][P.S]]+=m;
   bm[P.S][P.idx]+=split;dot+=I128(m)*layers[t][P.S][P.idx];return;
  }
  for(int y=0;y<n;y++)if(!(O>>y&1u)){
   int g=gap_scan(O,y,n);
   int gs=y<L?gap_scan(O&((1u<<L)-1),y,L):gap_scan(O>>L,y-L,G);
   q.push_back(y);walk(O|(1u<<y),m*g,split*gs);q.pop_back();
  }
 };
 walk(0,1,1);assert(words==pm_total);
 for(int S=0;S<(1<<t);S++){
  int b=pc(S),h=t-b;if(b>L||h>G)continue;
  for(size_t mi=0;mi<rows[b].size();mi++){
   const auto &r=rows[b][mi];uint64_t sum=0;
   for(int a=0;a<r.P;a++){
    uint64_t expected=pm_visible[b][r.off+a]*pm_hid[h];
    assert(bm[S][r.off+a]==expected);sum+=expected;
   }
   size_t i=mi*pm_flags[t][b].size()+pm_frank[t][S];
   assert(gm[b][i]==sum+pm_residual[b][i]);
  }
 }
 auto [lo,hi]=pm_dot();assert(lo<=dot&&dot<=hi);if(!G)assert(lo==dot&&hi==dot);
 cout<<"PREFIX_ORACLE PASS queues="<<cnt<<" words="<<words<<" lo="<<pm_print(lo)<<" exact="<<pm_print(dot)<<" hi="<<pm_print(hi)<<endl;
}
