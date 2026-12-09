// Exact Hall(9) census. Build: g++ -O3 -std=c++17 hall9_min_agent52.cpp -o /tmp/hall9
#include <array>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
constexpr int p=3,n=9,N=81,D=10;
int add(int x,int y){return (x%p+y%p)%p+p*((x/p+y/p)%p);}
int neg(int x){return (p-x%p)%p+p*((p-x/p)%p);}
int mul(int x,int y){int a=x%p,b=x/p,c=y%p,d=y/p;return (a*c+2*b*d)%p+p*((a*d+b*c)%p);}
int main(){
 vector<array<int,N>> lines;vector<int> names;
 for(int m=p;m<n;m++){
  array<int,N> a;for(int x=0;x<n;x++)for(int y=0;y<n;y++)a[x*n+y]=add(y,neg(mul(m,x)));lines.push_back(a);names.push_back(m);
 }
 bool seen[n]={};for(int l=1;l<n;l++)if(!seen[l]){
  int cos[n];for(int t=0;t<p;t++)seen[mul(l,t)]=true;
  map<int,int> idx; for(int x=0;x<n;x++){int r=n;for(int t=0;t<p;t++)r=min(r,add(x,mul(l,t))); if(!idx.count(r))idx[r]=idx.size();cos[x]=idx[r];}
  assert(idx.size()==p);
  array<int,N>a;for(int x=0;x<n;x++)for(int y=0;y<n;y++)a[x*n+y]=p*cos[x]+cos[y];lines.push_back(a);names.push_back(-l);
 }
 assert(lines.size()==D);
 for(auto a:lines){int count[n]={};for(int x:a)count[x]++;for(int c:count)assert(c==n);assert(a[0]==0);}
 for(int a=0;a<N;a++)for(int b=a+1;b<N;b++){int ct=0;for(auto L:lines)ct+=L[a]==L[b];assert(ct==1);}
 static bool col[N][N][N];
 for(auto L:lines)for(int a=0;a<N;a++)for(int b=0;b<N;b++)if(L[a]==L[b])for(int c=0;c<N;c++)if(L[a]==L[c])col[a][b][c]=true;
 int total=0,allbest=1000;bool all_min_quadfree=true;
 for(int i=0;i<D;i++)for(int j=i+1;j<D;j++){
  int ij[n][n];for(auto& row:ij)fill(row,row+n,-1);for(int a=0;a<N;a++){auto &v=ij[lines[i][a]][lines[j][a]];assert(v==-1);v=a;}
  array<int,n> perm;for(int k=0;k<n;k++)perm[k]=k;int best=1000,cnt=0,quad=0,ct=0;array<int,n> witness;
  do{ct++;int pts[n];for(int k=0;k<n;k++)pts[k]=ij[k][perm[k]];int t=0;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++)t+=col[pts[a]][pts[b]][pts[c]];
   if(t>best)continue; bool hasq=false;for(auto L:lines){int k[n]={};for(int z:pts)k[L[z]]++;for(int c:k)if(c>=4)hasq=true;}
   if(t<best){best=t;cnt=0;quad=0;for(int k=0;k<n;k++)witness[k]=pts[k];}cnt++;quad+=hasq;
  }while(next_permutation(perm.begin()+1,perm.end()));assert(ct==40320);total+=ct;allbest=min(allbest,best);all_min_quadfree&=quad==0;
  bool special=(names[i]==3&&names[j]==6)||(names[i]==4&&names[j]==7)||(names[i]==5&&names[j]==8)||(names[i]==-1&&names[j]==-3)||(names[i]==-4&&names[j]==-5);
  assert(best==(special?4:5));assert(cnt==(special?216:432));assert(quad==0);
  cout<<names[i]<<" "<<names[j]<<" min="<<best<<" anchored_minimizers="<<cnt<<" with_quad="<<quad<<" witness=";for(int z:witness)cout<<"("<<z/n<<","<<z%n<<")";cout<<"\n";
 }
 assert(total==1814400);assert(allbest==4);assert(all_min_quadfree);
 cout<<"TOTAL "<<total<<" GLOBAL MIN "<<allbest<<" ALL DIRECTION-PAIR MINIMIZERS QUADFREE "<<all_min_quadfree<<"\n";
}
