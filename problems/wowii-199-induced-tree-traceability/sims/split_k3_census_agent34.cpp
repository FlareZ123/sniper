#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=uint32_t;
int m,c,R,A;vector<int> rows,types;array<int,20> degs;uint64_t nodes,cases,searchnodes;vector<U> adj;vector<U> bad;
int pc(U x){return __builtin_popcount(x);}int bit(U x){return __builtin_ctz(x);}
bool dfs_path(int v,U rem){++searchnodes;if(!rem)return true;U b=1u<<v;if(bad[rem]&b)return false;U opts=adj[v]&rem;vector<pair<int,int>> q;while(opts){int w=bit(opts);opts&=opts-1;q.push_back({pc(adj[w]&rem),w});}sort(q.begin(),q.end());for(auto [d,w]:q)if(dfs_path(w,rem^(1u<<w)))return true;bad[rem]|=b;return false;}
bool traceable(){int n=m+c;assert(n<=17);adj.assign(n,0);bad.assign(1u<<n,0);U full=(1u<<n)-1,C=full^((1u<<m)-1);for(int j=0;j<c;j++){int v=m+j;adj[v]=(C^(1u<<v))|rows[j];for(int i=0;i<m;i++)if(rows[j]>>i&1)adj[i]|=1u<<v;}vector<int> vs(n);iota(vs.begin(),vs.end(),0);sort(vs.begin(),vs.end(),[](int u,int v){return pc(adj[u])<pc(adj[v]);});for(int v:vs)if(dfs_path(v,full^(1u<<v)))return true;return false;}
void enumerate(int left,const vector<int>& avail){++nodes;int outside=0;for(int i=0;i<m;i++){if(degs[i]+left<3)return;if(i>=R)outside+=max(0,3-degs[i]);}if(outside>left)return;if(!left){++cases;assert((int)rows.size()==c);for(int i=0;i<m;i++)assert(degs[i]>=3);if(!traceable()){cerr<<"COUNTEREXAMPLE m="<<m<<" c="<<c<<" R="<<R<<" rows=";for(int x:rows)cerr<<x<<",";cerr<<"\n";exit(1);}return;}if(avail.empty())return;
 // A lower bound on needed rows per column; only currently compatible types can be used.
 U cover=0;for(int r:avail)cover|=r;for(int i=0;i<m;i++)if(degs[i]<3&&!(cover>>i&1))return;
 for(size_t j=0;j<avail.size();j++){int r=avail[j];vector<int> next;for(size_t z=j;z<avail.size();z++)if(pc(r^avail[z])<=3)next.push_back(avail[z]);rows.push_back(r);for(int i=0;i<m;i++)degs[i]+=r>>i&1;enumerate(left-1,next);for(int i=0;i<m;i++)degs[i]-=r>>i&1;rows.pop_back();}}
int main(){uint64_t N=0,C=0,P=0;for(m=1;m<=7;m++)for(c=m+1;2*c<3*m;c++)for(R=1;R<=min(m,4);R++){if(3*(m-R)>c-1)continue;A=(1<<R)-1;types.clear();for(int r=1;r<(1<<m);r++)if(pc(r)<=R&&pc(r^A)<=3)types.push_back(r);rows={A};degs.fill(0);for(int i=0;i<R;i++)degs[i]=1;nodes=cases=searchnodes=0;enumerate(c-1,types);cout<<"m="<<m<<" c="<<c<<" R="<<R<<" types="<<types.size()<<" nodes="<<nodes<<" cases="<<cases<<" pathnodes="<<searchnodes<<endl;N+=nodes;C+=cases;P+=searchnodes;}cout<<"PASS nodes="<<N<<" cases="<<C<<" pathnodes="<<P<<endl;}
