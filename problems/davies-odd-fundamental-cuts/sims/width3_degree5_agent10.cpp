#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <tuple>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
// Exact closure of the width-three boundary-span state family at bounded-degree ports.
constexpr int W=3, D=5, G=(3*D)/2, M=1<<G, MAXS=5;
using Mask=uint16_t; // a subspace of K_B encoded as a set of first |B|-1 group coordinates
using State=array<vector<Mask>,MAXS>;
using Tup=array<int,W>;
using Basis=array<uint16_t,4>;
using Profile=vector<int>;
vector<Tup> shapes[4];map<Tup,int> si[4];vector<array<int,3>> perms;
vector<int> members[M];int sizes[M];
vector<State> states[4];
vector<Mask> boundOptions[4][MAXS];
vector<vector<int>> balances[D+1];
int rowperm[6][64];
map<tuple<int,int,Mask>,Basis> embmemo;
Tup norm(const Tup&t,int n){Tup out{};int name[4]={},next=1;for(int i=0;i<n;i++){int x=t[i];if(!name[x])name[x]=next++;out[i]=name[x];}return out;}
int xortup(const Tup&t,int n){int x=0;for(int i=0;i<n;i++)x^=t[i];return x;}
void enumtuples(int n,int i,Tup&t,set<Tup>&s){if(i==n){s.insert(norm(t,n));return;}for(int c=1;c<=3;c++){t[i]=c;enumtuples(n,i+1,t,s);}}
vector<int> permfor(const Tup&s,const Tup&t,int n){vector<int>o;for(int j=0;j<6;j++){bool ok=true;for(int i=0;i<n;i++)if(perms[j][s[i]-1]!=t[i])ok=false;if(ok)o.push_back(j);}return o;}
int packed(const Tup&t,int n,int mask){int r=0;for(int j=0;j<n;j++)r|=t[j]<<(2*members[mask][j]);return r;}
void balrec(int n,int x,vector<int>&v){if((int)v.size()==n){if(x==0)balances[n].push_back(v);return;}for(int a=1;a<=3;a++){v.push_back(a);balrec(n,x^a,v);v.pop_back();}}
struct Rel{int i;array<int,D-1> j,q;int add;auto operator<=>(const Rel&)const=default;};
struct TableKey {array<int,D-1> q;int add;auto operator<=>(const TableKey&)const=default;};
struct Table{TableKey key;unordered_map<uint64_t,int> memo;};
struct Co{Profile ms;int d,wp;array<int,D-1>wc;vector<pair<Rel,int>> rels;vector<Table> tabs;};
void alignrec(Rel&r,const vector<vector<int>>&qs,int at,set<Rel>&out){if(at==(int)qs.size()){out.insert(r);return;}for(int x:qs[at]){r.q[at]=x;alignrec(r,qs,at+1,out);}}
void enumrel(const Profile&ms,const vector<int>&gs,int at,array<array<int,G>,D>&bygroup,set<Rel>&out){int d=ms.size();if(at<(int)gs.size()){int g=gs[at];vector<int>occ;for(int i=0;i<d;i++)if(ms[i]&(1<<g))occ.push_back(i);assert(occ.size()>=2);for(auto&q:balances[occ.size()]){for(int j=0;j<(int)occ.size();j++)bygroup[occ[j]][g]=q[j];enumrel(ms,gs,at+1,bygroup,out);}return;}
 array<Tup,D>t{},s{};array<int,D>is{};for(int i=0;i<d;i++){int n=sizes[ms[i]];for(int j=0;j<n;j++)t[i][j]=bygroup[i][members[ms[i]][j]];s[i]=norm(t[i],n);is[i]=si[n].at(s[i]);}if(t[0]!=s[0])return;Rel r{};r.i=is[0];r.add=xortup(t[0],sizes[ms[0]])?0:packed(t[0],sizes[ms[0]],ms[0]);vector<vector<int>>qs;for(int i=1;i<d;i++){r.j[i-1]=is[i];qs.push_back(permfor(s[i],t[i],sizes[ms[i]]));}alignrec(r,qs,0,out);
}
Basis embbasis(int m,int perm,Mask s){auto key=tuple{m,perm,s};auto it=embmemo.find(key);if(it!=embmemo.end())return it->second;int w=sizes[m],q=1<<(2*(w-1));Basis b{};Mask span=1;int k=0;for(int x=1;x<q;x++)if((s&(1<<x))&&!(span&(1<<x))){int z=0;for(int j=0;j<w-1;j++)z^=(x>>(2*j))&3;int row=rowperm[perm][x|(z<<(2*(w-1)))],r=0;for(int j=0;j<w;j++)r|=((row>>(2*j))&3)<<(2*members[m][j]);b[k++]=r;Mask old=span;for(int a=0;a<q;a++)if(old&(1<<a))span|=1<<(a^x);}assert(span==s);embmemo[key]=b;return b;}
bool adjoin(array<uint16_t,2*G>&e,int x){while(x){int i=31-__builtin_clz(x);if(e[i])x^=e[i];else{e[i]=x;return true;}}return false;}
int compute(const Co&co,const TableKey&k,const array<Mask,D-1>&a){array<uint16_t,2*G>e{};for(int i=0;i<co.d-1;i++)for(int x:embbasis(co.ms[i+1],k.q[i],a[i]))if(x&&!adjoin(e,x))return -1;if(k.add&&!adjoin(e,k.add))return -1;Mask s=1;int shortmask=(1<<(2*(co.wp-1)))-1,q=1<<(2*(co.wp-1));for(int i=0;i<2*co.wp;i++)if(e[i]){int x=e[i]&shortmask;assert(x);Mask old=s;for(int j=0;j<q;j++)if(old&(1<<j))s|=1<<(x^j);}return s;}
int lookup(Co&co,int tab,const array<Mask,D-1>&a){auto&t=co.tabs[tab];uint64_t key=0;for(int i=0;i<co.d-1;i++)key|=uint64_t(a[i])<<(16*i);auto it=t.memo.find(key);if(it!=t.memo.end())return it->second;int z=compute(co,t.key,a);t.memo.emplace(key,z);return z;}
void addbound(vector<Mask>&v,Mask x){for(Mask a:v)if((a&x)==a)return;v.erase(remove_if(v.begin(),v.end(),[&](Mask a){return (a&x)==x;}),v.end());v.push_back(x);}
bool weaker(const State&a,const State&b,int w){for(int i=0;i<(int)shapes[w].size();i++)for(Mask x:a[i]){bool ok=false;for(Mask y:b[i])if((x&y)==y){ok=true;break;}if(!ok)return false;}return true;}
void choices(Co&co,int tab,const Rel&r,const array<const State*,D-1>&cs,int i,array<Mask,D-1>&a,vector<Mask>&out){if(i==co.d-1){int z=lookup(co,tab,a);if(z>=0)addbound(out,z);return;}for(auto x:(*cs[i])[r.j[i]]){a[i]=x;choices(co,tab,r,cs,i+1,a,out);}}
bool covers(const State&z,int w){for(auto&s:states[w])if(weaker(s,z,w))return true;return false;}
bool transfer(Co&co,const array<const State*,D-1>&cs,State&z){for(auto&[r,t]:co.rels){auto&v=z[r.i];if(v.size()==1&&v[0]==1)continue;array<Mask,D-1>a{};choices(co,t,r,cs,0,a,v);}return covers(z,co.wp);}
// All 18 final width-three states, recorded by literal subspace bitmasks.
void load3(){vector<vector<vector<Mask>>> raw={
 {{},{1},{1},{},{513}},{{},{1},{},{1},{513}},{{},{},{1},{1},{513}},
 {{1},{1},{65,129},{65,16385},{513}},{{1},{2049,16385},{1},{65,16385},{513}},{{1},{2049,16385},{65,129},{1},{513}},
 {{1},{129,513,2049},{129,2049,8193},{1},{8721,17025}},{{1},{65,8193,16385},{1},{2049,8193,16385},{2565,17025}},
 {{1},{1},{65,513,16385},{65,129,513},{17025,33345}},{{1},{1},{65,513,2049},{65,513,8193},{2565,8721}},
 {{1},{129,8193,16385},{1},{513,8193,16385},{8721,33345}},{{1},{129,2049,8193},{129,513,2049},{1},{2565,33345}},
 {{1},{129,2049,16385},{65,129,2049},{1},{8721,17025}},{{1},{65,129,2049},{129,2049,16385},{1},{2565,8721,33345}},
 {{1},{2049,8193,16385},{1},{65,8193,16385},{2565,17025}},{{1},{513,8193,16385},{1},{129,8193,16385},{2565,8721,33345}},
 {{1},{1},{65,129,513},{65,513,16385},{17025,33345}},{{1},{1},{65,513,8193},{65,513,2049},{2565,8721,33345}}};
 State leaf{};leaf[0]={1};states[1]={leaf};State two{};two[1]={1};states[2]={two};for(auto&s:raw){State st{};for(int i=0;i<5;i++)st[i]=s[i];states[3].push_back(st);}
}
void genprofiles(int d,int at,const vector<int>&types,array<int,D>&rem,vector<int>&gs,const vector<int>&splits,set<Profile>&profiles,long long&raw,long long&irred){if(at==(int)types.size()){for(int i=0;i<d;i++)if(rem[i]==3)return;raw++;for(int s:splits){int n=0;for(int g:gs)if((g&s)&&(g&~s))n++;if(n<=3)return;}irred++;vector<int>perm(d);for(int i=0;i<d;i++)perm[i]=i;do{vector<int>t;for(int g:gs){int u=0;for(int i=0;i<d;i++)if(g&(1<<i))u|=1<<perm[i];t.push_back(u);}sort(t.begin(),t.end());if(t<gs)return;}while(next_permutation(perm.begin()+1,perm.end()));vector<int>order;for(int i=0;i<(int)gs.size();i++)if(gs[i]&1)order.push_back(i);for(int i=0;i<(int)gs.size();i++)if(!(gs[i]&1))order.push_back(i);Profile ms(d);for(int i=0;i<(int)order.size();i++)for(int j=0;j<d;j++)if(gs[order[i]]&(1<<j))ms[j]|=1<<i;sort(ms.begin()+1,ms.end());profiles.insert(ms);return;}
 int t=types[at],n=3;for(int i=0;i<d;i++)if(t&(1<<i))n=min(n,rem[i]);for(int k=0;k<=n;k++){genprofiles(d,at+1,types,rem,gs,splits,profiles,raw,irred);if(k<n){gs.push_back(t);for(int i=0;i<d;i++)if(t&(1<<i))rem[i]--;}}for(int k=0;k<n;k++){gs.pop_back();for(int i=0;i<d;i++)if(t&(1<<i))rem[i]++;}}
Co makeco(Profile ms){Co co;co.ms=ms;co.d=ms.size();co.wp=sizes[ms[0]];int u=ms[0];for(int i=1;i<co.d;i++){co.wc[i-1]=sizes[ms[i]];u|=ms[i];}set<Rel>out;array<array<int,G>,D>bygroup{};enumrel(ms,members[u],0,bygroup,out);assert(!out.empty());map<TableKey,int>ti;for(auto&r:out){TableKey k{r.q,r.add};if(!ti.contains(k)){ti[k]=co.tabs.size();co.tabs.push_back({k,{}});}co.rels.push_back({r,ti[k]});}return co;}
void printstate(const State&s,int w){for(int i=0;i<(int)shapes[w].size();i++){cerr<<" [";for(int j:s[i])cerr<<j<<",";cerr<<"]";}cerr<<endl;}
// Each successful local witness covers a Cartesian product of child-state indices.
struct Cover {
 int wp,d,nlast,prefix;array<int,D-1> ns{};
 vector<pair<int,Mask>> targets;vector<vector<uint32_t>> words;
 vector<set<array<uint32_t,D-1>>> seen;
 vector<vector<int>> parentreq;
 vector<vector<pair<Mask,uint32_t>>> opts[D-1];
 vector<uint32_t> allmask;
 long long witnesses=0,marks=0;
 Cover(const Co&co):wp(co.wp),d(co.d),prefix(1){
  for(int i=0;i<d-1;i++){ns[i]=states[co.wc[i]].size();if(i<d-2)prefix*=ns[i];}
  nlast=ns[d-2];allmask.resize(prefix,(1u<<nlast)-1);
  for(auto&s:states[wp]){vector<int>req;for(int j=0;j<(int)shapes[wp].size();j++)for(Mask b:s[j]){pair<int,Mask> t{j,b};auto it=find(targets.begin(),targets.end(),t);int k;if(it==targets.end()){k=targets.size();targets.push_back(t);words.emplace_back(prefix,0);seen.emplace_back();}else k=it-targets.begin();req.push_back(k);}parentreq.push_back(req);}
  for(int i=0;i<d-1;i++){int w=co.wc[i];for(int j=0;j<(int)shapes[w].size();j++){set<Mask> bs;for(auto&s:states[w])for(Mask b:s[j])bs.insert(b);vector<pair<Mask,uint32_t>> q;for(Mask b:bs){uint32_t u=0;for(int k=0;k<ns[i];k++)for(Mask a:states[w][k][j])if((a&b)==a){u|=1u<<k;break;}assert(u);q.push_back({b,u});}opts[i].push_back(q);}}
 }
 void paintrec(vector<uint32_t>&v,const array<uint32_t,D-1>&a,int i,int ind){if(i==d-2){v[ind]|=a[i];return;}for(uint32_t x=a[i];x;x&=x-1)paintrec(v,a,i+1,ind*ns[i]+__builtin_ctz(x));}
 void paint(int shape,Mask sub,const array<uint32_t,D-1>&a){for(int j=0;j<(int)targets.size();j++)if(targets[j].first==shape&&(sub&targets[j].second)==sub){if(!seen[j].insert(a).second)continue;paintrec(words[j],a,0,0);marks++;}}
 bool complete()const{for(int i=0;i<prefix;i++){uint32_t u=0;for(auto&req:parentreq){uint32_t v=allmask[i];for(int j:req){v&=words[j][i];if(!v)break;}u|=v;if(u==allmask[i])break;}if(u!=allmask[i])return false;}return true;}
 long long countmissing()const{long long n=0;for(int i=0;i<prefix;i++){uint32_t u=0;for(auto&req:parentreq){uint32_t v=allmask[i];for(int j:req)v&=words[j][i];u|=v;if(u==allmask[i])break;}n+=__builtin_popcount(allmask[i]&~u);}return n;}
 void rec(Co&co,const Rel&r,int tab,int i,array<Mask,D-1>&a,array<uint32_t,D-1>&m){if(i==d-1){witnesses++;int s=lookup(co,tab,a);if(s>=0)paint(r.i,s,m);return;}for(auto [b,u]:opts[i][r.j[i]]){a[i]=b;m[i]=u;rec(co,r,tab,i+1,a,m);}}
 long long run(Co&co){int i=0;for(auto&[r,t]:co.rels){array<Mask,D-1>a{};array<uint32_t,D-1>m{};rec(co,r,t,0,a,m);if(++i%64==0&&complete())return 0;}return countmissing();}
 long long total()const{return (long long)prefix*nlast;}
};
void checksymmetry(){long long checks=0;for(int w=1;w<=3;w++){vector<int>p(w);for(int i=0;i<w;i++)p[i]=i;do{for(auto&s:states[w]){State z{};for(int i=0;i<(int)shapes[w].size();i++){Tup t{};for(int j=0;j<w;j++)t[j]=shapes[w][i][p[j]];Tup q=norm(t,w);int k=si[w].at(q),perm=permfor(t,q,w).at(0);for(Mask b:s[i]){Mask r=0;for(int x=0;x<(1<<(2*(w-1)));x++)if(b&(1<<x)){int last=0;for(int j=0;j<w-1;j++)last^=(x>>(2*j))&3;int full=x|(last<<(2*(w-1))),u=0;for(int j=0;j<w;j++)u|=((full>>(2*p[j]))&3)<<(2*j);u=rowperm[perm][u];r|=1<<(u&((1<<(2*(w-1)))-1));}addbound(z[k],r);}}assert(covers(z,w));checks++;}}while(next_permutation(p.begin(),p.end()));}cout<<"coordinate symmetry "<<checks<<" checks"<<endl;}
int main(int argc,char**argv){int maxd=argc>1?atoi(argv[1]):D;assert(3<=maxd&&maxd<=D);int lo=argc>2?atoi(argv[2]):1,hi=argc>3?atoi(argv[3]):1000000000;auto start=chrono::steady_clock::now();array<int,3>p{1,2,3};do{perms.push_back(p);}while(next_permutation(p.begin(),p.end()));for(int i=0;i<6;i++)for(int x=0;x<64;x++){int y=0;for(int g=0;g<W;g++){int a=(x>>(2*g))&3;if(a)y|=perms[i][a-1]<<(2*g);}rowperm[i][x]=y;}for(int m=1;m<M;m++){for(int g=0;g<G;g++)if(m&(1<<g))members[m].push_back(g);sizes[m]=members[m].size();}for(int w=1;w<=3;w++){set<Tup>s;Tup t{};enumtuples(w,0,t,s);for(auto x:s){si[w][x]=shapes[w].size();shapes[w].push_back(x);}}for(int n=2;n<=maxd;n++){vector<int>v;balrec(n,0,v);}load3();checksymmetry();
 for(int d=argc>2?maxd:3;d<=maxd;d++){vector<int>types,splits;for(int x=1;x<(1<<d);x++){int n=__builtin_popcount(x);if(n>=2)types.push_back(x);if(2<=n&&n<=d-2&&x<(x^((1<<d)-1)))splits.push_back(x);}set<Profile>ps;array<int,D>rem;rem.fill(3);vector<int>gs;long long raw=0,irred=0;genprofiles(d,0,types,rem,gs,splits,ps,raw,irred);cout<<"degree "<<d<<" raw "<<raw<<" irreducible "<<irred<<" ordered profiles "<<ps.size()<<endl;long long tests=0,fails=0,rels=0;int i=0;for(auto&m:ps){i++;if(i<lo||i>hi)continue;Co co=makeco(m);rels+=co.rels.size();Cover cv(co);long long bad=cv.run(co);tests+=cv.total();fails+=bad;if(d>=5||bad){cout<<"profile "<<i<<"/"<<ps.size()<<" masks";for(int x:m)cout<<" "<<x;cout<<" rels "<<co.rels.size()<<" witnesses "<<cv.witnesses<<" marks "<<cv.marks<<" fails "<<bad<<" total tests "<<tests<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}if(bad)return 1;}cout<<"degree "<<d<<" CLOSED "<<tests<<" tests "<<rels<<" rels "<<fails<<" failures seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}
}
