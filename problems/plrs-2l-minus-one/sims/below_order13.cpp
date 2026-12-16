// A13: all-excess fixed-order enumeration of possible delayed PLRS failures.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <limits>
using I=int64_t; using W=__int128_t; using U=uint64_t;
struct Stats {U nodes=0, leaves=0, eligible=0, intervals=0, terminals=0, complete=0, delayed=0, crit=0, critcomplete=0, critdelayed=0, unresolved=0;};
I C3(I n){return n*(n-1)*(n-2)/6;}
struct Search{
 int m,L,shard,shards; bool crit; I c[32]{},b[32]{},r[32]{},seq[1000000]{}; W X[64]{},Y[64]{}; Stats st;
 Search(int m_,int s,int ns,bool crit_):m(m_),L(m+1),shard(s),shards(ns),crit(crit_){c[1]=1;r[0]=r[1]=1;}
 bool clip(W X,W Y,I&lo,I&hi){if(Y==0)return X>=0;if(Y<0){if(X<0)return false;W q=X/(-Y);if(q<lo)return false;if(q<hi)hi=I(q);}else if(X<0){W q=(-X+Y-1)/Y;if(q>hi)return false;if(q>lo)lo=I(q);}return lo<=hi;}
 void report(const char* type,I e,I N,int n){std::cout<<type<<" L="<<L<<" e="<<e<<" N="<<N<<" F="<<n+1<<" c=";for(int j=1;j<=m;++j)std::cout<<c[j]<<",";std::cout<<N<<std::endl;}
 bool rootTwo(I e,I E,I bmax){
   I N=2*r[m],t=r[m]-1;
   if(t>std::min<I>(1+2*((e+4)/2),std::max<I>((3*e-8)/2,1+2*((e+3)/2))))return false;
   if(bmax*r[m]>E)return false;
   I a=0;
   for(int n=0;n<=2*m;++n){if(n<=m)a+=r[n]-1;W x=a;for(int i=1;i<=std::min(n,m);++i)x-=W(r[i])*seq[n-i];if(x<0)return false;seq[n]=I(x);}
   ++st.crit;
   // Equality of two length-m states after forcing becomes constant
   // certifies a nonnegative periodic tail. Floyd comparison with stored states.
   for(int n=2*m+1;n<1000000;++n){W x=E;for(int i=1;i<=m;++i)x-=W(r[i])*seq[n-i];if(x<0){++st.critdelayed;report("CRITDELAYED",e,N,n);return true;}seq[n]=I(x);int q=(n-m)/2+m;bool same=true;for(int i=0;i<m;++i)if(seq[n-i]!=seq[q-i]){same=false;break;}if(same){++st.critcomplete;return true;}}
   ++st.unresolved;report("UNRESOLVED",e,N,999999);return true;
 }
 void finish(I total,I Tm,I bmax,I E,int ell){
   ++st.leaves; I e=total-m;
   if(crit && e>=11)rootTwo(e,E,bmax);
   if(e<=25||ell==0)return; // published exact all-order exclusion e<=25
   ++st.eligible;
   I lo=1,hi=std::min(2*r[m]-1,bmax*total-e+2),a=ell+1;
   if(bmax>a){W q=W(a)*(e-2)-1;if(q<0)return;hi=std::min<I>(hi,I(q/(bmax-a)));}
   if(lo>hi)return;
   W BL=2-e;for(int i=1;i<=m;++i)BL+=W(c[i])*b[L-i];
   if(!clip(BL,-1,lo,hi)||!clip(W(ell)*(e-2)-1-BL,ell+1,lo,hi))return;
   I Rsum=E+m+1;
   auto residual=[&](I N){return W(2*r[m]-N)*(Tm-1)<=W(std::max<I>(b[m],I(ell)*(N+e-2)))*Rsum;};
   if(!residual(hi))return;
   I h=hi;while(lo<h){I mid=lo+(h-lo)/2;if(residual(mid))h=mid;else lo=mid+1;}
   for(int i=0;i<=m;++i){X[i]=b[i];Y[i]=0;}
   for(int n=L;n<=2*m;++n){X[n]=2-e;Y[n]=b[n-L]-1;for(int i=1;i<=m;++i){X[n]+=W(c[i])*X[n-i];Y[n]+=W(c[i])*Y[n-i];}
      if(!clip(X[n],Y[n],lo,hi)||!clip(W(ell)*(e-2)-1-X[n],ell-Y[n],lo,hi))return;
   }
   ++st.intervals;
   for(int i=0;i<=m;++i)seq[i]=b[i];
   for(I N=lo;N<=hi;++N){I s=N+e-2;++st.terminals;
      for(int n=L;n<=2*m;++n){W x=X[n]+W(N)*Y[n];if(x<0||x>=W(ell)*s)throw std::runtime_error("clip");seq[n]=I(x);}
      for(int n=2*m+1;;++n){W x=W(N)*seq[n-L]-s;for(int i=1;i<=m;++i)x+=W(c[i])*seq[n-i];
        if(x<0){++st.delayed;report("DELAYED",e,N,n);break;}
        if(x>=W(ell)*s){++st.complete;break;}
        if(n>=8*L||x>std::numeric_limits<I>::max())throw std::runtime_error("tail exceeded A45 universal horizon");seq[n]=I(x);
      }
   }
 }
 void dfs(int j,I total,I Tj,I mass,I bmax,I E,int ell,U hash){
   ++st.nodes;if(j>m){finish(total,(Tj+b[m])/2,bmax,E,ell);return;}
   if(j==6 && hash%shards!=(U)shard)return;
   // c_j=A-b_j, r_j=2*r_(j-1)-c_j>=1; cumulative mass bound.
   I A=j-total;for(int i=1;i<j;++i)A+=c[i]*b[j-i];
   I blo=std::max<I>(0,A-(2*r[j-1]-1)),bhi=std::min({A,I(m+j)-mass,Tj-1});
   for(I x=blo;x<=bhi;++x){b[j]=x;c[j]=A-x;r[j]=2*r[j-1]-c[j];
     int ne=ell;if(!ell&&c[j]>0){ne=j;if(j>=4&&C3(j)>=m+4)continue;}
     U nhash=j<6?hash*31+U(c[j])+1:hash;
     // Once enough leading lags are absent, cube-root certificate is forced.
     if(!ne&&j>=3&&C3(j+1)>=m+4)continue;
     dfs(j+1,total+c[j],2*Tj-x,mass+x,std::max(bmax,x),E+r[j]-1,ne,nhash);
   }
 }
};
int main(int argc,char**argv){int m=argc>1?std::stoi(argv[1]):12, sh=argc>2?std::stoi(argv[2]):0,ns=argc>3?std::stoi(argv[3]):1;bool crit=argc>4&&std::stoi(argv[4]);if(m<6||m>25||sh<0||sh>=ns)throw std::runtime_error("range");Search* s=new Search(m,sh,ns,crit);s->dfs(2,1,4,0,0,0,0,0);auto a=s->st;std::cout<<"SUMMARY m="<<m<<" shard="<<sh<<"/"<<ns<<" nodes="<<a.nodes<<" leaves="<<a.leaves<<" eligible="<<a.eligible<<" intervals="<<a.intervals<<" terminals="<<a.terminals<<" complete="<<a.complete<<" delayed="<<a.delayed<<" crit="<<a.crit<<" critcomplete="<<a.critcomplete<<" critdelayed="<<a.critdelayed<<" unresolved="<<a.unresolved<<std::endl;delete s;return a.unresolved?1:0;}
