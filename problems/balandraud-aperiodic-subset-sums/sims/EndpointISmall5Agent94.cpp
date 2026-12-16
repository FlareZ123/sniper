// Exhaustive cyclic small endpoint-I signed-envelope search. Agent 94.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <numeric>
#include <vector>
using U=uint64_t;
struct Bits{
 std::array<U,3> a{};
 void set(int x){a[x/64]|=U(1)<<(x%64);}
 bool get(int x)const{return (a[x/64]>>(x%64))&1;}
 int count()const{return __builtin_popcountll(a[0])+__builtin_popcountll(a[1])+__builtin_popcountll(a[2]);}
 Bits& operator|=(const Bits&x){for(int i=0;i<3;i++)a[i]|=x.a[i];return *this;}
};
Bits shiftL(Bits x,int k){Bits y;int j=k/64,b=k%64;for(int i=2;i>=j;i--){y.a[i]=x.a[i-j]<<b;if(b&&i>j)y.a[i]|=x.a[i-j-1]>>(64-b);}return y;}
Bits shiftR(Bits x,int k){Bits y;int j=k/64,b=k%64;for(int i=0;i+j<3;i++){y.a[i]=x.a[i+j]>>b;if(b&&i+j+1<3)y.a[i]|=x.a[i+j+1]<<(64-b);}return y;}
Bits rot(Bits x,int k,int M){k%=M;if(k<0)k+=M;if(!k)return x;Bits y=shiftL(x,k);y|=shiftR(x,M-k);for(int i=(M+63)/64;i<3;i++)y.a[i]=0;if(M%64)y.a[M/64]&=(U(1)<<(M%64))-1;return y;}
struct Scan{
 int M,k,target,twotarget;std::vector<int> cand,chosen;U nodes[20]{},hits=0,weak=0,allowed=0;int minsum=100000;
 Scan(int M_,int k_):M(M_),k(k_),target(k*(k+1)/2),twotarget(4*k+5){}
 void visit(int p,int depth,Bits A,Bits AA,Bits S){
  ++nodes[depth];if(depth==k){++hits;minsum=std::min(minsum,S.count());if(S.count()==target){++weak;int q=M/5;std::vector<int> occ(q);for(int x=0;x<M;x++)if(A.get(x))++occ[x%q];int mx=*std::max_element(occ.begin()+1,occ.end());printf("weak M=%d max nonorigin 5-coset=%d:",M,mx);for(int x:chosen)printf(" %d",x);puts("");if(mx<=3)++allowed;}return;}
  for(int j=p;j+(k-depth)<=int(cand.size());j++){
   int x=cand[j];Bits B=AA;B|=rot(A,x,M);B|=rot(A,-x,M);B.set(2*x%M);B.set((M-2*x%M)%M);
   if(B.count()>twotarget)continue;
   Bits R=S;R|=rot(S,x,M);if(R.count()>target)continue;
   Bits C=A;C.set(x);C.set(M-x);chosen.push_back(x);visit(j+1,depth+1,C,B,R);chosen.pop_back();
  }
 }
 void run(){
  Bits O;O.set(0);
  // Unit-containing envelopes can be multiplied by a unit and sign-flipped
  // so that one positive representative is 1. This preserves both sizes.
  for(int x=2;x<=M/2;x++)cand.push_back(x);
  Bits A=O;A.set(1);A.set(M-1);Bits AA=A;AA.set(2);AA.set(M-2);Bits S=O;S.set(1);chosen={1};visit(0,1,A,AA,S);
  cand.clear();chosen.clear();for(int x=1;x<=M/2;x++)if(std::gcd(x,M)>1)cand.push_back(x);visit(0,0,O,O,O);
  printf("M %d k %d nodes",M,k);for(int i=0;i<=k;i++)printf(" %llu",(unsigned long long)nodes[i]);printf(" hits %llu weak %llu minsum %d\n",(unsigned long long)hits,(unsigned long long)weak,minsum);
 }
};
int main(){for(auto [M,k]:{std::pair<int,int>{65,8},{145,12}}){Scan s(M,k);s.run();assert(s.allowed==0);}}
