#include <array>
#include <vector>
#include <unordered_map>
#include <set>
#include <iostream>
#include <cassert>
#include <algorithm>
using namespace std;
using Perm=array<unsigned char,21>;
struct Hash {size_t operator()(const Perm& p)const{size_t h=0xcbf29ce484222325ULL;for(auto x:p)h=(h^x)*1099511628211ULL;return h;}};
int mul4[4][4]={{0,0,0,0},{0,1,2,3},{0,2,3,1},{0,3,1,2}};
int m4(int a,int b){return mul4[a][b];}
int scale(int a,int x){int z=0;for(int i=0;i<3;i++)z|=m4(a,(x>>(2*i))&3)<<(2*i);return z;}
int norm(int x){assert(x);for(int i=0;i<3;i++){int a=(x>>(2*i))&3;if(a){return scale(a==1?1:5-a,x);}}return 0;}
int fm(int a,int b){int c[5]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++)c[i+j]^=m4((a>>(2*i))&3,(b>>(2*j))&3);for(int i=4;i>=3;i--)c[i-3]^=m4(c[i],2);return c[0]|(c[1]<<2)|(c[2]<<4);}
int fp(int x,int n){int z=1;while(n){if(n&1)z=fm(z,x);x=fm(x,x);n>>=1;}return z;}
int dot(int a,int b){int z=0;for(int i=0;i<3;i++)z^=m4((a>>(2*i))&3,(b>>(2*i))&3);return z;}
Perm compose(const Perm&a,const Perm&b){Perm p;for(int i=0;i<21;i++)p[i]=a[b[i]];return p;}
int main(){
 vector<int>P;int idx[64];fill(idx,idx+64,-1);for(int x=1;x<64;x++)if(norm(x)==x){idx[x]=P.size();P.push_back(x);}assert(P.size()==21);
 Perm inv;for(int i=0;i<21;i++){int x=P[i],y=fp(x,62);assert(fm(x,y)==1);inv[i]=idx[norm(y)];}assert(compose(inv,inv)==[](){Perm p;for(int i=0;i<21;i++)p[i]=i;return p;}());
 vector<Perm>G;unordered_map<Perm,int,Hash>lookup;
 for(int a:P)for(int b=1;b<64;b++)for(int c=1;c<64;c++){
  Perm p;unsigned seen=0;bool ok=true;
  for(int i=0;i<21;i++){int x=P[i];int y=scale(x&3,a)^scale((x>>2)&3,b)^scale((x>>4)&3,c);if(!y){ok=false;break;}int k=idx[norm(y)];if(seen>>k&1){ok=false;break;}seen|=1u<<k;p[i]=k;}
  if(ok){assert(!lookup.count(p));lookup[p]=G.size();G.push_back(p);}
 }
 assert(G.size()==60480);
 set<Perm>Hs;for(int a:P)for(int k=0;k<3;k++){Perm p;for(int i=0;i<21;i++)p[i]=idx[norm(fm(a,fp(P[i],1<<(2*k))))];Hs.insert(p);}assert(Hs.size()==63);vector<Perm>H(Hs.begin(),Hs.end());
 for(auto&h:H){assert(lookup.count(h));assert(Hs.count(compose(inv,compose(h,inv))));}
 vector<unsigned char>covered(G.size());vector<int>reps;vector<int>sizes;
 for(int i=0;i<(int)G.size();i++)if(!covered[i]){reps.push_back(i);int n=0;for(auto&a:H)for(auto&b:H){int j=lookup.at(compose(a,compose(G[i],b)));if(!covered[j]){covered[j]=1;n++;}}sizes.push_back(n);}
 int maxzeros=0;long long hist[22]={};unsigned masks[21];for(int i=0;i<21;i++){masks[i]=0;for(int j=0;j<21;j++)if(!dot(P[i],P[j]))masks[i]|=1u<<j;}
 for(int k=0;k<(int)reps.size();k++){auto&L=G[reps[k]];unsigned target[21];for(int i=0;i<21;i++)target[i]=masks[inv[L[i]]];int mx=0;long long hh[22]={};for(auto&M:G){int n=0;for(int i=0;i<21;i++)n+=(target[i]>>M[inv[i]])&1;hh[n]++;mx=max(mx,n);}maxzeros=max(maxzeros,mx);for(int n=0;n<22;n++)hist[n]+=hh[n]*sizes[k];cout<<"orbit "<<k<<" size "<<sizes[k]<<" max "<<mx<<"\n";}
 cout<<"orbits "<<reps.size()<<" maxzeros "<<maxzeros<<" histogram";for(int n=0;n<22;n++)if(hist[n])cout<<" "<<n<<":"<<hist[n];cout<<"\n";
 long long total=0;for(auto x:hist)total+=x;assert(total==60480LL*60480);assert(reps.size()==24&&maxzeros==14);
}
