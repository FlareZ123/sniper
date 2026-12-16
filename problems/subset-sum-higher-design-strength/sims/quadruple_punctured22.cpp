// Exact finite remainder of the four-point singleton theorem, Agent 22.
// g++ -O3 -std=c++17 quadruple_punctured22.cpp -o quad && ./quad
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using ll=long long;
struct Group {
 int n,q,t,b; vector<int> ds,neg,d2,d3,d4,H,J; vector<vector<int>> add;
 Group(vector<int> f):ds(f){
  n=1;for(int d:ds)n*=d;
  add.assign(n,vector<int>(n));neg.assign(n,0);d2.resize(n);d3.resize(n);d4.resize(n);H.assign(n,0);J.assign(n,0);
  for(int x=0;x<n;x++)for(int y=0;y<n;y++){
   int xx=x,yy=y,s=0,m=1;
   for(int d:ds){s+=((xx%d+yy%d)%d)*m;xx/=d;yy/=d;m*=d;}
   add[x][y]=s;if(s==0)neg[x]=y;
  }
  q=t=0;b=-1;
  for(int y=0;y<n;y++){d2[y]=add[y][y];d3[y]=add[d2[y]][y];d4[y]=add[d2[y]][d2[y]];H[d2[y]]=J[d3[y]]=1;
   if(d2[y]==0){q++;if(y)b=y;}if(d3[y]==0)t++;
  }
 }
 int r6(int a,int x,int y)const{
  assert(y!=0&&y!=a);
  int x1=add[x][neg[a]],x2=add[x1][neg[a]],x3=add[x2][neg[a]];
  int D=(y==x)+(y==x1)+(y==x2)+(y==x3)+(d4[y]==x)+(d2[y]==x)+(d2[y]==x1)+(d2[y]==x2)+(d3[y]==x)+(d3[y]==x1);
  assert(D<=6);
  return (n-6)*(n-6)+2*t*J[add[x][neg[y]]]+3*q*(H[add[x][neg[y]]]+H[add[x1][neg[y]]]+H[x])-6*D;
 }
 bool predicted(int a,int x)const{
  if(q==n)return x==0||x==a;
  if(n==10)return !H[a]&&d2[x]==add[b][neg[a]];
  if(q!=2||b<0||H[b]||a!=b||!(x==0||x==b))return false;
  return t==1||2*t==n||(n==18&&t==3);
 }
};
ll lists=0,profiles=0,tests=0,positive=0,literal_profiles=0,literal_cells=0,literal_blocks=0;
void check(const vector<int>& ds){
 Group g(ds);int n=g.n;if(n<10)return;lists++;
 for(int a=1;a<n;a++){
  vector<int> U;for(int y=1;y<n;y++)if(y!=a)U.push_back(y);
  vector<vector<int>> inc;
  if(n<=16){
   inc.assign(n,vector<int>(n));
   for(int i=0;i<(int)U.size();i++)for(int j=i+1;j<(int)U.size();j++)for(int k=j+1;k<(int)U.size();k++)for(int l=k+1;l<(int)U.size();l++){
    int x=g.add[g.add[U[i]][U[j]]][g.add[U[k]][U[l]]];
    inc[x][U[i]]++;inc[x][U[j]]++;inc[x][U[k]]++;inc[x][U[l]]++;literal_blocks++;
   }
  }
  for(int x=0;x<n;x++){
   profiles++;
   int first=g.r6(a,x,U[0]);bool ok=first>0;
   for(int y:U){
    int r=g.r6(a,x,y);tests++;assert(r>=0&&r%6==0);
    if(n<=16){assert(r==6*inc[x][y]);literal_cells++;}
    if(r!=first)ok=false;
    if(!ok&&n>16)break;
   }
   if(n<=16)literal_profiles++;
   if(ok!=g.predicted(a,x)){
    cerr<<"Mismatch factors";for(int d:ds)cerr<<" "<<d;cerr<<" a="<<a<<" x="<<x<<" positive="<<ok<<endl;abort();
   }
   positive+=ok;
  }
 }
}
void rec(vector<int>& ds,int n,int lo){
 if(n>=10)check(ds);
 for(int f=lo;n*f<=126;f++){ds.push_back(f);rec(ds,n*f,f);ds.pop_back();}
}
int main(){vector<int> ds;rec(ds,1,2);
 cout<<"PASS lists="<<lists<<" profiles="<<profiles<<" incidence_tests="<<tests<<" positive="<<positive<<" literal_profiles="<<literal_profiles<<" literal_cells="<<literal_cells<<" literal_blocks="<<literal_blocks<<"\n";
}
