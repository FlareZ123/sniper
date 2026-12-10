#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cassert>
#include <iostream>
#include <set>
#include <map>
#include <limits>
using namespace std;
using U=uint64_t;
int M[256][256],I[256],N[256],C[256];
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&256)a^=283;}return c;}
int pw(int a,int e){int r=1;while(e){if(e&1)r=M[r][a];a=M[a][a];e>>=1;}return r;}
vector<int> span(const vector<int>& B){vector<int>S{0};for(int b:B){int n=S.size();for(int i=0;i<n;i++)S.push_back(S[i]^b);}return S;}
vector<int> sorted(vector<int>x){sort(x.begin(),x.end());return x;}
vector<vector<int>> spaces(int n,int d){set<vector<int>>S{{0}};for(int k=0;k<d;k++){set<vector<int>>N;for(const auto&s:S)for(int b=1;b<(1<<n);b++)if(!binary_search(s.begin(),s.end(),b)){vector<int>v=s;for(int x:s)v.push_back(x^b);sort(v.begin(),v.end());N.insert(v);}S=move(N);}return {S.begin(),S.end()};}
vector<vector<int>> reps(int d){set<vector<int>>seen;vector<vector<int>>R;for(auto V:spaces(7,d-1)){vector<int>P;for(int v:V){P.push_back(2*v);P.push_back(2*v+1);}if(seen.count(P))continue;R.push_back(P);for(int z:P)if(z){vector<int>S;for(int v:P)S.push_back(M[I[z]][v]);seen.insert(sorted(S));}}return R;}
vector<int> basis(const vector<int>&P){vector<int>B;set<int>S{0};for(int p:P)if(!S.count(p)){B.push_back(p);auto N=S;for(int x:S)N.insert(x^p);S=move(N);}return B;}
struct Edge{int a,s,k;};
vector<Edge> edgeList(const vector<int>&V,int d){vector<Edge> es;for(int s=1;s<(1<<d);s++)for(int a=0;a<(1<<d);a++)if(a<(a^s))es.push_back({a,s,M[V[a^(1<<d)]][I[V[s]]]});return es;}
U xorperm(U x,int s){if(s&1)x=((x&0x5555555555555555ULL)<<1)|((x>>1)&0x5555555555555555ULL);if(s&2)x=((x&0x3333333333333333ULL)<<2)|((x>>2)&0x3333333333333333ULL);if(s&4)x=((x&0x0f0f0f0f0f0f0f0fULL)<<4)|((x>>4)&0x0f0f0f0f0f0f0f0fULL);if(s&8)x=((x&0x00ff00ff00ff00ffULL)<<8)|((x>>8)&0x00ff00ff00ff00ffULL);if(s&16)x=((x&0x0000ffff0000ffffULL)<<16)|((x>>16)&0x0000ffff0000ffffULL);if(s&32)x=(x<<32)|(x>>32);return x;}
struct Top{int a,c,n;};
vector<Top> tops(){set<pair<int,int>>seen,all;for(int c=0;c<256;c++)if(C[N[c]]==c)for(int a=0;a<256;a++)if(N[a]!=N[c]&&N[a^1]!=N[c])all.insert({a,c});assert(all.size()==3600);vector<Top>out;for(auto p:all)if(!seen.count(p)){set<pair<int,int>>S{p};vector<pair<int,int>>Q{p};for(int i=0;i<(int)Q.size();i++){auto [a,c]=Q[i];for(auto z:{make_pair(a^1,c),make_pair(M[a][a],C[N[M[c][c]]])}){assert(all.count(z));if(S.insert(z).second)Q.push_back(z);}}seen.insert(S.begin(),S.end());out.push_back({p.first,p.second,(int)S.size()});}assert(out.size()==258&&seen==all);return out;}

struct SmallRow{array<U,128>lo{},hi{};int n=0;};
// Scalar mixed maps f: P -> K. Quotient each free value by span(1).
// For each ratio r, store the exact 128-bit set of admissible values x=f(p)+r f(q).
struct SmallSearch{
 Top t;vector<SmallRow>rows;uint64_t cases=0,tests[4]={},passes[4]={};
 SmallSearch(Top t):t(t),rows(256){for(int r=2;r<256;r++){auto& row=rows[r];U lo=0,hi=0;int V[4]={0,1,r,r^1};for(int f=0;f<256;f+=2){bool ok=true;for(int w:V)for(int v:V)if(N[f^M[t.a][w]^v]==N[M[t.c][w]])ok=false;if(ok){int j=f>>1;if(j<64)lo|=U(1)<<j;else hi|=U(1)<<(j-64);row.n++;}}for(int j=0;j<128;j++){U a=xorperm(lo,j&63),b=xorperm(hi,j&63);if(j&64)swap(a,b);row.lo[j]=a;row.hi[j]=b;}}}
 bool checkP(const vector<int>&P){for(int p:P)for(int q:P)if(p&&q&&p!=q&&!rows[M[p][I[q]]].n)return false;return true;}
 void solve(const vector<int>&P){cases++;auto V=span(basis(P));assert(V[1]==1);vector<Edge>es[4];for(int d=1;d<4;d++){es[d]=edgeList(V,d);sort(es[d].begin(),es[d].end(),[&](Edge x,Edge y){return rows[x.k].n<rows[y.k].n;});}int F[16]={};auto dfs=[&](auto&&self,int d)->void{if(d==4){passes[3]++;return;}U a=~U(0),b=~U(0);for(auto e:es[d]){int k=(F[e.a]^M[e.k][F[e.s]])>>1;a&=rows[e.k].lo[k];b&=rows[e.k].hi[k];if(!(a|b))return;}for(int h=0;h<2;h++){U m=h?b:a;while(m){int f=2*(64*h+__builtin_ctzll(m));m&=m-1;if(d==1&&((f^V[2])&254)<f)continue;tests[d]++;for(int j=0;j<(1<<d);j++)F[j^(1<<d)]=F[j]^f;if(d<3)passes[d]++;self(self,d+1);}}};dfs(dfs,1);}
};
int main(){for(int a=0;a<256;a++)for(int b=0;b<256;b++){M[a][b]=mul(a,b);if(M[a][b]==1)I[a]=b;}for(int a=1;a<256;a++)assert(I[a]);fill(C,C+256,-1);for(int a=0;a<256;a++){N[a]=pw(a,17);if(C[N[a]]<0)C[N[a]]=a;}auto ts=tops();auto Ps=reps(4);assert(Ps.size()==791);uint64_t cases=0,T[4]={},P[4]={};int tc=0;for(int i=0;i<(int)ts.size();i++){auto t=ts[i];if(!t.c)continue;tc++;SmallSearch s(t);for(auto& p:Ps)if(s.checkP(p))s.solve(p);cases+=s.cases;for(int j=1;j<=3;j++){T[j]+=s.tests[j];P[j]+=s.passes[j];}cout<<"TOP "<<i<<" "<<t.a<<" "<<t.c<<" CASES "<<s.cases<<" TESTS "<<s.tests[1]<<" "<<s.tests[2]<<" "<<s.tests[3]<<" PASS "<<s.passes[1]<<" "<<s.passes[2]<<" "<<s.passes[3]<<endl;}
 cout<<"TOTAL TOPS "<<tc<<" CASES "<<cases<<" TESTS "<<T[1]<<" "<<T[2]<<" "<<T[3]<<" PASS "<<P[1]<<" "<<P[2]<<" "<<P[3]<<endl;}
