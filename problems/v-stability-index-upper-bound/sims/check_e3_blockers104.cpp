#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using A=array<int,8>; using Row=pair<int,int>;
struct Pt{int s,t,bi,bj; A w;};
long long ideals,groups,subsets,boxes,holes,socles;
int d,n; vector<Row> uv;
int cap(A a){int best=-1;for(int s=0;s<d;s++)for(int t=0;t<d;t++){int k=s+t;bool ok=true;for(int i=0;i<n;i++){int v=a[i]-s*uv[i].first-t*uv[i].second;if(v<0){ok=false;break;}k+=v/d;}if(ok)best=max(best,k);}return best;}
vector<Pt> pick;
void check(){++subsets; A a{};int used=0;for(int i=0;i<n;i++){int ma=-1,who=-1,ties=0;for(int j=0;j<n;j++){int w=pick[j].w[i];if(w>ma){ma=w;who=j;ties=1;}else if(w==ma)++ties;}if(ties!=1||ma<d||(used>>who&1))return;used|=1<<who;a[i]=ma-d;}++boxes;int k=(accumulate(a.begin(),a.end(),0)-2)/d;assert(accumulate(a.begin(),a.end(),0)==k*d+2);if(k<1||cap(a)>=k)return;++holes;for(int i=0;i<n;i++){A b=a;++b[i];if(cap(b)<k)return;}++socles;cout<<"COUNTER d="<<d<<" n="<<n<<" uv=";for(auto [u,v]:uv)cout<<u<<","<<v<<";";cout<<" a=";for(int i=0;i<n;i++)cout<<a[i]<<",";cout<<" k="<<k<<endl;}
void dfs(vector<Pt> const &P,int pos,int s,int t){if((int)pick.size()==n){check();return;}if(d-1-s<n-(int)pick.size()||t<n-(int)pick.size())return;for(int i=pos;i<(int)P.size();i++){auto &p=P[i];if(p.s<=s||p.t>=t)continue;pick.push_back(p);dfs(P,i+1,p.s,p.t);pick.pop_back();}}
void run(){n=uv.size();++ideals;map<uint64_t,vector<Pt>> g;for(int s=0;s<d;s++)for(int t=0;t<d;t++)for(int i=0;i<n;i++)for(int j=i;j<n;j++){Pt p{s,t,i,j,{}};uint64_t code=0;for(int r=0;r<n;r++){p.w[r]=s*uv[r].first+t*uv[r].second+(r==i)+(r==j);code=code*d+p.w[r]%d;}g[code].push_back(p);}for(auto &[_,P]:g){if((int)P.size()<n)continue;++groups;dfs(P,0,-1,d);}}
void gen(int a,int b,int pos,vector<Row>const&all){if(a==0&&b==0){if(uv.size()<4)return;vector<Row>w;for(auto [u,v]:uv)w.emplace_back(v,u);sort(w.begin(),w.end());if(uv>w)return;run();return;}if(uv.size()>=size_t(d))return;for(int j=pos;j<(int)all.size();j++){auto [u,v]=all[j];if(u>a||v>b)continue;bool prop=false;for(auto [x,y]:uv)if(x*v==y*u){prop=true;break;}if(prop)continue;uv.emplace_back(u,v);gen(a-u,b-v,j,all);uv.pop_back();}}
int main(){for(d=3;d<=8;d++){ideals=groups=subsets=boxes=holes=socles=0;vector<Row>all;for(int u=0;u<d;u++)for(int v=0;v<d;v++)if(u||v)all.emplace_back(u,v);gen(d,d,0,all);cout<<"d="<<d<<" ideals="<<ideals<<" groups="<<groups<<" subsets="<<subsets<<" boxes="<<boxes<<" holes="<<holes<<" socles="<<socles<<endl;}}
