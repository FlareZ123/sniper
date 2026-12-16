// Exact unrestricted complementary support-pencil enumeration for the star survivors.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <set>
#include <vector>
using namespace std;using M=uint64_t;using U64=uint64_t;
constexpr M I=(M(1)<<0)|(M(2)<<6)|(M(4)<<12)|(M(8)<<18)|(M(16)<<24)|(M(32)<<30);
int act(M A,int x){int y=0;while(x){int j=__builtin_ctz(x);x&=x-1;y^=(A>>(6*j))&63;}return y;}
M prod(M A,M B){M C=0;for(int j=0;j<6;j++)C|=M(act(A,(B>>(6*j))&63))<<(6*j);return C;}
M transpose(M A){M B=0;for(int i=0;i<6;i++)for(int j=0;j<6;j++)if(A>>(6*i+j)&1)B|=M(1)<<(6*j+i);return B;}
// Kernel of the simultaneous commutator map, in two packed 36-bit words.
vector<M> commutant(M A,M B){array<M,72> pre{},lo{},hi{};vector<M> ker;for(int j=0;j<36;j++){M x=M(1)<<j,l=prod(x,A)^prod(A,x),h=prod(x,B)^prod(B,x);while(l||h){int k=l?__builtin_ctzll(l):36+__builtin_ctzll(h);if(lo[k]||hi[k]){l^=lo[k];h^=hi[k];x^=pre[k];}else{lo[k]=l;hi[k]=h;pre[k]=x;break;}}if(!l&&!h)ker.push_back(x);}
 vector<M> all{0};for(M x:ker){size_t n=all.size();for(size_t i=0;i<n;i++)all.push_back(all[i]^x);}for(M x:all)assert(prod(x,A)==prod(A,x)&&prod(x,B)==prod(B,x));return all;}
int fieldbits(M A,M B){int r=0;for(M x:commutant(A,B)){M x2=prod(x,x),x3=prod(x2,x);if((x2^x^I)==0)r|=1;if((x3^x^I)==0||(x3^x2^I)==0)r|=2;}return r;}
array<U64,64> orth;array<U64,1<<18> plane{};array<uint16_t,1<<18> sid{};vector<U64> blocks;
int pack(int a,int b,int c){return a|(b<<6)|(c<<12);}
void init(){for(int a=0;a<64;a++)for(int b=0;b<64;b++)if(!__builtin_parity(a&b))orth[a]|=U64(1)<<b;
 for(int z=1;z<64;z++)for(int a=1;a<64;a++)if(a!=z)for(int b=1;b<64;b++)if(b!=z&&b!=a&&b!=(z^a)){U64 m=1;for(int v:{z,a,b,z^a,z^b,a^b,z^a^b})m|=U64(1)<<v;plane[pack(z,a,b)]=m;}
 for(U64 m:plane)if(m)blocks.push_back(m);sort(blocks.begin(),blocks.end());blocks.erase(unique(blocks.begin(),blocks.end()),blocks.end());assert(blocks.size()==1395);
 for(int k=0;k<(1<<18);k++)if(plane[k])sid[k]=1+(lower_bound(blocks.begin(),blocks.end(),plane[k])-blocks.begin());}
vector<pair<int,int>> allowed(const vector<U64>& masks,int z){vector<pair<int,int>> out;for(U64 m:masks)if(m>>z&1){U64 a0=m&~(U64(1)|(U64(1)<<z));for(U64 a1=a0;a1;a1&=a1-1){int a=__builtin_ctzll(a1);U64 b0=a0&~((U64(1)<<a)|(U64(1)<<(z^a)));for(U64 b1=b0;b1;b1&=b1-1)out.emplace_back(a,__builtin_ctzll(b1));}}assert(out.size()<=168);return out;}
struct Stats{long long reps=0,compat=0,pairs=0,nodes=0,topPrimitive=0,pairPrimitive=0,onePrimitive=0;}stats;
void compatible(M A,M B,ostream& os){int ftop=fieldbits(A,B);stats.topPrimitive+=!ftop;stats.reps++;
 vector<U64> all;all.reserve(63);array<int,1396>wanted{},used{};
 for(int z=1;z<64;z++){U64 m=orth[z]&orth[act(A,z)]&orth[act(B,z)];assert(__builtin_popcountll(m)==8);all.push_back(m);wanted[1+(lower_bound(blocks.begin(),blocks.end(),m)-blocks.begin())]++;}
 sort(all.begin(),all.end());vector<U64> masks=all;masks.erase(unique(masks.begin(),masks.end()),masks.end());array<vector<pair<int,int>>,64> lists;
 for(int z=1;z<64;z++){int ct=0;for(U64 m:all)ct+=int(m>>z&1);assert(ct==7);lists[z]=allowed(masks,z);}
 auto [p0,q0]=lists[1][0];array<int,6> basis{1};array<int,64> span{0,1};int N=2;
 for(int d=1;d<6;d++){U64 h=0;for(int i=0;i<N;i++)h|=U64(1)<<span[i];int best=0;for(int z=1;z<64;z++)if(!(h>>z&1)&&(!best||lists[z].size()<lists[best].size()))best=z;assert(best);basis[d]=best;for(int i=0;i<N;i++)span[N+i]=span[i]^best;N*=2;}
 array<int,64> pv{},qv{};pv[1]=p0;qv[1]=q0;used[sid[pack(1,p0,q0)]]=1;long long before=stats.pairs;
 auto dfs=[&](auto&&self,int d)->void{stats.nodes++;if(d==6){stats.pairs++;M P=0,Q=0;for(int j=0;j<6;j++){P|=M(pv[1<<j])<<(6*j);Q|=M(qv[1<<j])<<(6*j);}int fbottom=fieldbits(P,Q);stats.pairPrimitive+=!ftop&&!fbottom;stats.onePrimitive+=!ftop||!fbottom;os<<A<<' '<<B<<' '<<ftop<<' '<<P<<' '<<Q<<' '<<fbottom<<'\n';return;}
  int n=1<<d,b=basis[d];for(auto [p,q]:lists[b]){int ids[32],k=0;for(;k<n;k++){int z=span[k],w=z^b,c=p^pv[z],f=q^qv[z],j=sid[pack(w,c,f)];if(!j||used[j]>=wanted[j])break;used[j]++;ids[k]=j;pv[w]=c;qv[w]=f;}if(k==n)self(self,d+1);for(int i=0;i<k;i++)used[ids[i]]--;}
 };dfs(dfs,1);stats.compat+=(stats.pairs>before);
 cerr<<"top "<<A<<' '<<B<<" field="<<ftop<<" pairs="<<stats.pairs-before<<'\n';
}
int main(int argc,char**argv){assert(argc==3);init();ifstream in(argv[1]);ofstream out(argv[2]);M A,B;while(in>>A>>B)compatible(A,B,out);cerr<<"TOTAL reps="<<stats.reps<<" compat="<<stats.compat<<" pairs="<<stats.pairs<<" nodes="<<stats.nodes<<" topPrimitive="<<stats.topPrimitive<<" pairPrimitive="<<stats.pairPrimitive<<" onePrimitive="<<stats.onePrimitive<<'\n';}
