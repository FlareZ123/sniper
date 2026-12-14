// Exact all-seven-type concentration of the common two-plane.
#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <map>
using namespace std;using U=unsigned;
const U I=33825;
U ap(U a,U x){U z=0;for(int j=0;j<4;j++)if(x>>j&1)z^=(a>>(4*j))&15;return z;}
U mul(U a,U b){U z=0;for(int j=0;j<4;j++)z|=ap(a,(b>>(4*j))&15)<<(4*j);return z;}
int rank4(U a){U piv[4]={};int r=0;for(int j=0;j<4;j++){U x=a>>(4*j)&15;while(x){int i=31-__builtin_clz(x);if(piv[i])x^=piv[i];else{piv[i]=x;r++;break;}}}return r;}
U inv[65536];int rk[65536];
using P=array<U,8>;
P pencil(U a,U b){P p{};for(int i=1;i<8;i++)p[i]=(i&1?I:0)^(i&2?a:0)^(i&4?b:0);for(int i=1;i<8;i++)assert(rk[p[i]]==4);return p;}
P relabel(P p,int a,int b,int c){P q{};for(int i=1;i<8;i++)q[i]=mul(inv[p[a]],p[(i&1?a:0)^(i&2?b:0)^(i&4?c:0)]);return q;}
vector<U> ker_inter(U A,U B){U piv[16]={},comb[16]={};vector<U> s{0};for(int i=0;i<16;i++){U x=mul(B,1u<<i)^mul(1u<<i,A),c=1u<<i;while(x){int k=31-__builtin_clz(x);if(piv[k]){x^=piv[k];c^=comb[k];}else{piv[k]=x;comb[k]=c;break;}}if(!x){int n=s.size();for(int j=0;j<n;j++)s.push_back(s[j]^c);}}return s;}
int main(int argc,char**argv){
 for(U m=0;m<65536;m++){rk[m]=rank4(m);if(rk[m]==4)for(int j=0;j<4;j++)for(U x=0;x<16;x++)if(ap(m,x)==(1u<<j))inv[m]|=x<<(4*j);}
 vector<P> ps;
 if(argc>1){U a,b;while(cin>>a>>b)ps.push_back(pencil(a,b));assert(!ps.empty());}
 else for(auto [a,b]:vector<pair<U,U>>{{4698,9135},{4698,9149},{4698,9644},{4698,10141},{4698,10158},{4699,9189},{4699,9686}})ps.push_back(pencil(a,b));
 int tests=0;map<int,int> hist;
 for(P A:ps)for(P B0:ps)for(int a=1;a<8;a++)for(int b=1;b<8;b++)if(b!=a)for(int c=1;c<8;c++)if(c!=a&&c!=b&&c!=(a^b)){
  P B=relabel(B0,a,b,c);tests++;int n=0,planes=0;
  for(int l=1;l<8;l++){
   int p=0,q=0,s=0;for(int v=1;v<8;v++)if(!__builtin_parity(l&v)){if(!p)p=v;else if(!q)q=v;}else if(!s)s=v;
   U AA=mul(inv[A[p]],A[q]),BB=mul(inv[B[p]],B[q]),C=mul(inv[A[p]],A[s]),D=mul(inv[B[p]],B[s]);
   int count=0;for(U T:ker_inter(AA,BB)){assert(mul(BB,T)==mul(T,AA));if(rk[T]==4&&rk[mul(D,T)^mul(T,C)]==1)count++;}
   n+=count;planes+=count>0;
  }
  assert(planes<=1);hist[n]++;
 }
 assert(tests==(int)(ps.size()*ps.size()*168));
 if(argc==1){map<int,int> expected={{0,6837},{1,674},{2,133},{3,500},{9,64},{15,24}};assert(hist==expected);}
 cout<<"tests "<<tests<<" graph counts ";for(auto [k,v]:hist)cout<<k<<":"<<v<<" ";cout<<" PASS\\n";
}
