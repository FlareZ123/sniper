#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <vector>
#include <unordered_map>
#include <tuple>
#include <functional>
#include <numeric>
using namespace std;
constexpr int MAX=132,INF=1<<24;
int p,inv[MAX],M[MAX][MAX],P[7][MAX],bin[MAX][6];
int mod(long long x){int r=x%p;return r<0?r+p:r;}
int add(int a,int b){int c=a+b;return c>=p?c-p:c;}
int pw(int x,int n){int r=1;while(n){if(n&1)r=r*x%p;x=x*x%p;n/=2;}return r;}
void prep(){for(int x=0;x<p;x++){inv[x]=x?pw(x,p-2):0;for(int y=0;y<p;y++)M[x][y]=x*y%p;for(int d=0;d<=6;d++)P[d][x]=pw(x,d);}for(int i=0;i<MAX;i++){bin[i][0]=1;for(int j=1;j<=5;j++)bin[i][j]=(i?bin[i-1][j]+bin[i-1][j-1]:0);}}
using Dir=array<int,8>;
array<int,2> form(int t){return t==p?array<int,2>{0,1}:array<int,2>{1,t};}
int det(array<int,2>a,array<int,2>b){return mod(a[0]*b[1]-a[1]*b[0]);}
int change(int t,int a,int b,int c){auto T=form(t),A=form(a),B=form(b),C=form(c);int d=det(T,A);if(!d)return p;return M[M[det(T,B)][det(C,A)]][inv[M[d][det(C,B)]]];}
int rank5(array<int,5> w){sort(w.begin(),w.end());int r=0;for(int i=0;i<5;i++)r+=bin[w[i]-2][i+1];return r;}
vector<Dir> orbits(){vector<bool> seen(bin[p-2][5]);vector<Dir> out;int used=0;for(int a=2;a<p;a++)for(int b=a+1;b<p;b++)for(int c=b+1;c<p;c++)for(int d=c+1;d<p;d++)for(int e=d+1;e<p;e++){
 if(seen[rank5({a,b,c,d,e})])continue;
 Dir ds={p,0,1,a,b,c,d,e};out.push_back(ds);
 for(int x:ds)for(int y:ds)if(y!=x)for(int z:ds)if(z!=x&&z!=y){array<int,5>w;int i=0;for(int t:ds){int t1=change(t,x,y,z);if(t1!=p&&t1!=0&&t1!=1)w[i++]=t1;}assert(i==5);int r=rank5(w);assert(r>=0&&r<(int)seen.size());if(!seen[r])seen[r]=true,used++;}
 }assert(used==(int)seen.size());return out;}
Dir leading(Dir ds,int L){Dir a;a[0]=mod(-L);for(int i=1;i<8;i++){int v=1;for(int j=1;j<8;j++)if(i!=j)v=M[v][mod(ds[i]-ds[j])];a[i]=M[L][inv[v]];}
 for(int j=0;j<=6;j++){int s=j==6?a[0]:0;for(int i=1;i<8;i++)s=add(s,M[a[i]][P[j][ds[i]]]);assert(s==0);}return a;}
vector<int> scales(){vector<int> a;vector<bool>seen(p);for(int x=1;x<p;x++)if(!seen[x]){a.push_back(x);for(int h=1;h<p;h++)seen[M[x][P[6][h]]]=true;}return a;}
struct Prof{int c,d,e,f,v;bool operator<(const Prof&q)const{return tie(v,c,d,e,f)<tie(q.v,q.c,q.d,q.e,q.f);}bool operator==(const Prof&q)const{return tie(v,c,d,e,f)==tie(q.v,q.c,q.d,q.e,q.f);}};
struct Cgroup{int c,minv;vector<Prof> list;};
struct Bgroup{int b,minv;vector<Cgroup> cs;};
struct Agroup{int minv=INF;vector<Bgroup> bs;};
vector<Agroup> load(string fn,int n){
 vector<vector<vector<Prof>>> raw(p,vector<vector<Prof>>(p));ifstream in(fn);assert(in);int N,a,b,c,d,e,f,v;uint64_t total=0;
 while(in>>N>>a>>b>>c>>d>>e>>f>>v)if(N==n){for(int h=1;h<p;h++)raw[M[a][P[6][h]]][M[b][P[4][h]]].push_back({M[c][P[3][h]],M[d][P[2][h]],M[e][h],f,v});}
 vector<Agroup> out(p);
 for(int a=1;a<p;a++)for(int b=0;b<p;b++)if(!raw[a][b].empty()){
 auto& r=raw[a][b];sort(r.begin(),r.end(),[](auto u,auto v){return tie(u.c,u.v,u.d,u.e,u.f)<tie(v.c,v.v,v.d,v.e,v.f);});r.erase(unique(r.begin(),r.end()),r.end());total+=r.size();
 Bgroup bg{b,INF,{}};
 for(size_t i=0;i<r.size();){size_t j=i+1;while(j<r.size()&&r[j].c==r[i].c)j++;Cgroup cg{r[i].c,r[i].v,vector<Prof>(r.begin()+i,r.begin()+j)};bg.minv=min(bg.minv,cg.minv);bg.cs.push_back(move(cg));i=j;}
 out[a].minv=min(out[a].minv,bg.minv);out[a].bs.push_back(move(bg));
 }
 for(auto& a:out){sort(a.bs.begin(),a.bs.end(),[](auto&x,auto&y){return tie(x.minv,x.b)<tie(y.minv,y.b);});for(auto& b:a.bs)sort(b.cs.begin(),b.cs.end(),[](auto&x,auto&y){return tie(x.minv,x.c)<tie(y.minv,y.c);});}
 cout<<"n="<<n<<" full profiles="<<total<<endl;return out;}
struct Solve{
 int deg,k;array<int,8> order{};int C[5][4]{};
 Solve(Dir ds,int degree,array<int,8> ord):deg(degree),k(7-degree),order(ord){
 int rows=deg+1;int A[5][9]={};
 for(int j=0;j<8;j++){auto uv=form(ds[ord[j]]);for(int r=0;r<rows;r++){int v=M[P[deg-r][uv[0]]][P[r][uv[1]]];A[r][j<k?rows+j:j-k]=v;}}
 for(int i=0;i<rows;i++){int j=i;while(j<rows&&!A[j][i])j++;assert(j<rows);for(int c=0;c<8;c++)swap(A[i][c],A[j][c]);int u=inv[A[i][i]];for(int c=0;c<8;c++)A[i][c]=M[u][A[i][c]];for(int r=0;r<rows;r++)if(r!=i){int u=A[r][i];for(int c=0;c<8;c++)A[r][c]=mod(A[r][c]-M[u][A[i][c]]);}}
 for(int i=0;i<rows;i++)for(int j=0;j<k;j++)C[i][j]=mod(-A[i][rows+j]);}
 void complete(array<int,8>& x){for(int i=0;i<deg+1;i++){int y=0;for(int j=0;j<k;j++)y=add(y,M[C[i][j]][x[order[j]]]);x[order[k+i]]=y;}}
};
struct Key{array<int,6> r{};int v=0;};
Key key(int dir,Prof pr){auto uv=form(dir);int u=uv[0],w=uv[1];return {{M[pr.d][M[u][u]],M[pr.d][M[u][w]],M[pr.d][M[w][w]],M[pr.e][u],M[pr.e][w],pr.f},pr.v};}
Key sum(Key a,Key b){for(int i=0;i<6;i++)a.r[i]=add(a.r[i],b.r[i]);a.v+=b.v;return a;}
Key complement(Key a,int n){for(int i=0;i<6;i++)a.r[i]=mod((i==5?7*n:0)-a.r[i]);a.v=n*(p-n)-a.v;return a;}
uint64_t encode(Key a){assert(a.v>=0);uint64_t x=a.v;for(int t:a.r)x=x*p+t;return x;}
void verify(Dir ds,Dir a,array<int,8>b,array<Prof,8> pr,int n){
 vector<array<int,2>>pts;for(int x=0;x<p;x++)for(int y=0;y<p;y++){int W=0;for(int i=0;i<8;i++){int t=ds[i]==p?y:add(x,M[ds[i]][y]);auto z=pr[i];W+=mod(M[a[i]][P[6][t]]+M[b[i]][P[4][t]]+M[z.c][P[3][t]]+M[z.d][P[2][t]]+M[z.e][t]+z.f);}assert(W==7*n||W==7*n+p);if(W==7*n+p)pts.push_back({x,y});}
 assert(pts.size()==(size_t)p*n);vector<int> sp;for(int d=0;d<=p;d++){vector<int>h(p);for(auto pt:pts)++h[d==p?pt[1]:add(pt[0],M[d][pt[1]])];if(any_of(h.begin(),h.end(),[&](int t){return t!=n;}))sp.push_back(d);}auto sorted=ds;sort(sorted.begin(),sorted.end());assert(equal(sp.begin(),sp.end(),sorted.begin(),sorted.end()));cout<<"WITNESS p="<<p<<" n="<<n<<"\nD:";for(int x:ds)cout<<" "<<x;cout<<"\nprofiles a,b,c,d,e,f,v:\n";for(int i=0;i<8;i++){auto z=pr[i];cout<<a[i]<<" "<<b[i]<<" "<<z.c<<" "<<z.d<<" "<<z.e<<" "<<z.f<<" "<<z.v<<"\n";}cout.flush();}
struct Counts{uint64_t lead=0,b=0,c=0,left=0,right=0;};
bool join(Dir ds,Dir a,array<int,8>b,array<const Cgroup*,8> g,int n,Counts& ct){
 int T=n*(p-n),mv=0;for(auto u:g)mv+=u->minv;if(mv>T)return false;ct.c++;int slack=T-mv;
 array<vector<Key>,8>ks;for(int i=0;i<8;i++)for(auto z:g[i]->list){if(z.v>g[i]->minv+slack)break;ks[i].push_back(key(ds[i],z));}
 vector<int>L,R;unsigned __int128 best=~(unsigned __int128)0;
 for(int m=1;m<128;m++){unsigned __int128 x=1,y=1;vector<int>A,B;for(int i=0;i<8;i++)if(m&(1<<i)){A.push_back(i);x*=ks[i].size();}else{B.push_back(i);y*=ks[i].size();}if(x+y<best){best=x+y;if(x<=y){L=A;R=B;}else{L=B;R=A;}}}
 unordered_map<uint64_t,array<int,8>> H;array<int,8> idx{};
 auto enumerate=[&](const vector<int>&side,int cap,auto&& visit){vector<int>suf(side.size()+1);for(int j=(int)side.size()-1;j>=0;j--)suf[j]=suf[j+1]+g[side[j]]->minv;
 auto dfs=[&](auto&&self,int j,Key q)->bool{if(j==(int)side.size())return visit(q);int i=side[j];for(int k=0;k<(int)ks[i].size();k++){if(q.v+ks[i][k].v+suf[j+1]>cap)break;idx[i]=k;if(self(self,j+1,sum(q,ks[i][k])))return true;}return false;};return dfs(dfs,0,Key{});};
 int ml=0,mr=0;for(int i:L)ml+=g[i]->minv;for(int i:R)mr+=g[i]->minv;
 enumerate(L,T-mr,[&](Key q){H.emplace(encode(q),idx);ct.left++;return false;});
 return enumerate(R,T-ml,[&](Key q){ct.right++;auto it=H.find(encode(complement(q,n)));if(it==H.end())return false;array<Prof,8>pr;for(int i:L)pr[i]=g[i]->list[it->second[i]];for(int i:R)pr[i]=g[i]->list[idx[i]];verify(ds,a,b,pr,n);return true;});
}
bool search(const vector<Dir>& D,const vector<int>& scales,vector<Agroup>& tab,int n,int s0=0,int ns=1){
 const int T=n*(p-n);Counts ct;uint64_t total=0;for(int i=s0;i<(int)D.size();i+=ns)for(int L:scales){Dir ds=D[i],a=leading(ds,L);total++;int minA=0;for(int j=0;j<8;j++)minA+=tab[a[j]].minv;if(minA>T)continue;ct.lead++;
 array<int,8> ord; iota(ord.begin(),ord.end(),0); sort(ord.begin(),ord.end(),[&](int i,int j){return tab[a[i]].bs.size()<tab[a[j]].bs.size();});Solve sol(ds,4,ord);array<int,8>b{};array<const Bgroup*,8> bg{};array<array<const Bgroup*,MAX>,8> bm{};for(int j=0;j<8;j++)for(auto& u:tab[a[j]].bs)bm[j][u.b]=&u;
 auto bdfs=[&](auto&& self,int j,int cost)->bool{
 if(j<3){int i=ord[j];for(auto& u:tab[a[i]].bs){int v=cost+u.minv-tab[a[i]].minv;if(v>T)break;b[i]=u.b;bg[i]=&u;if(self(self,j+1,v))return true;}return false;}
 sol.complete(b);int m=cost;for(int j=3;j<8;j++){int i=ord[j];bg[i]=bm[i][b[i]];if(!bg[i])return false;m+=bg[i]->minv-tab[a[i]].minv;if(m>T)return false;}ct.b++;
 array<int,8> o2; iota(o2.begin(),o2.end(),0);sort(o2.begin(),o2.end(),[&](int i,int j){return bg[i]->cs.size()<bg[j]->cs.size();});Solve sol2(ds,3,o2);array<int,8> c{};array<const Cgroup*,8> cg{};array<array<const Cgroup*,MAX>,8> cm{};for(int i=0;i<8;i++)for(auto&u:bg[i]->cs)cm[i][u.c]=&u;
 auto cdfs=[&](auto&&self2,int j,int cost2)->bool{
 if(j<4){int i=o2[j];for(auto&u:bg[i]->cs){int v=cost2+u.minv-bg[i]->minv;if(v>T)break;c[i]=u.c;cg[i]=&u;if(self2(self2,j+1,v))return true;}return false;}
 sol2.complete(c);int mm=cost2;for(int j=4;j<8;j++){int i=o2[j];cg[i]=cm[i][c[i]];if(!cg[i])return false;mm+=cg[i]->minv-bg[i]->minv;if(mm>T)return false;}return join(ds,a,b,cg,n,ct);
 };return cdfs(cdfs,0,m);
 };if(bdfs(bdfs,0,minA)){cout<<"cases "<<total<<" lead "<<ct.lead<<" b "<<ct.b<<" c "<<ct.c<<" left "<<ct.left<<" right "<<ct.right<<endl;return true;}
 }
 cout<<"NO n="<<n<<" cases "<<total<<" lead "<<ct.lead<<" b "<<ct.b<<" c "<<ct.c<<" left "<<ct.left<<" right "<<ct.right<<endl;return false;}
int main(int argc,char**argv){assert(argc>=4);p=atoi(argv[1]);prep();auto D=orbits();auto S=scales();cout<<"p="<<p<<" orbits="<<D.size()<<" scales="<<S.size()<<endl;for(int k=3;k<argc;k++){int n=atoi(argv[k]);auto tab=load(argv[2],n);if(search(D,S,tab,n))return 1;}return 0;}
