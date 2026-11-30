#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
constexpr int MAXN=20;
struct Graph {
 int n; array<array<unsigned char,MAXN>,MAXN> a{};
 Graph(int n=0):n(n){}
 void add(int u,int v,int d=1){a[u][v]+=d;a[v][u]+=d;}
 vector<pair<int,int>> edges()const{vector<pair<int,int>> e;for(int u=0;u<n;u++)for(int v=u;v<n;v++)for(int k=0;k<a[u][v]/(1+(u==v));k++)e.emplace_back(u,v);return e;}
 bool simple()const{for(int i=0;i<n;i++){if(a[i][i])return false;for(int j=0;j<i;j++)if(a[i][j]>1)return false;}return true;}
 void check()const{for(int i=0;i<n;i++){int d=0;for(int j=0;j<n;j++){assert(a[i][j]==a[j][i]);d+=a[i][j];}assert(d==3);assert(a[i][i]%2==0);}}
};
using Part=vector<vector<int>>;
void refine(Graph const& g,Part& p){
 for(;;){Part q;for(auto const& cell:p){if(cell.size()==1){q.push_back(cell);continue;}map<array<unsigned char,MAXN>,vector<int>> groups;for(int v:cell){array<unsigned char,MAXN>s{};for(int i=0;i<(int)p.size();i++)for(int w:p[i])s[i]+=g.a[v][w];groups[s].push_back(v);}for(auto& [key,vs]:groups)q.push_back(move(vs));}if(q.size()==p.size())return;p=move(q);}
}
void ir(Graph const&g,Part p,string&best){
 refine(g,p);if((int)p.size()==g.n){string c;for(int i=0;i<g.n;i++)for(int j=0;j<=i;j++)c+=char('0'+g.a[p[i][0]][p[j][0]]);if(best.empty()||c<best)best=move(c);return;}
 int k=-1;for(int i=0;i<(int)p.size();i++)if(p[i].size()>1&&(k<0||p[i].size()<p[k].size()))k=i;
 for(int v:p[k]){Part q=p;vector<int> rest;for(int w:p[k])if(w!=v)rest.push_back(w);q[k]={v};q.insert(q.begin()+k+1,move(rest));ir(g,move(q),best);}
}
string canon(Graph const&g){vector<int> v(g.n);iota(v.begin(),v.end(),0);string s;ir(g,{v},s);return s;}
Graph decode(string const&s,int n){Graph g(n);int k=0;for(int i=0;i<n;i++)for(int j=0;j<=i;j++)g.a[i][j]=g.a[j][i]=s[k++]-'0';return g;}
bool connected(Graph const&g,int skip1=-1,int skip2=-1){uint32_t seen=0,front=0;for(int i=0;i<g.n;i++)if(i!=skip1&&i!=skip2){front=1U<<i;break;}seen=front;while(front){int i=__builtin_ctz(front);front&=front-1;for(int j=0;j<g.n;j++)if(j!=skip1&&j!=skip2&&g.a[i][j]&&!(seen>>j&1)){seen|=1U<<j;front|=1U<<j;}}return __builtin_popcount(seen)==g.n-(skip1>=0)-(skip2>=0);}
bool three(Graph const&g){if(!g.simple())return false;for(int u=0;u<g.n;u++)for(int v=u+1;v<g.n;v++)if(!connected(g,u,v))return false;return true;}
Graph grow(Graph const&g,pair<int,int>e,pair<int,int>f,int op){Graph h=g;int u=g.n,v=u+1;h.n+=2;auto [a,b]=e;h.add(a,b,-1);if(op==0){auto [c,d]=f;h.add(c,d,-1);h.add(a,u);h.add(b,u);h.add(c,v);h.add(d,v);h.add(u,v);}else if(op==1){h.add(a,u);h.add(u,v,2);h.add(v,b);}else{h.add(a,u);h.add(b,u);h.add(u,v);h.add(v,v);}h.check();return h;}
void writefile(set<string>const&all,int n,string const&name){ofstream o(name+to_string(n)+".txt");int ct=0,th=0;for(auto&s:all){Graph g=decode(s,n);if(!g.simple())continue;assert(connected(g));ct++;th+=three(g);o<<s<<'\n';}cerr<<"n="<<n<<" classes="<<all.size()<<" simple="<<ct<<" three="<<th<<endl;}
int main(int argc,char**argv){bool onlythree=string(argv[1])=="three";int lim=stoi(argv[2]);set<string>cur;if(onlythree){Graph k(4);for(int i=0;i<4;i++)for(int j=0;j<i;j++)k.add(i,j);cur.insert(canon(k));}else{Graph x(2),y(2);x.add(0,1,3);y.add(0,1);y.add(0,0);y.add(1,1);cur.insert(canon(x));cur.insert(canon(y));}int n=onlythree?4:2;string prefix=onlythree?"three":"all";writefile(cur,n,prefix);for(;n<lim;n+=2){set<string>next;long long tries=0;for(auto&s:cur){Graph g=decode(s,n);auto e=g.edges();for(int i=0;i<(int)e.size();i++){if(i&&e[i]==e[i-1])continue;if(!onlythree){for(int op:{1,2}){Graph h=grow(g,e[i],{},op);next.insert(canon(h));tries++;}}for(int j=i+1;j<(int)e.size();j++){if(j>i+1&&e[j]==e[j-1])continue;Graph h=grow(g,e[i],e[j],0);if(onlythree&&!three(h))continue;next.insert(canon(h));tries++;}}}cerr<<"tries="<<tries<<' ';writefile(next,n+2,prefix);cur=move(next);}}
