// Exhaustive restricted signed pair-sum census in elementary abelian groups.
// g++ -O3 -std=c++17 elementary_signed2.cpp -o check && ./check
#include <cassert>
#include <algorithm>
#include <iostream>
#include <vector>
#include <cstdint>
using namespace std;
using U=uint64_t;
int p,n;U mask;vector<vector<int>> ad;vector<int> neg,best,rep;uint64_t calls;
U trans(U b,int x){ U s=0; while(b){int y=__builtin_ctzll(b);b&=b-1;s|=1ull<<ad[x][y];}return s;}
void go(int i,U b,U s,int k){
 ++calls;if(k)best[k]=min(best[k],__builtin_popcountll(s));if(i==(int)rep.size()||s==mask)return;
 go(i+1,b,s,k);int x=rep[i],y=neg[x];U bi=(1ull<<x)|(1ull<<y),t=s|trans(b,x)|trans(b,y);
 go(i+1,b|bi,t,k+1);if(x!=y)go(i+1,b|bi,t|trans(bi,x)|trans(bi,y),k+2);
}
int formula(int m){
 if(m==1)return 0;if(p==2){int q=1;while(q<m)q*=2;return q-1;}if(m==2)return 2;
 int q=1;while(q<m)q*=p;int P=q/p;int D=P*min(p,2*((m+P-1)/P)-1);
 return D-(D==q&&2*m-1<=q);
}
void check(int prime,int dim){
 p=prime;n=1;for(int i=0;i<dim;i++)n*=p;assert(n<64);mask=(1ull<<n)-1;
 ad.assign(n,vector<int>(n));neg.assign(n,0);rep.clear();
 for(int x=0;x<n;x++)for(int y=0;y<n;y++){
  int u=x,v=y,t=1,z=0;for(int j=0;j<dim;j++){z+=t*((u%p+v%p)%p);u/=p;v/=p;t*=p;}ad[x][y]=z;if(!z)neg[x]=y;
 }
 for(int x=0;x<n;x++)if(x<=neg[x])rep.push_back(x);
 best.assign(n+1,n);calls=0;go(0,0,0,0);
 for(int m=1;m<=n;m++){assert(best[m]==formula(m));}
 if(n<=16){vector<int> lit(n+1,n);for(U a=1;a<=mask;a++){
  U s=0;for(int x=0;x<n;x++)if(a>>x&1)for(int y=x+1;y<n;y++)if(a>>y&1)
    for(int u:{x,neg[x]})for(int v:{y,neg[y]})s|=1ull<<ad[u][v];
  int m=__builtin_popcountll(a);lit[m]=min(lit[m],__builtin_popcountll(s));
 }for(int m=1;m<=n;m++)assert(best[m]==lit[m]);}
 cout<<"C_"<<p<<"^"<<dim<<" order="<<n<<" minima="<<n<<" states="<<calls<<" PASS\n";
}
int main(){for(int d=1;d<=4;d++)check(2,d);for(int d=1;d<=3;d++)check(3,d);for(int d=1;d<=2;d++)check(5,d);check(7,1);}
