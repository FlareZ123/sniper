// Optional exact prefix-score integration of short terminal visible runs.
// Requires prefix_group_factor_agent83.hpp and the inherited Ferrers maps.
#ifndef PM_EXACT_SUFFIX
#define PM_EXACT_SUFFIX 1
#endif
static_assert(PM_EXACT_SUFFIX>=0&&PM_EXACT_SUFFIX<=2,"supported suffix cutoff 0..2");
using PMTailMap=vector<vector<uint32_t>>;
map<tuple<int,int,int,int>,PMTailMap> pm_tail_maps;
struct PMTailRow{int r=0,pre=0;const PMTailMap *maps=nullptr;};
vector<PMTailRow> pm_tail_rows[J];
vector<unsigned> pm_tail_ages[J][3];
vector<vector<int>> pm_tail_perm[3];
vector<uint64_t> pm_tail_weight[3][J];
vector<uint64_t> pm_tail_coeff[3][1<<J];

void pm_tail_init(){
 if(!G||!PM_EXACT_SUFFIX)return;
 for(int r=1;r<=PM_EXACT_SUFFIX;r++){
  vector<int> p(r);iota(p.begin(),p.end(),0);
  do{pm_tail_perm[r].push_back(p);}while(next_permutation(p.begin(),p.end()));
  int np=pm_tail_perm[r].size();
  for(int h=0;h<=min(G,t-r);h++)
   pm_tail_weight[r][h].assign(size_t(1u<<(r+h))*np,0);
  for(int pi=0;pi<np;pi++){
   const auto &order=pm_tail_perm[r][pi];
   function<void(int,int,unsigned,unsigned,const vector<uint64_t>&)> walk=
   [&](int a,int h,unsigned W,unsigned O,const vector<uint64_t>&dp){
    if(a==r){
     U128 z=0;for(auto x:dp)z+=x;
     pm_tail_weight[r][h][size_t(W)*np+pi]=pm_u64(z);
    }
    if(a+h==t)return;
    if(a<r){
     int y=order[a];unsigned O1=O|(1u<<y);
     unsigned gap=pm_gap(O1,y,r);
     bool last=((((1u<<r)-1)^O1)&~((1u<<(y+1))-1))==0;
     vector<uint64_t> next(dp.size());
     for(size_t i=0;i<dp.size();i++){
      unsigned H=pm_hm[h][i],vac=((1u<<G)-1)^H;
      unsigned lead=vac?__builtin_ctz(vac):G;
      next[i]=pm_u64(U128(dp[i])*(gap+(last?lead:0)));
     }
     walk(a+1,h,W|(1u<<(a+h)),O1,next);
    }
    // A branch must leave enough chronological slots to finish the suffix.
    if(h<G&&h<t-r){
     vector<uint64_t> next(pm_hm[h+1].size());
     for(size_t i=0;i<next.size();i++){
      unsigned H=pm_hm[h+1][i];U128 z=0;
      for(unsigned U=H;U;U&=U-1){
       int y=__builtin_ctz(U);unsigned H0=H^(1u<<y);
       z+=U128(pm_gap(H,y,G))*dp[pm_hrank[H0]];
      }
      next[i]=pm_u64(z);
     }
     walk(a,h+1,W,O,next);
    }
   };
   walk(0,0,0,0,vector<uint64_t>{1});
  }
  for(int b=r;b<=min(t,L);b++){
   for(unsigned U=0;U<(1u<<b);U++)if(pc(U)==r)pm_tail_ages[b][r].push_back(U);
   int h=t-b;if(h>G)continue;
   for(unsigned S:pm_flags[t][b]){
    auto &v=pm_tail_coeff[r][S];
    for(unsigned J0:pm_tail_ages[b][r]){
     unsigned W=0;int a=0,pos=0;
     for(int j=0;j<t;j++){
      if(S>>j&1u){if(J0>>a&1u)W|=1u<<pos++;a++;}
      else pos++;
     }
     assert(a==b&&pos==r+h&&pc(W)==r);
     for(int pi=0;pi<np;pi++)v.push_back(pm_tail_weight[r][h][size_t(W)*np+pi]);
    }
   }
  }
 }
 for(int b=max(0,t-G);b<=min(t,L);b++){
  pm_tail_rows[b].resize(rows[b].size());
  for(size_t mi=0;mi<rows[b].size();mi++){
   const auto &R=rows[b][mi];int r=0;
   while(r<L&&(R.m>>(L-1-r)&1u))r++;
   if(!r||r>PM_EXACT_SUFFIX)continue;
   unsigned M0=R.m&((1u<<(L-r))-1);int pre=mrank[M0];
   const auto &P=rows[b-r][pre];
   // A formerly untracked spatial rank must not become fully tracked.
   if(P.k<min(b-r,R.k))continue;
   auto key=make_tuple(b,r,P.k,R.k);
   auto [it,inserted]=pm_tail_maps.try_emplace(key);
   auto &maps=it->second;
   if(inserted){
    for(unsigned J0:pm_tail_ages[b][r]){
     int age[J],rem[J],na=0,nr=0;
     for(int j=0;j<b;j++)if(J0>>j&1u)age[na++]=j;else rem[nr++]=j;
     assert(na==r&&nr==b-r);
     for(const auto &pi:pm_tail_perm[r]){
      vector<uint32_t> v(P.P);auto &pp=patterns(b-r,P.k);
#pragma omp parallel for schedule(static)
      for(int a=0;a<P.P;a++){
       uint8_t q[J]={0};
       for(int j=0;j<b-r;j++)q[j]=rem[pp[a].a[j]];
       for(int j=0;j<r;j++)q[b-r+pi[j]]=age[j];
       v[a]=rankcode(b,R.k,q);
      }
      maps.push_back(move(v));
     }
    }
   }
   pm_tail_rows[b][mi]=PMTailRow{r,pre,&maps};
  }
 }
 size_t cells=0;
 for(auto &kv:pm_tail_maps)for(auto &v:kv.second)cells+=v.size();
 printf("# exact_tail cutoff=%d map_cells=%zu bytes=%zu\n",PM_EXACT_SUFFIX,cells,cells*sizeof(uint32_t));fflush(stdout);
}
bool pm_tail_dot(int b,size_t mi,unsigned S,const V *f,I128 &result){
 if(pm_tail_rows[b].empty())return false;
 const auto &R=pm_tail_rows[b][mi];
 if(!R.maps)return false;
 const auto &P=rows[b-R.r][R.pre];
 const auto *mass=pm_visible[b-R.r].data()+P.off;
 const auto &coeff=pm_tail_coeff[R.r][S];
 assert(coeff.size()==R.maps->size());
 I128 z=0;
 for(size_t k=0;k<coeff.size();k++){
  if(!coeff[k])continue;
  const auto &map=(*R.maps)[k];assert(map.size()==size_t(P.P));
  int64_t s=0;
  for(int a=0;a<P.P;a++)s+=int64_t(mass[a])*f[map[a]];
  z+=I128(s)*coeff[k];
 }
 result=z;
 return true;
}
