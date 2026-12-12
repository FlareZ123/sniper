#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
#include <cassert>
#include <set>
using namespace std;
constexpr array<int,4> mu={1,4,13,16};
// v_t=(1,t) for t<17; v_17=(0,1). ell_a(v)=y-a*x, ell_17(v)=x.
int val[18][72],add[17][17],mul[17][17];
int fourth(int x){x=(x%17+17)%17;return x*x%17*x%17*x%17;}
int e4(const array<int,7>& s,int a){
  int e1=0,e2=0,e3=0,e4=0;
  for(int id:s){int v=val[a][id]; e4=add[e4][mul[v][e3]]; e3=add[e3][mul[v][e2]]; e2=add[e2][mul[v][e1]];e1=add[e1][v];}
  return e4;
}
array<int,7> s; int counts[18]={}; uint64_t visits=0,pass[18]={};
vector<array<int,7>> survivors;
int order[18]={17,0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16};
void rec(int depth,int start,int anchor){
  if(depth==7){++visits;for(int j=0;j<18;++j){int a=order[j];if(e4(s,a)!=(a==17?0:16))return;++pass[j];}survivors.push_back(s);return;}
  for(int id=start;id<72;++id){
    // label 0 and the smallest label of direction 1 are already selected.
    if(id==0 || (id>=4 && id<=anchor))continue;
    int t=id/4;if(counts[t]==3)continue;
    ++counts[t];s[depth]=id;rec(depth+1,id+1,anchor);--counts[t];
  }
}
// Full affine-coordinate action preserving the unique unused ray at infinity.
int idx(int c){for(int i=0;i<4;++i)if(mu[i]==c)return i;assert(false);return -1;}
void verify_orbit(){
 const array<int,7> canonical={1,4,16,52,64,68,70}; // (0,4),(mu4,1),(inf,1),(inf,13)
 set<array<int,7>> orb;
 for(int a=1;a<17;++a)for(int b=0;b<17;++b)for(int d:mu){
  array<int,7> r;
  for(int j=0;j<7;++j){int t=canonical[j]/4,c=mu[canonical[j]%4];
   int t2=t==17?17:(a*t+b)%17;
   int c2=c*d%17*(t==17?fourth(a):1)%17;
   r[j]=4*t2+idx(c2);
  }
  sort(r.begin(),r.end());orb.insert(r);
 }
 assert(orb.size()==272);
 set<array<int,7>> found;
 for(auto r:survivors){sort(r.begin(),r.end());assert(orb.count(r));found.insert(r);}
 unsigned normalized=0;
 for(auto r:orb)if(binary_search(r.begin(),r.end(),0)&&any_of(r.begin(),r.end(),[](int id){return id/4==1;})){
  ++normalized;assert(found.count(r));
 }
 assert(normalized==survivors.size());
 cout<<"canonical orbit size "<<orb.size()<<"; normalized representatives "<<normalized<<"\n";
}
void scalar_check(){
 int third[4][17];for(auto &r:third)fill(begin(r),end(r),-1);
 for(int n:{2,3})for(int a:mu)for(int b:mu)for(int c:mu){
  int x=(a+b+(n==3?c:0))%17;
  int y=(a*a*a+b*b*b+(n==3?c*c*c:0))%17;
  assert(third[n][x]==-1||third[n][x]==y);third[n][x]=y;
 }
 int n[17];fill(begin(n),end(n),3);for(int t:{0,1,4,13,16})n[t]=2;
 uint64_t all=0,p1ok=0,p3ok=0;
 for(int a=0;a<17;++a)for(int b=0;b<17;++b)for(int c=0;c<17;++c)for(int d=0;d<17;++d){
  ++all;int y[17];bool good=true;
  for(int t=0;t<17;++t){int x=(a+t*(b+t*(c+t*(d+8*t))))%17;
   y[t]=third[n[t]][x];if(y[t]<0){good=false;break;}}
  if(!good)continue;
  ++p1ok;
  for(int j=0;j<=4;++j){int sum=0;for(int t=0;t<17;++t){int z=1;for(int k=0;k<j;++k)z=z*t%17;sum+=z*y[t];}
   if(sum%17){good=false;break;}}
  if(good)++p3ok;
 }
 cout<<"quartic polynomials "<<all<<"; P1-compatible "<<p1ok<<"; P3-compatible "<<p3ok<<"\n";
 assert(p3ok==0);
}
int main(){
 for(int x=0;x<17;++x)for(int y=0;y<17;++y){add[x][y]=(x+y)%17;mul[x][y]=x*y%17;}
 for(int a=0;a<18;++a)for(int id=0;id<72;++id){int t=id/4;int v=(a==17?(t==17?0:1):(t==17?1:t-a));val[a][id]=mu[id%4]*fourth(v)%17;}
 // Every orbit has a representative with (direction 0,label 1) and direction 1 occupied.
 // Enumerate each normalized profile once by its smallest direction-1 label.
 for(int anchor=4;anchor<8;++anchor){s[0]=0;s[1]=anchor;counts[0]=counts[1]=1;rec(2,1,anchor);counts[0]=counts[1]=0;}
 cout<<"normalized radial-line-free seven-label profiles "<<visits<<"\n";
 for(int j=0;j<18;++j)cout<<"after functional "<<order[j]<<" "<<pass[j]<<"\n";
 for(auto s:survivors){sort(s.begin(),s.end());for(int id:s)cout<<"("<<id/4<<","<<mu[id%4]<<") ";cout<<"\n";}
 cout<<"survivors "<<survivors.size()<<"\n";
 verify_orbit();scalar_check();
}
