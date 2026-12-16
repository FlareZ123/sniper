#include <cstdint>
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;
// Exact worst-case sufficient capacitated Hall bounds. One edge per
// target/source pair; a lower gap target can require 2 omissions.
bool good(int q,int n1,int n2,int B,int D,int z1,int z2,int f3,int t,int L,int zB,int k){
 int n0=q-n1-n2, E=L*q-n1-2*n2, R=B+z1+z2, demand=R+z2;
 int total=E+q;
 if(demand>total)return false;
 if(zB>0)return false; // every other target has enough individual adjacency by score history
 if(R>=2&&L>=2){int use=min(4,n1);int h2=2*n0+2*n1+n2-use-min(n2,(4-use)/2);if(h2<2+min(2,z2))return false;}
 int def=max(0,demand-E);
 if(R>=1&&L>=2){int h=n0+max(0,n1-2);def=max(def,1+(z2>0)-h);}
 int F=E-demand+def;
 assert(F>=0&&F<=E);
 if(F==0||D+f3+F<=t-L+1)return true;
 // A repaired high target can absorb arbitrary further omissions. A repaired
 // lower target can do so for q<=k-1 (at most q-demand<=k-2 increments).
 if(q<=k-1){
  if(R>=L)return true;
  // Add danger anchors, repaired to legal scores by demand 2 or 3.
  for(int a=0;a<=min(D,L-R);a++) {
   int c=L-R-a;
   if(c>f3)continue;
   if(a>0 && q-min(2,n1+n2)<2)continue;
   if(demand+2*a+3*c>total)continue;
   vector<int> dem;
   for(int i=0;i<B+z1;i++)dem.push_back(1);
   for(int i=0;i<z2+a;i++)dem.push_back(2);
   for(int i=0;i<c;i++)dem.push_back(3);
   sort(dem.rbegin(),dem.rend());
   if(dem.size()>=2&&L>=2){int use=min(4,n1);int h2=2*n0+2*n1+n2-use-min(n2,(4-use)/2);if(h2<dem[0]+dem[1])continue;}
   return true;
  }

 }
 return false;
}
using U=uint64_t;
U pack(int b,int d,int f1,int f2,int f3,int n1,int n2,int zB,int b0,int d0){
 return U(b)|(U(d)<<6)|(U(f1)<<12)|(U(f2)<<18)|(U(f3)<<24)|(U(n1)<<30)|(U(n2)<<36)|(U(zB)<<42)|(U(b0)<<48)|(U(d0)<<54);
}
array<int,10> unpack(U x){array<int,10>a;for(int i=0;i<10;i++)a[i]=(x>>(6*i))&63;return a;}
// DP over high levels B,D and lower consecutive levels F1,F2,F3; the cost
// counts distinct vertices entering the two disjoint ranges. Adaptive order
// minimizes B stalls among remaining sources. All lower entries tracked,
// rather than arbitrary new unseen assignments at each step.
bool prove(int k,int L,int j,int N,int Q,bool verbose=false,int pcap=-1,int safecap=-1,int hcap=-1){
 int t=k+1+L,p=pcap<0?L-j:pcap,safe=k-j-2+L-(k+3)/2;
 if(safecap>=0)safe=safecap;
 assert(safe>=0&&N<=k&&N<=safe+k&&t<64&&Q<64);
 assert(hcap<0||N<=safe);
 unordered_map<U,int> dp,nxt;
 for(int b=1;b<=t;b++)for(int d=0;d+b<=t;d++)if(hcap<0||b<=hcap)dp[pack(b,d,0,0,0,0,0,b,b,d)]=b+d;
 for(int q=1;q<=N;q++){
  nxt.clear();
  for(auto [key,cost]:dp){auto [b,d,f1,f2,f3,n1,n2,zB,b0,d0]=unpack(key);
   for(int m=0;m<=p;m++){
    int a1=n1+(m==1),a2=n2+(m==2);
    for(int sb=0;sb<=min({b,m,2*b/(Q-q+1)});sb++)for(int sd=0;sd<=min(d,m-sb);sd++)
    for(int s1=0;s1<=min(f1,m-sb-sd);s1++)for(int s2=0;s2<=min(f2,m-sb-sd-s1);s2++)for(int s3=0;s3<=min(f3,m-sb-sd-s1-s2);s3++){
     int nd=b-sb+sd,nf2=f1-s1+s2,nf3=f2-s2+s3;
     int budget=t+(q>=k-1?d0:0)+(q>=k?b0:0);
     for(int add=0;add<=budget-cost&&(hcap<0||add+cost-d0<=hcap);add++)for(int addf=0;addf<=(q<=safe?0:budget-cost-add);addf++){
      int nb=sb+add,nf1=s1+addf;if(nb+nd+nf1+nf2+nf3>t)continue;
      int nz=q>=3?0:min(zB,sb);
      if(good(q,a1,a2,nb,nd,nf1,nf2,nf3,t,L,nz,k))continue;
      U nk=pack(nb,nd,nf1,nf2,nf3,a1,a2,nz,b0,d0);int nc=cost+add+addf;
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
 auto test=[&](int k,int L,int j,int N,int Q,int p=-1,int safe=-1,int h=-1){
  bool ok=prove(k,L,j,N,Q,false,p,safe,h);cout<<"k="<<k<<" L="<<L<<" j="<<j<<" N="<<N<<" Q="<<Q<<" p="<<p<<" safe="<<safe<<" hcap="<<h<<": "<<(ok?"PASS":"FAIL")<<endl;assert(ok);++cases;
 };
 // k=6: min degree C-1 or C-2; all selected kernels.
 for(int j=1;j<=2;j++)for(int L=j;L<=2;L++)test(6,L,j,5,5);
 // min degree C, either a nonempty kernel, a repeated empty type,
 // or 6 sources with empty kernel after degree-8 factorization.
 test(6,0,0,5,5);
 test(6,1,0,5,5,-1,2);
 test(6,2,0,5,5,0);
 test(6,2,0,2,6,-1,2,3); // if at most 3 initially high, success
 test(6,2,0,6,6,-1,3); // otherwise raise floor by indegree quotas
 // k=7: all ordinary cases except L=2,j=0.
 for(int L=0;L<=2;L++)for(int j=0;j<=L;j++)if(L!=2||j!=0)test(7,L,j,6,6);
 test(7,2,0,2,6,-1,2,4); // if at most 4 initially high, success
 test(7,2,0,6,6,-1,4); // otherwise raise floor by indegree quotas
 cout<<"PASS "<<cases<<" scalar cases (all k=6,7)."<<endl;
}
