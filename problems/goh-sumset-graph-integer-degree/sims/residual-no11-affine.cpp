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
int truncLB(int a,int b,int k,int mixedg=-1,int Dother=-1,bool sumcore=false){assert(k>=1&&k<=min(a,b));if(prime)return k*min(q,a+b-k);if(k==1)return lb1(a,b);int ans=k*(a+b)-(4*k*k-2*k)/3; // ceil(-v/3)=-floor(v/3)
 for(int j:divs){if(j<=k)continue;int r=ceildiv(a-k+1,j),w=ceildiv(b-k+1,j);int d=max(0,a-r*j)+max(0,b-w*j);int rho=(r+w)*j-a-b+d;
  if(d>=k||j-rho<=k||(r+w-1)*j>q)continue;
  if(Dother<0 && mixedg>=0 && k>mixedg){int m=q/j,L=m;for(int e:divs)if(m%e==0)L=min(L,(2*ceildiv(w,e)-1)*e);if(r+w>m||L+2*(r+w-1)>m)continue;}
  if(Dother>=0 && k>mixedg){
    // Inputs C,-C have identical support modulo the exact popular stabilizer.
    assert(a==b && r==w); int m=q/j;
    int cap=mixedg+(j-k-1)/2; bool feasible=false;
    for(int p=max(1,ceildiv(Dother,j));p<=m-w;p++){
      int E=m;for(int e:divs)if(m%e==0)E=min(E,(ceildiv(w,e)+ceildiv(p,e)-1)*e);
      if(2*w-1+E>m)continue;
      int heavy=(cap>=j || Dother<=p*cap)?0:ceildiv(Dother-p*cap,j-cap);
      if(heavy>p)continue;
      int F=0;if(heavy>0){F=m;for(int e:divs)if(m%e==0)F=min(F,(ceildiv(w,e)+ceildiv(heavy,e)-1)*e);}
      if(sumcore){
        int A=m;if(heavy>0){for(int e:divs)if(m%e==0)A=min(A,(ceildiv(w+p,e)+ceildiv(heavy,e)-1)*e);}else A=0;
        if(2*w-1+max(E,A)<=m){feasible=true;break;}
      }else if(2*w-1+E+F<=m){feasible=true;break;}
    }
    if(!feasible)continue;
  }
  int val=max(k*(a+b)-k*k-(k-d)*(j-rho-k),k*(r+w-1)*j);ans=min(ans,val);
 }return max(0,ans);}
int disjointLB(int b,int c){int v=q+1;for(int j:divs){if(2*j>=q)continue;int xx=(2*ceildiv(b,j)-1)*j;for(int k:divs){if(k==q||j*k>q)continue;if(2*k==q){v=min(v,q/2+2*b-1);continue;}int yy=(ceildiv(b,k)+ceildiv(c,k)-1)*k;v=min(v,xx+yy);}}return v;}
int tbound(int c,int u,int L){int t=min(c,u);if(L>u)t=min(t,c-1);if(L>1)t=min(t,(u+c*(c-1)/(L-1))/2);return t;}
bool robust(int b,int c,int g){for(int k=max(1,g);k<=min(b,c-g);k++){int l=k+g;if(truncLB(c,c,l,g,b)+2*truncLB(b,c,k,g)>l*q)return false;}return true;}
bool weighted(int b,int c,int g){
 // For every l>g and k>=max(1,g,ceil(2g(l-g)/l)), the weighted packing is valid.
 // It is enough to test the least such k: T_k/k is nonincreasing (true truncated averages),
 // although the lower bound may not be monotone. Test a few nearby k as well.
 for(int l=g+1;l<=c;l++){
   int k0=max({1,g,ceildiv(2*g*(l-g),l)});
   for(int k=k0;k<=min({b,c,k0+2});k++){
     if((I)k*truncLB(c,c,l,g,b)+2LL*(l-g)*truncLB(b,c,k,g)>(I)k*l*q)return false;
   }
 }
 return true;
}
int main(int argc,char**argv){int kn=atoi(argv[1]),kd=atoi(argv[2]),limit=atoi(argv[3]);I profiles=0, first=0, branches=0, pop=0, rob=0;int last=0;
 for(q=3;q<limit;q++){if(q%4==0||gcd(q,1155)!=1)continue;divs.clear();for(int j=1;j<=q;j++)if(q%j==0)divs.push_back(j);prime=divs.size()==2;
  vector<int>L(q);for(int c=1;c<q;c++)L[c]=lb1(c,c);
  for(int b=1;2*b<q;b++)for(int c=1;2*b+c-1<q;c++){profiles++;int s0=2*b+c-1,u0=q-s0,T0=min(c-1,tbound(c,u0,L[c]));int hmin=q%13?13:(q==13?2:1); if(91LL*hmin*b*T0<(6LL*hmin*q-26)*s0)continue;first++;
    int ds=disjointLB(b,c);
    for(int s=s0;s<q;s++){int u=q-s,T=min(c-1,tbound(c,u,L[c]));int req=((6LL*hmin*q-26)*s+91LL*hmin*b-1)/(91LL*hmin*b);if(T<req)break;
      bool over=(req<=s-b-c), dis=(s>=ds);if(!over&&!dis)continue;branches++;
      int g=c-req;
      bool good=true;
      if(prime){int k=min(c,max(0,(2*c-u)/2));if(k>0&&truncLB(c,c,k,g,b,true)-k*u>c*g)good=false;}
      else{for(int k=1;k<=c;k++){if(truncLB(c,c,k,g,b,true)-k*u>c*g){good=false;break;}}}
      if(!good)continue;pop++;
      if(2*req-u>g){
       bool pack=true;
       for(int k=max(1,g);k<=min(b,c);k++){
          if(2LL*truncLB(b,c,k,g)>(I)max(k,2*g)*(q-L[c])){pack=false;break;}
       }
       if(!pack)continue;
      }
      if(!robust(b,c,g)||!weighted(b,c,g))continue;rob++;
      printf("%d %d %d %d %d %d %c%c\n",q,b,c,s,req,T,over?'O':'-',dis?'D':'-');last=q;
    }
  }
  if(q%100==1)fprintf(stderr,"q=%d profiles=%lld first=%lld branches=%lld pop=%lld robust=%lld last=%d\n",q,profiles,first,branches,pop,rob,last);
 }
 fprintf(stderr,"FINAL profiles=%lld first=%lld branches=%lld pop=%lld robust=%lld last=%d\n",profiles,first,branches,pop,rob,last);
}
