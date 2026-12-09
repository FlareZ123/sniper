#include <cstdlib>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <tuple>
#include <unordered_map>
#include <vector>
using namespace std;using U=uint64_t;using Pt=pair<int,int>;using PS=set<Pt>;
int R,N,H;U full,P;vector<U> sq;vector<vector<U>> profiles;int id(int i,int j){return i*R+j;}U bit(int i){assert(0<=i&&i<N);return U(1)<<i;}int pc(U x){return __builtin_popcountll(x);}int ix(U x){assert(x);return __builtin_ctzll(x);}Pt pt(int z){return {z/R,z%R};}bool inside(Pt z){return 0<=z.first&&z.first<R&&0<=z.second&&z.second<R;}
void init(int side){R=side;N=R*R;H=R==6?9:8;full=(U(1)<<N)-1;P=0;sq.clear();profiles.clear();int D=2*R-1;vector<vector<U>> ps(D*D);for(int i=0;i<R;i++)for(int j=0;j<R;j++){
 if(R==7? !((i==0||i==6)&&(j==0||j==6)): (i<5&&j<5)||(i==5&&j<5&&j%2==0)||(j==5&&i<5&&i%2==0))P|=bit(id(i,j));
 for(int d=1;i+d<R&&j+d<R;d++)sq.push_back(bit(id(i,j))|bit(id(i+d,j))|bit(id(i,j+d))|bit(id(i+d,j+d)));}
 for(int i=0;i<D;i++)for(int j=0;j<D;j++)for(int d=1;i+d<D&&j+d<D;d++){U f=0;vector<int> out;for(int a:{i,i+d})for(int b:{j,j+d})if(a<R&&b<R)f|=bit(id(a,b));else out.push_back(a*D+b);if(pc(f)==2)for(int z:out)ps[z].push_back(f);}
 set<vector<U>> unique;unique.insert({});for(auto &p:ps){sort(p.begin(),p.end());p.erase(std::unique(p.begin(),p.end()),p.end());unique.insert(p);}profiles.assign(unique.begin(),unique.end());}
U threat(U x,U o){U m=0;for(U s:sq)if(!(s&o)&&pc(s&x)==3)m|=s&~x;return m;}
bool won(U x){for(U s:sq)if((s&x)==s)return true;return false;}
struct Key{U x,o;int r;bool operator==(const Key&k)const{return x==k.x&&o==k.o&&r==k.r;}};struct Hash{size_t operator()(const Key&k)const{return k.x*0x9e3779b97f4a7c15ULL^k.o*0xbf58476d1ce4e5b9ULL^k.r;}};
struct Type{U hole;int ext;}; // exactly one hidden mark: hole in S, or outside profile index
struct Line{vector<U> moves,blocks;};
struct Solver {U play,read,hidden;vector<U> forbid;unordered_map<Key,bool,Hash> memo;long long calls=0;
 Solver(U p,U q,U h=0,vector<U> f={}):play(p),read(q),hidden(h),forbid(f){}
 bool win(U x,U o,int r){if(!r)return false;assert(!(x&o)&&!(x&hidden));U danger=0;
  for(U s:sq)if(!(s&x)){if((s&o)==s)return false;for(U m=s&hidden;m;m&=m-1){U h=m&-m,rem=s^h;if((rem&o)==rem)return false;if(pc(rem&o)==2)danger|=rem&~o;}}
  if(threat(x,o|hidden)&play)return true;
  if(r==1)return false;Key k{x,o,r};if(auto i=memo.find(k);i!=memo.end())return i->second;calls++;
  for(U f:forbid)if((f&o)==f)return memo[k]=false;
  danger|=threat(o,x);if(pc(danger)>1||(danger&~play))return memo[k]=false;
  U moves=0;for(U s:sq)if(!(s&(o|hidden))&&pc(s&x)==2){U m=s&~x;if(!(m&~play))moves|=m;}if(danger)moves&=danger;
  for(;moves;moves&=moves-1){U z=moves&-moves,all=threat(x|z,o),sure=threat(x|z,o|hidden);if(all&~read||!sure)continue;if(pc(sure)>=2||win(x|z,o|sure,r-1))return memo[k]=true;}
  return memo[k]=false;}
};
bool fullroot(U play,U read,int a){Solver s(play,read);for(int z=0;z<N;z++)if(z!=a){bool ok=false;for(U m=play&~(bit(a)|bit(z));m;m&=m-1){U x=bit(a)|(m&-m);bool all=true;for(int d=0;d<N;d++)if(!(bit(d)&(x|bit(z))))if(!s.win(x,bit(z)|bit(d),H-2)){all=false;break;}if(all){ok=true;break;}}if(!ok)return false;}return true;}
bool line_safe(const Line& line,U x,U o,Type t,U read){o|=t.hole;for(int k=0;k<(int)line.moves.size();k++){U z=line.moves[k];if((x|o)&z||won(o))return false;x|=z;if(threat(o,x))return false;if(t.ext>=0)for(U f:profiles[t.ext])if((o&f)==f)return false;U m=threat(x,o);if(m!=line.blocks[k]||(m&~read))return false;if(k+1<(int)line.moves.size())o|=m;}return true;}
struct Tester {U p,q;int a;Solver exact;long long tries=0,paths=0,split=0;bool verbose=false;
 Tester(U p_,U q_):p(p_),q(q_),a(id((R-1)/2,(R-1)/2)),exact(p,q){}
 vector<Type> types(U x,U o){vector<Type> ts;for(U u=full&~q&~(x|o);u;u&=u-1)ts.push_back({u&-u,-1});for(int k=0;k<(int)profiles.size();k++)ts.push_back({0,k});return ts;}
 bool group(U x,U o,const vector<Type>&ts){if(ts.empty())return true;U holes=0;bool ext=false;set<U> f;for(auto t:ts){holes|=t.hole;if(t.ext>=0){ext=true;for(U b:profiles[t.ext])f.insert(b);}}if(!ext&&pc(holes)==1)return exact.win(x,o|holes,H-2);Solver s(p,q,holes,vector<U>(f.begin(),f.end()));return s.win(x,o,H-2);}
 bool cover(U x,U o,U X,U O,int r,Line& l,const vector<Type>&ts){if(r<2||won(O))return false;U danger=threat(O,X);if(pc(danger)>1)return false;U moves=0;for(U s:sq)if(!(s&O)&&pc(s&X)==2){U m=s&~X;if(!(m&~p))moves|=m;}if(danger)moves&=danger;
 for(;moves;moves&=moves-1){U z=moves&-moves,t=threat(X|z,O);if(!t||(t&~q))continue;l.moves.push_back(z);l.blocks.push_back(t);bool good=false;if(pc(t)>=2){paths++;vector<Type> uncovered;for(auto ty:ts)if(!line_safe(l,x,o,ty,q))uncovered.push_back(ty);good=group(x,o,uncovered);}else good=cover(x,o,X|z,O|t,r-1,l,ts);l.moves.pop_back();l.blocks.pop_back();if(good)return true;}return false;}
 bool one(U x,U o){tries++;auto ts=types(x,o);if(group(x,o,ts))return true;Line l;if(cover(x,o,x,o,H-2,l,ts)){split++;return true;}return false;}
 bool opening(int z,int c){U x=bit(a)|bit(c),o=z<0?0:bit(z);if(z>=0){for(U m=q&~(x|o);m;m&=m-1)if(!exact.win(x,o|(m&-m),H-2))return false;return one(x,o);}else{for(U m=q&~x;m;m&=m-1)if(!one(x,m&-m)){if(verbose)cout<<" hidden c="<<c<<" fails O2="<<ix(m&-m)<<endl;return false;}}return true;}
 bool visible(){for(U m=q&~bit(a);m;m&=m-1){int z=ix(m);bool ok=false;for(U u=p&~(bit(a)|bit(z));u;u&=u-1)if(opening(z,ix(u))){ok=true;if(verbose)cout<<" z="<<z<<" c="<<ix(u)<<endl;break;}if(!ok){if(verbose)cout<<"FAIL visible z="<<z/R<<","<<z%R<<endl;return false;}}return true;}
 vector<int> hidden_openings(){vector<int> out;for(U m=p&q&~bit(a);m;m&=m-1){int z=ix(m);if(opening(-1,z))out.push_back(z);}return out;}
};

// Literal quadrant geometry, independent of the bit-mask squares above.
vector<PS> through(Pt a,Pt b){auto [i,j]=a;auto [k,l]=b;int di=k-i,dj=l-j;vector<PS> out;
 if(!di&&dj){int d=abs(dj);for(int u:{i-d,i+d})if(u>=0)out.push_back({a,b,{u,j},{u,l}});}
 else if(!dj&&di){int d=abs(di);for(int u:{j-d,j+d})if(u>=0)out.push_back({a,b,{i,u},{k,u}});}
 else if(di&&abs(di)==abs(dj))out.push_back({a,b,{i,l},{k,j}});return out;}
PS points(U m){PS s;for(;m;m&=m-1)s.insert(pt(ix(m)));return s;}
PS threats(const PS& x,const PS& o){PS out;for(auto a=x.begin();a!=x.end();a++)for(auto b=next(a);b!=x.end();b++)for(const PS& q:through(*a,*b)){int n=0;bool blocked=false;Pt missing;for(Pt p:q){if(o.count(p)){blocked=true;break;}if(x.count(p))n++;else missing=p;}if(!blocked&&n==3)out.insert(missing);}return out;}
bool complete(const PS& x){for(auto a=x.begin();a!=x.end();a++)for(auto b=next(a);b!=x.end();b++)for(const PS& q:through(*a,*b))if(all_of(q.begin(),q.end(),[&](Pt p){return x.count(p);}))return true;return false;}
bool safe(const Line& line,U init,PS o){PS x=points(init);for(int k=0;k<(int)line.moves.size();k++){Pt z=pt(ix(line.moves[k]));if(x.count(z)||o.count(z)||complete(o))return false;x.insert(z);if(!threats(o,x).empty()||threats(x,o)!=points(line.blocks[k]))return false;if(k+1<(int)line.moves.size())o.insert(pt(ix(line.blocks[k])));}return true;}
bool contained(Pt a,Pt b){if(a==b)return false;for(auto& s:through(a,b))for(Pt p:s)if(!inside(p))return false;return true;}
void both_hidden(U q,int a,int c){U x=bit(a)|bit(c);auto b=[](int i,int j){return bit(id(i,j));};
 Line A{{b(2,1),b(1,2),b(2,3)},{b(3,1),b(1,1),b(1,3)|b(3,3)}};
 Line B{{b(3,1),b(3,3),b(4,2)},{b(2,1),b(2,3),b(4,1)|b(4,3)}};
 for(auto L:{A,B}){for(U z:L.moves)assert((z&P)==z);for(U t:L.blocks)assert((t&q)==t);assert(safe(L,x,{}));assert(contained(pt(ix(L.blocks[0])),pt(ix(L.blocks[1]))));}
 for(int i:{0,1})for(int j:{0,1})assert(contained(pt(ix(A.blocks[i])),pt(ix(B.blocks[j]))));
 vector<Pt> holes,near;for(int i=0;i<2*R-1;i++)for(int j=0;j<2*R-1;j++){Pt p={i,j};if(inside(p)&&((q|x)&b(i,j)))continue;near.push_back(p);if(inside(p))holes.push_back(p);}
 set<PS> seen;int far=0;for(Pt h:holes){assert(safe(A,x,{h})||safe(B,x,{h}));far++;for(Pt z:near)if(h!=z){PS o={h,z};if(seen.insert(o).second)assert(safe(A,x,o)||safe(B,x,o));}}
 assert(seen.size()==895&&far==10);cout<<"both-hidden: "<<seen.size()<<" near pairs, "<<far<<" far types PASS\n";}
void lower(){int a=id((R-1)/2,(R-1)/2),good=0;for(int i=0;i<=(R-1)/2;i++)for(int j=i;j<=(R-1)/2;j++){bool w=fullroot(full,full,id(i,j));assert(w==(id(i,j)==a));good+=w;}assert(good==1);U mandatory=0;for(int z=0;z<N;z++)if(!fullroot(full,full^bit(z),a))mandatory|=bit(z);assert(mandatory==(R==6?19251636219ULL:277076913422270ULL));bool alone=fullroot(full,mandatory,a);assert(alone==(R==7));cout<<"lower R="<<R<<" first orbit centre only, mandatory="<<pc(mandatory)<<" mask="<<mandatory<<" alone="<<alone<<"\n";}
int main(){init(6);assert(profiles.size()==47);lower();U q=19251701755ULL;assert(pc(q)==25&&(q&P)==q&&pc(P)==31);Tester t(P,q);t.verbose=true;assert(t.visible());assert(t.opening(-1,id(3,2)));cout<<"one-hidden/visible PASS profiles="<<profiles.size()<<" tries="<<t.tries<<" split="<<t.split<<" paths="<<t.paths<<"\n";both_hidden(q,id(2,2),id(3,2));init(7);lower();cout<<"ALL PASS\n";}
