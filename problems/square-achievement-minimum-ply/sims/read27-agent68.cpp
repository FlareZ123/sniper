#define main pure_main
#include "read25-agent68.cpp"
#undef main
#include <memory>
struct IKey {U x,o;int r,q;bool operator==(const IKey& k)const{return x==k.x&&o==k.o&&r==k.r&&q==k.q;}};
struct IHash {size_t operator()(const IKey& k)const{return Hash{}({k.x,k.o,k.r*10+k.q});}};
using Types=vector<pair<U,int>>; // mask of hidden interior stones, exterior profile index or -1
struct PairHazard {vector<U> forb,inside;bool operator<(const PairHazard& b)const{return tie(forb,inside)<tie(b.forb,b.inside);}};
vector<PairHazard> pairhaz;
vector<vector<int>> extensions;
map<PairHazard,int> pairid;
U square_mask(const PS& s){U f=0;for(Pt p:s)if(inside(p))f|=bit(id(p.first,p.second));return f;}
vector<U> location_profile(Pt p){set<U> f;for(int a=0;a<N;a++)for(auto& s:through(p,pt(a))){U m=square_mask(s);if(pc(m)==2)f.insert(m);}return vector<U>(f.begin(),f.end());}
PairHazard pair_hazard(Pt p,Pt q){set<PS> squares;for(Pt z:{p,q})for(int a=0;a<N;a++)for(auto& s:through(z,pt(a)))squares.insert(s);set<U> f,i;for(auto& s:squares){U m=square_mask(s);int h=s.count(p)+s.count(q);if(h==1&&pc(m)==2)f.insert(m);if(h==2){if(pc(m)==1)f.insert(m);if(pc(m)==2)i.insert(m);}}return {vector<U>(f.begin(),f.end()),vector<U>(i.begin(),i.end())};}
void prepare_pairs(){pairhaz.clear();pairid.clear();extensions.assign(profiles.size(),{});vector<vector<Pt>> locations(profiles.size());int D=2*R-1,B=4*R-3;for(int i=0;i<D;i++)for(int j=0;j<D;j++)if(!inside({i,j})){auto f=location_profile({i,j});auto it=lower_bound(profiles.begin(),profiles.end(),f);assert(it!=profiles.end()&&*it==f);locations[it-profiles.begin()].push_back({i,j});}
 for(int e=0;e<(int)profiles.size();e++)if(!profiles[e].empty()){assert(!locations[e].empty());set<int> out;for(Pt p:locations[e]){for(int i=0;i<=B;i++)for(int j=0;j<=B;j++){Pt q={i,j};if(i==B||j==B){if(q!=Pt{B,B})continue;}if(inside(q)||p==q)continue;PairHazard z=pair_hazard(p,q);auto it=pairid.find(z);int k;if(it==pairid.end()){k=pairhaz.size();pairhaz.push_back(z);pairid[z]=k;}else k=it->second;out.insert(k+profiles.size());}}extensions[e].assign(out.begin(),out.end());}
 cout<<"pair hazard types="<<pairhaz.size()<<endl;}
struct Info;
struct G {
 Info& info; Types types; U un=0,inter=full; bool ext=false,unbounded=false; vector<vector<U>> hpat; vector<U> forbid,extinside; unordered_map<IKey,bool,IHash> memo; long long calls=0;
 G(Info& in,Types ts);
 bool win(U x,U o,int r,int q);
};
struct Info {
 U p,q;int a; map<Types,unique_ptr<G>> groups; long long paths=0,split=0,quiet_splits=0,one_count=0;bool verbose=false;bool exterior=true;
 Info(U play,U read):p(play),q(read),a(id(2,2)){}
 G& group(Types ts){sort(ts.begin(),ts.end());ts.erase(unique(ts.begin(),ts.end()),ts.end());auto it=groups.find(ts);if(it!=groups.end())return *it->second;auto g=make_unique<G>(*this,ts);G& ref=*g;groups.emplace(move(ts),move(g));return ref;}
 Types one_types(U x,U o){Types ts;for(U u=full&~q&~(x|o);u;u&=u-1)ts.push_back({u&-u,-1});if(exterior)for(int k=0;k<(int)profiles.size();k++)ts.push_back({0,k});return ts;}
 Types add_hidden(const Types& ts,U x,U o){Types out;for(auto [h,e]:ts){assert(e<(int)profiles.size());for(U u=full&~q&~(x|o|h);u;u&=u-1)out.push_back({h|(u&-u),e});if(e<0){if(exterior)for(int k=0;k<(int)profiles.size();k++)out.push_back({h,k});}else{assert(!profiles[e].empty()&&!h);for(int k:extensions[e])out.push_back({0,k});}}return out;}
 bool cover(U x,U o,U X,U O,int r,Line& l,const Types& ts){if(r<2||won(O))return false;U danger=threat(O,X);if(pc(danger)>1||(danger&~p))return false;U moves=0;for(U s:sq)if(!(s&O)&&pc(s&X)==2){U m=s&~X;if(!(m&~p))moves|=m;}if(danger)moves&=danger;
 for(;moves;moves&=moves-1){U z=moves&-moves,t=threat(X|z,O);if(!t||(t&~q))continue;l.moves.push_back(z);l.blocks.push_back(t);bool good=false;if(pc(t)>=2){paths++;Types rest;for(auto [h,e]:ts)if(!line_safe(l,x,o,{h,e},q))rest.push_back({h,e});if(rest.empty())good=true;else {G& g=group(rest);good=g.win(x,o,H-2,0);if(!good&&!g.unbounded&&g.win(x,o,H-2,1)){good=true;quiet_splits++;if(verbose)cout<<"quiet split x="<<x<<" o="<<o<<" types="<<rest.size()<<endl;}}}else good=cover(x,o,X|z,O|t,r-1,l,ts);l.moves.pop_back();l.blocks.pop_back();if(good)return true;}return false;}
 bool one(U x,U o){one_count++;auto ts=one_types(x,o);if(group(ts).win(x,o,H-2,0))return true;Line l;if(cover(x,o,x,o,H-2,l,ts)){split++;return true;}return false;}
 bool opening(int z,int c,bool visible_only=false){U x=bit(a)|bit(c),o=z<0?0:bit(z);if(z>=0){G& known=group({{0,-1}});for(U m=q&~(x|o);m;m&=m-1)if(!known.win(x,o|(m&-m),H-2,1))return false;return visible_only||one(x,o);}else{for(U m=q&~x;m;m&=m-1)if(!one(x,m&-m)){if(verbose)cout<<"hidden c="<<c<<" fails O2="<<ix(m&-m)<<endl;return false;}}return true;}
 bool visible(bool visible_only=false){for(U m=q&~bit(a);m;m&=m-1){int z=ix(m);bool ok=false;for(U u=p&~(bit(a)|bit(z));u;u&=u-1)if(opening(z,ix(u),visible_only)){ok=true;if(verbose)cout<<" z="<<z<<" c="<<ix(u)<<endl;break;}if(!ok){if(verbose)cout<<"FAIL visible z="<<z<<endl;return false;}}return true;}
};
G::G(Info& in,Types ts):info(in),types(move(ts)){
 assert(!types.empty());for(auto [h,e]:types){assert(!(h&info.q));un|=h;inter&=h;ext|=e>=0;unbounded|=e>=0&&e<(int)profiles.size()&&profiles[e].empty();}
 set<U> fs,is;for(auto [h,e]:types)if(e>=0){if(e<(int)profiles.size()){for(U f:profiles[e])fs.insert(f&~h);}else{assert(!h);auto& z=pairhaz[e-profiles.size()];for(U f:z.forb)fs.insert(f);for(U f:z.inside)is.insert(f);}}forbid.assign(fs.begin(),fs.end());extinside.assign(is.begin(),is.end());
 for(U s:sq){set<U> hs;for(auto [h,e]:types)hs.insert(h&s);hpat.emplace_back(hs.begin(),hs.end());}
}
bool G::win(U x,U o,int r,int q){
 assert(!(x&o)&&!(x&un)&&!(o&un));if(r<=0)return false;
 U danger=0;for(int j=0;j<(int)sq.size();j++)if(!(sq[j]&x)){U s=sq[j];for(U h:hpat[j]){U m=(o|h)&s;if(m==s)return false;if(pc(m)==3)danger|=s&~m;}}
 for(U f:extinside)if(!(f&x)){if((f&o)==f)return false;if(pc(f&o)==1)danger|=f&~o;}
 if(threat(x,o|un)&info.p)return true;
 if(r<2)return false;q=min(q,r-2);if(unbounded)q=0;
 IKey k{x,o,r,q};if(auto it=memo.find(k);it!=memo.end())return it->second;calls++;
 for(U f:forbid)if((o&f)==f)return memo[k]=false;
 if(pc(danger)>1||(danger&~info.p))return memo[k]=false;
 U avail=info.p&~(x|o|un);if(danger)avail&=danger;
 U force=0;for(U s:sq)if(!(s&(o|inter))&&pc(s&x)==2)force|=s&~x;
 for(U m=avail&force;m;m&=m-1){U z=m&-m,t=threat(x|z,o|inter);assert(t);if((t&~info.q)||(t&~info.p))continue;if(pc(t)>=2||win(x|z,o|t,r-1,q))return memo[k]=true;}
 if(!q)return memo[k]=false;U quiet=avail&~force;if(!quiet)return memo[k]=false;
 // A quiet move must prevent every available immediate O fork for every hidden type.
 for(auto [h,e]:types){U O=o|h,adj[64]={};for(U s:sq)if(!(s&x)&&pc(s&O)==2){U t=s&~O;assert(pc(t)==2);int a=ix(t);t&=t-1;int b=ix(t);adj[a]|=bit(b);adj[b]|=bit(a);}for(int w=0;w<N;w++){U n=adj[w];int deg=pc(n);if((n&~info.p)||deg>=3)quiet&=bit(w);else if(deg==2)quiet&=bit(w)|n;}if(!quiet)return memo[k]=false;}
 for(U m=quiet;m;m&=m-1){U z=m&-m;bool ok=true;
  for(U v=info.q&~(x|o|z);v;v&=v-1)if(!win(x|z,o|(v&-v),r-1,q-1)){ok=false;break;}
  if(!ok)continue;
  Types ts=info.add_hidden(types,x|z,o);if(ts.empty()||info.group(ts).win(x|z,o,r-1,0))return memo[k]=true;
 }
 return memo[k]=false;
}

struct QKey {U x,o;int r,q;bool operator==(const QKey& k)const{return x==k.x&&o==k.o&&r==k.r&&q==k.q;}};
struct QHash {size_t operator()(const QKey& k)const{return Hash{}({k.x,k.o,k.r*10+k.q});}};
struct QuietSolver {
 U play,read; int budget; unordered_map<QKey,bool,QHash> memo; long long calls=0;
 QuietSolver(U p,U a,int b):play(p),read(a),budget(b){}
 bool win(U x,U o,int r,int q) {
  if(r<=0||won(o))return false;
  if(threat(x,o)&play)return true;
  if(r<2)return false;
  q=min(q,r-2);
  QKey k{x,o,r,q}; if(auto it=memo.find(k);it!=memo.end())return it->second;
  ++calls;
  U d=threat(o,x); if(pc(d)>1||(d&~play))return memo[k]=false;
  U avail=play&~(x|o); if(d)avail&=d;
  U force=0,quiet=0;
  for(U s:sq)if(!(s&o)&&pc(s&x)==2)force|=s&~x;
  for(U m=avail&force;m;m&=m-1){U z=m&-m,T=threat(x|z,o);assert(T);if((T&~read)||(T&~play))continue;if(pc(T)>=2||win(x|z,o|T,r-1,q))return memo[k]=true;}
  if(!q)return memo[k]=false;
  quiet=avail&~force;
  if(!quiet)return memo[k]=false;
  U adj[64]={};
  for(U s:sq)if(!(s&x)&&pc(s&o)==2){U t=s&~o;assert(pc(t)==2);int a=ix(t);t&=t-1;int b=ix(t);adj[a]|=bit(b);adj[b]|=bit(a);}
  for(int w=0;w<N;w++){U n=adj[w];int deg=pc(n);if((n&~play)||deg>=3)quiet&=bit(w);else if(deg==2)quiet&=bit(w)|n;}
  for(U m=quiet;m;m&=m-1){U z=m&-m;bool ok=true; for(U v=full&~(x|o|z);v;v&=v-1){if(!win(x|z,o|(v&-v),r-1,q-1)){ok=false;break;}}if(ok)return memo[k]=true;}
  return memo[k]=false;
 }
 bool root(int a,int fixed=-1){for(int z=0;z<N;z++)if(z!=a&&(fixed<0||fixed==z)){bool ok=false;for(U m=play&~(bit(a)|bit(z));m;m&=m-1){U x=bit(a)|(m&-m);bool all=true;for(int d=0;d<N;d++)if(!(bit(d)&(x|bit(z))))if(!win(x,bit(z)|bit(d),H-2,budget)){all=false;break;}if(all){ok=true;break;}}if(!ok)return false;}return true;}
};

int tr(int z,int t){auto [i,j]=pt(z);if(t&1)swap(i,j);if(t&2)i=R-1-i;if(t&4)j=R-1-j;return id(i,j);}U trans(U m,int t){U out=0;for(;m;m&=m-1)out|=bit(tr(ix(m),t));return out;}
void quiet_lower(){
 int a=14;int rep[5]={0,1,2,7,8},opp[5]={1,2,8,8,14};for(int i=0;i<5;i++){QuietSolver s(full,full,1);assert(!s.root(rep[i],opp[i]));}QuietSolver s(full,full,1);assert(s.root(a));
 U mandatory=0;for(int z=0;z<N;z++){QuietSolver s(full,full^bit(z),1);if(!s.root(a))mandatory|=bit(z);}assert(mandatory==19249539067ULL&&pc(mandatory)==23);cout<<"full information: center only, mandatory="<<mandatory<<" (23)"<<endl;
 vector<int> optional;for(U u=full&~mandatory;u;u&=u-1)optional.push_back(ix(u));assert(optional.size()==13);
 vector<U> win25,vis26;int n24=0,n25=0,n26=0;
 for(int i:optional){QuietSolver s(full,mandatory|bit(i),1);assert(!s.root(a));n24++;}
 for(size_t i=0;i<optional.size();i++)for(size_t j=i+1;j<optional.size();j++){
 U q=mandatory|bit(optional[i])|bit(optional[j]);QuietSolver s(full,q,1);if(s.root(a)){win25.push_back(q);Info g(full,q);g.exterior=false;assert(!g.visible(true));}n25++;}
 sort(win25.begin(),win25.end());assert((win25==vector<U>{19251636223ULL,19251640315ULL,19251701755ULL,19318745083ULL}));
 for(size_t i=0;i<optional.size();i++)for(size_t j=i+1;j<optional.size();j++)for(size_t k=j+1;k<optional.size();k++){
 U q=mandatory|bit(optional[i])|bit(optional[j])|bit(optional[k]);Info g(full,q);g.exterior=false;if(g.visible(true))vis26.push_back(q);n26++;}
 sort(vis26.begin(),vis26.end());assert((vis26==vector<U>{19318810619ULL,19318876155ULL,23546669051ULL}));assert(n24==13&&n25==78&&n26==286);cout<<"finite lower: 13 size24 losses, 78 size25 masks (4 perfect-info wins, all partial-info losses), 286 size26 masks (3 survive visible histories)"<<endl;
 set<pair<int,U>> seen;int visible_loss=0,hidden_loss=0;
 for(U base:vis26)for(int t=0;t<8;t++){
 int a=tr(14,t);U q=trans(base,t);if(!seen.insert({a,q}).second)continue;Info g(full,q);g.a=a;
 if(!g.visible()){visible_loss++;cout<<"large lower a="<<a<<" Q="<<q<<" visible-first loss"<<endl;continue;}
 for(U m=q&~bit(a);m;m&=m-1)assert(!g.opening(-1,ix(m)));hidden_loss++;cout<<"large lower a="<<a<<" Q="<<q<<" hidden-first loss"<<endl;
 }
 assert(seen.size()==12&&visible_loss+hidden_loss==12);cout<<"large lower orientations="<<seen.size()<<" visible losses="<<visible_loss<<" hidden losses="<<hidden_loss<<endl;
}
void upper(){U q=19251705855ULL,old=19251701755ULL;assert(pc(q)==27&&(q&P)==q&&!(old&~q));Info t(P,q);t.verbose=true;assert(t.visible());assert(t.opening(-1,20));long long calls=0;for(auto& [key,g]:t.groups)calls+=g->calls;cout<<"uniform upper Q="<<pc(q)<<" P="<<pc(P)<<" one-hidden attempts="<<t.one_count<<" paths="<<t.paths<<" split="<<t.split<<" quiet split="<<t.quiet_splits<<" calls="<<calls<<endl;both_hidden(old,14,20);}
int main(){init(6);H=8;prepare_pairs();assert(profiles.size()==47&&pairhaz.size()==1309);quiet_lower();upper();cout<<"ALL PASS"<<endl;}
