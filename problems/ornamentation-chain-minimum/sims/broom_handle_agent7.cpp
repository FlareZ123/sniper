// Exact maximum over rooted brooms. Stem ideals = subsets of strict parts;
// sorted leaf heights = stars-and-bars subset. All arithmetic exact.
#include <boost/multiprecision/cpp_int.hpp>
#include <algorithm>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using boost::multiprecision::cpp_int;
using U=uint64_t;
std::vector<cpp_int> fac, hooks;
void init(int n){int m=n*(n-1)/2;fac.assign(m+1,1);for(int i=1;i<=m;i++)fac[i]=fac[i-1]*i;
 hooks.assign(n,1);for(int d=1;d<n;d++){hooks[d]=hooks[d-1];for(int j=d;j<2*d;j++)hooks[d]*=j;}}
cpp_int path(int d){return fac[d*(d+1)/2]/hooks[d];}
cpp_int upper(int d,int k){int L=d+1,N=d*(d+1)/2+k*L;cpp_int den=hooks[d];for(int i=0;i<k;i++)den*=fac[L];return fac[N]/den;}
struct Solver{
 int d,k,L;U full;std::unordered_map<U,cpp_int> memo;
 Solver(int d,int k):d(d),k(k),L(d+1),full((U(1)<<d)-1){}
 cpp_int tail(U b){int i=0,r=0;cpp_int den=1;while(b){int p=__builtin_ctzll(b);b&=b-1;int h=p-i++;r+=L-h;den*=fac[L-h];}return fac[r]/den;}
 cpp_int solve(U s,U b){
  U key=s|(b<<d);auto it=memo.find(key);if(it!=memo.end())return it->second;
  cpp_int ans=0;
  if(s==full)ans=tail(b);
  else{
   if(!(s&1))ans+=solve(s|1,b);
   U moves=s&~(s>>1)&(full>>1);while(moves){U x=moves&-moves;moves^=x;ans+=solve(s^(3*x),b);}
   int a=0;while(a<d && (s&(U(1)<<(d-1-a))))a++;
   if(a){
    U ends=b&~(b>>1);while(ends){U x=ends&-ends;ends^=x;int p=__builtin_ctzll(x);
     int height=p+1-__builtin_popcountll(b&(x|(x-1)));
     if(height>=a)continue;
     int multiplicity=1;for(int q=p-1;q>=0&&(b&(U(1)<<q));q--)multiplicity++;
     ans+=solve(s,b^(3*x))*multiplicity;
    }
   }
  }
  memo.emplace(key,ans);return ans;
 }
 cpp_int run(){return solve(0,(U(1)<<k)-1);}
};
int main(int argc,char**argv){
 if(argc>1 && std::string(argv[1])=="one"){
  if(argc!=4)return 2;
  int n=std::stoi(argv[2]),k=std::stoi(argv[3]);if(n<2||n>31||k<1||k>=n)return 2;
  init(n);Solver s(n-1-k,k);std::cout<<n<<" "<<k<<" "<<s.run()<<" "<<path(n-1)<<" "<<s.memo.size()<<std::endl;return 0;
 }
 int first=argc>1?std::stoi(argv[1]):3,last=argc>2?std::stoi(argv[2]):first;
 if(first<2||last<first||last>31)return 2;
 for(int n=first;n<=last;n++){
  init(n);cpp_int best=path(n-1);std::vector<int>winners{1};std::vector<std::pair<cpp_int,int>> candidates;
  for(int k=2;k<n;k++)candidates.emplace_back(upper(n-1-k,k),k);
  std::sort(candidates.rbegin(),candidates.rend());
  int exact=0,excluded=0;
  for(auto &c:candidates){int k=c.second,d=n-1-k;if(c.first<best){excluded++;continue;}auto t=std::chrono::steady_clock::now();Solver s(d,k);cpp_int q=s.run();exact++;
   std::cerr<<"n="<<n<<" k="<<k<<" states="<<s.memo.size()<<" sec="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t).count()<<"\n";
   if(q>best){best=q;winners={k};}else if(q==best)winners.push_back(k);
  }
  std::cout<<n<<" winners";for(int k:winners)std::cout<<" "<<k;std::cout<<" exact="<<exact<<" excluded="<<excluded<<" count="<<best<<std::endl;
 }
}
