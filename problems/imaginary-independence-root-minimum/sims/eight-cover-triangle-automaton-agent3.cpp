#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
#include <unordered_set>
#include <unordered_map>
#include <functional>
using namespace std;using U=uint64_t;
struct State{int m,e,t,p0,p1,p2,v,w;};
int cap[10][37];bool actual[10][37][85];int maxe[10],maxt[10];
void gen(int k,const string& prefix){for(int n=0;n<=k;n++){fill(cap[n],cap[n]+37,-1);vector<U> tri,quad;int idx[10][10]{};int j=0;
// Same column-major edge index as the incremental canonical census.
for(int b=1;b<n;b++)for(int a=0;a<b;a++)idx[a][b]=j++;
for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++){U t=(1ULL<<idx[a][b])|(1ULL<<idx[a][c])|(1ULL<<idx[b][c]);tri.push_back(t);for(int d=c+1;d<n;d++)quad.push_back(t|(1ULL<<idx[a][d])|(1ULL<<idx[b][d])|(1ULL<<idx[c][d]));}
vector<U> gs;if(n<=1)gs={0};else {ifstream in(prefix+to_string(n));assert(in);U m;while(in>>m)gs.push_back(m);}const int expected[]={1,1,2,4,11,34,156,1044,12346};assert(gs.size()==expected[n]);for(U g:gs){bool ok=true;for(U q:quad)if((g&q)==q){ok=false;break;}if(!ok)continue;int e=__builtin_popcountll(g),t=0;for(U q:tri)t+=(g&q)==q;cap[n][e]=max(cap[n][e],t);actual[n][e][t]=true;maxe[n]=max(maxe[n],e);maxt[n]=max(maxt[n],t);}}}
U enc(State s){assert(s.m>=0&&s.m<16&&s.e>=0&&s.e<64&&s.t>=0&&s.t<64);assert(s.p0>=-128&&s.p0<128&&s.p1>=-128&&s.p1<128&&s.p2>=-128&&s.p2<128);assert(s.v>=-64&&s.v<64&&s.w>=-64&&s.w<64);U a=s.m;a=(a<<6)|s.e;a=(a<<6)|s.t;a=(a<<8)|(s.p0+128);a=(a<<8)|(s.p1+128);a=(a<<8)|(s.p2+128);a=(a<<7)|(s.v+64);a=(a<<7)|(s.w+64);return a;}
void check(int k,int h){int E=maxe[k],T=maxt[k],V=((k+E+T)*(h+1)+2*T)/((h+1)*(h+1));unordered_map<U,int>memo;unordered_set<U>active;constexpr int INF=1000000;
auto finish=[&](State s){vector<int>out;if(s.t)return out;int y=s.e;for(int x=0;x<=s.m;x++){int num=s.p0-x+y+2*h*s.v-h*s.w;if(num%(h+1))continue;int v0=num/(h+1);if(abs(v0)>V)continue;if(s.p1+x-2*y-(s.m-x)==-2*h*v0+h*s.v&&s.p2+y+s.m-x+1==h*v0)out.push_back(x);}return out;};
auto next=[&](State s,auto f){int base=s.p0+2*h*s.v-h*s.w;for(int m=0;m<=s.m;m++)for(int e=0;e<=min(s.e,maxe[m]);e++){int tcap=min(s.t,cap[m][e]);if(tcap<0)continue;int x=s.m-m,y=s.e-e;int first=(base-x+y-s.t)%(h+1);if(first<0)first+=h+1;first=(h+1-first)%(h+1);for(int t=first;t<=tcap;t+=h+1){int z=s.t-t;int v=(base-x+y-z)/(h+1);if(abs(v)>V)continue;State dst{m,e,t,s.p1+x-2*y+3*z,s.p2+y-3*z,z,v,s.v};if(enc(dst)!=enc(s))f(dst,x,y,z);}}};
function<int(State)>ways=[&](State s){U u=enc(s);auto it=memo.find(u);if(it!=memo.end())return it->second;assert(active.insert(u).second);int best=finish(s).empty()?INF:0;next(s,[&](State dst,int x,int y,int z){int w=ways(dst);if(w<INF)best=min(best,w+1);});active.erase(u);memo[u]=best;return best;};
int best=INF;vector<State> starts;for(int e=0;e<=E;e++)for(int t=0;t<=cap[k][e];t++)if(actual[k][e][t]){State s{k,e,t,0,0,0,0,0};int n=ways(s);if(n<INF)starts.push_back(s);best=min(best,n);}
cout<<"STARTS "<<k<<' '<<h<<' '<<starts.size()<<" MINMAX "<<(best<INF?best+2:0)<<" STATES "<<memo.size()<<endl;
if(h>=5){assert(starts.empty());return;}
struct Hist{int a,x,y,z;}; vector<Hist> hs;long long total=0,gaps=0,passed=0;int maxR=0;
function<void(State,int,int,bool)> search=[&](State s,int e,int t,bool gap){if(ways(s)==INF)return;if(!hs.empty()&&!s.p0&&!s.p1&&!s.p2&&!s.v&&!s.w)gap=true;for(int x:finish(s)){hs.push_back({2,x,s.e,0});hs.push_back({1,s.m-x,0,0});++total;gaps+=gap;int r=hs.size();maxR=max(maxR,r);vector<int>d;for(int i=0;i<r;i++){auto u=hs[i];for(int j=0;j<u.x;j++)d.push_back(r-i);}assert((int)d.size()==k);bool ok=true;
for(int i=0;i<r;i++){auto u=hs[i];int a=r-i,ne=0,nt=0;for(int i=0;i<k;i++)if(d[i]<=a)for(int j=0;j<i;j++)if(d[j]<=a){if(d[i]+d[j]>=a)ne++;for(int l=0;l<j;l++)if(d[l]<=a&&d[i]+d[j]+d[l]>=a)nt++;}if(ne<u.y||nt<u.z)ok=false;}
if(ok||gap){++passed;cout<<"PROFILE "<<r<<' '<<e<<' '<<t<<" gap="<<gap<<" ok="<<ok;for(int i=0;i<r;i++){auto u=hs[i];if(u.x||u.y||u.z)cout<<" ; "<<r-i<<' '<<u.x<<' '<<u.y<<' '<<u.z;}cout<<'\n';}
hs.pop_back();hs.pop_back();}next(s,[&](State dst,int x,int y,int z){if(ways(dst)<INF){hs.push_back({0,x,y,z});search(dst,e,t,gap);hs.pop_back();}});};
for(auto s:starts)search(s,s.e,s.t,false);cout<<"TOTAL "<<total<<" GAPS "<<gaps<<" PASSED "<<passed<<" MAXR "<<maxR<<endl;
assert(!gaps);if(h==3)assert(total==11&&passed==0&&maxR==15);if(h==4)assert(total==239&&passed==187&&maxR==19);}
int main(int argc,char**argv){assert(argc==3);int k=8,h=stoi(argv[2]);gen(k,argv[1]);assert(maxe[k]==21&&maxt[k]==18);if(h)check(k,h);else for(int h=3;h<=1+k+maxe[k]+maxt[k];h++)check(k,h);}
