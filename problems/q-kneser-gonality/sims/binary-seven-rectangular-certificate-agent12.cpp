// Exact certificate for the binary k=7 minimum-span common-kernel F4 restriction.
// g++ -O3 -std=c++17 binary-seven-rectangular-certificate-agent12.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <queue>
#include <set>
#include <vector>
using namespace std;
using M=uint16_t; using S=array<M,7>; using U=__uint128_t;
const M I=0x8421; const U RHS=U(1)<<80;
array<bool,65536> inv{}; array<M,65536> iv{};
array<array<uint8_t,16>,65536> E{};
vector<M> good,gl;
int ev(M a,int x){int v=0;for(int i=0;i<4;i++)if(x>>i&1)v^=(a>>(4*i))&15;return v;}
int par(int x){return __builtin_parity(x);}
M mul(M a,M b){M c=0;for(int i=0;i<4;i++)c|=E[a][(b>>(4*i))&15]<<(4*i);return c;}
M tensor(int v,int w){M m=0;for(int i=0;i<4;i++)if(v>>i&1)m|=w<<(4*i);return m;}
int ann3(int a,int b,int c){int p=0;for(int x=1;x<16;x++)if(!par(x&a)&&!par(x&b)&&!par(x&c)){assert(!p);p=x;}assert(p);return p;}
int dimnull(const array<M,15>& eq,vector<M>* out=nullptr){array<M,16> b{};int r=0;for(M a:eq){while(a){int k=31-__builtin_clz((unsigned)a);if(b[k])a^=b[k];else{b[k]=a;r++;break;}}}int d=16-r;if(out){out->clear();out->push_back(0);for(int i=0;i<16;i++)if(!b[i]){M a=1<<i;for(int k=i+1;k<16;k++)if(b[k]&&par(a&b[k]))a^=1<<k;int n=out->size();for(int k=0;k<n;k++)out->push_back(a^(*out)[k]);}}return d;}
int hi(U a){uint64_t h=a>>64;if(h)return 127-__builtin_clzll(h);return 63-__builtin_clzll((uint64_t)a);}
struct Gauss{array<U,80> piv{};vector<int> stack;bool add(U a){while(a&~RHS){int k=hi(a&~RHS);if(piv[k])a^=piv[k];else{piv[k]=a;stack.push_back(k);return true;}}return !a;}void rollback(int n){while((int)stack.size()>n){piv[stack.back()]=0;stack.pop_back();}}U reduce(U a){for(int i=79;i>=0;i--)if((a>>i&1)&&piv[i])a^=piv[i];return a;}U solution(){U x=0;for(int i=0;i<80;i++)if(piv[i]){U r=piv[i]&x;int p=__builtin_parityll((uint64_t)r)^__builtin_parityll((uint64_t)(r>>64));if(p!=bool(piv[i]&RHS))x|=U(1)<<i;}return x;}};
U form(int v,int w,int lam){U a=0;for(int t=0;t<5;t++)if(v>>t&1)for(int c=0;c<4;c++)if(w>>c&1)for(int r=0;r<4;r++)if(lam>>r&1)a|=U(1)<<(16*t+4*c+r);return a;}
struct Branch{U c;array<array<U,5>,2> rows;};
long long tested=0,possible=0,possSpaces=0,basiscount=0,polarPass=0,commonfail=0,branchfail=0,success=0,nodes=0;
map<M,long long> successByJ;
struct Solver{
 M j,a,b;array<M,3>L;Gauss g;array<Branch,15> br;array<int,15> order;
 int B(int v,int u){int z=0;if(u&1)z^=v;if(u&2)z^=E[a][v];if(u&4)z^=E[b][v];return z;}
 int Le(int v,int w){int z=0;for(int k=0;k<3;k++)z|=par(w&E[L[k]][v])<<k;return z;}
 bool dfs(int depth){nodes++;if(depth==15)return true;int idx=depth;for(int k=depth;k<15;k++){if(!(g.reduce(br[order[k]].c)&~RHS)){idx=k;break;}}swap(order[depth],order[idx]);auto &b=br[order[depth]];U c=g.reduce(b.c);int start=0,end=2;if(!(c&~RHS)){start=bool(c&RHS);end=start+1;}for(int k=start;k<end;k++){int n=g.stack.size();bool ok=true;for(U r:b.rows[k])if(!g.add(r)){ok=false;break;}if(ok&&dfs(depth+1))return true;g.rollback(n);}swap(order[depth],order[idx]);return false;}
 bool run(){for(int w=1;w<16;w++){int v0=0,vs[3]={};for(int v=1;v<16;v++){int z=Le(v,w);if(!z){assert(!v0);v0=v;}if(z&&!(z&(z-1)))vs[__builtin_ctz((unsigned)z)]=v;}assert(v0&&vs[0]&&vs[1]&&vs[2]);int alpha=ann3(B(v0,1),B(v0,2),B(v0,4)),beta=0;assert(!par(alpha&w)&&!par(alpha&E[j][w]));for(int c=1;c<16;c++)if(c!=alpha&&!par(c&w)&&!par(c&E[j][w])){beta=c;break;}assert(beta);if(!g.add(form(v0,w,alpha)^RHS)){commonfail++;return false;}U c=form(v0,w,beta),da=form(16,w,alpha),db=form(16,w,beta);int li[3];U pa[3],pb[3];for(int i=0;i<3;i++){li[i]=par(beta&B(v0,1<<i));pa[i]=form(vs[i],w,alpha);pb[i]=form(vs[i],w,beta);}assert(li[0]||li[1]||li[2]);int qa[8]={},qb[8]={},qal[8]={};for(int u=0;u<8;u++){int v=0,l=0;for(int i=0;i<3;i++)if(u>>i&1){v^=vs[i];l^=li[i];}int t=B(v,u);qa[u]=par(alpha&t);qb[u]=par(beta&t);qal[u]=qa[u]&l;}for(int i=0;i<3;i++)for(int u=0;u<8;u++)if(u>>i&1){qa[u]^=qa[u^(1<<i)];qb[u]^=qb[u^(1<<i)];qal[u]^=qal[u^(1<<i)];}assert(!qa[7]&&!qb[7]&&!qal[7]);for(int i=0;i<3;i++)for(int k=i+1;k<3;k++){int u=(1<<i)|(1<<k);U row=0;if(qa[u])row^=c;if(li[k])row^=pa[i];if(li[i])row^=pa[k];if(qb[u]^qal[u])row^=RHS;if(!g.add(row)){commonfail++;return false;}}
 auto &bb=br[w-1];bb.c=c;for(int cc=0;cc<2;cc++){bb.rows[cc][0]=c^(cc?RHS:0);bb.rows[cc][1]=db^(cc?da:0)^RHS;for(int i=0;i<3;i++){U row=pb[i];if(cc)row^=pa[i];if(li[i])row^=da^pa[i];int u=1<<i;if(qb[u]^(cc&qa[u])^qal[u])row^=RHS;bb.rows[cc][2+i]=row;}}order[w-1]=w-1;}
 if(!dfs(0)){branchfail++;return false;}U sol=g.solution();M C[5];for(int i=0;i<5;i++)C[i]=sol>>(16*i);
 // Verify a literal representative of every solvable normalized basis case.
 for(int v=0;v<16;v++){M cv=0;for(int i=0;i<4;i++)if(v>>i&1)cv^=C[i];for(int w=1;w<16;w++){int u=Le(v,w);int z=E[C[4]^cv][w]^B(v,u);assert(z!=0&&z!=w&&z!=E[j][w]&&z!=(w^E[j][w]));if(v&&u==0){int alpha=ann3(B(v,1),B(v,2),B(v,4));assert(par(alpha&E[cv][w]));}}}return true;
 }
};
struct Search{
 M j,a,b;int alpha[16],wv[16],cand[16];array<M,15> eq;int porder[15];
 Search(M j_,M a_,M b_):j(j_),a(a_),b(b_){for(int v=1;v<16;v++){alpha[v]=ann3(v,E[a][v],E[b][v]);cand[v]=0;for(int w=1;w<16;w++)if(!par(alpha[v]&w)&&!par(alpha[v]&E[j][w]))cand[v]|=1<<w;porder[v-1]=v;}}
 int B(int v,int u){int z=0;if(u&1)z^=v;if(u&2)z^=E[a][v];if(u&4)z^=E[b][v];return z;}
 bool polar(const array<M,3>& L){for(int v=1;v<16;v++){int w=wv[v];int u1=0,u2=0;for(int u=1;u<8;u++){int y=B(v,u);if(y==w)u1=u;if(y==E[j][w])u2=u;}assert(u1&&u2&&u1!=u2);int v1=0,v2=0;for(int t=1;t<16;t++){int y=0;for(int k=0;k<3;k++)y|=par(w&E[L[k]][t])<<k;if(y==u1)v1=t;if(y==u2)v2=t;}assert(v1&&v2);int p=B(v1,u2)^B(v2,u1);if(p!=0&&p!=w&&p!=E[j][w]&&p!=(w^E[j][w]))return false;}return true;}
 void leaf(){tested++;int d=dimnull(eq);if(d<3)return;vector<M> sp;dimnull(eq,&sp);vector<M> g;for(M x:sp)if(inv[x])g.push_back(x);if(g.size()<7)return;set<S> spaces;for(int k=0;k<(int)g.size();k++)for(int l=k+1;l<(int)g.size();l++){M x=g[k],y=g[l];if(!inv[x^y])continue;for(int m=l+1;m<(int)g.size();m++){M z=g[m];if(z==(x^y)||!inv[x^z]||!inv[y^z]||!inv[x^y^z])continue;S s={x,y,z,M(x^y),M(x^z),M(y^z),M(x^y^z)};sort(s.begin(),s.end());spaces.insert(s);}}if(!spaces.empty()){possible++;possSpaces+=spaces.size();for(const S& sp:spaces)for(M r:sp)for(M s:sp)if(r!=s)for(M t:sp)if(t!=r&&t!=s&&t!=(r^s)){basiscount++;if(!polar({r,s,t}))continue;polarPass++;Solver sl;sl.j=j;sl.a=a;sl.b=b;sl.L={r,s,t};if(sl.run()){success++;successByJ[j]++;}}}}
 void dfs(int depth,int used){if(depth==15){leaf();return;}int idx=depth,best=4;for(int k=depth;k<15;k++){int n=__builtin_popcount(cand[porder[k]]&~used);if(n<best){idx=k;best=n;if(!n)return;if(n==1)break;}}swap(porder[depth],porder[idx]);int v=porder[depth];int avail=cand[v]&~used;while(avail){int w=__builtin_ctz((unsigned)avail);avail&=avail-1;wv[v]=w;eq[v-1]=tensor(v,w);dfs(depth+1,used|(1<<w));}swap(porder[depth],porder[idx]);}
};
int main(){for(int a=0;a<65536;a++){inv[a]=true;for(int x=1;x<16;x++){E[a][x]=ev(a,x);if(!E[a][x])inv[a]=false;}if(inv[a]){gl.push_back(a);M b=0;for(int x=1;x<16;x++){int y=E[a][x];if(!(y&(y-1)))b|=x<<(4*__builtin_ctz((unsigned)y));}iv[a]=b;assert(mul(a,b)==I);}}for(int a=0;a<65536;a++)if(inv[a]&&inv[a^I])good.push_back(a);assert(good.size()==5824&&gl.size()==20160);
 vector<M> trans;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(i!=j)trans.push_back(I^(1<<(4*j+i)));
 set<M> unseenJ(good.begin(),good.end());vector<M> jreps;while(!unseenJ.empty()){M j=*unseenJ.begin();jreps.push_back(j);queue<M> q;q.push(j);unseenJ.erase(j);while(!q.empty()){M a=q.front();q.pop();for(M t:trans){M b=mul(t,mul(a,t));assert(inv[b]&&inv[b^I]);if(unseenJ.erase(b))q.push(b);}}}
 assert((jreps==vector<M>{0x125a,0x125b,0x125c,0x125d,0x1269}));
 set<S> spaces;for(M a:good)for(M b:good)if(a<b&&inv[a^b]&&inv[a^b^I]){S s={I,a,b,M(a^b),M(a^I),M(b^I),M(a^b^I)};sort(s.begin(),s.end());spaces.insert(s);}assert(spaces.size()==95872);
 vector<int> orbitCounts;int all=0;for(M j:jreps){vector<M> cent;for(M a:gl)if(mul(a,j)==mul(j,a))cent.push_back(a);vector<M> gen;set<M> subgroup={I};for(M a:cent)if(!subgroup.count(a)){gen.push_back(a);queue<M> q;for(M b:subgroup)q.push(b);while(!q.empty()){M b=q.front();q.pop();for(M c:gen){M d=mul(b,c);if(subgroup.insert(d).second)q.push(d);}}}assert(subgroup.size()==cent.size());set<S> unseen=spaces;int ct=0;while(!unseen.empty()){S s=*unseen.begin();queue<S> q;q.push(s);unseen.erase(s);while(!q.empty()){S a=q.front();q.pop();for(M t:gen){S b;for(int k=0;k<7;k++)b[k]=mul(t,mul(a[k],iv[t]));sort(b.begin(),b.end());if(unseen.erase(b))q.push(b);}for(M t:a){S b;for(int k=0;k<7;k++)b[k]=mul(a[k],iv[t]);sort(b.begin(),b.end());if(unseen.erase(b))q.push(b);}}M a=s[0],b=0;if(a==I)a=s[1];for(M c:s)if(c!=I&&c!=a&&c!=(a^I)){b=c;break;}assert(b);Search sl(j,a,b);sl.dfs(0,0);ct++;}orbitCounts.push_back(ct);all+=ct;cout<<"J "<<hex<<j<<dec<<" centralizer "<<cent.size()<<" B orbits "<<ct<<" cumulative matches "<<tested<<" successes "<<successByJ[j]<<"\n";if(successByJ[j])assert(mul(j,j)==M(j^I));}
 assert((orbitCounts==vector<int>{1192,922,922,922,101})&&all==4059);
 assert(tested==2484480&&possible==4020&&possSpaces==4258&&basiscount==715344&&polarPass==25017);
 assert(commonfail==4284&&branchfail==20478&&success==255&&nodes==122070&&successByJ[0x1269]==255);
 cout<<"PASS: matches "<<tested<<", row spaces "<<possSpaces<<", row bases "<<basiscount<<", polarization passes "<<polarPass<<", full solutions "<<success<<"; all have j^2+j+I=0.\n";
}
