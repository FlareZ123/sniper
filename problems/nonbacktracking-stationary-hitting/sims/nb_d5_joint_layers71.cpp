
// Exact finite joint-layer cluster certificate, D=5, q=20..184.
// Build g++ -O3 -std=c++17 file.cpp -o check && ./check
// All comparisons are signed 128-bit integer arithmetic; see proof for bounds.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Z=__int128_t;
using I=int64_t;
constexpr I SCALE=1000000000LL;
constexpr int Q=184, DEN=378;
struct Row {
 int L,R;
 I a,b,d,z,u,theta;
 array<I,7> l;
};
const vector<Row> rows={
 {2,3,-109592361,3232072,493447,27371048,65875045,346399109,{0,0,0,32523834,0,0,0}},
 {2,4,-112287975,4424470,0,47489303,44854964,653600891,{0,0,0,28123350,44142980,0,0}},
 {4,4,-14247526,433698,0,5383972,7563974,346399109,{0,0,0,1535093,3070185,0,0}},
 {5,5,-13122303,0,0,3080375,13124304,1000000000,{0,0,0,0,11662,3092036,0}},
 {6,6,-9362139,0,0,2192279,9364140,1000000000,{0,0,0,0,8028,2200307,4392586}}
};
I checks=0, cauchy_pass=0, degree_checks=0, skipped=0;
array<int,7> cw(const Row&r) {
 array<int,7> w{};
 for(int k=2;k<=r.R;k++)
  for(int i=max(k,r.L);i<=r.R;i++){
   assert((10*DEN)%(9*i*(i+1))==0);
   w[k]+=(10*DEN)/(9*i*(i+1));
  }
 return w;
}
void profile(const Row&r, int j,int m,int s,int den,int k1,int k2,int n1,int n2,
             const array<int,7>&w) {
 assert(n1+n2==m*den);
 assert((k1-2)*n1+(k2-2)*n2==s*den);
 Z base=(Z(r.a)+Z(r.b)*j+Z(r.d)*(m-2))*DEN*den
             + Z(DEN)*(Z(r.l[k1])*n1+Z(r.l[k2])*n2);
 if(base>=0){++skipped;return;}
 Z U=Z(r.u)*DEN*den;
 Z W=Z(r.theta)*(Z(w[k1])*n1+Z(w[k2])*n2);
 Z ZC=Z(r.z)*DEN*den;
 assert(U>=0 && W>=0 && ZC>=0);
 if(j==1){
  int p=min(s+2,Q-1);
  if(p<max(2,m))return;
  int D=max(5,p),z=max(0,5-p);
  ++checks;
  if((base+ZC*z)*D+U+W<0){
   cerr<<"singleton FAIL "<<r.L<<","<<r.R<<" "<<j<<" "<<m<<" "<<s<<"\n";abort();
  }
  return;
 }
 int L=2*m+s,ds=j*(j-1)+L,pc=j-1+L-m;
 if(ds<2*j||pc<2)return;
 int zlo=max({0,5*j-ds,j*(5-pc)});
 int zhi=3*j;
 for(int z=zlo;z<=zhi;z++){
  Z v=base+ZC*z;
  if(v>=0){++skipped;break;}
  int T0=ds+z;
  int cap=min({max(5,pc),T0-5*(j-1),Q-1});
  if(cap<5)continue;
  ++checks;
  // D=5: all reference degrees 5.
  if(5*v+U*j+W<0){
   cerr<<"D5 FAIL "<<r.L<<","<<r.R<<" "<<j<<" "<<m<<" "<<s<<" "<<z<<"\n";abort();
  }
  int b=(z+2)/3,t=j-b-1;
  if(cap==5||t<0)continue;
  // D>5, at least b reference degrees 5, plus one distinct maximum D.
  // Multiply by 5 to eliminate the remaining b/5.
  Z V=5*v+U*b,UU=5*U,WW=5*W;
  if(V>=0){++cauchy_pass;continue;}
  int T=T0-5*b;
  if(t==0){
   if(V*cap+UU+WW>=0){++cauchy_pass;continue;}
  }else{
   // Cauchy (sqrt(UU+WW)+t sqrt(UU))^2/T.
   Z x=(-V)*T-(UU+WW+UU*t*t);
   if(x<=0 || x*x<=Z(4)*t*t*UU*(UU+WW)){
    ++cauchy_pass;continue;
   }
  }
  // Exact integer balancing fallback, with one maximum and b forced fives.
  for(int D=6;D<=cap;D++){
   int S=min(T-D,t*D);
   if(S<5*t)continue;
   ++degree_checks;
   Z test;
   if(t==0)test=V*D+UU+WW;
   else{
    int k=S/t,rmd=S%t;
    assert(k>=5);
    test=V*D*k*(k+1)+(UU+WW)*k*(k+1)
         +UU*D*((t-rmd)*(k+1)+rmd*k);
   }
   if(test<0){
    cerr<<"FAIL "<<r.L<<","<<r.R<<" j,m,s,z,D="<<j<<","<<m<<","<<s<<","<<z<<","<<D
        <<" labels "<<k1<<","<<k2<<"\n";abort();
   }
  }
 }
}
int main(){
 array<I,7> coverage{};
 for(const Row&r:rows){
  assert(r.b>=0 && r.d>=0 && r.z>=0 && r.u>=0 && r.theta>=0);
  assert(r.theta<=SCALE && r.l[2]==0);
  for(int k=2;k<=r.R;k++)assert(r.l[k]>=0);
  for(int i=r.L;i<=r.R;i++)coverage[i]+=r.theta;
  // All trivial quotients, q>=20, A>=1.
  assert(r.a+20*r.b-2*r.d+r.u>=0);
  I c0=checks, d0=degree_checks, p0=cauchy_pass, s0=skipped;
  auto w=cw(r);
  for(int j=1;j<Q;j++){
   if(Z(r.a)+Z(r.b)*j-r.d>=0)break;
   for(int m=1;m<=Q-j;m++){
    if(Z(r.a)+Z(r.b)*j+Z(r.d)*(m-2)>=0)continue;
    for(int k1=2;k1<=r.R;k1++){
     profile(r,j,m,(k1-2)*m,1,k1,k1,0,m,w);
     for(int k2=k1+1;k2<=r.R;k2++){
      int den=k2-k1;
      for(int s=(k1-2)*m+1;s<(k2-2)*m;s++){
       int n2=s-(k1-2)*m,n1=m*den-n2;
       profile(r,j,m,s,den,k1,k2,n1,n2,w);
      }
     }
    }
   }
  }
  cout<<"PASS ["<<r.L<<","<<r.R<<"] profiles "<<checks-c0
      <<" Cauchy "<<cauchy_pass-p0<<" degree fallback "<<degree_checks-d0
      <<" trivial skips "<<skipped-s0<<"\n";
 }
 for(int i=2;i<=6;i++)assert(coverage[i]==SCALE);
 cout<<"PASS total "<<checks<<" profiles "<<degree_checks<<" degree fallback\n";
}
