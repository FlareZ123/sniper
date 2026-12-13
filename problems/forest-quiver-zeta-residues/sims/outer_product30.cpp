// Unique largest-deletion exterior product certificate, arbitrary reverse suffix masses.
#include "ring30.hpp"
#include <set>
using U64=uint64_t;
bool zero(const V&v){return std::all_of(v.begin(),v.end(),[](const Z&z){return z==0;});}
// All profiles on one terminal suffix have F=1-H. A product of profile factors
// which is nonzero certifies every subproduct nonzero, even over a non-domain.
void scan_outer(int W,int cap){
 Ring ring(W);int L=std::min(cap,W);std::vector<V> all(L+1,ring.one);std::vector<U64> count(L+1,0);
 std::vector<std::vector<V>> per(L+1,std::vector<V>(122,ring.one));
 // Precompute all ratios and the unique leaf factor for each mass and weight.
 for(int w=1;w<=121;w++)if(w!=120){
  std::vector<V>rat(L);for(int s=1;s<L;s++)rat[s]=ring.product(ring.binom(M-s),ring.inverse(-s-w));
  for(int A=1;A<=L;A++){
   V T=ring.product(ring.product(ring.X[mod(-M-w,ring.r.K)],ring.binom(-A)),ring.inverse(-M-w-A));
   V P=ring.one;auto rec=[&](auto&&self,int s,const V&H)->void{
    if(s==A){P=ring.product(P,ring.subtract(ring.one,H));count[A]++;return;}
    self(self,s+1,H);V next=ring.product(H,rat[s]);self(self,s+1,next);
   };rec(rec,1,T);per[A][w]=P;all[A]=ring.product(all[A],P);
  }
 }
 for(int A=1;A<=L;A++)assert(count[A]==120*(U64(1)<<(A-1)));
 // Generate all nondecreasing positive mass partitions of W with at most five parts.
 U64 total=0,passed=0,refined=0,failed=0,weighted=0,weightfail=0;std::vector<int>parts;
 auto report=[&](const std::vector<int>&parts,const std::vector<int>&ws){std::cout<<"H "<<W<<' '<<parts.size();for(int a:parts)std::cout<<' '<<a;for(int w:ws)std::cout<<' '<<w;std::cout<<'\n';};
 auto test=[&](){
  total++;V p=ring.one;for(int a:parts)p=ring.product(p,all[a]);if(!zero(p)){passed++;return;}
  // Refine by assigning actual weights. Equal masses are interchangeable, so
  // keep weights nondecreasing within equal-mass runs. Remaining leaf weights
  // can be completed iff there are at most two maxima and at most three lights,
  // with remaining positive light sum exactly 121 minus the assigned sum.
  refined++;std::vector<int> ws;bool anyfail=false;
  auto go=[&](auto&&self,int i,int maxs,int lights,int sum,const V&P)->void{
   if(anyfail)return;
   if(i==(int)parts.size()){
    if(lights==3?sum!=121:sum>121-(3-lights))return;
    weighted++;if(zero(P)){weightfail++;if(!anyfail)report(parts,ws);anyfail=true;}return;
   }
   int lo=i&&parts[i]==parts[i-1]?ws.back():1;
   for(int w=lo;w<=121;w++)if(w!=120){int nm=maxs+(w==121),nl=lights+(w!=121),ns=sum+(w!=121?w:0);if(nm>2||nl>3||ns>121-(3-nl))continue;
    ws.push_back(w);V q=ring.product(P,per[parts[i]][w]);self(self,i+1,nm,nl,ns,q);ws.pop_back();
   }
  };go(go,0,0,0,0,ring.one);if(anyfail)failed++;else passed++;
 };
 auto partitions=[&](auto&&self,int rem,int lo)->void{
  if(!rem){test();return;}if(parts.size()==5)return;
  for(int a=lo;a<=std::min(L,rem);a++){if(rem-a>int(4-parts.size())*L)continue;parts.push_back(a);self(self,rem-a,a);parts.pop_back();}
 };partitions(partitions,W,1);assert(passed+failed==total);
 U64 profiles=0;for(int A=1;A<=L;A++)profiles+=count[A];
 std::cout<<"D "<<W<<' '<<cap<<' '<<ring.D<<' '<<profiles<<' '<<total<<' '<<passed<<' '<<refined<<' '<<weighted<<' '<<weightfail<<' '<<failed<<'\n'<<std::flush;
}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):1,hi=argc>2?atoi(argv[2]):60,cap=argc>3?atoi(argv[3]):12;assert(cap>=1&&cap<=20&&hi<=5*cap);for(int W=lo;W<=hi;W++)scan_outer(W,cap);}
