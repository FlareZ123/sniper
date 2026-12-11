#include <array>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
constexpr long long P=1000003;
long long mod(long long x){ x%=P;return x<0?x+P:x;}
long long power(long long a,long long b){ long long c=1;while(b){if(b&1)c=c*a%P;a=a*a%P;b>>=1;}return c;}
const int T[6][2][2]={{{1,0},{0,1}},{{0,1},{-1,-1}},{{-1,-1},{1,0}},{{0,1},{1,0}},{{1,0},{-1,-1}},{{-1,-1},{0,1}}};
int formula(int k,const array<int,6>& c){
 int E=c[0]+c[1]+c[2],O=c[3]+c[4]+c[5],m=E+O;
 int a=max({c[0],c[1],c[2]}),b=max({c[3],c[4],c[5]});
 if(m<=2*k){int q=2*k-m;return 2*q+max({0,2*a-E-q,2*b-O-q,a+b-k});}
 int best=0;
 for(int t=0;t<6;t++){
   int h=max(0,k-((t<3?E:O)-c[t]));int v=2*h;
   for(int j=0;j<6;j++)if((t<3)!=(j<3))v-=min(c[j],h);
   best=max(best,v);
 }
 return best;
}
int nullity(int k,const array<int,6>& c,mt19937_64& rng){
 int m=0;for(int x:c)m+=x;
 vector<vector<long long>> A(2*m,vector<long long>(4*k));int i=0;
 for(int t=0;t<6;t++)for(int s=0;s<c[t];s++,i++){
    for(int j=0;j<k;j++){
       long long d=rng()%P;
       for(int r=0;r<2;r++){
         for(int l=0;l<2;l++)A[2*i+r][l*k+j]=mod(-T[t][r][l]*d);
         A[2*i+r][(2+r)*k+j]=d;
       }
    }
 }
 int r=0;
 for(int j=0;j<4*k&&r<2*m;j++){
   int p=r;while(p<2*m&&!A[p][j])p++;if(p==2*m)continue;
   swap(A[p],A[r]);long long inv=power(A[r][j],P-2);
   for(int h=j;h<4*k;h++)A[r][h]=A[r][h]*inv%P;
   for(int i=r+1;i<2*m;i++)if(A[i][j]){
      long long a=A[i][j];for(int h=j;h<4*k;h++)A[i][h]=mod(A[i][h]-a*A[r][h]);
   }
   r++;
 }
 return 4*k-r;
}
int main(){
 mt19937_64 rng(5012112026ULL);unsigned long long all=0,retries=0;
 for(int k=2;k<=6;k++){
   unsigned long long cases=0;
   for(int m=0;m<=2*k+4;m++){
     array<int,6> c{};
     auto rec=[&](auto&& self,int p,int left)->void{
       if(p==5){
         c[p]=left;int want=formula(k,c);int got=nullity(k,c,rng);
         assert(got>=want);if(got>want){retries++;got=min(got,nullity(k,c,rng));}
         if(got!=want){cerr<<"mismatch k="<<k<<" m="<<m<<" expected="<<want<<" got="<<got<<" counts=";for(int v:c)cerr<<v<<",";cerr<<"\n";abort();}
         cases++;return;
       }
       for(int a=0;a<=left;a++){c[p]=a;self(self,p+1,left-a);}
     };rec(rec,0,m);
   }
   all+=cases;cout<<"k="<<k<<" verified "<<cases<<" count patterns"<<endl;
 }
 cout<<"all="<<all<<" retries="<<retries<<endl;
}
