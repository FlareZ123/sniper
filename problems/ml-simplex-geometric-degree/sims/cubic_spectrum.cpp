// Exact enumeration of normalized three-barycentric-variable supports of degree <=3.
// A column is the coefficient vector of z^alpha (z1+z2+z3)^(3-|alpha|).
// Every feasible support is the union of the supports of the vertices of its
// nonnegative-coefficient normalization polytope. Bareiss elimination is exact.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using I=__int128_t; using Mask=uint32_t; using V=array<int,3>; using P=array<int,2>;
const int D=3;
int fact(int x){int f=1;while(x>1)f*=x--;return f;}
int deg(V x){return x[0]+x[1]+x[2];}
int multinomial(V x){for(int a:x)if(a<0)return 0;return fact(deg(x))/(fact(x[0])*fact(x[1])*fact(x[2]));}
vector<V> A,B; vector<vector<int>> columns; vector<int> rhs;
// Exact independent positive solution test. With at most ten columns, all
// minors and intermediate products fit signed 128-bit by Hadamard (norm <=19).
bool isvertex(Mask s){
 int k=__builtin_popcount(s),m=B.size(); if(k>m)return false;
 I T[10][11]={}; int col=0;
 for(int j=0;j<(int)A.size();j++)if(s>>j&1){for(int i=0;i<m;i++)T[i][col]=columns[j][i];col++;}
 for(int i=0;i<m;i++)T[i][k]=rhs[i];
 I last=1;
 for(int j=0;j<k;j++){
  int p=j;while(p<m&&!T[p][j])p++;if(p==m)return false;
  if(p!=j)for(int z=j;z<=k;z++)swap(T[p][z],T[j][z]);
  I pivot=T[j][j];
  for(int i=j+1;i<m;i++){
   for(int z=j+1;z<=k;z++){
    I t=T[i][z]*pivot-T[i][j]*T[j][z];assert(t%last==0);T[i][z]=t/last;
   }
   T[i][j]=0;
  }
  last=pivot;
 }
 for(int i=k;i<m;i++)if(T[i][k])return false;
 I num[10]={};
 for(int i=k-1;i>=0;i--){
  I t=last*T[i][k];for(int j=i+1;j<k;j++)t-=T[i][j]*num[j];assert(t%T[i][i]==0);
  num[i]=t/T[i][i];if(num[i]==0||(num[i]>0)!=(last>0))return false;
 }
 return true;
}
int cross(P a,P b,P c){return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0]);}
// twice area below the lower Newton hull of the local monomial ideal (u^a v^b).
int multiplicity(const vector<P>& input){
 vector<P> p=input;sort(p.begin(),p.end());p.erase(unique(p.begin(),p.end()),p.end());
 assert(p.front()[0]==0);if(p.front()[1]==0)return 0;
 vector<P> h;
 int miny=D+1;
 for(auto x:p){if(x[1]>=miny)continue;miny=x[1];while(h.size()>=2&&cross(h[h.size()-2],h.back(),x)<=0)h.pop_back();h.push_back(x);if(x[1]==0)break;}
 assert(h.back()[1]==0);
 int area=0;for(int i=1;i<(int)h.size();i++)area+=h[i][0]*h[i-1][1]-h[i-1][0]*h[i][1];return area;
}
int degree(Mask s){
 int d=0;for(int i=0;i<(int)A.size();i++)if(s>>i&1)d=max(d,deg(A[i]));
 int result=d*d;
 for(int j=0;j<3;j++){
  vector<P> p;for(int i=0;i<(int)A.size();i++)if(s>>i&1)p.push_back({A[i][j],d-deg(A[i])});
  result-=multiplicity(p);
 }
 assert(result>0);return result;
}
int main(){
 for(int a=0;a<=D;a++)for(int b=0;b<=D-a;b++)for(int c=0;c<=D-a-b;c++){
  V x={a,b,c};if(deg(x)>0)A.push_back(x);if(deg(x)==D)B.push_back(x);
 }
 int M=A.size();assert(M==19&&B.size()==10);Mask Z=1u<<M;
 for(V x:A){vector<int> col;for(V y:B)col.push_back(multinomial({y[0]-x[0],y[1]-x[1],y[2]-x[2]}));columns.push_back(col);}
 for(V y:B)rhs.push_back(multinomial(y));
 array<Mask,3> pure={};for(int i=0;i<M;i++)for(int j=0;j<3;j++)if(A[i][j]==deg(A[i]))pure[j]|=1u<<i;
 vector<Mask> cover(Z);int vertices=0;
 for(Mask s=1;s<Z;s++)if((s&pure[0])&&(s&pure[1])&&(s&pure[2])&&isvertex(s)){cover[s]=s;vertices++;}
 for(int i=0;i<M;i++)for(Mask s=0;s<Z;s++)if(s>>i&1)cover[s]|=cover[s^(1u<<i)];
 map<pair<int,int>,uint64_t> count;map<int,Mask> witness;map<int,int> best;
 for(Mask s=1;s<Z;s++)if(cover[s]==s){int n=__builtin_popcount(s)-1;int g=degree(s);count[{n,g}]++;if(g>best[n]){best[n]=g;witness[n]=s;}}
 cout<<"vertices="<<vertices<<"\n";
 for(auto [n,g]:best){cout<<"n="<<n<<" max="<<g<<" degree:count";for(auto [key,num]:count)if(key.first==n)cout<<" "<<key.second<<":"<<num;cout<<" witness=";for(int i=0;i<M;i++)if(witness[n]>>i&1)cout<<A[i][0]<<A[i][1]<<A[i][2]<<",";cout<<"\n";}
}
