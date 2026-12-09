#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using U=uint64_t;
using Graph=vector<U>;
int pop(U x){return __builtin_popcountll(x);}
int first(U x){return __builtin_ctzll(x);}
void edge(Graph&g,int a,int b){g[a]|=U(1)<<b;g[b]|=U(1)<<a;}
bool cyc=false;
bool baseedge(int i,int j,int m){return !cyc||j==i+1||(i==0&&j==m-1);}
int degree(int m){return cyc?2:m-1;}
Graph target(int m,int c,int b){Graph g(m*c);vector<int> next(m);for(int i=0;i<m;i++)for(int x=0;x<c;x++)for(int y=x+1;y<c;y++)edge(g,i*c+x,i*c+y);for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)if(baseedge(i,j,m))for(int k=0;k<b;k++)edge(g,i*c+next[i]++,j*c+next[j]++);return g;}
// Returns 0 (not a card), 1 (matched-deletion A), 2 (unmatched-deletion B),
// or 3 (the full target if full=true). Each clique is recovered from triangle edges.
int recognize(const Graph&g,U mask,int m,int c,int b,bool full=false){int n=g.size();vector<int> lab(n,-1),sz;U rest=mask;while(rest){int v=first(rest);int idx=sz.size();U comp=U(1)<<v, todo=comp;while(todo){int x=first(todo);todo&=todo-1;U adj=g[x]&mask, unseen=adj&~comp;while(unseen){int y=first(unseen);unseen&=unseen-1;if(g[y]&adj){comp|=U(1)<<y;todo|=U(1)<<y;}}}int size=pop(comp);if(size!=c&&(full||size!=c-1))return 0;for(U it=comp;it;it&=it-1){int x=first(it);if(pop(g[x]&comp)!=size-1)return 0;lab[x]=idx;}sz.push_back(size);rest&=~comp;if((int)sz.size()>m)return 0;}if((int)sz.size()!=m)return 0;int small=-1;for(int i=0;i<m;i++)if(sz[i]==c-1){if(small!=-1)return 0;small=i;}if(!full&&small<0)return 0;vector<vector<int>> mult(m,vector<int>(m));for(U it=mask;it;it&=it-1){int x=first(it),count=0;for(U nb=g[x]&mask;nb;nb&=nb-1){int y=first(nb);if(lab[x]!=lab[y]){if(++count>1)return 0;if(x<y){int a=min(lab[x],lab[y]),q=max(lab[x],lab[y]);mult[a][q]++;}}}}int defects=0;vector<int> deg(m);vector<U> sup(m);for(int i=0;i<m;i++)for(int j=i+1;j<m;j++){int w=mult[i][j];if(cyc&&w==0)continue;if(w!=b){if(!full&&b>0&&w==b-1&&(i==small||j==small))defects++;else return 0;}if(w){deg[i]++;deg[j]++;sup[i]|=U(1)<<j;sup[j]|=U(1)<<i;}}if(cyc){for(int v:deg)if(v!=2)return 0;U seen=1,todo=1;while(todo){int x=first(todo);todo&=todo-1;U fresh=sup[x]&~seen;seen|=fresh;todo|=fresh;}if(pop(seen)!=m)return 0;}if(full)return 3;if(defects==1)return 1;if(defects==0)return 2;return 0;}
Graph remove_vertex(const Graph&g,int v){int n=g.size();Graph h(n-1);for(int i=0;i<n;i++)if(i!=v)for(int j=i+1;j<n;j++)if(j!=v&&(g[i]>>j&1))edge(h,i-(i>v),j-(j>v));return h;}
using P=pair<int,int>;
set<P> maximal(set<P> all){set<P> ans;for(auto p:all){bool dom=false;for(auto q:all)if(p!=q&&p.first<=q.first&&p.second<=q.second){dom=true;break;}if(!dom)ans.insert(p);}return ans;}
set<P> expected(int m,int c,int b){int d=c-degree(m)*b,A=m*(c-d),B=m*d;if(!b)return {{0,c+1}};if(!d)return {{b+1,0}};return maximal({{min(A,max(2*d+2,b+1)),0},{0,min(B,2*b+2)},{b,d+1}});}
void check(int m,int c,int b){int d=c-degree(m)*b,n=m*c;assert(n<63);Graph g=target(m,c,b);U full=(U(1)<<n)-1;assert(recognize(g,full,m,c,b,true)==3);vector<Graph> cards;if(b)cards.push_back(remove_vertex(g,0));if(d)cards.push_back(remove_vertex(g,c-1));set<P> found;long long extensions=0;for(Graph card:cards){assert(recognize(card,(U(1)<<(n-1))-1,m,c,b));for(U neigh=0;neigh<(U(1)<<(n-1));neigh++){Graph h=card;h.push_back(neigh);for(U it=neigh;it;it&=it-1)h[first(it)]|=U(1)<<(n-1);extensions++;if(recognize(h,full,m,c,b,true))continue;int a=0,z=0;for(int v=0;v<n;v++){int type=recognize(h,full^(U(1)<<v),m,c,b);a+=type==1;z+=type==2;}found.insert({min(a,m*(c-d)),min(z,m*d)});}}auto actual=maximal(found),want=expected(m,c,b);cout<<(cyc?"cycle ":"complete ")<<"m="<<m<<" c="<<c<<" b="<<b<<" extensions="<<extensions<<" maxima=";for(auto p:actual)cout<<"("<<p.first<<","<<p.second<<") ";cout<<endl;assert(actual==want);}
int main(){for(int c=4;c<=6;c++)for(int b=0;b<=c/2;b++)check(3,c,b);check(4,4,0);check(4,4,1);cyc=true;check(4,4,2);check(4,5,2);cout<<"PASS\n";}
