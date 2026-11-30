// Exact maximum lengths for all-residue p=13, q=40,42,44,47.
// g++ -O3 -std=c++17 allres-block.cpp -o allres-block
// ./allres-block 40 42 44 47
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstring>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using Count=uint64_t;
bool suffix_ok(const string&s){int n=s.size();for(int d=1;2*d<=n;d++)if(s[n-1]==s[n-1-d]&&memcmp(s.data()+n-2*d,s.data()+n-d,d)==0)return false;return true;}
// a,b are each square-free. An offending square of half-length d crosses
// boundary n=|a|; its d consecutive equalities include n-1 or n-d.
bool join_ok(const string&a,const string&b){int n=a.size();string s=a+b;int m=s.size();for(int d=1;2*d<=m;d++){int anchors[]={n-d,n-1};for(int z:anchors){if(z<0||z+d>=m||s[z]!=s[z+d])continue;int cnt=1,i=z-1;while(i>=0&&cnt<d&&s[i]==s[i+d]){--i;++cnt;}i=z+1;while(i+d<m&&cnt<d&&s[i]==s[i+d]){++i;++cnt;}if(cnt>=d)return false;}}return true;}
vector<string>P;int compose[6][6],rel[6][6];
string perm(string w,int p){for(char&c:w)c=P[p][c-'0'];return w;}
// Memoization modulo simultaneous alphabet permutation; no approximate hash test.
struct Cache{unordered_map<string,int> ids;vector<string> words;vector<uint8_t>memo;size_t m=0;
 int id(const string&s){string t=s,inv="xxx",p="";for(char c:s)if(inv[c-'0']=='x'){inv[c-'0']='0'+p.size();p+=c;}for(char c='0';c<='2';c++)if(inv[c-'0']=='x'){inv[c-'0']='0'+p.size();p+=c;}for(char&c:t)c=inv[c-'0'];auto[it,fresh]=ids.emplace(t,ids.size());if(fresh)for(int j=0;j<6;j++)words.push_back(perm(t,j));int pi=find(P.begin(),P.end(),p)-P.begin();return it->second*6+pi;}
 void init(){m=words.size();memo.resize((m/6)*m);}
 bool ok(int a,int b){int ar=a/6,br=b/6*6+rel[a%6][b%6];auto&x=memo[ar*m+br];if(!x)x=join_ok(words[ar*6],words[br])?2:1;return x==2;}
};
struct Expect{int q,blocks,maxblocks,longest,tail;Count prefixes,edges,paths,tailnodes;};
struct Solver{
 Expect ex;int q,L;array<string,15>s;vector<array<string,15>>W;vector<vector<int>>adj;Count prefixes=0,edges=0,paths=0,tailnodes=0;int depthmax=0,tailmax=0;vector<int>path;vector<vector<int>>longest;string witness;
 Solver(Expect e):ex(e),q(e.q),L(13*q){}
 void push(char c){int n=s[14].size();s[14]+=c;s[n%13]+=c;if(n%q==0)s[13]+=c;}
 void pop(){int n=s[14].size()-1;s[14].pop_back();s[n%13].pop_back();if(n%q==0)s[13].pop_back();}
 bool valid_last(){int n=s[14].size()-1;return suffix_ok(s[14])&&suffix_ok(s[n%13])&&(n%q||suffix_ok(s[13]));}
 void gen(){++prefixes;int n=s[14].size();if(n==L){for(int p=0;p<6;p++){array<string,15>t;for(int k=0;k<15;k++)t[k]=perm(s[k],p);W.push_back(move(t));}return;}for(char c='0';c<='2';c++){if(n==0&&c!='0')continue;if(n==1&&c!='1')continue;push(c);if(valid_last())gen();pop();}}
 void graph(){int N=W.size();adj.resize(N);array<Cache,14>cache;vector<array<int,14>>ids(N);for(int u=0;u<N;u++)for(int k=0;k<14;k++)ids[u][k]=cache[k].id(W[u][k]);for(auto&c:cache)c.init();for(int u=0;u<N;u+=6)for(int v=0;v<N;v++){if(!cache[13].ok(ids[u][13],ids[v][13]))continue;bool pass=true;for(int k=0;k<13;k++)if(!cache[k].ok(ids[u][k],ids[v][k])){pass=false;break;}if(!pass||!join_ok(W[u][14],W[v][14]))continue;++edges;for(int p=0;p<6;p++)adj[u+p].push_back(v/6*6+compose[p][v%6]);}}
 void dfs(int u){++paths;path.push_back(u);int d=path.size();if(d>ex.maxblocks)throw runtime_error("claimed block bound false");if(d>depthmax){depthmax=d;longest.clear();}if(d==depthmax)longest.push_back(path);for(int v:adj[u]){bool pass=true;for(int k=13;k>=0;k--)if(!join_ok(s[k],W[v][k])){pass=false;break;}if(!pass||!join_ok(s[14],W[v][14]))continue;for(int k=0;k<15;k++)s[k]+=W[v][k];dfs(v);for(int k=0;k<15;k++)s[k].resize(s[k].size()-W[v][k].size());}path.pop_back();}
 void tail(int d){++tailnodes;if(d>ex.tail)throw runtime_error("claimed tail bound false");if(d>tailmax){tailmax=d;witness=s[14];}if(d==L-1)return;for(char c='0';c<='2';c++){push(c);if(valid_last())tail(d+1);pop();}}
 void run(){gen();if(W.size()/6!=size_t(ex.blocks)||prefixes!=ex.prefixes)throw runtime_error("block census mismatch");graph();if(edges!=ex.edges)throw runtime_error("edge census mismatch");for(int u=0;u<int(W.size());u+=6){s=W[u];dfs(u);}if(depthmax!=ex.maxblocks||longest.size()!=size_t(ex.longest)||paths!=ex.paths)throw runtime_error("path census mismatch");for(auto&v:longest){s.fill("");for(int u:v)for(int k=0;k<15;k++)s[k]+=W[u][k];if(witness.empty())witness=s[14];tail(0);}if(tailmax!=ex.tail||tailnodes!=ex.tailnodes)throw runtime_error("tail census mismatch");cout<<q<<" blocks "<<W.size()/6<<" prefixes "<<prefixes<<" edges "<<edges<<" paths "<<paths<<" longest "<<longest.size()<<" maxblocks "<<depthmax<<" tailnodes "<<tailnodes<<" tail "<<tailmax<<" EXACT "<<depthmax*L+tailmax<<endl;ofstream f("witness-13-"+to_string(q)+".txt");f<<witness<<'\n';}
};
int main(int argc,char**argv){string a="012";do P.push_back(a);while(next_permutation(a.begin(),a.end()));for(int i=0;i<6;i++)for(int j=0;j<6;j++){string t,u;for(char c:P[j]){t+=P[i][c-'0'];u+='0'+P[i].find(c);}compose[i][j]=find(P.begin(),P.end(),t)-P.begin();rel[i][j]=find(P.begin(),P.end(),u)-P.begin();}vector<Expect>E={{40,7433,6,3803,440,1659870,27045,218489,400733},{42,35095,4,90022,252,5269172,196692,809725,5948790},{44,6225,7,1878,352,1772940,7346,43530,100461},{47,21084,10,6243,248,4149379,34041,435313,450717}};for(auto e:E){bool run=argc==1;for(int i=1;i<argc;i++)if(stoi(argv[i])==e.q)run=true;if(run)Solver(e).run();}}
