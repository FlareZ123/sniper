// Exact parallel-rank-one sieve for positioned four-generator type >= 5.
// See finite-multiplicity-agent17.md for the parameter reduction and proof.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=int64_t;
struct Par {int m,L,Z,r,A,B,x,y,p,q;}; // x=X+1,y=Y+1,K=Z-r
I delta(int L,int Z,int r,int A,int B,int x,int y,int p,int q){
 int K=Z-r;
 I D1=I(x)*q+I(y)*p+I(p)*q;
 I D2=I(x)*(B-q)+I(p-A)*(y+q-B);
 I D3=I(x-A)*q+I(y-B)*p+I(p)*q;
 return (K+1)*D1+r*D2+(L-Z-1)*D3;
}
I egcd(I a,I b,I& x,I& y){if(!b){x=1;y=0;return a;}I u,v,g=egcd(b,a%b,u,v);x=v;y=u-a/b*v;return g;}
struct Cong {int m,g,step; I inv; Cong(int a,int mod):m(mod){g=gcd(a,m);step=m/g;I x,y;egcd(a/g,step,x,y);inv=(x%step+step)%step;} int first(I b)const{if(b%g)return m;return int(((b/g)%step*inv)%step);} };
struct Stats{uint64_t params=0,triples=0,tiles=0;};
Stats check(const Par&t,const vector<int>& divs){
 auto [m,L,Z,r,A,B,x,y,p,q]=t;int K=Z-r;
 vector<array<int,3>> pts;pts.reserve(m);
 for(int z=0;z<L;z++){
  int DX=x-1-(z>Z?A:0),DY=y-1-(z>Z?B:0);
  int EX=x-1+p-(z>K?A:0),EY=y-1+q-(z>K?B:0);
  for(int i=0;i<=max(DX,EX);i++)for(int j=0;j<=max(DY,EY);j++){
   bool inD=i<=DX&&j<=DY,inE=i<=EX&&j<=EY;
   bool bad=z+r>=L ? i>=p-A&&j>=q-B : i>=p&&j>=q;
   assert(!(inD&&bad));
   if(inD||(inE&&!bad))pts.push_back({i,j,z});
  }
 }
 assert((int)pts.size()==m);
 I alpha=I(L)*p-I(r)*A,beta=I(r)*B-I(L)*q;assert(alpha>L&&beta>0);
 Cong bc(int(beta%m),m),cc(r,m);Stats s;s.params=1;
 vector<int> seen(m);int stamp=0;
 for(int a:divs){
  for(int b=bc.first(alpha*a);b<m;b+=bc.step){
   if(!b||b==a)continue;
   for(int c=cc.first(I(p)*a+I(q)*b);c<m;c+=cc.step){
    if(!c||c==a||c==b||(I(L)*c-I(A)*a-I(B)*b)%m||gcd(gcd(gcd(a,b),c),m)>1)continue;
    ++s.triples;++stamp;bool ok=true;
    for(auto pt:pts){int h=(I(pt[0])*a+I(pt[1])*b+I(pt[2])*c)%m;if(seen[h]==stamp){ok=false;break;}seen[h]=stamp;}
    if(ok){++s.tiles;cerr<<"TILING m="<<m<<" L="<<L<<" Z="<<Z<<" r="<<r<<" A="<<A<<" B="<<B<<" x="<<x<<" y="<<y<<" p="<<p<<" q="<<q<<" residues="<<a<<","<<b<<","<<c<<"\n";}
   }
  }
 }
 return s;
}
int main(int argc,char**argv){
 int N=argc>1?atoi(argv[1]):100;assert(N>=4&&N<=10000);vector<Stats> out(N+1);vector<vector<int>> divs(N+1);for(int m=4;m<=N;m++)for(int a=1;a<m;a++)if(m%a==0)divs[m].push_back(a);
 auto st=chrono::steady_clock::now();
 // The shifted parameters are all monotone: x=A+1+i, p=x+wrap*A+t, y=B+1+j.
 // B0=floor(L*q/r)+1, and B0-q is nondecreasing in q.
 for(int L=3;L<=N/4;L++)for(int r=1;r<=L-2;r++)for(int Z=r;Z<=L-2;Z++){
  int wrap=(Z+r>=L);
  for(int q=1;q<=N;q++){
   int B0=L*q/r+1;
   if(delta(L,Z,r,1,B0,2,B0+1,2+wrap,q)>N)break;
   for(int B=B0;B<=N;B++){
    if(delta(L,Z,r,1,B,2,B+1,2+wrap,q)>N)break;
    for(int A=1;A<=N;A++){
     int x0=A+1,p0=x0+wrap*A;
     if(delta(L,Z,r,A,B,x0,B+1,p0,q)>N)break;
     for(int x=x0;x<=N;x++){
      p0=x+wrap*A;
      if(delta(L,Z,r,A,B,x,B+1,p0,q)>N)break;
      for(int p=p0;p<=N;p++){
       if(delta(L,Z,r,A,B,x,B+1,p,q)>N)break;
       for(int y=B+1;y<=N;y++){
        I m=delta(L,Z,r,A,B,x,y,p,q);if(m>N)break;
        if(gcd(gcd(A,B),L)!=1)continue;
        if(x-1+y-1+Z>=m||x-1+p+y-1+q+Z-r>=m)continue;
        auto s=check({int(m),L,Z,r,A,B,x,y,p,q},divs[m]);out[m].params+=s.params;out[m].triples+=s.triples;out[m].tiles+=s.tiles;
       }
      }
     }
    }
   }
  }
 }
 Stats total;int minm=0;for(int m=4;m<=N;m++)if(out[m].params){if(!minm)minm=m;total.params+=out[m].params;total.triples+=out[m].triples;total.tiles+=out[m].tiles;}
 cout<<"N="<<N<<" params="<<total.params<<" congruence_triples="<<total.triples<<" tilings="<<total.tiles<<" min_m="<<minm<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<"\n";
 return total.tiles?2:0;
}
