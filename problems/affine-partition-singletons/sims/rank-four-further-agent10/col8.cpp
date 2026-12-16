#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <functional>
#include <omp.h>
#include <chrono>
using Poly=std::array<int,16>;
std::vector<std::vector<int>> affreps(int n){
 std::vector<char> seen(1<<17);std::vector<std::vector<int>> reps;
 for(int m=0;m<1<<17;m++)if(__builtin_popcount((unsigned)m)==n&&!seen[m]){
  std::vector<int>a;for(int x=0;x<17;x++)if(m>>x&1)a.push_back(x);reps.push_back(a);
  for(int s=1;s<17;s++)for(int t=0;t<17;t++){int b=0;for(int x:a)b|=1<<((s*x+t)%17);seen[b]=1;}
 }return reps;
}
Poly fac[17][10];
Poly mul(const Poly&a,const Poly&b){Poly c{};for(int j=0;j<16;j++){int x=0;for(int k=0;k<=j;k++)x+=a[k]*b[j-k];c[j]=x%17;}return c;}
bool periodic(const std::array<int,17>&n){
 std::array<int,94> c{};c[0]=1;int deg=0;
 for(int a=0;a<17;a++)for(int k=0;k<n[a];k++){
  for(int j=deg+1;j>0;j--)c[j]=(c[j]+(17-a)*c[j-1])%17;deg++;
 }
 if(deg!=93)abort();
 for(int j=0;j<=93;j++)if((93-j)%17>=14&&c[j])return false;
 return true;
}
int main(){for(int a=0;a<17;a++){fac[a][0][0]=1;for(int n=1;n<=9;n++){auto p=fac[a][n-1];for(int j=1;j<16;j++)p[j]=(p[j]+(17-a)*fac[a][n-1][j-1])%17;fac[a][n]=p;}}
 for(int ty=0;ty<2;ty++)for(int h=9;h<=(ty==0?11:10);h++){
  auto reps=affreps(h);uint64_t cases=0,top=0,full=0;auto start=std::chrono::steady_clock::now();
  #pragma omp parallel for reduction(+:cases,top,full) schedule(dynamic,1)
  for(int i=0;i<(int)reps.size();i++){
   auto&A=reps[i];std::vector<int>B;for(int a=0;a<17;a++)if(std::find(A.begin(),A.end(),a)==A.end())B.push_back(a);std::array<int,17> n{};Poly base{};base[0]=1;
   for(int a:A){n[a]=ty==0?8:9;base=mul(base,fac[a][n[a]]);}
   auto check=[&](const Poly&p){cases++;for(int j=9;j<16;j++)if(p[j])return;top++;if(periodic(n)){full++;
     #pragma omp critical
     {printf("WITNESS type=%d h=%d n=",ty,h);for(int x:n)printf("%d,",x);puts("");}
   }};
   if(ty==0){
    std::function<void(int,int,Poly)> high=[&](int j,int x,Poly p){
     if(x>5)return;
     if(j==h){int M=93-8*h-x;if(M<0||M>2*(17-h))return;
      std::function<void(int,int,Poly)> low=[&](int k,int rem,Poly q){if(k==(int)B.size()){if(!rem)check(q);return;}int a=B[k];for(int v=std::max(0,rem-2*((int)B.size()-k-1));v<=std::min(2,rem);v++){n[a]=v;low(k+1,rem-v,mul(q,fac[a][v]));}};low(0,M,p);return;
     }
     int a=A[j];n[a]=8;high(j+1,x,p);n[a]=9;high(j+1,x+1,mul(p,fac[a][1]));n[a]=8;
    };high(0,0,base);
   }else{
    int v=h==9?3:1;
    std::function<void(int,int,Poly)> low=[&](int k,int rem,Poly p){if(k==(int)B.size()){if(!rem)check(p);return;}int a=B[k];n[a]=0;if((int)B.size()-k>rem)low(k+1,rem,p);if(rem){n[a]=v;low(k+1,rem-1,mul(p,fac[a][v]));}n[a]=0;};low(0,13-h,base);
   }
  }
  printf("type=%d h=%d orbits=%zu cases=%llu top=%llu periodic=%llu sec=%.3f\n",ty,h,reps.size(),(unsigned long long)cases,(unsigned long long)top,(unsigned long long)full,std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count());fflush(stdout);
 }
}
