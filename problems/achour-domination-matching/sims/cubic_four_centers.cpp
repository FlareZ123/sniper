#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint32_t;
const int N=16,T=12,K=4,B=6;
U adj[N],hAdj[T];int group[T];
uint64_t cases=0,connected=0,direct=0,exact=0,types=0,nodes=0;
inline int pc(U x){return __builtin_popcount(x);}inline int low(U x){return __builtin_ctz(x);}
bool search(U left,U blocked,int m){
 ++nodes;
 if(m>B) return false;
 if(!left)return true;
 if(m+(pc(blocked&left)+1)/2>B)return false;
 U q=left;int u=-1,best=100;
 while(q){int v=low(q);q&=q-1;int d=pc(adj[v]&left);if(!d){if((blocked>>v)&1)return false;return search(left^(1u<<v),blocked|adj[v],m);}int cost=d+(!((blocked>>v)&1));if(cost<best){best=cost;u=v;}}
 U rest=left^(1u<<u);
 if(!((blocked>>u)&1) && search(rest,blocked|adj[u],m))return true;
 U nbr=adj[u]&rest;
 while(nbr){int v=low(nbr);nbr&=nbr-1;if(search(rest^(1u<<v),blocked,m+1))return true;}
 return false;
}
vector<U> expmasks;
int m0;
bool check(){
 ++cases;
 for(int v=0;v<T;v++)adj[v]=hAdj[v]|(1u<<(T+group[v]));
 for(int s=0;s<K;s++)adj[T+s]=0;
 for(int v=0;v<T;v++)adj[T+group[v]]|=1u<<v;
 U seen=1,front=1;
 while(front){int v=low(front);front&=front-1;U next=adj[v]&~seen;seen|=next;front|=next;}
 if(pc(seen)!=N)return true;
 ++connected;
 for(U C=0;C<(1u<<K);C++) if(pc(C)<=B-m0){bool ok=true;for(U E:expmasks){bool has=false;while(E){int v=low(E);E&=E-1;if(C&(1u<<group[v])){has=true;break;}}if(!has){ok=false;break;}}if(ok){++direct;return true;}}
 ++exact;
 if(search((1u<<N)-1,0,0))return true;
 cerr<<"COUNTEREXAMPLE groups ";for(int v=0;v<T;v++)cerr<<group[v]<<' ';cerr<<"\nedges ";for(int v=0;v<N;v++)for(int w=v+1;w<N;w++)if(adj[v]&(1u<<w))cerr<<v<<','<<w<<' ';cerr<<'\n';return false;
}
int counts[K];
bool groups(int v,int ng){if(v==T)return check();for(int g=0;g<min(ng+1,K);g++){if(counts[g]==3)continue;group[v]=g;counts[g]++;if(!groups(v+1,max(ng,g+1)))return false;counts[g]--;}return true;}
vector<pair<int,bool>> comp;vector<pair<int,bool>> options;
bool gen(int rem,int first){
 if(!rem){
  ++types;expmasks.clear();m0=0;fill(hAdj,hAdj+T,0);int off=0;
  for(auto [n,cy]:comp){m0+=n/2;for(int v=off;v<off+n-1;v++){hAdj[v]|=1u<<(v+1);hAdj[v+1]|=1u<<v;}if(cy){hAdj[off]|=1u<<(off+n-1);hAdj[off+n-1]|=1u<<off;}if(n%2){U E=0;for(int j=0;j<n;j++)if(cy||j%2==0)E|=1u<<(off+j);expmasks.push_back(E);}off+=n;}
  if(m0<=B-K||T-m0<=B)return true;
  if(!groups(0,0))return false;
  if(types%20==0)cerr<<"types="<<types<<" cases="<<cases<<" exact="<<exact<<" nodes="<<nodes<<'\n';
  return true;
 }
 for(int i=first;i<(int)options.size();i++){auto c=options[i];if(c.first>rem)continue;comp.push_back(c);if(!gen(rem-c.first,i))return false;comp.pop_back();}return true;
}
int main(){for(int n=1;n<=T;n++){options.emplace_back(n,false);if(n>=3)options.emplace_back(n,true);}bool ok=gen(T,0);cout<<"ok="<<ok<<" types="<<types<<" cases="<<cases<<" connected="<<connected<<" direct="<<direct<<" exact="<<exact<<" nodes="<<nodes<<endl;return !ok;}
