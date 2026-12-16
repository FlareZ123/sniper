#include <iostream>
#include <vector>
#include <array>
using namespace std;
constexpr int R=20,M=1067;
template<int P,int W> struct Test{
 int C[M+1][R+1]{},wp[R+1]{};
 Test(){C[0][0]=1;for(int a=1;a<=M;a++){C[a][0]=1;for(int i=1;i<=R;i++)C[a][i]=(C[a-1][i]+C[a-1][i-1])%P;}wp[0]=1;for(int i=1;i<=R;i++)wp[i]=wp[i-1]*W%P;}
 bool zero(int a,int b,int c){
   // (1+z^3)^a(1+z)^(b-a)(1+wz)^(c-a)
   long long v=0;
   for(int t=0;t<=R/3;t++) if(C[a][t]){
     int k=R-3*t;long long u=0;
     for(int j=0;j<=k;j++)u+=(long long)C[b-a][k-j]*C[c-a][j]*wp[j];
     v+=(u%P)*C[a][t];
   }
   return v%P==0;
 }
};
int main(){
 Test<1009,374> a; Test<1021,368> b;
 // validate W has order 3
 static_assert(374*374%1009*374%1009==1);
 static_assert(368*368%1021*368%1021==1);
 int m;while(cin>>m){
  for(int x=0;x<=m/3;x++)for(int y=x;y<=(m-x)/2;y++){
   int z=m-x-y;
   if(a.zero(x,y,z)&&b.zero(x,y,z))cout<<m<<" "<<x<<" "<<y<<" "<<z<<"\n";
  }
 }
}
