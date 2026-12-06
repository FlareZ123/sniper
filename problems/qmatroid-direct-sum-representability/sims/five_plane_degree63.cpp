#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cassert>
using namespace std;
using A=array<int,6>;
struct F {
 int q,p,n; vector<int> mod; int add[10][10]{}, mul[10][10]{},neg[10]{},inv[10]{};
 F(int q):q(q),p(q),n(1){ if(q==4){p=2;n=2;mod={1,1};} if(q==8){p=2;n=3;mod={1,1,0};} if(q==9){p=3;n=2;mod={1,0};}
 for(int x=0;x<q;x++)for(int y=0;y<q;y++){
  vector<int> a(n),b(n),c(2*n-1);int xx=x,yy=y,s=0,z=1;
  for(int k=0;k<n;k++){a[k]=xx%p;b[k]=yy%p;xx/=p;yy/=p;s+=z*((a[k]+b[k])%p);z*=p;}
  add[x][y]=s;
  for(int k=0;k<n;k++)for(int l=0;l<n;l++)c[k+l]=(c[k+l]+a[k]*b[l])%p;
  for(int k=2*n-2;k>=n;k--)for(int l=0;l<n;l++)c[k-n+l]=(c[k-n+l]+p*p-c[k]*mod[l])%p;
  z=1;s=0;for(int k=0;k<n;k++){s+=z*c[k];z*=p;}mul[x][y]=s;
 }
 for(int x=0;x<q;x++)for(int y=0;y<q;y++){if(add[x][y]==0)neg[x]=y;if(mul[x][y]==1)inv[x]=y;}
 }
 int c(int x) const {return (x%p+p)%p;}
 int sub(int x,int y)const{return add[x][neg[y]];}
 bool divisible(A f,int deg,int a,int b=0){ // t + a, or t^2+b*t+a
  for(int k=5;k>=deg;k--){int v=f[k];f[k]=0;f[k-deg]=sub(f[k-deg],mul[v][a]);if(deg==2)f[k-1]=sub(f[k-1],mul[v][b]);}
  for(int k=0;k<deg;k++)if(f[k])return false;return true;
 }
 bool irreducible(A f){for(int a=0;a<q;a++)if(divisible(f,1,a))return false;for(int a=0;a<q;a++)for(int b=0;b<q;b++)if(divisible(f,2,a,b))return false;return true;}
};
// integer polynomials in the Plucker coordinate order 12 13 14 15 23 24 25 34 35 45
const int raw[10][6]={
 {0,0,0,0,0,0}, {-1,-1,-1,0,0,0}, {-1,-3,-4,-3,-1,0}, {1,3,3,1,0,0}, {0,-1,-1,-1,0,0}, {0,-1,-3,-4,-3,-1}, {0,1,3,3,1,0}, {0,0,0,0,0,0}, {-1,-3,-3,-1,0,0}, {-1,-5,-10,-10,-5,-1}
};
int main(){for(int q:{2,3,4,5,7,8,9}){F f(q);int q5=1;for(int k=0;k<5;k++)q5*=q;vector<int> seen(q5);int np=0,zeros=0;int coeff[10][6];for(int i=0;i<10;i++)for(int k=0;k<6;k++)coeff[i][k]=f.c(raw[i][k]);
 for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){
  vector<pair<int,int>> free;for(int k=i+1;k<5;k++)if(k!=j)free.push_back({0,k});for(int k=j+1;k<5;k++)free.push_back({1,k});int lim=1;for(auto u:free)lim*=q;
  for(int enc=0;enc<lim;enc++){int v[2][5]{};v[0][i]=v[1][j]=1;int e=enc;for(auto [r,k]:free){v[r][k]=e%q;e/=q;}A p{};int h=0;for(int k=0;k<5;k++)for(int l=k+1;l<5;l++,h++){int w=f.sub(f.mul[v[0][k]][v[1][l]],f.mul[v[0][l]][v[1][k]]);for(int z=0;z<6;z++)p[z]=f.add[p[z]][f.mul[w][coeff[h][z]]];}np++;if(all_of(p.begin(),p.end(),[](int a){return a==0;}))zeros++;if(p[5]){int idx=0;for(int k=4;k>=0;k--)idx=idx*q+f.mul[p[k]][f.inv[p[5]]];seen[idx]++;}}
 }
 int missing=0,irr=0;cout<<"q="<<q<<" planes="<<np<<" zero="<<zeros;assert(zeros==5);for(int i=0;i<q5;i++){A p{};p[5]=1;int e=i;for(int k=0;k<5;k++){p[k]=e%q;e/=q;}if(f.irreducible(p)){irr++;if(!seen[i]){missing++;if(missing<=4){cout<<" witness=";for(int x:p)cout<<x<<",";}}}}cout<<" irreducibles="<<irr<<" missing="<<missing<<endl;}
}
