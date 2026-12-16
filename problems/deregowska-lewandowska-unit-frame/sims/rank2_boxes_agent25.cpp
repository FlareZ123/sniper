// Exact adaptive boxes for rank-two kernels of l_infinity^m.
#include <array>
#include <algorithm>
#include <vector>
#include <iostream>
#include <fstream>
#include <cstdint>
#include <cstdlib>
#include <chrono>
#include <string>
#include <numeric>
#include <climits>
using namespace std;
using I=int64_t;
constexpr I D=4096,H=1000,C=1414,Q=C-H,R=C/2,EX=H-R;
constexpr int M=6,NY=2+5*M;
struct V {I x,y;};
struct Box {array<V,M> lo,hi;};
struct Recipe {int a,b,ia,ib,da,db;};
struct Data {int nr=0;I A[M][NY],B[M][NY],S[NY];};
int m;I nodes=0,prunes=0,goods=0,frames=0,splits=0,alt=0,shifted=0,maxnodes=0;int depthmax=0;
chrono::steady_clock::time_point started;
I det(V a,V b){return a.x*b.y-a.y*b.x;}
I mnabs(I lo,I hi){return max({I(0),lo,-hi});}
I minD(const Box& box,int i,int j){I l=LLONG_MAX,h=LLONG_MIN;for(I x:{box.lo[i].x,box.hi[i].x})for(I y:{box.lo[i].y,box.hi[i].y})for(I a:{box.lo[j].x,box.hi[j].x})for(I b:{box.lo[j].y,box.hi[j].y}){I d=x*b-y*a;l=min(l,d);h=max(h,d);}return mnabs(l,h);}
bool trim(Box& b){for(int i=m-2;i>=2;--i)b.lo[i].x=max(b.lo[i].x,b.lo[i+1].x);for(int i=3;i<m;++i)b.hi[i].x=min(b.hi[i].x,b.hi[i-1].x);I u=0,v=0;for(int i=2;i<m;++i){if(b.lo[i].x>b.hi[i].x||b.lo[i].y>b.hi[i].y)return false;u+=b.hi[i].x;v+=mnabs(b.lo[i].y,b.hi[i].y);}if(u<v)return false;for(int i=0;i<m;++i)for(int j=0;j<i;++j)if(minD(b,i,j)>D*D)return false;return true;}
void data(const Box& b,Data& t){array<V,NY> rays;int nr=0;rays[nr++]={1,0};rays[nr++]={0,1};for(int i=0;i<m;++i){V l=b.lo[i],h=b.hi[i];rays[nr++]={l.x+h.x,l.y+h.y};for(I x:{l.x,h.x})for(I y:{l.y,h.y})rays[nr++]={x,y};} // use primitive directions, ignoring sign (absolute values)
 vector<V> ry;for(int i=0;i<nr;++i){V y=rays[i];if(!y.x&&!y.y)continue;I g=gcd(abs(y.x),abs(y.y));y.x/=g;y.y/=g;if(y.x<0||(!y.x&&y.y<0)){y.x=-y.x;y.y=-y.y;}bool dupe=false;for(V z:ry)if(z.x==y.x&&z.y==y.y){dupe=true;break;}if(!dupe)ry.push_back(y);}t.nr=ry.size();for(int k=0;k<t.nr;++k){V y=ry[k];t.S[k]=0;for(int i=0;i<m;++i){V l=b.lo[i],h=b.hi[i],c={l.x+h.x,l.y+h.y},w={h.x-l.x,h.y-l.y};I z=abs(det(c,y)),e=w.x*abs(y.y)+w.y*abs(y.x);t.A[i][k]=max(I(0),z-e);t.B[i][k]=z+e;t.S[k]+=t.A[i][k];}}}
int good(const Data& t){for(int i=0;i<m;++i){bool ok=true;for(int k=0;k<t.nr;++k)if(H*t.B[i][k]>Q*(t.S[k]-t.A[i][k])){ok=false;break;}if(ok)return i;}return -1;}
bool recipe(const Data&t,const Recipe&r){for(int i=0;i<m;++i)if(i!=r.a&&i!=r.b){I ca=R+(i==r.ia?r.da:-r.da),cb=R+(i==r.ib?r.db:-r.db);for(int k=0;k<t.nr;++k)if(H*t.B[i][k]>Q*(t.S[k]-t.A[i][k]-t.A[r.a][k]-t.A[r.b][k])+ca*t.A[r.a][k]+cb*t.A[r.b][k])return false;}return true;}
I fl(I a,I b){ // b>0
 if(a>=0)return a/b;return -((-a+b-1)/b);
}
I cl(I a,I b){return -fl(-a,b);}
// With selected "large" slots ia,ib, solve exact 2-variable integer feasibility.
bool shifts(const Data&t,int a,int b,int ia,int ib,const I def[M][NY],Recipe& ans){
 // Reduce each i,k to sign-coded constraint x*aa+y*bb>=def.
 struct Con{I a,b,d;}; vector<Con> cs;I xlo=0,xhi=EX;
 for(int i=0;i<m;++i)if(i!=a&&i!=b){for(int k=0;k<t.nr;++k){I aa=(i==ia?1:-1)*t.A[a][k],bb=(i==ib?1:-1)*t.A[b][k],d=def[i][k];if(EX*(max(I(0),aa)+max(I(0),bb))<d)return false;if(EX*(min(I(0),aa)+min(I(0),bb))>=d)continue;if(!bb){if(aa>0)xlo=max(xlo,cl(d,aa));else if(aa<0)xhi=min(xhi,fl(-d,-aa));else if(d>0)return false;}else cs.push_back({aa,bb,d});}}
 if(xlo>xhi)return false;
 // A coarse scan frequently succeeds immediately; exact interval scan otherwise.
 auto tryx=[&](I x){I yl=0,yh=EX;for(auto [aa,bb,d]:cs){I z=d-aa*x;if(bb>0)yl=max(yl,cl(z,bb));else yh=min(yh,fl(-z,-bb));if(yl>yh)return false;}ans={a,b,ia,ib,(int)x,(int)((yl+yh)/2)};return true;};
 if(tryx(xlo)||tryx(xhi)||tryx((xlo+xhi)/2))return true;
 for(I x=xlo;x<=xhi;++x)if(tryx(x))return true;return false;
}
bool frame(const Data&t,Recipe& ans){
 // Try baseline uniform omitted-coordinate budgets first for every pair.
 struct Pair{int a,b;I d;int mask;};vector<Pair> pairs;
 for(int a=0;a<m;++a)for(int b=a+1;b<m;++b){I df=0;int mask=0;for(int i=0;i<m;++i)if(i!=a&&i!=b){for(int k=0;k<t.nr;++k){I d=H*t.B[i][k]-Q*(t.S[k]-t.A[i][k])-(R-Q)*(t.A[a][k]+t.A[b][k]);if(d>0){mask|=1<<i;df=max(df,d);}}}if(!mask){ans={a,b,0,0,0,0};return true;}if(__builtin_popcount((unsigned)mask)<=2)pairs.push_back({a,b,df,mask});}
 sort(pairs.begin(),pairs.end(),[](Pair p,Pair q){return p.d<q.d;});
 for(auto [a,b,d,mask]:pairs){I def[M][NY];for(int i=0;i<m;++i)if(i!=a&&i!=b)for(int k=0;k<t.nr;++k)def[i][k]=H*t.B[i][k]-Q*(t.S[k]-t.A[i][k])-(R-Q)*(t.A[a][k]+t.A[b][k]);for(int ia=0;ia<m;++ia)if(ia!=a&&ia!=b)for(int ib=0;ib<m;++ib)if(ib!=a&&ib!=b&&!(mask&~((1<<ia)|(1<<ib)))){if(shifts(t,a,b,ia,ib,def,ans)){if(!recipe(t,ans))abort();return true;}}}
 return false;
}
void progress(){double s=chrono::duration<double>(chrono::steady_clock::now()-started).count();cerr<<"nodes="<<nodes<<" P="<<prunes<<" G="<<goods<<" F="<<frames<<" alt="<<alt<<" shift="<<shifted<<" maxdepth="<<depthmax<<" secs="<<s<<endl;}
struct Node{Box b;int depth;Recipe prev;};
bool run(Box root,ostream& f){vector<Node> stack={{root,0,{-1,-1,0,0,0,0}}};while(!stack.empty()){
 Node nd=stack.back();stack.pop_back();Box b=nd.b;++nodes;depthmax=max(depthmax,nd.depth);if(nodes%100000==0)progress();if(maxnodes&&nodes>maxnodes)return false;
 if(!trim(b)){++prunes;f<<"P\n";continue;}Data t;data(b,t);int i=good(t);if(i>=0){++goods;f<<"G "<<i<<"\n";continue;}Recipe r=nd.prev;bool ok=r.a>=0&&recipe(t,r);if(!ok)ok=frame(t,r);if(ok){++frames;alt+=(r.a!=0||r.b!=1);shifted+=(r.da||r.db);f<<"F "<<r.a<<' '<<r.b<<' '<<r.ia<<' '<<r.ib<<' '<<r.da<<' '<<r.db<<'\n';continue;}
 int i0=-1,j0=0;I wid=0;for(int j=0;j<2;++j)for(int i=2;i<m;++i){I w=j?b.hi[i].y-b.lo[i].y:b.hi[i].x-b.lo[i].x;if(w>wid){wid=w;i0=i;j0=j;}}
 if(wid<=1){cerr<<"FAIL tiny box:";for(int i=0;i<m;++i)cerr<<" "<<b.lo[i].x<<","<<b.lo[i].y<<"-"<<b.hi[i].x<<","<<b.hi[i].y;cerr<<endl;return false;}
 I mid=j0?(b.lo[i0].y+b.hi[i0].y)/2:(b.lo[i0].x+b.hi[i0].x)/2;f<<"S "<<i0<<' '<<j0<<' '<<mid<<'\n';++splits;Box b2=b;if(j0){b.hi[i0].y=mid;b2.lo[i0].y=mid;}else{b.hi[i0].x=mid;b2.lo[i0].x=mid;}stack.push_back({b2,nd.depth+1,nd.prev});stack.push_back({b,nd.depth+1,nd.prev});
 }return true;}
int main(int argc,char**argv){if(argc<3)return 2;m=atoi(argv[1]);if(m<4||m>6)return 2;Box b;b.lo[0]=b.hi[0]={D,0};b.lo[1]=b.hi[1]={0,D};for(int i=2;i<m;++i){b.lo[i]={0,-D};b.hi[i]={D,D};}b.lo[2].y=0;if(argc>3)maxnodes=atoll(argv[3]);for(int a=4;a+3<argc;a+=4){int i=atoi(argv[a]),j=atoi(argv[a+1]);I l=atoll(argv[a+2]),u=atoll(argv[a+3]);if(j){b.lo[i].y=l;b.hi[i].y=u;}else{b.lo[i].x=l;b.hi[i].x=u;}}ofstream f(argv[2]);f<<m<<' '<<D<<' '<<H<<' '<<C<<'\n';for(int i=0;i<m;++i)f<<b.lo[i].x<<' '<<b.lo[i].y<<' '<<b.hi[i].x<<' '<<b.hi[i].y<<'\n';started=chrono::steady_clock::now();bool ok=run(b,f);progress();cerr<<(ok?"COMPLETE":"INCOMPLETE")<<endl;return !ok;}
