#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using U=uint64_t;
using V=std::vector<U>;
int pc(U x){return __builtin_popcountll(x);}
int lsb(U x){return __builtin_ctzll(x);}
int msb(U x){return 63-__builtin_clzll(x);}
struct Basis {
  std::array<U,64> b{};
  int rank=0;
  U reduce(U x) const {for(int i=msb(x|1); i>=0;--i) if((x>>i&1)&&b[i]) x^=b[i]; return x;}
  bool insert(U x){x=reduce(x); if(!x)return false;b[msb(x)]=x;++rank;return true;}
};
V cross(int k, std::mt19937_64 &rng) {
  V rows(k); U mask=(1ULL<<(k-1))-1;
  Basis basis;
  for(int i=0;i<k-1;++i){U x;do{x=rng()&mask;}while(!basis.insert(x));rows[i]=x|(U(pc(x)&1)<<(k-1));rows[k-1]^=rows[i];}
  return rows;
}
V make(int k,V const&C,U re,U be){V A(2*k);int e=0;for(int i=0;i<k;++i)for(int j=i+1;j<k;++j,++e){if(re>>e&1){A[i]^=1ULL<<j;A[j]^=1ULL<<i;}if(be>>e&1){A[k+i]^=1ULL<<(k+j);A[k+j]^=1ULL<<(k+i);}}
  for(int i=0;i<k;++i){A[i]^=C[i]<<k;for(int j=0;j<k;++j)if(C[i]>>j&1)A[k+j]^=1ULL<<i;}return A;
}
struct Pair {int p,q;};
void test(V const&A, U W, std::vector<Pair>&cand) {
  int n=A.size();U mask=(1ULL<<n)-1, B=mask^W;
  U bad=0,d=0;
  for(U w=W;w;w&=w-1){int i=lsb(w);if(pc(A[i]&B)&1)bad^=1ULL<<i;d^=A[i]&B;}
  if(pc(bad)>2)return;
  bool eligible=false;for(auto [p,q]:cand)if((((1ULL<<p)|(1ULL<<q))&W)==bad){eligible=true;break;}if(!eligible)return;
  Basis basis;
  for(U u=B;u;u&=u-1){int i=lsb(u);U a=A[i]&B;basis.insert(a^(U(pc(a)&1)<<i));}
  U s=basis.reduce(d);std::array<U,64> sig{};for(U u=B;u;u&=u-1){int i=lsb(u);sig[i]=basis.reduce(1ULL<<i);}
  cand.erase(std::remove_if(cand.begin(),cand.end(),[&](Pair x){U t=(1ULL<<x.p)|(1ULL<<x.q);return (t&W)==bad && (sig[x.p]^sig[x.q])==s;}),cand.end());
}
std::vector<Pair> unresolved(V const&A,int k,int maxRare,bool exclude_twins=false){std::vector<Pair> cand;
  for(int p=0;p<k;++p)for(int q=k;q<2*k;++q)if(!(A[p]>>q&1)&&(!exclude_twins||A[p]!=A[q]))cand.push_back({p,q});
  U lim=1ULL<<(2*k);
  for(int r=1;r<=maxRare&&!cand.empty();++r){U w=(1ULL<<r)-1;while(w<lim){test(A,w,cand);if(cand.empty())break;U l=w&-w,h=w+l;w=h|(((h^w)>>2)/l);}}
  return cand;
}
struct Counts {uint64_t graphs=0,neg=0,twins=0,nonsep=0,sepOnly=0,prime=0;};
int split_kind(V const&A, Pair x) {
 int n=A.size(), result=0; U mask=(1ULL<<n)-1;
 for(U W=1;W<(1ULL<<(n-1));++W){if(pc(W)<2||pc(W)>n-2)continue;U B=mask^W,a=0;bool split=true;
  for(U w=W;w;w&=w-1){U r=A[lsb(w)]&B;if(r){if(a&&a!=r){split=false;break;}a=r;}}
  if(split&&a){if(((W>>x.p)&1)==((W>>x.q)&1))return 2;result=1;}
 }return result;
}
void printgraph(int k,V const&C,U re,U be,Pair x,V const&A,int sk){std::cout<<"NEG k="<<k<<" C=";for(auto a:C)std::cout<<a<<',';std::cout<<" R="<<re<<" B="<<be<<" p="<<x.p<<" q="<<x.q<<" split="<<sk<<" A=";for(auto a:A)std::cout<<a<<',';std::cout<<std::endl;}
int main(int argc,char**argv){int k=argc>1?std::stoi(argv[1]):5;uint64_t N=argc>2?std::stoull(argv[2]):100000;uint64_t seed=argc>3?std::stoull(argv[3]):43;std::mt19937_64 rng(seed);
 assert(k>=2 && k<=8);U mask=(1ULL<<(k*(k-1)/2))-1;Counts c;
 auto run=[&](V const&C,U re,U be){V A=make(k,C,re,be);++c.graphs;auto v=unresolved(A,k,2*k/3);if(!v.empty()){c.neg+=v.size();for(auto x:v){if(A[x.p]==A[x.q])++c.twins;int sk=split_kind(A,x);if(sk==2){if(!c.nonsep)printgraph(k,C,re,be,x,A,sk);++c.nonsep;}else if(sk==1){if(!c.sepOnly)printgraph(k,C,re,be,x,A,sk);++c.sepOnly;}else{++c.prime;if(c.prime<=1000)printgraph(k,C,re,be,x,A,sk);}}}};
 auto stats=[&](){std::cout<<"k="<<k<<" graphs="<<c.graphs<<" negative pairs="<<c.neg<<" twins="<<c.twins<<" nonsep="<<c.nonsep<<" sepOnly="<<c.sepOnly<<" prime="<<c.prime<<std::endl;};
 if(N==0){V C(k);int reps=0;while(std::cin>>C[0]){for(int i=1;i<k;++i)std::cin>>C[i];++reps;for(U re=0;re<=mask;++re)for(U be=0;be<=mask;++be)run(C,re,be);std::cout<<"reps="<<reps<<" ";stats();}}
 else {for(uint64_t j=0;j<N;++j){V C=cross(k,rng);run(C,rng()&mask,rng()&mask);if((j+1)%1000000==0)stats();}}
 stats();
}
