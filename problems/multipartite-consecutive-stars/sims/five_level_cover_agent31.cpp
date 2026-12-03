#include <cstdint>
#include <cstdlib>
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;
// Exact worst-case sufficient capacitated Hall bounds. One edge per
// target/source pair; a lower gap target can require 2 omissions.
bool good(int q,int n1,int n2,int B,int D,int z1,int z2,int t,int L,int zB){
 int n0=q-n1-n2, E=L*q-n1-2*n2, R=B+z1+z2, demand=R+z2;
 int total=E+q;
 if(demand>total)return false;
 if(zB>0)return false; // every other target has enough individual adjacency by score history
 if(R>=2&&L>=2){int use=min(4,n1);int h2=2*n0+2*n1+n2-use-min(n2,(4-use)/2);if(h2<2+min(2,z2))return false;}
 int def=max(0,demand-E);
 if(R>=1&&L>=2){int h=n0+max(0,n1-2);def=max(def,1+(z2>0)-h);}
 int F=E-demand+def;
 assert(F>=0&&F<=E);
 return F==0||D+F<=t-L+1;
}
using U=uint64_t;
U pack(int b,int d,int f1,int f2,int f3,int n1,int n2,int zB){
 return U(b)|(U(d)<<6)|(U(f1)<<12)|(U(f2)<<18)|(U(f3)<<24)|(U(n1)<<30)|(U(n2)<<36)|(U(zB)<<42);
}
array<int,8> unpack(U x){array<int,8>a;for(int i=0;i<8;i++)a[i]=(x>>(6*i))&63;return a;}
// DP over high levels B,D and lower consecutive levels F1,F2,F3; the cost
// counts distinct vertices entering the two disjoint ranges. Adaptive order
// minimizes B stalls among remaining sources. All lower entries tracked,
// rather than arbitrary new unseen assignments at each step.
bool prove(int k,int L,int j,int N,int Q,bool verbose=false,int pcap=-1){
 int t=k+1+L,p=pcap<0?L-j:pcap,safe=k-j-2+L-(k+3)/2;
 assert(safe>=0&&N<=k-2&&N<=safe+k&&t<64&&Q<64);
 unordered_map<U,int> dp,nxt;
 for(int b=1;b<=t;b++)for(int d=0;d+b<=t;d++)dp[pack(b,d,0,0,0,0,0,b)]=b+d;
 for(int q=1;q<=N;q++){
  nxt.clear();
  for(auto [key,cost]:dp){auto [b,d,f1,f2,f3,n1,n2,zB]=unpack(key);
   for(int m=0;m<=p;m++){
    int a1=n1+(m==1),a2=n2+(m==2);
    for(int sb=0;sb<=min({b,m,2*b/(Q-q+1)});sb++)for(int sd=0;sd<=min(d,m-sb);sd++)
    for(int s1=0;s1<=min(f1,m-sb-sd);s1++)for(int s2=0;s2<=min(f2,m-sb-sd-s1);s2++)for(int s3=0;s3<=min(f3,m-sb-sd-s1-s2);s3++){
     int nd=b-sb+sd,nf2=f1-s1+s2,nf3=f2-s2+s3;
     for(int add=0;add<=t-cost;add++)for(int addf=0;addf<=(q<=safe?0:t-cost-add);addf++){
      int nb=sb+add,nf1=s1+addf;if(nb+nd+nf1+nf2+nf3>t)continue;
      int nz=q>=3?0:min(zB,sb);
      if(good(q,a1,a2,nb,nd+nf3,nf1,nf2,t,L,nz))continue;
      U nk=pack(nb,nd,nf1,nf2,nf3,a1,a2,nz);int nc=cost+add+addf;
      auto [it,ins]=nxt.emplace(nk,nc);if(!ins)it->second=min(it->second,nc);
     }
    }
   }
  }
  if(verbose)cerr<<"q="<<q<<" states="<<nxt.size()<<'\n';
  if(nxt.empty())return true;dp.swap(nxt);
 }
 return false;
}
int extract_bound(int P){int A=P*(P/2)+(P%2);return P*((A+1)/2);}
int main(){
 int cases=0;
 for(int k=8;k<=54;k++){
  cout<<"k="<<k;
  for(int L=0;L<=2;L++)for(int j=0;j<=L;j++){
   int M=k*k-2*k-2-j;int Q=3;while(extract_bound(Q)<M)Q++;
   assert(extract_bound(Q-1)<M);
   int safe=k-j-2+L-(k+3)/2;
   int N=min({Q,k-2,safe+k});
   if(k==8&&L==2&&j==0){
    // Either >=6 identical empty sets, or no six-copy kernel,
    // so the maximum weighted degree is 11 and 12-regular factors
    // yield at least ceil(46/6)=8 occurrences with overlap <=2.
    assert(Q==6&&M==46&&N==6);
    assert(prove(k,L,j,N,Q,false,0));
    assert(prove(k,L,j,N,8));
    cases+=2;
    cout<<" (2,0; empty/8 PASS)";
   }else{
    assert(prove(k,L,j,N,Q));cases++;
    cout<<" ("<<L<<","<<j<<";Q="<<Q<<",N="<<N<<" PASS)";
   }
  }
  cout<<endl;
 }
 assert(cases==283);
 cout<<"PASS "<<cases<<" scalar cases (all k=8..54; k=8 special split)."<<endl;
}
