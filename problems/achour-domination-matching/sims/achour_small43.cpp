// Exact efficient-code subcubic search for k=5; general k<=7 for sampling.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
using U=uint32_t;
#ifndef KVAL
#define KVAL 5
#endif
constexpr int K=KVAL,T=3*K,N=4*K,B=(3*K+1)/2;
static_assert(N<32);
using Part=array<U,K>;
struct Type {vector<pair<int,bool>> comp; vector<U> exp; array<U,T> h; int m;};
vector<Type> types;
vector<Part> parts;
uint64_t cases=0, direct=0, exact=0, disconnected=0, nodes=0;
U adj[N];
int pc(U x){return __builtin_popcount(x);}int low(U x){return __builtin_ctz(x);}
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
void generateParts(U rem,Part &p,int g){
 if(g==K){assert(rem==0);parts.push_back(p);return;}
 int first=low(rem); U rest=rem^(1u<<first); U a=rest;
 while(a){int i=low(a);a&=a-1;U b=a;while(b){int j=low(b);b&=b-1;p[g]=(1u<<first)|(1u<<i)|(1u<<j);generateParts(rem^p[g],p,g+1);}}
}
vector<pair<int,bool>> opts,cur;
void generateTypes(int rem,int first){
 if(rem==0){Type t;t.comp=cur;t.h.fill(0);t.m=0;int off=0;
  for(auto [n,cy]:cur){t.m+=n/2;for(int v=off;v<off+n-1;v++){t.h[v]|=1u<<(v+1);t.h[v+1]|=1u<<v;}if(cy){t.h[off]|=1u<<(off+n-1);t.h[off+n-1]|=1u<<off;}if(n%2){U E=0;for(int j=0;j<n;j++)if(cy||j%2==0)E|=1u<<(off+j);t.exp.push_back(E);}off+=n;}
  // Smaller exposure masks constrain a direct witness earlier.
  sort(t.exp.begin(),t.exp.end(),[](U a,U b){return pc(a)<pc(b);});types.push_back(t);return;}
 for(int i=first;i<(int)opts.size();i++){auto c=opts[i];if(c.first>rem)continue;cur.push_back(c);generateTypes(rem-c.first,i);cur.pop_back();}
}
// Candidate subsets of exactly c centers (padding preserves a cover).
// K<=7, C(K,c)<=35; use 64-bit bits for all candidate subsets.
uint64_t hit[1<<K],full;
void makeHit(int c){fill(hit,hit+(1<<K),0);int n=0;for(int s=0;s<(1<<K);s++)if(pc(s)==c){for(int g=1;g<(1<<K);g++)if(s&g)hit[g]|=1ull<<n;n++;}full=(1ull<<n)-1;}
inline U groupMask(U E,const Part &p){U out=0;for(int i=0;i<K;i++)out|=(U)((E&p[i])!=0)<<i;return out;}
bool exactCheck(const Type&t,const Part&p){
 for(int v=0;v<T;v++)adj[v]=t.h[v];
 for(int i=0;i<K;i++){adj[T+i]=p[i];U q=p[i];while(q){int v=low(q);q&=q-1;adj[v]|=1u<<(T+i);}}
 U seen=1,front=1;
 while(front){int v=low(front);front&=front-1;U next=adj[v]&~seen;seen|=next;front|=next;}
 if(pc(seen)!=N){++disconnected;return true;}
 ++exact;
 if(search((1u<<N)-1,0,0))return true;
 cerr<<"COUNTEREXAMPLE k="<<K<<" groups ";for(int i=0;i<K;i++){U q=p[i];cerr<<'[';while(q){int v=low(q);q&=q-1;cerr<<v<<',';}cerr<<']';}cerr<<"\nedges ";for(int v=0;v<N;v++)for(int w=v+1;w<N;w++)if(adj[v]&(1u<<w))cerr<<v<<','<<w<<' ';cerr<<'\n';return false;
}
bool check(const Type&t,const Part&p){
 ++cases;uint64_t possible=full;
 for(U E:t.exp){possible&=hit[groupMask(E,p)];if(!possible)break;}
 if(possible){++direct;return true;}
 return exactCheck(t,p);
}
int main(int argc,char**argv){
 for(int n=1;n<=T;n++){opts.emplace_back(n,false);if(n>=3)opts.emplace_back(n,true);}generateTypes(T,0);
 int nontrivial=0;for(auto&t:types)if(t.m>B-K&&T-t.m>B)nontrivial++;
 cout<<"K="<<K<<" T="<<T<<" B="<<B<<" types="<<types.size()<<" nontrivial="<<nontrivial<<endl;
 bool sample=argc>=2&&string(argv[1])=="sample";
 if(!sample){Part p;generateParts((1u<<T)-1,p,0);cout<<"parts="<<parts.size()<<endl;}
 mt19937_64 rng(43620261213ull);array<int,T> perm;for(int i=0;i<T;i++)perm[i]=i;
 uint64_t samples=sample?(argc>=3?stoull(argv[2]):100000):0;
 int iType=0,finished=0;
 auto start=chrono::steady_clock::now();
 // Only nontrivial types need partition enumeration.
 for(const auto&t:types){++iType;if(t.m<=B-K||T-t.m<=B)continue;makeHit(B-t.m);
  if(sample){for(uint64_t j=0;j<samples;j++){shuffle(perm.begin(),perm.end(),rng);Part p{};for(int k=0;k<K;k++)for(int r=0;r<3;r++)p[k]|=1u<<perm[3*k+r];if(!check(t,p))return 1;}}
  else for(const auto&p:parts)if(!check(t,p))return 1;
  ++finished;if(finished%10==0)cout<<"finished="<<finished<<" type_index="<<iType<<" cases="<<cases<<" direct="<<direct<<" disconnected="<<disconnected<<" exact="<<exact<<" nodes="<<nodes<<" secs="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 }
 cout<<"PASS finished="<<finished<<" cases="<<cases<<" direct="<<direct<<" disconnected="<<disconnected<<" exact="<<exact<<" nodes="<<nodes<<" secs="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
}
