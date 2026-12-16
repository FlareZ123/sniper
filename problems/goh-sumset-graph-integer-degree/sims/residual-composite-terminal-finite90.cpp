#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <vector>
#include <map>
using namespace std;
using I=long long;
int q; vector<int> divs; bool prime;
int ceildiv(I a,I b){assert(a>=0&&b>0);return (a+b-1)/b;}
int lb1(int a,int b,bool avoid=false){int m=q;for(int j:divs)if(!avoid||2*j<q)m=min(m,(ceildiv(a,j)+ceildiv(b,j)-1)*j);return max({m,a,b});}
// Adapted from A11's exact weighted sieve, Grynkiewicz-Wang Theorem 1.8 and Prop. 2.1, alpha=0.
int truncLB(int a,int b,int k,int mixedg=-1,int Dother=-1,bool sumcore=false){assert(k>=1&&k<=min(a,b));if(prime)return k*min(q,a+b-k);if(k==1)return lb1(a,b);int ans=k*(a+b)-(4*k*k-2*k)/3;
 for(int j:divs){if(j<=k)continue;int r=ceildiv(a-k+1,j),w=ceildiv(b-k+1,j);int d=max(0,a-r*j)+max(0,b-w*j);int rho=(r+w)*j-a-b+d;
  if(d>=k||j-rho<=k||(r+w-1)*j>q)continue;
  if(Dother<0 && mixedg>=0 && k>mixedg){int m=q/j,L=m;for(int e:divs)if(m%e==0)L=min(L,(2*ceildiv(w,e)-1)*e);if(r+w>m||L+2*(r+w-1)>m)continue;}
  if(Dother>=0 && k>mixedg){assert(a==b && r==w); int m=q/j;
    int cap=mixedg+(j-k-1)/2; bool feasible=false;
    for(int p=max(1,ceildiv(Dother,j));p<=m-w;p++){
      int E=m;for(int e:divs)if(m%e==0)E=min(E,(ceildiv(w,e)+ceildiv(p,e)-1)*e);
      if(2*w-1+E>m)continue;
      int heavy=(cap>=j || Dother<=p*cap)?0:ceildiv(Dother-p*cap,j-cap);
      if(heavy>p)continue;
      int F=0;if(heavy>0){F=m;for(int e:divs)if(m%e==0)F=min(F,(ceildiv(w,e)+ceildiv(heavy,e)-1)*e);}
      if(sumcore){int A=m;if(heavy>0){for(int e:divs)if(m%e==0)A=min(A,(ceildiv(w+p,e)+ceildiv(heavy,e)-1)*e);}else A=0;if(2*w-1+max(E,A)<=m){feasible=true;break;}}
      else if(2*w-1+E+F<=m){feasible=true;break;}
    }if(!feasible)continue;
  }
  int val=max(k*(a+b)-k*k-(k-d)*(j-rho-k),k*(r+w-1)*j);ans=min(ans,val);
 }return max(0,ans);}
int tbound(int c,int u,int L){int t=min(c,u);if(L>u)t=min(t,c-1);if(L>1)t=min(t,(u+c*(c-1)/(L-1))/2);return t;}
bool weighted(int b,int c,int g){
 for(int l=g+1;l<=c;l++){
   int k0=max({1,g,ceildiv(2*g*(l-g),l)});
   for(int k=k0;k<=min({b,c,k0+2});k++)if((I)k*truncLB(c,c,l,g,b)+2LL*(l-g)*truncLB(b,c,k,g)>(I)k*l*q)return false;
 }return true;
}
bool mixed_cap(int b,int c,int s,int t){
 int u=q-s,g=c-t,K=u+c-3*t,lowr=max(1,2*t-u),gamma=q/17;
 vector<int> cap(g+1,0);
 if(K>=0)for(int r=lowr;r<=g;r++){
   int J=min(g-r,K);cap[r]=min(b,c-r);
   if(b+c<=q/2)for(int k=J+1;k<=t;k++){
    I num=3LL*k*(K-k)+I(k)*max(4*k,3*gamma);
    if(num<0)cap[r]=min(cap[r],k-1);
    else cap[r]=min(cap[r],k+(int)(num/(3*(k-J))));
   }
   cap[r]=max(cap[r],2*J);
 }
 for(int l=g+1;l<=c;l++){
  for(int k=1;k<=min(b,c);k++){
   int N=l,D=max(k,2*min(k,g));
   if(K>=0)for(int r=lowr;r<=g;r++){
    int m=min(2*k,cap[r]);
    if(m&&(l-r)*D<N*m){N=l-r;D=m;}
   }
   if(I(D)*truncLB(c,c,l,g,b)+2LL*N*truncLB(b,c,k,g)>I(D)*l*q)return false;
  }
 }
 return true;
}
int growth(int m,int j,bool avoid){int v=q;for(int z:divs)if(!avoid||2*z<q)v=min(v,(j*(ceildiv(m,z)-1)+1)*z);return max(m,v);}
bool terminal(int b,int c,int s,int t,int lossA){
 int a=b+c,g=c-t,h=s-a-t;
 if(h<0)return false;
 bool Y=t>h+g;
 for(int w=0;w<=min(h,b-2);w++){
  int m=b-w,H=Y?h-w:h;
  int F=max(1,m-h-lossA),J=min(g,h-w);
  bool reject=false;
  if(a<=q/2)for(int k=1;k<=min(t,F);k++){
   I L3=max(4*k,3*(q/17));
   if(I(k)*(3*F-L3)>3LL*(m-1-k)*J){reject=true;break;}
  }if(reject)continue;
  int M=q;for(int p=F;p<m;p++)M=min(M,lb1(p,m-p,t>H+g));
  if(F>=m)continue;
  vector<int> G;int prev=1;
  int nmax=Y?min(c,t+h-w):t+h, nmin=Y?t:t+w;
  int maxj=H>0?(nmax-1)/H:1;
  for(int j=1;j<=maxj;j++){
   bool avoid=t>j*H+g;
   int v=max(prev,growth(M,j,avoid));G.push_back(v-prev);prev=v;
   if(avoid){
    if(v+lb1(b,c)>q){reject=true;break;}
    for(int k=max(1,g);k<=min(b,c);k++)if(2LL*truncLB(b,c,k,g)>I(max(k,2*g))*(q-v)){reject=true;break;}
    if(reject)break;
   }
   if(v==q)break;
  }if(reject)continue;
  for(int j0=0;j0<=J;j0++){
   int y=t+j0,n=Y?y:y+w;bool bad=false;
   for(int k=1;k<=n;k++){
    I lower=k;for(int j=1;j<=(int)G.size();j++)lower+=I(G[j-1])*max(0,k-j*H);
    int upper=n*n;if(k<n)upper-=truncLB(n,n,n-k);
    if(lower>upper){bad=true;break;}
   }if(bad)continue;
   for(int p=F;p<m;p++){
    int l=m-p,zmax=t+h-l+lossA;
    if(zmax<t)continue;
    bool ok=true;
    for(int k=1;k<=min(y,p);k++)if(truncLB(y,p,k)>I(k)*zmax+I(p)*j0){ok=false;break;}
    if(ok)return true;
   }
  }
 }
 return false;
}
int main(int argc,char**argv){int kn=atoi(argv[1]),kd=atoi(argv[2]),limit=atoi(argv[3]),minq=argc>4?atoi(argv[4]):3;bool minimal=argc>5&&atoi(argv[5]);I profiles=0,base=0,pack=0,term=0,last=0;
 for(q=minq;q<limit;q++){if(q%4==0||gcd(q,15015)!=1)continue;divs.clear();for(int j=1;j<=q;j++)if(q%j==0)divs.push_back(j);prime=divs.size()==2;if(prime)continue;
  int lossA=1;if(!minimal)for(int j:divs)if(2*j<q)lossA=max(lossA,j/2);
  vector<int>L(q);for(int c=1;c<q;c++)L[c]=lb1(c,c);
  I loc=0;
  for(int b=kn*q/kd+1;2*b<q;b++){
   int cmin=ceildiv(I(kn)*2*b*q,I(kd)*b-I(kn)*q)+1;
   int cmax=I(kd)*b*q/(I(kn)*q+I(kd)*b)-2*b+1;
   for(int c=cmin;c<=cmax;c++){
    int s0=2*b+c-1,lo=max(s0+1,ceildiv(I(kd)*b*(b+c),I(kd)*b-I(kn)*q)),hi=min({q-1,s0+b-2,int(I(kd)*b*(c-1)/(I(kn)*q)),int(I(kd)*b*q/(I(kn)*q+I(kd)*b))});
    for(int s=lo;s<=hi;s++){
      int u=q-s,t=max(s-s0+2,ceildiv(I(kn)*q*s,I(kd)*b)),T=min(c-1,tbound(c,u,L[c]));++profiles;
      if(t>T||t>s-b-c)continue;
      int g=c-t;
      bool good=true;
      for(int k=1;k<=c;k++){if(truncLB(c,c,k,g,b,true)-k*u>c*g){good=false;break;}}
      if(!good)continue;
      if(2*t-u>g){for(int k=max(1,g);k<=min(b,c);k++)if(2LL*truncLB(b,c,k,g)>I(max(k,2*g))*(q-L[c])){good=false;break;}}
      if(!good||!weighted(b,c,g))continue;++base;
      if(!mixed_cap(b,c,s,t))continue;++pack;
      if(!terminal(b,c,s,t,lossA))continue;++term;++loc;last=q;
      printf("ROW %d %d %d %d %d %d\n",q,b,c,s,t,s-s0);
    }
   }
  }
  if(loc){printf("q=%d count=%lld\n",q,(long long)loc);fflush(stdout);}
  if(q%100<10)fprintf(stderr,"q=%d profiles=%lld base=%lld pack=%lld term=%lld last=%lld\n",q,profiles,base,pack,term,last);
 }
 printf("FINAL profiles=%lld base=%lld pack=%lld term=%lld last=%lld\n",profiles,base,pack,term,last);
}
