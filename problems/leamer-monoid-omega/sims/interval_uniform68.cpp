#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
using Mask=__uint128_t;
int ceildiv(int a,int b){return (a+b-1)/b;}
struct Result { int mu=0,gap=0; long long cells=0; Mask witness=0; bool C=false; };
Result run(int m,int k,int s,int H,int X,int wx,int wh,int cx,int ch){
 assert(H<127);
 vector<char> gam(X+H*s+1);gam[0]=1;
 int count=0;
 for(int x=1;x<(int)gam.size();x++){
  if(x>=m)count+=gam[x-m];if(x>m+k)count-=gam[x-m-k-1];gam[x]=(count>0);
 }
 vector<vector<Mask>> L(X+1,vector<Mask>(H+1));vector<vector<int>> atomX(H+1);Result out;
 for(int x=1;x<=X;x++)if(gam[x])for(int h=1;h<=H&&gam[x+h*s];h++){
  Mask val=0;for(int ah=1;ah<h;ah++)for(int ax:atomX[ah]){if(ax>=x)break;val|=L[x-ax][h-ah]<<1;}
  if(!val){val=2;atomX[h].push_back(x);}L[x][h]=val;out.cells++;
  int low=-1,prev=-1;for(int i=1;i<=h;i++)if((val>>i)&1){if(low<0)low=i;if(prev>=0)out.gap=max(out.gap,i-prev);prev=i;}out.mu=max(out.mu,low);
 }
 if(wx>0)out.witness=L[wx][wh];if(cx>0)out.C=L[cx][ch]==2;
 return out;
}
int main(int argc,char**argv){
 int cases=argc>1?atoi(argv[1]):100;mt19937 gen(685712);
 long long profiles=0,cells=0,large=0,matching=0,reverse=0,witnesses=0;
 for(int trial=0;trial<cases;trial++){
  int p=2+gen()%10,g=1+gen()%2,D=1+gen()%(2*p);if(gcd(D,p)!=1){trial--;continue;}
  int k=p*g,d=D*g,rev=gen()%2,u=gen()%2,b=d+k*(u+rev),T=2+gen()%15;
  if(trial%10==0){p=2+gen()%4;D=1+gen()%(2*p);if(gcd(D,p)!=1){trial--;continue;}g=1;k=p;d=D;b=d+k*(u+rev);T=p*(p+5)+2;}
  int E=gen()%b,M=T*b+1+E,W=M+(rev?-k:k),m=rev?W:M,s=rev?(u+1)*M-b:u*M+b;
  if(m<=k||W<=d*T+k){trial--;continue;}
  int nT=ceildiv(T,p),j=max(3,ceildiv(T+p+1,p)),cUpper=T>=p?max(2*p-2,j+p-1):T+p+1;
  int muUpper=T>=p?nT+p:T+p;
  int H=min(126,T+p+3),X=M*(ceildiv(d*(T+p+3),k)+3),wx=0,wh=0;
  if(T>=2*p+1){
   int target=(trial%2==0)?T:1+p*((T-1)/p);
   int e=(d<k&&b==d)?(k-(M-b)%k)%k:0;
   int v=target-2-((d<k&&b==d)?e/d:0),lo=M-(v+1)*b,B=lo;
   if(d<k&&b>d){B=lo+((k-(lo+d*v)%k)%k);assert(B<lo+b);}
   int f=0;
   for(int a=0;a<=M;a++)f=max(f,a*d-W*((B+a*b)/M));
   int qB=ceildiv(B+f,k),F=k*qB-B;int h0=F/d+1;h0=max(2,h0);wh=h0+1;
   int q=qB+ceildiv(d*wh-F,k);wx=q*M+(rev?-B:B);X=max(X,wx);
   assert(k*q-B<W);assert(wh<=H);assert(wh==target);
  }
  if((long long)X*H>1400000){trial--;continue;}
  auto z=run(m,k,s,H,X,wx,wh,T>=p?D*M:0,p);
  assert(z.mu>=nT&&z.mu<=muUpper&&z.gap<=cUpper-2);
  if(T>=p)assert(z.C);
  if(wx){assert((z.witness>>2)&1);int shortmax=2;bool ordinary=false;for(int l=1;l<=wh;l++)if((z.witness>>l)&1){if(l>=ceildiv(wh,p))ordinary=true;else assert(l<=shortmax);}assert(ordinary);assert(z.gap>=max(1,ceildiv(wh,p)-shortmax));if((wh-1)%p==0)assert((z.witness>>ceildiv(wh,p))&1);witnesses++;}
  profiles++;cells+=z.cells;large+=(d>=k);matching+=(d==b);reverse+=rev;
 }
 cout<<"PASS profiles="<<profiles<<" literal_cells="<<cells<<" gap_witnesses="<<witnesses<<" large_deficit="<<large<<" matching="<<matching<<" reverse="<<reverse<<"\n";
}
