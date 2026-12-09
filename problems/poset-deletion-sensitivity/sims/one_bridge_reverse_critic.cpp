// Independent exact one-bridge census, using the B-pivot-first suffix sum.
#include <boost/multiprecision/cpp_int.hpp>
#include <iostream>
#include <cassert>
using I=boost::multiprecision::checked_int256_t;
I binom[100][100];
I C(int n,int k){return k<0||k>n?I(0):binom[n][k];}
I absI(I x){return x<0?-x:x;}
// Returns numerator / (2 L D) for the positive raw rank shift sum.
std::pair<I,int> pos(int a,int k,I u,I D){
 int L=a+1-k;
 if(u>=0)return {I(L)*((a+1)*u+(a-k)*D),L};
 I t0I=(-I(L)*u)/(D-u)+1;
 if(t0I>=L)return {0,L};
 int t0=t0I.convert_to<int>();
 return {I(L-t0)*(2*L*u+(t0+L-1)*(D-u)),L};
}
int main(){
 for(int n=0;n<100;n++){binom[n][0]=binom[n][n]=1;for(int k=1;k<n;k++)binom[n][k]=binom[n-1][k-1]+binom[n-1][k];}
 long long cases=0;int firstN=0,firstR=0;
 for(int n=3;n<=93;n++){
  long long badN=0,badR=0;
  for(int a=1;a<=n-2;a++){
   int b=n-1-a;
   for(int l=1;l<=b;l++){
    I W=0,S=0,T=0,B=0,D1=0,E=0;
    for(int k=a;k>=1;k--){ // add i=k to the suffix i>=k
     int i=k,r=i+l,q=n-1-r;
     I tail=C(q,a-i),w=C(r-1,i)*tail,c=C(r,i+1)*tail,e=C(r+1,i+2)*tail;
     W+=w;S+=r*w;T+=r*(r+1)*w;B+=c;D1+=(r+1)*c;E+=e;
     I A0=k*B,G=S-A0,R=k*D1-k*(k+1)*E,J=T-2*k*D1+k*(k+1)*E;
     assert(W>0&&G>0&&R>0&&J>0);
     I den=W*G;
     I u=R*W-A0*G,v=(R+J)*W-S*G;
     I un=n*R*W-(n+1)*A0*G,vn=n*(R+J)*W-(n+1)*S*G;
     bool norm=(a+1)*absI(un)+(b+1)*absI(vn)>2*n*(n-1)*den;
     auto [pa,La]=pos(a,k,u,den);auto [pb,Lb]=pos(b,l,v,den);
     bool raw=pa*Lb+pb*La>2*I(n-1)*La*Lb*den;
     ++cases;
     if(norm){++badN;if(n==68)std::cout<<"minimum normalized tuple "<<a<<","<<b<<","<<k<<","<<l<<"\n";if(!firstN){firstN=n;std::cout<<"first normalized n="<<n<<" (a,b,k,l)="<<a<<","<<b<<","<<k<<","<<l<<"\n";}}
     if(raw){++badR;if(n==93)std::cout<<"minimum raw tuple "<<a<<","<<b<<","<<k<<","<<l<<"\n";if(!firstR){firstR=n;std::cout<<"first raw n="<<n<<" (a,b,k,l)="<<a<<","<<b<<","<<k<<","<<l<<"\n";}}
    }
   }
  }
  if(n>=65 && (badN||badR||n==67||n==92))std::cout<<"n="<<n<<" bad_normalized="<<badN<<" bad_raw="<<badR<<"\n";
 }
 assert(cases==3049501&&firstN==68&&firstR==93);
 std::cout<<"PASS "<<cases<<" exact cases; first normalized="<<firstN<<", first raw="<<firstR<<"\n";
}
