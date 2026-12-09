// Independent three-corner checker and uniform profile certificate.
// g++ -O3 -std=c++20 read-threshold-agent56.cpp -o read-threshold
// ./read-threshold all
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <optional>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
constexpr int W=32,S=6,CAP=23;
using P=int; using V=vector<P>;
P xy(int r,int c){return r*W+c;} int r(P a){return a/W;} int c(P a){return a%W;}
bool board(P a,int n){return a>=0&&r(a)<n&&c(a)<n;}
bool has(const V& a,P p){return find(a.begin(),a.end(),p)!=a.end();}
P second(P p){
 if(p==xy(1,3)||p==xy(2,3)||p==xy(3,3))return xy(2,1);
 if(p==xy(2,1)||p==xy(4,3))return xy(2,3);
 if(p==xy(3,1)||p==xy(3,2))return xy(1,2);
 return xy(3,2);
}
// Direct three-corner test, independent of pair-complement tables.
V threat(const V& mine,const V& other,int n){
 V ret;
 for(size_t i=0;i<mine.size();i++)for(size_t j=i+1;j<mine.size();j++)for(size_t k=j+1;k<mine.size();k++){
  P a=mine[i],b=mine[j],d=mine[k];
  int x=min({r(a),r(b),r(d)}),y=min({c(a),c(b),c(d)});
  int xx=max({r(a),r(b),r(d)}),yy=max({c(a),c(b),c(d)});
  if(xx==x||xx-x!=yy-y||xx>=n||yy>=n)continue;
  if((r(a)!=x&&r(a)!=xx)||(r(b)!=x&&r(b)!=xx)||(r(d)!=x&&r(d)!=xx))continue;
  if((c(a)!=y&&c(a)!=yy)||(c(b)!=y&&c(b)!=yy)||(c(d)!=y&&c(d)!=yy))continue;
  for(P m:{xy(x,y),xy(x,yy),xy(xx,y),xy(xx,yy)})
   if(!has(mine,m)&&!has(other,m))ret.push_back(m);
 }
 sort(ret.begin(),ret.end());ret.erase(unique(ret.begin(),ret.end()),ret.end());return ret;
}
// FarmKey's three signed-integer cases, in the same orientation as source.
P orient(P p,P q){
 int a=r(p),b=c(p),u=r(q),v=c(q);
 if(a<S&&b==v&&a<u&&u-a<=b&&b-(u-a)<S)return xy(a,b-(u-a));
 if(b<S&&a==u&&b<v&&v-b<=a&&a-(v-b)<S)return xy(a-(v-b),b);
 if(a<S&&v<S&&b-v>=1&&b-v==u-a)return xy(a,v);
 return -1;
}
P hidden(P p,P q,int t){
 if(max(r(p),c(p))<t||max(r(q),c(q))<t)return -1;
 P h=orient(p,q);return h>=0?h:orient(q,p);
}
// All square(s) through p,q, built using signed geometry, not a lookup table.
V all_small_complements(P p,P q){
 int a=r(p),b=c(p),u=r(q),v=c(q);V out;
 auto add=[&](int i,int j,int d){
  if(d<=0||i<0||j<0||i+d>=CAP||j+d>=CAP)return;
  array<P,4> z{xy(i,j),xy(i+d,j),xy(i,j+d),xy(i+d,j+d)};
  assert(find(z.begin(),z.end(),p)!=z.end()&&find(z.begin(),z.end(),q)!=z.end());
  for(P h:z)if(h!=p&&h!=q&&board(h,S))out.push_back(h);
 };
 if(a==u&&b!=v){int d=abs(b-v);add(a,min(b,v),d);add(a-d,min(b,v),d);}
 else if(b==v&&a!=u){int d=abs(a-u);add(min(a,u),b,d);add(min(a,u),b-d,d);}
 else if(a!=u&&abs(a-u)==abs(b-v))add(min(a,u),min(b,v),abs(a-u));
 sort(out.begin(),out.end());out.erase(unique(out.begin(),out.end()),out.end());return out;
}
struct A{V x,o,pre;};
int B,T;
int vh=-1; bool vis=false;
V their(const V& o,const V& x){ V f=threat(o,x,B);if(vis&&vh>=0&&has(o,vh))f.push_back(xy(31,31));return f;}
int step(A& a,P m,P hot){
 if(has(a.x,m)||has(a.o,m)||!board(m,S))return 0;
 a.x.push_back(m);
 if(!their(a.o,a.x).empty())return 0;
 auto f=threat(a.x,a.o,S);
 if(f.size()>=2)return 2;
 if(f.empty()||f[0]==hot)return 0;
 a.o.push_back(f[0]);return 1;
}
bool line_wins(A a,const V& line,P h){
 for(P m:line){int w=step(a,m,h);if(w!=1)return w==2;}return false;
}
using K=tuple<int,int,P>;
optional<pair<K,V>> choose_plus(const A& a,P h){
 optional<pair<K,V>> ans;
 for(P p:a.x)for(int s=1;s<=2;s++){
  int i=r(p),j=c(p);
  if(i<s||j<s||i+s>=S||j+s>=S)continue;
  V remain;bool blocked=false;
  for(P m:{xy(i-s,j),xy(i+s,j),xy(i,j-s),xy(i,j+s)}){
   if(has(a.o,m))blocked=true;
   if(!has(a.x,m))remain.push_back(m);
  }
  if(blocked||remain.empty())continue;
  K key{(int)remain.size(),s,p};
  if(ans&&key>=ans->first)continue;
  V order;bool won=false;
  auto go=[&](auto&& self,V left)->void{
   if(won)return;
   if(left.empty()){if(line_wins(a,order,h))won=true;return;}
   for(size_t k=0;k<left.size();k++){
    P m=left[k];V rest=left;rest.erase(rest.begin()+k);
    order.push_back(m);self(self,rest);if(won)return;order.pop_back();
   }
  };
  go(go,remain);if(won)ans=make_pair(key,order);
 }
 return ans;
}
optional<V> commit_line(A root,P hot){
 vector<A> f{root};
 for(int depth=0;depth<=3;depth++){
  optional<pair<K,V>> best;
  for(auto& a:f){
   if(!their(a.o,a.x).empty())continue;
   auto p=choose_plus(a,hot);
   if(p&&(!best||p->first<best->first)){
    V full=a.pre;full.insert(full.end(),p->second.begin(),p->second.end());best=make_pair(p->first,full);
   }
  }
  if(best)return best->second;
  if(depth==3)break;
  vector<A> next;
  for(auto& a:f)for(int i=0;i<S;i++)for(int j=0;j<S;j++){
   P m=xy(i,j);A b=a;if(step(b,m,hot)==1){b.pre.push_back(m);next.push_back(move(b));}
  }
  f=move(next);
 }
 return nullopt;
}
using Sig=array<P,4>;
long long visits=0;int maxply=0;
bool verify(P p,P q,P hot,P hazard,bool loss=false){
 A a{{xy(2,2),second(p)},{},{}};V real{p,q};
 for(P z:real)if(board(z,B))a.o.push_back(z);
 auto line=commit_line(a,hot);if(!line){cerr<<"no line"<<"\n";return false;}
 for(int j=0;j<20;j++){
  visits++;
  if(!threat(a.x,a.o,S).empty()){
   if(loss)return false;maxply=max(maxply,int(2*a.x.size()+1));return true;
  }
  auto them=their(a.o,a.x);P m=-1;
  if(!them.empty())m=them[0];
  else for(P z:*line)if(!has(a.x,z)){m=z;break;}
  if(!board(m,S)||has(a.x,m)||has(real,m)){cerr<<"illegal or outside region move "<<r(m)<<","<<c(m)<<"\n";return false;}
  a.x.push_back(m);
  auto their_real=threat(real,a.x,CAP);
  if(!their_real.empty()){
   if(loss){cout<<"LOSS B="<<B<<" t="<<T<<" ply="<<2*a.x.size()<<" O-win="<<r(their_real[0])<<","<<c(their_real[0])<<"\n";return true;}
   cerr<<"O has winning reply "<<r(their_real[0])<<","<<c(their_real[0])<<" at ply "<<2*a.x.size()<<"; X="; for(P z:a.x)cerr<<"("<<r(z)<<","<<c(z)<<")";cerr<<" O=";for(P z:real)cerr<<"("<<r(z)<<","<<c(z)<<")";cerr<<"\n";return false;
  }
  V f=threat(a.x,real,S);
  if(f.size()>=2){if(loss)return false;maxply=max(maxply,int(2*a.x.size()+1));return true;}
  if(f.empty()){cerr<<"nonforcing move"<<"\n";return false;}
  if(!loss&&f[0]==hazard){cerr<<"unseen hazard forced"<<"\n";return false;}
  a.o.push_back(f[0]);real.push_back(f[0]);
 }
 return false;
}
// Uniform b>=11: all genuine local replies are in B11; otherwise
// outside replies may contribute only a single virtual pair-completion.
long long tested_profiles=0;
bool profile(P p,P q,P h,P hot,bool visible){
 // -1 denotes a reply outside B11, never an exceptional opening reply.
 vh=h;vis=visible;
 A a{{xy(2,2),second(p)},{},{}};
 if(p>=0)a.o.push_back(p);if(q>=0)a.o.push_back(q);
 if(p==xy(2,2)||q==xy(2,2)||q==second(p)||(p>=0&&p==q))return true;
 assert(p!=second(p));tested_profiles++;
 auto line=commit_line(a,hot);
 if(!line)return false;
 for(int j=0;j<20;j++){
  visits++;
  if(!threat(a.x,a.o,S).empty()){maxply=max(maxply,int(2*a.x.size()+1));return true;}
  auto them=their(a.o,a.x);P m=-1;
  if(!them.empty())m=them[0];else for(P z:*line)if(!has(a.x,z)){m=z;break;}
  if(!board(m,S)||has(a.x,m)||has(a.o,m))return false;
  a.x.push_back(m);
  if(!threat(a.o,a.x,B).empty()||(h>=0&&has(a.o,h)))return false;
  auto f=threat(a.x,a.o,S);
  if(f.size()>=2){maxply=max(maxply,int(2*a.x.size()+1));return true;}
  if(f.empty()||f[0]==h)return false;
  a.o.push_back(f[0]);
 }
 return false;
}
void checkprofile(P p,P q,P h,P hot,bool visible){
 if(profile(p,q,h,hot,visible))return;
 cerr<<"FAIL profile p="<<p<<" q="<<q<<" h="<<h<<" hot="<<hot<<" visible="<<visible<<"\n";exit(1);
}
void uniform(){
 B=11;T=0;vis=false;vh=-1;visits=0;maxply=0;tested_profiles=0;
 // Both inside: threshold >=11 is equivalent to 11; distinct hot values.
 for(int i=0;i<11;i++)for(int j=0;j<11;j++)for(int u=0;u<11;u++)for(int v=0;v<11;v++){
  P p=xy(i,j),q=xy(u,v);set<P> hs;for(int t=0;t<=11;t++)hs.insert(hidden(p,q,t));
  for(P hot:hs)checkprofile(p,q,-1,hot,false);
 }
 // A pair with no virtual square: one or neither local reply.
 checkprofile(-1,-1,-1,-1,false);
 for(int i=0;i<11;i++)for(int j=0;j<11;j++){P p=xy(i,j);checkprofile(p,-1,-1,-1,false);checkprofile(-1,p,-1,-1,false);}
 // One or both replies outside B11 with a virtual square. All visible
 // profiles are allowed, and all marked invisible profiles. If invisible
 // and unmarked, t <= b-2 forces the near/far arm offset >=3.
 for(int a=0;a<S;a++)for(int z=0;z<S;z++){
  P h=xy(a,z);
  for(bool visible:{false,true})for(bool marked:{false,true}){
   if(!visible&&!marked&&abs(a-z)<3)continue;
   checkprofile(-1,-1,h,marked?h:-1,visible);
  }
  for(int w=0;w<11;w++){
   int d=w-z;if(d<6||a+d<11)continue;
   P p=xy(a,w);
   for(bool visible:{false,true})for(bool marked:{false,true}){
    if(!visible&&!marked&&a-z<3)continue;
    checkprofile(p,-1,h,marked?h:-1,visible);checkprofile(-1,p,h,marked?h:-1,visible);
    P hh=xy(z,a),pp=xy(w,a);
    checkprofile(pp,-1,hh,marked?hh:-1,visible);checkprofile(-1,pp,hh,marked?hh:-1,visible);
   }
  }
 }
 cout<<"PASS universal profiles="<<tested_profiles<<" nodes="<<visits<<" maxply="<<maxply<<"\n"; assert(maxply==17);
}

void finite(int b,int t){
 B=b;T=t;vis=false;vh=-1;visits=0;maxply=0;int keep=max(B,11);
 map<Sig,pair<P,P>> cases;long long legal=0,unrecorded=0;
 for(int i=0;i<CAP;i++)for(int j=0;j<CAP;j++)for(int u=0;u<CAP;u++)for(int v=0;v<CAP;v++){
  P p=xy(i,j),q=xy(u,v);if(p==q||p==xy(2,2)||q==xy(2,2)||q==second(p))continue;
  assert(p!=second(p));legal++;
  V hs=all_small_complements(p,q);bool far=!board(p,keep)||!board(q,keep);P hazard=-1;
  if(far){assert(hs.size()<=1);if(!hs.empty())hazard=hs[0];}
  P hot=T<0?hazard:hidden(p,q,T);
  if(T>=0&&(far||T>=11)&&max(i,j)>=T&&max(u,v)>=T){assert(hs.size()<=1);assert(hot==(hs.empty()?-1:hs[0]));}
  if(hazard>=0&&hot!=hazard)unrecorded++;
  cases.try_emplace(Sig{board(p,keep)?p:-1,board(q,keep)?q:-1,hot,hazard},make_pair(p,q));
 }
 long long k=0,miss=0;
 for(auto& [sig,pair]:cases){if(!verify(pair.first,pair.second,sig[2],sig[3])){
  cerr<<"FAIL signature=";for(P a:sig)cerr<<a<<",";cerr<<" pair="<<pair.first<<","<<pair.second<<"\n";exit(1);}
  if(sig[3]>=0&&sig[2]!=sig[3])miss++;
  ++k;
 }
 cout<<"PASS B="<<B<<" t="<<T<<" ordered_pairs="<<legal<<" signatures="<<cases.size()<<" nodes="<<visits<<" maxply="<<maxply<<" unmarked_signatures="<<miss<<" unmarked_pairs="<<unrecorded<<"\n";
 assert(maxply==17);
}
void lower(){
 vis=false;vh=-1;T=0;
 // A single pair gives the same loss for every threshold, since it is
 // neither axial nor diagonal and thus FarmKey is always none.
 for(B=6;B<=7;B++)assert(verify(xy(7,0),xy(3,1),-1,-1,true));
 // The analytic family t>=b-1; representative finite instances.
 for(B=6;B<=17;B++){
  T=B-1;P p=xy(3,B-2),q=xy(B,1);assert(hidden(p,q,T)<0);
  assert(verify(p,q,-1,-1,true));
 }
 // Original threshold-11/12 counterexamples from Agent66.
 for(int t:{11,12}){T=t;for(B=6;B<=t+1;B++){
  P p=xy(3,t-1),q=xy(t+1,t-1);assert(hidden(p,q,t)<0);
  assert(verify(p,q,-1,-1,true));
 }}
}
int main(int argc,char** argv){
 if(argc==2&&string(argv[1])=="uniform"){uniform();return 0;}
 if(argc==2&&string(argv[1])=="loss"){lower();return 0;}
 if(argc==3){finite(stoi(argv[1]),stoi(argv[2]));return 0;}
 if(argc!=2||string(argv[1])!="all")return 2;
 lower();uniform();
 for(int b=8;b<=10;b++)for(int t=0;t<=b-2;t++)finite(b,t);
 finite(16,11);finite(16,12);finite(14,12);finite(13,11);finite(11,-1);
}
