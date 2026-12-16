#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <chrono>
#include <unordered_map>
#include <numeric>
using namespace std;
using U=uint64_t;
const int N=10;
int ed[N][N];vector<pair<int,int>> ee;U full,F;int m;
vector<U> pm(int rem){if(!rem)return {0};int a=__builtin_ctz((unsigned)rem);rem^=1<<a;vector<U> out;for(int q=rem;q;q&=q-1){int b=__builtin_ctz((unsigned)q);if(!(F>>ed[a][b]&1))for(U p:pm(rem^(1<<b)))out.push_back(p|(1ULL<<ed[a][b]));}return out;}
vector<U> A;
struct Cover {U e;int centers;int bad;array<U,15> bits;};vector<Cover>B,C;
int nword;
void init(Cover &c){c.bits={};c.bad=0;for(int i=0;i<(int)A.size();i++)if(__builtin_popcountll(A[i]&c.e)>=2){c.bits[i/64]|=1ULL<<(i%64);c.bad++;}}
int I(const Cover&a,const Cover&b){int d=0;for(int k=0;k<nword;k++)d+=__builtin_popcountll(a.bits[k]&b.bits[k]);return d;}
vector<int> byedge[45];vector<vector<int>> inter;vector<int> chosen,bestv;long long nodes=0,leaves=0;int best=10000, rootbest=10000;int nB;
void dfs(U rem,int score){++nodes;if(!rem){++leaves;int R=A.size()+score;if(R<best){best=R;bestv=chosen;cerr<<"best "<<best<<" nodes "<<nodes<<" leaves "<<leaves<<"\n";}rootbest=min(rootbest,R);return;}
 int e=-1, cnt=100000;
 for(U q=rem;q;q&=q-1){int x=__builtin_ctzll(q);int c=0;for(int j:byedge[x])if((C[j].e&rem)==C[j].e)++c;if(!c)return;if(c<cnt){e=x;cnt=c;if(c==1)break;}}
 for(int j:byedge[e])if((C[j].e&rem)==C[j].e){int d=-C[j].bad;for(int i:chosen)d+=inter[i][j];chosen.push_back(j);dfs(rem^C[j].e,score+d);chosen.pop_back();}
}
vector<int> orbit_reps(vector<Cover>&L){unordered_map<U,int> ix;for(int i=0;i<(int)L.size();i++)ix[L[i].e]=i;vector<array<int,10>> gs;auto id=[](){array<int,10> p; iota(p.begin(),p.end(),0);return p;};for(int i=0;i<m;i++){auto p=id();swap(p[2*i],p[2*i+1]);gs.push_back(p);}for(int i=0;i+1<m;i++){auto p=id();swap(p[2*i],p[2*i+2]);swap(p[2*i+1],p[2*i+3]);gs.push_back(p);}for(int i=2*m;i+1<10;i++){auto p=id();swap(p[i],p[i+1]);gs.push_back(p);}vector<array<U,45>> trans;for(auto p:gs){array<U,45> t{};for(int j=0;j<45;j++){auto[u,v]=ee[j];t[j]=1ULL<<ed[p[u]][p[v]];}trans.push_back(t);}vector<char> seen(L.size());vector<int> reps;for(int i=0;i<(int)L.size();i++)if(!seen[i]){reps.push_back(i);vector<int>q={i};seen[i]=1;for(int a=0;a<(int)q.size();a++)for(auto&t:trans){U x=0;for(U b=L[q[a]].e;b;b&=b-1)x|=t[__builtin_ctzll(b)];int j=ix.at(x);if(!seen[j]){seen[j]=1;q.push_back(j);}}}return reps;}
void printcover(U e){cout<<" [";for(U q=e;q;q&=q-1){auto [u,v]=ee[__builtin_ctzll(q)];cout<<u<<v<<",";}cout<<"]";}
int main(int argc,char**argv){m=argc>1?atoi(argv[1]):4;assert(m>=3&&m<=5);for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){ed[i][j]=ed[j][i]=ee.size();ee.emplace_back(i,j);}full=(1ULL<<45)-1;F=0;for(int i=0;i<m;i++)F|=1ULL<<ed[2*i][2*i+1];A=pm((1<<10)-1);nword=(A.size()+63)/64;for(U e:A){Cover c{e,0};init(c);C.push_back(c);}
 for(int i=2*m;i<10;i++)for(int j=i+1;j<10;j++){vector<int> rest;for(int v=0;v<10;v++)if(v!=i&&v!=j)rest.push_back(v);for(int a=0;a<8;a++)for(int b=a+1;b<8;b++)for(int c=0;c<8;c++)if(c!=a&&c!=b)for(int d=c+1;d<8;d++)if(d!=a&&d!=b){U e=(1ULL<<ed[i][rest[a]])|(1ULL<<ed[i][rest[b]])|(1ULL<<ed[j][rest[c]])|(1ULL<<ed[j][rest[d]]);if(e&F)continue;int rem=1023^(1<<i)^(1<<j)^(1<<rest[a])^(1<<rest[b])^(1<<rest[c])^(1<<rest[d]);for(U p:pm(rem)){Cover z{p|e,(1<<i)|(1<<j)};init(z);B.push_back(z);}}}
 auto reps=orbit_reps(m==5?C:B);int nA=C.size();C.insert(C.end(),B.begin(),B.end());nB=B.size();cerr<<"A "<<nA<<" B "<<nB<<" reps "<<reps.size()<<"\n";
 inter.assign(C.size(),vector<int>(C.size(),0));for(int i=0;i<nA;i++)for(int j=i+1;j<(int)C.size();j++)if(!(C[i].e&C[j].e))inter[i][j]=inter[j][i]=I(C[i],C[j]);for(int i=0;i<nA;i++)for(U q=C[i].e;q;q&=q-1)byedge[__builtin_ctzll(q)].push_back(i);
 int only=argc>2?atoi(argv[2]):-1;for(int t=0;t<(int)reps.size();t++){if(only>=0&&only!=t)continue;int i=reps[t]+(m==5?0:nA);rootbest=10000;auto oldnodes=nodes,oldleaves=leaves;auto start=chrono::steady_clock::now();chosen={i};if(m>=4){dfs(full^F^C[i].e,-C[i].bad);}else{for(int j=nA;j<(int)C.size();j++)if(!(C[i].e&C[j].e)&&!(C[i].centers&C[j].centers)){inter[i][j]=inter[j][i]=I(C[i],C[j]);chosen.push_back(j);dfs(full^F^C[i].e^C[j].e,-C[i].bad-C[j].bad+inter[i][j]);chosen.pop_back();}}
 cout<<"rep "<<t<<" nodes "<<nodes-oldnodes<<" leaves "<<leaves-oldleaves<<" min "<<rootbest<<" elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}cout<<"best "<<best<<" witness";for(int i:bestv)printcover(C[i].e);cout<<endl;}
