#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std; using U=uint64_t; using Pt=pair<int,int>; using PS=set<Pt>;
int R,N;U full,P;vector<U> sq,forbid;
int id(int i,int j){return i*R+j;}U bit(int i){assert(0<=i&&i<N);return U(1)<<i;}int pc(U x){return __builtin_popcountll(x);}
bool inside(Pt z){return 0<=z.first&&z.first<R&&0<=z.second&&z.second<R;}bool read(Pt z){return inside(z)&&(P&bit(id(z.first,z.second)));}
void init(int side){R=side;N=R*R;full=(U(1)<<N)-1;P=0;sq.clear();forbid.clear();for(int i=0;i<R;i++)for(int j=0;j<R;j++){
 if(R==7? !((i==0||i==6)&&(j==0||j==6)): (i<5&&j<5)||(i==5&&j<5&&j%2==0)||(j==5&&i<5&&i%2==0))P|=bit(id(i,j));
 for(int d=1;i+d<R&&j+d<R;d++)sq.push_back(bit(id(i,j))|bit(id(i+d,j))|bit(id(i,j+d))|bit(id(i+d,j+d)));}
 for(int i=0;i<2*R-1;i++)for(int j=0;j<2*R-1;j++)for(int d=1;i+d<2*R-1&&j+d<2*R-1;d++){U f=0;for(int a:{i,i+d})for(int b:{j,j+d})if(a<R&&b<R)f|=bit(id(a,b));if(pc(f)==2)forbid.push_back(f);}
 sort(forbid.begin(),forbid.end());forbid.erase(unique(forbid.begin(),forbid.end()),forbid.end());assert(pc(P)==(R==6?31:45));assert(forbid.size()==(R==6?70:112));}
struct Key{U x,o;int r;bool operator==(const Key&k)const{return x==k.x&&o==k.o&&r==k.r;}};struct Hash{size_t operator()(const Key&k)const{return k.x*0x9e3779b97f4a7c15ULL^(k.o*0xbf58476d1ce4e5b9ULL)^k.r;}};
struct Solver{U hidden;bool exterior;unordered_map<Key,bool,Hash> memo;long long calls=0;
 Solver(U h,bool e):hidden(h),exterior(e){assert(!(h&P));}
 U threat(U x,U o){U m=0;for(U s:sq)if(!(s&o)&&pc(s&x)==3)m|=s&~x;return m;}
 bool win(U x,U o,int r){assert(!((x|o)&~P)&&!(x&o));if(!r)return false;U danger=0;
  for(U s:sq)if(!(s&x)){if((s&o)==s)return false;for(U m=s&hidden;m;m&=m-1){U h=m&-m,rem=s^h;if((rem&o)==rem)return false;if(pc(rem&o)==2)danger|=rem&~o;}}
  if(threat(x,o)&P)return true;
  if(r==1)return false;
  Key k{x,o,r};if(auto i=memo.find(k);i!=memo.end())return i->second;calls++;
  if(exterior){for(U f:forbid)if((f&o)==f)return memo[k]=false;}
  danger|=threat(o,x);if(pc(danger)>1||(danger&~P))return memo[k]=false;
  U moves=0;for(U s:sq)if(!(s&o)&&pc(s&x)==2){U m=s&~x;if(!(m&~P))moves|=m;}if(danger)moves&=danger;
  for(;moves;moves&=moves-1){U z=moves&-moves,t=threat(x|z,o);if(t&~P)continue;if(pc(t)>=2||(t&&win(x|z,o|t,r-1)))return memo[k]=true;}
  return memo[k]=false;}
};
int second(int z,int mode){int a=(R-1)/2;if(z<0)return R==6?(mode?id(a,a-1):id(a-1,a)):(mode?id(a+1,a):id(a,a+1));int i=z/R,j=z%R;if(mode){int x=i-a,y=j-a;bool row=abs(x)>=abs(y);int v=row?x:y;return id(a,a)+(R==7&&abs(v)==2?1:-1)*(v>0?1:-1)*(row?R:1);}
 if(R==6){if(i==1&&(j==2||j==3))return id(3,2);if(i==2&&j==3)return id(2,1);if(i==3&&(j==2||j==3))return id(1,2);return id(2,3);}
 if((i==1&&(j==1||j==3||j==4))||(i==4&&(j==3||j==4))||(i==5&&j==4))return id(2,3);
 if((i==2||i==5)&&j==3)return id(4,3);
 if((i==2&&j==4)||(i==3&&(j==1||j==4))||(i==5&&j==1))return id(3,2);
 return id(3,4); }
void single_and_inside(){int a=id((R-1)/2,(R-1)/2),h=R==6?9:8;
 for(int mode=0;mode<2;mode++){Solver local(0,false),external(0,true),holes(full^P,false),combined(full^P,true);int inner=0,one=0,combined_fail=0;
  for(int z=-1;z<N;z++)if(z!=a&&(z<0||(P&bit(z)))){int c=second(z,mode);assert(c!=a&&c!=z&&(P&bit(c)));U x=bit(a)|bit(c);
   for(int d=-1;d<N;d++)if(d!=a&&d!=z&&d!=c&&(d<0||(P&bit(d)))){if(z<0||d<0){U o=bit(max(z,d));one++;if(!combined.win(x,o,h-2))combined_fail++;assert(combined.win(x,o,h-2));}else{assert(local.win(x,bit(z)|bit(d),h-2));inner++;}}}
  assert(inner==(pc(P)-1)*(pc(P)-3)&&one==2*pc(P)-3);assert(combined_fail==0);cout<<"R="<<R<<" mode="<<mode<<" inner="<<inner<<" one="<<one<<" combined-fail="<<combined_fail<<" all-required-pass calls="<<local.calls+external.calls+holes.calls+combined.calls<<endl;}
}
vector<PS> through(Pt a,Pt b){auto [i,j]=a;auto [k,l]=b;int di=k-i,dj=l-j;vector<PS> res;
 if(!di&&dj){int d=abs(dj);for(int u:{i-d,i+d})if(u>=0)res.push_back({a,b,{u,j},{u,l}});}
 else if(!dj&&di){int d=abs(di);for(int u:{j-d,j+d})if(u>=0)res.push_back({a,b,{i,u},{k,u}});}
 else if(di&&abs(di)==abs(dj))res.push_back({a,b,{i,l},{k,j}});
 return res;}
PS threats(const PS& x,const PS& o){PS out;for(auto a=x.begin();a!=x.end();a++)for(auto b=next(a);b!=x.end();b++)for(const PS& q:through(*a,*b)){int n=0;bool blocked=false;Pt missing;for(Pt p:q){if(o.count(p)){blocked=true;break;}if(x.count(p))n++;else missing=p;}if(!blocked&&n==3)out.insert(missing);}return out;}
bool won(const PS& x){for(auto a=x.begin();a!=x.end();a++)for(auto b=next(a);b!=x.end();b++)for(const PS& q:through(*a,*b))if(all_of(q.begin(),q.end(),[&](Pt p){return x.count(p);}))return true;return false;}
Pt shifted(int i,int j,int tr){if(R==6)i=4-i;if(tr)swap(i,j);return {i+R-6,j+R-6};}
bool line(const PS& hidden,int tr,int which){auto t=[&](int i,int j){return shifted(i,j,tr);};PS x={t(2,2),t(3,2)},o=hidden;
 vector<Pt> moves=which?vector<Pt>{t(2,1),t(2,3),t(1,2)}:vector<Pt>{t(3,1),t(4,2),t(3,3)};
 vector<PS> holes=which?vector<PS>{{t(3,1)},{t(3,3)},{t(1,1),t(1,3)}}:vector<PS>{{t(2,1)},{t(4,1)},{t(2,3),t(4,3)}};
 for(int k=0;k<3;k++){Pt z=moves[k];if(!read(z)||x.count(z)||o.count(z)||won(o))return false;x.insert(z);if(!threats(o,x).empty()||threats(x,o)!=holes[k])return false;for(Pt p:holes[k])if(!read(p))return false;if(k<2)o.insert(*holes[k].begin());}return true;}
void both_hidden(){vector<Pt> omitted,near;for(int i=0;i<2*R-1;i++)for(int j=0;j<2*R-1;j++){Pt z={i,j};if(!read(z)){near.push_back(z);if(inside(z))omitted.push_back(z);}}
 for(int tr=0;tr<2;tr++){auto t=[&](int i,int j){return shifted(i,j,tr);};PS A={t(2,1),t(4,1)},D={t(3,1),t(3,3)};assert(line({},tr,0)&&line({},tr,1));
  // Every square through a cross-block pair is contained in S; same for each block pair.
  for(Pt a:A)for(Pt d:D)for(const PS&q:through(a,d))for(Pt p:q)assert(inside(p));
  for(const PS& B:{A,D})for(const PS&q:through(*B.begin(),*B.rbegin()))for(Pt p:q)assert(inside(p));
  int pairs=0,far=0;set<PS> done;for(Pt h:omitted){for(Pt z:near)if(h!=z){PS q={h,z};if(done.insert(q).second){assert(line(q,tr,0)||line(q,tr,1));pairs++;}}assert(line({h},tr,0)||line({h},tr,1));far++;}
  assert(pairs==(R==6?435:486));assert(far==(R==6?5:4));cout<<"R="<<R<<" orientation="<<tr<<" hole-near-pairs="<<pairs<<" hole-far-types="<<far<<" PASS"<<endl;}
}
int main(){for(int r:{6,7}){init(r);single_and_inside();both_hidden();}cout<<"ALL PASS"<<endl;}
