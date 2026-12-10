#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cassert>
#include <iostream>
#include <set>
#include <map>
using namespace std;
using U=uint64_t;
int M[256][256],I[256],tr[256],tm[256];
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&256)a^=283;}return c;}
int sm(int r,int v){return M[r][v&255] | (M[r][v>>8]<<8);}
vector<int> span(const vector<int>& B){vector<int>S{0};for(int b:B){int n=S.size();for(int i=0;i<n;i++)S.push_back(S[i]^b);}sort(S.begin(),S.end());S.erase(unique(S.begin(),S.end()),S.end());return S;}
vector<int> sorted(vector<int>x){sort(x.begin(),x.end());return x;}
vector<vector<int>> spaces(int n,int d){set<vector<int>>S{{0}};for(int k=0;k<d;k++){set<vector<int>>N;for(const auto&s:S)for(int b=1;b<(1<<n);b++)if(!binary_search(s.begin(),s.end(),b)){vector<int>v=s;for(int x:s)v.push_back(x^b);sort(v.begin(),v.end());N.insert(v);}S=move(N);}return {S.begin(),S.end()};}
vector<vector<int>> reps(int d){set<vector<int>>seen;vector<vector<int>>R;for(auto V:spaces(7,d-1)){vector<int>P;for(int v:V){P.push_back(2*v);P.push_back(2*v+1);}if(seen.count(P))continue;R.push_back(P);for(int z:P)if(z){vector<int>S;for(int v:P)S.push_back(M[I[z]][v]);seen.insert(sorted(S));}}return R;}
vector<int> basis(vector<int>P){vector<int>B;set<int>S{0};for(int p:P)if(!S.count(p)){B.push_back(p);auto N=S;for(int x:S)N.insert(x^p);S=move(N);}return B;}
vector<int> bspan(const vector<int>&B){vector<int>S{0};for(int b:B){int n=S.size();for(int i=0;i<n;i++)S.push_back(S[i]^b);}return S;}
struct Edge{int a,s,k;};
struct Top{int a,c,n;};
vector<Top> tops(){set<pair<int,int>>seen,all;for(int a=2;a<256;a++)for(int c=1;c<256;c++)if(!tr[M[c][I[a]]]&&!tr[M[c][I[a^1]]])all.insert({a,c});assert(all.size()==16002);vector<Top>out;for(auto p:all)if(!seen.count(p)){set<pair<int,int>>S{p};vector<pair<int,int>>Q{p};for(int i=0;i<(int)Q.size();i++){auto [a,c]=Q[i];for(auto z:{make_pair(a^1,c),make_pair(I[a],M[c][M[I[a]][I[a]]]),make_pair(M[a][a],M[c][c])}){assert(all.count(z));if(S.insert(z).second)Q.push_back(z);}}seen.insert(S.begin(),S.end());out.push_back({p.first,p.second,(int)S.size()});}assert(seen==all);return out;}
// Solve 8-variable binary system with augmented bit 8.
vector<int> solveSys(const vector<int>&eq){int B[8]={};for(int x:eq){int y=x&255;while(y){int j=31-__builtin_clz(y);if(B[j])x^=B[j];else{B[j]=x;break;}y=x&255;}if(!(x&255)&&(x&256))return {};}
 vector<int>S{0};for(int i=0;i<8;i++)if(B[i]){for(int&v:S)if(__builtin_parity(v&(B[i]&255))!=bool(B[i]&256))v^=1<<i;}else{int n=S.size();for(int j=0;j<n;j++)S.push_back(S[j]^(1<<i));}return S;}
struct Row{vector<int> reps;vector<uint8_t> good;int count=0;};
struct Stats{uint64_t test[4]={},pass[4]={},cases=0;};
struct Search{
 Top t;int W[4];vector<Row>rows;vector<int>can;Stats st;
 Search(Top t):t(t),rows(256),can(65536){int a=t.a,c=t.c;W[0]=0;W[1]=1;W[2]=a|(c<<8);W[3]=W[1]^W[2];for(int v=0;v<65536;v++)can[v]=min({v,v^W[1],v^W[2],v^W[3]});for(int r=2;r<256;r++){auto S=span({1,r,a,M[a][r]});bool seen[256]={};for(int s:S)seen[s]=1;vector<int> vals;int V[4]={0,1,r,r^1};for(int A=0;A<256;A++)if(!seen[A]){for(int s:S)seen[A^s]=1;vector<int>eq;for(int w:V)for(int v:V){int x=A^M[a][w]^v;assert(x);eq.push_back(tm[I[x]]|(tr[M[M[c][w]][I[x]]]<<8));}for(int B:solveSys(eq))for(int w:V)for(int v:V)vals.push_back((A^M[a][w]^v)|((B^M[c][w])<<8));}sort(vals.begin(),vals.end());vals.erase(unique(vals.begin(),vals.end()),vals.end());if(vals.empty())continue;auto&row=rows[r];row.good.assign(65536,0);for(int f:vals){row.good[f]=1;if(can[f]==f)row.reps.push_back(f);}row.count=vals.size();assert(row.count==4*(int)row.reps.size());}}
 bool checkP(const vector<int>&P){for(int p:P)for(int q:P)if(p&&q&&p!=q&&!rows[M[p][I[q]]].count)return false;return true;}
 void solve(const vector<int>&P){st.cases++;auto V=bspan(basis(P));assert(V[1]==1);vector<Edge>es[4];for(int d=1;d<4;d++)for(int s=1;s<(1<<d);s++)for(int a=0;a<(1<<d);a++)if(a<(a^s))es[d].push_back({a,s,M[V[a^(1<<d)]][I[V[s]]]});for(int d=1;d<4;d++)sort(es[d].begin(),es[d].end(),[&](Edge x,Edge y){return rows[x.k].reps.size()<rows[y.k].reps.size();});int F[16]={};auto dfs=[&](auto&&self,int d)->void{if(d==4){st.pass[3]++;return;}auto e0=es[d][0];int off=F[e0.a]^sm(e0.k,F[e0.s]);for(int y:rows[e0.k].reps){int f=can[y^off];if(d==1){bool ismin=true;for(int w:W)if(can[f^sm(V[2],w)]<f){ismin=false;break;}if(!ismin)continue;}st.test[d]++;bool good=true;for(auto e:es[d]){int z=f^F[e.a]^sm(e.k,F[e.s]);if(!rows[e.k].good[z]){good=false;break;}}if(!good)continue;for(int j=0;j<(1<<d);j++)F[j^(1<<d)]=F[j]^f;if(d<3)st.pass[d]++;self(self,d+1);}};dfs(dfs,1);}
};
int main(int argc,char**argv){for(int a=0;a<256;a++)for(int b=0;b<256;b++){M[a][b]=mul(a,b);if(M[a][b]==1)I[a]=b;}for(int a=1;a<256;a++)assert(I[a]);for(int a=0;a<256;a++){int s=0,x=a;for(int k=0;k<8;k++){s^=x;x=M[x][x];}assert(s<=1);tr[a]=s;}for(int a=0;a<256;a++)for(int j=0;j<8;j++)tm[a]|=tr[M[a][1<<j]]<<j;auto ts=tops();auto Ps=reps(4);assert(Ps.size()==791);cerr<<"ORBIT COUNT "<<ts.size()<<endl;int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):ts.size();Stats total;for(int i=lo;i<hi;i++){Search s(ts[i]);int good=0;for(auto&P:Ps)if(s.checkP(P)){s.solve(P);good++;}auto st=s.st;cout<<"CASE "<<i<<" "<<ts[i].a<<" "<<ts[i].c<<" ORB "<<ts[i].n<<" P "<<good<<" TEST "<<st.test[1]<<" "<<st.test[2]<<" "<<st.test[3]<<" PASS "<<st.pass[1]<<" "<<st.pass[2]<<" "<<st.pass[3]<<endl;total.cases+=st.cases;for(int j=1;j<=3;j++){total.test[j]+=st.test[j];total.pass[j]+=st.pass[j];}}cout<<"TOTAL "<<total.cases<<" TEST "<<total.test[1]<<" "<<total.test[2]<<" "<<total.test[3]<<" PASS "<<total.pass[1]<<" "<<total.pass[2]<<" "<<total.pass[3]<<endl;}
