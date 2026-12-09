#include <algorithm>
#include <cassert>
#include <cstdint>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <vector>
#include <array>
using namespace std;
using I=int64_t;
using V=vector<int>;
struct Meta{I count=0;int H=0,K=0,b=0;};
map<int,Meta> meta;
map<int,ofstream> outs;
map<int,I> counts,shape_counts,trans_counts;
map<int,array<I,4>> filters;
int dmin,dmax;string outdir;
int clog2(I x){assert(x>0);int b=0;while(x>1){x=(x+1)/2;b++;}return b;}
I qi_bound(int h,int j){I best=0;int v=(2*(h+1))/3;for(int z:{j,j+1,h,v,v+1}){z=max(j,min(h,z));best=max(best,(I)z*z*min(h-j,h+1-z));}return best;}
bool direct(int n,int H,int S,int D,int J2,int smax,int K,I Q0){
 if(K<=1)return true;
 I w=K-1,t=min(smax,K-2),a=3LL*n*(2*S-D)+6LL*J2-2LL*(H+3)*w,b=3LL*n+2LL*(H+3),H2=(I)H*H;
 if(a<0)return false;
 I c0=a*a-36*w*Q0,c1=2*a*b-36*(w*H2-Q0),c2=b*b+36*H2;
 if(c0<0)return false;
 if(c1>=0)return true;
 I x=min(t,(-c1)/(2*c2));
 auto f=[&](I z){return c0+c1*z+c2*z*z;};
 return f(x)>=0 && (x==t||f(x+1)>=0);
}
bool old_direct(int n,int H,int S,int D,int J2,int K){
 I w=K-1,a=4LL*n*(2*S-D)+8LL*J2-w*(8+3*H);
 return a>=0 && a*a>=64LL*H*H*D*w;
}
int comp_smax(int n,const V&H,const V&J){int k=n-H.size();if(k==0)return 0;int hi=0,ji=0,a=1,b=1,s=0;for(int i=0;i<k;i++){
 while(hi<(int)H.size()&&H[hi]==a){hi++;a++;}
 while(ji<(int)J.size()&&J[ji]==b){ji++;b++;}
 assert(a<=b&&b<=n);s+=min(a,b-a);a++;b++;
 }return s;}
bool comp(int n,int m,int D,int S,int J2,int Kc){
 if(Kc<=1||3*m>=2*n)return true;
 I k=n-m;if(k<=0)return true;
 I gd=6*k*k,gn=min<I>((I)n*n*gd,gd*((I)n*n+n)+k*k-3*k*(2*n+1)*D+2LL*D*D);
 I rn,rd;if(n<=2){rn=3*n;rd=8;}else if(n<10){rn=n;rd=3;}else{rn=8*n;rd=25;}
 I w=Kc-1,a=rd*((I)n*(2*S-D)+2*J2)-2*w*(rd+rn);
 return a>=0 && (__int128)a*a*gd>=(__int128)4*rd*rd*D*w*gn;
}
int entry_bits(int n,int h,int j){if(j>h)return 0;int b=0;for(int x=1;x<2*h;x+=2)b+=clog2(x);b+=min(h-1,(j-1)*clog2(h-1==0?1:h-1));int l=min(h+j,n-h);b+=min(n+j,l*clog2(n+j));return b;}
int bound_bits(int n,const V&H,const V&J,int K,int S,int D){int m=H.size(),b=0;for(int k=2;k<=m;k++)b+=clog2(k);for(int h:H){int z=0;for(int j:J)z=max(z,entry_bits(n,h,j));b+=z;}int Draw=2*(n-1)*S+S-D;b+=min(Draw,K*clog2(Draw));return b+2;}
void handle(int D,const V&H0,const V&J0){if(D<dmin)return;int m=H0.size();if(m<2)return;shape_counts[D]++;int S0=accumulate(H0.begin(),H0.end(),0),H0max=H0.back();V H(m),J(m);
 vector<int> first(H0max+m+2,-1),mult(H0max+m+2,0),used;
 for(int i=0;i<m;i++)for(int x=J0[i];x<H0[i];x++){int key=x-i+m;if(mult[key]++==0){first[key]=x;used.push_back(key);}}
 for(int t=1;t<=5*D;t++){
  int Hmax=H0max+t,S=S0+m*t,J2=0;
  if(5*D<=S||(Hmax>=22&&3*D<=S))break;
  assert(Hmax<3*D||Hmax<22);trans_counts[D]++;
  I Q0=0;for(int i=0;i<m;i++){H[i]=H0[i]+t;J[i]=J0[i]+t;J2+=J[i]*(J[i]-1)/2;Q0+=qi_bound(H[i],J[i]);}
  int sm=0;for(int key:used)sm+=min(first[key]+t,mult[key]);
  int K= max(0,D+2*sm-2);
  int nmax=(417*(Hmax+3)+124)/125;
  for(int n=Hmax;n<nmax;n++){
   if(direct(n,Hmax,S,D,J2,sm,K,Q0)){filters[D][0]++;break;}
   if(old_direct(n,Hmax,S,D,J2,K)){filters[D][1]++;break;}
   if(3*m>=2*n){filters[D][2]++;continue;}
   int Kc=max(0,D+2*comp_smax(n,H,J)-2);
   if(comp(n,m,D,S,J2,Kc)){filters[D][3]++;continue;}
   int L=min(K,Kc);assert(L>=0);counts[D]++;
   if(outdir.empty())continue;
   auto &o=outs[n];if(!o.is_open())o.open(outdir+"/"+to_string(n)+".txt");
   o<<m<<' '<<L<<' '<<D;for(int x:H)o<<' '<<x;for(int x:J)o<<' '<<x;o<<'\n';
   Meta &v=meta[n];v.count++;v.H=max(v.H,Hmax);v.K=max(v.K,L);v.b=max(v.b,bound_bits(n,H,J,L,S,D));
  }
 }
}
void rec(int t,int height,int area,V&H,V&J){if(height==0){handle(area,H,J);return;}if(area+height*(height-1)/2>dmax)return;
 for(int z=0;z<4;z++){int dh=z==0?-1:z==3?1:0;int h=height+dh;if(area+h>dmax)continue;bool a=(z==0||z==2),b=(z==2||z==3);if(a)H.push_back(t);if(b)J.push_back(t);rec(t+1,h,area+h,H,J);if(a)H.pop_back();if(b)J.pop_back();}}
int main(int argc,char**argv){if(argc<3)return 2;dmin=stoi(argv[1]);dmax=stoi(argv[2]);if(argc>=4){outdir=argv[3];filesystem::create_directories(outdir);}assert(dmin>=17&&dmax>=dmin&&dmax<=30);V H,J{0};rec(1,1,1,H,J);I total=0;for(int D=dmin;D<=dmax;D++){cout<<"D="<<D<<" shapes="<<shape_counts[D]<<" translations="<<trans_counts[D]<<" residual="<<counts[D]<<" filters=";for(I z:filters[D])cout<<z<<',';cout<<endl;total+=counts[D];}cout<<"TOTAL "<<total<<endl;if(!outdir.empty()){ofstream o(outdir+"/meta.txt");for(auto [n,v]:meta)o<<n<<' '<<v.count<<' '<<v.H<<' '<<v.K<<' '<<v.b<<'\n';}}
