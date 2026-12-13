// A67: half-fibre excess and missing-fibre bootstrap for rank-one BGGH.
// C++17, exact integer arithmetic. Input: m M u N1 N2 ... per line.
#include <algorithm>
#include <cassert>
#include <climits>
#include <iostream>
#include <map>
#include <sstream>
#include <string>
#include <vector>
using namespace std;
using ll=long long;
int F(int n){return 1+(n+1)*(n+1)/4;}
int Z(int c,int C){assert(c>=0&&C>0);int v=c/C,r=c%C;return max(c+1,1+(C-r)*(F(v)-1)+r*(F(v+1)-1));}
struct Div{int h,q,B,star;vector<int>a,divs,mults,ex;};
struct Row{
 bool ternary=false;
 int m,M,u,N,p,e,d,alpha,rounds=0,initialB=0;vector<Div>D;vector<int>idx;vector<int>gapH;
 Row(int m_,int M_,int u_,int N_):m(m_),M(M_),u(u_),N(N_),p((m-u)/2),e(m+u+1),d(M-N),alpha(N-F(m-1)),idx(M+1,-1){
  assert(m>=3&&M%2==0&&u>0&&u<=m&&(m-u)%2==0&&F(m-1)<N&&N<F(m)&&M/2<=N&&N<M);
  for(int h=2;h<M;++h)if(M%h==0){Div H{h,M/h,-m,-m,{},{},{},{}};for(int a=0;a<m&&a<=(h%2?h-1:h/2-1)&&F(a)<h&&H.q*F(a)<=N;++a)H.a.push_back(a);idx[h]=D.size();D.push_back(H);}
  for(int i=0;i<int(D.size());++i)for(int j=0;j<int(D.size());++j)if(D[i].h%D[j].h==0){D[i].divs.push_back(j);D[j].mults.push_back(i);}
 }
 int b(int h)const{return h==M?m:D.at(idx.at(h)).B;}
 void cache(){for(auto&H:D){H.star=m;for(int j:H.divs)H.star=min(H.star,D[j].B);H.ex.resize(H.a.size());int C=H.h%2?H.h-1:H.h/2;int E=m;for(int a:H.a){int k=C-F(a)+1;if(H.h==2)E=0;if(ternary&&H.h==3&&a>=1)E=0;if(k<=0){if(a<=H.star)E=-1;}else if(a+2*k<=H.star)E=min(E,k-1);H.ex[a]=E;}}}
 int growth(int c,const Div&H,int a)const{
  int h=H.h,C=h%2?h:h/2;if(h%2&&H.B>=2)C=min(C,h-F(a));assert(C>0);int ans=Z(c,C);
  for(int j:H.divs){auto&J=D[j];int E=J.ex[J.h==h?a:0];if(E<0)return INT_MAX/4;if(E<m){int t=min(E,c);ans=max(ans,Z(c-t,h/J.h)+t);}}
  if(h%2&&H.B>=4){int v=Z(c,min(C,h/2));for(int n=h/2+1;n<=C;++n){int t=min(c,2*n-h);v=min(v,Z(c-t,h-n)+t);}ans=max(ans,v);}
  return ans;
 }
 void bootstrap(){
  for(rounds=0;rounds<=m*int(D.size())+2;++rounds){cache();vector<int>local;
   for(auto&H:D){int h=H.h,q=H.q,B=m;for(int a:H.a){if(H.ex[a]<0)continue;if(h%2==0&&a<=b(2)&&F(a)>h/2)continue;int L=h%2?F(a):max(F(a),h/2);if(q*L>N)continue;int zm=min(q-1,(N-q*L)/(h-L));if(h%2)zm=min(zm,(2*N-M)/min(2*F(a),h));if(zm<1||growth(0,H,a)>zm)continue;
    int lo=0,hi=m;while(lo<hi){int mid=(lo+hi+1)/2;if(growth(mid,H,a)<=zm)lo=mid;else hi=mid-1;}B=min(B,m-a-lo-1);
   }local.push_back(B);}
   bool changed=false;for(auto&H:D){int v=m;for(int j:H.mults)v=min(v,local[j]);if(v>H.B){H.B=v;changed=true;}}
   if(rounds==0){initialB=b(2);}if(!changed){
    if(!ternary&&M%3==0&&b(2)>=3){bool ok=true;for(auto&H:D)if(H.h>3&&H.h%3==0&&H.B<2)ok=false;
     for(int d=1;2*d<=m-1;++d)if(3*(2*F(d)+F(m-1-2*d)-5)<F(m))ok=false;
     if(ok){ternary=true;continue;}
    }cache();return;}
  }assert(false);
 }
 int capacity(){ // smallest possible projected signed-envelope cardinality, each divisor
  gapH.assign(D.size(),M);int gap=M;
  for(int i=0;i<int(D.size());++i){auto&H=D[i];int h=H.h,q=H.q,best=q+1;
   for(int a:H.a){if(H.ex[a]<0||(h%2==0&&a<=b(2)&&F(a)>h/2))continue;int Ecap=H.ex[a];if(m-a>q-1+Ecap)continue;
    for(int p0=max(0,(a-u+1)/2);p0<=min(p,a/2);++p0){int u0=a-2*p0;if(u0>u)continue;int o=2*(p0+u0)+1;if(h%2?o>h:o>h/2+1)continue;
     int maxps=q%2?0:min(p-p0,h/2),maxus=q%2?0:min(u-u0,h);
     for(int ps=0;ps<=maxps;++ps)for(int us=0;us<=maxus;++us){int a1=2*ps+us,w=2*(ps+us),eps=a1>0;if(h%2==0){if(a1>h/2||w>h/2+1)continue;}else if(eps&&o+w>h)continue;
      int P=p-p0-ps,U=u-u0-us,kmax=min(P+U,(q-1)/2),kmin=P+U?1:0;
      for(int k=kmin;k<=kmax;++k){int C=1+eps+2*k;if(C>=best)break;if(C==1||(C==2&&q>2))continue;
       int E=P+U-min(k,P+U)+P-min(k,P)+max(0,a1-1);if(E>Ecap)continue;
       if(h%2==0){if(2*(P+U)>k*h||e>C*h/2+1)continue;}
       else{if(P+U>k*h)continue;if(H.B>=2&&P+U>k*(h-F(a)))continue;if(H.B>=4&&k>=2&&P+U>k*(h/2)+1)continue;}
       best=C;break;
      }
     }
    }
   }
   if(best>q){return -h;}if(best<q){gapH[i]=(best-1)*h;gap=min(gap,gapH[i]);}
  }return gap;
 }
 int boundary(int gap){
  int prev=0,t0=0;ll W=0,total=0;vector<int>rad{0};bool vosper=gap>e+1&&e<=M/2;
  for(int j=1;j<=M;++j){int k=e-1;if(j>1){k=min(M-1,j*(e-1));for(int i=0;i<int(D.size());++i)if(gapH[i]<M)k=min(k,j*gapH[i]+D[i].h-1);k=max(k,prev);if(vosper){int v=j*(e+1)-3;if(j*alpha<d)++v;k=max(k,min(M-2,v));}if(prev>=M-2)k=M-1;}
   k=min(M-1,k);rad.push_back(k+1);for(int i=1;i<=j;++i)if((i+j)*alpha<d&&rad[i]+rad[j]>M)return 2;
   int t=min(k,2*d-1);W+=1LL*j*(t-t0);t0=t;if(1LL*d*(t-d+1)>1LL*alpha*W)return 3;total+=1LL*(k-prev)*min(d,j*alpha);prev=k;if(k==M-1)return total<1LL*d*N?3:0;
  }assert(false);return 3;
 }
};
int main(int argc,char**argv){int lo=argc>1?stoi(argv[1]):3,hi=argc>2?stoi(argv[2]):1000;string line;ll rows=0,ns=0,outrows=0,outns=0;map<int,ll>stats,bhist;int maxround=0;while(getline(cin,line)){if(line.empty()||line[0]=='#')continue;istringstream in(line);int m,M,u,N;if(!(in>>m>>M>>u))return 2;if(m<lo||m>hi||M%3)continue;++rows;vector<int>out;while(in>>N){++ns;Row r(m,M,u,N);r.bootstrap();maxround=max(maxround,r.rounds);++bhist[r.b(3)];int g=r.capacity(),code=g<0?1:r.boundary(g);++stats[code];if(!code)out.push_back(N);}
 if(!out.empty()){++outrows;outns+=out.size();cout<<m<<'\t'<<M<<'\t'<<u;for(int n:out)cout<<'\t'<<n;cout<<'\n';}
 }
 cerr<<"rows="<<rows<<" N="<<ns<<" survivors="<<outrows<<"/"<<outns<<" rounds="<<maxround;for(auto [k,v]:stats)cerr<<" gate"<<k<<"="<<v;for(auto [k,v]:bhist)cerr<<" deltaB"<<k<<"="<<v;cerr<<'\n';
 return 0;
}
