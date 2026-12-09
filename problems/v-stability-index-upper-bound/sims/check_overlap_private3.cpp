// Exact normalized four-row overlap-degree-one residual census.
// Each run exhausts all P,Q=4,g in the supplied finite box, all cyclic phases,
// all compatible columns, all corner rectangles, and all aligned residuals.
// Not a proof for unbounded P,g. Uses only integer arithmetic.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using A=array<int,4>; using H=array<int,2>; using ll=long long;
struct Stats {ll families=0,rectangles=0,overlap=0,residues=0,envelopes=0,socles=0,common=0,failed=0,high=0,privateRepair=0;};
int mod(int x,int d){x%=d;return x<0?x+d:x;}
int sum(A a){return accumulate(a.begin(),a.end(),0);}
A cap(H h,A u,A v,A r,int d){A c;for(int i=0;i<4;i++)c[i]=(h[0]*u[i]+h[1]*v[i]-r[i]+d-1)/d;return c;}
int gain(H h,A c){return h[0]+h[1]-sum(c);}
bool le(A a,A b){for(int i=0;i<4;i++)if(a[i]>b[i])return false;return true;}
void print(A a){for(int z:a)cerr<<z<<",";cerr<<" ";}
struct Rect {int a,b,a0,b0;};
vector<Rect> rectangles(int g,int P,int Q,int l){
 vector<Rect> out;
 if(P>Q){out.push_back({g-1,1,g-1-l,0});return out;}
 if(l==1){for(int a=1;a<g;a++)out.push_back({a,g-a,a-1,g-a-1});return out;}
 if(l==g-1){for(int a=1;a<g;a++)out.push_back({a,g-a,0,0});return out;}
 int inv=1;while(l*inv%g!=1)inv++;
 out.push_back({g-1,1,g-1-l,0});out.push_back({1,g-1,0,g-1-inv});return out;
}
array<int,2> bounds(int g,int d,int y,int z,int a,int b){
 array<int,2> out={d,d};
 for(int i=0;i<=a;i++)for(int j=0;j<=b;j++)if(i+j){
   int w=mod(i*y+j*z,g); assert(w>0);
   out[0]=min(out[0],(g-w)*(d/g));out[1]=min(out[1],w*(d/g));
 }
 return out;
}
bool check(int g,int P,int Q,int l,int d,A u,A v,Rect rec,const vector<H>& hs,Stats& st){
 auto [a,b,a0,b0]=rec;int X=P*(a-a0),Y=Q*(b-b0);st.rectangles++;
 int overlap=0;for(int i=0;i<4;i++)overlap+=min(X*u[i],Y*v[i]);if(overlap!=d)return true;
 st.overlap++;
 H W={P*a+P-2,Q*b0+Q-1},L={P*a0+P-1,Q*b+Q-2},M={L[0],W[1]};
 int yu=mod(P*u[2],d)/(d/g),yv=mod(Q*v[2],d)/(d/g);
 auto bw=bounds(g,d,yu,yv,a,b0),bl=bounds(g,d,yu,yv,a0,b);
 int R=g*P+Q-2,K=R+Q-3;
 A rho={d-1,d-1-v[1],0,0};
 array<vector<int>,2> opts;
 for(int i=2;i<4;i++){
   int lo=max(0,u[i]-v[i]),hi=min(bw[i-2],bl[i-2]+u[i]-v[i]);
   int e=gcd(d,gcd(u[i],v[i]));
   for(int r=((lo+1+e-1)/e)*e-1;r<hi;r+=e)opts[i-2].push_back(r);
 }
 for(int x:opts[0])for(int y:opts[1]){
  rho[2]=x;rho[3]=y;st.residues++;
  A r;for(int i=0;i<4;i++)r[i]=mod(rho[i]+W[0]*u[i]+W[1]*v[i],d);
  A cW=cap(W,u,v,r,d),cL=cap(L,u,v,r,d),cM=cap(M,u,v,r,d),q;
  int gam=gain(W,cW);if(gam<0||gain(L,cL)!=gam||gain(M,cM)!=gam)continue;
  A BW=cW,BL=cL;BW[0]--;BL[1]--;bool good=true;
  for(int i=0;i<4;i++){q[i]=max(BW[i],BL[i]);if(cM[i]!=min(BW[i],BL[i]))good=false;}
  if(!good||sum(q)+gam+1!=K)continue;
  auto cWp=cap({L[0]-1,L[1]+1},u,v,r,d),cWpp=cap({L[0]-1,L[1]-1},u,v,r,d);
  auto cLp=cap({W[0]+1,W[1]-1},u,v,r,d),cLpp=cap({W[0]-1,W[1]-1},u,v,r,d);
  A cl=cL,cw=cW;cl[1]--;cw[0]--;
  if(cWp!=cL||cWpp!=cl||cLp!=cW||cLpp!=cw)continue;
  st.envelopes++;
  array<A,4> best;for(auto& x:best)x.fill(1000000000);
  bool bad=false;int maxgain=-1;
  for(H h:hs){
   A c=cap(h,u,v,r,d);int G=gain(h,c);
   if(le(c,q)){maxgain=max(maxgain,G);if(G>gam){bad=true;break;}}
   if(G!=gam)continue;
   for(int i=0;i<4;i++){
    if(mod(h[0]*u[i]+h[1]*v[i]-r[i]-1,d))continue;
    A B=c;B[i]--;if(!le(B,q))continue;
    for(int j=0;j<4;j++)best[i][j]=min(best[i][j],B[j]);
   }
  }
  if(bad||maxgain!=gam)continue;
  if(any_of(best.begin(),best.end(),[](A x){return x[0]==1000000000;}))continue;
  st.socles++;
  bool common=false,cp=false;
  for(int j=0;j<4;j++)if(q[j]>0&&all_of(best.begin(),best.end(),[&](A x){return x[j]<q[j];})){common=true;if(j==1)cp=true;}
  if(common){st.common++;if(g>=2*Q&&(P>Q||l!=g-1||a==1||b==1)){st.high++;if(cp)st.privateRepair++;}continue;}
  st.failed++;cerr<<"RESIDUAL "<<"g="<<g<<" P="<<P<<" Q="<<Q<<" l="<<l<<" a="<<a<<" b="<<b<<" d="<<d<<"\n";print(u);print(v);print(r);print(q);cerr<<"\n";return false;
 }
 return true;
}
int main(int argc,char**argv){
 int gmax=argc>1?atoi(argv[1]):10,pmax=argc>2?atoi(argv[2]):10,Q=argc>3?atoi(argv[3]):4,gmin=argc>4?atoi(argv[4]):2,pmin=argc>5?atoi(argv[5]):Q;Stats total;
 for(int g=gmin;g<=gmax;g++){
 Stats st;
 for(int P=max(Q,pmin);P<=pmax;P++)for(int l=1;l<g;l++)if(gcd(l,g)==1){
  int d=lcm(g*P,g*Q);auto rects=rectangles(g,P,Q,l);
  vector<int> height(g,g-1);for(int b=1;b<g;b++)height[b]=min(height[b-1],mod(-l*b,g)-1);
  vector<H> hs;for(int t=0;t<g*Q;t++)for(int s=0;s<P*(height[t/Q]+1);s++)hs.push_back({s,t});
  for(int y=1;y<g;y++)if(gcd(y,g)==1){int z=l*y%g;
   for(int a1=0;a1<=P-2;a1++)for(int a2=0;a2<=P-2-a1;a2++){
    int al=P-1-a1-a2;A u={al*d/P,0,(y+g*a1)*(d/(g*P)),(g-y+g*a2)*(d/(g*P))};
    if(gcd(d,gcd(u[0],gcd(u[2],u[3])))!=d/(g*P))continue;
    for(int b1=0;b1<=Q-2;b1++)for(int b2=0;b2<=Q-2-b1;b2++){
     int be=Q-1-b1-b2;A v={0,be*d/Q,(z+g*b1)*(d/(g*Q)),(g-z+g*b2)*(d/(g*Q))};
     if(gcd(d,gcd(v[1],gcd(v[2],v[3])))!=d/(g*Q))continue;
     assert(sum(u)==d&&sum(v)==d);st.families++;
     for(auto rec:rects)if(!check(g,P,Q,l,d,u,v,rec,hs,st))return 1;
    }
   }
  }
 }
 #define FIELDS(f) f(families) f(rectangles) f(overlap) f(residues) f(envelopes) f(socles) f(common) f(failed) f(high) f(privateRepair)
 #define ADD(x) total.x+=st.x;
 FIELDS(ADD)
 #undef ADD
 cout<<"g="<<g;
 #define PRINT(x) cout<<" "<<#x<<"="<<st.x;
 FIELDS(PRINT)
 #undef PRINT
 cout<<endl;
 }
 cout<<"PASS";
 #define PRINT(x) cout<<" "<<#x<<"="<<total.x;
 FIELDS(PRINT)
 #undef PRINT
 cout<<endl;
}
