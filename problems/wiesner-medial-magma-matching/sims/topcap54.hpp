#pragma once
// General symmetric top-k rank cut. Caller supplies m,a and G,H aliases.
// A106 split weights and A9's all-heavy top-set cut generalized to arbitrary
// mixed-column histograms; no heavy-owner assumption.
struct TopCuts {
 int L[a+1][a*a+1];
 TopCuts(){
  for(int k=1;k<=a;k++){
   vector<int>d,f,t;
   for(int z=0;z<m-1;z++)for(int r=0;r<k;r++){
    d.push_back(r);for(int s=r+1;s<k;s++)f.push_back(r+s);
    for(int q=0;q<a-k;q++)t.push_back(r);
   }
   auto pref=[](vector<int>&v){sort(v.begin(),v.end());v.insert(v.begin(),0);partial_sum(v.begin(),v.end(),v.begin());};pref(d);pref(f);pref(t);
   for(int N=0;N<=a*k;N++){
    int best=1000000;
    for(int i=0;i<=k;i++)for(int j=0;j<=k*(k-1)/2;j++){
     int e=max(0,N-i-2*j);if(e<=k*(a-k))best=min(best,d[i]+f[j]+t[e]);
    }
    L[k][N]=best;
   }
  }
 }
 void tighten(const G&g,int z,int need,int cap[a])const{
  for(int k=2;k<=a;k++){
   int mixed=0,own=0;for(int b=0;b<m;b++)for(int w=0;w<m;w++){
    int q=max(0,g[b][w]-(a-k));if(w==z)own+=q;else mixed+=q*(q-1)/2;
   }
   cap[k-1]=min(cap[k-1],cap[k-2]);
   int u=cap[k-1];
   for(;u>=0;u--){
    int low[a],mass=0,rank=0;bool bad=false,ok=false;
    for(int r=0;r<k;r++){low[r]=max(u,int(r<need));if(low[r]>cap[r]){bad=true;break;}mass+=low[r];rank+=r*low[r];}
    if(bad)continue;
    auto test=[&](){int N=max(0,a*k-mass+own);return N<=a*k&&rank+mixed+L[k][N]<=9*k*(k-1)/2;};
    if(test()){ok=true;}
    for(int r=0;r<k&&!ok;r++)for(int j=low[r];j<cap[r]&&!ok;j++){mass++;rank+=r;if(test())ok=true;}
    if(ok)break;
   }
   cap[k-1]=u;
  }
 }
};
