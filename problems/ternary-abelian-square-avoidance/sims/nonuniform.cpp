// Exact finite-prefix obstruction for nonerasing codings of h6.
// Build: g++ -O3 -std=c++17 nonuniform.cpp -o nonuniform
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <string>
#include <vector>
using namespace std;
const array<string,6> H={"ace","adf","bdf","bdc","afe","bce"};
vector<string> D;
array<vector<string>,64> F;
array<int,6> a;
using Bits=vector<uint64_t>;
array<vector<Bits>,4> table;
int types[6][6]={};
int N, B;
uint64_t nodes[7]={}, rejected[7]={};
int order[6]={0,5,4,2,1,3};
bool good(const string &s){ // exact integer Parikh counts; 3 symbols, base 256
  assert(s.size()<128); int p[128]={};
  for(size_t i=0;i<s.size();i++)p[i+1]=p[i]+(1<<(8*(s[i]-'0')));
  for(int k=2;2*k<=(int)s.size();k++)for(int i=0;i+2*k<=(int)s.size();i++)
    if(p[i+2*k]-p[i+k]==p[i+k]-p[i])return false;
  return true;
}
void domain(string s,int L){if(!good(s))return;if(!s.empty())D.push_back(s);if((int)s.size()==L)return;for(char c='0';c<='2';c++)domain(s+c,L);}
int support(const string&s){int m=0;for(char c:s)m|=1<<(c-'a');return m;}
bool check(int m){for(auto &s:F[m]){string out;for(char c:s)out+=D[a[c-'a']];if(!good(out))return false;}return true;}
bool canon(int depth){int n=0;for(int j=0;j<=depth;j++)for(char c:D[a[order[j]]]){if(c-'0'>n)return false;if(c-'0'==n)n++;}return true;}
uint64_t solutions=0;int maxsol=0;
void dfs(int depth,int used){nodes[depth]++;if(depth==6){solutions++;if(solutions<=10){cout<<"survivor ";for(int x:a)cout<<D[x]<<" ";cout<<"\n";}return;}
  int v=order[depth],b=1<<v;
  Bits cand(B,~uint64_t(0));
  if(N%64)cand.back()=(uint64_t(1)<<(N%64))-1;
  for(int j=0;j<depth;j++){int u=order[j],t=types[u][v];if(!t)continue;const auto &row=table[t-1][a[u]];for(int q=0;q<B;q++)cand[q]&=row[q];}
  for(int q=0;q<B;q++)for(uint64_t bits=cand[q];bits;bits&=bits-1){int i=q*64+__builtin_ctzll(bits);bool ok=true;
    a[v]=i;if(!canon(depth))continue;
    for(int sub=used;sub;sub=(sub-1)&used)if(__builtin_popcount((unsigned)sub)>=2&&!F[sub|b].empty()&&!check(sub|b)){ok=false;break;}
    if(!ok){rejected[depth+1]++;continue;}dfs(depth+1,used|b);
  }
}
int main(int argc,char**argv){int L=argc>1?stoi(argv[1]):6, W=argc>2?stoi(argv[2]):7;assert(L>=1&&L*W<128);string s="a";for(int i=0;i<7;i++){string t;for(char c:s)t+=H[c-'a'];s=t;}
  // All factors tested occur in this explicit prefix. Retain maximal factors per support.
  array<set<string>,64> ss;for(int k=1;k<=W;k++)for(int i=0;i+k<=(int)s.size();i++){string t=s.substr(i,k);ss[support(t)].insert(t);}
  for(int m=1;m<64;m++)for(auto &x:ss[m]){bool contained=false;for(auto &y:ss[m])if(x.size()<y.size()&&y.find(x)!=string::npos){contained=true;break;}if(!contained)F[m].push_back(x);}
  domain("",L);cout<<"L="<<L<<" W="<<W<<" prefix="<<s.size()<<" domain="<<D.size()<<"\n";
  int nf=0;for(auto&x:F)nf+=x.size();cout<<"retained factors="<<nf<<"\n";
  N=D.size();B=(N+63)/64;
  for(auto &t:table)t.assign(N,Bits(B));
  uint64_t counts[2]={};
  // Type 1: XY; type 2: YX; type 3: YXY; type 4: XYX.
  // A pair and its transpose share a single computed condition.
  for(int i=0;i<N;i++)for(int j=0;j<N;j++){
    if(good(D[i]+D[j])){table[0][i][j/64]|=uint64_t(1)<<(j%64);table[1][j][i/64]|=uint64_t(1)<<(i%64);counts[0]++;}
    if(good(D[j]+D[i]+D[j])){table[2][i][j/64]|=uint64_t(1)<<(j%64);table[3][j][i/64]|=uint64_t(1)<<(i%64);counts[1]++;}
  }
  cout<<"allowed XY="<<counts[0]<<" YXY="<<counts[1]<<"\n";
  for(int u=0;u<6;u++)for(int v=u+1;v<6;v++){
    const auto &f=F[(1<<u)|(1<<v)];if(f.empty())continue;assert(f.size()==1);
    string z;for(char c:f[0])z+=c=='a'+u?'X':'Y';
    int t=z=="XY"?1:z=="YX"?2:z=="YXY"?3:z=="XYX"?4:0;assert(t);
    types[u][v]=t;types[v][u]=(t%2)?t+1:t-1;
  }
  dfs(0,0);cout<<"nodes:";for(auto x:nodes)cout<<" "<<x;cout<<"\nrejected:";for(auto x:rejected)cout<<" "<<x;cout<<"\nsolutions="<<solutions<<"\n";
}
