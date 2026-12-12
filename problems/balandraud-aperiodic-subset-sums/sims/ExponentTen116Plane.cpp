// Necessary plane-occupancy certificate in C2^2 x C5^3.
// g++ -O3 -std=c++17 ExponentTen116Plane.cpp -o ex10plane && ./ex10plane
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cassert>
#include <cstdint>
using namespace std;
constexpr int H=4; constexpr uint32_t MASK=(1u<<25)-1;
using Support=array<uint32_t,H>;
struct Pat {array<uint8_t,2*H> a{};int n=0;vector<array<int,2>> terms;};
int F(int m){return (m+1)*(m+1)/4+1;}
uint32_t ym[5];
uint32_t trans(uint32_t z,int x,int y){
 if(y)z=((z&ym[y])<<y)|((z&~ym[y])>>(5-y));
 if(x)z=((z<<(5*x))|(z>>(25-5*x)))&MASK;
 return z;
}
void add(Support& A,int h,int x,int y){Support B=A;for(int u=0;u<H;++u)A[u]|=trans(B[u^h],x,y);}
int size(const Support&A){int n=0;for(auto a:A)n+=__builtin_popcount(a);return n;}
bool periodic(const Support&A,int n){
 if(n%2==0)for(int h=1;h<H;++h){bool ok=true;for(int u=0;u<H;++u)if(A[u]!=A[u^h]){ok=false;break;}if(ok)return true;}
 if(n%5==0)for(int i=0;i<6;++i){int x=i==1?0:1,y=i==0?0:(i==1?1:i-1);bool ok=true;for(int u=0;u<H;++u)if(A[u]!=trans(A[u],x,y)){ok=false;break;}if(ok)return true;}
 return false;
}
// All permutations of three nonzero binary labels are GL(2,2).
bool canon(const Pat&p){array<int,H> g{0,1,2,3};do{for(int s=0;s<2;++s){array<uint8_t,2*H>b{};for(int h=0;h<H;++h)for(int j=0;j<2;++j)b[2*g[h]+(j^s)]=p.a[2*h+j];if(b<p.a)return false;}}while(next_permutation(g.begin()+1,g.end()));return true;}
struct State{Support A{};array<Support,H> sub{};State(){A[0]=1;for(auto&v:sub)v[0]=1;}};
void addstate(State& S,int h,int x,int y){add(S.A,h,x,y);if(!h)add(S.sub[0],h,x,y);for(int u=1;u<H;++u)if(!__builtin_parity(h&u))add(S.sub[u],h,x,y);}
bool check(const State&S,int cap,int cap0,int capz){int n=size(S.A);if(n>cap||periodic(S.A,n))return false;for(int u=1;u<H;++u)if(size(S.sub[u])>cap0)return false;return size(S.sub[0])<=capz;}
vector<Pat> pats[17],canonical[17];int Targ,Lcap,Pcap,L0cap,P0cap,Lzcap,Pzcap,Al;uint64_t nodes;bool found;
void genpat(Pat p,State S,int at){
 if(at==2*H){
  for(int h=0;h<H;++h)for(int j=0;j<2;++j)for(int k=0;k<p.a[2*h+j];++k)p.terms.push_back({h,j+1});
  pats[p.n].push_back(p);if(canon(p))canonical[p.n].push_back(p);return;
 }
 int h=at/2,j=at%2;
 for(int k=0;k<3;++k){
  if(k){++p.a[at];++p.n;addstate(S,h,j+1,0);}
  if(!check(S,Lcap,L0cap,Lzcap))break;
  genpat(p,S,at+1);
 }
}
// PGL(2,5) sends any ordered triple of distinct lines to the first three.
// Therefore order the largest three line occupancies, leaving the other three arbitrary.
void dfs(int line,int used,int cap,const State&S){
 ++nodes;if(found)return;
 if(line==6){if(used==Targ)found=true;return;}
 int need=Targ-used;
 int minsz=max(0,need-(5-line)*cap),maxsz=min(cap,need);
 if(line<3)minsz=max(minsz,(need+5-line)/(6-line));
 int x=line==1?0:1,y=line==0?0:(line==1?1:line-1);
 for(int sz=maxsz;sz>=minsz;--sz){
  auto&pp=line==0?canonical[sz]:pats[sz];
  for(auto&p:pp){
   State B=S;for(auto&t:p.terms)addstate(B,t[0],x*t[1]%5,y*t[1]%5);
   if(size(B.A)+F(need-sz)-1>Pcap||!check(B,Pcap,P0cap,Pzcap))continue;
   dfs(line+1,used+sz,line<3?sz:cap,B);if(found)return;
  }
 }
}
int main(){for(int y=1;y<5;++y)for(int i=0;i<5;++i)ym[y]|=((1u<<(5-y))-1)<<(5*i);
 for(auto [m,B]:vector<array<int,2>>{{42,12},{43,13},{44,14}}){
  Targ=B+1;int Z=F(m)-1;Lcap=Z/25;Pcap=Z/5;L0cap=Z/50;P0cap=Z/10;Lzcap=Z/100;Pzcap=Z/20;
  Al=0;while(F(Al+1)<=Lcap)++Al;
  for(auto&v:pats)v.clear();for(auto&v:canonical)v.clear();genpat(Pat{},State{},0);
  int L=0;for(int n=0;n<17;++n)if(!pats[n].empty())L=n;
  assert(L<=(m==42?6:7));nodes=0;found=false;dfs(0,0,Al,State{});
  cout<<"m="<<m<<" line cap="<<L<<" plane cap="<<B<<" nodes="<<nodes<<" found="<<found<<endl;
  assert(!found);
 }
 cout<<"PASS: all three necessary plane caps"<<endl;
}
