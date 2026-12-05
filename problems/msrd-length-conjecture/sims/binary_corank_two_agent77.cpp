// Exact finite census of binary corank-two quotient extension points, m=6,7.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
#include <algorithm>
#include <random>
using namespace std;
using Vec = array<int,5>;
int m,Q,mod,d,M[128][128],P[7][128],I[128];
int times(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&Q)a^=mod;}return c;}
void setup(int deg){m=deg;Q=1<<m;mod=Q|3;d=m-2;for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)M[a][b]=times(a,b);for(int a=1;a<Q;a++){int n=0;for(int b=1;b<Q;b++)if(M[a][b]==1){I[a]=b;n++;}assert(n==1);}for(int a=0;a<Q;a++){P[0][a]=a;for(int e=1;e<m;e++)P[e][a]=M[P[e-1][a]][P[e-1][a]];assert(M[P[m-1][a]][P[m-1][a]]==a);}}
vector<array<int,3>> subspaces(){set<array<int,7>> seen;vector<array<int,3>> ans;for(int a=1;a<Q;a++)for(int b=a+1;b<Q;b++)for(int c=b+1;c<Q;c++){if(c==(a^b))continue;array<int,7> u={a,b,c,a^b,a^c,b^c,a^b^c};sort(u.begin(),u.end());if(seen.insert(u).second)ans.push_back({a,b,c});}assert(ans.size()==(m==6?1395:11811));return ans;}
Vec normalize(Vec a){for(int i=0;i<d;i++)if(a[i]){int k=I[a[i]];for(int &x:a)x=M[x][k];return a;}assert(false);return a;}
vector<Vec> normals(int s,const vector<array<int,3>>& spaces,const vector<int>& exps){set<Vec> seen;for(auto u:spaces){auto [a,b,c]=u;int A=M[b][P[s][c]]^M[c][P[s][b]],B=M[a][P[s][c]]^M[c][P[s][a]],C=M[a][P[s][b]]^M[b][P[s][a]];Vec h{};for(int j=0;j<d;j++)h[j]=M[A][P[exps[j]][a]]^M[B][P[exps[j]][b]]^M[C][P[exps[j]][c]];seen.insert(normalize(h));}vector<Vec> out(seen.begin(),seen.end());mt19937 rng(77+s);shuffle(out.begin(),out.end(),rng);return out;}
bool allowed(const Vec& c,const vector<Vec>& H){for(const auto& h:H){int v=0;for(int i=0;i<d;i++)v^=M[c[i]][h[i]];if(v==0)return false;}return true;}
void recurse(int pos,Vec& c,const vector<Vec>& H,uint64_t &tests,vector<Vec>& wins){if(pos==d){++tests;if(allowed(c,H))wins.push_back(c);return;}for(int x=0;x<Q;x++){c[pos]=x;recurse(pos+1,c,H,tests,wins);}}
int main(){for(int deg:{6,7}){setup(deg);auto spaces=subspaces();cout<<"m="<<m<<" binary 3-spaces="<<spaces.size()<<"\n";for(int s=1;s<=(m==6?1:3);s++){vector<int> exps;for(int e=0;e<m;e++)if(e!=0&&e!=s)exps.push_back(e);auto H=normals(s,spaces,exps);assert(H.size()==spaces.size());uint64_t tests=0;vector<Vec> wins;for(int i=0;i<d;i++){Vec c{};c[i]=1;if(m==6)recurse(i+1,c,H,tests,wins);else{tests++;if(allowed(c,H))wins.push_back(c);for(int j=i+1;j<d;j++){Vec v{};v[i]=v[j]=1;recurse(j+1,v,H,tests,wins);}}}assert(tests==(m==6?266305:2130313));vector<int> support;for(auto c:wins){int nz=0;for(int j=0;j<d;j++)if(c[j]){assert(c[j]==1);nz++;support.push_back(exps[j]);}assert(nz==1);}vector<int> expected=m==6?vector<int>{2,5}:s==1?vector<int>{2,4,6}:s==2?vector<int>{1,4,5}:vector<int>{4,5,6};assert(support==expected);cout<<"s="<<s<<" hyperplanes="<<H.size()<<" representatives="<<tests<<" surviving exponent indices=";for(int e:support)cout<<e<<',';cout<<"\n";}}cout<<"PASS\n";}
