#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <limits>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint64_t;
using Adj=array<unsigned,9>;
int edge(int i,int j){if(i>j)swap(i,j);return j*(j-1)/2+i;}
Adj decode(int n,Mask m){Adj a{};for(int j=1;j<n;++j)for(int i=0;i<j;++i)if((m>>edge(i,j))&1){a[i]|=1u<<j;a[j]|=1u<<i;}return a;}
// Canonical order: stable equitable color partition, then minimum over all
// orders within cells. Isomorphic inputs have the same ordered cell sizes.
// Conversely, equal masks encode isomorphic graphs, irrespective of refinement.
Mask canon(int n,const Adj&a){
 array<int,9> c{},nc{};array<uint64_t,9> keys{};array<int,9> ord{};
 iota(ord.begin(),ord.begin()+n,0);
 for(int i=0;i<n;++i)c[i]=__builtin_popcount(a[i]);
 for(;;){
   for(int i=0;i<n;++i){uint64_t z=(uint64_t)c[i]<<36;for(int j=0;j<n;++j)if(a[i]>>j&1)z+=uint64_t(1)<<(4*c[j]);keys[i]=z;}
   sort(ord.begin(),ord.begin()+n,[&](int i,int j){return keys[i]<keys[j];});
   int k=0;nc[ord[0]]=0;for(int p=1;p<n;++p){if(keys[ord[p]]!=keys[ord[p-1]])++k;nc[ord[p]]=k;}
   bool same=true;for(int i=0;i<n;++i)if(c[i]!=nc[i])same=false;
   c=nc;if(same)break;
 }
 array<vector<int>,9> cells;for(int i=0;i<n;++i)cells[c[i]].push_back(i);
 int k=*max_element(c.begin(),c.begin()+n)+1;array<int,9> p{};Mask best=numeric_limits<Mask>::max();
 function<void(int,int,Mask)> go=[&](int pos,int cell,Mask cur){
   if(pos==n){best=min(best,cur);return;}
   while(cells[cell].empty())++cell;
   auto &v=cells[cell];int sz=v.size();
   // Exact twins need not be permuted: their transposition is an automorphism.
   for(int t=0;t<sz;++t){int u=v[t];bool dup=false;
     for(int s=0;s<t;++s){int w=v[s];unsigned both=(1u<<u)|(1u<<w);if((a[u]&~both)==(a[w]&~both)){dup=true;break;}}
     if(dup)continue;
     Mask z=cur;for(int i=0;i<pos;++i)if(a[u]>>p[i]&1)z|=Mask(1)<<edge(i,pos);
     p[pos]=u;swap(v[t],v.back());v.pop_back();go(pos+1,cell,z);v.push_back(u);swap(v[t],v.back());
   }
 };
 go(0,0,0);assert(best!=numeric_limits<Mask>::max());return best;
}
bool geodetic(int n,const Adj&a){unsigned all=(1u<<n)-1;
 for(int r=0;r<n;++r){unsigned seen=1u<<r,layer=seen;while(layer){unsigned next=0;for(unsigned x=layer;x;x&=x-1){int u=__builtin_ctz(x);unsigned cand=a[u]&~seen;if(cand&next)return false;next|=cand;}seen|=next;layer=next;}if(seen!=all)return false;}
 return true;
}
string code(int n,const Adj&a,int r,bool unrooted=false){array<int,9>d;d.fill(-1);d[r]=0;array<vector<int>,9>children;vector<int>q{r};for(size_t t=0;t<q.size();++t){int u=q[t];for(int v=0;v<n;++v)if(a[u]>>v&1){if(d[v]==-1){d[v]=d[u]+1;children[u].push_back(v);q.push_back(v);}else assert(d[v]!=d[u]+1); /* if discovered by u, v examined exactly once */}}
 function<string(int)> rec=[&](int u){vector<string>s;for(int v:children[u])s.push_back(rec(v));sort(s.begin(),s.end());string z="(";for(auto&x:s)z+=x;return z+")";};if(!unrooted)return rec(r);
 Adj t{};for(int u=0;u<n;++u)for(int v:children[u]){t[u]|=1u<<v;t[v]|=1u<<u;}
 function<string(int,int)> und=[&](int u,int p){vector<string>s;for(int v=0;v<n;++v)if(v!=p&&(t[u]>>v&1))s.push_back(und(v,u));sort(s.begin(),s.end());string z="(";for(auto&x:s)z+=x;return z+")";};
 string ans=und(0,-1);for(int u=1;u<n;++u)ans=min(ans,und(u,-1));return ans;
}
vector<string> deck(int n,const Adj&a,bool unrooted=false){vector<string>z;for(int r=0;r<n;++r)z.push_back(code(n,a,r,unrooted));sort(z.begin(),z.end());return z;}
int main(){
 vector<Mask> old{0};const int allcount[]={0,1,1,2,6,21,112,853,11117};const int geocount[]={0,1,1,2,4,10,23,66,185,586};
 for(int n=1;n<=9;++n){unordered_set<Mask> next;
   if(n==1)next.insert(0);else for(Mask m:old)for(unsigned s=1;s<(1u<<(n-1));++s){Mask x=m|(Mask(s)<<((n-1)*(n-2)/2));Adj a=decode(n,x);if(n==9&&!geodetic(n,a))continue;next.insert(canon(n,a));}
   if(n<=8)assert((int)next.size()==allcount[n]);
   map<vector<string>,Mask> seen,unseen;int num=0,coll=0,ucoll=0;
   for(Mask m:next){Adj a=decode(n,m);if(!geodetic(n,a))continue;++num;auto [it,fresh]=seen.emplace(deck(n,a),m);if(!fresh){++coll;cout<<"collision "<<n<<" "<<it->second<<" "<<m<<"\n";}auto [uit,ufresh]=unseen.emplace(deck(n,a,true),m);if(!ufresh){++ucoll;cout<<"unrooted collision "<<n<<" "<<uit->second<<" "<<m<<"\n";}}
   cout<<n<<" retained="<<next.size()<<" geodetic="<<num<<" decks="<<seen.size()<<" collisions="<<coll<<" unrooted_decks="<<unseen.size()<<" unrooted_collisions="<<ucoll<<endl;
   assert(num==geocount[n]&&coll==0);old.assign(next.begin(),next.end());
 }
}
