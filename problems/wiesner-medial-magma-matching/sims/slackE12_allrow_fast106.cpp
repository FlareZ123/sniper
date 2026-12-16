#include <bits/stdc++.h>
using namespace std;using A=array<int,7>;using Mat=array<A,7>;
int ov(const A&a,const A&b){int s=0;for(int z=0;z<7;z++)s+=min(a[z],b[z]);return s;}
#ifndef PROFILE_LIMIT
#define PROFILE_LIMIT 8
#endif
#include "slack_profiles_general106.hpp"
constexpr int a=12,m=7,S=PROFILE_LIMIT,ALL=(1<<a)-1;
A H,K,ph,pk,dh,dk,shared;Mat g,G;
int cs;
struct O{int h,mask,diag,U,c,ranks;};vector<O> opts[7];
int hranks[7],kranks[7],supported[7];
using Key=array<int,4>;map<Key,pair<int,int>> local;
int deltaHK;
void prof(int z,const array<int,7>&mixed,uint64_t mdeg,int mc,int RH,int RK){
 int budget=z?S-cs:S;
 for(int ac=0;ac+mc<=budget;ac++){
  const vector<profiles::AS>*av=&profiles::aa[ac];
  if(z==0){int a0=H[0]-int(mdeg&31),a1=K[0]-int(mdeg>>5&31);auto it=profiles::starAA[ac].find({dh[0],dk[0],shared[0],a0,a1});if(it==profiles::starAA[ac].end())continue;av=&it->second;}
  for(auto&v:*av){int rh=RH&(dh[z]?v.diag:ALL^v.diag),rk=RK&(dk[z]?v.diag:ALL^v.diag);if(!rh||!rk)continue;
   uint64_t p=mdeg+v.deg;int cnt[a],last=20;bool ok=true;int UH=-H[z],UK=-K[z],mh=0,mk=0;
   for(int r=0;r<a;r++){int w=(p>>(5*r))&31;cnt[r]=w;if(w>last){ok=false;break;}last=w;UH+=min(w,H[z]);UK+=min(w,K[z]);if(w==H[z])mh|=1<<r;if(w==K[z])mk|=1<<r;}
   if(!ok)continue;rh&=mh;rk&=mk;if(!rh||!rk)continue;
   if(!z&&(cnt[0]!=H[0]||cnt[1]!=K[0]))continue;
   int hr=0,kr=0,other=0;for(int r=0;r<a;r++)if(rh>>r&1)for(int u=0;u<a;u++)if(u!=r&&(rk>>u&1)){
    int id=profiles::edgeidx[r][u];bool e=id>=0&&(v.edge>>id&1);if(e!=shared[z])continue;
    hr|=1<<r;kr|=1<<u;other|=ALL^((1<<r)|(1<<u));}
   if(!hr)continue;hranks[z]|=hr;kranks[z]|=kr;
   for(int r=0;r<a;r++)if(other>>r&1){int mask=0;for(int b=0;b<7;b++)if(mixed[b]>>r&1)mask|=1<<b;int U=-cnt[r];for(int u=0;u<a;u++)U+=min(cnt[r],cnt[u]);Key k{cnt[r],mask,int(v.diag>>r&1),U};auto [it,fresh]=local.emplace(k,make_pair(mc+ac,0));it->second.first=min(it->second.first,mc+ac);it->second.second|=1<<r;}
  }
 }
}
void mix(int z,int b,array<int,7>&mixed,uint64_t deg,int mc,int RH,int RK){int budget=z?S-cs:S;if(mc>budget)return;if(b==7){prof(z,mixed,deg,mc,RH,RK);return;}int q=g[b][z];for(auto v:profiles::masks[q]){if(mc+v.c>budget)break;int rh=RH&(ph[b]==z?v.mask:ALL^v.mask),rk=RK&(pk[b]==z?v.mask:ALL^v.mask);if(!rh||!rk)continue;mixed[b]=v.mask;mix(z,b+1,mixed,deg+v.deg,mc+v.c,rh,rk);}}
void gen(int z){local.clear();hranks[z]=kranks[z]=0;array<int,7> mixed{};mix(z,0,mixed,0,0,z?ALL:1,z?ALL:2);opts[z].clear();for(auto&[k,v]:local)opts[z].push_back({k[0],k[1],k[2],k[3],v.first,v.second});}
struct St{int h,U,OH,OK,c;};St lo[8],hi[8];int order[7];O chosen[7];long long nodes,rows;bool stop;
bool supportedAll(){for(int z=0;z<7;z++){int miss=ALL^supported[z];if(__builtin_popcount(miss)>2)return false;bool ok=false;for(int r=0;r<a&&!ok;r++)if(hranks[z]>>r&1)for(int u=0;u<a;u++)if(r!=u&&(kranks[z]>>u&1)&&!(miss&~((1<<r)|(1<<u)))){ok=true;break;}if(!ok)return false;}return true;}
void dfs(int i,St x,int mask,int diag,A &bs){++nodes;if(stop)return;St l=lo[i],u=hi[i];
 if(x.h+l.h>19||x.h+u.h<19||x.c+l.c>S||x.U+l.U>99||x.OH+l.OH>9||x.OK+l.OK>9)return;
 int rem=S-max(cs,x.c+l.c);int d=max(0,99-x.U-u.U),dhx=max(0,9-x.OH-u.OH),dkx=max(0,9-x.OK-u.OK);
 if(d>rem||dhx+dkx+deltaHK>rem)return;
 if(i==7){if(x.h!=19||mask!=127||diag!=1)return;rows++;for(int z=0;z<7;z++)supported[z]|=chosen[z].ranks;if(supportedAll())stop=true;return;}
 int z=order[i];for(auto v:opts[z]){if((v.mask&mask)||diag+v.diag>1)continue;bool good=true;A ns=bs;for(int b=0;b<7;b++){ns[b]+=min(v.h,G[b][z]);if(ns[b]>9){good=false;break;}}if(!good)continue;chosen[z]=v;dfs(i+1,{x.h+v.h,x.U+v.U,x.OH+min(H[z],v.h),x.OK+min(K[z],v.h),x.c+v.c},mask|v.mask,diag+v.diag,ns);if(stop)return;}}
bool check(){G=g;for(int b=0;b<7;b++)G[b][0]+=7;deltaHK=9-ov(H,K);for(int z=0;z<7;z++){gen(z);if(opts[z].empty())return false;order[z]=z;supported[z]=0;}
 sort(order,order+7,[](int a,int b){return opts[a].size()<opts[b].size();});lo[7]=hi[7]={};for(int i=6;i>=0;i--){int z=order[i];St l{999,999,999,999,999},u{};for(auto v:opts[z]){St o{v.h,v.U,min(H[z],v.h),min(K[z],v.h),v.c};
 #define DO(F) l.F=min(l.F,o.F);u.F=max(u.F,o.F);
 DO(h)DO(U)DO(OH)DO(OK)DO(c)
 #undef DO
 }auto a=lo[i+1],b=hi[i+1];lo[i]={a.h+l.h,a.U+l.U,a.OH+l.OH,a.OK+l.OK,a.c+l.c};hi[i]={b.h+u.h,b.U+u.U,b.OH+u.OH,b.OK+u.OK,b.c+u.c};}
 A bs{};nodes=rows=0;stop=false;dfs(0,{},0,0,bs);return stop;}
int main(){profiles::init();int pat,n=0,pass=0;long long total=0;while(cin>>pat){for(A*x:{&H,&K,&ph,&pk,&dh,&dk,&shared})for(int&v:*x)cin>>v;cin>>cs;for(auto&r:g)for(int&x:r)cin>>x;++n;nodes=0;bool ok=check();total+=nodes;if(ok){pass++;cout<<pat;for(A*x:{&H,&K,&ph,&pk,&dh,&dk,&shared})for(int v:*x)cout<<' '<<v;cout<<' '<<cs;for(auto&r:g)for(int x:r)cout<<' '<<x;cout<<'\n';}if(n%10==0||ok)cerr<<"n="<<n<<" pass="<<pass<<" nodes="<<total<<" current="<<nodes<<endl;}cerr<<"DONE n="<<n<<" pass="<<pass<<" nodes="<<total<<endl;}
