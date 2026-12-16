#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <map>
using U=uint32_t;using I=uint64_t;
int k,N,M;std::vector<U> types;std::vector<std::vector<U>> badEnd;std::map<int,I> hist;I nodes=0;int maxP=0;U maxMask=0;std::array<U,32> containing;
int pc(U x){return __builtin_popcount(x);}
// enumerate pairwise-intersecting proper-subset families with empty intersection,
// stopping at the first empty intersection; nonminimal masks are harmless.
void bads(int pos,U m,U inter){
 if(!inter){int j=31-__builtin_clz(m);badEnd[j].push_back(m^(1u<<j));return;}
 if(pc(m)>=k)return;
 for(int j=pos;j<(int)types.size();j++){
  bool ok=true;for(U b=m;b;b&=b-1){int i=__builtin_ctz(b);if(!(types[j]&types[i])){ok=false;break;}}
  if(ok)bads(j+1,m|(1u<<j),inter&types[j]);
 }
}
void eval(U mask){
 int mu[32]={};
 for(U J=1;J<=U(N);J++){
  U c=J;
  if(pc(J)>1){c=N;for(U b=mask&containing[J];b;b&=b-1)c&=types[__builtin_ctz(b)];}
  mu[c]+=(pc(J)%2?1:-1);
 }
 int P=0,S=0;for(int J=1;J<=N;J++){S+=mu[J];P+=std::max(0,mu[J]);}
 assert(S==1);hist[P]++;
 if(P>maxP){maxP=P;maxMask=mask;}
 if(k==4){int pos=0;for(int J=1;J<=N;J++)if(pc(J)>1&&mu[J]>0){assert(J==N&&mu[J]==1);pos++;}
  if(pos){assert(pc(mask)==4);int deg[4]={};for(U b=mask;b;b&=b-1){U t=types[__builtin_ctz(b)];assert(pc(t)==2);for(int i=0;i<4;i++)if(t>>i&1)deg[i]++;}for(int d:deg)assert(d==2);}
 }
}
void rec(int i,U mask){++nodes;if(i==M){eval(mask);return;}rec(i+1,mask);for(U b:badEnd[i])if((mask&b)==b)return;rec(i+1,mask|(1u<<i));}
int main(int argc,char**argv){assert(argc==2);k=atoi(argv[1]);assert(k>=2&&k<=5);N=(1<<k)-1;for(int i=1;i<N;i++)if(pc(i)>=2)types.push_back(i);M=types.size();badEnd.resize(M);for(int J=1;J<=N;J++)for(int i=0;i<M;i++)if((types[i]&J)==J)containing[J]|=1u<<i;bads(0,0,N);
 for(auto&v:badEnd){std::sort(v.begin(),v.end(),[](U a,U b){return pc(a)!=pc(b)?pc(a)<pc(b):a<b;});std::vector<U> out;for(U b:v){bool red=false;for(U a:out)if((a&b)==a){red=true;break;}if(!red)out.push_back(b);}v.swap(out);}
 std::cout<<"k="<<k<<" types="<<M<<" forbidden";for(auto&v:badEnd)std::cout<<' '<<v.size();std::cout<<'\n';rec(0,0);std::cout<<"nodes="<<nodes<<" maxP="<<maxP<<" mask="<<maxMask<<" histogram";for(auto[p,c]:hist)std::cout<<' '<<p<<':'<<c;std::cout<<'\n';std::cout<<"max family";for(int i=0;i<M;i++)if(maxMask>>i&1)std::cout<<' '<<types[i];std::cout<<'\n';}
