#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <random>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint32_t;using H=uint64_t;
static mt19937_64 rng(20261203);
H coeff[32][32];
struct Tree{
 int n; vector<vector<int>> adj; vector<U> cuts; int dist[24][24]{}; U terminals=0,all=0;vector<int> internal,centers;
 Tree(int n):n(n),adj(n){all=(1u<<n)-1;}
 U dfs(int v,int p){U s=1u<<v;for(int u:adj[v])if(u!=p){U a=dfs(u,v);cuts.push_back(a);s|=a;}return s;}
 void dd(int r,int v,int p,int d){dist[r][v]=d;for(int u:adj[v])if(u!=p)dd(r,u,v,d+1);}
 void init(){dfs(0,-1);int best=n;for(int v=0;v<n;v++){if(adj[v].size()==1)terminals|=1u<<v;else internal.push_back(v);dd(v,v,-1,0);int h=*max_element(dist[v],dist[v]+n);if(h<best){best=h;centers.clear();}if(h==best)centers.push_back(v);}}
 string canonroot(int v,int p,U mask){vector<string> a;for(int u:adj[v])if(u!=p)a.push_back(canonroot(u,v,mask));sort(a.begin(),a.end());string s="(";s+=((mask>>v)&1)?'1':'0';for(auto &x:a)s+=x;return s+")";}
 string canon(U mask){string s;for(int v:centers){string t=canonroot(v,-1,mask);if(s.empty()||t<s)s=t;}return s;}
 string cheap(U mask){int k=__builtin_popcount(mask);array<unsigned char,50> s{};s[0]=k;for(U A:cuts){int a=__builtin_popcount(mask&A);s[1+min(a,k-a)]++;}for(U a=mask;a;a&=a-1){int v=__builtin_ctz(a);for(U b=a&(a-1);b;b&=b-1){int w=__builtin_ctz(b);s[25+dist[v][w]]++;}}return string((char*)s.data(),s.size());}
 H full_hash(U mask){vector<int> vs;for(U a=mask;a;a&=a-1)vs.push_back(__builtin_ctz(a));int k=vs.size();U end=1u<<k,whole=end-1;vector<U> sc;for(U cut:cuts){U a=0;for(int i=0;i<k;i++)if(cut&(1u<<vs[i]))a|=1u<<i;sc.push_back(a);}vector<int> lens(end);for(U x=1;x<end;x++){int z=0;for(U a:sc)if((x&a)&&(x&(whole^a)))z++;lens[x]=z;}vector<H> f(end);f[0]=1;for(U x=0;x<end;x++){int t=__builtin_popcount(x);for(U a=whole^x;a;a&=a-1){U y=x|(a&-a);f[y]+=f[x]*coeff[t][lens[y]-lens[x]];}}return f[whole];}
};
int main(){for(auto &row:coeff)for(H &x:row)x=rng()|1;int n,prev=0;long long trees=0,configs=0,cheapPairs=0,isoSkip=0,hashes=0;while(cin>>n){if(n!=prev){if(prev)cerr<<"m="<<prev<<" trees="<<trees<<" configs="<<configs<<" cheap_inequivalent_pairs="<<cheapPairs<<" iso_skips="<<isoSkip<<" exact_hashes="<<hashes<<"\n";prev=n;trees=configs=cheapPairs=isoSkip=hashes=0;}Tree T(n);for(int i=1;i<n;i++){int a,b;cin>>a>>b;T.adj[a].push_back(b);T.adj[b].push_back(a);}T.init();trees++;
 unordered_map<string,vector<U>> groups;unordered_map<U,string> canonical;unordered_map<U,H> fh;
 int h=T.internal.size();for(U i=0;i<(1u<<h);i++){U mask=T.terminals;for(int j=0;j<h;j++)if(i&(1u<<j))mask|=1u<<T.internal[j];configs++;auto &group=groups[T.cheap(mask)];if(group.empty()){group.push_back(mask);continue;}string c=T.canon(mask);bool same=false;for(U other:group){auto it=canonical.find(other);if(it==canonical.end())it=canonical.emplace(other,T.canon(other)).first;if(it->second==c){isoSkip++;same=true;break;}}if(same)continue;canonical.emplace(mask,c);for(U other:group){cheapPairs++;auto a=fh.find(other);if(a==fh.end()){a=fh.emplace(other,T.full_hash(other)).first;hashes++;}auto b=fh.find(mask);if(b==fh.end()){b=fh.emplace(mask,T.full_hash(mask)).first;hashes++;}if(a->second==b->second){cout<<"HASH MATCH m="<<n<<" masks="<<other<<","<<mask<<" edges=";for(int v=0;v<n;v++)for(int u:T.adj[v])if(v<u)cout<<v<<","<<u<<";";cout<<" hash="<<a->second<<endl;}}group.push_back(mask);}
 }if(prev)cerr<<"m="<<prev<<" trees="<<trees<<" configs="<<configs<<" cheap_inequivalent_pairs="<<cheapPairs<<" iso_skips="<<isoSkip<<" exact_hashes="<<hashes<<"\n";
}
