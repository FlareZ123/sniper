#include <bits/stdc++.h>
using namespace std; using A=array<int,7>;using Mat=array<A,7>;
int C(int x){return x*(x-1)/2;}
int ov(const A&a,const A&b){int s=0;for(int z=0;z<7;z++)s+=min(a[z],b[z]);return s;}
#include "slack_profiles_general106.hpp"
#ifndef HMIN
#define HMIN 8
#endif
struct R{A g;int x,y,M,e,ns,nd;};
// Exact suffix feasibility in (remaining mass,cost,star-singletons,star-doubles).
// Bit (n1*7+n2) marks that exact pair of incoming star-column counts.
uint64_t possible[8][14][348]{};
uint64_t shift2(uint64_t a,int n1,int n2){constexpr uint64_t no6=((1ull<<42)|(1ull<<35)|(1ull<<28)|(1ull<<21)|(1ull<<14)|(1ull<<7)|1ull)<<6;if(n2)a&=~no6;if(n1)a&=((1ull<<42)-1);return a<<(7*n1+n2);}

A H,K,eh,ek,oh,ok,dh,dk,shared,order,ph,pk; Mat g;int s,t,ns,nd,cs,edge,lim=347-PROFILE_LIMIT; vector<R> cand[7];
long long nodes,solutions,pattern,raw;bool emit=true;
void gen(int b,int z,A&v,int e){if(e>12-HMIN)return;if(z==7){v[b]=12-e;A f=v;f[0]+=7;if(ov(H,f)>9||(t&&ov(K,f)>9))return;int M=0;for(int x:v)M+=C(x);
 for(int x=0;x<7;x++)if(v[x]&&((x==b)?eh[b]:(!eh[b]&&oh[x])))for(int y=t?0:-1;y<(t?7:0);y++)if(!t||(v[y]&&((y==b)?ek[b]:(!ek[b]&&ok[y]))&&(x!=y||v[x]>=2))){cand[b].push_back({v,x,y,M,e,b&&v[0]==1,b&&v[0]==2});}return;}
 if(z==b){gen(b,z+1,v,e);return;}for(int x=0;x<=(PROFILE_LIMIT==12?1:2);x++){if(z==0&&((x==1&&!ns)||(x==2&&!nd)))continue;v[z]=x;gen(b,z+1,v,e+x);}}
int mn[8],mx[8],ee[8];
void dfs(int i,int M,int E,int n1,int n2){++nodes;if(M+mn[i]>lim||M+mx[i]<lim||E>13||E+ee[i]<13||n1>ns||n2>nd||n1+7-i<ns||n2+7-i<nd)return;
 if(E<=13&&M<=lim&&n1<=ns&&n2<=nd&&!(possible[i][13-E][lim-M]>>(7*(ns-n1)+(nd-n2))&1ull))return;
 if(i==7){if(M!=lim||E!=13||n1!=ns||n2!=nd)return;for(int z:oh)if(z)return;for(int z:ok)if(z)return;raw++;if(!profiles::check(g,H,K,ph,pk,dh,dk,shared,cs,347-lim))return;solutions++;if(emit){cout<<pattern;for(int z:H)cout<<' '<<z;for(int z:K)cout<<' '<<z;for(int z:ph)cout<<' '<<z;for(int z:pk)cout<<' '<<z;for(int z:dh)cout<<' '<<z;for(int z:dk)cout<<' '<<z;for(int z:shared)cout<<' '<<z;cout<<' '<<cs;for(auto&r:g)for(int z:r)cout<<' '<<z;cout<<'\n';}return;}
 int b=order[i];for(auto&r:cand[b]){int e=13-E-r.e,m=lim-M-r.M,u=ns-n1-r.ns,v=nd-n2-r.nd;if(e<0||m<0||u<0||v<0||!(possible[i+1][e][m]>>(7*u+v)&1ull))continue;if((r.x!=b&&!oh[r.x])||(t&&r.y!=b&&!ok[r.y]))continue;bool good=true;for(int j=0;j<i&&good;j++)if(ov(g[order[j]],r.g)>2)good=false;if(!good)continue;g[b]=r.g;ph[b]=r.x;pk[b]=r.y;if(r.x!=b)oh[r.x]--;if(t&&r.y!=b)ok[r.y]--;dfs(i+1,M+r.M,E+r.e,n1+r.ns,n2+r.nd);if(r.x!=b)oh[r.x]++;if(t&&r.y!=b)ok[r.y]++;}
}
int main(int argc,char**argv){profiles::init();if(argc>1)lim=stoi(argv[1]);long long total=0;while(cin>>s>>t>>dh[0]>>dk[0]>>eh[0]>>ek[0]>>oh[0]>>ok[0]>>ns>>nd>>edge>>cs){++pattern;H[0]=s;K[0]=t;shared[0]=edge;for(int z=1;z<7;z++){int c;if(!(cin>>H[z]>>K[z]>>eh[z]>>ek[z]>>oh[z]>>ok[z]>>dh[z]>>dk[z]>>shared[z]>>c))return 2;}bool empty=false;for(int b=0;b<7;b++){A v{};cand[b].clear();gen(b,0,v,0);order[b]=b;if(cand[b].empty())empty=true;}
 if(empty){cerr<<"pattern="<<pattern<<" empty\n";continue;}sort(order.begin(),order.end(),[](int a,int b){return cand[a].size()<cand[b].size();});mn[7]=mx[7]=ee[7]=0;for(int i=6;i>=0;i--){int l=999,h=0,e=0;for(auto&r:cand[order[i]]){l=min(l,r.M);h=max(h,r.M);e=max(e,r.e);}mn[i]=mn[i+1]+l;mx[i]=mx[i+1]+h;ee[i]=ee[i+1]+e;}
 memset(possible,0,sizeof(possible));possible[7][0][0]=1;
 for(int i=6;i>=0;i--){set<array<int,4>> opts;for(auto&r:cand[order[i]])opts.insert({r.e,r.M,r.ns,r.nd});for(auto q:opts)for(int e=0;e+q[0]<=13;e++)for(int m=0;m+q[1]<=lim;m++)if(possible[i+1][e][m])possible[i][e+q[0]][m+q[1]]|=shift2(possible[i+1][e][m],q[2],q[3]);}
 nodes=solutions=raw=0;dfs(0,0,0,0,0);total+=solutions;cerr<<"pattern="<<pattern<<" s,t="<<s<<','<<t<<" nodes="<<nodes<<" raw="<<raw<<" solutions="<<solutions<<" localcache="<<profiles::pool.size()<<" dp="<<profiles::tested<<" hits="<<profiles::cacheHits<<"\n";}
 cerr<<"patterns="<<pattern<<" solutions="<<total<<endl;
}
