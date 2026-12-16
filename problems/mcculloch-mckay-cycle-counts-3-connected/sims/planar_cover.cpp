#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
// Exact near-root coverage for the four-arc double-wheel family.
int F(int n){return 21*n*n+128*n+252;}
struct Witness { int threshold=1000000,x=0,y=0,z=0; };
int main(){
 const int cap=2400000;
 const int nmax=800, rmax=336*nmax+200;
 vector<array<Witness,4>> req(rmax+1);
 for(int parity=0;parity<2;parity++){
  for(int x=parity;x*x<=rmax;x+=2)
   for(int y=parity;x*x+4*y*y<=rmax;y+=2)
    for(int z=y;x*x+2*y*y+2*z*z<=rmax;z+=2){
     int R=x*x+2*y*y+2*z*z, s=x+y+z, low=s-2*min(x,min(y,z));
     for(int nm=parity;nm<4;nm+=2){
      int t=1000000, X=x;
      if((nm+s)%4==0)t=low;
      else if(parity){t=s;X=-x;}
      if(t<req[R][nm].threshold)req[R][nm]={t,X,y,z};
     }
    }
 }
 vector<bool> seen(cap+1);
 for(int N=0;N<=nmax;N++){
  int maxR=min(rmax,max(0,336*N+200));
  for(int R=F(N)%4;R<=maxR;R+=4){
   int C=(F(N)-R)/4;
   Witness w=req[R][N%4];
   if(C>=1&&C<=cap&&w.threshold<=N){
    int x=w.x,y=w.y,z=w.z;
    array<int,4> n={N+x+y+z,N-x+y-z,N+x-y-z,N-x-y+z};
    for(int &a:n){assert(a>=0&&a%4==0);a/=4;}
    assert(n[0]+n[1]+n[2]+n[3]==N);
    long long count=63+36*N;
    for(int i=0;i<4;i++)count+=4LL*n[i]*(n[i]-1)+11LL*n[i]*n[(i+1)%4];
    count+=12LL*(n[0]*n[2]+n[1]*n[3]);
    assert(count==C);
    seen[C]=true;
   }
  }
 }
 int num=0,last=0;for(int C=1;C<=cap;C++)if(!seen[C]){num++;last=C;}
 cout<<"Missing in near-root family: "<<num<<"; last: "<<last<<"\n";
 assert(last==114180&&num==7812);
 cout<<"PASS all 114181..2400000 with explicit nonnegative integral arc lengths\n";
}
