#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=uint32_t;
int n; U allm; int p[28]; U ad[28]; vector<U> candidates; long long raw,canonical_count,conn_count,sat_count,yes_count,smallcuts_only,largecut_count,cyc4_sat;
inline int low(U x){return __builtin_ctz(x);} inline int pc(U x){return __builtin_popcount(x);}
U rot(U x){return ((x<<1)|(x>>(n-1)))&allm;}
U neighbors(U set){U y=0;while(set){int i=low(set);set&=set-1;y|=ad[i];}return y;}
bool connected(U mask){if(!mask)return false;U prev=0,x=mask&-mask;while(x!=prev){prev=x;x|=neighbors(x)&mask;}return x==mask;}
bool valid_side(U mask){if(!connected(mask))return false;
 // A connected graph with min degree>=2 is bridgeless iff no bridge via DFS. n<=24.
 int disc[28]={}, l[28]={}, t=0; bool ok=true;
 auto dfs=[&](auto&&self,int u,int par)->void{disc[u]=l[u]=++t;U es=ad[u]&mask;while(es){int v=low(es);es&=es-1;if(v==par)continue;if(!disc[v]){self(self,v,u);l[u]=min(l[u],l[v]);if(l[v]>disc[u])ok=false;}else l[u]=min(l[u],disc[v]);}};
 dfs(dfs,low(mask),-1);return ok;
}
bool canonical(){for(int a=0;a<n;a++)for(int s:{-1,1}){if(s==1&&a==0)continue;for(int i=0;i<n;i++){int j=(s*(i-a)+2*n)%n;int q=(a+s*p[j]+n)%n;if(q<p[i])return false;if(q>p[i])break;}}return true;}
bool triconnected(){for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(!connected(allm^(1u<<i)^(1u<<j)))return false;return true;}
void output(int a,vector<pair<int,int>>&cuts,int maxcut){cout<<"YES n="<<n<<" a="<<a<<" maxcut="<<maxcut<<" P=";for(int i=0;i<n;i++)if(i<p[i])cout<<i<<"-"<<p[i]<<",";cout<<" cuts=";for(auto [i,j]:cuts)cout<<i<<"-"<<j<<",";cout<<"\n";}
void check(){++raw;if(!canonical())return;++canonical_count;
 for(int i=0;i<n;i++)ad[i]=(1u<<((i+n-1)%n))|(1u<<((i+1)%n))|(1u<<p[i]);
 if(!triconnected())return;++conn_count;
 // Try high-transition colorings first; no nonstar cut may have more than two S edges.
 U used=0;vector<pair<int,int>> cuts;int maxcut=0;bool cyc3=false;
 for(U x:candidates){U sr=x^rot(x);int k=pc(sr); // indices of vertices immediately following cross edges
  // matching cut: no vertex incident to two cross edges
  U boundary=sr|((sr>>1)|(sr<<(n-1)))&allm;
  if(pc(boundary)!=2*k)continue;
  U z=boundary;bool ok=true;while(z){int i=low(z);z&=z-1;if(((x>>i)^(x>>p[i]))&1){ok=false;break;}}
  if(!ok||!valid_side(x)||!valid_side(allm^x))continue;
  if(k!=2|| (used&sr))return;
  int t=k;for(int i=0;i<n;i++)if(i<p[i]&&(((x>>i)^(x>>p[i]))&1))t++;
  maxcut=max(maxcut,t);cyc3|=t==3;
  used|=sr;int i=low(sr),j=low(sr&(sr-1));cuts.push_back({(i+n-1)%n,(j+n-1)%n});
 }
 ++sat_count;if(maxcut<=3)++smallcuts_only;else{++largecut_count;cout<<"LARGECUT ";output(-1,cuts,maxcut);}
 if(!cyc3)++cyc4_sat;
 for(int a=0;a<n;a++){bool ok=true;for(auto [i,j]:cuts)if(p[(a-i+n)%n]!=(a-j+n)%n){ok=false;break;}if(ok){++yes_count;output(a,cuts,maxcut);break;}}
}
void gen(U mask){if(!mask){check();return;}int i=low(mask);mask^=1u<<i;U m=mask&~((1u<<((i+n-1)%n))|(1u<<((i+1)%n)));while(m){int j=low(m);m&=m-1;p[i]=j;p[j]=i;gen(mask^(1u<<j));}}
int main(int argc,char**argv){for(n=argc>1?atoi(argv[1]):4;n<=(argc>2?atoi(argv[2]):16);n+=2){auto start=chrono::steady_clock::now();allm=(1u<<n)-1;candidates.clear();for(U x=1;x<(1u<<(n-1));x++){if(pc(x)<3||pc(allm^x)<3)continue;U sr=x^rot(x);if(sr&rot(sr))continue;candidates.push_back(x);}stable_sort(candidates.begin(),candidates.end(),[](U a,U b){return pc(a^rot(a))>pc(b^rot(b));});raw=canonical_count=conn_count=sat_count=yes_count=smallcuts_only=largecut_count=cyc4_sat=0;gen(allm);cout<<"SUMMARY n="<<n<<" raw="<<raw<<" dihedral="<<canonical_count<<" 3conn="<<conn_count<<" sat="<<sat_count<<" yes="<<yes_count<<" maxcut<=3="<<smallcuts_only<<" largecut="<<largecut_count<<" cyclic4sat="<<cyc4_sat<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}}
