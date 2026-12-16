#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;using M=uint32_t;using State=array<M,7>;
int pc(M x){return __builtin_popcount(x);} bool sub(M x,M y){return (x&y)==x;}
struct K{vector<M>lines,bases;};struct Move{int i,j;M a,b,t,u;};struct Candidate{Move m;int score;};
struct Solver{
 int n,k,goal=0,mode=0;State init{},T{};vector<M> L;vector<Move> path;long long nodes=0,branches=0,leaves=0,search=0,knownpaths=0,limit=1000000000;ofstream *cert=nullptr;
 vector<int8_t> status; unordered_map<uint64_t,int> seen; // use exact packed key 7*21 bits? use custom instead
 struct Key{State s;bool operator==(const Key&q)const{return s==q.s;}};struct Hash{size_t operator()(const Key&x)const{uint64_t h=0x9e3779b97f4a7c15ULL;for(M a:x.s)h^=a+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
 unordered_map<Key,int,Hash> memo;
 Solver(int s,int t):k(max({5,s+1,t+1})),n(0){n=3*k;for(int i=0;i<k;i++)init[i]=7u<<(3*i);T[0]=(1u<<6)|(1u<<9)|(1u<<(3*s+2));T[1]=(1u<<0)|(1u<<12)|(1u<<(3*t+2));L={ (1u<<0)|(1u<<1)|(1u<<7)|(1u<<8)|(1u<<10)|(1u<<11),(1u<<1)|(1u<<2)|(1u<<3)|(1u<<4)|(1u<<13)|(1u<<14)};status.resize(n*(n-1)*(n-2)/6);}
 bool forbidden(M t,const K&x)const{for(M l:x.lines)if(sub(t,l))return true;return false;}
 bool known(M t,const K&x)const{return std::find(x.bases.begin(),x.bases.end(),t)!=x.bases.end();}
 bool xtype(M l)const{for(int i=0;i<k;i++)if(pc(l&init[i])>=2)return true;return false;}
 bool ytype(M l)const{for(int i=0;i<2;i++)if(pc(l&T[i])>=2)return true;return false;}
 M freeMask()const{M f=0;for(int i=0;i<k;i++)f|=1u<<(3*i+2);return f;}
 M paired(M l)const{M a=0;for(int i=0;i<k;i++)if(pc(l&init[i])==2)a|=l&init[i];return a;}
 int assigned(M l)const{for(int i=0;i<k;i++)if(sub(init[i]&~freeMask(),l))return i;return -1;}
 bool impossible(M l,const K&x)const{
   if(pc(l)>7)return true;for(M b:x.bases)if(sub(b,l))return true;
   int rows=0,pairs=0,assigns=0;M f=freeMask(),xpairs=0;
   for(int i=0;i<k;i++)if(l&init[i]){++rows;if(pc(l&init[i])==2){++pairs;xpairs|=l&init[i];if(!(l&init[i]&f))++assigns;}}
   bool xp=pairs>0,yp=ytype(l);
   if(xp){
     if(rows>4||assigns>1||(pairs==3&&assigns!=1))return true;
     if(pc(l)==7&&pairs!=3)return true;
     // If the two demanded labels of a target share a source heavy line,
     // at least one must be a singleton, not among its paired points.
     for(int i=0;i<2;i++)if(sub(T[i]&~f,xpairs))return true;
     int a=assigned(l);
     // Choose an outgoing arc 0->1 so the assigned line of the free
     // donor s for target 0 misses the pair-intersection point 1,
     // unless s=0. At most one of the two arcs is excluded: L_s and
     // L_0 are distinct and meet in at most one point.
     int s=__builtin_ctz(T[0]&f)/3;
     if(s!=0&&a==s&&(l&(1u<<1)))return true;
     if(a>=0&&a<2){
       if(l&(T[a]&~f))return true;
       // Shared heavy line's opposite assigned row is disjoint.
       if(yp&&(l&T[a]))return true;
       // Any other paired row's outsider must be in the assigned target.
       for(int i=0;i<k;i++)if(i!=a&&pc(l&init[i])==2&&!sub(init[i]&~l,T[a]))return true;
     }
     if(yp&&pc(l)==7){
       // On a shared seven-line the Y singleton is an X-demanded
       // paired label (all two X-paired free labels and the X singleton
       // must be among Y's three pairs).
       for(int i=0;i<2;i++)if(pc(l&T[i])==1&&((l&T[i]&f)||!(l&T[i]&xpairs)))return true;
     }
   }
   return false;
 }
 bool adddep(const K&x,M t,K&y)const{if(known(t,x))return false;y=x;M z=t;for(int i=0;i<(int)y.lines.size();)if(pc(z&y.lines[i])>=2){z|=y.lines[i];y.lines.erase(y.lines.begin()+i);i=0;}else ++i;
   if(impossible(z,y))return false;y.lines.push_back(z);
   M f=freeMask();
   // Necessary reverse-assignment constraints. A pair-line assigned to
   // Y_i has at most one X_i point. If X_i,Y_i intersect, the shared
   // point is free in both directions, so its assigned line avoids X_i.
   // If the source assigned line meets Y_i, the mixed witness lemma
   // forces the reverse assigned pair to be the two forward demands,
   // with the two source nonfree labels outside that reverse line.
   for(int i=0;i<2;i++){
     bool hit=false;for(M l:y.lines)if(assigned(l)==i&&(l&T[i]))hit=true;
     M req=T[i]&~f;bool common=bool(init[i]&T[i]);
     int blocked=0;for(M l:y.lines)if(pc(l&T[i])>=2){
       bool bad=(l&(init[i]&~f)) || (common&&(l&init[i])) || (xtype(l)&&(l&init[i])) || ((l&init[i])&&!sub(req,l));
       if(hit&&sub(req,l)&&(l&(init[i]&~f)))return false;
       if(hit&&sub(req,l)&&bad)return false;
       if(bad)++blocked;
     }
     if(blocked>=3)return false;
   }
   return true;}
 int st(M t,const K&x){int i=__builtin_ctz(t);M u=t&(t-1);int j=__builtin_ctz(u),h=__builtin_ctz(u&(u-1));int a=h*(h-1)*(h-2)/6+j*(j-1)/2+i;auto &v=status[a];if(v>=0)return v;if(forbidden(t,x))return v=0;if(known(t,x))return v=1;K y;return v=adddep(x,t,y)?2:1;}
 int lower(const State&s)const{int G[7],ng=0;M tg[3]{};M rest=(1u<<n)-1;for(int i=0;i<k;i++)if(goal>>i&1){G[i]=ng;tg[ng++]=T[i];rest&=~T[i];}int out=ng;tg[ng++]=rest;for(int i=0;i<k;i++)if(!(goal>>i&1))G[i]=out;
 int W=0,C2=0,c[3][3]{};for(int i=0;i<k;i++)for(int j=0;j<ng;j++)if(G[i]!=j){int a=pc(s[i]&tg[j]);c[G[i]][j]+=a;W+=a;}for(int i=0;i<ng;i++)for(int j=i+1;j<ng;j++)C2+=min(c[i][j],c[j][i]);return W-C2-(W-2*C2)/3;}
 int matches(const State&s)const{int z=0;for(int i=0;i<2;i++)if(goal>>i&1)z+=pc(s[i]&T[i]);return z;}
 bool dfs(State&s,int rem,const K&x){if(++search>limit)throw 1;int lb=lower(s);if(!lb)return true;if(rem<lb||!rem)return false;
 State canon=s;vector<M> other;for(int i=0;i<k;i++)if(!(goal>>i&1))other.push_back(s[i]);sort(other.begin(),other.end());int z=0;for(int i=0;i<k;i++)if(!(goal>>i&1))canon[i]=other[z++];Key key{canon};auto it=memo.find(key);if(it!=memo.end()&&it->second>=rem)return false;memo[key]=rem;
 vector<Candidate>cand;int old=matches(s);for(int i=0;i<k;i++)for(int j=i+1;j<k;j++){bool involved=(goal>>i&1)||(goal>>j&1);if((mode==2||mode==1||rem==lb)&&!involved)continue;for(M a0=s[i];a0;a0&=a0-1)for(M b0=s[j];b0;b0&=b0-1){M a=a0&-a0,b=b0&-b0,ti=s[i]^a^b,tj=s[j]^a^b;
 s[i]=ti;s[j]=tj;int nl=lower(s),dm=matches(s)-old;s[i]^=a^b;s[j]^=a^b;
 if(nl>=rem||(mode==2&&dm<=0)||(mode==1&&dm<0))continue;int p=st(ti,x),q=st(tj,x);if(!p||!q||(mode==3&&(p==2||q==2)))continue;cand.push_back({{i,j,a,b,ti,tj},12*(lb-nl)+5*dm-3*((p==2)+(q==2))+involved});}}
 stable_sort(cand.begin(),cand.end(),[](auto&a,auto&b){return a.score>b.score;});for(auto c:cand){auto m=c.m;s[m.i]=m.t;s[m.j]=m.u;path.push_back(m);if(dfs(s,rem-1,x))return true;path.pop_back();s[m.i]^=m.a^m.b;s[m.j]^=m.a^m.b;}return false;}
 bool find(const K&x){fill(status.begin(),status.end(),-1);for(int m:{3,2,1,0}){mode=m;for(int g:{1,2,3}){goal=g;for(int d=lower(init);d<=3*pc(goal);d++){memo.clear();path.clear();State s=init;if(dfs(s,d,x)){if(m==3)++knownpaths;return true;}}}}return false;}
 bool solve(K x){++nodes;if(!find(x)){cerr<<"NEG lines=";for(M l:x.lines)cerr<<l<<",";cerr<<" bases=";for(M b:x.bases)cerr<<b<<",";cerr<<"\n";return false;}
 vector<Move>p=path;int g=goal;if(cert){cert->put(char((g<<4)|p.size()));for(auto m:p){cert->put(char((m.i<<4)|m.j));cert->put(char(__builtin_ctz(m.a)));cert->put(char(__builtin_ctz(m.b)));}}
 int kids=0;vector<M>tested;for(auto m:p)for(M t:{m.t,m.u}){if(std::find(tested.begin(),tested.end(),t)!=tested.end())continue;tested.push_back(t);if(known(t,x))continue;K y;if(adddep(x,t,y)){++kids;++branches;if(!solve(y))return false;}x.bases.push_back(t);}if(!kids)++leaves;return true;}
 bool run(){K x;x.lines=L;for(int i=0;i<k;i++)x.bases.push_back(init[i]);x.bases.push_back(T[0]);x.bases.push_back(T[1]);for(M l:L)if(impossible(l,x)){if(cert)cert->put(char(254));return true;}return solve(x);}
};
int main(int argc,char**argv){vector<pair<int,int>>ps;for(int s=0;s<6;s++)for(int t=0;t<7;t++)if(s!=t&&(t<6||s==5))ps.push_back({s,t});int start=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):ps.size();ofstream f("pair7.bin",ios::binary);int fail=0;for(int i=start;i<end;i++){auto[s,t]=ps[i];Solver a(s,t);a.cert=&f;bool ok=false;auto st=chrono::steady_clock::now();try{ok=a.run();}catch(int){cerr<<"LIMIT\n";}cout<<"root "<<i<<" "<<s<<","<<t<<" "<<ok<<" nodes="<<a.nodes<<" branches="<<a.branches<<" leaves="<<a.leaves<<" search="<<a.search<<" known="<<a.knownpaths<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<endl;if(!ok)++fail;}return fail?1:0;}
