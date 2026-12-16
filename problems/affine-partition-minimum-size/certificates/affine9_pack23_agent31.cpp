// Exact 23-line obstruction in AG(3,9), Agent31 2026-12-07.
// g++ -std=c++17 -O3 affine9_pack23_agent31.cpp -o pack23 && ./pack23
// No random sampling or external inputs; optional argument tests just one orbit.
// Field elements a+bi encoded a+3*b, i^2=-1, and planar points x+9*y.
#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <set>
#include <bitset>
#include <cassert>
using namespace std;
constexpr int N=576;using BS=bitset<N>;
int A[9][9],M[9][9],D[9][9],I[9];
int add9(int x,int y){return (x%3+y%3)%3+3*((x/3+y/3)%3);}
int neg9(int x){return (3-x%3)%3+3*((3-x/3)%3);}
int mul9(int x,int y){int a=x%3,b=x/3,c=y%3,d=y/3;return (a*c+2*b*d)%3+3*((a*d+b*c)%3);}
using U=__uint128_t;
int addp(int p,int q){return A[p/9][q/9]*9+A[p%9][q%9];}
vector<array<int,81>> maps;
U trans(U b,const array<int,81>& m){U r=0;for(int p=0;p<81;p++)if((b>>p)&1)r|=U(1)<<m[p];return r;}
vector<array<int,81>> translations;
U canon(U b){U s=b;for(auto& t:translations)s=min(s,trans(b,t));return s;}
U F57(int r){int s=M[r][I[D[M[2][r]][1]]],u=M[D[1][r]][I[r]];U B=0;for(int y:{0,1,r,s}){int v=y==0?1:y==1?u:D[1][y];for(int x=0;x<9;x++)if(x!=0&&x!=v&&x!=M[2][v])B|=U(1)<<(9*y+x);}return B;}
set<U> orbit(U b){set<U> s;for(auto& m:maps)s.insert(canon(trans(b,m)));return s;}

int interp(int t,int p,int q){int a=D[1][t];return 9*A[M[a][p/9]][M[t][q/9]]+A[M[a][p%9]][M[t][q%9]];}
int lab(int d,int p){return d==9?p/9:D[p%9][M[d][p/9]];}
vector<int> F0,F1;int pt[9][N];BS conflict[N],rowMask[24],colMask[24],pointMask[9][81];vector<BS> configs[9];long long nodes[9]={},branchNodes=0;vector<int> chosen,solution;
int endpointCount(const BS& b,bool row){int k=0;for(int i=0;i<24;i++)if((b&(row?rowMask[i]:colMask[i])).any())k++;return k;}
bool matchDfs(int i,const BS& b,int* mates,bool* seen){for(int j=0;j<24;j++)if(b[i*24+j]&&!seen[j]){seen[j]=true;if(mates[j]<0||matchDfs(mates[j],b,mates,seen)){mates[j]=i;return true;}}return false;}
int matching(const BS& b){int m[24];fill(m,m+24,-1);int c=0;for(int i=0;i<24;i++){bool seen[24]={};if(matchDfs(i,b,m,seen))c++;}return c;}
bool feasible(const BS& b,bool deep=false){if(b.count()<23)return false;if(endpointCount(b,true)<23||endpointCount(b,false)<23)return false;if(deep){for(int t=2;t<9;t++){int c=0;for(int p=0;p<81;p++)if((b&pointMask[t][p]).any())c++;if(c<23)return false;}if(matching(b)<23)return false;}return true;}
bool verify(const vector<int>& v){if(v.size()!=23)return false;for(int t=0;t<9;t++){set<int> P;for(int id:v)P.insert(pt[t][id]);if(P.size()!=23)return false;if(t>=2){bool good=false;for(int d=0;d<10;d++){set<int>L;for(int p:P)L.insert(lab(d,p));if(L.size()<=3)good=true;}if(!good)return false;}}return true;}
bool branch(BS b,int skip,int remainingMask){branchNodes++;int need=23-(int)chosen.size();if(need==0){if(verify(chosen)){solution=chosen;return true;}return false;}if(b.count()<(size_t)need)return false;bool occupied[24]={};for(int id:chosen)occupied[id/24]=true;int available=0,minr=-1,mind=100;for(int i=0;i<24;i++)if(!occupied[i]){int k=(b&rowMask[i]).count();if(k){available++;if(k<mind){mind=k;minr=i;}}}if(available<need||minr<0)return false;
 BS candidates=b&rowMask[minr];for(int j=0;j<24;j++){int id=minr*24+j;if(!candidates[id])continue;bool good=true;for(int t=2;t<9&&good;t++)if(remainingMask&(1<<t)){bool ok=false;for(int d=0;d<10;d++){int labs=1<<lab(d,pt[t][id]);for(int x:chosen)labs|=1<<lab(d,pt[t][x]);if(__builtin_popcount((unsigned)labs)<=3){ok=true;break;}}if(!ok)good=false;}if(!good)continue;chosen.push_back(id);if(branch(b&~conflict[id],skip,remainingMask))return true;chosen.pop_back();}if(available>need&&skip<1){if(branch(b&~rowMask[minr],skip+1,remainingMask))return true;}return false;}
bool search(BS b,int mask,int depth){nodes[depth]++;if(nodes[depth]%100000==0)cerr<<"depth "<<depth<<" nodes "<<nodes[depth]<<" branch "<<branchNodes<<"\n";if(!feasible(b,depth>=2))return false;if(mask==0||b.count()<=55)return branch(b,0,mask);int best=-1;vector<BS> bc;for(int t=2;t<9;t++)if(mask&(1<<t)){vector<BS> cs;for(const BS& c:configs[t]){BS x=b&c;if(feasible(x,false)){cs.push_back(x);if(best>=0&&cs.size()>=bc.size())break;}}if(best<0||cs.size()<bc.size()){best=t;bc=move(cs);if(bc.empty())return false;}}if(best<0)return false;sort(bc.begin(),bc.end(),[](const BS&x,const BS&y){return x.to_string()<y.to_string();});bc.erase(unique(bc.begin(),bc.end()),bc.end());if(depth==0)cerr<<"initial slice "<<best<<" choices "<<bc.size()<<"\n";sort(bc.begin(),bc.end(),[](const BS&x,const BS&y){return x.count()>y.count();});for(auto& c:bc)if(search(c,mask^(1<<best),depth+1))return true;return false;}
void prepare(){for(int t=0;t<9;t++)for(int p=0;p<81;p++)pointMask[t][p].reset();for(auto& x:rowMask)x.reset();for(auto& x:colMask)x.reset();for(int i=0;i<24;i++)for(int j=0;j<24;j++){int id=i*24+j;rowMask[i].set(id);colMask[j].set(id);for(int t=0;t<9;t++){pt[t][id]=interp(t,F0[i],F1[j]);pointMask[t][pt[t][id]].set(id);}}for(int id=0;id<N;id++){conflict[id].reset();for(int t=0;t<9;t++)conflict[id]|=pointMask[t][pt[t][id]];}for(int t=2;t<9;t++){configs[t].clear();for(int d=0;d<10;d++){BS rows[9];for(int id=0;id<N;id++)rows[lab(d,pt[t][id])].set(id);for(int a=0;a<9;a++)for(int b=a+1;b<9;b++)for(int c=b+1;c<9;c++){BS s=rows[a]|rows[b]|rows[c];if(feasible(s,false))configs[t].push_back(s);}}cerr<<"t="<<t<<" masks="<<configs[t].size()<<" ";}cerr<<"\n";}

int main(int argc,char**argv){for(int a=0;a<9;a++)for(int b=0;b<9;b++){A[a][b]=add9(a,b);M[a][b]=mul9(a,b);D[a][b]=add9(a,neg9(b));if(M[a][b]==1)I[a]=b;}
 for(int q=0;q<81;q++){array<int,81>m;for(int p=0;p<81;p++)m[p]=addp(p,q);translations.push_back(m);}
 for(int a=0;a<9;a++)for(int b=0;b<9;b++)for(int c=0;c<9;c++)for(int d=0;d<9;d++)if(M[a][d]!=M[b][c]){array<int,81>m;for(int p=0;p<81;p++){int x=p%9,y=p/9;int X=A[M[a][x]][M[b][y]],Y=A[M[c][x]][M[d][y]];m[p]=9*Y+X;}maps.push_back(m);}
 assert(maps.size()==5760 && translations.size()==81);
 U f=canon(F57(3)); auto remaining=orbit(f);
 assert(remaining.size()==80);
 for(int r=3;r<9;r++)assert(remaining.count(canon(F57(r))));
 vector<int> stab;
 for(int j=0;j<(int)maps.size();j++)if(canon(trans(f,maps[j]))==f)stab.push_back(j);
 assert(stab.size()==72);
 auto points=[](U b){vector<int> p;for(int i=0;i<81;i++)if((b>>i)&1)p.push_back(i);return p;};
 F0=points(f); int n=0, tested=0;
 while(!remaining.empty()){
  U b=*remaining.begin();set<U> o;
  for(int j:stab)o.insert(canon(trans(b,maps[j])));
  for(U x:o){auto erased=remaining.erase(x);assert(erased==1);}
  int orbit_id=n++;
  if(argc>1 && stoi(argv[1])!=orbit_id)continue;
  tested++; F1=points(b);
  assert(F0.size()==24&&F1.size()==24);
  fill(nodes,nodes+9,0);branchNodes=0;chosen.clear();solution.clear();
  cerr<<"ORBIT "<<orbit_id<<" size "<<o.size()<<"\n";
  prepare();BS all;all.set();bool yes=search(all,((1<<9)-1)^3,0);
  cout<<"orbit "<<orbit_id<<" "<<(yes?"YES":"NO")<<" nodes";
  for(auto nn:nodes)cout<<' '<<nn;
  cout<<" branches "<<branchNodes<<"\n";cout.flush();
  if(yes){assert(verify(solution));for(int id:solution)cout<<F0[id/24]<<','<<F1[id%24]<<' ';cout<<'\n';return 1;}
 }
 assert(n==9);assert(tested==(argc>1?1:9));
 cout<<"PASS "<<tested<<"/"<<n<<" relative orbits\n";
}
