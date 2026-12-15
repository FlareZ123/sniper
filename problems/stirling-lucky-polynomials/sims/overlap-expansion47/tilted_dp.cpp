#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
int main(){
 int G,U,R,Lnum,Lden;uint64_t Z;cin>>G>>U>>R>>Lnum>>Lden>>Z;assert(G>0&&G*Lnum%Lden==0&&Z<(1ULL<<32));
 struct Term{int u,r;uint64_t w;};vector<Term>T;uint64_t sum=Z;
 for(int u=1;u<=U;u++)for(int r=1;r<=R;r++){uint64_t w;cin>>w;assert(w<(1ULL<<32));sum+=w;if(w)T.push_back({u,r,w});}
 assert(sum<=(1ULL<<32));int L=G*Lnum/Lden,K=G+1;vector<uint32_t>B((L+1)*K);B[0]=UINT32_MAX;vector<uint64_t>A(K);
 for(int ell=1;ell<=L;ell++){
  uint32_t*row=B.data()+ell*K;auto*p=row-K;int maxk=min(G,ell/2);
  for(int k=0;k<=maxk;k++)A[k]=Z*p[k];
  for(const auto&t:T){int ll=ell-2*t.u;if(ll<0)break;if(t.r>maxk)continue;const uint32_t*b=B.data()+ll*K;int limit=min(maxk-t.r,ll/2);
   for(int k=0;k<=limit;k++)A[k+t.r]+=t.w*b[k];
  }
  for(int k=0;k<=maxk;k++){assert((A[k]>>32)<=UINT32_MAX);row[k]=A[k]>>32;}
 }
 for(int r=0;r<=G;r++) cout<<B[(r*Lnum/Lden)*K+r]<<"\n";
}
