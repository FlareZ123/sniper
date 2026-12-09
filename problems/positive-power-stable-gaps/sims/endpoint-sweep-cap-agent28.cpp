#include <boost/multiprecision/cpp_int.hpp>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <string>
#include <tuple>
#include <vector>
using namespace std;using I=__int128_t;using W=boost::multiprecision::int512_t;
const I INF=I(1)<<120,NEG=-INF;
W pw(W a,int k){W r=1;while(k--)r*=a;return r;}
I narrow(W x){assert(x>-INF&&x<INF);return (I)x;}
string str(W x){if(!x)return "0";bool n=x<0;if(n)x=-x;string s;while(x){s+=char('0'+(int)(x%10));x/=10;}if(n)s+='-';reverse(s.begin(),s.end());return s;}
I mod(W x,I m){I v=(I)(x%m);return v<0?v+m:v;}
W floordiv(W x,I m){W q=x/m;return x%m<0?q-1:q;}
W ceildiv(W x,W m){assert(x>=0&&m>0);return x/m+(x%m!=0);}
I invmod(I a,I m){I r=m,s=a%m;W x=0,y=1;while(s){I q=r/s;tie(r,s)=pair{s,r-q*s};tie(x,y)=pair{y,x-q*y};}assert(r==1);return mod(x,m);}
struct Score{I v=NEG,cnt=0,arg=-1,arg2=-1;};
Score join(Score a,Score b){if(a.v!=b.v)return a.v>b.v?a:b;if(!a.cnt)return b;if(!b.cnt)return a;return {a.v,a.cnt+b.cnt,a.arg,a.arg2>=0?a.arg2:b.arg};}
struct Node{I mx=INF,sec=NEG,end=0;Score other;};
struct Beats{
 vector<I> xs;vector<Node> t;int n;
 Beats(vector<I> x):xs(move(x)),t(4*(xs.size()-1)),n(xs.size()-1){reset(1,0,n);}
 Score score(int p){auto &a=t[p];return join(a.other,a.mx==INF?Score{}:Score{a.mx+a.end,1,a.end,-1});}
 void reset(int p,int l,int r){t[p]={INF,NEG,xs[r]-1,{}};if(r-l>1){int m=(l+r)/2;reset(2*p,l,m);reset(2*p+1,m,r);}}
 void cap(int p,I c){auto &a=t[p];if(c>=a.mx)return;assert(c>a.sec);a.mx=c;}
 void push(int p){cap(2*p,t[p].mx);cap(2*p+1,t[p].mx);}
 void pull(int p){auto &a=t[p],&b=t[2*p],&c=t[2*p+1];a.mx=max(b.mx,c.mx);a.sec=NEG;a.end=-1;a.other={};for(int u:{2*p,2*p+1}){auto &v=t[u];if(v.mx==a.mx){a.sec=max(a.sec,v.sec);a.end=max(a.end,v.end);a.other=join(a.other,v.other);}else{a.sec=max(a.sec,v.mx);a.other=join(a.other,score(u));}}}
 void update(int p,int l,int r,int x,int y,I c){if(y<=l||r<=x||c>=t[p].mx)return;if(x<=l&&r<=y&&c>t[p].sec){cap(p,c);return;}assert(r-l>1);push(p);int m=(l+r)/2;update(2*p,l,m,x,y,c);update(2*p+1,m,r,x,y,c);pull(p);}
};
struct Event{I q,lo,hi,c,v0,v1;int l=0,r=0;};
struct Result{I best=NEG,cnt=0;W arg=-1,arg2=-1;void add(Score z,I i,I q,I y0,W a,W b,W c,I m){if(!z.cnt)return;I val=z.v+i+q+y0;W u=y0*c+i*b+a*((W)m*q+z.arg);W u2=z.arg2<0?-1:y0*c+i*b+a*((W)m*q+z.arg2);if(val>best){best=val;cnt=z.cnt;arg=u;arg2=u2;}else if(val==best){if(arg2<0)arg2=u;cnt+=z.cnt;}}};
void solve(int k,I D,int config,I capY){
 W Q=pw(2,k),B=pw(3,k),a=(Q-1)/D,b=(B-1)/D,c=(pw(5,k)-1)/D,p6=(pw(6,k)-1)/D;I m=narrow(Q+1),aa=narrow(a);assert(a*D==Q-1&&b*D==B-1&&c*D==pw(5,k)-1&&p6==b+a*B);
 I d=gcd(aa,mod(b,aa));assert(gcd(d,mod(c,d))==1);I ap=aa/d;W bp=b/d;assert(ap>=2);
 I tau=mod((W)mod(c,ap)*invmod(mod(bp,ap),ap),ap);
 W wmax=(d-1)*c+(ap-1)*b,T0=config==0?W(0):ceildiv(B,(W)m*config)*m;
 W shift=config==1?p6:c;
 W T=ceildiv(T0+ceildiv(wmax+shift,a)+1,m)*m-1,N0=(ap-1)*b+a*T,N=wmax+a*T;
 W seedL=wmax+a*T0,seedR=a*T;assert(seedR-seedL+1>=shift);
 I qmax=narrow(T/m),qstart=narrow(T0/m),Y=narrow(N0/(d*c)),J=1,Z=narrow(N0/(a*B));
 assert(Z<ap);
 I fullY=Y;if(capY>=0)Y=min(Y,capY);
 while((J*bp)/m+mod(J*bp,m)>(W)J*ap){++J;if(J>100000){J=narrow(ceildiv((W)2*m,ap));break;}}
 assert((J*bp)/m+mod(J*bp,m)<=(W)J*ap);
 assert((W)J*ap<INF);
 // An optimum exists with <J*ap copies of b (not counting copies of p6).
 // Families have y=y0+d*j_y, t_B=i+off, z copies of p6.
 vector<Event> ev;vector<I> cuts={0,ap},vs={0,m};
 for(I y=0;y<=Y;y++){
  I res=mod((W)y*tau,ap);
  for(I j=0;j<=J+1;j++){
   I off=narrow((W)j*ap-res); W H=(d*(W)y*c+off*b)/a;assert(H*a==d*(W)y*c+off*b);if(H>T)break;
   for(I z=0;z<=Z;z++){
    I lo=max<I>(0,z-off),hi=min<I>(ap-1,J*ap+z-1-off);if(lo>hi)continue;
    W h=H+z*B;if(h>T)continue;
    I q=narrow(floordiv(h,m)),v=mod(h,m),C=narrow((W)d*y+off-q-v);
    cuts.push_back(lo);cuts.push_back(hi+1);vs.push_back(v);
    ev.push_back({q,lo,hi,C,v,m});if(v&&q<qmax)ev.push_back({q+1,lo,hi,C+m-1,0,v});
   }
  }
 }
 sort(cuts.begin(),cuts.end());cuts.erase(unique(cuts.begin(),cuts.end()),cuts.end());sort(vs.begin(),vs.end());vs.erase(unique(vs.begin(),vs.end()),vs.end());
 for(auto &e:ev){e.l=lower_bound(vs.begin(),vs.end(),e.v0)-vs.begin();e.r=lower_bound(vs.begin(),vs.end(),e.v1)-vs.begin();assert(e.l<e.r);}
 sort(ev.begin(),ev.end(),[](auto &a,auto &b){return tie(a.q,a.c,a.l,a.r)<tie(b.q,b.c,b.l,b.r);});
 assert(!ev.empty());
 Beats seg(vs);Result all,seed;
 // Only the final i of each activation interval can maximize i+F_i(t).
 for(size_t p=1;p<cuts.size();p++){
  I i=cuts[p]-1;seg.reset(1,0,seg.n);I q=ev.front().q;size_t pos=0;
  while(pos<ev.size()){
   while(pos<ev.size()&&ev[pos].q==q){auto &e=ev[pos++];if(e.lo<=i&&i<=e.hi)seg.update(1,0,seg.n,e.l,e.r,e.c);}
   I end=pos<ev.size()?min(qmax,ev[pos].q-1):qmax;assert(end>=q);
   Score z=seg.score(1);all.add(z,i,end,d-1,a,b,c,m);if(end>=qstart){assert(seg.t[1].mx!=INF);seed.add(z,i,end,d-1,a,b,c,m);}if(end==qmax)break;q=ev[pos].q;
  }
 }
 cout<<"k="<<k<<" D="<<str(D)<<" config="<<config<<" d="<<str(d)<<" J="<<str(J)<<" Y="<<str(Y)<<" fullY="<<str(fullY)<<" Z="<<str(Z)<<" cuts="<<cuts.size()<<" events="<<ev.size()<<" N="<<str(N)<<" max="<<str(all.best)<<" count="<<str(all.cnt)<<" arg="<<str(all.arg)<<" arg2="<<str(all.arg2)<<" L="<<str(seedL)<<" R="<<str(seedR)<<" seed="<<str(seed.best)<<"\n";
}
int main(int argc,char**argv){assert(argc>=3);int k=atoi(argv[1]);I D=0;for(char*p=argv[2];*p;++p){assert(*p>='0'&&*p<='9');D=D*10+(*p-'0');}assert(k>=6&&k<=115&&D>=1);int config=argc>3?atoi(argv[3]):2;assert(config>=0);I cap=argc>4?atoll(argv[4]):-1;solve(k,D,config,cap);}
