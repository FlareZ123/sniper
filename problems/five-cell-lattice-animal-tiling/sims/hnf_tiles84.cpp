// Exact periodic tilings by 5-cell lattice animals, rotations only.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t;
struct P{int x,y; bool operator<(const P&o) const {return x<o.x||(x==o.x&&y<o.y);} bool operator==(const P&o)const{return x==o.x&&y==o.y;}};
using A5=array<P,5>;
P tr(P p,int g){if(g>=4)p.x=-p.x;for(int j=0;j<g%4;++j)p={-p.y,p.x};return p;}
A5 normalize(A5 a){int x=a[0].x,y=a[0].y;for(auto p:a){x=min(x,p.x);y=min(y,p.y);}for(auto&p:a){p.x-=x;p.y-=y;}sort(a.begin(),a.end());return a;}
A5 transform(A5 a,int g){for(auto&p:a)p=tr(p,g);return normalize(a);}
int mod(int x,int a){int r=x%a;return r<0?r+a:r;}
struct L{int a,b,c;int n()const{return a*c;}int id(P p)const{int y=mod(p.y,c);int q=(p.y-y)/c;return y*a+mod(p.x-q*b,a);}};
// Canonical HNF under C4. The 180-degree transform preserves every subgroup.
bool canonical(L l){
  int d=l.n();int aa=0,bb=0,cc=0;
  for(int x=1;x<=d;++x)if(l.id({0,-x})==0){aa=x;break;}
  cc=d/aa;
  for(int x=0;x<aa;++x)if(l.id({cc,-x})==0){bb=x;break;}
  return array<int,3>{l.a,l.b,l.c}<=array<int,3>{aa,bb,cc};
}
struct Placement{U mask;int g,tx,ty;};
struct Solver{
 L l;int maxnodes; int nodes=0; bool abort=false; U full;vector<Placement> pl;vector<vector<int>> inc;vector<int> chosen;unordered_set<U> fail;
 Solver(L l_,int maxnodes_):l(l_),maxnodes(maxnodes_),full(l.n()==64?~0ULL:((1ULL<<l.n())-1)),inc(l.n()){}
 bool dfs(U s){if(s==full)return true;if(++nodes>maxnodes){abort=true;return false;}if(fail.count(s))return false;int best=-1,nopt=1000000;U todo=full^s;
  while(todo){int x=__builtin_ctzll(todo);todo&=todo-1;int cnt=0;for(int i:inc[x])if(!(pl[i].mask&s)){if(++cnt>=nopt)break;}if(cnt<nopt){nopt=cnt;best=x;if(cnt==0){fail.insert(s);return false;}if(cnt==1)break;}}
  for(int i:inc[best])if(!(pl[i].mask&s)){chosen.push_back(i);if(dfs(s|pl[i].mask))return true;chosen.pop_back();if(abort)return false;}
  fail.insert(s);return false;
 }
 bool solve(const A5&a,int gs){unordered_set<U> masks;vector<int> first;for(int g=0;g<gs;++g){A5 b=transform(a,g);U z=0;for(auto p:b)z|=1ULL<<l.id(p);if(__builtin_popcountll(z)!=5)continue;
    for(int y=0;y<l.c;++y)for(int x=0;x<l.a;++x){U m=0;for(auto p:b)m|=1ULL<<l.id({p.x+x,p.y+y});if(masks.insert(m).second){int i=pl.size();pl.push_back({m,g,x,y});for(U k=m;k;k&=k-1)inc[__builtin_ctzll(k)].push_back(i);if(x==0&&y==0)first.push_back(i);}else if(x==0&&y==0){for(int i=0;i<(int)pl.size();++i)if(pl[i].mask==m){first.push_back(i);break;}}}
  }
  if(first.empty())return false;
  for(int i:first){chosen={i};if(dfs(pl[i].mask))return true;if(abort)return false;}
  return false;
 }
};
int main(int argc,char**argv){int side=argc>1?atoi(argv[1]):4,maxd=argc>2?atoi(argv[2]):40,limit=argc>3?atoi(argv[3]):10000,gs=argc>4?atoi(argv[4]):4;string prefix=argc>5?argv[5]:"/tmp/tiles";
 if(side<3||side>16||maxd<5||maxd>60||limit<=0||(gs!=4&&gs!=8))return 2;
 vector<L>ls;for(int d=5;d<=maxd;d+=5)for(int a=1;a<=d;++a)if(d%a==0)for(int b=0;b<a;++b){L l{a,b,d/a};if(canonical(l))ls.push_back(l);}
 vector<P>pts;for(int x=0;x<side;++x)for(int y=0;y<side;++y)pts.push_back({x,y});int N=pts.size();uint64_t cnt=0,good=0,bad=0,aborts=0,totalnodes=0;array<uint64_t,13> hist{};ofstream cert(prefix+".tsv"),fail(prefix+".fail");if(!cert||!fail)return 2;auto start=chrono::steady_clock::now();
 int starti=argc>6?atoi(argv[6]):0, endi=argc>7?atoi(argv[7]):side;
 if(starti<0||endi<starti||endi>side)return 2;
 for(int i=starti;i<min(N,endi);++i)for(int j=i+1;j<N;++j)for(int k=j+1;k<N;++k)for(int m=k+1;m<N;++m)for(int n=m+1;n<N;++n){A5 a={pts[i],pts[j],pts[k],pts[m],pts[n]};if(normalize(a)!=a)continue;bool canon=true;for(int g=1;g<8;++g)if(transform(a,g)<a){canon=false;break;}if(!canon)continue;++cnt;bool ok=false;
  for(auto l:ls){Solver s(l,limit);if(s.solve(a,gs)){++good;++hist[l.n()/5];ok=true;for(auto p:a)cert<<p.x<<","<<p.y<<" ";cert<<"\t"<<l.a<<","<<l.b<<","<<l.c<<"\t";for(int j:s.chosen){auto p=s.pl[j];cert<<p.g<<","<<p.tx<<","<<p.ty<<" ";}cert<<"\n";break;}if(s.abort)++aborts;totalnodes+=s.nodes;}
  if(!ok){++bad;for(auto p:a)fail<<p.x<<","<<p.y<<" ";fail<<"\n";fail.flush();}
  if(cnt%1000==0)cerr<<"progress "<<cnt<<" good="<<good<<" bad="<<bad<<" secs="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 }
 cerr<<"side="<<side<<" gs="<<gs<<" maxd="<<maxd<<" lattices="<<ls.size()<<" classes="<<cnt<<" good="<<good<<" bad="<<bad<<" nodes="<<totalnodes<<" aborts="<<aborts<<"\n";for(int i=1;i<=maxd/5;++i)if(hist[i])cerr<<"area "<<5*i<<": "<<hist[i]<<"\n";
}
