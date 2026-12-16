#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cassert>
#include <iostream>
#include <set>
#include <map>
using namespace std;
int M[256][256],I[256],tr[256],tm[256];
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&256)a^=283;}return c;}
vector<int> span(const vector<int>& B){vector<int>S{0};for(int b:B){int n=S.size();for(int i=0;i<n;i++)S.push_back(S[i]^b);}sort(S.begin(),S.end());S.erase(unique(S.begin(),S.end()),S.end());return S;}
vector<vector<int>> spaces(int n,int d){set<vector<int>>S{{0}};for(int k=0;k<d;k++){set<vector<int>>N;for(const auto&s:S)for(int b=1;b<(1<<n);b++)if(!binary_search(s.begin(),s.end(),b)){vector<int>v=s;for(int x:s)v.push_back(x^b);sort(v.begin(),v.end());N.insert(v);}S=move(N);}return {S.begin(),S.end()};}
vector<vector<int>> allP(){vector<vector<int>>R;for(auto V:spaces(7,3)){vector<int>P;for(int v:V){P.push_back(2*v);P.push_back(2*v+1);}R.push_back(P);}return R;}
vector<int> basis(vector<int>P){vector<int>B;set<int>S{0};for(int p:P)if(!S.count(p)){B.push_back(p);auto N=S;for(int x:S)N.insert(x^p);S=move(N);}return B;}
vector<int> bspan(const vector<int>&B){vector<int>S{0};for(int b:B){int n=S.size();for(int i=0;i<n;i++)S.push_back(S[i]^b);}return S;}
struct Edge{int a,s,k;};
struct Top{int a,c,n;};
vector<Top> tops(){set<pair<int,int>>seen,all;for(int a=2;a<256;a++)for(int c=1;c<256;c++)if(!tr[M[c][I[a]]]&&!tr[M[c][I[a^1]]])all.insert({a,c});assert(all.size()==16002);vector<Top>out;for(auto p:all)if(!seen.count(p)){set<pair<int,int>>S{p};vector<pair<int,int>>Q{p};for(int i=0;i<(int)Q.size();i++){auto [a,c]=Q[i];for(auto z:{make_pair(a^1,c),make_pair(M[a][a],M[c][c])}){assert(all.count(z));if(S.insert(z).second)Q.push_back(z);}}seen.insert(S.begin(),S.end());out.push_back({p.first,p.second,(int)S.size()});}assert(seen==all);return out;}
struct Sys{int B[8]={};bool add(int x){while(x&255){int j=31-__builtin_clz(x&255);if(B[j])x^=B[j];else{B[j]=x;return true;}}return !(x&256);}vector<int>sol()const{vector<int>S{0};for(int i=0;i<8;i++)if(B[i]){for(int&v:S)if(__builtin_parity(v&(B[i]&255))!=bool(B[i]&256))v^=1<<i;}else{int n=S.size();for(int j=0;j<n;j++)S.push_back(S[j]^(1<<i));}return S;}};
struct Stats{uint64_t cases=0,local=0,test[4]={},pass[4]={};};
struct Search{
 Top t;vector<int>E,freps;bool good[256]={};int locCount[256]={};Stats st;
 Search(Top t):t(t){E=span({1,t.a});assert(E.size()==4);for(int f=0;f<256;f++)if(f==min({f,f^1,f^t.a,f^t.a^1}))freps.push_back(f);assert(freps.size()==64);for(int r=2;r<256;r++){for(int f:freps){Sys sy;if(testPair(sy,r,f,0,0,0)){auto S=sy.sol();locCount[r]+=S.size();}}good[r]=locCount[r]>0;st.local+=good[r];}}
 // F_p=(fp, gp+unknown), F_q=(fq,gq). Eliminate z and require invertibility.
 bool testPair(Sys&sy,int r,int fp,int gp,int fq,int gq)const{int A=fp^M[r][fq];int V[4]={0,1,r,r^1};for(int v=0;v<2;v++){int h2=gq^(v?t.c:0);for(int u=0;u<2;u++){int h1=gp^(u?t.c:0);int off=A^(u?t.a:0)^(v?M[r][t.a]:0);for(int w:V){int x=off^w;if(!x)return false;int ix=I[x],rx=M[r][ix];int Cr=tr[M[h2][rx]],C1=tr[M[h2][ix]];int row=(Cr?0:tm[ix])^(C1?tm[rx]:0);int rhs=Cr^__builtin_parity(row&h1);if(!sy.add(row|(rhs<<8)))return false;}}}return true;}
 bool checkP(const vector<int>&P)const{for(int p:P)if(p>1&&!good[p])return false;return true;}
 void solve(const vector<int>&P){st.cases++;auto V=bspan(basis(P));assert(V[1]==1);vector<Edge>es[4];for(int d=1;d<4;d++)for(int s=1;s<(1<<d);s++)for(int a=0;a<(1<<d);a++)if(a<(a^s))es[d].push_back({a,s,M[V[a^(1<<d)]][I[V[s]]]});int F[16]={},G[16]={};auto dfs=[&](auto&&self,int d)->void{if(d==4){st.pass[3]++;return;}for(int f:freps){if(d==1){int m=f^V[2];if(min({m,m^1,m^t.a,m^t.a^1})<f)continue;}st.test[d]++;Sys sy;bool ok=true;for(auto e:es[d])if(!testPair(sy,e.k,f^F[e.a],G[e.a],F[e.s],G[e.s])){ok=false;break;}if(!ok)continue;for(int g:sy.sol()){for(int j=0;j<(1<<d);j++){F[j^(1<<d)]=F[j]^f;G[j^(1<<d)]=G[j]^g;}if(d<3)st.pass[d]++;self(self,d+1);}}};dfs(dfs,1);}
};
int main(int argc,char**argv){for(int a=0;a<256;a++)for(int b=0;b<256;b++){M[a][b]=mul(a,b);if(M[a][b]==1)I[a]=b;}for(int a=1;a<256;a++)assert(I[a]);for(int a=0;a<256;a++){int s=0,x=a;for(int k=0;k<8;k++){s^=x;x=M[x][x];}assert(s<=1);tr[a]=s;}for(int a=0;a<256;a++)for(int j=0;j<8;j++)tm[a]|=tr[M[a][1<<j]]<<j;auto ts=tops();auto Ps=allP();assert(Ps.size()==11811);cerr<<"ORBIT COUNT "<<ts.size()<<endl;int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):ts.size();Stats total;for(int i=lo;i<hi;i++){Search s(ts[i]);int good=0;for(auto&P:Ps)if(s.checkP(P)){s.solve(P);good++;}auto st=s.st;cout<<"CASE "<<i<<" "<<ts[i].a<<" "<<ts[i].c<<" ORB "<<ts[i].n<<" LOCAL "<<st.local<<" P "<<good<<" TEST "<<st.test[1]<<" "<<st.test[2]<<" "<<st.test[3]<<" PASS "<<st.pass[1]<<" "<<st.pass[2]<<" "<<st.pass[3]<<endl;total.cases+=st.cases;total.local+=st.local;for(int j=1;j<=3;j++){total.test[j]+=st.test[j];total.pass[j]+=st.pass[j];}}cout<<"TOTAL "<<total.cases<<" LOCAL "<<total.local<<" TEST "<<total.test[1]<<" "<<total.test[2]<<" "<<total.test[3]<<" PASS "<<total.pass[1]<<" "<<total.pass[2]<<" "<<total.pass[3]<<endl;}
