// Extended Agent 28 signed-one index and rank-two eighth moment certificate.
// Exact finite certificate for the mass-221 direction-excess-five gap.
// C++17. No cutoff or floating point. Compile with assertions enabled.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <set>
#include <utility>
#include <vector>
using namespace std;
using Mask=uint32_t;using V=vector<int>;using Pt=pair<int,int>;
constexpr Mask ALL=(1u<<17)-1;
int m(int x){x%=17;return x<0?x+17:x;}
int pw(int x,int n){int a=1;while(n-->0)a=m(a*x);return a;}
int inv(int x){assert(m(x));return pw(m(x),15);}
int pop(Mask x){return __builtin_popcount(x);}
int bit(Mask x){return __builtin_ctz(x);}
Mask rot(Mask x,int n){return ((x<<n)|(x>>(17-n)))&ALL;}
int P[17][16];Mask pull[1<<17];
struct Cap{Mask mask;bool extra;Cap take(int x) const {assert(mask&(1u<<x));if(x==0&&extra)return {mask,false};return {mask^(1u<<x),extra};}};
int moment(const vector<Pt>& s,int i,int j){int a=0;for(auto [x,y]:s)a+=P[x][i]*P[y][j];return m(a);}
bool nonzero_degree(const vector<Pt>& s,int e){for(int j=0;j<=e;j++)if(moment(s,e-j,j))return true;return false;}
int index(const vector<Pt>& s){for(int e=1;e<=15;e++)if(nonzero_degree(s,e))return e;return 16;}
Mask balanced(const vector<Pt>& s,bool signed_){
 Mask D=1u<<17;
 for(int a=0;a<17;a++){int c[17]={};for(auto [x,y]:s)++c[m(y-a*x)];bool ok=c[0]==1+signed_;for(int t=1;t<17;t++)ok&=c[t]==1;if(ok)D|=1u<<a;}
 return D;
}
V canon(const vector<Pt>& s){V best;for(int a=1;a<17;a++){V v;for(auto [x,y]:s)v.push_back(17*m(a*x)+m(a*y));sort(v.begin(),v.end());if(best.empty()||v<best)best=v;}return best;}
V rootpoly(Mask d){V c={1};for(int a=0;a<17;a++)if(d&(1u<<a)){V v(c.size()+1);for(int i=0;i<(int)c.size();i++){v[i]=m(v[i]-a*c[i]);v[i+1]=m(v[i+1]+c[i]);}c=v;}return c;}
int matrix_rank(vector<V> a){if(a.empty())return 0;int r=0;for(int j=0;j<(int)a[0].size();j++){int i=r;while(i<(int)a.size()&&!a[i][j])++i;if(i==(int)a.size())continue;swap(a[r],a[i]);int u=inv(a[r][j]);for(int &x:a[r])x=m(x*u);for(i=r+1;i<(int)a.size();i++){u=a[i][j];for(int k=0;k<(int)a[i].size();k++)a[i][k]=m(a[i][k]-u*a[r][k]);}++r;}return r;}
void graphs(int l,bool signed_){
 for(Mask u=0;u<=ALL;u++){Mask v=0;for(Mask t=u;t;t&=t-1)v|=1u<<m(inv(l)*bit(t));pull[u]=v;}
 int f[17]={},y0=0,y1=0;uint64_t nodes=0,total=0;map<pair<int,int>,uint64_t> hist;set<Mask> eight;
 map<pair<Mask,int>,pair<int,set<V>>> groups;
 function<void(Mask,Cap,Cap,Cap)> rec=[&](Mask xs,Cap ys,Cap zs,Cap ws){
  ++nodes;if(!xs){assert(!(ys.mask|zs.mask|ws.mask));++total;vector<Pt> s;
   if(signed_){s={{0,y0},{0,y1}};for(int x=1;x<17;x++)s.emplace_back(x,f[x]);}
   else{bool line=true;for(int x=0;x<17;x++)line&=f[x]==m(x*f[1]);if(line)return;for(int x=0;x<17;x++)s.emplace_back(x,f[x]);}
   Mask D=balanced(s,signed_);int b=pop(D);assert(b>=4);
   if(signed_){int e=index(s);assert(e<=6);if(b==4){++hist[{b,e}];return;}}
   int e=index(s);++hist[{b,e}];
   if(signed_){assert(b==5&&(e==5||e==6)&&nonzero_degree(s,7));auto &g=groups[{D,e}];++g.first;g.second.insert(canon(s));}
   else{assert((b==4&&(e==4||e==5||e==6))||(b==8&&e==8));if(b==8){eight.insert(D);V v(9);for(int i=0;i<9;i++)v[i]=moment(s,8-i,i);vector<V> H(7,V(3));for(int i=0;i<7;i++)for(int j=0;j<3;j++)H[i][j]=v[i+j];assert(matrix_rank(H)==2);int cnt=0;for(int u=0;u<18;u++)for(int w=u+1;w<18;w++){vector<V>M(9,V(3));for(int i=0;i<9;i++){M[i][0]=u==17?(i==8):P[u][i];M[i][1]=w==17?(i==8):P[w][i];M[i][2]=v[i];}cnt+=matrix_rank(M)==2;}assert(cnt==1);}}
   return;
  }
  int x=-1,best=18;Mask mb=0;for(Mask t=xs;t;t&=t-1){int a=bit(t);Mask c=ys.mask&rot(zs.mask,m(-a))&pull[rot(ws.mask,m(-a))];int b=pop(c);if(b<best){best=b;x=a;mb=c;if(b<=1)break;}}
  if(!best)return;
  xs^=1u<<x;
  for(Mask t=mb;t;t&=t-1){int y=bit(t);f[x]=y;rec(xs,ys.take(y),zs.take(m(x+y)),ws.take(m(x+l*y)));}
 };
 if(!signed_){Cap c={ALL^1u,false};rec(ALL^1u,c,c,c);}
 else for(y0=1;y0<17;y0++)for(y1=y0+1;y1<17;y1++){Cap c={ALL,true};rec(ALL^1u,c.take(y0).take(y1),c.take(y0).take(y1),c.take(m(l*y0)).take(m(l*y1)));}
 cout<<"lambda="<<l<<" signed="<<signed_<<" nodes="<<nodes<<" total="<<total<<"\n";
 for(auto [k,v]:hist)cout<<"  balanced="<<k.first<<" index="<<k.second<<" count="<<v<<"\n";
 if(signed_){assert(groups.size()==8);for(auto &g:groups)assert(g.second.first==16&&g.second.second.size()==1);cout<<"  4 masks, one dilation orbit per index 5/6, degree7 nonzero\n";}
 else{Mask D=(1u<<17)|1u|(1u<<16)|(1u<<m(-inv(l)));int maxn=0;for(int a=0;a<17;a++)if(!(D&(1u<<a))){vector<V> v;for(Mask z:eight)if(z&(1u<<a))v.push_back(rootpoly(z));maxn=max(maxn,(int)v.size());assert(v.size()<=3&&matrix_rank(v)==(int)v.size());}cout<<"  eight-direction masks="<<eight.size()<<", max over a fifth direction="<<maxn<<", all independent\n";}
}
void time_profiles(){
 set<Mask> reps;for(Mask z=0;z<=ALL;z++)if(pop(z)==5){Mask best=z;for(int a=1;a<17;a++)for(int b=0;b<17;b++){Mask v=0;for(Mask t=z;t;t&=t-1)v|=1u<<m(a*bit(t)+b);best=min(best,v);}reps.insert(best);}
 assert(reps.size()==25);uint64_t c5=0,c6=0,range6=0,anchors6=0;
 for(Mask z:reps){int R[17],v[17];for(int t=0;t<17;t++){R[t]=1;for(Mask a=z;a;a&=a-1)R[t]=m(R[t]*(t-bit(a)));v[t]=pw(pw(R[t],13),7);}
  bool ok=true;for(int j=0;j<=8;j++){int s=0;for(int t=0;t<17;t++)s+=P[t][j]*v[t];ok&=m(s)==0;}c5+=ok;
  for(int A=0;A<17;A++)for(int B=0;B<17;B++)if(A||B){V pre[17],X;bool pass=true;
   for(int t=0;t<17;t++){int w=m(R[t]*(A*t+B));for(int a=0;a<17;a++)if(P[a][6]==w)pre[t].push_back(P[a][7]);if(pre[t].empty()){pass=false;break;}if(w&&X.size()<3)X.push_back(t);}
   if(!pass)continue;
   ++range6;assert(X.size()==3);
   int L[17][3];for(int t=0;t<17;t++)for(int i=0;i<3;i++){L[t][i]=inv(R[X[i]]);for(int j=0;j<3;j++)if(i!=j)L[t][i]=m(L[t][i]*(t-X[j])*inv(m(X[i]-X[j])));}
   for(int a:pre[X[0]])for(int b:pre[X[1]])for(int c:pre[X[2]]){++anchors6;bool ok=true;for(int t=0;t<17;t++){int x=m(R[t]*(a*L[t][0]+b*L[t][1]+c*L[t][2]));if(find(pre[t].begin(),pre[t].end(),x)==pre[t].end()){ok=false;break;}}c6+=ok;}
  }
 }
 cout<<"five-zero orbits="<<reps.size()<<" index5 degree7 survivors="<<c5<<" index6 range="<<range6<<" anchors="<<anchors6<<" survivors="<<c6<<"\n";assert(c5==0&&c6==0);
}
int main(){for(int x=0;x<17;x++)for(int j=0;j<16;j++)P[x][j]=pw(x,j);set<int> cross;for(int l:{2,3,4})for(int a:{l,m(1-l),inv(l),inv(m(1-l)),m(l*inv(m(l-1))),m((l-1)*inv(l))})cross.insert(a);assert(cross.size()==15&&!cross.count(0)&&!cross.count(1));for(int l:{2,3,4}){graphs(l,false);graphs(l,true);}}
