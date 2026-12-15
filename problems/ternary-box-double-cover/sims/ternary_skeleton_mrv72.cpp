// Enumerate trifferent all-pair exact-two skeletons by partitioning the binary
// box of the zero word. C++17; unsigned __int128 covers d <= 7.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>
using namespace std;
using Mask=unsigned __int128;
int d,P,N,goal,allmode;
struct Word {unsigned a,b,c;Mask cell;int size;};
vector<Word> words;
vector<int> T;
uint64_t nodes=0,sol=0;
int maxS=0,minE1=1000000,minE3=1000000;
array<uint64_t,130> hist{};
array<int,130> minE3by{};
vector<vector<int>> slices;
int pop(Mask m){return __builtin_popcountll((uint64_t)m)+__builtin_popcountll((uint64_t)(m>>64));}
int first(Mask m){uint64_t x=m;return x?__builtin_ctzll(x):64+__builtin_ctzll((uint64_t)(m>>64));}
bool rainbow(int u,int v,int w){auto x=words[u],y=words[v],z=words[w];return ((x.a&y.b&z.c)|(x.a&y.c&z.b)|(x.b&y.a&z.c)|(x.b&y.c&z.a)|(x.c&y.a&z.b)|(x.c&y.b&z.a))!=0;}
int ham(int u,int v){auto x=words[u],y=words[v];return d-__builtin_popcount((x.a&y.a)|(x.b&y.b)|(x.c&y.c));}
void printword(int t){for(int i=d-1;i>=0;i--)cout<<((words[t].b>>i&1)?1:(words[t].c>>i&1)?2:0);}
// Each slice is encoded by a mask of the fixed-coordinate positions and
// its fixed colours; compute N6 directly via pairwise compatibility.
struct Slice{unsigned a,b,c;}; vector<Slice> sl;
void record(){
 int S=T.size();if(S<goal)return;
 ++sol;++hist[S];
 bool newmax=S>maxS;maxS=max(S,maxS);
 int L3=0;for(int i=0;i<S;i++)for(int j=0;j<i;j++){int h=ham(T[i],T[j]);L3+=h*(P>>h);}
 assert(L3%3==0);
 int E1=3*S*(P/2)-L3;
 minE1=min(minE1,E1);
 // If testing the wall, a positive E1 already suffices. For exact E3
 // minima, evaluate N6 on every solution.
 int N6=0;
 if(allmode==2||E1<=0){for(auto x:sl){int k=0;for(int t:T){auto w=words[t];k+=((x.a&w.a)|(x.b&w.b)|(x.c&w.c))==0;if(k>6)break;}N6+=k==6;}}
 int E3=E1+6*N6;
 if(allmode==2||E1<=0){minE3=min(minE3,E3);minE3by[S]=min(minE3by[S],E3);if(E3<=0){cout<<"NONPOS E3="<<E3<<" S="<<S<<" words";for(int t:T){cout<<" ";printword(t);}cout<<endl;}}
 if(newmax){cout<<"max "<<S<<" nodes "<<nodes<<" E1num "<<E1<<" words";for(int t:T){cout<<" ";printword(t);}cout<<endl;}
}
void dfs(Mask rem,const vector<int>& valid){
 ++nodes;
 if(!rem){record();return;}
 if((int)T.size()+pop(rem)<goal||(int)T.size()+(int)valid.size()<goal)return;
 // Every candidate lies wholly in rem, has no triple intersection with
 // the selected words. For an exact partition choose a minimum-degree
 // residual binary point. Zero-degree point proves impossibility.
 array<unsigned short,128> ct{};
 array<unsigned char,128> mins{};mins.fill(255);
 for(int t:valid){Mask x=words[t].cell;while(x){int i=first(x);x&=x-1;++ct[i];mins[i]=min<int>(mins[i],words[t].size);}}
 int p=-1,lo=1000000,cap=0;
 for(Mask x=rem;x;x&=x-1){int i=first(x);if(ct[i]==0)return;if(ct[i]<lo){lo=ct[i];p=i;}cap+=128/mins[i];}
 if((int)T.size()+cap/128<goal)return;
 // MRV selection is deterministic; each completion has exactly one
 // selected cell covering p, so no permutations of one answer.
 Mask bit=Mask(1)<<p;
 for(int t:valid)if(words[t].cell&bit){
  Mask left=rem^words[t].cell;
  vector<int> next;next.reserve(valid.size());
  for(int w:valid){if(words[w].cell&words[t].cell)continue;bool ok=true;for(int s:T)if(s!=0&&!rainbow(s,t,w)){ok=false;break;}if(ok)next.push_back(w);}
  T.push_back(t);dfs(left,next);T.pop_back();
 }
}
int choose(int n,int k){int r=1;for(int i=1;i<=k;i++)r=r*(n-i+1)/i;return r;}
int main(int argc,char**argv){
 d=argc>1?atoi(argv[1]):7;goal=argc>2?atoi(argv[2]):3;int only=argc>3?atoi(argv[3]):0;allmode=argc>4?atoi(argv[4]):1;
 assert(d>=1&&d<=7);P=1<<d;N=1;for(int i=0;i<d;i++)N*=3;
 Mask full=~Mask(0);if(P<128)full=(Mask(1)<<P)-1;
 for(int t=0;t<N;t++){int y=t;Word w{};for(int i=0;i<d;i++){int v=y%3;y/=3;if(v==0)w.a|=1u<<i;else if(v==1)w.b|=1u<<i;else w.c|=1u<<i;}
  // Binary x bit=0 means ambient colour1, bit=1 means colour2.
  for(int x=0;x<P;x++)if((w.b&~x)==0&&(w.c&x)==0)w.cell|=Mask(1)<<x;
  w.size=pop(w.cell);assert(w.size==1<<__builtin_popcount(w.a));words.push_back(w);
 }
 if(d>=3)for(unsigned free=0;free<(1u<<d);free++)if(__builtin_popcount(free)==3){unsigned fixed=(P-1)^free;for(int t=0;t<N;t++)if((words[t].a&free)==free)sl.push_back({words[t].a&fixed,words[t].b&fixed,words[t].c&fixed});}
 // The least binary point 0 has colour1 in every coordinate. Its partner
 // has only colours 0 and 2. Normalize its nonzero positions; the choices
 // of h coordinates have equal counts.
 minE3by.fill(1000000);
 uint64_t all=0;array<uint64_t,130> allhist{};
 for(int h=1;h<=d;h++){if(only&&h!=only)continue;int t=0;for(int i=0;i<h;i++)t=t*3+2;
  vector<int> v;for(int w=1;w<N;w++)if(!(words[w].cell&words[t].cell))v.push_back(w);
  T={0,t};sol=0;hist.fill(0);auto n0=nodes;dfs(full^words[t].cell,v);
  int mult=choose(d,h);all+=mult*sol;for(int s=0;s<130;s++)allhist[s]+=mult*hist[s];
  cout<<"DONE h="<<h<<" representative solutions="<<sol<<" nodes="<<nodes-n0<<" mult="<<mult<<" weighted="<<mult*sol<<endl;
 }
 cout<<"dimension="<<d<<" goal="<<goal<<" count="<<all<<" maxS="<<maxS<<" minE1num="<<minE1<<" minE3num="<<minE3<<" denom="<<3*P<<" nodes="<<nodes<<endl;
 for(int s=0;s<130;s++)if(allhist[s])cout<<"S="<<s<<" count="<<allhist[s]<<" minE3num="<<minE3by[s]<<endl;
}
