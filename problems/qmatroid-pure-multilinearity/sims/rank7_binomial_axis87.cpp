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
int M[256][256],I[256],cl[256];
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&256)a^=283;}return c;}
int pw(int a,int e){int r=1;while(e){if(e&1)r=M[r][a];a=M[a][a];e>>=1;}return r;}
int sm(int r,int v){return M[r][v&255] | (M[r][v>>8]<<8);}
vector<int> span(const vector<int>& B){vector<int>S{0};for(int b:B){int n=S.size();for(int i=0;i<n;i++)S.push_back(S[i]^b);}return S;}
vector<int> sorted(vector<int>x){sort(x.begin(),x.end());return x;}
vector<vector<int>> spaces(int n,int d){set<vector<int>>S{{0}};for(int k=0;k<d;k++){set<vector<int>>N;for(const auto&s:S)for(int b=1;b<(1<<n);b++)if(!binary_search(s.begin(),s.end(),b)){vector<int>v=s;for(int x:s)v.push_back(x^b);sort(v.begin(),v.end());N.insert(v);}S=move(N);}return {S.begin(),S.end()};}
vector<vector<int>> reps(int d){set<vector<int>>seen;vector<vector<int>>R;for(auto V:spaces(7,d-1)){vector<int>P;for(int v:V){P.push_back(2*v);P.push_back(2*v+1);}if(seen.count(P))continue;R.push_back(P);for(int z:P)if(z){vector<int>S;for(int v:P)S.push_back(M[I[z]][v]);seen.insert(sorted(S));}}return R;}
vector<int> basis(vector<int>P){vector<int>B;set<int>S{0};for(int p:P)if(!S.count(p)){B.push_back(p);auto N=S;for(int x:S)N.insert(x^p);S=move(N);}return B;}
struct Edge{int a,s,k;};
// For each r and subgroup coset class, allowed A mod span(1,r).
int nc;struct Local {int q[256],rep[64];vector<array<U,64>> sh;Local(){}Local(int r){fill(q,q+256,-1);int N=0;for(int a=0;a<256;a++)if(q[a]==-1){rep[N]=a;for(int v:{0,1,r,r^1})q[a^v]=N;N++;}assert(N==64);vector<U>allowed(nc+1,~U(0));for(int a=0;a<256;a++)allowed[cl[a]]&=~(U(1)<<q[a]);sh.resize(nc+1);for(int j=0;j<=nc;j++)for(int s=0;s<64;s++){U mask=0;for(U u=allowed[j];u;u&=u-1)mask|=U(1)<<(s^__builtin_ctzll(u));sh[j][s]=mask;}}};
Local loc[256];
struct Row{vector<int> reps;vector<uint8_t> good;int count=0;};
struct Stats{uint64_t test[4]={},pass[4]={},cases=0,local=0;};
struct Search{
 int a,c,W[4]; vector<Row> rows;vector<int> can; Stats st;
 Search(int a,int c):a(a),c(c),rows(256),can(65536){W[0]=0;W[1]=1;W[2]=a|(c<<8);W[3]=W[1]^W[2];for(int v=0;v<65536;v++)can[v]=min({v,v^W[1],v^W[2],v^W[3]});
 for(int r=2;r<256;r++){auto& L=loc[r];int s1=L.q[a],s2=L.q[M[a][r]],s3=s1^s2;auto& row=rows[r]; // Build exact local relation; only materialize if it is nonempty.
 vector<pair<int,U>> masks;for(int B=0;B<256;B++){U m=L.sh[cl[B]][0]&L.sh[cl[B^c]][s1]&L.sh[cl[B^M[c][r]]][s2]&L.sh[cl[B^M[c][r^1]]][s3];if(m)masks.push_back({B,m});}
 if(masks.empty())continue;row.good.assign(65536,0);for(auto [B,m]:masks)for(U s=m;s;s&=s-1){int A=L.rep[__builtin_ctzll(s)];for(int v:{0,1,r,r^1}){int f=(A^v)|(B<<8);row.good[f]=1;row.count++;if(can[f]==f)row.reps.push_back(f);}}assert(row.count==4*(int)row.reps.size());}
 }
 bool checkP(const vector<int>& P){for(int p:P)for(int q:P)if(p&&q&&p!=q&&rows[M[p][I[q]]].count==0)return false;return true;}
 void solve(const vector<int>&P){st.cases++;auto V=span(basis(P));assert(V[1]==1);vector<Edge> es[4];for(int d=1;d<4;d++)for(int s=1;s<(1<<d);s++)for(int a=0;a<(1<<d);a++)if(a<(a^s))es[d].push_back({a,s,M[V[a^(1<<d)]][I[V[s]]]});for(int d=1;d<4;d++)sort(es[d].begin(),es[d].end(),[&](Edge x,Edge y){return rows[x.k].reps.size()<rows[y.k].reps.size();});int F[16]={};auto dfs=[&](auto&&self,int d)->void{if(d==4){st.pass[3]++;return;}auto e0=es[d][0];int off=F[e0.a]^sm(e0.k,F[e0.s]);for(int y:rows[e0.k].reps){int f=can[y^off];if(d==1){bool ismin=true;for(int w:W)if(can[f^sm(V[2],w)]<f){ismin=false;break;}if(!ismin)continue;}st.test[d]++;bool good=true;for(auto e:es[d]){int z=f^F[e.a]^sm(e.k,F[e.s]);if(!rows[e.k].good[z]){good=false;break;}}if(!good)continue;for(int j=0;j<(1<<d);j++)F[j^(1<<d)]=F[j]^f;if(d<3)st.pass[d]++;self(self,d+1);}};dfs(dfs,1);}
};
int main(int argc,char**argv){for(int a=0;a<256;a++)for(int b=0;b<256;b++){M[a][b]=mul(a,b);if(M[a][b]==1)I[a]=b;}for(int a=1;a<256;a++)assert(I[a]);int d=argc>1?atoi(argv[1]):2,n=(1<<d)-1;vector<int>C;map<int,int>id;cl[0]=0;for(int a=1;a<256;a++){int h=pw(a,255/n);if(!id.count(h)){id[h]=C.size()+1;C.push_back(a);}cl[a]=id[h];}nc=C.size();for(int r=2;r<256;r++)loc[r]=Local(r);auto Ps=reps(4);assert(Ps.size()==791);vector<pair<int,int>>params;for(int c:C)for(int a=0;a<256;a++)if(cl[a]!=cl[c]&&cl[a^1]!=cl[c])params.push_back({a,c});int lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):params.size();Stats total;for(int i=lo;i<hi;i++){auto [a,c]=params[i];Search s(a,c);int good=0;for(auto &P:Ps)if(s.checkP(P)){s.solve(P);good++;}auto &st=s.st;cout<<"CASE "<<i<<" "<<a<<" "<<c<<" P "<<good<<" TEST "<<st.test[1]<<" "<<st.test[2]<<" "<<st.test[3]<<" PASS "<<st.pass[1]<<" "<<st.pass[2]<<" "<<st.pass[3]<<endl;total.cases+=st.cases;for(int j=1;j<=3;j++){total.test[j]+=st.test[j];total.pass[j]+=st.pass[j];}}cout<<"TOTAL "<<total.cases<<" TEST "<<total.test[1]<<" "<<total.test[2]<<" "<<total.test[3]<<" PASS "<<total.pass[1]<<" "<<total.pass[2]<<" "<<total.pass[3]<<endl;}
