// Exact winding-sector counts of Euler orientations on C_n x C_n.
// g++ -O3 -march=native -std=c++17 -pthread ice.cpp -o ice
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <thread>
#include <vector>
#include <atomic>
#include <boost/multiprecision/cpp_int.hpp>
using U=uint64_t;using W=__uint128_t;using Big=boost::multiprecision::cpp_int;
unsigned rot(unsigned a,unsigned n){return (a>>1)|((a&1)<<(n-1));}
// Sweep through a row. At each vertex the number of positive incoming
// bits equals the number of positive outgoing bits. The two mixed
// states therefore both receive the sum; the other two are unchanged.
template<class X> void sweep(std::vector<X>& a,std::vector<X>& b,unsigned n){
 unsigned L=1u<<n;
 for(unsigned k=1;k<L;k<<=1)for(unsigned base=0;base<L;base+=2*k)
  for(unsigned i=base;i<base+k;i++){X t=a[i+k]+b[i];assert(t>=a[i+k]);a[i+k]=b[i]=t;}
}
Big big(U x){return Big(x);}Big big(W x){return (Big(U(x>>64))<<64)+U(x);}
// Compute all coefficient vectors for a half-cylinder with prescribed bottom u.
// The return vector gives counts at every total horizontal seam-bit count t.
template<class X> std::vector<Big> one(unsigned n,unsigned u){
 unsigned L=1u<<n,m=n/2,p=__builtin_popcount(u);
 std::vector<std::vector<X>> prev(m+1,std::vector<X>(L)),next=prev;
 std::vector<X> a(L),b(L);prev[0][u]=1;
 for(unsigned j=0;j<m;j++){
  for(unsigned q=0;q<=j+1;q++)std::fill(next[q].begin(),next[q].end(),0);
  for(unsigned q=0;q<=j;q++){
   a=prev[q];std::fill(b.begin(),b.end(),0);sweep(a,b,n);
   for(unsigned v=0;v<L;v++){X t=next[q][v]+a[v];assert(t>=a[v]);next[q][v]=t;}
   b=prev[q];std::fill(a.begin(),a.end(),0);sweep(a,b,n);
   for(unsigned v=0;v<L;v++){X t=next[q+1][v]+b[v];assert(t>=b[v]);next[q+1][v]=t;}
  }prev.swap(next);
 }
 std::vector<Big> ans(n+1);for(unsigned v=0;v<L;v++){
  if(unsigned(__builtin_popcount(v))!=p){for(unsigned q=0;q<=m;q++)assert(prev[q][v]==0);continue;}
  std::vector<Big> f(m+1);for(unsigned q=0;q<=m;q++)f[q]=big(prev[q][v]);
  for(unsigned i=0;i<=m;i++)for(unsigned j=0;j<=m;j++)ans[m+i-j]+=f[i]*f[j];
 }return ans;
}
int main(int argc,char**argv){
 unsigned n=argc>1?std::stoul(argv[1]):12,nt=argc>2?std::stoul(argv[2]):4;
 int only=argc>3?std::stoi(argv[3]):-1;bool use_rot=argc<=4||std::stoi(argv[4])!=0;
 assert(n>=2&&n<=16&&n%2==0&&nt&&only<=int(n));unsigned L=1u<<n,m=n/2;
 std::vector<U> a(L,1),b(L,0);sweep(a,b,n);auto x=a;a.assign(L,0);b.assign(L,1);sweep(a,b,n);
 U R=0;for(unsigned i=0;i<L;i++)R=std::max(R,x[i]+b[i]);Big bound=1;for(unsigned i=0;i<m;i++)bound*=R;
 // A mixed partial row may branch at most 2^n from the previous row.
 // Account also for an intermediate sweep, not just completed-row entries.
 Big intermediate=1;for(unsigned i=1;i<m;i++)intermediate*=R;intermediate*=L;
 Big lim=(Big(1)<<64)-1,lim128=(Big(1)<<128)-1;assert(bound<=lim128&&intermediate<=lim128);
 bool small=std::max(bound,intermediate)<=lim;
 std::cout<<"n "<<n<<" max row sum "<<R<<" half row bound "<<bound<<" partial bound "<<intermediate<<" scalar_bits "<<(small?64:128)<<std::endl;
 struct Job{unsigned u,orbit;};std::vector<Job> jobs;for(unsigned u=0;u<L;u++){
  if(only>=0&&__builtin_popcount(u)!=only)continue;
  if(!use_rot){jobs.push_back({u,1});continue;}
  unsigned v=rot(u,n),orb=1;bool least=true;for(;v!=u;v=rot(v,n),orb++)if(v<u)least=false;
  if(least)jobs.push_back({u,orb});
 }
 std::vector<std::vector<Big>> answer(n+1,std::vector<Big>(n+1));std::vector<std::vector<std::vector<Big>>> local(nt,answer);
 std::atomic<size_t> cursor{0};std::vector<std::thread> threads;
 for(unsigned k=0;k<nt;k++)threads.emplace_back([&,k]{for(;;){size_t z=cursor.fetch_add(1);if(z>=jobs.size())break;auto j=jobs[z];auto out=small?one<U>(n,j.u):one<W>(n,j.u);unsigned p=__builtin_popcount(j.u);for(unsigned t=0;t<=n;t++)local[k][p][t]+=out[t]*j.orbit;}});
 for(auto& th:threads)th.join();for(auto& part:local)for(unsigned p=0;p<=n;p++)for(unsigned t=0;t<=n;t++)answer[p][t]+=part[p][t];
 std::cout<<"starting jobs "<<jobs.size()<<" rotation "<<use_rot<<std::endl;
 Big total=0;for(unsigned p=0;p<=n;p++)if(only<0||p==unsigned(only)){
  std::cout<<"sector "<<p;for(unsigned t=0;t<=n;t++){assert(answer[p][t]==answer[p][n-t]);if(only<0)assert(answer[p][t]==answer[t][p]&&answer[p][t]==answer[n-p][t]);std::cout<<" "<<answer[p][t];total+=answer[p][t];}std::cout<<std::endl;
 }
 std::cout<<"zero_flux "<<answer[m][m]<<" total_selected "<<total<<std::endl;
}
