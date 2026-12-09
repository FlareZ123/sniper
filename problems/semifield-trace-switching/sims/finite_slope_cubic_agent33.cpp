#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
int q;
int md(long long x){x%=q; return x<0?x+q:x;}
int inv(int x){assert(x);for(int y=1;y<q;y++)if(md(x*y)==1)return y;abort();}
long long powi(int x,int n){long long z=1;while(n--)z*=x;return z;}
int main(int argc,char**argv){
 for(int arg=1;arg<argc;arg++){
  q=atoi(argv[arg]); assert(q>=2);for(int p=2;p*p<=q;p++)assert(q%p);
  vector<array<int,2>> quads;
  for(int u=0;u<q;u++)for(int v=0;v<q;v++){
   bool root=false;for(int x=0;x<q;x++)if(md(x*x+u*x+v)==0){root=true;break;}
   if(!root)quads.push_back({u,v});
  }
  assert((long long)quads.size()==(powi(q,2)-q)/2);
  // Every reducible quintic has an irreducible factor of degree <=2.
  // For each quadratic, precompute coefficients of X^j mod it.
  vector<array<array<int,2>,6>> rem;
  for(auto [u,v]:quads){array<array<int,2>,6> r{};r[0]={1,0};
   for(int j=1;j<=5;j++)r[j]={md(-v*r[j-1][1]),md(r[j-1][0]-u*r[j-1][1])};rem.push_back(r);}
  vector<int> inverse(q);for(int i=1;i<q;i++)inverse[i]=inv(i);
  long long nf=0, n111=0,n21=0,n3=0,nrep=0;
  for(int A=0;A<q;A++)for(int B=0;B<q;B++)for(int C=0;C<q;C++)for(int D=0;D<q;D++)for(int E=1;E<q;E++){
   bool reducible=false;
   for(int x=1;x<q;x++)if(md(((((x+A)*x+B)*x+C)*x+D)*x+E)==0){reducible=true;break;}
   if(reducible)continue;
   for(auto const&r:rem){
    if(md(r[5][0]+A*r[4][0]+B*r[3][0]+C*r[2][0]+D*r[1][0]+E)==0 &&
       md(r[5][1]+A*r[4][1]+B*r[3][1]+C*r[2][1]+D*r[1][1])==0){reducible=true;break;}
   }
   if(reducible)continue; nf++;
   for(int a=0;a<q;a++)for(int b=0;b<q;b++)if(a!=b&&md(a+b)!=0){
    int H=md(a*b*inverse[E]), S=md(A+H), T=md(B+H*A), R=md(C+H*B), Z=md(E+H*D), h=md(a+b), hi=inverse[h];
    int X=md(-(2*a+b)*S*hi), Y=md(T+md(a*S*S-2*Z)*hi), W=md(md(-S*a*T+S*Z-(b-a)*(R-a-b))*hi);
    int nr=0;bool rep=false;
    for(int p=0;p<q;p++){
     int fast=md(((p+X)*p+Y)*p+W);
     int K=md(p*p-S*p+T);
     int slow=md((h*p-S*a)*K+(S-2*p)*Z-(b-a)*(R-a-b));
     assert(md(h*fast)==slow);
     if(fast==0){nr++;if(md(3*p*p+2*X*p+Y)==0)rep=true;}
    }
    if(rep)nrep++;else if(nr==3)n111++;else if(nr==1)n21++;else{assert(nr==0);n3++;}
   }
  }
  assert(nf==(powi(q,5)-q)/5);
  long long slope=q==2?q*(q-1):(q-1)*(q-1);
  assert(n111+n21+n3+nrep==nf*slope);
  cout<<q<<" quintics="<<nf<<" normalized (111,21,3,repeated)=";
  for(auto n:{n111,n21,n3,nrep}){assert((5*n)%(q-1)==0);cout<<5*n/(q-1)<<" ";}cout<<"PASS\n";
 }
}
