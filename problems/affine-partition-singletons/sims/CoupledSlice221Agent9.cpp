// Exact relaxed coupled row test. Usage: couple catalog t top omitted limit [orbit].
// All arithmetic integer. A survivor is only a relaxed candidate, not a C-set.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <functional>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
int inv[17];int md(int x){x%=17;return x<0?x+17:x;}
struct Node{int child[17],mincost=9999;Node(){fill(child,child+17,-1);}};
vector<Node>T(1);int roots[13];
void insert(int rt,array<int,13>&c,int top,int cost){int u=rt;T[u].mincost=min(T[u].mincost,cost);for(int d=top;d>=1;--d){int x=c[d];if(T[u].child[x]<0){T[u].child[x]=T.size();T.emplace_back();}u=T[u].child[x];T[u].mincost=min(T[u].mincost,cost);}}
int child(int u,int a){return u<0?-1:T[u].child[a];}
vector<vector<int>> orbits(int n){set<uint32_t>seen;vector<vector<int>>out;for(uint32_t m=0;m<(1u<<17);++m)if(__builtin_popcount(m)==n&&!seen.count(m)){vector<int>a;for(int i=0;i<17;++i)if(m>>i&1)a.push_back(i);out.push_back(a);for(int b=0;b<17;++b)for(int c=1;c<17;++c){uint32_t x=0;for(int i:a)x|=1u<<md(c*i+b);seen.insert(x);}}return out;}
int t,l,lim;vector<int>z,w,light;long long vis[13],nodes[13];
bool go(const vector<int>& ids,int d){
 ++nodes[d];int mn=0;for(int u:ids){if(u<0)return false;mn+=T[u].mincost;}if(mn>lim)return false;
 int k=t-d;if(d==0||k>=l)return true;
 vector<vector<pair<int,int>>>opts(l);vector<int>ord(l);iota(ord.begin(),ord.end(),0);
 for(int i=0;i<l;++i){for(int v=0;v<17;++v){int ch=child(ids[i],v);if(ch>=0&&mn-T[ids[i]].mincost+T[ch].mincost<=lim)opts[i].push_back({T[ch].mincost,v});}if(opts[i].empty())return false;sort(opts[i].begin(),opts[i].end());}
 sort(ord.begin(),ord.end(),[&](int i,int j){return opts[i].size()<opts[j].size();});ord.resize(k);
 vector<vector<int>> A(l,vector<int>(k));for(int i=0;i<l;++i)for(int j=0;j<k;++j){int a=1;for(int h=0;h<k;++h)if(h!=j)a=md(a*(z[light[i]]-z[light[ord[h]]])*inv[md(z[light[ord[j]]]-z[light[ord[h]]])]);A[i][j]=md(a*w[light[i]]*inv[w[light[ord[j]]]]);}
 vector<int>v(k),nids(l);bool found=false;function<void(int,int)> rec=[&](int j,int cost){if(found)return;if(j<k){for(auto [c,x]:opts[ord[j]]){int nc=cost+c-T[ids[ord[j]]].mincost;if(nc>lim)break;v[j]=x;rec(j+1,nc);}return;}++vis[d];
  int s=0;for(int i=0;i<l;++i){int u=0;for(int h=0;h<k;++h)u+=A[i][h]*v[h];nids[i]=child(ids[i],md(u));if(nids[i]<0)return;s+=T[nids[i]].mincost;if(s>lim)return;}
  if(go(nids,d-1))found=true;
 };rec(0,mn);return found;
}
vector<int> filter(vector<int> ids,const vector<int>&poly){for(int i=0;i<l;++i){int v=0;for(int j=int(poly.size())-1;j>=0;--j)v=md(v*z[light[i]]+poly[j]);ids[i]=child(ids[i],md(v*w[light[i]]));if(ids[i]<0)return {};}return ids;}
int top;
int main(int argc,char**argv){assert(argc>=6);for(int i=1;i<17;++i)for(int j=1;j<17;++j)if(i*j%17==1)inv[i]=j;
 t=atoi(argv[2]);top=atoi(argv[3]);int omitted=atoi(argv[4]);lim=atoi(argv[5]);int selected=argc>6?atoi(argv[6]):-1;assert(top>=9&&top<=12&&t>=top+1);
 for(int d=8;d<=12;++d){roots[d]=T.size();T.emplace_back();}
 ifstream f(argv[1]);assert(f);int d,c,s;array<int,13>a{};long long prof=0;while(f>>d>>c>>s){for(int j=1;j<=12;++j)f>>a[j];assert(f);if(d<=top){insert(roots[top],a,top,c);++prof;}}cerr<<"profiles "<<prof<<" nodes "<<T.size()<<"\n";
 auto sets=orbits(t);long long cases=0,passed=0;int idx=0;
 vector<vector<int>> topPolys;int ktop=t-top-1;
 vector<int> scaleReps;array<bool,17>seen{};for(int a=1;a<17;++a)if(!seen[a]){scaleReps.push_back(a);for(int x=1;x<17;++x){int y=1;for(int d=0;d<top;++d)y=y*x%17;seen[a*y%17]=true;}}
 for(int deg=0;deg<=ktop;++deg)for(int c:scaleReps){vector<int>p(deg+1);p[deg]=c;function<void(int)>rec=[&](int i){if(i==deg){topPolys.push_back(p);return;}for(int x=0;x<17;++x){p[i]=x;rec(i+1);}};rec(0);}
 for(auto zz:sets){if(selected>=0&&idx!=selected){++idx;continue;}z=zz;w.assign(t,1);for(int i=0;i<t;++i){int x=1;for(int j=0;j<t;++j)if(i!=j)x=md(x*(z[i]-z[j]));w[i]=inv[x];}
  vector<vector<int>>lights;for(unsigned mask=0;mask<(1u<<t);++mask)if(__builtin_popcount(mask)==omitted){vector<int>a;for(int i=0;i<t;++i)if(!(mask>>i&1))a.push_back(i);lights.push_back(a);}
  for(auto ll:lights){light=ll;l=light.size();vector<int>ids(l,roots[top]);bool good=false;
   for(auto &P:topPolys){auto a=filter(ids,P);if(a.empty())continue;int mn=0;for(int u:a)mn+=T[u].mincost;if(mn>lim)continue;
    int deg=P.size()-1;vector<int>Q(ktop+2);function<void(int)>rec=[&](int i){if(good)return;if(i==int(Q.size())){auto b=filter(a,Q);if(!b.empty()&&go(b,top-2))good=true;return;}if(i==deg||i==deg+1){Q[i]=0;rec(i+1);}else for(int x=0;x<17;++x){Q[i]=x;rec(i+1);}};rec(0);if(good)break;
   }
   ++cases;if(good){++passed;cout<<"SURV "<<idx<<" omitted";for(int i=0;i<t;++i)if(find(light.begin(),light.end(),i)==light.end())cout<<' '<<i;cout<<" z";for(int x:z)cout<<' '<<x;cout<<'\n'<<flush;}
  }
  ++idx;cerr<<"orbit "<<idx<<'/'<<sets.size()<<" cases "<<cases<<" passed "<<passed<<" visits ";for(int d=1;d<=12;++d)if(vis[d])cerr<<d<<':'<<vis[d]<<' ';cerr<<'\n';
 }
 cerr<<"FINAL "<<cases<<" passed "<<passed<<'\n';}
