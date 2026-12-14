// Independent exact finite diagonal computation on Young's lattice.
// g++ -O3 -std=c++17 gessel_finite89.cpp -o gessel_finite89
// ./gessel_finite89 22
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <limits>
#include <map>
#include <string>
#include <utility>
#include <vector>
using U=uint64_t; using W=__uint128_t;
using Shape=std::vector<int>;
struct State { int shape,row; std::vector<std::pair<int,int>> next; };
struct Level {std::vector<Shape> shapes;std::vector<State> states;std::map<Shape,int> index;std::map<std::pair<int,int>,int> si;};
std::vector<Level> levels;
std::vector<std::vector<U>> tmp;
std::vector<std::vector<int>> active;
std::vector<std::vector<U>> sc;
std::vector<std::vector<int>> sa;
std::vector<W> best, second;
std::vector<uint64_t> masks, winners;
std::vector<unsigned> alt;
int N;
void partitions(int n,int cap,Shape& p,std::vector<Shape>& out){
 if(!n){out.push_back(p);return;}
 for(int x=std::min(n,cap);x>=1;--x){p.push_back(x);partitions(n-x,x,p,out);p.pop_back();}
}
std::string str(W x){if(!x)return "0";std::string s;while(x){s.push_back('0'+x%10);x/=10;}std::reverse(s.begin(),s.end());return s;}
void add(U& x,U v){assert(v<=std::numeric_limits<U>::max()-x);x+=v;}
void init(int n){
 levels.resize(n+1);tmp.resize(n+1);active.resize(n+1);sc.resize(n+1);sa.resize(n+1);
 best.assign(n+1,0);second.assign(n+1,0);masks.assign(n+1,0);winners.assign(n+1,0);alt.assign(n+1,0);
 for(int k=1;k<=n;k++){
  auto& L=levels[k];Shape p;partitions(k,k,p,L.shapes);
  for(int s=0;s<(int)L.shapes.size();s++){
   const auto& a=L.shapes[s];L.index[a]=s;
   for(int r=0;r<(int)a.size();r++)if(r+1==(int)a.size()||a[r]>a[r+1]){
    L.si[{s,r}]=L.states.size(); L.states.push_back({s,r,{}});
   }
  }
  tmp[k].assign(L.states.size(),0);sc[k].assign(L.shapes.size(),0);
  for(int i=1;i<k;i+=2)alt[k]|=1u<<(i-1);
 }
 for(int k=1;k<n;k++){
  auto& L=levels[k];auto& T=levels[k+1];
  for(auto& st:L.states){
   const auto& a=L.shapes[st.shape];
   for(int r=0;r<=(int)a.size();r++)if(!r||r==(int)a.size()||a[r-1]>a[r]){
    Shape b=a;if(r==(int)b.size())b.push_back(1);else ++b[r];
    int s=T.index.at(b), j=T.si.at({s,r});st.next.push_back({r>st.row,j});
   }
  }
 }
}
W diagonal(int k){
 auto& L=levels[k];auto& c=sc[k];auto& z=sa[k];assert(z.empty());
 for(int i:active[k]){int s=L.states[i].shape;if(!c[s])z.push_back(s);add(c[s],tmp[k][i]);}
 W ans=0;for(int s:z){W term=W(c[s])*c[s];assert(term<=~W(0)-ans);ans+=term;c[s]=0;}z.clear();return ans;
}
void step(int k,unsigned mask){
 ++masks[k];W val=diagonal(k);
 if(mask==alt[k]){assert(!best[k]);best[k]=val;}
 // Visiting alternating first is ensured by ordering child bits below.
 assert(best[k]);
 if(val==best[k])++winners[k];
 else {assert(val<best[k]);second[k]=std::max(second[k],val);}
 if(k==N)return;
 auto& L=levels[k];auto& v=tmp[k+1];auto& z=active[k+1];assert(z.empty());
 for(int e=0;e<2;e++){
  const int bit=(k%2)^e; // alternating branch first
  // For k=1, transposition of both tableaux complements every descent bit.
  // Every pattern with first bit 0 has exactly equal diagonal to its complement.
  if(k==1&&e==1)continue;
  for(int i:active[k])for(auto [b,j]:L.states[i].next)if(b==bit){if(!v[j])z.push_back(j);add(v[j],tmp[k][i]);}
  assert(!z.empty());step(k+1,mask|(unsigned(bit)<<(k-1)));
  for(int j:z)v[j]=0;z.clear();
 }
}
int main(int argc,char**argv){
 N=argc>1?std::stoi(argv[1]):22;assert(N>=1&&N<=22);
 init(N);assert(tmp[1].size()==1);tmp[1][0]=1;active[1].push_back(0);
 auto t=std::chrono::steady_clock::now();step(1,0);
 for(int k=1;k<=N;k++){
  uint64_t expected=k==1?1:uint64_t(1)<<(k-2);assert(masks[k]==expected);
  if(k>=4)assert(winners[k]==1);
  std::cout<<k<<" patterns="<<masks[k]<<" diagonalMax="<<str(best[k])<<" checkedWinners="<<winners[k]<<" second="<<str(second[k])<<"\n";
 }
 std::cout<<"elapsed_seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t).count()<<"\nPASS\n";
}
