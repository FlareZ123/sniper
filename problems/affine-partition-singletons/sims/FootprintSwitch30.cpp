// Exact q=25 parameter-footprint overlap census; field i^2=2.
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cassert>
using namespace std;
constexpr int p=5,q=25,N=625;
int m(int x){x%=p;if(x<0)x+=p;return x;}
int add(int a,int b){return m(a%p+b%p)+p*m(a/p+b/p);}
int neg(int a){return m(-(a%p))+p*m(-(a/p));}
int mul(int a,int b){return m(a%p*(b%p)+2*(a/p)*(b/p))+p*m(a%p*(b/p)+a/p*(b%p));}
int powr(int a,int n){int z=1;while(n-- >0)z=mul(z,a);return z;}
int id(int x,int y){return x*q+y;}
int av[N][N],dv[N][N],tm[q][N],inv[q][N],slope[N],F[N][q];
int main(){
 for(int a=0;a<N;a++){
  for(int b=0;b<N;b++){av[a][b]=id(add(a/q,b/q),add(a%q,b%q));dv[a][b]=id(add(a/q,neg(b/q)),add(a%q,neg(b%q)));}
  for(int t=0;t<q;t++)tm[t][a]=id(mul(t,a/q),mul(t,a%q));
 }
 int c=0;for(int x=1;x<q;x++){int y=mul(x,x);if(y/p){c=y;break;}}assert(c==13);
 for(int a=0;a<N;a++)slope[a]=id(powr(a%q,p),mul(c,powr(a/q,p)));
 for(int t=0;t<q;t++){
  fill(inv[t],inv[t]+N,-1);
  for(int a=0;a<N;a++){int y=av[a][tm[t][slope[a]]];assert(inv[t][y]==-1);inv[t][y]=a;}
 }
 for(int w=1;w<N;w++){
  array<bool,N>seen{};
  for(int t=0;t<q;t++){int x=inv[t][tm[t][w]];assert(x>=0&&!seen[x]);seen[x]=true;F[w][t]=x;}
 }
 long long h1[q+1]{};int best1=0;
 // All unordered slope-defect pairs and all relative translations;
 // for equal defects, omit only zero translation (the identical line).
 for(int w=1;w<N;w++)for(int v=w;v<N;v++){
  unsigned char cnt[N]{};for(int x:F[w])for(int y:F[v])cnt[dv[x][y]]++;
  for(int d=0;d<N;d++){if(w==v&&d==0)continue;h1[cnt[d]]++;best1=max(best1,int(cnt[d]));}
 }
 cout<<"transverse/transverse overlap histogram\n";for(int a=0;a<=q;a++)if(h1[a])cout<<a<<":"<<h1[a]<<"\n";
 assert(best1==12);
 // At a fixed time, transform the footprint forward. Enumerate every
 // horizontal line by direction d and intercept b, including vertical.
 long long h2[q+1]{};int best2=0;
 for(int w=1;w<N;w++)for(int t=0;t<q;t++){
  int P[q];for(int j=0;j<q;j++){int x=F[w][j];P[j]=av[x][tm[t][slope[x]]];}
  for(int d=0;d<=q;d++){
   int cnt[q]{};for(int z:P){int x=z/q,y=z%q;int b=d==q?x:add(y,neg(mul(d,x)));cnt[b]++;}
   for(int b=0;b<q;b++){h2[cnt[b]]++;best2=max(best2,cnt[b]);}
  }
 }
 cout<<"transverse/horizontal overlap histogram\n";for(int a=0;a<=q;a++)if(h2[a])cout<<a<<":"<<h2[a]<<"\n";
 assert(best2==6);
 for(int r=25;r<=50;r++)assert(13*r<=(r-23)*(625-12*r)+(625-12*r)-1);
 cout<<"PASS max overlaps 12 and 6; integer capacity bound for 25..50 removals\n";
}
