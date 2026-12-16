#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using V=array<int,4>; using P=vector<uint8_t>;
const int N=625; V vs[N]; int dotp[N][N],inv[5]={0,1,3,2,4}; int unit[4]={1,5,25,125};
int enc(V v){return v[0]+5*v[1]+25*v[2]+125*v[3];}
int norm(V v){for(int a:v)if(a){for(int &b:v)b=b*inv[a]%5;return enc(v);}return 0;}
int dot(V a,V b){int s=0;for(int i=0;i<4;i++)s+=a[i]*b[i];return s%5;}
struct Span{V p[4]={};int r=0;void add(V v){for(int i=0;i<4;i++)if(v[i]){if(p[i][i]){int k=v[i];for(int j=i;j<4;j++)v[j]=(v[j]+25-k*p[i][j])%5;}else{int k=inv[v[i]];for(int j=i;j<4;j++)v[j]=v[j]*k%5;p[i]=v;r++;return;}}}bool has(V v)const{for(int i=0;i<4;i++)if(v[i]){if(!p[i][i])return false;int k=v[i];for(int j=i;j<4;j++)v[j]=(v[j]+25-k*p[i][j])%5;}return true;}};
vector<int> fs, mons[17];int pos[17][625],nxt[17][625][4];int submul[5][5][5];
struct Basis{int n;bool ok=true;vector<P> piv;int rank=0;Basis(int n):n(n),piv(n){};bool add(P v){assert(v.size()==size_t(n+1));for(int i=0;i<n;i++)if(v[i]){if(piv[i].empty()){int a=inv[v[i]];for(int j=i;j<=n;j++)v[j]=v[j]*a%5;piv[i]=move(v);rank++;return true;}int a=v[i];auto& r=piv[i];for(int j=i;j<=n;j++)v[j]=submul[a][v[j]][r[j]];}if(v[n])ok=false;return ok;}bool merge(const Basis& b){if(!b.ok)return false;for(auto&r:b.piv)if(!r.empty()&&!add(r))return false;return true;}};
P mul(P p,int d,int v){P q(mons[d+1].size()+1);auto a=vs[v];for(int i=0;i<(int)mons[d].size();i++)if(p[i])for(int j=0;j<4;j++)if(a[j]&&nxt[d][i][j]>=0){int k=nxt[d][i][j];q[k]=(q[k]+a[j]*p[i])%5;}q.back()=p.back();return q;}
Basis append(const Basis& b,int d,vector<int> a){Basis c(mons[d+a.size()].size());for(auto&r:b.piv)if(!r.empty()){auto p=r;int k=d;for(int v:a)p=mul(p,k++,v);if(!c.add(move(p)))break;}return c;}
Basis monom(V mu,int d){Basis B(mons[d].size());for(int i=0;i<(int)mons[d].size();i++){bool ok=true;for(int j=0;j<4;j++)if(vs[mons[d][i]][j]>mu[j])ok=false;if(ok){P p(mons[d].size()+1);p[i]=p.back()=1;B.add(p);}}return B;}
void prodrec(vector<int>&e,int i,int d,int goal,P p,Basis &b){if(!b.ok)return;if(d==goal){b.add(move(p));return;}if(i==(int)e.size()||d+4*(int(e.size())-i)<goal)return;for(int t=0;t<=min(4,goal-d);t++){prodrec(e,i+1,d+t,goal,p,b);if(t<min(4,goal-d))p=mul(p,d+t,e[i]);}}
Basis spanprod(const Span&s,int goal){vector<int> e;for(int i=0;i<4;i++)if(s.p[i][i])e.push_back(enc(s.p[i]));Basis b(mons[goal].size());P p={1,0};prodrec(e,0,0,goal,p,b);return b;}
Basis restrictQ(const Basis&B,const Basis&Q,int d){Basis test(Q.rank);for(auto& row:B.piv)if(!row.empty()){P nr(Q.rank+1);int j=0;for(auto&q:Q.piv)if(!q.empty()){int z=0;for(int i=0;i<(int)mons[d].size();i++){int x=mons[d][i],y=624-x;z+=row[i]*q[pos[16-d][y]];}nr[j++]=z%5;}nr.back()=row.back();if(!test.add(move(nr)))break;}return test;}
int main(){for(int n=0;n<N;n++){int a=n;for(int i=0;i<4;i++){vs[n][i]=a%5;a/=5;}int d=0;for(int x:vs[n])d+=x;pos[d][n]=mons[d].size();mons[d].push_back(n);}for(int a=0;a<N;a++)for(int b=0;b<N;b++)dotp[a][b]=dot(vs[a],vs[b]);for(int i=1;i<N;i++)if(norm(vs[i])==i)fs.push_back(i);for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++)submul[a][b][c]=(b+25-a*c)%5;for(int d=0;d<16;d++)for(int i=0;i<(int)mons[d].size();i++)for(int j=0;j<4;j++){int n=mons[d][i];nxt[d][i][j]=vs[n][j]==4?-1:pos[d+1][n+unit[j]];}
 ofstream out("basis11_dirs.txt");
 for(V mu:vector<V>{{3,3,3,2},{4,3,2,2},{4,3,3,1},{4,4,2,1}}){
 auto b5=monom(mu,5),b6=monom(mu,6);vector<int>a;vector<Basis>b5a;for(int v=1;v<N;v++)if(dotp[156][v]==1){bool ok=true;for(int i=0;i<4;i++)if(mu[i]==4&&vs[v][i])ok=false;if(!ok)continue;Basis t=append(b5,5,{v});if(!t.merge(b6))continue;a.push_back(v);b5a.push_back(move(t));}
 int k=a.size();vector<vector<Basis>> pairs;for(int i=0;i<k;i++){pairs.emplace_back();for(int j=0;j<=i;j++)pairs.back().push_back(append(b6,6,{a[i],a[j]}));}
 int triples=0,remain=0,zero=0,maxd=0, maxrank=0;for(int i=0;i<k;i++)for(int j=0;j<=i;j++){if(!pairs[i][j].ok)continue;for(int h=0;h<=j;h++){if(!pairs[i][h].ok||!pairs[j][h].ok)continue;Basis B=pairs[i][j];if(!B.merge(pairs[i][h])||!B.merge(pairs[j][h]))continue;Basis c=append(b5a[i],6,{a[j],a[h]});if(!B.merge(c))continue;triples++;
 vector<int> good;Span S;for(int f:fs){Basis X=append(B,8,{f});if(X.ok){good.push_back(f);S.add(vs[f]);}}if(good.empty()||S.r*4<8)continue;Basis Q=spanprod(S,8);auto test=restrictQ(B,Q,8);if(!test.ok)continue;
 remain++;bool z=true;for(int v:good)if(dotp[156][v])z=false;zero+=z;maxd=max(maxd,int(good.size()));maxrank=max(maxrank,S.r);out<<mu[0]<<mu[1]<<mu[2]<<mu[3]<<" "<<a[i]<<","<<a[j]<<","<<a[h]<<" rank="<<S.r<<" qdim="<<Q.rank<<" constraintRank="<<test.rank<<" zero="<<z<<" dirs=";for(int v:good)out<<v<<",";out<<"\n";
 }}cerr<<"profile "<<mu[0]<<mu[1]<<mu[2]<<mu[3]<<" anchors "<<k<<" row "<<triples<<" remain "<<remain<<" zero "<<zero<<" maxd "<<maxd<<" maxrank "<<maxrank<<"\n";out.flush();}
 return 0;
}
