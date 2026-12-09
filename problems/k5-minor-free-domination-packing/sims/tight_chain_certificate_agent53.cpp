// Agent 53, 2026-12-04, #1163. Exact finite-invariant checker.
// g++ -O3 -std=c++17 tight_chain_certificate_agent53.cpp -o check && ./check
// Dossier: tight-chain-cover-agent53.md. No randomization, external data or floating point.
// Cover state: selected / unselected covered / unselected uncovered (0/1/2).
// Two-limited states: (selected,partial row load), 5 possibilities per boundary vertex.
// Ordinary packing states: (0,0),(0,1),(1,1). All profiles relative to per-square budgets.
// Annotation codes: subdivided edge 0 empty, 1 marked, 2 forced unmarked, 3 forced marked;
// direct edge 0 unforced, 1 forced at first endpoint, 2 forced at second endpoint.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <tuple>
#include <vector>
using namespace std;
constexpr int INF=1000000;
using Profile=array<int,9>;
using Matrix=array<Profile,9>;
struct Edge{int u,v;bool direct;int mid;};
struct Block{int nt,nv;vector<Edge> edges;vector<int> oldb,newb;vector<unsigned> N; vector<int> paired;};
struct Annot{unsigned marked=0,mandatory=0,children=0;int outkey=0;vector<int> codes;};
int key(bool d,int f1,int f2){return 4*d+2*f1+f2;}
int digit(int s,int j){return j?s%3:s/3;}
string show(const Profile &p){string s;for(int x:p)s+=(x>=INF?"*":to_string(x))+",";return s;}
Block make_block(int type,int din,int dout,int pathmask){
 // type 0 left end, 1 internal square, 2 right end.
 Block b;
 if(type==0){ // H=0,L=1, B=2,D=3,i=4,j=5
   b.nt=6;b.newb={0,1};b.oldb={};
   b.edges={{0,2,0,-1},{2,1,0,-1},{1,3,0,-1},{3,0,0,-1},
     {2,4,bool(pathmask&1),-1},{4,5,bool(pathmask&2),-1},{5,3,bool(pathmask&4),-1}};
 }else if(type==1){ // H=0,L=1 old, H'=2,q=3 new,p=4
   b.nt=5;b.oldb={0,1};b.newb={2,3};
   b.edges={{1,4,bool(din),-1},{0,2,0,-1},{2,4,0,-1},{4,3,0,-1},{3,0,0,-1}};
 }else{ // H=0,L=1 old, p=2, B=3,D=4,i=5,j=6
   b.nt=7;b.oldb={0,1};b.newb={};
   b.edges={{1,2,bool(din),-1},{0,3,0,-1},{3,2,0,-1},{2,4,0,-1},{4,0,0,-1},
     {3,5,bool(pathmask&1),-1},{5,6,bool(pathmask&2),-1},{6,4,bool(pathmask&4),-1}};
 }
 b.nv=b.nt;b.paired.assign(b.nt,0);
 if(type!=2)b.paired[b.newb[1]]=dout;
 for(auto &e:b.edges){if(e.direct){assert(!b.paired[e.u]&&!b.paired[e.v]);b.paired[e.u]=b.paired[e.v]=1;}else e.mid=b.nv++;}
 b.N.resize(b.nv);for(int i=0;i<b.nv;i++)b.N[i]=1u<<i;
 auto add=[&](int u,int v){b.N[u]|=1u<<v;b.N[v]|=1u<<u;};
 for(auto e:b.edges){if(e.direct)add(e.u,e.v);else{add(e.u,e.mid);add(e.mid,e.v);}}
 return b;
}
vector<Annot> annotations(const Block&b,int inputkey,int dout){
 vector<Annot> out;vector<int> used(b.nt),codes;
 if(!b.oldb.empty()){used[b.oldb[0]]=(inputkey>>1)&1;used[b.oldb[1]]=inputkey&1;}
 function<void(int,unsigned,unsigned,unsigned)> rec=[&](int i,unsigned marks,unsigned force,unsigned children){
   if(i==(int)b.edges.size()){
    int outkey=b.newb.empty()?0:key(dout,used[b.newb[0]],used[b.newb[1]]);
    out.push_back({marks,force,children,outkey,codes});return;
   }
   Edge e=b.edges[i];
   for(int c=0;c<(e.direct?3:4);c++){
     bool f=e.direct?c!=0:c>=2;
     if(f&&(used[e.u]||used[e.v]))continue;
     if(!e.direct&&c==1&&!b.paired[e.u]&&!b.paired[e.v])continue;
     if(f){used[e.u]++;used[e.v]++;}
     codes.push_back(c);
     int center=e.direct?(c==1?e.u:e.v):e.mid;
     bool child=f&&(e.direct||c==2||b.paired[e.u]||b.paired[e.v]);
     rec(i+1,marks|(!e.direct&&(c==1||c==3)?(1u<<e.mid):0),force|(f?(1u<<center):0),children|(child?(1u<<center):0));
     codes.pop_back();if(f){used[e.u]--;used[e.v]--;}
   }
 };
 rec(0,(1u<<b.nt)-1,0,0);return out;
}

struct Choice{unsigned sel,dom;int oldsel,oldneed,newstate,cost;};
vector<Choice> choices(const Block &b){
 vector<Choice> v;unsigned oldmask=0;for(int x:b.oldb)oldmask|=1u<<x;
 for(unsigned sel=0;sel<(1u<<b.nv);sel++){
   unsigned dom=0;for(int i=0;i<b.nv;i++)if(sel>>i&1)dom|=b.N[i];
   int os=0,on=0,ns=0;
   for(int x:b.oldb){os=2*os+(sel>>x&1);on=2*on+(!(dom>>x&1));}
   for(int x:b.newb)ns=3*ns+(sel>>x&1?0:(dom>>x&1?1:2));
   v.push_back({sel,dom,os,on,ns,__builtin_popcount(sel&~oldmask)-2});
 }
 return v;
}
Matrix matrix(const Block &b,const Annot&a,const vector<Choice>&v){
 Matrix m;for(auto &p:m)p.fill(INF);
 unsigned boundary=0;for(int x:b.oldb)boundary|=1u<<x;for(int x:b.newb)boundary|=1u<<x;
 unsigned required=a.marked&~boundary;
 for(const auto &c:v){
   if((c.sel&a.mandatory)!=a.mandatory||(c.dom&required)!=required)continue;
   if(b.oldb.empty())m[0][c.newstate]=min(m[0][c.newstate],c.cost);
   else for(int s=0;s<9;s++){
     int so=0,need=0;for(int j=0;j<2;j++){so=2*so+(digit(s,j)==0);need=2*need+(digit(s,j)==2);}
     if(so!=c.oldsel||(c.oldneed&need))continue;
     m[s][c.newstate]=min(m[s][c.newstate],c.cost);
   }
 }
 return m;
}

constexpr int NEG=-INF;
using PProfile=array<int,25>;
using PMatrix=array<PProfile,25>;
int pstate(int sel,int load){assert(load>=sel&&load<=2);return sel?load+2:load;}
int psel(int s){return s>=3;}
int pload(int s){return s>=3?s-2:s;}
PMatrix pmatrix(const Block&b,const Annot&a,int mode){
 PMatrix m;for(auto &p:m)p.fill(NEG);
 vector<unsigned> rows=b.N;unsigned target=a.marked;vector<pair<int,int>> child;
 for(int i=0;i<b.nv;i++)if((a.children>>i&1)&&(mode==0||(mode==1&&i<b.nt)||(mode==2&&i>=b.nt))){int j=b.nv+child.size();child.emplace_back(i,j);target|=1u<<j;rows[i]|=1u<<j;}
 unsigned oldmask=0,boundary=0;for(int x:b.oldb)oldmask|=1u<<x;boundary=oldmask;for(int x:b.newb)boundary|=1u<<x;
 for(unsigned sel=target;;sel=(sel-1)&target){
   bool ok=true;for(auto [p,c]:child)if(mode==0&&(sel>>p&1)&&(sel>>c&1)){ok=false;break;}
   if(ok){
     int load[20];for(int i=0;i<b.nv;i++){load[i]=__builtin_popcount(rows[i]&sel);if(load[i]>2){ok=false;break;}}
     if(ok){
       int ns=0;for(int x:b.newb)ns=5*ns+pstate(sel>>x&1,load[x]);
       int cost=__builtin_popcount(sel&~oldmask)-(b.nt-(int)b.oldb.size());
       if(b.oldb.empty())m[0][ns]=max(m[0][ns],cost);
       else for(int i=0;i<25;i++){
         int s1=i/5,s2=i%5;int x=b.oldb[0],y=b.oldb[1];
         if(psel(s1)!=(int)(sel>>x&1)||psel(s2)!=(int)(sel>>y&1))continue;
         if(pload(s1)+load[x]-psel(s1)>2||pload(s2)+load[y]-psel(s2)>2)continue;
         m[i][ns]=max(m[i][ns],cost);
       }
     }
   }
   if(!sel)break;
 }
 return m;
}
PProfile pcompose(const PProfile&p,const PMatrix&m,int cutoff){PProfile q;q.fill(NEG);for(int i=0;i<25;i++)if(p[i]>NEG)for(int j=0;j<25;j++)if(m[i][j]>NEG)q[j]=max(q[j],p[i]+m[i][j]);for(auto &x:q)if(x< -cutoff)x=NEG;return q;}
bool impossible(const PProfile&p,int key){int dout=key>>2;for(int i=0;i<25;i++)if(p[i]>0&&pload(i%5)+dout<=2)return true;return false;}


using LProfiles=array<PProfile,3>;
using LMatrices=array<PMatrix,3>;
LMatrices lmatrices(const Block&b,const Annot&a){return {pmatrix(b,a,0),pmatrix(b,a,1),pmatrix(b,a,2)};}
LProfiles lcompose(const LProfiles&p,const LMatrices&m,int cutoff){LProfiles q;for(int z=0;z<3;z++)q[z]=pcompose(p[z],m[z],cutoff);return q;}
bool impossible(const LProfiles&p,int key){for(auto &q:p)if(impossible(q,key))return true;return false;}
// Ordinary distance-three packing of the marked W vertices (ignore children).
int rsel(int s){return s==2;}int rload(int s){return s>0;}
Matrix rmatrix(const Block&b,const Annot&a){
 Matrix m;for(auto &p:m)p.fill(NEG);unsigned oldmask=0;for(int x:b.oldb)oldmask|=1u<<x;
 unsigned target=a.marked;
 for(unsigned sel=target;;sel=(sel-1)&target){
   bool ok=true;int load[20];for(int i=0;i<b.nv;i++){load[i]=__builtin_popcount(b.N[i]&sel);if(load[i]>1){ok=false;break;}}
   if(ok){int ns=0;for(int x:b.newb)ns=3*ns+(sel>>x&1?2:load[x]);
     int cost=__builtin_popcount(sel&~oldmask)-1;
     if(b.oldb.empty())m[0][ns]=max(m[0][ns],cost);
     else for(int i=0;i<9;i++){int s1=i/3,s2=i%3,x=b.oldb[0],y=b.oldb[1];
       if(rsel(s1)!=(int)(sel>>x&1)||rsel(s2)!=(int)(sel>>y&1))continue;
       if(rload(s1)+load[x]-rsel(s1)>1||rload(s2)+load[y]-rsel(s2)>1)continue;
       m[i][ns]=max(m[i][ns],cost);
     }
   }
   if(!sel)break;
 }
 return m;
}
Profile rcompose(const Profile&p,const Matrix&m,int cutoff){Profile q;q.fill(NEG);for(int i=0;i<9;i++)if(p[i]>NEG)for(int j=0;j<9;j++)if(m[i][j]>NEG)q[j]=max(q[j],p[i]+m[i][j]);for(auto&x:q){if(x< -cutoff)x=NEG;else if(x>5)x=5;}return q;}
Profile compose(const Profile&p,const Matrix&m){Profile q;q.fill(INF);for(int i=0;i<9;i++)if(p[i]<INF)for(int j=0;j<9;j++)if(m[i][j]<INF)q[j]=min(q[j],p[i]+m[i][j]);return q;}
bool dominates(const Profile&a,const Profile&b){for(int i=0;i<9;i++)if(a[i]<b[i])return false;return true;}

struct Item{Profile p;LProfiles l;Profile r;string trace;};
using Family=array<vector<Item>,8>;
bool worse(const Item&a,const Item&b){if(!dominates(a.p,b.p))return false;for(int z=0;z<3;z++)for(int i=0;i<25;i++)if(a.l[z][i]>b.l[z][i])return false;for(int i=0;i<9;i++)if(a.r[i]>b.r[i])return false;return true;}
bool insert(vector<Item>&v,Item q){for(auto&a:v)if(worse(a,q))return false;v.erase(remove_if(v.begin(),v.end(),[&](const Item&a){return worse(q,a);}),v.end());v.push_back(move(q));return true;}
struct Trans{int key;Matrix m;LMatrices lm;Matrix rm;string trace;};
using Matkey=tuple<int,Matrix,LMatrices,Matrix>;
vector<Trans> trans[8];
vector<Trans> finals[8];
string tr(int type,int d1,int d2,int path,const Annot&a){string s="["+to_string(type)+","+to_string(d1)+","+to_string(d2)+","+to_string(path)+":";for(int c:a.codes)s+=char('0'+c);return s+"]";}
int main(int argc,char**argv){
 constexpr int maxiter=10,cutoff=5; (void)argc;(void)argv;
 Family fam;
 int paths[]={0,1,2,4,5};
 long ann=0;
 for(int d=0;d<2;d++)for(int pm:paths){auto b=make_block(0,0,d,pm);auto v=choices(b);for(auto a:annotations(b,0,d)){ann++;auto m=matrix(b,a,v);auto lm=lmatrices(b,a);auto rm=rmatrix(b,a);LProfiles l;for(int z=0;z<3;z++){l[z]=lm[z][0];for(int&x:l[z])if(x< -cutoff)x=NEG;}if(impossible(l,a.outkey))continue;insert(fam[a.outkey],{m[0],l,rm[0],tr(0,0,d,pm,a)});}}
 cerr<<"initial annotations "<<ann<<" profiles";for(auto &f:fam)cerr<<" "<<f.size();cerr<<"\n";
 for(int k=0;k<8;k++){
   set<Matkey> seen;
   for(int d=0;d<2;d++) {auto b=make_block(1,k>>2,d,0);auto v=choices(b);for(auto a:annotations(b,k,d)){auto m=matrix(b,a,v);auto lm=lmatrices(b,a);auto rm=rmatrix(b,a);if(seen.emplace(a.outkey,m,lm,rm).second)trans[k].push_back({a.outkey,m,lm,rm,tr(1,k>>2,d,0,a)});}}
   seen.clear();
   for(int pm:paths){auto b=make_block(2,k>>2,0,pm);auto v=choices(b);for(auto a:annotations(b,k,0)){auto m=matrix(b,a,v);auto lm=lmatrices(b,a);auto rm=rmatrix(b,a);if(seen.emplace(0,m,lm,rm).second)finals[k].push_back({0,m,lm,rm,tr(2,k>>2,0,pm,a)});}}
   cerr<<"key "<<k<<" trans "<<trans[k].size()<<" finals "<<finals[k].size()<<"\n";
 }
 Family inv=fam;
 for(int iter=0;iter<maxiter;iter++){
   int worst=-INF;string wtrace;int nk=0;long cnt=0,admissible=0;
   for(int k=0;k<8;k++)for(auto &p:inv[k])for(auto &t:finals[k]){cnt++;auto gg=lcompose(p.l,t.lm,cutoff);int gain=max({gg[0][0],gg[1][0],gg[2][0]});if(gain>0||rcompose(p.r,t.rm,cutoff)[0]>2)continue;admissible++;int cost=compose(p.p,t.m)[0];if(cost>worst){worst=cost;wtrace=p.trace+t.trace;nk=k;}}
   cerr<<"iteration "<<iter<<" worst final residual "<<worst<<" profiles";for(auto &f:inv)cerr<<" "<<f.size();cerr<<" tests "<<cnt<<" admissible "<<admissible<<"\n";
   if(worst>3){cout<<"FAIL "<<worst<<" "<<wtrace<<"\n";return 1;}
   Family next=inv;bool changed=false;
   for(int k=0;k<8;k++)for(auto &p:inv[k])for(auto &t:trans[k]){auto l=lcompose(p.l,t.lm,cutoff);if(impossible(l,t.key))continue;if(insert(next[t.key],{compose(p.p,t.m),l,rcompose(p.r,t.rm,cutoff),p.trace+t.trace}))changed=true;}
   inv=move(next);
   if(!changed){cout<<"PASS fixed point at "<<iter<<" worst "<<worst<<"\n";return 0;}
 }
 cout<<"NO FIXED POINT\n";return 1;
}
