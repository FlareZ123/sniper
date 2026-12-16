// Targeted exact diagnostic for the CRT-box proof; no finite-cutoff premise.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using A5=array<int,5>;
using ll=long long;
bool regular(A5 w,A5 t){
 for(int m=1;m<32;m++){
  int z=0; for(int i=0;i<5;i++) if(m>>i&1) z=gcd(z,w[i]);
  if(z==1)continue;
  int den=0,num=0;
  for(int i=0;i<5;i++){den+=(w[i]%z==0);num+=(t[i]%z==0);}
  if(den>num)return false;
 }
 return true;
}
int mask(int w,A5 t){int m=0;for(int j=1;j<5;j++)if(t[j]%w==0)m|=1<<(j-1);return m;}
ll checks=0;
void check(int g,int A,int B,int c,int x,int y,int d,int mh){
 int a=g*A,b=g*B,L=g*A*B,C=L+c,h=c+x*a+y*b,Z=C-d,K=2*L-a-b+c;
 int M=(5*C-2*(a+b+c+h+d))/2,r=gcd(a,d),s=gcd(b,d),T=g*d;
 assert(r*s==d && gcd(r,s)==1 && gcd(g,d)==1 && d<A*B && mh);
 int A0=A/r,B0=B/s,F0=A0*B0-A0-B0,G0=(A0-1)*(B0-1)/2;
 vector<int> box(T,-1);
 for(int i=0;i<s;i++)for(int j=0;j<r;j++)for(int k=0;k<g;k++){
  int v=i*a+j*b+k*d; assert(box[v%T]==-1); box[v%T]=v;
 }
 assert(*min_element(box.begin(),box.end())>=0);
 int bz=box[Z%T];assert(bz<=h-c+(g-1)*d && bz<Z && Z-bz>M-K);
 vector<int> in(M+1),f(M+1),small(M/T+1),cum(M/T+1);
 in[0]=small[0]=1;
 for(int t=0;t<=M;t++){
  if(t>=a)in[t]|=in[t-a];if(t>=b)in[t]|=in[t-b];
  f[t]=in[t]+(t>=d?f[t-d]:0);
 }
 for(int n=0;n<=M/T;n++){
  if(n>=A0)small[n]|=small[n-A0];if(n>=B0)small[n]|=small[n-B0];
  cum[n]=small[n]+(n?cum[n-1]:0);
  if(n>=F0)assert(cum[n]==n+1-G0);
 }
 for(int t=0;t<=M;t++){
  int n=(t-box[t%T])/T; assert(f[t]==(n>=0?cum[n]:0));
  int diff=f[t]-(t>=Z?f[t-Z]:0);assert(diff>=0);
  if(t>=K){assert(t>=Z);assert(diff==(Z-box[t%T]+box[(t-Z)%T])/T);assert(diff>=(Z-bz)/T);}
  for(int j=0;j<4;j++)if(mh>>j&1){int k=K+(j==1?a:j==2?b:0);assert(diff-(t>=k?f[t-k]:0)>=0);}
  checks++;
 }
}
int main(int argc,char**argv){
 int cap=argc>1?atoi(argv[1]):3000;if(cap<1||cap>30000)return 2;
 vector<vector<int>> divs(cap+1);for(int d=2;d<=cap;d++)for(int i=d;i<=cap;i+=d)divs[i].push_back(d);
 ll count=0,base=0;
 for(int g=2;g<=cap/12;g++)for(int A=3;g*A*A<cap;A++)for(int B=A+1;g*A*B<cap;B++)if(gcd(A,B)==1){
  int a=g*A,b=g*B,L=g*A*B;if(2*(a+b)>=L)continue;
  for(int c:divs[L])if(gcd(c,g)==1&&L+c<=cap&&c<L-2*(a+b)){
   int C=L+c,D=C-a,E=C-b;
   for(int x=1;2*(x*a+b)+c<L;x++)for(int y=1;2*(x*a+y*b)+c<L;y++){
    int h=c+x*a+y*b,N=C-h;
    for(int d:divs[L])if(2*d<C&&gcd(d,g)==1){
     A5 w={a,b,c,h,d},t={L,N,D,E,C-d};
     if(mask(d,t)||!regular(w,t))continue;
     int mh=mask(h,t);check(g,A,B,c,x,y,d,mh);count++;base+=(C<=2000);
    }
   }
  }
 }
 cout<<"C<="<<cap<<" regular L-only tuples="<<count<<", C<=2000="<<base<<", residue/coefficient degrees checked="<<checks<<" PASS\n";
}
