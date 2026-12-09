#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <set>
#include <vector>
using namespace std;
using Mask=uint32_t;
Mask bit(int i){return Mask(1)<<i;}
int pc(Mask m){return __builtin_popcount(m);}
struct Graph{int n;vector<vector<int>> w;explicit Graph(int n):n(n),w(n,vector<int>(n)){};void edge(int i,int j,int c){w[i][j]=w[j][i]=c;}};
vector<Mask> forts(const Graph&g){
 vector<Mask> one(g.n),heavy(g.n);
 for(int i=0;i<g.n;i++)for(int j=0;j<g.n;j++)if(g.w[i][j]==1)one[i]|=bit(j);else if(g.w[i][j]>1)heavy[i]|=bit(j);
 vector<Mask> ms(bit(g.n)-1);iota(ms.begin(),ms.end(),1);sort(ms.begin(),ms.end(),[](Mask a,Mask b){return pc(a)!=pc(b)?pc(a)<pc(b):a<b;});
 vector<Mask> f;
 for(Mask m:ms){bool ok=true;for(Mask s:f)if((s&m)==s){ok=false;break;}if(!ok)continue;for(int i=0;i<g.n;i++)if(!(m&bit(i))&&!(m&heavy[i])&&pc(m&one[i])==1){ok=false;break;}if(ok)f.push_back(m);}
 return f;
}
int zf(const Graph&g){
 vector<Mask> one(g.n),heavy(g.n);for(int i=0;i<g.n;i++)for(int j=0;j<g.n;j++)if(g.w[i][j]==1)one[i]|=bit(j);else if(g.w[i][j]>1)heavy[i]|=bit(j);
 vector<Mask> ms(bit(g.n));iota(ms.begin(),ms.end(),0);sort(ms.begin(),ms.end(),[](Mask a,Mask b){return pc(a)!=pc(b)?pc(a)<pc(b):a<b;});
 for(Mask m:ms){Mask b=m;while(1){Mask prev=b;for(int i=0;i<g.n;i++)if((b&bit(i))&&!(heavy[i]&~b)&&pc(one[i]&~b)==1)b|=one[i]&~b;if(b==prev)break;}if(b==bit(g.n)-1)return pc(m);}assert(false);return -1;
}
int to_weight(const Graph&g,int u,Mask m){int z=0;for(int i=0;i<g.n;i++)if(m&bit(i))z+=g.w[u][i];return z;}
struct Stats{uint64_t cases=0,fortsG=0,fortsH=0,dirty=0,repair=0,pure=0,eq3=0,eq2=0;};
void test(const Graph&core,int d,int t,Stats& st){
 // For d=1 remove core vertex 0; for d=2 merge core vertices 0,1.
 int m=core.n;assert(m>=d&&d>=1&&d<=2&&t>=2);
 Graph g(m+t),h(m-1);
 for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)g.edge(i,j,core.w[i][j]);
 for(int a=m;a<m+t;a++)for(int u=0;u<d;u++)g.edge(a,u,1);
 if(d==1){for(int i=1;i<m;i++)for(int j=i+1;j<m;j++)h.edge(i-1,j-1,core.w[i][j]);}
 else {for(int i=2;i<m;i++){h.edge(0,i-1,min(2,core.w[0][i]+core.w[1][i]));for(int j=i+1;j<m;j++)h.edge(i-1,j-1,core.w[i][j]);}}
 auto fg=forts(g),fh=forts(h);set<Mask> gset(fg.begin(),fg.end()),hset(fh.begin(),fh.end());
 auto project=[&](Mask F){return (d==1?0:Mask((F&3)!=0))|((F&(bit(m)-1)&~(bit(d)-1))>>1);};
 auto expand=[&](Mask F){return (d==1?0:((F&1)?3:0))|((F&~(d==1?0:1))<<1);};
 Mask A=(bit(m+t)-1)^(bit(m)-1);int D=0,R=0,X=0,paired=0;
 set<Mask> expected;
 for(int a=m;a<m+t;a++)for(int b=a+1;b<m+t;b++)expected.insert(bit(a)|bit(b));
 for(Mask F:fh){Mask Y=expand(F);bool dirty=false;if(d==1)dirty=(to_weight(core,0,Y)==1);else if(!(F&1))dirty=(to_weight(core,0,Y)==1||to_weight(core,1,Y)==1);
  if(dirty){D++;for(int a=m;a<m+t;a++)expected.insert(Y|bit(a));}else expected.insert(Y);
 }
 for(Mask F:fg){int ca=pc(F&A);if(ca>=2){assert(ca==2&&F==(F&A));paired++;continue;}if(ca==1)X++;Mask P=project(F);assert(P);bool contains=false;for(Mask Y:fh)if((Y&P)==Y){contains=true;break;}assert(contains);if(!hset.count(P)){R++;assert(!expected.count(F));}else assert(expected.count(F));}
 for(Mask F:expected)assert(gset.count(F));assert(paired==t*(t-1)/2);
 assert(fg.size()==fh.size()+paired+(t-1)*D+R);
 assert((X==0)==(D==0&&R==0));
 int zg=zf(g),zh=zf(h);assert(zg==zh+t-1);
 assert(3*(int)fg.size()-g.n>=3*(int)fh.size()-h.n);
 assert(2*(int)fg.size()+zg-g.n>=2*(int)fh.size()+zh-h.n);
 st.cases++;st.fortsG+=fg.size();st.fortsH+=fh.size();st.dirty+=D;st.repair+=R;st.pure+=X==0;
 st.eq3+=3*(int)fg.size()-g.n==3*(int)fh.size()-h.n;st.eq2+=2*(int)fg.size()+zg-g.n==2*(int)fh.size()+zh-h.n;
}
void print(const char* label,int m,int d,int t,Stats s){cout<<label<<" core="<<m<<" d="<<d<<" t="<<t<<" cases="<<s.cases<<" fortsG="<<s.fortsG<<" fortsH="<<s.fortsH<<" dirty="<<s.dirty<<" repair="<<s.repair<<" pure="<<s.pure<<" equal3="<<s.eq3<<" equal2Z="<<s.eq2<<" PASS\n";}
int main(int argc,char**argv){int maxm=argc>1?stoi(argv[1]):5;assert(maxm>=1&&maxm<=5);
 for(int m=1;m<=maxm;m++)for(int d=1;d<=min(m,2);d++)for(int t=2;t<=(m<=4?4:3);t++){
  vector<pair<int,int>> es;for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)es.push_back({i,j});uint64_t N=1;for(auto e:es)N*=3;Stats st;
  for(uint64_t a=0;a<N;a++){Graph g(m);auto k=a;for(auto [i,j]:es){g.edge(i,j,k%3);k/=3;}test(g,d,t,st);}print("exact",m,d,t,st);
 }
 mt19937 rng(490212);for(int m=6;m<=9;m++)for(int d=1;d<=2;d++)for(int t=2;t<=3;t++){Stats st;for(int k=0;k<200;k++){Graph g(m);for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)g.edge(i,j,rng()%3);test(g,d,t,st);}print("seeded",m,d,t,st);}
}
