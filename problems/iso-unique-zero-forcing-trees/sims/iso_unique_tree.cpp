// Input: case count, then n and n-1 zero-indexed edges per case.
// --check: compare with literal zero-forcing enumeration (n<=24).
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <utility>
#include <vector>
using namespace std;
using Adj=vector<vector<int>>;
// Exact list interning by prefix partition. Only touched buckets cleared.
struct Interner{
 vector<vector<int>> bucket;
 explicit Interner(int K):bucket(K){}
 int run(const vector<int>& vs,const Adj& sig,vector<int>& id){
  vector<pair<int,vector<int>>> st;st.emplace_back(0,vs);int kinds=0;
  while(!st.empty()){
   auto [p,g]=move(st.back());st.pop_back();vector<int> touched;int end=-1;
   for(int v:g){if(p==(int)sig[v].size()){if(end<0)end=kinds++;id[v]=end;}
    else{int x=sig[v][p];assert(0<=x&&x<(int)bucket.size());if(bucket[x].empty())touched.push_back(x);bucket[x].push_back(v);}}
   for(int x:touched){st.emplace_back(p+1,move(bucket[x]));bucket[x].clear();}
  }return kinds;
 }
};
// Unique centroid or virtual root on the unique balanced edge.
vector<int> orbits(Adj a,vector<int> col,int K){
 int n=a.size();vector<int> par(n,-1),order{0},sz(n,1);
 for(int i=0;i<n;++i){int u=order[i];for(int v:a[u])if(v!=par[u]){par[v]=u;order.push_back(v);}}
 for(int i=n-1;i>0;--i)sz[par[order[i]]]+=sz[order[i]];
 int root=-1,b=-1;
 for(int u=0;u<n;++u){int mx=n-sz[u];for(int v:a[u])if(par[v]==u)mx=max(mx,sz[v]);if(2LL*mx<=n)root=u;if(u&&2LL*sz[u]==n)b=u;}
 assert(root>=0);
 if(b>=0){int u=b,v=par[u];auto rm=[&](int x,int y){auto it=find(a[x].begin(),a[x].end(),y);assert(it!=a[x].end());a[x].erase(it);};rm(u,v);rm(v,u);root=n++;a.push_back({u,v});a[u].push_back(root);a[v].push_back(root);col.push_back(0);}
 par.assign(n,-1);order={root};vector<int> dep(n);Adj level;
 for(int i=0;i<n;++i){int u=order[i],d=dep[u];if(d==(int)level.size())level.emplace_back();level[d].push_back(u);for(int v:a[u])if(v!=par[u]){par[v]=u;dep[v]=d+1;order.push_back(v);}}
 int h=level.size();Interner in(max(n+1,K));vector<int> type(n),orb(n),k(h),out(n);Adj sig(n);
 // Type identifiers are local to each depth. Child lists sorted by buckets.
 for(int d=h-1;d>=0;--d){for(int u:level[d])sig[u]={col[u]};
  if(d+1<h){Adj by(k[d+1]);for(int v:level[d+1])by[type[v]].push_back(v);for(int t=0;t<(int)by.size();++t)for(int v:by[t])sig[par[v]].push_back(t);}
  k[d]=in.run(level[d],sig,type);for(int u:level[d])sig[u].clear();}
 int offset=1;for(int d=1;d<h;++d){for(int u:level[d])sig[u]={orb[par[u]],type[u]};int c=in.run(level[d],sig,orb);for(int u:level[d]){out[u]=offset+orb[u];sig[u].clear();}offset+=c;}return out;
}
bool recognize(const Adj& orig){
 int n=orig.size();if(n<=2)return true;
 vector<int> rem(n),color(n),idx(n,-1);
 for(int u=0;u<n;++u)if(orig[u].size()>1){int c=0;for(int v:orig[u])if(orig[v].size()==1&&++c>2){rem[v]=1;++color[u];}}
 int m=0;for(int u=0;u<n;++u)if(!rem[u])idx[u]=m++;
 Adj a(m),f(m);vector<int> col(m);
 for(int u=0;u<n;++u)if(!rem[u]){int x=idx[u];col[x]=color[u];for(int v:orig[u])if(!rem[v])a[x].push_back(idx[v]);}
 // Interior cover = exact degree prescription min(2,degree).
 vector<int> par(m,-1),order{0},left(m);for(int u=0;u<m;++u)left[u]=min(2,(int)a[u].size());
 for(int i=0;i<m;++i){int u=order[i];for(int v:a[u])if(v!=par[u]){par[v]=u;order.push_back(v);}}
 for(int i=m-1;i>0;--i){int u=order[i];if(left[u]<0||left[u]>1)return false;if(left[u]){int v=par[u];--left[v];f[u].push_back(v);f[v].push_back(u);}}
 if(left[0])return false;
 auto orbit=orbits(a,col,n+1);vector<char> seen(m);
 for(int u=0;u<m;++u)if(f[u].size()<=1&&!seen[u]){int x=u,p=-1;while(true){seen[x]=1;int y=-1;for(int v:f[x])if(v!=p){y=v;break;}if(y<0)break;p=x;x=y;}if(orbit[u]!=orbit[x])return false;}
 for(char s:seen)assert(s);return true;
}
// Independent reference: literal propagation and colored-tree canonical
// parentheses minimized over every possible root. Used only under --check.
string marked(const Adj& a,int u,int p,uint64_t S){vector<string> ch;for(int v:a[u])if(v!=p)ch.push_back(marked(a,v,u,S));sort(ch.begin(),ch.end());string s=(S>>u&1)?"[":"(";for(auto& x:ch)s+=x;return s+((S>>u&1)?"]":")");}
string canon(const Adj& a,uint64_t S){string s=marked(a,0,-1,S);for(int u=1;u<(int)a.size();++u)s=min(s,marked(a,u,-1,S));return s;}
bool brute(const Adj& a){int n=a.size();assert(n<=24);uint64_t all=(1ULL<<n)-1;vector<uint64_t> adj(n);for(int u=0;u<n;++u)for(int v:a[u])adj[u]|=1ULL<<v;
 auto force=[&](uint64_t B){while(B!=all){uint64_t N=B;for(uint64_t q=B;q;q&=q-1){int u=__builtin_ctzll(q);uint64_t w=adj[u]&~B;if(w&&!(w&(w-1)))N|=w;}if(N==B)return false;B=N;}return true;};
 int k=n+1;string code;bool unique=true;for(uint64_t S=1;S<=all;++S){int j=__builtin_popcountll(S);if(j>k||!force(S))continue;if(j<k){k=j;code=canon(a,S);unique=true;}else if(unique&&code!=canon(a,S))unique=false;}return unique;
}
int main(int argc,char** argv){ios::sync_with_stdio(false);cin.tie(nullptr);bool check=argc>1&&string(argv[1])=="--check";int cases;if(!(cin>>cases))return 0;vector<int> yes(25),total(25);int N=0;
 for(int j=0;j<cases;++j){int n;cin>>n;Adj a(n);for(int i=1;i<n;++i){int u,v;cin>>u>>v;a[u].push_back(v);a[v].push_back(u);}bool ans=recognize(a);if(check){bool b=brute(a);if(ans!=b){cerr<<"Mismatch n="<<n<<" result="<<ans<<" brute="<<b<<"\n";for(int u=0;u<n;++u)for(int v:a[u])if(u<v)cerr<<u<<" "<<v<<"\n";return 1;}yes[n]+=ans;++total[n];++N;}else cout<<(ans?"YES":"NO")<<'\n';}
 if(check){for(int n=1;n<25;++n)if(total[n])cout<<"n="<<n<<" trees="<<total[n]<<" yes="<<yes[n]<<'\n';cout<<"PASS "<<N<<" trees\n";}
}
