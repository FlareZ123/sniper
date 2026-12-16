#include <algorithm>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <vector>
using namespace std;
using I=long long;
int q,p;
int cd(I a,I b){assert(b>0);return (a+b-1)/b;}
bool prime(int x){if(x<2)return false;for(int d=2;d*d<=x;d++)if(x%d==0)return false;return true;}
I tr(int a,int b,int k){assert(k>=1&&k<=min(a,b));return max<I>(I(k)*max(a,b),I(k)*min(p,a+b-k)-1);}
int lb(int a,int b){return max({a,b,min(p,a+b-2)});}
bool cc(int c,int u,int g){
 // The exact maximum of k*(min(p,2c-k)-u) occurs at the cap breakpoint
 // or at a neighboring integer to the quadratic vertex or an endpoint.
 int x=(2*c-u)/2;
 for(int k:{1,c,max(1,min(c,x)),max(1,min(c,x+1)),max(1,min(c,2*c-p))})
  if(tr(c,c,k)-I(k)*u>I(c)*g)return false;
 return true;
}
bool wp(int b,int c,int g,int u,int t,int h){
 int L=lb(c,c);
 if(2*t-u>g){int k=max(1,2*g);if(k<=min(b,c)&&2*tr(b,c,k)>I(k)*(q-L))return false;}
 int ls=0,lim=max(0,2*g*(b+c-4*g));while(I(ls+1)*(ls+1)<=lim)++ls;
 vector<int> ls0={c,min(c,ls),min(c,2*g+1)};for(int i=1;i<12;i++)ls0.push_back(i*c/12);
 for(int l:ls0){if(l<=g||l<1)continue;int k=max({1,g,cd(2LL*g*(l-g),l)});
  for(int j:{k,max(1,2*g)})if(j<=min(b,c)&&I(j)*tr(c,c,l)+2LL*(l-g)*tr(b,c,j)>I(j)*l*q)return false;
 }
 return true;
}
bool terminal(int b,int c,int s,int t){
 int a=b+c,g=c-t,h=s-a-t;
 if(h<0)return false;
 bool Y=t>h+g;
 for(int w=0;w<=min(h,b-2);w++){
  int m=b-w,H=Y?h-w:h,J=min(g,h-w);
  int F=max(1,m-h-1); // old period-loss one is sufficient.
  if(a<=p){int K=min(t,F),k=max(1,min(K,(F+J)/2));
   if(I(k)*(F+J-k)>I(m-1)*J+1)continue;
   if(k<K&&I(k+1)*(F+J-k-1)>I(m-1)*J+1)continue;
  }
  int nmax=Y?min(c,t+h-w):t+h, nmin=Y?t:t+w;
  int km=min(t,p-nmax), maxj=H>0?min(50,(nmax-1)/H):1;
  bool reject=false;
  vector<int> G;int prev=1;
  for(int j=1;j<=maxj;j++){
   bool avoid=t>j*H+g;
   int v=max(prev,min(avoid?q:p,j*(m-4)+2));
   G.push_back(v-prev);prev=v;
   if(avoid){
    if(v+lb(b,c)>q){reject=true;break;}
    int k=max(1,2*g);
    if(k<=min(b,c)&&2*tr(b,c,k)>I(k)*(q-v)){reject=true;break;}
   }
   if(v==q)break;
  }
  if(reject)continue;
  auto tail=[&](int k){I z=k;for(int j=1;j<=(int)G.size();j++)z+=I(G[j-1])*max(0,k-j*H);return z;};
  if(tail(nmin)>I(nmax)*nmax)continue;
  if(km>0){
   int slope=1;
   for(int j=0;j<=(int)G.size();j++){
    int lo=max(1,j*H),hi=min(km,(j+1)*H);
    if(j==(int)G.size())hi=km;
    if(lo<=hi){int k=max(lo,min(hi,slope/2));
     if(tail(k)>I(k)*k+1||(k<hi&&tail(k+1)>I(k+1)*(k+1)+1)){reject=true;break;}}
    if(j<(int)G.size())slope+=G[j];
   }
  }
  if(reject)continue;
  // Refined l bound, including the possible singleton exception.
  F=max(1,m-h-1);
  for(int pp=F;pp<m;pp++){
   int l=m-pp,zmax=t+h-l+1;
   if(zmax<t)continue;
   for(int j0=0;j0<=J;j0++){
    int y=t+j0;bool ok=true;
    int mx=min(y,pp),vertex=(y+pp-zmax)/2;
    for(int k:{1,mx,max(1,min(mx,vertex)),max(1,min(mx,vertex+1)),max(1,min(mx,y+pp-p))})
     if(tr(y,pp,k)>I(k)*zmax+I(pp)*j0){ok=false;break;}
    if(ok)return true;
   }
  }
 }
 return false;
}
int main(int argc,char**argv){int limit=atoi(argv[1]),minq=argc>2?atoi(argv[2]):34;I rows=0,base=0,weight=0,term=0;
 for(q=minq;q<limit;q++){
  if(q%2||!prime(q/2)||gcd(q,15015)!=1)continue;p=q/2;
  I loc=0; int num=4*q-17,den=68;
  for(int b=q/17+1;2*b<q;b++){
   int cmin=2LL*b*num/(den*b-num)+2;
   int cmax=(I(den)*b*q-1)/(num+den*b)-2*b+1;
   for(int c=cmin;c<=cmax;c++){
    int s0=2*b+c-1,lo=max(s0+1,int(I(den)*b*(b+c)/(den*b-num)+1)),hi=min({q-1,s0+b-2,int((I(den)*b*(c-1)-1)/num),int((I(den)*b*q-1)/(num+den*b))});
    for(int s=lo;s<=hi;s++){
      int u=q-s,ell=s-s0,t=max(ell+2,int(I(num)*s/(den*b)+1)),g=c-t,h=s-b-c-t;
      ++rows;
      if(t>min({c-1,u,s-b-c})||h<0)continue;
      if(b>=10*ell+46&&u>=10*ell+46&&q>=50*ell+250&&c>2*ell+2&&2*t>c+6*ell+8)continue;
      if(I(lb(c,c)-1)*max(0,2*t-u)>I(c)*(c-1)||!cc(c,u,g))continue;
      ++base;
      if(!wp(b,c,g,u,t,h))continue;
      ++weight;
      if(!terminal(b,c,s,t))continue;
      ++term;++loc;printf("ROW %d %d %d %d %d %d\n",q,b,c,s,t,ell);
    }
   }
  }
  if(loc){printf("q=%d count=%lld\n",q,(long long)loc);fflush(stdout);}
  if(q%100<10)fprintf(stderr,"q=%d profiles=%lld base=%lld weight=%lld term=%lld\n",q,rows,base,weight,term);
 }
 printf("FINAL profiles=%lld base=%lld weight=%lld term=%lld\n",rows,base,weight,term);
}
