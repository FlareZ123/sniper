// Exact enumeration of near-maximal tree-insertion orders, including duplicate parents.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <unordered_set>
#include <set>
#include <vector>
using namespace std;
constexpr int MAX=20;
using Tree=vector<uint32_t>;
string rooted(const Tree&t,int v,int p){vector<string> a;for(uint32_t b=t[v];b;b&=b-1){int w=__builtin_ctz(b);if(w!=p)a.push_back(rooted(t,w,v));}sort(a.begin(),a.end());string s="(";for(auto&x:a)s+=x;return s+")";}
string canon(const Tree&t){int n=t.size();if(n==1)return "()";uint32_t m=(1u<<n)-1;int left=n;while(left>2){uint32_t leaves=0;for(uint32_t b=m;b;b&=b-1){int v=__builtin_ctz(b);if(__builtin_popcount(t[v]&m)<=1)leaves|=1u<<v;}assert(leaves);m^=leaves;left-=__builtin_popcount(leaves);}int v=__builtin_ctz(m);string a=rooted(t,v,-1);m&=m-1;if(m){string b=rooted(t,__builtin_ctz(m),-1);if(b<a)a=b;}return a;}
int U,R,TARGET,base;
long long treesPassing,orders,rootchoices,systems;int D[MAX][MAX];uint32_t bucket[MAX][MAX];int16_t P[1<<MAX];int attach[MAX],distq[MAX],ecc[MAX];
set<vector<int>> saved;
void emitExpanded(const Tree&t,const vector<int>&as,const vector<int>&qs){orders++;
 int total=0;for(int q:qs)total+=q;
 for(int v=0;v<U;v++)if(base+total+D[v][as[0]]>=TARGET){rootchoices++;vector<int> out;out.push_back(U);out.push_back(R);out.push_back(v);out.push_back(base+total+D[v][as[0]]);for(auto a:t)out.push_back(a);for(int a:as)out.push_back(a);for(int q:qs)out.push_back(q);saved.insert(out);}
}
void expand(const Tree&t,int m,int j,vector<int>&as,vector<int>&qs){if((int)as.size()==R){if(j==m)emitExpanded(t,as,qs);return;}if(j<m){as.push_back(attach[j]);if(j)qs.push_back(distq[j]);expand(t,m,j+1,as,qs);if(j)qs.pop_back();as.pop_back();}if(j>0&&(int)as.size()+m-j<R){for(int i=0;i<j;i++){as.push_back(attach[i]);qs.push_back(0);expand(t,m,j,as,qs);qs.pop_back();as.pop_back();}}}
int distinct;
void emit(const Tree&t,int m){vector<int> as,qs;expand(t,m,0,as,qs);}
void rec(const Tree&t,int mask,int k,int add){if(base+add+P[mask]<TARGET)return;
 if(k==1){attach[0]=__builtin_ctz((unsigned)mask);emit(t,distinct);return;}
 for(int b=mask;b;b&=b-1){int v=__builtin_ctz((unsigned)b),r=mask^(1<<v),q=1;while(!(bucket[v][q]&r))q++;if(base+add+q+P[r]<TARGET)continue;attach[k-1]=v;distq[k-1]=q;rec(t,r,k-1,add+q);}}
void eval(const vector<Tree>&ts,int n,int N,int threshold){U=n;R=N-n;TARGET=threshold;base=2*N-U-1;int M=min(U,R);vector<vector<int>> masks(M+1);for(int m=1;m<(1<<n);m++){int c=__builtin_popcount((unsigned)m);if(c<=M)masks[c].push_back(m);}treesPassing=orders=rootchoices=0;saved.clear();int maximum=-1;for(const Tree&t:ts){for(int u=0;u<n;u++)for(int v=0;v<n;v++)D[u][v]=(u==v?0:((t[u]>>v&1)?1:100));for(int k=0;k<n;k++)for(int u=0;u<n;u++)for(int v=0;v<n;v++)D[u][v]=min(D[u][v],D[u][k]+D[k][v]);for(int u=0;u<n;u++){ecc[u]=0;for(int q=0;q<MAX;q++)bucket[u][q]=0;for(int v=0;v<n;v++)if(u!=v){bucket[u][D[u][v]]|=1u<<v;ecc[u]=max(ecc[u],D[u][v]);}P[1<<u]=ecc[u];}for(int c=2;c<=M;c++)for(int m:masks[c]){int z=-1;for(int b=m;b;b&=b-1){int v=__builtin_ctz((unsigned)b),r=m^(1<<v),q=1;while(!(bucket[v][q]&r))q++;z=max(z,P[r]+q);}assert(z>=0);P[m]=z;}bool found=false;for(distinct=1;distinct<=M;distinct++)for(int m:masks[distinct]){maximum=max(maximum,base+P[m]);if(base+P[m]>=TARGET){found=true;rec(t,m,distinct,0);}}treesPassing+=found;}
 cerr<<"u "<<n<<" trees "<<ts.size()<<" absolute "<<maximum<<" passing "<<treesPassing<<" orders "<<orders<<" rootchoices "<<rootchoices<<" systems "<<saved.size()<<endl;for(auto &z:saved){for(int v:z)cout<<v<<" ";cout<<"\n";}cout.flush();}
int main(int argc,char**argv){assert(argc==3);int lim=stoi(argv[1]),threshold=stoi(argv[2]);vector<Tree> ts(1,Tree(1,0));for(int n=1;n<=lim;n++){eval(ts,n,20,threshold);if(n==lim)break;vector<Tree> next;unordered_set<string> seen;for(const Tree&t:ts)for(int v=0;v<n;v++){Tree x=t;x[v]|=1u<<n;x.push_back(1u<<v);string s=canon(x);if(seen.insert(s).second)next.push_back(move(x));}ts.swap(next);}}
