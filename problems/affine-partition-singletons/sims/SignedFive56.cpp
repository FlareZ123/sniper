// Exact signed-fibre recovery for five parallel bad lines, seven completed goods.
// Local model: ten singleton sites, seven signed (two actual - one absent good)
// sites; moment polynomials M_j have degree <= j+4 for 1<=j<=11.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int P=17;
using Poly=vector<int>;
int mod(int x){ x%=P; return x<0?x+P:x; }
int pw(int x,int n){int r=1;while(n-- >0)r=mod(r*x);return r;}
Poly mul(const Poly&a,const Poly&b){Poly c(a.size()+b.size()-1);for(int i=0;i<(int)a.size();i++)for(int j=0;j<(int)b.size();j++)c[i+j]=mod(c[i+j]+a[i]*b[j]);return c;}
int ev(const Poly&a,int s){int r=0;for(int i=(int)a.size()-1;i>=0;i--)r=mod(r*s+a[i]);return r;}
pair<Poly,Poly> divmonic(Poly a,const Poly&b){assert(b.back()==1);int m=(int)b.size()-1;Poly q(a.size()-b.size()+1);for(int i=(int)a.size()-1;i>=m;i--){int t=a[i];q[i-m]=t;for(int j=0;j<=m;j++)a[i-m+j]=mod(a[i-m+j]-t*b[j]);}a.resize(m);return {q,a};}
int main(){
 int inv2=9,inv3=6;
 uint64_t all=0,third=0,roots=0,pass=0;array<uint64_t,12> byj{};
 for(int mask=0;mask<(1<<17);mask++)if(__builtin_popcount((unsigned)mask)==7){
  ++all;Poly K{1};for(int s=0;s<17;s++)if(!(mask>>s&1))K=mul(K,Poly{mod(-s),1});assert(K.size()==11);
  Poly T(6);T[5]=1;T[4]=mod(K[9]*inv2);T[3]=mod((K[8]-T[4]*T[4])*inv2);T[2]=mod((K[7]-2*T[4]*T[3])*inv2);
  Poly T2=mul(T,T);for(int i=7;i<=10;i++)assert(T2[i]==K[i]);
  auto [Q,R]=divmonic(mul(T2,T),K);assert(Q.size()==6&&R.size()==10);
  if(R[8]||R[9])continue;++third;
  array<int,17> A{},B{},H{};bool ok=true;
  for(int s=0;s<17;s++){
   int t=ev(T,s);
   if(!(mask>>s&1)){A[s]=t;continue;}
   int h=mod(2*inv3*ev(Q,s)-t);H[s]=h;
   int sum=mod(t+h),prod=mod(t*h+inv2*ev(K,s));
   int a=-1,b=-1;
   for(int z=0;z<P;z++){int w=mod(sum-z);if(mod(z*w)==prod){a=z;b=w;break;}}
   if(a<0){ok=false;break;}
   assert(a!=h&&b!=h);A[s]=a;B[s]=b;
  }
  if(!ok)continue;++roots;
  for(int j=1;j<=11;j++){
   for(int a=0;a<=11-j;a++){
    int v=0;for(int s=0;s<17;s++){int f=pw(A[s],j);if(mask>>s&1)f=mod(f+pw(B[s],j)-pw(H[s],j));v=mod(v+pw(s,a)*f);}
    if(v){ok=false;break;}
   }
   if(!ok)break;
   byj[j]++;
  }
  if(!ok)continue;++pass;
  cout<<"survivor mask "<<mask<<" T";for(int x:T)cout<<" "<<x;cout<<"\n";
  for(int s=0;s<17;s++){cout<<s<<":"<<A[s];if(mask>>s&1)cout<<","<<B[s]<<"-"<<H[s];cout<<" ";}cout<<"\n";
 }
 cout<<"all="<<all<<" third="<<third<<" roots="<<roots<<" pass="<<pass<<"\n";
 for(int j=1;j<=11;j++)cout<<"j="<<j<<" survivors="<<byj[j]<<"\n";
 assert(all==19448);
}
