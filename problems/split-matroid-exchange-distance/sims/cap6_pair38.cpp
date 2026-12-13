// Positive literal-certificate constructor for the all-hard cap-six pair lemma.
// The separate set-based verifier is the proof checker; search pruning is not
// a mathematical assumption. Rebuild with g++ -O3 -std=c++20.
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
 vector<int8_t> status;
 struct Key{State s;bool operator==(const Key&q)const{return s==q.s;}};struct Hash{size_t operator()(const Key&x)const{uint64_t h=0x9e3779b97f4a7c15ULL;for(M a:x.s)h^=a+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
 unordered_map<Key,int,Hash> memo;
 Solver(int s,int t):k(max({5,s+1,t+1})),n(0){n=3*k;for(int i=0;i<k;i++)init[i]=7u<<(3*i);T[0]=(1u<<6)|(1u<<9)|(1u<<(3*s+2));T[1]=(1u<<0)|(1u<<12)|(1u<<(3*t+2));L={ (1u<<0)|(1u<<1)|(1u<<7)|(1u<<8)|(1u<<10)|(1u<<11),(1u<<1)|(1u<<2)|(1u<<3)|(1u<<4)|(1u<<13)|(1u<<14)};status.resize(n*(n-1)*(n-2)/6);}
 bool forbidden(M t,const K&x)const{for(M l:x.lines)if(sub(t,l))return true;return false;}
 bool known(M t,const K&x)const{return std::find(x.bases.begin(),x.bases.end(),t)!=x.bases.end();}
 bool impossible(M l,const K&x)const{
   if(pc(l)>6)return true;for(M b:x.bases)if(sub(b,l))return true;
   int rows=0;bool xp=false,yp=false;for(int i=0;i<k;i++)if(l&init[i]){++rows;xp|=pc(l&init[i])>=2;}
   for(int i=0;i<2;i++)yp|=pc(l&T[i])>=2;
   if(xp&&yp)return true;
   if(xp&&(rows>3||pc(l)==6&&rows!=3))return true;
   if(yp&&pc(l)==6)for(int i=0;i<2;i++)if(pc(l&T[i])==1)return true;
   return false;
 }
 bool adddep(const K&x,M t,K&y)const{if(known(t,x))return false;y=x;M z=t;for(int i=0;i<(int)y.lines.size();)if(pc(z&y.lines[i])>=2){z|=y.lines[i];y.lines.erase(y.lines.begin()+i);i=0;}else ++i;
   if(impossible(z,y))return false;y.lines.push_back(z);
   // Count only mutually incompatible forced subsets as distinct actual lines.
   auto distinct=[&](M a,M b){M u=a|b;if(pc(u)>6)return true;for(M basis:y.bases)if(sub(basis,u))return true;return false;};
   for(int side=0;side<2;side++){
     int nr=side?2:k;const State &R=side?T:init;vector<M> F;
     for(M l:y.lines){bool member=false;for(int i=0;i<nr;i++)member|=pc(l&R[i])>=2;if(member)F.push_back(l);}
     auto clique=[&](const vector<M>&v,int size){
       if(size==2){for(size_t a=0;a<v.size();a++)for(size_t b=a+1;b<v.size();b++)if(distinct(v[a],v[b]))return true;}
       if(size==3||size==4)for(size_t a=0;a<v.size();a++)for(size_t b=a+1;b<v.size();b++)if(distinct(v[a],v[b]))for(size_t c=b+1;c<v.size();c++)if(distinct(v[a],v[c])&&distinct(v[b],v[c])){if(size==3)return true;for(size_t d=c+1;d<v.size();d++)if(distinct(v[a],v[d])&&distinct(v[b],v[d])&&distinct(v[c],v[d]))return true;}
       return false;};
     for(int p=0;p<n;p++){vector<M> v;for(M l:F)if(l&(1u<<p))v.push_back(l);if(clique(v,3))return false;}
     for(int i=0;i<nr;i++){
       vector<M> v;for(M l:F)if(l&R[i])v.push_back(l);if(clique(v,4))return false;
       for(int j=i+1;j<nr;j++){vector<M>w;for(M l:v)if(l&R[j])w.push_back(l);if(clique(w,2))return false;}
     }
   }
   for(int i=0;i<2;i++)for(int side=0;side<2;side++){
     M a=side?T[i]:init[i],b=side?init[i]:T[i];int blocked=0;
     for(M l:y.lines)if(pc(l&a)>=2&&(l&b))++blocked;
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
 bool run(){K x;x.lines=L;for(int i=0;i<k;i++)x.bases.push_back(init[i]);x.bases.push_back(T[0]);x.bases.push_back(T[1]);for(M l:L)assert(!impossible(l,x));return solve(x);}
};
int main(int argc,char**argv){vector<pair<int,int>>ps={{0,1},{0,5},{1,5},{4,1},{4,5},{5,1},{5,6}};int start=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):ps.size();ofstream f("pair6.bin",ios::binary);for(int i=start;i<end;i++){auto[s,t]=ps[i];Solver a(s,t);a.cert=&f;bool ok=false;auto st=chrono::steady_clock::now();try{ok=a.run();}catch(int){cerr<<"LIMIT\n";}cout<<"root "<<i<<" "<<s<<","<<t<<" "<<ok<<" nodes="<<a.nodes<<" branches="<<a.branches<<" leaves="<<a.leaves<<" search="<<a.search<<" known="<<a.knownpaths<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<endl;if(!ok)return 1;}return 0;}
