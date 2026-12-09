#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <vector>
using namespace std;
using I=long long;
int q; vector<int> divs; bool prime;
int ceildiv(int a,int b){assert(a>=0&&b>0);return (a+b-1)/b;}
int lb1(int a,int b){int m=q;for(int j:divs)m=min(m,(ceildiv(a,j)+ceildiv(b,j)-1)*j);return m;}
// Exact lower bound for T_k(A,B), inputs of sizes a,b. The general formula
// is derived using Grynkiewicz-Wang Theorem 1.8 and Prop. 2.1, alpha=0.
int truncLB(int a,int b,int k){assert(k>=1&&k<=min(a,b));if(prime)return k*min(q,a+b-k);if(k==1)return lb1(a,b);int ans=k*(a+b)-(4*k*k-2*k)/3; // ceil(-v/3)=-floor(v/3)
 for(int j:divs){if(j<=k)continue;int r=ceildiv(a-k+1,j),w=ceildiv(b-k+1,j);int d=max(0,a-r*j)+max(0,b-w*j);int rho=(r+w)*j-a-b+d;
  if(d>=k||j-rho<=k||(r+w-1)*j>q)continue;
  int val=max(k*(a+b)-k*k-(k-d)*(j-rho-k),k*(r+w-1)*j);ans=min(ans,val);
 }return max(0,ans);}
int disjointLB(int b,int c){int v=q+1;for(int j:divs){if(2*j>=q)continue;int xx=(2*ceildiv(b,j)-1)*j;for(int k:divs){if(k==q||j*k>q)continue;if(2*k==q){v=min(v,q/2+2*b-1);continue;}int yy=(ceildiv(b,k)+ceildiv(c,k)-1)*k;v=min(v,xx+yy);}}return v;}
int tbound(int c,int u,int L){int t=min(c,u);if(L>u)t=min(t,c-1);if(L>1)t=min(t,(u+c*(c-1)/(L-1))/2);return t;}
bool robust(int b,int c,int g){for(int k=max(1,g);k<=min(b,c-g);k++){int l=k+g;if(truncLB(c,c,l)+2*truncLB(b,c,k)>l*q)return false;}return true;}
int main(int argc,char**argv){int kn=atoi(argv[1]),kd=atoi(argv[2]),limit=atoi(argv[3]);I profiles=0, first=0, branches=0, pop=0, rob=0;int last=0;
 for(q=3;q<limit;q++){if(q%4==0||gcd(q,105)!=1)continue;divs.clear();for(int j=1;j<=q;j++)if(q%j==0)divs.push_back(j);prime=divs.size()==2;
  int hmin=(q%11?11:(q==11?2:1)); I num=3LL*q*hmin-11, den=44LL*hmin;
  vector<int>L(q);for(int c=1;c<q;c++)L[c]=lb1(c,c);
  for(int b=1;2*b<q;b++)for(int c=1;2*b+c-1<q;c++){profiles++;int s0=2*b+c-1,u0=q-s0,T0=min(c-1,tbound(c,u0,L[c]));if(den*b*T0<num*s0)continue;first++;
    int ds=disjointLB(b,c);
    for(int s=s0;s<q;s++){int u=q-s,T=min(c-1,tbound(c,u,L[c]));int req=(num*s+den*b-1)/(den*b);if(T<req)break;
      bool over=(req<=s-b-c), dis=(s>=ds);if(!over&&!dis)continue;branches++;
      int g=c-req;
      bool good=true;
      if(prime){int k=min(c,max(0,(2*c-u)/2));if(k>0&&truncLB(c,c,k)-k*u>c*g)good=false;}
      else{for(int k=1;k<=c;k++){if(truncLB(c,c,k)-k*u>c*g){good=false;break;}}}
      if(!good)continue;pop++;
      if(2*req-u>g){
       bool pack=true;
       for(int k=max(1,g);k<=min(b,c);k++){
          if(2LL*truncLB(b,c,k)>(I)max(k,2*g)*(q-L[c])){pack=false;break;}
       }
       if(!pack)continue;
      }
      if(!robust(b,c,g))continue;rob++;
      printf("%d %d %d %d %d %d %c%c\n",q,b,c,s,req,T,over?'O':'-',dis?'D':'-');last=q;
    }
  }
  if(q%100==1)fprintf(stderr,"q=%d profiles=%lld first=%lld branches=%lld pop=%lld robust=%lld last=%d\n",q,profiles,first,branches,pop,rob,last);
 }
 fprintf(stderr,"FINAL profiles=%lld first=%lld branches=%lld pop=%lld robust=%lld last=%d\n",profiles,first,branches,pop,rob,last);
}
