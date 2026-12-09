// Independent exact search for two mass-57 marked complements in AG(3,9).
// g++ -O3 -std=c++17 trajectory30.cpp -o trajectory30
// ./trajectory30 [number of required unmarked row slices (0..7)] [orbit or -1]
#include <algorithm>
#include <array>
#include <cassert>
#include <bitset>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using Mask=__uint128_t;
using Edges=bitset<576>;
struct F { int a,b; }; // a+b*i, i*i=-1
int plusF(int x,int y){return (x%3+y%3)%3+3*((x/3+y/3)%3);}
int minusF(int x,int y){return (x%3+3-y%3)%3+3*((x/3+3-y/3)%3);}
int timesF(int x,int y){return (x%3*(y%3)+2*(x/3)*(y/3))%3+3*((x%3*(y/3)+(x/3)*(y%3))%3);}
int A[9][9],S[9][9],M[9][9],Inv[9];
int addP(int p,int q){return A[p%9][q%9]+9*A[p/9][q/9];}
int mulP(int a,int p){return M[a][p%9]+9*M[a][p/9];}
int interp(int t,int p,int q){return addP(mulP(S[1][t],p),mulP(t,q));}
int label(int d,int p){return d==9?p/9:S[p%9][M[d][p/9]];}
using Perm=array<int,81>;
vector<Perm> linear,trans;
Mask permute(Mask m,const Perm& p){Mask r=0;while(m){int j;uint64_t lo=(uint64_t)m;if(lo)j=__builtin_ctzll(lo);else j=64+__builtin_ctzll((uint64_t)(m>>64));r|=Mask(1)<<p[j];m&=m-1;}return r;}
Mask canon(Mask x){Mask ans=x;for(auto &p:trans)ans=min(ans,permute(x,p));return ans;}
Mask normal(int r){int s=M[r][Inv[S[M[2][r]][1]]],u=M[S[1][r]][Inv[r]];Mask ans=0;for(int y:{0,1,r,s}){int v=y==0?1:y==1?u:S[1][y];for(int x=0;x<9;x++)if(x!=0&&x!=v&&x!=M[2][v])ans|=Mask(1)<<(x+9*y);}return ans;}
vector<int> points(Mask m){vector<int> v;for(int i=0;i<81;i++)if((m>>i)&1)v.push_back(i);return v;}
void setup(){for(int a=0;a<9;a++)for(int b=0;b<9;b++){A[a][b]=plusF(a,b);S[a][b]=minusF(a,b);M[a][b]=timesF(a,b);if(M[a][b]==1)Inv[a]=b;}for(int p=0;p<81;p++){Perm q;for(int j=0;j<81;j++)q[j]=addP(j,p);trans.push_back(q);}for(int a=0;a<9;a++)for(int b=0;b<9;b++)for(int c=0;c<9;c++)for(int d=0;d<9;d++)if(M[a][d]!=M[b][c]){Perm q;for(int p=0;p<81;p++)q[p]=A[M[a][p%9]][M[b][p/9]]+9*A[M[c][p%9]][M[d][p/9]];linear.push_back(q);}assert(linear.size()==5760);}
vector<pair<Mask,Mask>> orbitPairs(){Mask base=canon(normal(3));set<Mask> all;vector<int> stab;for(int j=0;j<(int)linear.size();j++){Mask y=canon(permute(base,linear[j]));all.insert(y);if(y==base)stab.push_back(j);}assert(all.size()==80&&stab.size()==72);for(int r=3;r<9;r++)assert(all.count(canon(normal(r))));vector<pair<Mask,Mask>> result;while(!all.empty()){Mask b=*all.begin();result.push_back({base,b});set<Mask> sub;for(int j:stab)sub.insert(canon(permute(b,linear[j])));for(Mask s:sub)assert(all.erase(s)==1);cerr<<"orbit "<<result.size()-1<<" size "<<sub.size()<<"\n";}assert(result.size()==9);return result;}
struct Solver{
 int pos[576][9]; Edges at[9][81],clash[576],byEnd[2][24];
 vector<Edges> strips[9]; vector<int> p,q;
 int required=127; vector<int> chosen; uint64_t depthNodes[9]={},assignNodes=0,propFail=0;
 Solver(Mask a,Mask b,int mask):p(points(a)),q(points(b)),required(mask){assert(p.size()==24&&q.size()==24);for(int i=0;i<24;i++)for(int j=0;j<24;j++){int e=i*24+j;byEnd[0][i].set(e);byEnd[1][j].set(e);for(int t=0;t<9;t++){pos[e][t]=interp(t,p[i],q[j]);at[t][pos[e][t]].set(e);}}for(int e=0;e<576;e++)for(int t=0;t<9;t++)if(t<2||(required&(1<<(t-2))))clash[e]|=at[t][pos[e][t]];for(int t=2;t<9;t++)if(required&(1<<(t-2))){for(int d=0;d<10;d++){Edges rows[9];for(int j=0;j<81;j++)rows[label(d,j)]|=at[t][j];for(int i=0;i<9;i++)for(int j=i+1;j<9;j++)for(int k=j+1;k<9;k++){Edges x=rows[i]|rows[j]|rows[k];if(endBound(x,23))strips[t].push_back(x);}}}}
 bool endBound(const Edges &e,int n){if((int)e.count()<n)return false;for(int s=0;s<2;s++){int k=0;for(int i=0;i<24;i++)if((byEnd[s][i]&e).any())k++;if(k<n)return false;}return true;}
 bool augment(int i,const Edges&e,int mt[24],uint32_t &seen){for(int j=0;j<24;j++)if(e[i*24+j]&&!(seen&(1u<<j))){seen|=1u<<j;if(mt[j]<0||augment(mt[j],e,mt,seen)){mt[j]=i;return true;}}return false;}
 bool matchBound(const Edges&e,int n){int mt[24];fill(mt,mt+24,-1);int k=0;for(int i=0;i<24;i++){uint32_t seen=0;if(augment(i,e,mt,seen))k++;if(k>=n)return true;if(k+23-i<n)return false;}return false;}
 bool geomBound(const Edges&e,int n){for(int t=2;t<9;t++)if(required&(1<<(t-2))){int k=0;for(int j=0;j<81;j++)if((at[t][j]&e).any())k++;if(k<n)return false;}return true;}
 bool fullCheck(){if(chosen.size()!=23)return false;for(int t=0;t<9;t++)if(t<2||(required&(1<<(t-2)))){set<int> pp;for(int e:chosen)pp.insert(pos[e][t]);if(pp.size()!=23)return false;if(t>=2&&(required&(1<<(t-2)))){bool good=false;for(int d=0;d<10;d++){set<int> l;for(int j:pp)l.insert(label(d,j));if(l.size()<=3)good=true;}if(!good)return false;}}return true;}
 // Distinct from A31: branch on either endpoint side, and allow omission whenever the endpoint budget permits.
 bool assign(Edges e,int mask){assignNodes++;int need=23-(int)chosen.size();if(!need)return fullCheck();if(!endBound(e,need)||!geomBound(e,need)||!matchBound(e,need))return false;
 int side=-1,i0=-1,best=577,counts[2]={};for(int s=0;s<2;s++)for(int i=0;i<24;i++){int k=(byEnd[s][i]&e).count();if(k){counts[s]++;if(k<best){best=k;side=s;i0=i;}}}assert(side>=0);
 Edges candidates=e&byEnd[side][i0];for(int id=0;id<576;id++)if(candidates[id]){bool good=true;for(int t=2;t<9&&good;t++)if(mask&(1<<(t-2))){bool yes=false;for(int d=0;d<10&&!yes;d++){int l=1<<label(d,pos[id][t]);for(int x:chosen)l|=1<<label(d,pos[x][t]);yes=__builtin_popcount((unsigned)l)<=3;}if(!yes)good=false;}if(!good)continue;chosen.push_back(id);if(assign(e&~clash[id],mask))return true;chosen.pop_back();}if(counts[side]>need&&assign(e&~byEnd[side][i0],mask))return true;return false;}
 // Filter each remaining strip by geometric position-count as well as endpoint budget.
 bool stripSearch(Edges e,int mask,int depth){depthNodes[depth]++;if(!endBound(e,23)||!geomBound(e,23)||!matchBound(e,23))return false;if(!mask||e.count()<=55)return assign(e,mask);int best=-1;vector<Edges> opts;
 for(int t=2;t<9;t++)if(mask&(1<<(t-2))){vector<Edges> now;for(auto &s:strips[t]){Edges x=e&s;if(endBound(x,23)){now.push_back(x);if(best>=0&&now.size()>=opts.size())break;}}if(best<0||now.size()<opts.size()){best=t;opts=move(now);if(opts.empty())return false;}}
 assert(best>=0);sort(opts.begin(),opts.end(),[](auto& a,auto& b){return a.to_string()<b.to_string();});opts.erase(unique(opts.begin(),opts.end()),opts.end());for(auto &x:opts)if(stripSearch(x,mask^(1<<(best-2)),depth+1))return true;return false;}
 bool run(){Edges all;all.set();return stripSearch(all,required,0);}
};
int main(int argc,char**argv){setup();auto pairs=orbitPairs();int k=argc>1?stoi(argv[1]):7,which=argc>2?stoi(argv[2]):-1,mask=(1<<k)-1;if(argc>3)mask=stoi(argv[3]);for(int i=0;i<(int)pairs.size();i++)if(which<0||i==which){Solver s(pairs[i].first,pairs[i].second,mask);bool found=s.run();cout<<"orbit "<<i<<" mask "<<mask<<" "<<(found?"YES":"NO")<<" nodes";for(auto n:s.depthNodes)cout<<" "<<n;cout<<" assignment "<<s.assignNodes<<"\n";if(found){assert(s.fullCheck());for(int e:s.chosen)cout<<s.p[e/24]<<","<<s.q[e%24]<<" ";cout<<"\n";}cout.flush();} }
