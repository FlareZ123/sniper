#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
#include <unordered_map>
using namespace std;
using M=unsigned;using State=array<M,4>;
const State init={7,56,448,3584};
int pc(M x){return __builtin_popcount(x);} bool sub(M x,M y){return (x&y)==x;}
struct K{vector<M> lines,bases;};
struct Move{int i,j;M a,b,t,u;};
int cap=6,goal;bool forbidden(M t,const K&k){for(auto l:k.lines)if(sub(t,l))return true;return false;}
bool known(M t,const K&k){return find(k.bases.begin(),k.bases.end(),t)!=k.bases.end();}
bool dep(K &k,M t){if(known(t,k))return false;for(int i=0;i<(int)k.lines.size();){if(pc(t&k.lines[i])>=2){t|=k.lines[i];k.lines.erase(k.lines.begin()+i);i=0;}else ++i;}if(pc(t)>cap)return false;for(auto b:k.bases)if(sub(b,t))return false;k.lines.push_back(t);return true;}
long long nodes=0,branches=0,leaves=0,hard[20]={},search_count=0;
int cls(K&k){M B=goal,A=7;vector<M>ds,bs;
if(A&B){if(pc(A&B)==1){
for(int d=1;d<4;d++)if(pc(init[d]&B)==2)for(M l:k.lines)if(sub((A&~B)|(init[d]&~B),l)){
 bool tight=true;for(int u=1;u<4;u++)if(u!=d&&pc(l&init[u])<2)tight=false;if(tight)return 6;
}
for(int i=1;i<4;i++)for(int j=i+1;j<4;j++)if(pc(init[i]&B)==1&&pc(init[j]&B)==1){
if(forbidden((A&~B)|(init[i]&~B)|(init[j]&~B),k))return 4;
for(M l:k.lines)if(sub(A&~B,l)&&((sub(init[i]&~B,l)&&pc(l&(init[j]&~B))>=1)||(sub(init[j]&~B,l)&&pc(l&(init[i]&~B))>=1))){int u=6-i-j;if(pc(l&init[u])>=2)return 7;}
for(M l:k.lines)if(pc(l&(A&~B))>=1&&sub((init[i]&~B)|(init[j]&~B),l)){int u=6-i-j;if(pc(l&init[u])>=2)return 8;}
}}return 0;}for(int i=1;i<4;i++)if(init[i]&B)ds.push_back(init[i]&~B);for(M x=B;x;x&=x-1)bs.push_back(x&-x);
if(ds.size()==3)for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)for(M pair:{3u,5u,6u})if(forbidden(pair|ds[i]|ds[j],k))return 5;
if(ds.size()==3)for(M a:{1u,2u,4u})if(all_of(ds.begin(),ds.end(),[&](M d){return forbidden(d|a,k);}))return 1;
array<M,3> as={1,2,4};do{if(forbidden(as[0]|(B^bs[0]),k)&&forbidden(as[1]|(B^bs[1]),k)&&forbidden(as[2]|(B^bs[2]),k))return 2;}while(next_permutation(as.begin(),as.end()));
if(ds.size()==2)for(M pair:{3u,5u,6u})if(forbidden(pair|ds[0]|ds[1],k))return 3;
return 0;}
struct C{Move m;int score;};
vector<Move> path;int mode=0;unordered_map<uint64_t,int> seen;int stat[4096];
int st(M x,const K&k){int &r=stat[x];if(r>=0)return r;if(forbidden(x,k))return r=0;if(known(x,k))return r=1;K kk=k;return r=dep(kk,x)?2:1;}
bool dfs(State&s,int rem,const K&k){++search_count;int lb=3-pc(s[0]&goal);if(lb==0)return true;if(rem<lb||!rem)return false;
State canon=s;sort(canon.begin()+1,canon.end());uint64_t key=canon[0]|((uint64_t)canon[1]<<12)|((uint64_t)canon[2]<<24)|((uint64_t)canon[3]<<36);auto it=seen.find(key);if(it!=seen.end()&&it->second>=rem)return false;seen[key]=rem;
vector<C> cand;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){if(i&&rem==lb)continue;for(M x=s[i];x;x&=x-1)for(M y=s[j];y;y&=y-1){M a=x&-x,b=y&-y,t=s[i]^a^b,u=s[j]^a^b;int nl=i?lb:3-pc(t&goal);if(nl>=rem||((mode==2)&&nl>=lb)||((mode==1)&&nl>lb))continue;int p=st(t,k),q=st(u,k);if(!p||!q||(mode==3&&(p==2||q==2)))continue;cand.push_back({{i,j,a,b,t,u},12*(lb-nl)-3*((p==2)+(q==2))+(i==0)});}}
stable_sort(cand.begin(),cand.end(),[](C a,C b){return a.score>b.score;});for(auto c:cand){auto m=c.m;auto t=s[m.i],u=s[m.j];s[m.i]=m.t;s[m.j]=m.u;path.push_back(m);if(dfs(s,rem-1,k))return true;path.pop_back();s[m.i]=t;s[m.j]=u;}return false;}
ofstream cert;long long neg=0;
bool solve(K k){++nodes;int h=cls(k);if(h){++hard[h];++leaves;cert.put(char(255));return true;}fill(begin(stat),end(stat),-1);bool found=false;for(int m:{3,2,1,0}){mode=m;for(int d=3-pc(init[0]&goal);d<=3;d++){seen.clear();path.clear();State s=init;if(dfs(s,d,k)){found=true;break;}}if(found)break;}if(!found){cerr<<"NEG "<<goal<<" lines ";for(M l:k.lines)cerr<<l<<",";cerr<<" bases ";for(M b:k.bases)cerr<<b<<",";cerr<<"\n";++neg;return false;}
vector<Move> p=path;cert.put(char(p.size()));for(auto m:p){cert.put(char((m.i<<4)|m.j));cert.put(char(__builtin_ctz(m.a)));cert.put(char(__builtin_ctz(m.b)));}
int kids=0;vector<M> tested;for(auto m:p)for(M t:{m.t,m.u}){if(find(tested.begin(),tested.end(),t)!=tested.end())continue;tested.push_back(t);if(known(t,k))continue;K kk=k;if(dep(kk,t)){++kids;++branches;if(!solve(kk))return false;}k.bases.push_back(t);}if(!kids)++leaves;return true;}
int main(int argc,char**argv){if(argc>1)cap=atoi(argv[1]);cert.open("classify.bin",ios::binary);for(int g:{25,73,56,88,584}){goal=g;K k;for(auto b:init)k.bases.push_back(b);k.bases.push_back(goal);bool r=solve(k);cout<<"root "<<g<<" "<<r<<" nodes="<<nodes<<" branches="<<branches<<" leaves="<<leaves<<" hard="<<hard[1]<<","<<hard[2]<<","<<hard[3]<<","<<hard[4]<<","<<hard[5]<<","<<hard[6]<<","<<hard[7]<<","<<hard[8]<<" search_count="<<search_count<<endl;if(!r)return 1;}return 0;}
