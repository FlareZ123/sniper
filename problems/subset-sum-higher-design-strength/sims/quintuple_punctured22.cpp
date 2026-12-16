// Exact finite remainder of the five-point singleton theorem, Agent 22.
// g++ -O3 -std=c++17 quintuple_punctured22.cpp -o quint && ./quint
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
using ll=long long;
struct Group {
 int n,q,t,u,b,S; vector<int> ds,neg,d2,d3,d4,d5,H,J,K; vector<vector<int>> add;
 Group(vector<int> f):ds(f){
  n=1;for(int d:ds)n*=d;
  add.assign(n,vector<int>(n));neg.assign(n,0);d2.resize(n);d3.resize(n);d4.resize(n);d5.resize(n);H.assign(n,0);J.assign(n,0);K.assign(n,0);
  for(int x=0;x<n;x++)for(int y=0;y<n;y++){
   int xx=x,yy=y,s=0,m=1;
   for(int d:ds){s+=((xx%d+yy%d)%d)*m;xx/=d;yy/=d;m*=d;}
   add[x][y]=s;if(s==0)neg[x]=y;
  }
  q=t=u=S=0;b=-1;
  for(int y=0;y<n;y++){d2[y]=add[y][y];d3[y]=add[d2[y]][y];d4[y]=add[d2[y]][d2[y]];d5[y]=add[d4[y]][y];H[d2[y]]=J[d3[y]]=K[d4[y]]=1;
   if(d2[y]==0){q++;if(y)b=y;}if(d3[y]==0)t++;if(d4[y]==0)u++;S=add[S][y];
  }
 }
 int r24(int a,int x,int y)const{
  assert(y!=0&&y!=a);
  int xs[5]={x};for(int j=1;j<5;j++)xs[j]=add[xs[j-1]][neg[a]];
  int ys[5]={y,d2[y],d3[y],d4[y],d5[y]},D=0;
  for(int m=0;m<5;m++)for(int j=0;j<5-m;j++)D+=(ys[m]==xs[j]);
  assert(D<=9);
  int z=add[x][neg[y]],z1=add[xs[1]][neg[y]],z2=add[x][neg[d2[y]]];
  return (n-4)*(n*n-14*n+60)+3*q*(n-12)*H[z]-12*q*H[z1]-6*u*K[z]-8*t*(J[z]+J[z1]+J[z2])-12*q*(H[x]+H[xs[1]])+24*D;
 }
 bool predicted(int a,int x)const{
  if(q==n)return x==0||x==a;
  if(2*q==n)return H[a]&&(x==0||x==a);
  if(n==12&&q==2)return H[a]&&d2[x]==add[S][neg[a]];
  if(n==12&&q==4)return H[a]&&(H[x]||d2[x]==neg[a]);
  return false;
 }
};
ll lists=0,profiles=0,tests=0,positive=0,literal_profiles=0,literal_cells=0,literal_blocks=0;
void check(const vector<int>& ds){
 Group g(ds);int n=g.n;lists++;
 for(int a=1;a<n;a++){
  vector<int> U;for(int y=1;y<n;y++)if(y!=a)U.push_back(y);
  vector<vector<int>> inc;
  if(n<=16){
   inc.assign(n,vector<int>(n));
   for(int i=0;i<(int)U.size();i++)for(int j=i+1;j<(int)U.size();j++)for(int k=j+1;k<(int)U.size();k++)for(int l=k+1;l<(int)U.size();l++)for(int m=l+1;m<(int)U.size();m++){
    int x=g.add[g.add[g.add[U[i]][U[j]]][g.add[U[k]][U[l]]]][U[m]];
    for(int p:{i,j,k,l,m})inc[x][U[p]]++;literal_blocks++;
   }
  }
  for(int x=0;x<n;x++){
   profiles++;
   int first=g.r24(a,x,U[0]);bool ok=first>0;
   for(int y:U){
    int r=g.r24(a,x,y);tests++;assert(r>=0&&r%24==0);
    if(n<=16){assert(r==24*inc[x][y]);literal_cells++;}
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
 if(n>=12)check(ds);
 for(int f=lo;n*f<=63;f++){ds.push_back(f);rec(ds,n*f,f);ds.pop_back();}
}
int main(){vector<int> ds;rec(ds,1,2);
 cout<<"PASS lists="<<lists<<" profiles="<<profiles<<" incidence_tests="<<tests<<" positive="<<positive<<" literal_profiles="<<literal_profiles<<" literal_cells="<<literal_cells<<" literal_blocks="<<literal_blocks<<"\n";
}
