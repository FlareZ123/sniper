// Exact rank-stable connected rank-four residual census.
// C++17; compile without -DNDEBUG.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;
using I=__int128_t;using U=uint64_t;
using Graph=vector<int>;
int pc(int x){return __builtin_popcount((unsigned)x);}
U canon(const Graph& g){
 int n=g.size();vector<vector<int>>groups(5);for(int i=0;i<n;++i)groups[pc(g[i])].push_back(i);
 vector<int> p;for(auto& grp:groups)for(int v:grp)p.push_back(v);
 U best=~U(0);auto visit=[&](auto&& self,int k,int lo)->void{
  if(k==5){U x=0;for(int i=0;i<n;++i)for(int j=0;j<i;++j)x=(x<<1)|((g[p[i]]>>p[j])&1);best=min(best,x);return;}
  int hi=lo+groups[k].size();do{self(self,k+1,hi);}while(next_permutation(p.begin()+lo,p.begin()+hi));
 };visit(visit,0,0);return best;
}
struct Rank {
 int n; vector<array<long long,10>>P;vector<int> cl,done;
 Rank(const Graph& g):n(g.size()),P(1<<n),cl(1<<n),done(1<<n){cl[0]=1;P[0][0]=1;done[0]=1;
  for(int m=1;m<(1<<n);++m){int v=__builtin_ctz((unsigned)m),r=m^(1<<v);cl[m]=cl[r]&&!(r&~g[v]);}}
 const array<long long,10>& poly(int m){
  if(done[m])return P[m];done[m]=1;int u=m&-m,r=m^u;
  for(int s=r;;s=(s-1)&r){if(cl[s|u]){int k=pc(s);auto& q=poly(r^s);for(int j=0;j+k<=n;++j)P[m][j+k]+=q[j];}if(!s)break;}
  return P[m];
 }
 int degree(int m){auto&q=poly(m);for(int i=n;i>=0;--i)if(q[i])return i;assert(0);return 0;}
};
I power(I x,int n){I r=1;while(n--)r*=x;return r;}
bool realquartic(array<long long,10> const&p){
 I a=p[1],b=p[2],c=p[3],d=p[4];I F=3*a*a-8*b,G=3*power(a,4)+16*b*b-16*a*a*b+16*a*c-64*d;
 int dt[][5]={{256,0,0,0,3},{-192,1,0,1,2},{-128,0,2,0,2},{144,0,1,2,1},{-27,0,0,4,0},{144,2,1,0,2},{-6,2,0,2,1},{-80,1,2,1,1},{18,1,1,3,0},{16,0,4,0,1},{-4,0,3,2,0},{-27,4,0,0,2},{18,3,1,1,1},{-4,3,0,3,0},{-4,2,3,0,1},{1,2,2,2,0}};
 I D=0;for(auto& t:dt)D+=I(t[0])*power(a,t[1])*power(b,t[2])*power(c,t[3])*power(d,t[4]);
 return F>=0&&G>=0&&D>=0;
}
bool connected(Graph const&g){if(g.empty())return false;int s=1,old=0;while(old!=s){old=s;for(int i=0;i<(int)g.size();++i)if(s>>i&1)s|=g[i];}return pc(s)==(int)g.size();}
int main(){vector<Graph>gs(1);long long total=0;
 const long long expected_g[]={1,1,2,4,11,34,122,501,2013,5482};
 const long long expected_r[]={0,0,0,0,0,1,22,261,1614,4942};
 const long long expected_s[]={0,0,0,0,0,0,0,1,7,228};
 for(int n=0;n<=9;++n){long long stable=0,rankfour=0;int full=(1<<n)-1;
 for(auto&g:gs){Rank p(g);int r=p.degree(full);assert(r<=4);if(r!=4)continue;rankfour++;if(!connected(g))continue;bool st=true;for(int i=0;i<n;++i)if(p.degree(full^(1<<i))!=r){st=false;break;}
  if(st){stable++;assert(realquartic(p.poly(full)));}}
 total+=stable;cout<<n<<" graphs "<<gs.size()<<" rank4 "<<rankfour<<" connected stable rank4 "<<stable<<endl;
 assert((long long)gs.size()==expected_g[n]&&rankfour==expected_r[n]&&stable==expected_s[n]);
 if(n==9)break;
 unordered_map<U,Graph> nxt;
 for(auto&g:gs){int forbidden=0;for(int i=0;i<n;++i)if(pc(g[i])==4)forbidden|=1<<i;
  for(int m=0;m<(1<<n);++m){if((m&forbidden)||pc(m)>4)continue;Graph h=g;for(int i=0;i<n;++i)if(m>>i&1)h[i]|=1<<n;h.push_back(m);
   Rank p(h);if(p.degree((1<<(n+1))-1)>4)continue;U key=canon(h);if(nxt.find(key)==nxt.end())nxt.emplace(key,move(h));}}
 gs.clear();gs.reserve(nxt.size());for(auto&kv:nxt)gs.push_back(move(kv.second));
 }cout<<"total stable "<<total<<endl;assert(total==236);
}
