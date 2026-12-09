#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <random>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;using U=uint32_t;using H=uint64_t;
static mt19937_64 rng(20261203);H coeff[32][32];
struct Tree{
 int n,cap,budget;vector<vector<int>>adj;vector<U>cuts;int dist[24][24]{};U terminals=0,all=0;vector<int>centers,c;
 long long configs=0,cheapPairs=0,isoSkip=0,hashes=0;unordered_map<string,vector<H>>groups;unordered_map<H,string>canonical;unordered_map<H,H>fh;
 Tree(int n,int cap,int budget):n(n),cap(cap),budget(budget),adj(n),c(n){all=(1u<<n)-1;}
 U dfs(int v,int p){U s=1u<<v;for(int u:adj[v])if(u!=p){U a=dfs(u,v);cuts.push_back(a);s|=a;}return s;}
 void dd(int r,int v,int p,int d){dist[r][v]=d;for(int u:adj[v])if(u!=p)dd(r,u,v,d+1);}
 void init(){dfs(0,-1);int best=n;for(int v=0;v<n;v++){if(adj[v].size()==1)terminals|=1u<<v;dd(v,v,-1,0);int h=*max_element(dist[v],dist[v]+n);if(h<best){best=h;centers.clear();}if(h==best)centers.push_back(v);}}
 int digit(H code,int v){return (code>>(2*v))&3;}
 string canonroot(int v,int p,H code){vector<string>a;for(int u:adj[v])if(u!=p)a.push_back(canonroot(u,v,code));sort(a.begin(),a.end());string s="(";s+='0'+digit(code,v);for(auto &x:a)s+=x;return s+")";}
 string canon(H code){string s;for(int v:centers){string t=canonroot(v,-1,code);if(s.empty()||t<s)s=t;}return s;}
 string cheap(int k){array<unsigned char,64>s{};s[0]=k;for(int v=0;v<n;v++)s[1+c[v]]++;for(U A:cuts){int a=0;for(U x=A;x;x&=x-1)a+=c[__builtin_ctz(x)];s[8+min(a,k-a)]++;}for(int v=0;v<n;v++)if(c[v]){s[32]+=c[v]*(c[v]-1)/2;for(int u=0;u<v;u++)if(c[u])s[32+dist[v][u]]+=c[v]*c[u];}return string((char*)s.data(),s.size());}
 H full_hash(H code){vector<int>vs,cs,base;int end=1;for(int v=0;v<n;v++)if(int a=digit(code,v)){vs.push_back(v);cs.push_back(a);base.push_back(end);end*=a+1;}int k=vs.size();U whole=(1u<<k)-1;vector<U>sc;for(U cut:cuts){U a=0;for(int i=0;i<k;i++)if(cut&(1u<<vs[i]))a|=1u<<i;sc.push_back(a);}vector<int>lens(1u<<k);for(U x=1;x<lens.size();x++){int z=0;for(U a:sc)if((x&a)&&(x&(whole^a)))z++;lens[x]=z;}vector<U>mask(end);vector<unsigned char>sum(end);vector<H>f(end);f[0]=1;for(int x=1;x<end;x++){int z=x;U m=0;int t=0;for(int i=0;i<k;i++){int a=z%(cs[i]+1);z/=cs[i]+1;if(a)m|=1u<<i;t+=a;}mask[x]=m;sum[x]=t;}for(int x=0;x<end;x++){int z=x;for(int i=0;i<k;i++){int a=z%(cs[i]+1);z/=cs[i]+1;if(a<cs[i]){int y=x+base[i];f[y]+=f[x]*H(cs[i]-a)*coeff[sum[x]][lens[mask[y]]-lens[mask[x]]];}}}return f[end-1];}
 void check(int k,H code){configs++;auto &group=groups[cheap(k)];if(group.empty()){group.push_back(code);return;}string s=canon(code);for(H other:group){auto it=canonical.find(other);if(it==canonical.end())it=canonical.emplace(other,canon(other)).first;if(it->second==s){isoSkip++;return;}}canonical.emplace(code,s);for(H other:group){cheapPairs++;auto a=fh.find(other);if(a==fh.end()){a=fh.emplace(other,full_hash(other)).first;hashes++;}auto b=fh.find(code);if(b==fh.end()){b=fh.emplace(code,full_hash(code)).first;hashes++;}if(a->second==b->second){cout<<"HASH MATCH m="<<n<<" codes="<<other<<","<<code<<" edges=";for(int v=0;v<n;v++)for(int u:adj[v])if(v<u)cout<<v<<","<<u<<";";cout<<" hash="<<a->second<<endl;}}group.push_back(code);}
 void enumerate(int v,int k,H code){if(v==n){check(k,code);return;}int low=(terminals>>v)&1;int remaining=__builtin_popcount(terminals&(~((1u<<(v+1))-1)));for(int a=low;a<=cap&&k+a+remaining<=budget;a++){c[v]=a;enumerate(v+1,k+a,code|(H(a)<<(2*v)));}}
};
int main(int argc,char**argv){int cap=argc>1?stoi(argv[1]):2,budget=argc>2?stoi(argv[2]):14;if(cap<1||cap>3||budget>20)return 2;for(auto &row:coeff)for(H &x:row)x=rng()|1;int n,prev=0;long long trees=0,configs=0,cheapPairs=0,isoSkip=0,hashes=0;auto report=[&](){if(prev)cerr<<"m="<<prev<<" cap="<<cap<<" budget="<<budget<<" trees="<<trees<<" configs="<<configs<<" cheap_inequivalent_pairs="<<cheapPairs<<" iso_skips="<<isoSkip<<" exact_hashes="<<hashes<<"\n";};while(cin>>n){if(n!=prev){report();prev=n;trees=configs=cheapPairs=isoSkip=hashes=0;}Tree T(n,cap,budget);for(int i=1;i<n;i++){int a,b;cin>>a>>b;T.adj[a].push_back(b);T.adj[b].push_back(a);}T.init();trees++;T.enumerate(0,0,0);configs+=T.configs;cheapPairs+=T.cheapPairs;isoSkip+=T.isoSkip;hashes+=T.hashes;}report();}
