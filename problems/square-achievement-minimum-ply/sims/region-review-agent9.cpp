#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <numeric>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint64_t;
int pc(U x){return __builtin_popcountll(x);} int ct(U x){return __builtin_ctzll(x);} U bit(int i){return U(1)<<i;}
struct Key {U x,o; int r; bool operator==(const Key& k)const{return x==k.x&&o==k.o&&r==k.r;}};
struct Hash {size_t operator()(const Key&k)const{auto h=k.x*0x9e3779b97f4a7c15ULL;return (h^(k.o*0xbf58476d1ce4e5b9ULL))+(k.r*0x94d049bb133111ebULL);}};
struct Solver {
 int R,N; U allowed,full; bool relax=false; vector<U> sq; vector<U> forbid; unordered_map<Key,bool,Hash> memo; uint64_t calls=0;
 Solver(int r,U a,bool rel=false):R(r),N(r*r),allowed(a),full(bit(N)-1),relax(rel){
  for(int s=1;s<R;s++)for(int i=0;i+s<R;i++)for(int j=0;j+s<R;j++)sq.push_back(bit(i*R+j)|bit((i+s)*R+j)|bit(i*R+j+s)|bit((i+s)*R+j+s));
 }
 U threat(U x,U o,U mask)const{U t=0; for(U q:sq)if(!(q&o)){U m=q&~x;if(pc(m)==1)t|=m&mask;}return t;}
 bool won(U o)const{for(U q:sq)if((o&q)==q)return true;return false;}
 bool win(U x,U o,int r){
  ++calls; if(r<=0)return false; if(!relax&&won(o))return false;
  if(threat(x,o,allowed))return true;
  if(r==1)return false;
  Key k{x,o,r}; auto it=memo.find(k);if(it!=memo.end())return it->second;
  auto ans=[&](bool v){memo.emplace(k,v);return v;};
  if(!relax)for(U p:forbid)if((p&o)==p)return ans(false);
  U forced=relax?0:threat(o,x,full);if(pc(forced)>1)return ans(false);
  U cand=0;for(U q:sq)if(!(q&o)&&pc(q&x)==2&&((q&~x)&~allowed)==0)cand|=q&~x;
  cand &= allowed & ~(x|o);if(forced)cand &= forced;
  while(cand){U z=cand&-cand;cand^=z;U t=threat(x|z,o,full);if(t&~allowed)continue;if(pc(t)>1)return ans(true);if(t&&win(x|z,o|t,r-1))return ans(true);}
  return ans(false);
 }
 void reset(){memo.clear();calls=0;}
 void set_forbid(vector<U> f){forbid=move(f);reset();}
};
// Pure play in the infinite board, using independent integer-coordinate complement construction.
using Pt=pair<int,int>;
struct Inf {vector<Pt> x,o;int r;};
vector<array<Pt,4>> squares(Pt a,Pt b){int di=b.first-a.first,dj=b.second-a.second;vector<array<Pt,4>> ans;if(di==0&&dj){for(int s:{dj,-dj})ans.push_back({a,b,Pt{a.first+s,a.second},Pt{b.first+s,b.second}});}else if(dj==0&&di){for(int s:{di,-di})ans.push_back({a,b,Pt{a.first,a.second+s},Pt{b.first,b.second+s}});}else if(di&&abs(di)==abs(dj))ans.push_back({a,b,Pt{a.first,b.second},Pt{b.first,a.second}});return ans;}
bool has(const vector<Pt>&p,Pt z){return find(p.begin(),p.end(),z)!=p.end();}
vector<Pt> infmoves(const vector<Pt>&x,const vector<Pt>&o,int missing){vector<Pt> a;for(size_t i=0;i<x.size();i++)for(size_t j=0;j<i;j++)for(auto q:squares(x[i],x[j])){bool clear=true;int count=0;for(auto z:q){if(has(o,z))clear=false;if(!has(x,z))count++;}if(clear&&count==missing)for(auto z:q)if(!has(x,z))a.push_back(z);}sort(a.begin(),a.end());a.erase(unique(a.begin(),a.end()),a.end());return a;}
uint64_t icalls=0;
bool infwin(vector<Pt>x,vector<Pt>o,int r){icalls++;if(r<=0)return false;if(!infmoves(x,o,1).empty())return true;if(r==1)return false;for(auto z:infmoves(x,o,2)){auto y=x;y.push_back(z);auto t=infmoves(y,o,1);if(t.size()>1)return true;if(t.size()==1){auto b=o;b.push_back(t[0]);if(infwin(y,b,r-1))return true;}}return false;}
// All possible outside O completions with just one far/near O stone, conservatively unioned.
vector<U> union_forbid(int R){vector<U> v;int H=2*R-1;for(int s=1;s<H;s++)for(int i=0;i+s<H;i++)for(int j=0;j+s<H;j++){U mask=0;for(auto [a,b]:array<Pt,4>{{{i,j},{i+s,j},{i,j+s},{i+s,j+s}}})if(a<R&&b<R)mask|=bit(a*R+b);if(pc(mask)==2)v.push_back(mask);}sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());return v;}
// Check both outside via two explicit line constructions. Both must fit allowed cells.
// Opening right or down, translated from the central opening. For arbitrary opening, use symmetry by coordinate transform.
struct Lines {array<Pt,2> initial;array<Pt,3> a,b;array<Pt,2> ba,bb;};
Lines lines(int R,bool down){int d=R==6?0:1;auto p=[&](int i,int j){i+=d;j+=d;if(!down)swap(i,j);return Pt{i,j};};return {{p(2,2),p(3,2)},{p(3,1),p(4,2),p(3,3)},{p(2,1),p(2,3),p(1,2)},{p(2,1),p(4,1)},{p(3,1),p(3,3)}};}
U pbit(Pt p,int R){return bit(p.first*R+p.second);}
bool linecheck(Solver &sol,Lines L){int R=sol.R;U init=pbit(L.initial[0],R)|pbit(L.initial[1],R);if((init&sol.allowed)!=init)return false;
 for(int side=0;side<2;side++){auto a=side?L.b:L.a;auto b=side?L.bb:L.ba;U x=init,o=0;for(int i=0;i<3;i++){U z=pbit(a[i],R);if(!(z&sol.allowed)||(z&(x|o)))return false;x|=z;U t=sol.threat(x,o,sol.full);if(t&~sol.allowed)return false;if(i<2){U w=pbit(b[i],R);if(t!=w)return false;o|=w;}else if(pc(t)<2)return false;}}
 return true;
}
int adaptive(int R,int b,bool down=true){int a=R==6?2:3;if(b<0)return down?(a+1)*R+a:a*R+a+1;int x=b/R-a,y=b%R-a;int sign=(R==7&&max(abs(x),abs(y))==2)?1:-1;return abs(x)>=abs(y)?(a+sign*(x>0?1:-1))*R+a:a*R+(a+sign*(y>0?1:-1));}
int fixed(int R,int b){int a=R==6?2:3;if(b<0)return a*R+a+1;Pt p={b/R,b%R};if(R==6){if(p==Pt{1,2}||p==Pt{1,3})return 3*R+2;if(p==Pt{2,3})return 2*R+1;if(p==Pt{3,2}||p==Pt{3,3})return 1*R+2;}else{if(p==Pt{1,1}||p==Pt{1,3}||p==Pt{1,4}||p==Pt{4,3}||p==Pt{4,4}||p==Pt{5,4})return 2*R+3;if(p==Pt{2,3}||p==Pt{5,3})return 4*R+3;if(p==Pt{2,4}||p==Pt{3,1}||p==Pt{3,4}||p==Pt{5,1})return 3*R+2;}return a*R+a+1;}
// For each possible initial O history, find one second move (dependent only on O1).
// When both outside, the known analytic two-line proof remains valid if linecheck succeeds.
struct Check {bool ok;vector<int> second;uint64_t calls;};
Check uniform(int R,U region,int horizon,int mode){int a=R==6?2:3;int p=a*R+a;Solver local(R,region),robust(R,region);robust.set_forbid(union_forbid(R));vector<int> second(R*R+1,-1);if(!(bit(p)&region))return {false,{},0};
 auto check_second=[&](int b,int c){if(c<0||c>=R*R||!(region&bit(c))||c==p||c==b)return false;U x=bit(p)|bit(c);if(b<0){if(c!=adaptive(R,-1)&&c!=fixed(R,-1))return false;bool down=c==adaptive(R,-1);if(!linecheck(local,lines(R,down)))return false;for(int d=0;d<R*R;d++)if(!(bit(d)&x)&&!robust.win(x,bit(d),min(horizon,8)-2))return false;return true;}
 U o=bit(b);if(!robust.win(x,o,min(horizon,8)-2))return false;for(int d=0;d<R*R;d++)if(!(bit(d)&(x|o))&&!local.win(x,o|bit(d),horizon-2))return false;return true;};
 // Test outside first: failure fast.
 for(int b=-1;b<R*R;b++)if(b!=p){vector<int> cs;if(mode==1)cs={adaptive(R,b)};else if(mode==2)cs={fixed(R,b)};else{cs.push_back(adaptive(R,b));cs.push_back(fixed(R,b));for(int c=0;c<R*R;c++)if(c!=cs[0]&&c!=cs[1])cs.push_back(c);}bool ok=false;for(int c:cs)if(check_second(b,c)){second[b+1]=c;ok=true;break;}if(!ok)return {false,{},local.calls+robust.calls};}
 return {true,second,local.calls+robust.calls};
}
void printregion(int R,U u){for(int i=0;i<R;i++){for(int j=0;j<R;j++)cerr<<((u&bit(i*R+j))?'X':'.');cerr<<'\n';}}
void lower(){for(int r:{5,6}){int horizon=r==5?13:8;Solver s(r,bit(r*r)-1,r==5);int winners=0;for(int a=0;a<r*r;a++){bool win=true;for(int b=0;b<r*r&&win;b++)if(b!=a){bool good=false;for(int c=0;c<r*r&&!good;c++)if(c!=a&&c!=b){bool ok=true;for(int d=0;d<r*r&&ok;d++)if(d!=a&&d!=b&&d!=c)ok=s.win(bit(a)|bit(c),bit(b)|bit(d),horizon-2);if(ok)good=true;}if(!good)win=false;}winners+=win;}cout<<"finite lower R="<<r<<" winners="<<winners<<" calls="<<s.calls<<endl;assert(!winners);}
 for(auto [r,t]:vector<pair<int,int>>{{6,18},{7,8},{7,25}}){Solver s(r,bit(r*r)-1);int mx=-1,nmx=0;for(int a=0;a<r*r;a++)for(int b=a+1;b<r*r;b++){int safe=0;U x=bit(a)|bit(b);U bad=0;for(int c=0;c<r*r;c++)if(!(bit(c)&(x|bad))){bool ok=true;for(int d=0;d<r*r;d++)if(d!=c&&!(bit(d)&x)&&!s.win(x,bit(c)|bit(d),t-2)){bad|=bit(c)|bit(d);ok=false;break;}safe+=ok;}if(safe>mx){mx=safe;nmx=1;}else if(safe==mx)nmx++;s.reset();}cout<<"pair census R="<<r<<" horizon="<<t<<" maxsafe="<<mx<<" maximizing="<<nmx<<" exceptions="<<r*r-1-mx<<endl;assert(mx==(r==6?30:t==8?36:43));}
 bool l=infwin({{0,0},{1,0}},{{0,1}},5),u=infwin({{0,0},{1,0}},{{0,1}},6);cout<<"lattice r5="<<l<<" r6="<<u<<" calls="<<icalls<<endl;assert(!l&&u);
}
// Exact full-board first-player feasibility for a specified X1 and allowed region.
bool rootwin(Solver &s,int a,int horizon){int N=s.N;if(!(bit(a)&s.allowed))return false;for(int b=0;b<N;b++)if(b!=a){bool ok=false;for(int c=0;c<N&&!ok;c++)if(c!=a&&c!=b&&(bit(c)&s.allowed)){bool good=true;for(int d=0;d<N&&good;d++)if(d!=a&&d!=b&&d!=c)good=s.win(bit(a)|bit(c),bit(b)|bit(d),horizon-2);if(good)ok=true;}if(!ok)return false;}return true;}
void mandatory(){for(int horizon:{9,18}){int R=6;U all=bit(36)-1;int minmandatory=36,winners=0;for(int a=0;a<36;a++){int i=a/6,j=a%6;if(i>2||j>2||i>j)continue;Solver full(R,all);bool good=rootwin(full,a,horizon);cout<<"h="<<horizon<<" first="<<i<<","<<j<<" win="<<good; if(!good){cout<<endl;continue;}winners++;U must=bit(a),free=0;for(int omit=0;omit<36;omit++)if(omit!=a){Solver s(R,all^bit(omit));if(rootwin(s,a,horizon))free|=bit(omit);else must|=bit(omit);}cout<<" mandatory="<<pc(must)<<" mask="<<must<<" optional="<<free<<endl;printregion(6,must);minmandatory=min(minmandatory,pc(must));assert(must==(horizon==9?23613929471ULL:22540187615ULL));}cout<<"MIN h="<<horizon<<" winners="<<winners<<" minmandatory="<<minmandatory<<endl;assert(winners==1&&minmandatory==(horizon==9?31:29));}}
void minfinite(){U must=22540187615ULL,optional=((bit(36)-1)^must);vector<U> opts;for(int i=0;i<36;i++)if(optional&bit(i))opts.push_back(bit(i));for(int sz=0;sz<8;sz++){int count=0;for(int m=0;m<(1<<opts.size());m++)if(__builtin_popcount(m)==sz){U reg=must;for(int i=0;i<(int)opts.size();i++)if(m&(1<<i))reg|=opts[i];Solver s(6,reg);if(rootwin(s,14,18)){cout<<"finite yes size="<<pc(reg)<<" mask="<<reg<<endl;assert(reg==23613929471ULL);count++;}}if(count){cout<<"min="<<29+sz<<" count="<<count<<endl;assert(sz==2&&count==1);return;}}}
int oldsecond(int p){if(p<0)return 20;if(p==9||p==15||p==21)return 13;if(p==13||p==27)return 15;if(p==19||p==20)return 8;return 20;}
vector<int> oldline(int x2,int p){if(x2==13)return {7,12,19};if(x2==15)return {9,16,21};if(x2==8)return {7,2,9};assert(x2==20);switch(p){case 7:case 8:case 9:case 23:return {19,21,26};case 13:return {15,8,18,22,32};case 15:return {13,8,18,22,32};case 19:return {15,8,7,1,6};case 21:return {13,8,9,3,10};case 22:return {15,8,13};default:return {13,8,15};}}
vector<int> jointline(int R,int x2,int p){if(R==6){if(x2==20)return {19,21,26};if(x2==8)return {7,2,9};if(x2==13)return {7,12,19};assert(x2==15);switch(p){case 7:case 13:case 19:case 27:case 33:return {9,16,21};case 8:return {20,13,3,17,27};case 9:return {20,13,7,6,1};case 20:return {8,13,3,17,27};case 21:return {8,13,19,18,25};default:return {8,13,20};}}
 if(x2==17)return (p==10||p==11)?vector<int>{23,25,31}:vector<int>{16,10,18};if(x2==31)return p==17?vector<int>{30,32,38}:vector<int>{23,17,25};if(x2==23)return p==22?vector<int>{17,25,31}:vector<int>{16,22,30};assert(x2==25);switch(p){case 4:case 16:case 23:case 30:case 39:case 46:return {18,26,32};case 2:return {17,31,23};case 17:return {31,23,11,27,39};case 18:return {31,23,16,15,9};case 31:return {17,23,9,21,37};case 32:return {17,23,30,29,37};default:return {17,23,31};}}
void checktable(){for(int variant:{0,1,2}){int R=variant==2?7:6,N=R*R,a=R==6?14:24;Solver s(R,bit(N)-1);s.forbid=union_forbid(R);int hist=0,steps=0;for(int b=-1;b<N;b++)if(b!=a){int c=variant==0?oldsecond(b):fixed(R,b);for(int d=-1;d<N;d++)if(d!=a&&d!=c&&d!=b&&(b==-1||d==-1)){int p=b<0?d:b;U x=bit(a)|bit(c),o=bit(p);auto line=variant==0?oldline(c,p):jointline(R,c,p);assert(line.size()<=5);for(size_t k=0;k<line.size();k++){assert(!s.threat(x,o,s.full));U z=bit(line[k]);assert(!(z&(x|o)));x|=z;assert(!s.threat(o,x,s.full));for(U f:s.forbid)assert((f&o)!=f);U t=s.threat(x,o,s.full);assert(t);if(k+1==line.size())assert(pc(t)>=2);else{assert(pc(t)==1);o|=t;}steps++;}hist++;}}cout<<"pinned one-outside tables variant="<<variant<<" histories="<<hist<<" steps="<<steps<<endl;assert(hist==2*N-3);}}
int main(){lower();checktable();for(int R:{6,7})for(int mode:{1,2}){auto q=uniform(R,bit(R*R)-1,R==6?9:8,mode);assert(q.ok);cout<<"uniform full R="<<R<<" mode="<<mode<<" calls="<<q.calls<<endl;}U region=23613929471ULL;for(int mode:{1,2}){auto q=uniform(6,region,9,mode);assert(q.ok);cout<<"uniform 31-cell mode="<<mode<<" calls="<<q.calls<<endl;}mandatory();minfinite();}
