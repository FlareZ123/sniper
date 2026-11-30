// Exhaustive unlabeled tree insertion + eccentricity bound.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
constexpr int MAX=22;
using Tree=vector<uint32_t>;
string rooted(const Tree&t,int v,int p){vector<string> a;for(uint32_t b=t[v];b;b&=b-1){int w=__builtin_ctz(b);if(w!=p)a.push_back(rooted(t,w,v));}sort(a.begin(),a.end());string s="(";for(auto&x:a)s+=x;return s+")";}
string canon(const Tree&t){int n=t.size();if(n==1)return "()";uint32_t m=(1u<<n)-1;int left=n;while(left>2){uint32_t leaves=0;for(uint32_t b=m;b;b&=b-1){int v=__builtin_ctz(b);if(__builtin_popcount(t[v]&m)<=1)leaves|=1u<<v;}assert(leaves);m^=leaves;left-=__builtin_popcount(leaves);}int v=__builtin_ctz(m);string a=rooted(t,v,-1);m&=m-1;if(m){string b=rooted(t,__builtin_ctz(m),-1);if(b<a)a=b;}return a;}
void eval(const vector<Tree>&ts,int n,int M){M=min(M,n);vector<vector<int>> masks(M+1);for(int m=1;m<(1<<n);m++){int c=__builtin_popcount((unsigned)m);if(c<=M)masks[c].push_back(m);}vector<int16_t>P(1<<n);int best[MAX]={};long long states=0;for(const Tree&t:ts){int D[MAX][MAX];uint32_t bucket[MAX][MAX]{};for(int u=0;u<n;u++)for(int v=0;v<n;v++)D[u][v]=(u==v?0:((t[u]>>v&1)?1:100));for(int k=0;k<n;k++)for(int u=0;u<n;u++)for(int v=0;v<n;v++)D[u][v]=min(D[u][v],D[u][k]+D[k][v]);for(int u=0;u<n;u++){int ecc=0;for(int v=0;v<n;v++)if(u!=v){bucket[u][D[u][v]]|=1u<<v;ecc=max(ecc,D[u][v]);}P[1<<u]=ecc;best[1]=max(best[1],ecc);}for(int c=2;c<=M;c++)for(int m:masks[c]){int z=-1;for(int b=m;b;b&=b-1){int v=__builtin_ctz((unsigned)b),r=m^(1<<v),q=1;while(!(bucket[v][q]&r))q++;z=max(z,P[r]+q);}assert(z>=0);P[m]=z;best[c]=max(best[c],z);states++;}}
cout<<"u "<<n<<" trees "<<ts.size()<<" states "<<states<<" P";for(int m=1;m<=M;m++)cout<<" "<<best[m];cout<<endl;}
int main(int argc,char**argv){assert(argc==3);int lim=stoi(argv[1]),N=stoi(argv[2]);assert(lim<=MAX&&lim<N);vector<Tree> ts(1,Tree(1,0));for(int n=1;n<=lim;n++){eval(ts,n,N-n);if(n==lim)break;vector<Tree> next;unordered_set<string> seen;for(const Tree&t:ts)for(int v=0;v<n;v++){Tree x=t;x[v]|=1u<<n;x.push_back(1u<<v);string s=canon(x);if(seen.insert(s).second)next.push_back(move(x));}ts.swap(next);}}
