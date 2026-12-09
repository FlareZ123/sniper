// Exhaustive square-free leaf-intersection counterexample search.
// C++17; exact integer arithmetic; enumerate every simplicial complex on n<=5.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U=uint32_t;
std::vector<U> complexes(int n) {
  if(n==0) return {0,1};
  auto prev=complexes(n-1); std::vector<U> ans;
  for(U a:prev) for(U b:prev) if((b&~a)==0) ans.push_back(a|(b<<(1<<(n-1))));
  return ans;
}
struct Record { U zero=0,one=0,two=0; bool feasible=false; };
int main(int argc,char**argv){
  int maxn=argc>1?std::atoi(argv[1]):5;
  assert(maxn<=5);
  for(int n=1;n<=maxn;++n){
    const int N=1<<n, M=1<<(2*n); // demand code in base four
    auto all=complexes(n);
    std::vector<int> code(N),positive;std::vector<U> sub(N);
    for(int A=0;A<N;++A){
      for(int i=0;i<n;++i)if(A>>i&1)code[A]+=1<<(2*i);
      for(int q=1;q<N-1;++q)if((q&A)==q)sub[A]|=U(1)<<q;
    }
    for(int d=0;d<M;++d){bool pos=true;for(int i=0;i<n;++i)if(((d>>(2*i))&3)==0)pos=false;if(pos)positive.push_back(d);}
    uint64_t Hcount=0,qcount=0,Ibad=0,Jbad=0,midsoc=0,examples=0,triples=0;
    for(U H:all){
      if(!(H&1))continue; // empty set must be independent; zero ideal cannot satisfy source assumption
      ++Hcount;
      U allowed=H&~U(1)&~(U(1)<<(N-1)); // nonempty proper q, independent in H
      qcount+=__builtin_popcount(allowed);
      if(!allowed) continue;
      std::vector<int>S;for(int A=0;A<N;++A)if((H>>A)&1)S.push_back(A);
      std::vector<Record> F(M);
      for(size_t i=0;i<S.size();++i)for(size_t j=i;j<S.size();++j)for(size_t k=j;k<S.size();++k){
        int a=S[i],b=S[j],c=S[k],d=code[a]+code[b]+code[c];
        U p=sub[a],q=sub[b],r=sub[c];
        auto &v=F[d];v.feasible=true;
        v.zero|=~(p|q|r)&allowed;
        v.one|=~((p&q)|(p&r)|(q&r))&allowed;
        v.two|=~(p&q&r)&allowed;
        ++triples;
      }
      bool Imax=false;U Jmax=0,mid=0;
      for(int d:positive){
        bool Iall=true;U Jall=allowed,Mall=allowed;
        for(int i=0;i<n;++i){const auto &v=F[d-(1<<(2*i))];Iall &= v.feasible;Jall &= v.zero;Mall &= v.one;}
        if(Iall&&!F[d].feasible)Imax=true;
        Jmax|=Jall&~F[d].zero;
        mid|=Mall&F[d].two&~F[d].one;
      }
      if(Imax)++Ibad;
      Jbad+=__builtin_popcount(Jmax);midsoc+=__builtin_popcount(mid);
      U eligible=Imax?0:mid&~Jmax;
      if(eligible){examples+=__builtin_popcount(eligible);std::cout<<"COUNTEREXAMPLE n="<<n<<" H="<<H<<" qmask="<<eligible<<"\n";}
    }
    std::cout<<"n="<<n<<" complexes="<<all.size()<<" nonvoid="<<Hcount<<" q_pairs="<<qcount<<" triple_profiles="<<triples<<" Imax_complexes="<<Ibad<<" Jmax_pairs="<<Jbad<<" middle_socle_pairs="<<midsoc<<" counterexample_pairs="<<examples<<"\n";
  }
}
