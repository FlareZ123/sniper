// Exact classical prefix group masses by final-visible-run factorization.
// Included in prefix_mass_ferrers_agent83.hpp immediately before pm_init.
// This replaces the physical-mask/chronological-bit coarse DP.
uint64_t pm_choose(int a,int b){
 if(b<0||b>a)return 0;uint64_t c=1;
 for(int j=1;j<=b;j++)c=c*(a-j+1)/j;return c;
}
uint64_t pm_u64(U128 x){assert(x<=UINT64_MAX);return uint64_t(x);}
void pm_factor_groups(){
 vector<vector<uint64_t>> group(1u<<t);
 // At a prefix of p chronological bits (b visible, h hidden),
 // dp[H,k] = sum over successful hidden histories ending at H
 // of their preference mass times elementary symmetric e_k of the
 // hidden leading-run lengths observed at all b visible times.
 function<void(int,int,int,unsigned,const vector<uint64_t>&)> walk=
 [&](int p,int b,int h,unsigned S,const vector<uint64_t>&dp){
  const int nf=b+1;
  assert(dp.size()==pm_hm[h].size()*nf);
  if(p==t){
   vector<U128> e(nf);
   for(size_t i=0;i<pm_hm[h].size();i++)for(int k=0;k<nf;k++)e[k]+=dp[i*nf+k];
   assert(e[0]==pm_hid[h]);
   auto &v=group[S];v.resize(nf);
   for(int r=0;r<=b;r++){
    U128 z=0;
    for(int k=0;k<=r;k++){
     // c(r,k): successful r-car words on r sites with k prescribed
     // maximal preferences, using the classical parking count.
     U128 c=(k==r)?U128(1):U128(k+1)*pm_pow(r+1,r-k-1);
     z+=c*pm_choose(b-k,r-k)*e[k];
    }
    v[r]=pm_u64(z);
   }
   return;
  }
  if(b<L){
   vector<uint64_t> next(pm_hm[h].size()*(nf+1));
   for(size_t i=0;i<pm_hm[h].size();i++){
    unsigned H=pm_hm[h][i],vac=((1u<<G)-1)^H;
    unsigned lead=vac?__builtin_ctz(vac):G;
    const auto *a=dp.data()+i*nf;auto *z=next.data()+i*(nf+1);
    z[0]=a[0];
    for(int k=1;k<nf;k++)z[k]=pm_u64(U128(a[k])+U128(lead)*a[k-1]);
    z[nf]=pm_u64(U128(lead)*a[nf-1]);
   }
   walk(p+1,b+1,h,S|(1u<<p),next);
  }
  if(h<G){
   vector<uint64_t> next(pm_hm[h+1].size()*nf);
   for(size_t i=0;i<pm_hm[h+1].size();i++){
    unsigned H=pm_hm[h+1][i];auto *z=next.data()+i*nf;
    for(unsigned U=H;U;U&=U-1){
     int y=__builtin_ctz(U);unsigned H0=H^(1u<<y);
     const auto *a=dp.data()+size_t(pm_hrank[H0])*nf;
     unsigned g=pm_gap(H,y,G);
     for(int k=0;k<nf;k++)z[k]=pm_u64(U128(z[k])+U128(g)*a[k]);
    }
   }
   walk(p+1,b,h+1,S,next);
  }
 };
 walk(0,0,0,0,vector<uint64_t>{1});
 // Sum the visible projected masses once per physical mask.
 vector<vector<uint64_t>> vis(t+1);
 for(int b=0;b<=min(t,L);b++){
  vis[b].resize(rows[b].size());
  for(size_t mi=0;mi<rows[b].size();mi++){
   const auto &r=rows[b][mi];U128 z=0;
   for(int a=0;a<r.P;a++)z+=pm_visible[b][r.off+a];
   vis[b][mi]=pm_u64(z);
  }
 }
 for(int b=max(0,t-G);b<=min(t,L);b++){
  int h=t-b,nf=pm_flags[t][b].size();
  pm_residual[b].resize(rows[b].size()*size_t(nf));
  for(size_t mi=0;mi<rows[b].size();mi++){
   unsigned M=rows[b][mi].m;int r=0;
   while(r<L&&(M>>(L-1-r)&1u))r++;
   unsigned M0=M&((1u<<(L-r))-1);
   uint64_t prefix=vis[b-r][mrank[M0]];
   uint64_t base=pm_u64(U128(vis[b][mi])*pm_hid[h]);
   for(int i=0;i<nf;i++){
    unsigned S=pm_flags[t][b][i];
    uint64_t mass=pm_u64(U128(prefix)*group[S][r]);
    assert(mass>=base);
    pm_residual[b][mi*nf+i]=mass-base;
    pm_total=pm_u64(U128(pm_total)+mass);
    pm_base=pm_u64(U128(pm_base)+base);
   }
  }
 }
}
